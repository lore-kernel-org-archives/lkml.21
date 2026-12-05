Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485249;
	b=zVYJC5Ai3gw02HtvvXADJbvsoBV6YCejzzU6pMwNc3GF21ctQ1wzYCIAhpaI8i4NBDlc
	 2nbu/R6gBsaKkcMQbo78wYjOdGvGNsnZr3hMQbacnVmFqeNmjMzf14NxLW+PbPqUxMChy
	 6T2o6hmSWGgTrnun2gkLhoLx/xvYEmWhCKgTUQ5ZrmuqoQag/yb+i8l4ZkbwDTkEj0L5B
	 87leZfHmbkiTB2hQ8hogPn8ZAZKZoO6BHJEJbgsEQoVW3lS2SqYyNezixj6J+aLIMnW0D
	 UPxWxSHi7Q2r24cAi/7T36fbRnPaf4wT+HaRB8zc7hLSYGy4Wk451uBBWlN07S/lhBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485249;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0ck/tbG1DNu4ynnJUQLvKIe+hBJfpPxlsFFDi5mohbI=;
	b=sbNocMCl5V1/9TPbyT3yo3EuKLmnFw89+0ZjyNIa1cNORh4D4+RJwr4F7yOkp9F0PV10
	 /fhZTe5prObp/VKU9l/EnF6TicN533Qerxd2SWyNinYGPq9UnvyfPnZ4HyQIGo9ro5KRu
	 jdID3tyRxsnudFyz9+JYuoWgI49XDPttnc6XTHO9meYrOi5WPL1rQ2ZepEZZt++ZtI3zw
	 ebE7P4Y0Cze9Icz1uvWIMaqsdUH/S2wViFSqK0/NbKbPajXn29C9W873/qH7k38DSvkYh
	 ZPAqEpfmMiZ+oxHz/eNk74pF/N4Qul/1a4h53xUrFSBvRCY6Ud3S9CpLULfUMXafAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nyM8LLis;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E85606A32F;
	Sat,  5 Dec 2026 15:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nyM8LLis
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=0ck/tbG1DNu4ynn
	JUQLvKIe+hBJfpPxlsFFDi5mohbI=; b=nyM8LLisMh4h/uqpPXSE73/QgCOHNef
	ST40nCOaW7aZM4Hlz4zbRhg48F/nTQ/HRiVHmcgCqpCT6TL/rygvOtNIBQuAePGC
	fV/WhuVMzrdmoEni7fdIyi8wUiwioLj9VRPWo+JWPaafNkaQ+Xb7ZPnys7/Ej6Nw
	gO78k1H92Di0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S4;
	Sat, 05 Dec 2026 23:40:08 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Zunyi Hu <roberhu001@163.com>
Subject: [PATCH v2 2/2] arm: dts: sunxi: Add AiLian MR-DHV3 board with SPI NAND
Date: Sat,  5 Dec 2026 23:40:02 +0800
Message-Id: <20261205154002.13537-3-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261205154002.13537-1-roberhu001@163.com>
References: <20261205154002.13537-1-roberhu001@163.com>
X-CM-TRANSID:_____wB3ZzlXMBRrYH4nMw--.1996S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxGFWUuFyktr1DWFWUGw43Awb_yoW5tw43pa
	nrCrZ5Gw4rWr1Yg343WFy8AF1DJr1kJFyFyr1DCFy7CrsFqa4q9rWrtrZxCry3GrWDXws0
	9F93ZryDtrs8XaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ptNt4_UUUUU=
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC5xgCnWsUMFjcwQAA3q
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
China. PCB silkscreen reads "MR-DHV3_V1.0".

Hardware details from the board:
- SoC (U1): Allwinner V3s (R4054BB 2741), 24 MHz (Y1), 32.768 kHz (X1)
- SPI NAND (U6): Winbond 25N01GVZEIG (W25N01GV, 1 Gbit) on SPI0
- Console (J12): RX0 / TX0 / GND (UART0)

