Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003880;
	b=PGGHKpMcRLAvLPPAl3hWPopXkVS3u6bXEfi5XtKvRSxCc/pSBQXOo6x1J2xsUSZoezru
	 mI15cvSAfWFLO+qp04MzXkhr9AlbkVbz+gQdjHuNJjGNH7AgegpSoy74kV1wILUhvjRmp
	 AINCiuGB3iDf9ylbQ76pjQlRLGtO3kw7HlBH+TBkDc6ylFsjHwIj0Qf/BT1wFNtCgNWFG
	 21O2n6inOyIpsZOk/RosTs+vYBpBDxtc0+QRD3Ok7sZFa2Klwb0Mr5AWZcwnLSje4P5iI
	 eoYHSdVNH5k6TbeVEhfuKlHtRXZd8bnhki7KW+YDEHv4Fytxi90ms+Ta9ESIQQzkngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003880;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=;
	b=Lk20hOL2OjDeIBJpLxJyjWrWUjLouEb5t8HptZD/VdBouuAq0S1jbwyZt/JbvmUBjyB+
	 hZ2lPyDpaOik8gTrqbdSIddvLM/a7KNe33MzXSmttqa8J41LpnAGa52VZpez+2E+7Ctsz
	 ka7Ne5/0w7Pzl3PeNi9CXkRhLY0ICswlik9HloaEeVmR5T+1w6iDgcymDKau5iLSoUSq1
	 1pRCwSdreSrxlWDoUaJnOIrbf7jxl0iXdnYEpDHiwl2obJNvyLQF6ex3gsb8oSqSFaU7b
	 2M6h+1yNSPBpNMhJk71csevvejOzstCP31LJTAr7QeJ2bmFvypVmH8tvEehOnb1Awfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Whc1BkdR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD3A606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD3A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Whc1BkdR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 77197C000A4;
	Fri, 11 Dec 2026 15:44:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5599C60223;
	Fri, 11 Dec 2026 15:44:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 849FF11ED0BBD;
	Fri, 11 Dec 2026 16:44:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797003872; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=YhOjr16tppq2w4cvAPydhdQAb6PLlWVvsGYshihffv8=;
	b=Whc1BkdR69nqJP8nuymzBqIIUNgr7B5ntPJFJT9S48+ARsKaIrtRIHXG7+K4yRniGozoVm
	i63LO8WumkO5P6Js3RZmBlTPZFqIglt4GN5RuYbaA+Uq2TvPJt42XMm6NAJpwaAqj6rX4+
	EdpYozR2fwiqAgeNiUom4naSpWzsWasAGvjjonfV7CgTe9Hibl0/03C6bZ8ZyYgXn9l444
	ka5vJ3MTgFgxWxVqrhC3RUh3CWmQ5ER8bZLkGjL6nowcwfKo7SHla0237RbuaJzetCaoPC
	Rk28pTD9eVi3pcjJaGhgOTSABP8kEA52o2DCeI7GjK/CBc0RiLYr6ik2qhfk4w==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Michele Salerno <mikysal78@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Michele Salerno
 <mikysal78@gmail.com>
Subject: Re: [PATCH] ARM: dts: marvell: armada-385-linksys-rango: fix wifi
 card resets described as LEDs
In-Reply-To: <20261023175302.2102555-1-mikysal78@gmail.com>
References: <20261023175302.2102555-1-mikysal78@gmail.com>
Date: Fri, 11 Dec 2026 16:44:29 +0100
Message-ID: <874icj3jqa.fsf@BLaptop.bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

Michele Salerno <mikysal78@gmail.com> writes:

> On the WRT3200ACM, mpp45 (gpio1 13) and mpp46 (gpio1 14) are described as
> the "wlan_2g" and "wlan_5g" LEDs, but they are the PERST# lines of the
> 2.4GHz and 5GHz 88W8964 cards: driving them low holds the card in reset.
> With a LED trigger on them (e.g. netdev on the wifi interface, or
> phyXradio) the card disappears from the bus, its config space reads
> 0xffffffff, and mwlwifi logs "adapter does not exist", "buffer is NULL for
> tx done ring" and "can't get hw specs" until the next reboot.
>
> Drop the two LEDs and describe the lines as the reset GPIOs of the PCIe
> ports they belong to (pcie1: 5GHz card, pcie2: 2.4GHz card).
>
> Link: https://github.com/openwrt/openwrt/issues/9517
> Fixes: 41c865209626 ("ARM: dts: mvebu: add support for Linksys WRT3200ACM=
 (Rango)")
> Signed-off-by: Michele Salerno <mikysal78@gmail.com>

Applied on mvebu/dt

Thanks,

Gregory
> ---
>  .../dts/marvell/armada-385-linksys-rango.dts  | 31 +++++++++++++------
>  1 file changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/arc=
h/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> index 4ab45f2..5209e06 100644
> --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> @@ -63,20 +63,33 @@
>  		gpios =3D <&gpio0 21 GPIO_ACTIVE_LOW>;
>  		label =3D "rango:white:sata";
>  	};
> +};
>=20=20
> -	led-wlan_2g {
> -		gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_2g";
> -	};
> +&gpio_leds_pins {
> +	marvell,pins =3D "mpp21", "mpp56";
> +};
>=20=20
> -	led-wlan_5g {
> -		gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> -		label =3D "rango:white:wlan_5g";
> +&pinctrl {
> +	pcie_reset_pins: pcie-reset-pins {
> +		/* mpp45: 2.4GHz card reset, mpp46: 5GHz card reset */
> +		marvell,pins =3D "mpp45", "mpp46";
> +		marvell,function =3D "gpio";
>  	};
>  };
>=20=20
> -&gpio_leds_pins {
> -	marvell,pins =3D "mpp21", "mpp45", "mpp46", "mpp56";
> +&pciec {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie_reset_pins>;
> +};
> +
> +&pcie1 {
> +	/* 5GHz card */
> +	reset-gpios =3D <&gpio1 14 GPIO_ACTIVE_LOW>;
> +};
> +
> +&pcie2 {
> +	/* 2.4GHz card */
> +	reset-gpios =3D <&gpio1 13 GPIO_ACTIVE_LOW>;
>  };
>=20=20
>  &nand {
> --=20
> 2.47.3
>

--=20
Gr=C3=A9gory CLEMENT, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
