Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335517;
	b=ulLsHeUHQJ2bqT+FN9bBF8NRV7EctTvuli/gsZP/9C2NemULSGq+lHgp9SiL+sbiDPyT
	 hMfEzsiphxVEN3NJsM1uL3akkS69CLMhmaEGS/5gV0AY59mhM9dGZHvoeBZWJIzrHvLd3
	 KMIYbCTw2QaKJk3W0ARwg/0iUvCiab6NCWPQ0ntuVrbdDm3T/76L5cUKiYGsmV2vK0kOw
	 YjR1Jn9bVvvHOHWow+mTELkn6mJrgU0u3VDjaO1Qy4uKJrMrNsbTlmYTzelp/aa/54jDj
	 iclby1Q+GtjNPvtDYn4z9uL1RsjLkGHB0WyTKog0svhlfPeae95rwMR+pmYWyL1C3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335517;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	b=j4iMiL1UgOEEXN62YjYNzrMEd40kZJTKkEoZ3jQgrOmGpCdWYuYAW+T/bvmMINO8hqpn
	 dPKV6kk2xgwQ2Y4JO5LvHWj/iobSdzHs9WMHhaLXMCetm3o1aUDMdU2tmVD2AmHx/TtJi
	 afA0ajHrBCjQx96YW1HkB4lXwNmWKpAd9z8wDgNn0doKMY5+0LyhgBqqxarRJA3ivL/4v
	 pl0cu5pWr19CAPiBg0W09VzakP/mPOHNxnBGScx6D3KkVTHpi1RXq6k9w7UEJJsydTo6L
	 wjS5H/+XO/dxa8fhimbC9GT65EZD5nog1CU/fmnboK11UkhonalOF0LkkCqJzPEVknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F280606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b+3lNdZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0EFC1F01569
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:51:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335516;
	bh=fG84wS4rrNAhI6dltlBaFVdsQx7HALiqq7oTKYMZgfA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=b+3lNdZpgs8wR09N5EOnpATpf0EK4dfdVXsOUhQIa0vRo3mF7N0F4wEhFLb2paDDg
	 4oZGWXz878c/JGjH3qzQoIjmc6faBF+6KfH06TOt2RWBYncpwfepSLkL7DpGQSD4Oe
	 47zSNW+/IBstFwpYK8I+vPclNOzozzqCYQ+7eVw+rBZksRonxIn0Ktgfc+hlF3NYL0
	 vTGEV9ehcUkz5gd1T2u0F3ekzgbyLBDEcad5mN4IEVdvVHl08H6v3zAO9QJHV9Nsn7
	 9bw+TSq58TP9Rj8Ik+ISk0TL/MvpzN4IMRJiTXrYLaNBl34AgeXIAQjBixrpDE2+MZ
	 wsb9Kz9jwKafw==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso589528e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:51:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFB3MsgJk4RaVOQAt6TZi+sLkjCx0rOmRqMmk0DOLAUWktB33i09W0VyX9nAa2JCDEyhn4vQG8UFECs+TY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/bmFYtdmayQD5fSzV1JCppHT5spPMQoA9H2xxC6EQq7sw4ezb
	HsWE/dljFZESJ9mnjoUHqPdNWXV2Eq4GzespmZjDvYsqaR82AV8lCNSGEsKdGkHZt6TGyfn5BGI
	2ngkmr6YKRgnj5D5O97DWLeYrAUcWjuo=
X-Received: by 2002:a05:6512:3d94:b0:5be:5222:5611 with SMTP id
 2adb3069b0e04-5c5189659bfmr2510018e87.39.1797335515273; Tue, 15 Dec 2026
 03:51:55 -0800 (PST)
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
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com> <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 15 Dec 2026 19:51:43 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
X-Gm-Features: Aa3M54psUsmJWBVsI66DLz0Ddcxhaz3iLPui1IXIlQ0z_uIyjDpC6F7sqs7zNjc
Message-ID: <CAGb2v67tA2BOD6JaUXXHLFq9ENYKuVGbsSaa45ox5RKEhCsp8w@mail.gmail.com>
Subject: Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Freimut Diener <f.diener@pengutronix.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:47=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de=
> wrote:
>
> Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzei=
t schrieb Chen-Yu Tsai:
> > On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengut=
ronix.de> wrote:
> > >
> > > Remove the DMA properties inherited from the SoC device tree
> > > to avoid unnecessary DMA setup for the designated serial console.
> > >
> > > UART2 is routed to the debug UART pins on the GPIO header of
> > > these boards and selected as the serial console via the
> > > stdout-path property in the chosen node.
> > >
> > > The 8250 driver deliberately disables DMA for kernel console
> > > ports, resulting in the following warning during boot on the
> > > ROCK 5T:
> > >
> > >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
> >
> > You are pushing the operating system's decision into the device tree.
> > Doesn't seem right.
>
> Yeah, the description is about a kernel-issue that is not hardware
> related.
>
> Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
> for the RK3588, so it seems they also fixed that nowadays?

There's also a crazy ton of 8250 patches on the list. I'm sure if it
hasn't been fixed yet, it will be.

> Heiko
>
> [0] https://lore.kernel.org/linux-arm-kernel/CAMdYzYpXtMocCtCpZLU_xuWmOp2=
Ja_v0Aj0e6YFNRA-yV7u14g@mail.gmail.com/
>
>
