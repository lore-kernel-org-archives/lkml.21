Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627990;
	b=hWju++/Di7Mygp5n7M7wCdY0mGq/npPDtcyEqSBi2pVbPY3L5NaQFP49SibsozmlxlBe
	 JWQH02QXrzQDm/0yyG/Zl0FqTXGJer1yBjg2zmrE8cx9Plvi5f6F+7qINaTSjJ3/EvXdl
	 ORneVRvjuRNR8F6WZi0eumCm6mios/CzpqSs2ULQLiAKjeV5wWKYZJEtl+HTwF54xkz1a
	 Bk7hyae0i9a6NjTIgddcxEzRIJkDc6Nm9/nSH198Vvl/WsxOLKPo2EjmjOaDWt31hfxRC
	 4wu67eKeI9uZX3IS9F9vOSHjqOuJONW26I8iLxQMPFFODamoBERrMBQ/qYDA+WANNqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627990;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=+VZ4QDgDBbelHDcZ0PO02BMGSNX3+w2ZOIWPiP0cj+w=;
	b=BSv8ZAuwPZUTxn1ovCvnuVj6O6BaNhZT/8EcQ1Ya7tegSWmqGxtG1ROw9lz3QfZla3QU
	 Tyan9oGPAsLbVMkMqkSNUgqArjPCilkV26P02HsSMsLxIVZ9BNYPsBb28LZF8JdRQYO47
	 H6ho2nMhlHkeG2A8EYclW5awF87IlF28Mj/Azd9m2qcJu7D4JYNoyXFTiT7ZifEE2Za6f
	 hzzeuKih5zpUIpaF8NTOSSYkK0NwoxHxP5t3joGNsHnk2a+3uhPy6iJU1jT09UCAKQqJu
	 qM455CJlUD7jPmkj+h5kZXOG6Ni2tO+B/xh+JTTYngWctJkY3t1taERnz6QsHQxnEmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=WSS2jXKz;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23F7606A31D;
	Mon,  7 Dec 2026 07:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=WSS2jXKz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796627987;
	bh=+VZ4QDgDBbelHDcZ0PO02BMGSNX3+w2ZOIWPiP0cj+w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WSS2jXKzDLVMlhbgnByLtryRyt9z5ck1iwCePASJsLvjHIyx+OYH5dq/u4c2SbBxX
	 HEAofEZIJ9o85lezDSCC2VL76DWFNycovae5fMr1ps5v8qEDTyMqiOr+4V/FmWyaP+
	 sq6BTahe4/z4Hcu93FEeye++hJbaRvVSzcBpgMVsoltakMQHzwMWvuS5l3nJgTkkOv
	 I/SOpS4bx173kJdPCq0MgxyMlPTYxeMXVkvGLL5WwyxsDdsF8ln1dEtsSgjHGg1DDv
	 WENOw4siG0ORGhW63W1XYjN5t1pkxjW6yZ5XphTMnREucV0tZ+U3TvflZbM+fRhvUh
	 6+pYxcpSPwwMg==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id B530660349;
	Mon,  7 Dec 2026 15:19:46 +0800 (AWST)
Message-ID: <333503127ea31e23726731aebaf4f06540c835a3.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>, joel@jms.id.au
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	ryan_chen@aspeedtech.com, billy_tsai@aspeedtech.com,
 tan.siewert@9elements.com, 	devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, 	linux-aspeed@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, 	openbmc@lists.ozlabs.org, andrew@lunn.ch
Date: Mon, 07 Dec 2026 17:49:46 +1030
In-Reply-To: <20261029231339.9497-3-prasanth.padarthi10@gmail.com>
References: <20261029231339.9497-1-prasanth.padarthi10@gmail.com>
	 <20261029231339.9497-3-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Prasanth,

On Fri, 2026-10-30 at 04:43 +0530, Prasanth Kumar Padarthi wrote:
> Add the device tree for the ASRock Rack B650D4U BMC, based on the
> ASPEED AST2600 SoC.
>=20
> Describe the BMC memory, SPI NOR flash layout, UART5 console, GPIO
> line names, graphics memory, and the EEPROM on I2C7. Use the EEPROM
> as the NVMEM provider for the MAC0 address and configure MAC0 with
> an RTL8211F PHY in RGMII-ID mode.
>=20
> Enable both ADC engines with 2.5 V internal references and expose
> the sixteen channels through an IIO-to-hwmon bridge for board
> voltage monitoring.
>=20
> Retain the SoC's serial4 alias for UART5 and select it as stdout,
> without adding a second serial alias for the same UART.

Firstly, apologies for providing this feedback when you're already at
v10, however:

All of what you've written above describes in prose what the patch
describes in devicetree.

Please rather give an overview of the platform and its use-cases. What
makes it interesting? What's motivating you to upstream support for it?
The answers to those questions are much more valuable as they are not
explained by the devicetree. If there are interesting links to
marketing material for the platform, then please provide them as Link:
tags in the trailer.

Andrew

