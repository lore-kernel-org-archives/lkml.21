Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907146;
	b=dKtxPyRFedL4/LXeV/842WE/JuZZYOxTBu6ediNRP9DMKQ4LUjKvQsVCULIoPRqzEpok
	 6ewrKVWQRIddRjl6lQ8PokL2CLQDaSJdAgppfVTF6nTt3eGKXQq2JSAw3niYorBwHnZlv
	 BtGiDtAAhBFR1tF78S5VkEF3jPRPcOaTOmuI7lb5n7b/Azj8ff/rNZb4lUDg6wz40jXcO
	 J4WM7kJwMyHdQVwMfvmFCH2TFuKmJPbyXvN22Hm7aKDN/piaEMZpHLB2ziJOZ8SiZ1yJo
	 c2KD93VVG9mAur9KRPEO1YRyx/tWyeNCprgORfJHo9kowJvAWlUE6XH6RFD2npU2CEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907146;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	b=IXLbIPeUSysYXg8t7OJ4KIXKLAud3mE4njjPdWy9m/SI/DvZvblN6l31Egl8dJOKICwE
	 1QxO8VsYcQRTTM0kGUm4M6V4d5WjEIbN1vhk4Ns6Lx2AdnvgFssYxico+hxVfPJhXb4t+
	 2pC/toSVtblmq1CbU44sv5OKXP+inJqhWWjmrJmtkQ679Sfjh+DAj6z8ygna6UhhR1DZ8
	 zN3Ezv5rK8dJmXfbCyifK9k2ES/u8HA1zgHYyyRJSIuP/RL49Tx+rxK17BpumeGg0eryq
	 gb/c2tiaYF5LRi4gQByOUuE8eHvKJe//ft4KgjqJwTZZKYL9zpI+kXgd5F7MJ77Lvfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0285606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbOa4L7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD671F00A1E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907146;
	bh=Ojr5eOEDDoPdhdAqRj+MymgdgxsbV6dQAt+PusuAEjM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VbOa4L7Hxh/ebMqUxqZlo79hqSGiucfCTocOL7znCYt3SqEUH8PMe5YjMNUZ/aMfO
	 ug59v/zfC87ZuL3Mjm9EJ+bYRami7qEq8KanBghAX0mMkOPLSsQi7lXNT/sFUcZson
	 pJ6w/4rNac75J5wnBjyFdCqZhGxVHQ70Lu9M0GTZo4byF3iS80bG7DQcRaTv9OMI8k
	 beJwrOdX6PATJdvcc6IwBRustJN+C4zDEmE+z7t76g//PXNAGkiuAVZwcMvazWh2Wh
	 2HDqL/OKtRNrK4GQYs3M7SDI7OVGDcizvYbvjU82E0C4opPI/I0wWxyLBOoc6RQVPr
	 aeDYotvlb5v8w==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so705431e87.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:52:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGz9M+pyHRsTAjt3WTN7jo784A2evRKSUdkKIi9QsMEQFAh0yt1GZKvXPulyU68YmtswcmWsUHahG4a6U0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLkUQ80+a2U1qcZKJsnBb/oFLtHrv47Rzb8jm140wM0GC2tzOx
	YorO6igbPnT2X9+8j7LlNEbqfTLHIjNglFnlotwdw4J7WDjfOdBb+Q30W3wS8QjnTcYWFs5TfUm
	2cUcO29f6+g8am6fbQDwpd2jpJIcideU=
X-Received: by 2002:a05:6512:128b:b0:5c1:ae60:9b12 with SMTP id
 2adb3069b0e04-5c3b4c1a6e0mr1547179e87.60.1796907145332; Thu, 10 Dec 2026
 04:52:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-5-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-5-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:52:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
X-Gm-Features: Aa3M54rxu477uVeVoyalwh2ihgvOQFPlEcsY_PmAT1gv3ZfBpT0L99vD-IDykDU
Message-ID: <CAD++jLkrXpjaL74bkG+JhnY29O7=Gy=BhmhLXsms_O4z3M62Mw@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] pinctrl: berlin: add optional pinconf support
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jisheng,

thanks for your patch!

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> Add pin configuration support for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>
(...)

Look into Sashiko's comments on this patch especially the
 [Medium] ones. They look relevant.

Yours,
Linus Walleij
