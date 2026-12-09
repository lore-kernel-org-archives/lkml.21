Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826208;
	b=ydNyk3bfyB0ukkHm0gZ8D1A1J7LTb/Ag962YA/eP6OWkq72FDDKeIkRJ9DkILT97Phux
	 lMlHMMhp1B82VxBmFftGZXtf1W7St8IiRY2VCtfj5CHa2+yEwx9/2e4lVkDlZ4KrhHCbj
	 Dpddo5NXDStMkS2OqJEZxrlYFFKKWio1AJk7y3cR4ICws4AU1qYDU5uTgbA56dUXjv31D
	 OecpdTEj6DZ+DQjMFX7nob4mclObL8f5Hu1Lcz6aDBmlQtJrA/AawrEzhCYrcK6advD33
	 9Nf64usqWB+g3KWMLLhpFEIWTBEdrSPG4buNv01qX2A++VueoplY6TbB4F1SAg7mXqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826208;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XEuilQNF1cL377PgKp+Uj7pLPLw6tmaGhQNt1qFgsUw=;
	b=t1CAqEeI1h1BqHcRgSwpBMFs5UKzB8VVKeBQgBCVWh89wNFBeu9EEW1++xRbMf0QT7Ml
	 eyEsIxKxjqwL6ENu/ofWkTYT5UQ+5MYmmcfrZmuHMCNRhmwZP94mcHpTZoYUVGmNK+B00
	 wfNiOVAUfXUs/u5hWkYYjYiJAA3OjvgbkivihKW14Yl2uAuWaa/MCdHPjZ319gVPurOX/
	 H+7YzvD35FUSDwizuYc55t0H+bXla3Q0RJgcisF7ebVkDu3FkeaH7j2YUYtX+O5rmbyod
	 bAcT7Ife067LGOz20HXez5pzdtumwHgBlIhoJJSiwsIIQePnNzUedydIVsQHmy5N9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HovEwJGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F59F606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HovEwJGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AFC61F00A04
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826208;
	bh=XEuilQNF1cL377PgKp+Uj7pLPLw6tmaGhQNt1qFgsUw=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=HovEwJGiY6Y1wzMxYTRfhy5EIG5NSLU8k4lsk1BeUOgbABjaQkgq2ZEHbkjCs7JbE
	 YyTUKpG2MKn2bBr1U+BGkM8ReJGjEuseuSmRHZyg3RtROoEQmNLJVKBaEERSKi84C6
	 JZJPKDkp8s3wEFn4mC/aMlCCydgwUaPN7TYhnMl3g7jVHwYdf/SFiZHierjtV3Ml7h
	 yqZgNY2lqWERmGOYXBj+8uql1ECx6tzcL4sJBzsQSTHc9v0GgogyODdEpTBh7YYQNi
	 pB1Lzs5V6uhJzCHYjiV0x5Kr2kLFMEcZYJkMzQxJLpRUMm0XC+NaghuorwIiYhoDaU
	 C2WFsABan+dHA==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso8856381fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:23:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHyfYYJ2siRjlfkX3nfF31aaWQUnTOc5e5Nok9xUkAEhAmXqv9dmDnCHQ06kBKUeMCM0vNtGwqQchMbVis=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl8xgxOQjOSCTY1BWz6TUzkVBT3/GzfmWFhQV2yL0S4fm/egYM
	RiuQ0X1eMCaj+BhBd6cfoQI9Bq+FhgeuYi/cByqpp5BT86ziL83sNFlWYFbT33myjG4j9z6zT4y
	BCAp1NmjCiiooreJcqFj27ZRiAXZowvI=
X-Received: by 2002:a2e:a99f:0:b0:3a3:3170:5420 with SMTP id
 38308e7fff4ca-3b044595cf2mr7099541fa.3.1796826206534; Wed, 09 Dec 2026
 06:23:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130052956.216825-1-alastair@d-silva.org> <20261130052956.216825-3-alastair@d-silva.org>
