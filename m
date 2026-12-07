Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667977;
	b=a0xqqcqD6L1TnJeEn4ZDVqlWLkyWsrY4HkTds05fY5fX7a+53d0bGKhuxU0JvyKKrc9V
	 iaB6EDTv6j+Lj9S/izaItWqHUDB+egWB7U7YOxZ92Q1kSwTrwx+YyweJbQqhzVOexolSw
	 ToNmhuEri2L9R612Jn5m1dvCmW10htzEuO9LqAOrh1a+vMydKOqNtHnRaSLZhpfmB1eMC
	 b1Oj61vXe1XFZDVynRhl/lc+3Cxdg3a9zaCIwr9sbHXIOwq7uosgtO/MaN4WvFXtBCNZz
	 uKZss9nAIPeOlploRBOyWyeDPC9Sub5Ht/zyJ1l490C3Q0jDErcq28Lsz5ZUXMA4S+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
	b=aUcqksRwkXb0CWc1CXdPzTXHUFMZwqvmQEvRo+2eRy28Geb8jTH1KAi6CjPJyM7JUBDL
	 2m7LUhdedTUPE84JJ6JpPJcsUSYmmgCpOJiztiqcKvPeT7CRywbRGRC/iAW//7f3grIIa
	 YXrAmWtajBKDblbPv3ktI3quX5VCfASC6K5Qm6tdn3v8x6xs6TzVTpoSfrtmCimNO5+AT
	 9UiboU7zcef8JPD+iCv7YrS9ZIIw/8BcJ0bKLL7O0aodYikSyrQ9epTTyEUCac2BHuYGb
	 SzVEX/8/j0ubBx5U0pjJjS1da4NTHtD1W+w6rKul9MGbw2rxRfWTjhdjt4hP+mDwSRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xf5S0Ktf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB55B60A380F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB55B60A380F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xf5S0Ktf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so28791945e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667975; x=1797272775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=xf5S0KtfUWcbkYk9hBQA9gUefmbfI7WVflRA+3zy+vdrJXqpThE9LVeBG3B2n5gXcB
         3xTXS3sZ8xsxqhP0IKLTFNBIwhdAUr4rS+f7ZnMzLVs33X6aQTXPnk+LesjW33CqA8wT
         siFDpUDDb4HLWXVGxSny38d4hNbKr2UVtMd1+m22YMVT7shezttlA3bcuk9B5tk0mijK
         Ct/V1fiXel+W3+1yRK6+djI4vRPqUjUa1mYtD3xjUBo69mdlEsWkd+FyDoJ+tb5w8tUq
         MgSY+uYieVCbCBCeOhEBrgA+Skt94F7iCZuv7AqhVnD7HoLlt9ZEW8wZKDUxk3exbMfo
         Fg/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667975; x=1797272775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OwV7YcxbSQa7jmTJCbU/JAFaCUAwYUjH53re1sXhaAM=;
        b=JEm5QHPlM302D28BvnY4jE2vU28RExu317M563Pd8XKhKiJ2bHumjCxoROmkbXB8NC
         Pu5fAZsaFJ+rRLYn/qI0ZbrPE6zRGi1nVdUItyPkEQzTo0rxLKrDMDMvgWyvKPo61Hpq
         1l4ISGn+fjBsMtoPs9PfPIuzGrFd0uMCfMRplf7SQbQF3TCmIAety62un8K8OQ61ymyZ
         URNQ+iznTAR8HptBaC53SSlLt67TdeRrThUKMjGYiq3BqTrrmiaNGJkM1R/C3dtoT63g
         PP6Gn2xWXysFY+2gYwvSbsVFobk5bJ3FOW2oWTKE0NNjxgX/yA962j1KV3ruLpz0jCLK
         pu4g==
X-Forwarded-Encrypted: i=1; AL+hErFhAyrGq8fDgQ+ExpgpP95TdUv8IZGZ1713nXWZkYH4tdJiED9VNupzhtqrDOjBDcylG/D5ne6i0jNHrrw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WDklt2S952FZE40G1j9jah8Tx3+9BVb/wW8OHKItPj0WO8ol9
	jhUVdlDu9sjbyy3TIwEqaKW7ZPyYS86WhMeAj7D6VuyNNhRtQ67Kg2Yr
X-Gm-Gg: AZFdTZf4ONPHVjiXuw/6z+3/gDP7b0zUtyxNSOjx7qaLfh2LrhmMUTGtkX8XrZ+AWgS
	HJpQunYvkwVhqWYJqNcPcfaBkY0rqbaurRo5cwLBJlpYbOL3/3MzHsZRCd9YLEWNeAUVRsyvc8g
	NGI9jLRnxFTfDV2bI93+5rSXaYFK7Ty81bXAoOc5M4gh4UkjtE0XXEO/vc0wPeirJnmxy71IEhK
	GdVx7S0s+U2V2GR8LNJ0Fk/KEJJxefeS9/q9qZXWUPVGSEicPYYKJAEHlxlcdhYe6gvti4eMVA5
	RsHdb0a1nernfvWXZh2gT3QODc9WP2cpCoewMvGVM1hVHxtFvFpxpwwMJqoivhRC9J2m0csDS3d
	hEG3nFg7AdSagdi0V993R0ouyEVUAD7ZUEcJmrdu8fm+P/UFtRgRPOOoV6jMvRe/Pt1F3tY6zWs
	oZCtn678gmfqwT0CMDUu6tWP+RvjvW+K3Li9wDE0S1dIujx2NeWVeMahzfbc0otsOGKdBEsSOaV
	Uwk0AwUapA0SVV0fE4lGQKe0YtkhylKs0hghQW5OYEE0nZNLG9c8sIQp4KbBe7/GlTGeqDNkMS9
	7XEjq+uQ2+V/2tPTk0aAARha5VIcgbwIryRIqs6HPfOq3UnYYFIoDFRIEck1dr6hjFDsW10HdA6
	tnKkGA+/z13Mx+cek9xRx+Xbp0MlcHQ3ZfhOnPBnJMp00BWGNqazXqKqZzMuCTvRAdjl98SZ3NJ
	Lx
