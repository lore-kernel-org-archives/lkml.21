Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813985;
	b=dXQL95jv69B8GGtYlH1EVrv1+LnLYxCPaGv+VvSBBq35D/+QPR8/gvMycOy+1WPARb8G
	 nkLanTcYgjthwK4xxGIlLe0JQeyGYvH2fi0/1KGKr1Z5EHjULYXgXeN9qisdmZupId79k
	 p2mhDERxMTRHsus0k1g8myiYbL8Ar2ID9PNj+haIOlmxQ37esLGrQ8N3wZP8cF0JJxR4+
	 SQpt9Hk89L+fVz0nvZtc7LXi8iwSkutY6bpZHLA+bjn1Had5k3T6d33474a8arD5+SvBT
	 YKhwaa6WMKkG/shJ5Z5jm+ZLG8Tw78lUd2suISETQVjgIP2qX2nyhsYU5NTAH6C59rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
	b=fhkLucV8ypk8447yIcrnjmMzq5mBU5ZJ+AA1LbhrXWdcs3fwgN4NCvIjGpZBXmUBVffI
	 +Snn5pqYa3QKPsQX2exFtmGxu97A+g/4VygZruNp7ttMnp6br0h8SoSGXrbdLvCB0AiXz
	 Q7Q314ajUmn5+VRPgZ8oehajDdD/teQPm2QByjfUN6+nCKCkcJZc8hfekQYUDB4ZLh1pL
	 vYnokNkIKMikgHgiapFSvWDvg5++kniTfvDj56eNq66sScJch2XGiuni3R/mI5hMAlfPz
	 jeM86Bc+LyRX7AeyuHAQSEXOfsKe1IXIGSY3kFbfum8FZzRYAlUrECMLYRzEeUz+lKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g63+SavM;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3864A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3864A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g63+SavM
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1712858b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797813984; x=1798418784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
        b=g63+SavM7wj5cmf2WKJPmnY7pkz2PyCc80ZLJgNwTz26qPT9xVytUYqEmVzKm2gSXt
         Rd5ZAZTtUZNLQnxxo1HdIYTSjZOMDj+7c2s0pCbOoW5rqhNYEiOzdk8D4Pm/7SxkO34A
         LeoJ999ZATgeIvjPpwhP5JnPuMekWklVU4Tu+Fg6bk4OglF1g4IX0VtJviCVIBf/aUn/
         I0uWkWa+9Vbzx9T6y5zMBdDGeq9UN3EdBP5cZTlRTMrGKjpHCVdz2yreLP79VB9QsbyN
         bRwwbP7MtAkDnYQI6yf/Af9kdh/AnspghFaQFgOe3GrZQXYxwyhY0sgBfbtD3kcREx6d
         8R+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797813984; x=1798418784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ds/500kLY1j0kQYkQazUTL5D+isaZLUmYbSnVbPfBjk=;
        b=PivccFKycjSsUM9P6949Zg5oVMdj1Pb9ls1rVM7vxL2CrDeXdyJHiw2VRy1RsVRyMJ
         Te/BSR9i1t/p6KfGavP8Eks65SVrV1Pv2NKMAFg1tMIoOqMSDM+1vAW6W+q46pV0roxx
         VBbbZ/wB5UmniHis1saPsoKY1s2tnHFxOy0Wux6NkA+AFSzoMjrNBrx5r8riV/5Fx1uY
         MNuem5YHC/xiPGDpDCV2TvzyfYd3vWfMUDW/gAtBg6BJFJoL7NBdb6x7EbbDz+aPOAy4
         OKPa3CZzHuCcIKcUG0bKHoRyicb61XW2VtBPOZiM1QlyLsLde5lH8LZpUWnqrZuTee98
         ++XA==
