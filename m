Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310039;
	b=0WUY7Xk9EIuB6ldXrE1RZqZOZOmmffAXpqMZqzM/Kylw415mKJaoI8uEOct7ScY5tBGb
	 lp5P3GiJk91R09DMufPdHii2qlEAeRcP5x05VEugdu5P196gn3/v2qKwgcqYf6OY5nV/z
	 Xip7mkp2qLpzkTx0xMQbO7vlsCoIEbk5ch6O6x4grCP3niyxXnRm2wOyShMAvA7+QIaxI
	 YjDLIcTIs81zIrGKTl1U7E8c97oAJEi5lc4yqcL83+lNKhqC8Td9EyFmNnBQpAVePePP9
	 YrHfa+6UDv60gQG5eizfqMOz+qTyRqtcE/zDIfqFxTdR6A/OAdGmRA9YsfpRaw6XBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310039;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ppOSj+RKAhpBauZwMlCPacX0ITNhVn52GvX0ZmT/EYQ=;
	b=z+RHfwTfozXcAVxAj1QvBJobQDxOf7LUO7X5VZP/39YOOJkx8RNB11ediXj7LjuJ959t
	 uXwcYvMrknzk/GtzK+FdOTg4Hz6ZQCDdBc7BQk7r7hBAXbZ2euFpACHEK/CHbs4XX2sRF
	 QG8YnwidMyER8YuMe+oDm3BXDzjhfwza0QgnZA/avwoYEUGf04OwccbAACrkd/nAZ6Ehf
	 R0jajufHHniwUBEiV1xyevo/Mi3Yk9yWFPKZOtF6togj+/8ttvhtb112C0pC0GXcMMyvL
	 diODuWxzgrIzSPXgNOrEtbxtg5witDbfh6gToxKdTGhDyw4LAVGIi896lYT4NT+Bkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MagLGzNJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00FC6072C69
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MagLGzNJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DA41F0089B
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310039;
	bh=ppOSj+RKAhpBauZwMlCPacX0ITNhVn52GvX0ZmT/EYQ=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=MagLGzNJe7FIcFJTEfHMad26KpbSidBIzjvZofBAaw4qnSYazWNuBDd9zcJR4E/LD
	 j1azwUDTd3O4el+zcgEdZqUx0CV5b3bf53Y3ZHW4y8/91jsvkdxooyrYgroPB2OxWY
	 k+7SxGUCLcIHgTx6xBlTbUXDwR6CPhBFVn7iDFIBV+MSg30QxPrUSFqXXymmoZWqhB
	 aVZn3KRI7dEelXhs/+OkXz1I5l2xKmSi/GKJ3NxH5shjutGs06mL4N0ltxiOLM+x+6
	 7vR8fAff75s0RbnirvURJZikMEEiGDMVXKZV2VNLd2IPhOTtKPerhCW/rgSYrv3Md2
	 4vejOHe+I9NHA==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so125595631fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:00:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF7fR3IOQIOAH1DgTj6iE1t1+ibOy7CIcjiXOeAfwkBMfiSfzhCyB5n/dhtkzZgaDXU2W4zjzlIO1aIn+8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+61+/Io2G4lLQxM0hzaPn4RSw3yZQ3GMQGBW5DovvmsK7szfvt
	pCaWhTZ9ikP0EEJ9cw/2YcQR4VGV/ZPjyDr3DaaJ43byfjC62fsw/ZxosPdWghoLrKHhplru1XY
	VZeEJXdTlASKDgsmf4wmlOMhokverckI=
X-Received: by 2002:a05:651c:421c:b0:3ad:f19b:f8e5 with SMTP id
 38308e7fff4ca-3ae7f9f45cdmr104506541fa.17.1796310037753; Thu, 03 Dec 2026
 07:00:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-3@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:00:25 +0900
