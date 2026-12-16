Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413075;
	b=FKIyAG1RfGMdFfOAroHcbpFyNiW6b7dT3CGq3abfwKmyODAyZ+fgAnCEnTCLcn3vsGYY
	 1KwLUlQ6HiLzS3NVn9gfmF9/uYISTplPJxbN9mErUm7uqlr6qjqBric8tI40F2IjHnjZG
	 kbTAthhe5yQjVzww+qF9/O1oCCV9i7UCD1tcKXwBZe97aojeFSrucJLm6t5zJyWaA0uGX
	 RTGRebRnj9dnmNe6WfEF5Tr5mbzx1jm9O6RTIvJeZtmU0JCNMq/MMoT0S6tTBnJ0N8a5r
	 XLw9SFbo04shoEcXVpZChUdBW3QX2xcNVPf8X4WSPPdi2qvC5r0DvrEPEWWXufscNEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413075;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=;
	b=kZHfipH4z3YJtjQpERMOQQ38y+dBYhFaf23TYGaONM8jJOk0p95i34kvCXaJLd9+vF6f
	 tE/Q01nr7a96lLEY09AOpvOVy3aMp88+ANemHyl2EBLw8l4d7gpqmduoprmfOAsselJSd
	 zoARNS0EqSDCQZKaNdPaiEWh+Rzi7sowMANFZW9IHzySmSvJQTEgrFbsd/JCAhayh3So/
	 dTM0aZRbobOLjbF+mPaLwgebvpxtHpBUX2LzmnS9jNhkdkbwE6mVOo2eseZyTQ9TABmja
	 Mvi9RX7u9t9A6M6o3VKoJwhcGFfIROvzu3E/P4Q8/awlueYekfNQgQVjy7UUNVQ9zeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRhX3FFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B8A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YRhX3FFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B7C21F01572
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413074;
	bh=wwugglCbCVvvmfVfwYkE4TDY0uhZPClXSgf144f8Xu0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YRhX3FFLJqkmEPKpIwgqZjqejrIKLrmrbcuLDK8RZC73GD5hQSz9bb6SB9U7LVCDE
	 UimFxROjRn7QaL0hxut2LB96vRj4tia/jxhLi+3QTADIYxjGa8RmaVXNbwnP50EUeY
	 cPJ5D/Yyz0XjOMar/k5Gl8ulTvxnRzAVzVsVTZMwKwkLFAInWiHVZNa8Y6sPrkqCMt
	 rTHAdjrZvFXHF+ApKC3K3GUq/jqH2JEJJH2WtVI9SgrV0PSseEoPQTx5EjTkzHI3d+
	 OU+oX4rwbraji6JSxNaGxjZBwmmNmOH/HisIMbNXmIEGdJGAszZrsp6aSuwzj43fCc
	 BgRECO5BB119g==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso16903701fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:24:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4NfuA7Ag7X5ArBQMxzBpxfryXBH/RfbdNVsBaa8rKV04lVzrvclxGfTG3gvm5CyrErT8num9C37eNoI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMWvW/2TRJf9n2D5aVvIU+8swT/bSuVf0xF3IYjR2VlCgKpgWy
	74gX4F2A2YhqMSWRF3gaiQn7eu6fc46rQosXNrZ7wcxbdrPQHvlRHtWIsT2xuqapo0MRx3yJHx5
	cBdnGROXSgxiRhG7uaA9Oe3opAzty3/c=
X-Received: by 2002:a05:651c:893:b0:3ac:e24f:aa11 with SMTP id
 38308e7fff4ca-3ba076ead15mr5180021fa.7.1797413073292; Wed, 16 Dec 2026
 01:24:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
In-Reply-To: <20261215224738.191955-4-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 10:24:19 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
X-Gm-Features: Aa3M54pdXjQX-BY6Ld89q98B31njCcgv651-70HuYosqd-0OSeuXPrSHiuJ7VoY
Message-ID: <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>, 
	Scott Branden <scott.branden@broadcom.com>, Russell King <linux@armlinux.org.uk>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 11:47=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> =
wrote:

> BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.
>
> Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
> layout). The base MAC address in the CFE NVRAM is described as an NVMEM
> cell for the Ethernet controller, which will be added together with its
> binding.
>
> CFE loads and starts the PMC firmware at 0x4000000, so this memory is
> reserved.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Looks good!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Have you looked into extending my patches for the MFD PMC/PMB
controller to also cover the BCM6755? No hurries but it might be the
next natural step.

Yours,
Linus Walleij