X-Received: by 2002:a05:600c:541:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bc0450d9a2mr29321745e9.13.1796667975160;
        Mon, 07 Dec 2026 10:26:15 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:14 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 09/13] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Mon,  7 Dec 2026 19:25:52 +0100
Message-ID: <91a222193ae0d46381db7007a0513c50835eec8f.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Use the SoC-specific carrier includes on the four existing boards.
Move the UART5 and SNVS pin definitions out of the shared carrier
files and add the I2C1 GPIO recovery and touchscreen description.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Limit this patch to the shared Concerto wiring and the conversion
   of the four existing board DTS files. Move the SoC-specific
   Concerto wrappers to patches 6-8 and the Symphony descriptions
   to the patches that add the Symphony boards.

v4->v5:
 - Extend imx6ul-var-som-concerto-common.dtsi instead of replacing it,
   and switch the four existing Concerto boards to SoC-specific wrappers
   in the same patch as the UART5 and SNVS pin-group moves.
 - Move I2C1 pinctrl into the Concerto common file and add GPIO bus
   recovery and the external touchscreen there.
 - Reuse imx6ul-var-som-lvds-panel.dtsi, moving the panel node and its
   unchanged timings into it. Keep the existing display graph and add
   a DART wrapper for the PWM1 backlight. Omit display files on ULZ.
 - Describe Symphony's FEC1 MDIO bus in its carrier file, independently
   of the Concerto Ethernet option files.

v2->v3:
 - Put the Symphony Type-C interrupt pinctrl under the correct IOMUX
   controller for each SoC variant.
 - Specify falling-edge triggers for the Type-C controller and
   touchscreens, and disable the actual i.MX6ULZ Concerto backlight.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ---
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 44 +++++++++++++------
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  6 +--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     |  7 +--
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  6 +--
 7 files changed, 42 insertions(+), 36 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 0a1a23bca0c7..d2a9877344ce 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -69,13 +69,6 @@ &i2c2 {
 };
 
 &iomuxc {
-	pinctrl_i2c1: i2c1grp {
-		fsl,pins = <
-			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
-			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
-		>;
-	};
-
 	pinctrl_i2c2: i2c2-grp {
 		fsl,pins = <
 			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 80824f84d6ae..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include <dt-bindings/leds/common.h>
@@ -54,10 +55,27 @@ &can1 {
 
 &i2c1 {
 	clock-frequency = <100000>;
-	pinctrl-names = "default";
+	pinctrl-names = "default", "gpio";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	pinctrl-1 = <&pinctrl_i2c1_gpio>;
+	scl-gpios = <&gpio4 18 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio4 17 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
 	status = "okay";
 
+	touchscreen@38 {
+		compatible = "edt,edt-ft5406";
+		reg = <0x38>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_ft5x06_ts_gpio>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <9 IRQ_TYPE_EDGE_FALLING>;
+		touchscreen-size-x = <800>;
+		touchscreen-size-y = <480>;
+		touchscreen-inverted-x;
+		touchscreen-inverted-y;
+		wakeup-source;
+	};
+
 	rtc@68 {
 		/*
 		 * To actually use this interrupt
@@ -86,15 +104,23 @@ MX6UL_PAD_NAND_CE1_B__GPIO4_IO14	0x17059
 		>;
 	};
 
-	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+	pinctrl_gpio_leds: gpio-ledsgrp {
 		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
-	pinctrl_gpio_leds: gpio-ledsgrp {
+	pinctrl_i2c1: i2c1grp {
 		fsl,pins = <
-			MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
 		>;
 	};
 
@@ -156,14 +182,6 @@ &uart1 {
 	status = "okay";
 };
 
-/* ttymxc4 UART */
-&uart5 {
-	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_uart5>;
-	uart-has-rtscts;
-	status = "okay";
-};
-
 &usbotg1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_usb_otg1_id>;
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index bd39138b67dd..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 82920ebd812b..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index b29fcdc079e3..f0ed71798617 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -64,12 +65,6 @@ MX6UL_PAD_ENET2_TX_CLK__ENET2_REF_CLK2	0x4001b031
 		>;
 	};
 
-	pinctrl_enet2_gpio: enet2-gpiogrp {
-		fsl,pins = <
-			MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0 /* fec2 reset */
-		>;
-	};
-
 	pinctrl_enet2_mdio: enet2-mdiogrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO06__ENET2_MDIO	0x1b0b0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 2a3c75ce8dfa..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 3a527e7de682..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-common.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
-#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
+#include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3