X-Gmail-Original-Message-ID: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
X-Gm-Features: Aa3M54rpFFRNqqjpw_KhKV_OasMjDL0PegyMd7hsoDNdWqayTjxd5PLG1cEpZsA
Message-ID: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:35=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> Enable the serial console, PMIC and microSD slot for initial Cubie A7S
> bring-up with vendor firmware, using the new common A733 description.
> Describe the oscillator inputs and power tree using the Radxa A7S
> v1.10 schematic, sheets 4, 7 and 8. Keep the boot-critical supplies
> enabled. Sheet 4 shows VCC5V0_SYS feeding DCIN and the PMIC PS output
> feeding the buck inputs and UP11. Set DCDC9 to 1.240 V, the boot
> firmware selector read back on the board for the ELDO input. Keep
> ELDO1 enabled at the firmware-selected voltage while the VDD2L range
> for the fitted memory is being confirmed.
>
> Use the Radxa 5.15 BSP CPU and GPU OPP envelopes for DCDC3/5 and
> DCDC4. Use its regulator readback for DCDC2, BLDO1, DLDO1 and ELDO6,
> consistent with sheets 4 and 8 and the VCC-MCSI entry in the A733
> datasheet.
>
> Allow 0.50-0.60 V on DCDC6, covering the 0.50 V LPDDR5 and 0.60 V
> LPDDR4X VDDQ options on sheet 5. Allow 1.05-1.10 V on DCDC7,
> covering LPDDR5 VDD2H at 1.05 V and the 1.10 V DRAM rail shown on
> sheets 4 and 5. The BSP readback was 0.56 V and 1.08 V, respectively.
> Both fall inside the bounds, so those selector values can be kept
> after DRAM training. Set the LVDS0 supply to 1.8 V per the A733
> Datasheet v1.00, table 5-2, and leave its enable under consumer control.
> Omit the unused UFS and codec regulator nodes (schematic sheets 4 and 6).
>
> Use SWOUT2 for the card and the Port F VCC-IO path (sheets 4, 7 and 13).
> Firmware must select the 3.3 V PF path for use with MMC0. CLDO5
> supplies the separate 1.8 V input. The controller uses fixed signalling
> with no VQMMC regulator and advertises no UHS modes. Describe the
> active-high card-detect line on PF6 and its pull-down.
>
> Add the PM2 power and PJ26 status LEDs, and the BL24C16F on I2C0 as
> shown on sheets 7 and 16. The EEPROM is at 0x50 in Radxa's 5.15 DT.
> PC7 drives an inverter that pulls the EEPROM's write-protect pin low.
>
> Keep ALDO1 always on for Port L, which powers the PMIC's own bus.
> Omit the Port L supply phandle, as on the Cubie A5E: requesting
> it would require the PMIC regulator before the PMIC can be reached.
> The A733 pinctrl voltage-mode fix is required for the bank supply
> connections.
>
> Link: https://dl.radxa.com/cubie/a7s/hw/radxa_cubie_a7s_schematic_v1.10.p=
df
> Link: https://github.com/radxa/allwinner-device/blob/6d911d1582dcccdb5a4c=
38be8d3c1ee851019795/configs/cubie_a7s/linux-5.15/board.dts#L372-L384
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since v5:
> - Distinguish the 5 V DCIN supply from the PMIC PS output and rename
>   the fixed LDO input regulator. Rename and move the 32 kHz clock.
> - Order the regulator nodes, set DCDC9 to 1.240 V and omit blank
>   lines before status. Keep ELDO1 without voltage bounds.
> - Remove cap-sdio-irq since sunxi-mmc already sets MMC_CAP_SDIO_IRQ.
> - Norman's v5 hardware report is linked from the cover. The revised
>   supply graph and DCDC9 constraint still need a hardware run.
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 333 ++++++++++++++++++
>  2 files changed, 334 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index da39f02252d4..9d1e740ff19e 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -69,3 +69,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-a527-cubie-a5e.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
> new file mode 100644
> index 000000000000..98a878a2d739
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
> @@ -0,0 +1,333 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
> +/dts-v1/;
> +
> +#include "sun60i-a733.dtsi"
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/leds/common.h>
> +
> +/ {
> +       model =3D "Radxa Cubie A7S";
> +       compatible =3D "radxa,cubie-a7s", "allwinner,sun60i-a733";
> +
> +       aliases {
> +               serial0 =3D &uart0;
> +       };
> +
> +       osc32k: clock-osc32k {
> +               compatible =3D "fixed-clock";
> +               #clock-cells =3D <0>;
> +               clock-frequency =3D <32768>;
> +       };

Alphabetically, "clock-osc32k" should come after "chosen".

> +       chosen {
> +               stdout-path =3D "serial0:115200n8";
> +       };

[...]

> +       reg_ldo_input: regulator-ldo2v5-input {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ldo2v5-input";
> +               regulator-min-microvolt =3D <2400000>;
> +               regulator-max-microvolt =3D <2400000>;
> +               regulator-always-on;

Apparently we do not need regulator-always-on on uncontrolled fixed
regulators. The OS should just notice. Linux does. So please drop it.

> +               vin-supply =3D <&reg_ps>;
> +       };
> +
> +       /* AXP318W PS output, routed back to the PMIC and to UP11. */
> +       reg_ps: regulator-ps-output {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "ps-output";
> +               regulator-always-on;

Same here.

> +               vin-supply =3D <&reg_vcc5v0_sys>;
> +       };
> +
> +       reg_vcc5v0_sys: regulator-vcc5v0-sys {
> +               compatible =3D "regulator-fixed";
> +               regulator-name =3D "vcc5v0-sys";
> +               regulator-min-microvolt =3D <5000000>;
> +               regulator-max-microvolt =3D <5000000>;
> +               regulator-always-on;

And here.

[...]

> +&pio {
> +       vcc-pb-supply =3D <&reg_swout2>;  /* via VCC-IO */
> +       vcc-pc-supply =3D <&reg_cldo5>;
> +       vcc-pd-supply =3D <&reg_swout1>;
> +       vcc-pe-supply =3D <&reg_bldo1>;
> +       /* PF uses VCC-IO at 3.3 V, with CLDO5 as the 1.8 V input. */
> +       vcc-pf-supply =3D <&reg_swout2>;
> +       vcc-pg-supply =3D <&reg_aldo1>;
> +       vcc-ph-supply =3D <&reg_swout2>;
> +       vcc-pj-supply =3D <&reg_swout1>;
> +       vcc-pk-supply =3D <&reg_bldo1>;
> +};
> +
> +&r_i2c0 {
> +       pinctrl-names =3D "default";
> +       pinctrl-0 =3D <&r_i2c0_pl_pins>;
> +       status =3D "okay";
> +
> +       axp318w: pmic@36 {
> +               compatible =3D "x-powers,axp318w";
> +               reg =3D <0x36>;

> +               interrupt-parent =3D <&nmi_intc>;
> +               interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

Use interrupts-extended. One line vs two.

> +               interrupt-controller;
> +               #interrupt-cells =3D <1>;
> +

Drop the empty line.

> +               aldo156in-supply =3D <&reg_ps>;
> +               aldo234in-supply =3D <&reg_aldo1>;
> +               bldoin-supply =3D <&reg_ldo_input>;
> +               cldoin-supply =3D <&reg_ldo_input>;
> +               dldoin-supply =3D <&reg_ps>;
> +               eldoin-supply =3D <&reg_dcdc9>;
> +               ips-supply =3D <&reg_ps>;
> +               vin19-supply =3D <&reg_ps>;
> +               vin23-supply =3D <&reg_ps>;
> +               vin45-supply =3D <&reg_ps>;
> +               vin678-supply =3D <&reg_ps>;
> +
> +               regulators {

[...]

> +                       reg_swout2: swout2 {
> +                               /* VCC-IO to the console and microSD. */
> +                               regulator-name =3D "vcc-io-card";
> +                               regulator-always-on;

Shouldn't the pin supplies handle the dependency though?


Thanks
ChenYu
