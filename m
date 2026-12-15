Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335275;
	b=pEKfDqd5NNw1jnY2NAxbaAp3wjHZ65TQPPZeS2YX28ebHyUlJKvSOrqfxF7jqtTwJgMR
	 QkvyCAX15Ierr4lHZyBWARoRCrBz4xN5TLjZdQoF4c9TmiR8++S03DYDumuVEsT+O1D2P
	 gXDqC8do3ti4doVI7q7onmdVm6/ANiNNcl4TrDMx5GKiaGQiVZD93vH36UgTYm5PSjZvl
	 78UtNdMW7Qr+69YOWMxXF42eoHzjBtIgQAGV/soN9KhSQfcPceItCe13YwlkvwAwv1rvd
	 olhTAbbHs65MWuLTmC4+EOjVJoipujXFVhUM9A4WJjU6PmZcXoAqx/xHLj9UoU9aOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335275;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=mKnTGqcUFZtGc1h56HnIKkFU3M0wmJ0ch4E+wrbq8XE=;
	b=hcElfq4DSbvlTPULB1XjLBrMxt/mxEaMl1YJ/FxyISIykyOfCKpnwy22DAT94uA4wCm+
	 PLGM00zEWI0ICcougFy5ZxIRc7kH1dvFhhlp+6vQlWjrq3N+T8NN9RXtPjUGCsOiFbZjS
	 fntzAnubXtmonyCLu6qKAHG4XnreBEaJ2RUCBEQnfYPhStDzva170eLp7XupqcKwPfygS
	 sk5RjZomg+zFr02T72cD5m24kas5q+gqpc/o47zootWNjjdavvTLKFoNRFxH24abPlkGV
	 noAfWJWZq76SFu5s1t52zvhe8qXQqRq0IrYckZCX+n7RTy2j6778q8a4g1SY0IHV1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wvytTm4s;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D81A606A31D;
	Tue, 15 Dec 2026 11:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D81A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wvytTm4s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=mKnTGqcUFZtGc1h56HnIKkFU3M0wmJ0ch4E+wrbq8XE=; b=wvytTm4sBc6Y/uzuehnW4FuRfs
	g45VI9opLJOloC/2NdjBlxqMvQQJ1zYLVaAOo2jDetZNiRwwVenjaU9E29WknM7OHxOd7di1l+967
	yVY1e/P5JEp4S6AbBcG/HYrrGnocpM/sw8FcRKUw1/yny1AXTmQ0RRuzr7FPBjOq2TaBRKovdoYH8
	Lf0TTZRcUTIhQ/mefDyJU3dQ4lK575OVt+a1ROwsF7XYcJapcCFJMtmFNmzU2YWIJQuDddKJariso
	J/TghPOawFE17WZH1Rlh66b1JBXotK12jFZoeWmjJy2EduzlaLON2M/U5GacJAC22dHuATAD0x03q
	DA5uzVng==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Freimut Diener <f.diener@pengutronix.de>, wens@kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC] arm64: dts: rockchip: Disable UART2 DMA on ROCK 5B/5B+/5T
Date: Tue, 15 Dec 2026 12:47:43 +0100
Message-ID: <oYWO2mrqSriK2pQE3wW81Q@sntech.de>
In-Reply-To:
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
References:
 <20261215-rock5x-remove-uart-from-console-v1-1-944c7d6df7e9@pengutronix.de>
 <CAGb2v6773pQeU1kYPxrU5kybhTTrM3CerBxsfJHz4uaUDo=-=w@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 15. Dezember 2026, 12:23:12 Mitteleurop=C3=A4ische Normalzeit =
schrieb Chen-Yu Tsai:
> On Tue, Dec 15, 2026 at 7:17=E2=80=AFPM Freimut Diener <f.diener@pengutro=
nix.de> wrote:
> >
> > Remove the DMA properties inherited from the SoC device tree
> > to avoid unnecessary DMA setup for the designated serial console.
> >
> > UART2 is routed to the debug UART pins on the GPIO header of
> > these boards and selected as the serial console via the
> > stdout-path property in the chosen node.
> >
> > The 8250 driver deliberately disables DMA for kernel console
> > ports, resulting in the following warning during boot on the
> > ROCK 5T:
> >
> >   dw-apb-uart feb50000.serial: forbid DMA for kernel console
>=20
> You are pushing the operating system's decision into the device tree.
> Doesn't seem right.

Yeah, the description is about a kernel-issue that is not hardware
related.

Also it seems nobody has reported that UART/DMA/flow-control issue  [0]
for the RK3588, so it seems they also fixed that nowadays?


Heiko

[0] https://lore.kernel.org/linux-arm-kernel/CAMdYzYpXtMocCtCpZLU_xuWmOp2Ja=
_v0Aj0e6YFNRA-yV7u14g@mail.gmail.com/