Enable UART0, MMC0, EMAC, USB OTG, and describe fixed MTD partitions
for boot0, U-Boot, kernel and rootfs.

Signed-off-by: Zunyi Hu <roberhu001@163.com>
---
 arch/arm/boot/dts/allwinner/Makefile          |   1 +
 .../boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts  | 110 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts

diff --git a/arch/arm/boot/dts/allwinner/Makefile b/arch/arm/boot/dts/allwinner/Makefile
index 75b2b6a2f7a6..35582b0d8277 100644
--- a/arch/arm/boot/dts/allwinner/Makefile
+++ b/arch/arm/boot/dts/allwinner/Makefile
@@ -273,6 +273,7 @@ dtb-$(CONFIG_MACH_SUN8I) += \
 	sun8i-v3s-anbernic-rg-nano.dtb \
 	sun8i-v3s-licheepi-zero.dtb \
 	sun8i-v3s-licheepi-zero-dock.dtb \
+	sun8i-v3s-mr-dhv3.dtb \
 	sun8i-v3s-netcube-kumquat.dtb \
 	sun8i-v40-bananapi-m2-berry.dtb
 sun8i-h2-plus-orangepi-zero-interface-board-dtbs += \
diff --git a/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
new file mode 100644
index 000000000000..94922f8f8308
--- /dev/null
+++ b/arch/arm/boot/dts/allwinner/sun8i-v3s-mr-dhv3.dts
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (C) 2026 Zunyi Hu <roberhu001@163.com>
+ *
+ * Device Tree for MR-DHV3 V1.0 (Allwinner V3s network phone).
+ * Onboard SPI NAND is Winbond W25N01G on SPI0 (PC0-PC3).
+ */
+
+/dts-v1/;
+#include "sun8i-v3s.dtsi"
+#include "sunxi-common-regulators.dtsi"
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "AiLian MR-DHV3 V1.0";
+	compatible = "ailian,mr-dhv3", "allwinner,sun8i-v3s";
+
+	aliases {
+		serial0 = &uart0;
+		ethernet0 = &emac;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-run {
+			gpios = <&pio 6 3 GPIO_ACTIVE_HIGH>; /* PG3 */
+			linux,default-trigger = "heartbeat";
+			color = <LED_COLOR_ID_GREEN>;
+			function = LED_FUNCTION_HEARTBEAT;
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-0 = <&uart0_pb_pins>;
+	pinctrl-names = "default";
+	status = "okay";
+};
+
+&mmc0 {
+	broken-cd;
+	bus-width = <4>;
+	vmmc-supply = <&reg_vcc3v3>;
+	status = "okay";
+};
+
+&mmc1 {
+	status = "disabled";
+};
+
+/*
+ * W25N01G 1 Gbit SPI NAND on SPI0 (PC0-PC3). Standard 4-wire SPI only;
+ * the V3s SPI0 pinmux does not expose IO2/IO3 for quad mode.
+ */
+&spi0 {
+	status = "okay";
+
+	flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <48000000>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "boot0";
+				reg = <0x0 0x200000>;
+			};
+
+			partition@200000 {
+				label = "uboot";
+				reg = <0x200000 0x200000>;
+			};
+
+			partition@400000 {
+				label = "kernel";
+				reg = <0x400000 0x800000>;
+			};
+
+			partition@c00000 {
+				label = "rootfs";
+				reg = <0xc00000 0x7400000>;
+			};
+		};
+	};
+};
+
+&emac {
+	status = "okay";
+};
+
+&usb_otg {
+	dr_mode = "otg";
+	status = "okay";
+};
+
+&usbphy {
+	usb0_id_det-gpios = <&pio 5 6 GPIO_ACTIVE_HIGH>; /* PF6 */
+	status = "okay";
+};
-- 
2.17.1

