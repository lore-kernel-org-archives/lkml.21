Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409164;
	b=y92grBTRwt4uDhANGW8wprPH3r/vKHeUw2cJnalAxb7vrxKXA39b6HcuTRpVze402ogE
	 6UKXEQBPi6vWyKnKGEEqUGtBWhd9nB/T7sgt51bPPVoSFQUKFchL3/BdWdYdGVSpK2hin
	 YAGNV0sXTLUYqhJgnsZEazpgWBF50fMC+Hqtq5RGztMcMJ0s21InWbsRs++ak2itVKcm2
	 26/iny2qZwTpHGdYeMg3wjmvh31azKA+yomHRX/UijYq6R9sk3ZKCTw5DvZJI0OA9Qy3o
	 c1gV4i3O/DPO7RvicVqObREHQ3RsgT85s4H2Gn81d8p3kPZG+NlW4At/ESdXLWy5Hhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409164;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SCCd7PX2+zW6ngJd45TjAlg4f9Jui2tbX0QhJm2uEfY=;
	b=Hn14lsdW83iYTLGgkL5NH1HYyD9fVvA9Yl/v3eq/OxU7+tf7w4nvwwQ5Ctm2zAcZuSxB
	 mcSJCfohhrEPGZC41DgRDIWGdH09iuaNGYFbpj7KygMGliI7qp45G5NV0WJ82fv8ie/Px
	 6X1+Vt1eKHOg02YvhSW5aFziAL/pH2iXmbUBgy3a9qHbOPHVQeUB/PFQvZTwfLV68rlTO
	 wJX+SbKIHv0qzdHlYO/OmsCeO/I64CsN7vLaqP48JGle4oaC1y2gGJ4rexkzd97Wj/o8p
	 b4WKpLUBUjUq8KguzmKe+HCR5kqeAeza30BqaUnt0zqNTnBAVVW6Ho/o0geR9RWYw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqeMg48n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C263606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqeMg48n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2752E1F01568
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409164;
	bh=SCCd7PX2+zW6ngJd45TjAlg4f9Jui2tbX0QhJm2uEfY=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=MqeMg48npLClWpHHOp0ULhBmXJgvnbBP4Nz0hcIrwhv4po9POd6vUDiNC/wFx9PMX
	 8bpuvK1mV2ryETLHrF05CEHRX0e0GoVDp7elV8mC6QKJV/ehqkej+jus/1xU0URaCX
	 x3dE8TQka2aMcU9UJPF/w6aWcDZyg1sRhI76TQ2xZZRwz90pJcduITxjDk4NwLMuPJ
	 gPVHOkMrOl1sqGMSnkCmrRB/2RtljjGUaA4D2PEe3vYgjxL0JeS6VkF4Qa1nSF8qvH
	 ar7mLSGwaDj+mkO4ldUCVGeoRc2zHs96XpaPPcKyU26ziQaztzHs3D+XGT5vTZzl9y
	 aGAus44Fw2jkQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so17425661fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:19:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHktoy0w8olTqweZIz6vh3sazaNf7WWm/tUOYLGcZqXEqj7Ok+27cMoeKxsjd5QMypdgqCf0f9wXAG3z2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHns/ZCdVrAtQuAonYUPI6ulRPs/VtGgYYw7gks/X63QQV097p/
	gxBcCRfKmnYTI0JjSWb7z5CZuDLaWIKqv5OafBH3U9bO+OdgEYC/YVaTzkMgtBrAqVNueb2v9x4
	vDMudvurHwtCxxBxXbY4Xv6c8At2MNzs=
X-Received: by 2002:a2e:bd06:0:b0:3b0:2b43:9671 with SMTP id
 38308e7fff4ca-3ba0d4082a6mr2968611fa.12.1797409162319; Wed, 16 Dec 2026
 00:19:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
 <oYWO2mrqSriK2pQE3wW81Q@sntech.de> <87a4m5tzwy.fsf@pengutronix.de>
In-Reply-To: <87a4m5tzwy.fsf@pengutronix.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 16 Dec 2026 16:19:10 +0800
X-Gmail-Original-Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
X-Gm-Features: Aa3M54ovIAnqvac52ToxJnfxIkzQUv2RI2ra-M3_kUqdO7MT9YIgS8W4_X6C2js
Message-ID: <CAGb2v66+T8uqk4x_JX9v_cV7Q0zcz3FFpEy4-ezwB80Tc1QSGQ@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: Freimut Diener <f.diener@pengutronix.de>
Cc: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:04=E2=80=AFPM Freimut Diener <f.diener@pengutroni=
x.de> wrote:
>
> On Di, Dez 15, 2026 at 12:47:43 +0100, Heiko St=C3=BCbner wrote:
> > Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalz=
eit schrieb Chen-Yu Tsai:
> >> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengu=
tronix.de> wrote:
> >> >
> >> > Remove the DMA properties inherited from the SoC device tree
> >> > to avoid unnecessary DMA setup for the designated serial console.
> >> >
> >> > UART2 is routed to the debug UART pins on the GPIO header of
> >> > these boards and selected as the serial console via the
> >> > stdout-path property in the chosen node.
> >> >
> >> > The 8250 driver deliberately disables DMA for kernel console
> >> > ports, resulting in the following warning during boot on the
> >> > ROCK 5T:
> >> >
> >> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
> >>
> >> You are pushing the operating system's decision into the device tree.
> >> Doesn't seem right.
> >
> > Yeah, the description is about a kernel-issue that is not hardware
> > related.
>
> Thanks for the feedback.
>
> If serial8250_do_startup() is the appropriate place to decide against
> using DMA for console ports, this seems to be expected driver behaviour
> and not an indication of a problem or misconfiguration.
>
> Would it make sense to demote the console message to info level while
> retaining the warning for DMA channel acquisition failures?
>
> This would still inform the user of the deliberate decision to
> disable DMA without emitting a warning on a correctly configured
> system.

I would go further and also demote the DMA channel failure message to
info level. There are platforms with dw-abp-uart that should have DMA
but don't have it wired up due to reasons (*cough* RK3399). It doesn't
impact actual usage so it shouldn't alarm the user.


ChenYu