>=20
> Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
> Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> ---
> Changes in v10:
> - Use the inherited serial4/UART5 alias instead of duplicating it as seri=
al0.
> - Consolidate root nodes and fix peripheral/ADC property ordering.
> - Keep ADC settings and MAC0/MDIO semantics unchanged.
> Changes in v9: enable ADC0/ADC1 and add the ordered IIO-to-hwmon bridge.
> Earlier history and testing limitations: see the cover letter.
> Previous series:
> https://lore.kernel.org/all/20261027034911.99482-1-prasanth.padarthi10@gm=
ail.com/
>=20
> =C2=A0arch/arm/boot/dts/aspeed/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0.../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts=C2=A0 | 169 ++++++++++=
++++++++
> =C2=A02 files changed, 170 insertions(+)
> =C2=A0create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d=
4u.dts
>=20
> diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed=
/Makefile
> index 6874b621d..fcb94e62c 100644
> --- a/arch/arm/boot/dts/aspeed/Makefile
> +++ b/arch/arm/boot/dts/aspeed/Makefile
> @@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) +=3D \
> =C2=A0	aspeed-bmc-ampere-mtmitchell.dtb \
> =C2=A0	aspeed-bmc-arm-stardragon4800-rep2.dtb \
> =C2=A0	aspeed-bmc-asrock-altrad8.dtb \
> +	aspeed-bmc-asrock-b650d4u.dtb \
> =C2=A0	aspeed-bmc-asrock-e3c246d4i.dtb \
> =C2=A0	aspeed-bmc-asrock-e3c256d4i.dtb \
> =C2=A0	aspeed-bmc-asrock-paul-ipmi-card.dtb \
> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arc=
h/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
> new file mode 100644
> index 000000000..522c4d53e
> --- /dev/null
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
> @@ -0,0 +1,169 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/dts-v1/;
> +
> +#include "aspeed-g6.dtsi"
> +
> +/ {
> +	compatible =3D "asrock,b650d4u-bmc", "aspeed,ast2600";
> +	model =3D "ASRock Rack B650D4U BMC";
> +
> +	chosen {
> +		stdout-path =3D "serial4:115200n8";
> +	};
> +
> +	iio-hwmon {
> +		compatible =3D "iio-hwmon";
> +		io-channels =3D <&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc=
0 7>,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <&adc1 0>, <&adc1 1>, <&adc1 2>, <&adc=
1 3>,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc=
1 7>;
> +	};
> +
> +	memory@80000000 {
> +		device_type =3D "memory";
> +		reg =3D <0x80000000 0x20000000>;
> +	};
> +
> +	reserved-memory {
> +		ranges;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +
> +		gfx_memory: framebuffer {
> +			compatible =3D "shared-dma-pool";
> +			alignment =3D <0x01000000>;
> +			reusable;
> +			size =3D <0x01000000>;
> +		};
> +	};
> +};
> +
> +&adc0 {
> +	pinctrl-0 =3D <&pinctrl_adc0_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc1_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc2_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc3_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc4_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc5_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc6_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc7_default>;
> +	pinctrl-names =3D "default";
> +	aspeed,int-vref-microvolt =3D <2500000>;
> +
> +	status =3D "okay";
> +};
> +
> +&adc1 {
> +	pinctrl-0 =3D <&pinctrl_adc8_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc9_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc10_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc11_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc12_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc13_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc14_default>,
> +		=C2=A0=C2=A0=C2=A0 <&pinctrl_adc15_default>;
> +	pinctrl-names =3D "default";
> +	aspeed,int-vref-microvolt =3D <2500000>;
> +
> +	status =3D "okay";
> +};
> +
> +&fmc {
> +	status =3D "okay";
> +
> +	flash@0 {
> +		compatible =3D "jedec,spi-nor";
> +		reg =3D <0>;
> +		label =3D "bmc";
> +		spi-max-frequency =3D <50000000>;
> +		spi-rx-bus-width =3D <4>;
> +		m25p,fast-read;
> +
> +		status =3D "okay";
> +
> +#include "openbmc-flash-layout-64.dtsi"
> +	};
> +};
> +
> +&gfx {
> +	memory-region =3D <&gfx_memory>;
> +
> +	status =3D "okay";
> +};
> +
> +&gpio0 {
> +	gpio-line-names =3D
> +		/* A0-A7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* B0-B7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* C0-C7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* D0-D7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* E0-E7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* F0-F7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* G0-G7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* H0-H7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* I0-I7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* J0-J7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* K0-K7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* L0-L7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* M0-M7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* N0-N7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* O0-O7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* P0-P7 */=C2=A0=C2=A0=C2=A0=C2=A0 "button-reset-n", "control-reset-n=
",
> +				"button-power-n", "control-power-n",
> +				"button-nmi-n", "control-nmi-n",
> +				"", "",
> +		/* Q0-Q7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* R0-R7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* S0-S7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* T0-T7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* U0-U7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* V0-V7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* W0-W7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* X0-X7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* Y0-Y7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "",
> +		/* Z0-Z7 */=C2=A0=C2=A0=C2=A0=C2=A0 "", "", "", "", "", "", "", "";
> +};
> +
> +&i2c7 {
> +	status =3D "okay";
> +
> +	eeprom@57 {
> +		compatible =3D "atmel,24c128";
> +		reg =3D <0x57>;
> +		pagesize =3D <16>;
> +
> +		nvmem-layout {
> +			compatible =3D "fixed-layout";
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +
> +			eth0_macaddress: macaddress@3f80 {
> +				reg =3D <0x3f80 6>;
> +			};
> +		};
> +	};
> +};
> +
> +&mac0 {
> +	nvmem-cells =3D <&eth0_macaddress>;
> +	nvmem-cell-names =3D "mac-address";
> +	phy-handle =3D <&ethphy0>;
> +	phy-mode =3D "rgmii-id";
> +	pinctrl-0 =3D <&pinctrl_rgmii1_default>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";
> +};
> +
> +&mdio0 {
> +	status =3D "okay";
> +
> +	ethphy0: ethernet-phy@0 {
> +		compatible =3D "ethernet-phy-ieee802.3-c22";
> +		reg =3D <0>;
> +	};
> +};
> +
> +&uart5 {
> +	status =3D "okay";
> +};
