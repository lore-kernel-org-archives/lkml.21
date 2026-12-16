Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454484;
	b=HsbATMbCCIYnBYwj7Q+WWMtFKtY9W9UY3huUT4/kRQQyjlU8kwPT7i1KpJHC27uhaFXn
	 ylZ/uQgS/UxZ8kwGqO5K//1OSeRwXEC91gS9CsKRz3QGwubaxm6UonMOmpCZCmxgX78n+
	 K86p2IuoI6wZ7shGpgNu/6dbApXh+yM6GzOVYTGWnhbjeW2hMqaEuIUhw9d9gmpuhb8t7
	 nzA8vJWHUMa6HhNMQ5+NctRJVxsiOEEgsZfHiBk5wm1JyclJjK0ZVq8MRgwjeFGC6BxwZ
	 lq8rMOsYErIDcC/g8fVf/oTwlAu1VI+Ps1jzGhNlzPVt6htq6gQsQDBzD4B5uKSQMRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454484;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HltkopEr+UT0TQXvV/R8WRCEu33GxVuoEQndYgsVpdo=;
	b=Kqq+Nbh/YcudQAEYpKAyvInZPcKPdvFaYDhhHhphmgwK1fGPYS3QOqfbBijCCylaYDw/
	 GNfBTin5iNMQui/JUY94d1+oB2/3gViwxd74DCJvUE69TNd3ecPVr/CKTnOjhYnM1iBlb
	 7CAXadvuiu7eoZYGBdvSVcIuWG9VjWhJel0sFp1VaH/5hZUesFHQ1JLvmF/UJqtH9Fegf
	 /HThRqNZL9FalPf0HpXnLExz0yrThOa9PZHfRAp5Vk5k/2B/14GdD7cZ+TDu9UOcObhP1
	 lViYGWoFl+WijLOCo/BjzxxJiB0FLGdsdL0PzkA0JgMjFTS/pglVSxe2JEGE5778lAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXfVwVMP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977F2606A33C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXfVwVMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F7191F01566
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454484;
	bh=HltkopEr+UT0TQXvV/R8WRCEu33GxVuoEQndYgsVpdo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IXfVwVMPhE8pvowQdbX7RGHyq5/pA6fySXY0W1xD1WS006eEZSgCVWs5jsiMVYJHh
	 Xf2yXz5ySDayXZqqHIkBe8PgFUNgLLRsHM6Q/o+H8bNS5VlGBcFe+TW5xhbVbPru+X
	 9d/LAkyUYB/olEUw+tESoRBmDlh/9HpE7x6FLm6u+BbSdKMlDonJ6yKdo7s0yX99Il
	 chdjms4xz5MbZUK4+xBqz3GePMZ0uaaSd7ecq9rdZ5tdXRpLJdyXqoKPIYxObR/YMF
	 8XZR0qZFpNQ/6cMUFkLteSqnfR5bw00B9wIZp8Yy7+QlAF/pNnStWw10RfNgBpi5J0
	 bLay5ttj3iN9Q==
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ace304021eso1043731fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:54:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGDXJhDBMhyQY3W9ws6/JTOPjXmY8UbFue/VSanohWHvLfmhFXoOleVqihS+ap+PBwTAW+q3H05So0QzBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaa7To7RcVlAR9UdWXzvXZxf6QyayvvYYBYlQhKw216n27N5Uu
	NLJlMeQL1RmDmtrMxkokWnnLVZCEwZjY5laZ3WRL/M3y4OScF+ITrnDQddHnEkTplUG3FbXXM+l
	KZQyfvw32gK4BG+MxorgCy9zc4YGWir4=
X-Received: by 2002:ac2:5bd2:0:b0:5c3:a2ad:7455 with SMTP id
 2adb3069b0e04-5c54bee07ffmr825011e87.31.1797454483099; Wed, 16 Dec 2026
 12:54:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
 <20261213185656.204894-2-cyan2254650260@gmail.com> <CAD++jL=fp+7C1_=Fy54E6S-OfS4LBojBFernhQ0_vJiyPXwUxg@mail.gmail.com>
 <cfl2cqs3nz6fiprm5hgcpr3i7tvdrrpdepzooh2lmi4ldt4fm5@nvgtculwd7fq>
In-Reply-To: <cfl2cqs3nz6fiprm5hgcpr3i7tvdrrpdepzooh2lmi4ldt4fm5@nvgtculwd7fq>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 21:54:30 +0100
X-Gmail-Original-Message-ID: <CAD++jL=5hZ==Nff0eGmk3ri8+oubZF+ZVXs7pnxG6un9iH+tKg@mail.gmail.com>
X-Gm-Features: Aa3M54piq0oBTrUrbX2BVVvVEJYXlw95o7KiaNgAWuuf1XVByuU9sVtw7WvGC_4
Message-ID: <CAD++jL=5hZ==Nff0eGmk3ri8+oubZF+ZVXs7pnxG6un9iH+tKg@mail.gmail.com>
Subject: Re: [PATCH v3 1/6] gpiolib: add gpio_device_find_by_reference()
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Pufan Jin <cyan2254650260@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:25=E2=80=AFAM Bartosz Golaszewski <brgl@kernel.o=
rg> wrote:

> > What about no.
> >
> > We need to find a way for gpiolib to either do what is required interna=
lly
> > or expose the desired functionality without exposing gpiolib internals.
> >
> > This is just one big hack.
> >
>
> Ha! I actually wasn't against this general direction. We do seem to need
> this translation outside of GPIOLIB and since calling of_xlate()
> directly would be that "breaking of encapsulation", I came up with this
> as the next best thing and suggested it under a previous version.
>
> Would you mind elaborating on why you think this is a bad idea and what
> your alternative suggestion is?

I looked over the patch series and admittedly I didn't have the whole
picture, I was just looking at this one patch.

As a whole, I have to admit that the kernel (and gpiolib) is a better
place after the patch series than before.

I guess because "it should never have been done like this to begin
with" (in the reset subsystem) which is kind of a pointless remark
and I understand that.

I do share Dmitry's objections on patch 2 as well, I hope we can
do something more elegand there.

I just want to pull in all OF/fwnode etc parsing into gpiolib and not
have hacks like what exists in reset around, and this is a step in
that direction, so I guess I'm OK with it and stop bickering.

Yours,
Linus Walleij