X-Forwarded-Encrypted: i=1; AL+hErGZr+Hja/JVp2Tc5OpSE2G0naZrj+EvQaRbPnMkCzHBh97bo1xuC3NVSfUGteWn+Ib7P2O8nn4VYcPEdEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbZ0U1TnyPjf9aooH87LeJe57Oq2fT4Dln2Ucx0PAPfzX8gJL7
	zVD+A7SqLtsakfDhlSQ1rfff1s2Ww2rXF/0XuBw25D4CRjJs1YtuTGtW
X-Gm-Gg: AZFdTZcUc7wj5qJthRsM7uPkTgVdjA4hNMJ0/MhpPVX4x5GXK5GIHOqwxJjQNkQZHgS
	RjsHk5PZiZCIFcXWKeM8tTVQ1pOYo9FPvtHEnxrzBw+eQdVhlAJXSEcPOsU/gISYHH6B2j2eA5q
	myIta2LZOXB8p+xwWQFRkAfDJfjCjQkw3bD1fULJLfXGitTRf2k9RXXcdoTbKf6joChrFbaaa7C
	WsF1xA3LkJAeCi5uFB8VR9o47gorr6fOOfD9hnYz6Z0agIVUB9Hywd4hBZX1goWZa2NjKlFiG6F
	aevEYfl42Hz1RR6fZ8BeTrwTRkXK6j3yLyyeEkVxcfUuq294X87WL3d1lqnsH+3od9NYJpd8J+h
	XCoGkOuZGVgQG/HP6HCM1gyrblUOIYhFO8OHu6bJ3VVtVbEhXOP6CAEqojj+5UHuU/iWnm2GSLL
	URpzDUOnN4UnQ/UMU8o9grmZ1Z+uDeEfLljwhPCT+Qj7Zb0/gTvl5sJqP/PU2RJ293u/f7utH2A
	XNEariCboLlxU0BxV328i9Xstat1QG2DvYD1a/oiffvlOoJC3t2Bq3ive2EeHxMVs6edL8UH/Lk
	hldjgUG4tuY97Jx2sD/+9cdMbblSL6USREKc5ur8Qg==
X-Received: by 2002:a05:6a00:929b:b0:8e2:a5ee:b3b5 with SMTP id d2e1a72fcca58-8f246089db3mr4256784b3a.15.1797813984537;
        Sun, 20 Dec 2026 16:46:24 -0800 (PST)
Received: from archlinux ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm4023698b3a.37.2026.12.20.16.46.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:46:24 -0800 (PST)
From: Mikhail Kalashnikov <iuncuim@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: allwinner: add WalnutPi 2B board
Date: Mon, 21 Dec 2026 08:45:33 +0800
Message-ID: <a7ccdd4833ff3c6f44e57d7865192d48bd7481b8.1797812116.git.iuncuim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797812116.git.iuncuim@gmail.com>
References: <cover.1797812116.git.iuncuim@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The WalnutPi 2B is a single-board computer based on the Allwinner T527
(sun55i) SoC.

Hardware summary:
  - Allwinner T527, 8x Cortex-A55
  - AXP717 main PMIC and AXP323 companion PMIC
  - LPDDR4, eMMC, microSD, 8 MiB SPI NOR flash
  - Gigabit Ethernet with RTL8211F PHY
  - AIC8800 SDIO WiFi and UART1 Bluetooth
  - Onboard WCH CH334 USB 2.0 hub on EHCI1/OHCI1 (three ports wired)
  - USB-C OTG (EHCI0/OHCI0 host side), one USB 3.0/USB 2.0 host port
  - Mali GPU, RTC with external 32 kHz clock
  - IR receiver, GPIO status LED, user key

This initial submission enables only what mainline supports today:
UART0 console, four-wire UART1, IR receiver, microSD (mmc0), eMMC
(mmc2), SPI NOR flash (spi0, 2 MHz), GMAC1 RGMII with RTL8211F PHY
and PHY LEDs, EHCI1/OHCI1 with the onboard WCH CH334 hub (the three
USB 2.0 ports), EHCI0/OHCI0 (USB-C OTG host side, unused in peripheral
mode), USB-C peripheral mode, SDIO WiFi (mmc1 with power sequence and
host-wake IRQ, usable with an out-of-tree driver), Mali GPU, RTC,
AXP717/AXP323 regulators, GPIO status LED (PB8) and user key (PB7).
The self-powered CH334 hub is enumerated automatically and needs no DT
node; its fourth downstream port is not wired.