In-Reply-To: <20261130052956.216825-3-alastair@d-silva.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 9 Dec 2026 22:23:12 +0800
X-Gmail-Original-Message-ID: <CAGb2v67ZSrsgpBojRAE08QWvBeiHY=o2A4Cv=W8JbukRyOhvwQ@mail.gmail.com>
X-Gm-Features: Aa3M54osC6erGYVgE1Mdo8-Xgbiz3HiPjn6OipQg-pSyh3tsGwXZ7tCc19jtAVI
Message-ID: <CAGb2v67ZSrsgpBojRAE08QWvBeiHY=o2A4Cv=W8JbukRyOhvwQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro board
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>, 
	Enzo Adriano <enzo.adriano.code@gmail.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:30=E2=80=AFPM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> Add the initial devicetree for the Xunlong OrangePi 4 Pro board.
>
> Enable UART0 console, SD card (MMC0), and the AXP318W PMIC on R-I2C0.
> Omit audio, WiFi, USB, and Ethernet for follow-on series.
>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  arch/arm64/boot/dts/allwinner/Makefile        |  1 +
>  .../allwinner/sun60i-a733-orangepi-4-pro.dts  | 72 +++++++++++++++++++
>  2 files changed, 73 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-=
pro.dts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index cdeb966031ee..199ce022d94d 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -72,3 +72,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.d=
tb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-orangepi-4-pro.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts=
 b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> new file mode 100644
> index 000000000000..68ad09bb5d3b
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-orangepi-4-pro.dts
> @@ -0,0 +1,72 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/*
> + * Copyright (C) 2026 Alastair D'Silva <alastair@d-silva.org>
> + */
> +
> +/dts-v1/;
> +
> +#include "sun60i-a733.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>
> +
> +/ {
> +       model =3D "Xunlong OrangePi 4 Pro";
> +       compatible =3D "xunlong,orangepi-4-pro", "allwinner,sun60i-a733";
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +       };
> +
> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };
> +};
> +
> +&hosc {
> +       clock-frequency =3D <26000000>;
> +};
> +
> +&mmc0 {
> +       bus-width =3D <4>;
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>; /* PF6=
 */
> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

Add &pio and add all the pin group power supplies.

> +&r_i2c0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&r_i2c0_pl_pins>;
> +       clock-frequency =3D <400000>;
> +       status =3D "okay";
> +
> +       axp318w: pmic@36 {
> +               compatible =3D "x-powers,axp318w";
> +               reg =3D <0x36>;

> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Use interrupts-extended.

> +               interrupt-controller;
> +               #interrupt-cells =3D <1>;

All supplies should be listed.

> +
> +               regulators {
> +                       reg_dcdc2: dcdc2 {
> +                               regulator-name =3D "vdd-cpu";
> +                               regulator-min-microvolt =3D <500000>;
> +                               regulator-max-microvolt =3D <1400000>;

The schematic I have (from Orange Pi website) shows this at 0.8V,
powering VDD-SYS among other things. 0.5V is definitely too low, while
1.4V is likely too high.

> +                               regulator-always-on;
> +                       };
> +
> +                       reg_swout2: swout2 {
> +                               regulator-name =3D "vcc-io-card";

And this could be named vcc-3v3. Since it just provides 3.3V to a lot of
things. And if you have this, then you also need to describe dcdc1, which
supplies swout2.

> +                               regulator-always-on;
> +                       };

Please describe all the regulators. Either they are used, for which you
need to add constraints, or unused, which you add an empty node for.

The schematics should show what output connects to what consumer. For
the SoC, the datasheet gives recommended voltages ranges for each power
input.

> +               };
> +       };
> +};

Missing 32.768kHz crystal for the RTC. Add it now so the clock tree is
correct.

And you can consider adding the LEDs and external RTC. Any other additions
that don't require extra bindings or driver changes that haven't been
merged, you can fold in directly.


ChenYu

> +&uart0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&uart0_pb_pins>;
> +       status =3D "okay";
> +};
> --
> 2.53.0
>
>
