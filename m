Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998947;
	b=2HOq/7xGB4uJkcITqDSdziJwSvLz62TEv+nCm1K3majHN06v1fBh2eS+VvaNmQs4l6LW
	 MdPYQhgxW79g/hZ7+K5PCAhN3JQs+xeCVnic3WZ8VFUQfQseEfWkm281uuCbkbTVSUQ9j
	 eowLvNxwraPGaPvjutioN1hT4XOD+L+TzFhyM6Y3tERTZpUf+IAGAplBDxa3xEW1AFVAb
	 EWqtP6KsjCOHpXXNyB3YqhkPn4WRnqNB/CtNEn0KQJfXNTwu8BPQ7b3ca0YXDidWeP6Is
	 aepBoHdANJR6/brNt7pwaaK3v98Zh4iN8BYqdq1LATp47uJc1rtXiiVhJcDuGbsQuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998947;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	b=y1evKVnIj8FyiNJXvU63dCmCUVUUK/zBW1VbQ/+tCuH1k5/uIU72rOJpyuVlFKR8SxXo
	 mbmhDiW11Ch66uoTGSUTTvVgQ15ljtsdnMfpDuRiBrvpYb1uCb7oKddIFZhtZPHCAGXEA
	 ZneRE0Ovsi6UPNAr73AeFdV/AxxF24nLjvik1SAV7qzlnO/jh0Zj1LS5Kg34y3QDKOSbx
	 9jqb2NwoUkPJ4gopy3qKaTYmYFJqOCKVyc+Y0GjCzXJq3SqjGJek+e3NQS/PsbYa5a3FU
	 lHTr6MsulEdZ76Di66cfrIbtwvVzjghxU9qmpy2hpSHGBC1mdeYFi2mETbsJSOfxMuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A000D606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UilL9LER
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE731F00A06
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998947;
	bh=iZGQNIHMAPx2MMez5g4SNJin/yGFt/U6Ak/b0BA9bG0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UilL9LERoJRaNtjA45KI9LEe+k6g02ofBbbtDOEbr4qqKJsxFE1HQkgGGZ4J8fOAf
	 3uAqNLF9RxH5+5ijAs7OSBLvupPUV9BGOMI8OpmwPS685EJjGeAwwbimoaVyzI1Q4D
	 lVWrVa1ySKBs3ejel4W6HVrnYMKdIHJpvKApM8xHoTrdySt1IGTPTy8Ww0KW5P+vas
	 WeIt/sjmMbzxbduIDrBVJ7q+GbLUm9aw5IZTTZ+A6J53jajNL8wZ5rIIZYRi+FMf+n
	 c4nsUULb+IXgGKXuTIfCZTXZjvLW3+IPhW3RduCw4LZQ0se8JsTJ2Dw9W49Lw/U1yv
	 zxuU1nYg3+fjA==
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso673365e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:22:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTWmFF7UiPzniUeQJW4muxjW4/l+LAxOq8Ix5sYLfTUoJLzNSIYAu4MxIMwKrMsrCW38HoxO+ZnuTK32k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHS7ZAkDdUwoIQAD3xmJ8YeGjqwdw/I3AdfuP+FpIhVlN24dhtn
	6buFPfqtcDboW7s6WwLuPSAFKnTB6Kfio6LaNXJWMq4M7qtoxP8WzdKmUHw+Ytm0qK7jbpw6+G4
	245UMBeYxhriPGrYKNn6vrIYq94SwSqA=
X-Received: by 2002:a05:6512:3196:b0:5c1:5978:863e with SMTP id
 2adb3069b0e04-5c505560dfcmr755992e87.61.1796998946311; Fri, 11 Dec 2026
 06:22:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org> <20261211084934.GE49569@kernel.org>
In-Reply-To: <20261211084934.GE49569@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:22:12 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
X-Gm-Features: Aa3M54o5fR2vuX4j9wvyEpI9Vz8bDrsdzEwZfdbUxfN-U43ypK07EkkWe4-8JDw
Message-ID: <CAD++jL=ijCqCY4wQSjdWU=iee8+FS+kLUfRZo6i5yP+XdMzQQw@mail.gmail.com>
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set fastpath
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
> [...]
>
> > > You get the picture.
> > >
> > > Something tells me this is easier to read and maintain.
> > >
> > > Could you fix it like this?
> >
> > Sure thing, brother!  Leave it with me.
>
> Now the question is; would whoever is going to apply this like a
> full-set respin, or just this one?

Bartosz does the application so it's up to him, but I think
it's hard to keep track of split patch series so I'd just resend it
all.

Yours,
Linus Walleij