HDMI, display engine/TCON and MIPI DSI0, MIPI CSI0/VIN/ISP, PCIe 2.1,
USB 3.0, the PWM fan and the A523 audio codec are deliberately left out
for now.

Assisted-by: OpenCode:DeepSeek-V4.1-Flash
Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
---
 arch/arm64/boot/dts/allwinner/Makefile        |   1 +
 .../dts/allwinner/sun55i-t527-walnutpi-2b.dts | 422 +++++++++++++++++++++
 2 files changed, 423 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts

diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts/allwinner/Makefile
index d1f768dd64..cb9375d141 100644
--- a/arch/arm64/boot/dts/allwinner/Makefile
+++ b/arch/arm64/boot/dts/allwinner/Makefile
@@ -68,3 +68,4 @@ dtb-$(CONFIG_ARCH_SUNXI) += sun55i-a527-cubie-a5e.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-h728-x96qpro+.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-avaota-a1.dtb
 dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-orangepi-4a.dtb
+dtb-$(CONFIG_ARCH_SUNXI) += sun55i-t527-walnutpi-2b.dtb
diff --git a/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts b/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts
new file mode 100644
index 0000000000..4581b534e3
--- /dev/null
+++ b/arch/arm64/boot/dts/allwinner/sun55i-t527-walnutpi-2b.dts
@@ -0,0 +1,422 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR MIT)
+/*
+ * Copyright (C) 2026 Mikhail Kalashnikov <iuncuim@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sun55i-a523.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "WalnutPi 2B";
+	compatible = "walnutpi,walnutpi-2b", "allwinner,sun55i-t527";
+
+	aliases {
+		ethernet0 = &gmac1;
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	ext_osc32k: clock-32k {
+		#clock-cells = <0>;
+		compatible = "fixed-clock";
+		clock-frequency = <32768>;
+		clock-output-names = "ext_osc32k";
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		user-button {
+			label = "KEY";
+			linux,code = <KEY_OK>;
+			gpios = <&pio 1 7 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PB7 */
+			debounce-interval = <10>;
+		};
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led {
+			function = LED_FUNCTION_STATUS;
+			color = <LED_COLOR_ID_BLUE>;
+			gpios = <&pio 1 8 GPIO_ACTIVE_HIGH>; /* PB8 */
+			default-state = "on";
+		};
+	};
+
+	wifi_pwrseq: pwrseq {
+		compatible = "mmc-pwrseq-simple";
+		clocks = <&rtc CLK_OSC32K_FANOUT>;
+		clock-names = "ext_clock";
+		reset-gpios = <&r_pio 1 1 GPIO_ACTIVE_LOW>; /* PM1 */
+	};
+
+	reg_vcc5v: regulator-vcc5v {
+		/* board wide 5V supply from the Type-C port */
+		compatible = "regulator-fixed";
+		regulator-name = "vcc-5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+};
+
+&ehci0 {
+	status = "okay";
+};
+
+&ehci1 {
+	status = "okay";
+};
+
+&gmac1 {
+	phy-mode = "rgmii-id";
+	phy-handle = <&ext_rgmii_phy>;
+	phy-supply = <&reg_cldo3>;
+	tx-internal-delay-ps = <100>;
+	rx-internal-delay-ps = <100>;
+	status = "okay";
+};
+
+&gpu {
+	mali-supply = <&reg_dcdc2>;
+	status = "okay";
+};
+
+&ir {
+	pinctrl-names = "default";
+	pinctrl-0 = <&ir_rx_pin>;
+	status = "okay";
+};
+
+&mdio1 {
+	ext_rgmii_phy: ethernet-phy@1 {
+		compatible = "ethernet-phy-id001c.c916";
+		reg = <1>;
+		reset-gpios = <&pio 9 16 GPIO_ACTIVE_LOW>; /* PJ16 */
+		reset-assert-us = <10000>;
+		reset-deassert-us = <150000>;
+
+		leds {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			led@0 {
+				reg = <0>;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+			};
+
+			led@1 {
+				reg = <1>;
+				color = <LED_COLOR_ID_AMBER>;
+				function = LED_FUNCTION_LAN;
+				linux,default-trigger = "netdev";
+			};
+		};
+	};
+};
+
+&mmc0 {
+	vmmc-supply = <&reg_cldo3>;
+	cd-gpios = <&pio 5 6 (GPIO_ACTIVE_LOW | GPIO_PULL_UP)>; /* PF6 */
+	bus-width = <4>;
+	status = "okay";
+};
+
+&mmc1 {
+	bus-width = <4>;
+	mmc-pwrseq = <&wifi_pwrseq>;
+	non-removable;
+	vmmc-supply = <&reg_aldo3>;
+	vqmmc-supply = <&reg_bldo1>;
+	status = "okay";
+
+	wifi@1 {
+		reg = <1>;
+		interrupt-parent = <&r_pio>;
+		interrupts = <1 0 IRQ_TYPE_LEVEL_LOW>; /* PM0 */
+		interrupt-names = "host-wake";
+	};
+};
+
+&mmc2 {
+	bus-width = <8>;
+	cap-mmc-hw-reset;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	non-removable;
+	vmmc-supply = <&reg_cldo3>;
+	vqmmc-supply = <&reg_cldo1>;
+	status = "okay";
+};
+
+&mmc2_pins {
+	drive-strength = <40>;
+};
+
+&ohci0 {
+	status = "okay";
+};
+
+&ohci1 {
+	status = "okay";
+};
+
+&pio {
+	vcc-pb-supply = <&reg_cldo3>;	/* via VCC-IO */
+	vcc-pc-supply = <&reg_cldo1>;	/* eMMC I/O */
+	vcc-pd-supply = <&reg_dcdc4>;
+	vcc-pe-supply = <&reg_dcdc4>;
+	vcc-pf-supply = <&reg_cldo3>;	/* SD card I/O */
+	vcc-pg-supply = <&reg_bldo1>;	/* WiFi I/O */
+	vcc-ph-supply = <&reg_cldo3>;	/* via VCC-IO */
+	vcc-pi-supply = <&reg_dcdc4>;
+	vcc-pj-supply = <&reg_dcdc4>;
+	vcc-pk-supply = <&reg_dcdc4>;
+};
+
+&r_i2c0 {
+	status = "okay";
+
+	axp717: pmic@35 {
+		compatible = "x-powers,axp717";
+		reg = <0x35>;
+		interrupt-controller;
+		#interrupt-cells = <1>;
+		interrupts-extended = <&nmi_intc 0 IRQ_TYPE_LEVEL_LOW>;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+		vin4-supply = <&reg_vcc5v>;
+		aldoin-supply = <&reg_vcc5v>;
+		bldoin-supply = <&reg_vcc5v>;
+		cldoin-supply = <&reg_vcc5v>;
+
+		adc {
+			compatible = "x-powers,axp717-adc";
+			#io-channel-cells = <1>;
+		};
+
+		battery-power {
+			compatible = "x-powers,axp717-battery-power-supply";
+			/* no battery */
+			status = "disabled";
+		};
+
+		regulators {
+			/* Supplies the "little" cluster (1.4 GHz cores) */
+			reg_dcdc1: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpul";
+			};
+
+			reg_dcdc2: dcdc2 {
+				regulator-always-on;
+				regulator-min-microvolt = <920000>;
+				regulator-max-microvolt = <920000>;
+				regulator-name = "vdd-gpu-sys";
+			};
+
+			reg_dcdc3: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <1160000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-dram";
+			};
+
+			reg_dcdc4: dcdc4 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vdd-io";
+			};
+
+			reg_aldo1: aldo1 {
+				/* not connected */
+			};
+
+			reg_aldo2: aldo2 {
+				/* not connected */
+			};
+
+			/* supplies the I2C pins for this PMIC */
+			reg_aldo3: aldo3 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-pl";
+			};
+
+			reg_aldo4: aldo4 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pll-dxco-avcc";
+			};
+
+			reg_bldo1: bldo1 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pg-wifi";
+			};
+
+			reg_bldo2: bldo2 {
+				regulator-always-on;
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-dram-1v8";
+			};
+
+			reg_bldo3: bldo3 {
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-codec-hdmi";
+			};
+
+			reg_bldo4: bldo4 {
+				/* not connected */
+			};
+
+			reg_cldo1: cldo1 {
+				regulator-min-microvolt = <1800000>;
+				regulator-max-microvolt = <1800000>;
+				regulator-name = "vcc-pc-emmc";
+			};
+
+			reg_cldo2: cldo2 {
+				/* not connected */
+			};
+
+			reg_cldo3: cldo3 {
+				regulator-always-on;
+				regulator-min-microvolt = <3300000>;
+				regulator-max-microvolt = <3300000>;
+				regulator-name = "vcc-codec-eth-sd";
+			};
+
+			reg_cldo4: cldo4 {
+				/* not connected */
+			};
+
+			reg_cpusldo: cpusldo {
+				/* supplies the management core */
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <900000>;
+				regulator-name = "vdd-cpus";
+			};
+		};
+
+		usb-power {
+			compatible = "x-powers,axp717-usb-power-supply";
+		};
+	};
+
+	axp323: pmic@36 {
+		compatible = "x-powers,axp323";
+		reg = <0x36>;
+		#interrupt-cells = <1>;
+		interrupt-controller;
+		vin1-supply = <&reg_vcc5v>;
+		vin2-supply = <&reg_vcc5v>;
+		vin3-supply = <&reg_vcc5v>;
+
+		regulators {
+			aldo1 {
+				/* not connected */
+			};
+
+			dldo1 {
+				/* not connected */
+			};
+
+			/* Supplies the "big" cluster (1.8 GHz cores) */
+			reg_dcdc1_323: dcdc1 {
+				regulator-always-on;
+				regulator-min-microvolt = <900000>;
+				regulator-max-microvolt = <1160000>;
+				regulator-name = "vdd-cpub";
+			};
+
+			/* DCDC2 is polyphased with DCDC1 */
+
+			reg_dcdc3_323: dcdc3 {
+				regulator-always-on;
+				regulator-min-microvolt = <1000000>;
+				regulator-max-microvolt = <1000000>;
+				regulator-name = "vdd-npu";
+			};
+		};
+	};
+};
+
+&r_pio {
+/*
+ * Specifying the supply would create a circular dependency.
+ *
+ *	vcc-pl-supply = <&reg_aldo3>;
+ */
+	vcc-pm-supply = <&reg_aldo3>;
+};
+
+&rtc {
+	clocks = <&r_ccu CLK_BUS_R_RTC>, <&osc24M>,
+		 <&r_ccu CLK_R_AHB>, <&ext_osc32k>;
+	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
+	assigned-clocks = <&rtc CLK_OSC32K>;
+	assigned-clock-rates = <32768>;
+};
+
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pc_pins>, <&spi0_cs0_pc_pin>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <2000000>;
+	};
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pb_pins>;
+	status = "okay";
+};
+
+&uart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart1_pins>, <&uart1_rts_cts_pins>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
+&usb_otg {
+	/*
+	 * The USB-C port is the primary power supply; VBUS control is not
+	 * wired in mainline (AXP717 has no drivevbus), so the port can only
+	 * act as a USB device powered from the host side.
+	 */
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usbphy {
+	status = "okay";
+};
-- 
2.56.1
