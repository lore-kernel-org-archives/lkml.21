Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667974;
	b=Cm2kvDFQyxpz7BI3kJpdfwE9jxW1nVjRv8R0RQsNGac+/Ek32sbFj+AP4w8micwtRmFi
	 zioaHgi2G+z3AtpNpTn7Oq3q6cKewmSvmh2Bcr33Mq8/PondLzmYL+9iwD/nMKfSR1mgC
	 bZdkoIPKxR6nmXk9S4hFSd4pZfaKs6zy6aBHQQp25zBTcoj3TRy+JK2Xl4RwEhB1aUn2p
	 h3rwUqE0DxDr6CQQQKi3yo93k18UAGOoucrm2dLe4nPnT7Zt5eLXcXd8dpW/s51zXRMUs
	 v8Ou594IxtJZ6NWLIxO5TmYeI3ivGHAPWUCM425qZv9YJKvXn9zSbRTQRU/k31r1Xsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
	b=DgQhhdYlgoC/qBiVl0FoOJRvvqxw5Nj1INvsCOJ/yVCuSznSwriizw+C9IyjTQTUu3AN
	 7l0bomDLDPUvUSFDXzfGgIJuUBf+tmvyQvH0J9LOwmckX3EBIpYvkiT6sgNEqK40/ACxW
	 oOb3Q6tTGnw3tyqOBJLmEfXSaZSDO0oIyDwBK43a0B77476xdodSijT4vBi7NTDDV3COp
	 f4Kiexb/5wrECZSsD/ZoPBVFuWqHrOFrW7zzTVQzID2xVEAYuFlOn+gC2ez23DQeOdJir
	 APvu5yrtk82+b3Uo5sAQC5S3H4ldEtVNSfwfRZKh5Bx9vt0P5JU/dmLArYrqYxwDNyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3XbAyFy;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF678606A6AF
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF678606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3XbAyFy
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so19971f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667972; x=1797272772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=A3XbAyFyZGLiJyxreC6ut5d6eZsg2a7qmOeMlFF+05dLHwJzpKkocGxNHvHYEftLrs
         9CXeHV2GZuA0USMjxNYh871HRzZMEbh0xz7VonsqSwNI+BKSQnthp//v6h2LoY4FPX+U
         ta3eD0pPUl4nx067FsGX3HqoG2VmhoeEOscyhaS+Jilk5SrpWPd7Rz7FC34OVR7ja1dF
         KZBnBnMywmVJTpZmvYXI4Yu5jt41ItShvC5mxMCxZaseB7zBWti/yUhE866sqYm3k666
         F3L/VbU31TLiT0gN5wofKhA4RDlMwykj+X2KI9UXJirtIZhtjya55yWBh7tWVesG0sDp
         Y10Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667972; x=1797272772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YjwRcqcxuqzeAtdV3975/2Z3FBsV4ygkXP+S2Xp6owM=;
        b=Lop4I1kmDIdX6uVLbB+BNaBvlBgnTI1bk6azOFpzjXGL50HmhKSwv7Bh3Krmzu8h0I
         6/raZwEcQu6g8g3QTmYpy5oaJYmY1yI6874Q8N4MgLQyzu69bfsnBaftTRHH5JSF9quO
         Qz6WPJ8N47YFE8sq/7sgOJ2RF9YtiJUMl6l2Do+FfLCz2vTYnNlrK9JiQ9CsNfyqe+8m
         TOhN/JUiUHIY0UMhvA+40jg6czaF6aVz+vhHQ7EycWDeY04S/1Lj5CXqITWFBqyahELb
         sdIINFHFTRf2ZcnbY/sfUz/gnZttsADEtVyJWPm9vxVCaDr1vwe24fmBhZGs5WTsYyyp
         7iHQ==
X-Forwarded-Encrypted: i=1; AL+hErFFbnNKMp4VuEAXssBFURxrnHhtpo7eACFDOvCSgwYFb0B3ueA91wxzY88Zwvz/AP1UKBDSV5apIfhNuY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSUAmOpjw8AjH7Dyu8u05lbMjGKgiPErc3JuvC1ndhZvffqWDL
	S25BG1uHGKfbrQ3sLZNi502547YvQugt+tB+4sf6YS+Hg28/SO2kpInM
X-Gm-Gg: AZFdTZcS40hUTYdakpYfsTHTK67qDHciFPMCt8Tao36sW8WDyhF5dIyzPMr33B9H2LK
	g3RRfsqC0F/XR2s7PMV4jWkQJ3bE5InW5CwQ0Z1CUyTGL1yVZgFCGaauOD7l0Dedag2ac1LBfay
	YOZdHtjTsqzV64mEi2rFBO6410JYTyC0PvcsmXJ7qt3cl8uTVHMaqGA3o19DZFmJuZmJmmnegBa
	4tnOoirda4bNAQD/HiVfmAOTU+tRBHzhvGOu7wEM4eFjiyVdb2ghRRawSZPG99aC2cRcELg60fK
	NfTf8rdTjZs5OgtNR78EwWatZtpMAsZh4NLPYpin5YV3r7eO9pTPBvM4c9Xx66mlOUu5NY7YR3a
	47ao0q7L2JZXP1hV3ODZknjIt5LbY6wny7GBpmdS4C0UQ1efRxjXUZlD85A8dHcAKtffHzDqJ8l
	ypj6qO3gZAzEshn4aJn+JDFWaG9+hHrLO4w9A/J1Q5qt1xhHfQV6zvP7cBpSvIw/arTh+ACOujK
	/D2ecTq/dJyRIgZNp9XGiu5JdOWHaTiblms+mGUfH6+PGsDvCK1ReQ5NiOu95kRg3i3Ujs+5zxp
	zBLbDKjIuX3UITgdXbUHnefOK3BvDIYducDL9prnkKGzr2kJki1dh+Wi15dlDmgmRBmnBbY8QBW
	7nbVseDnBKRJD97ATU5wzLrU3MUYORweDYZNoKSYxWbNl3EokUIgRjhc=
X-Received: by 2002:a05:6000:2c13:b0:499:978:251a with SMTP id ffacd0b85a97d-4d1ebca05c4mr21169602f8f.54.1796667972105;
        Mon, 07 Dec 2026 10:26:12 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:11 -0800 (PST)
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
Subject: [PATCH v6 07/13] ARM: dts: imx6ull: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:50 +0100
Message-ID: <5458b5451db33f14f6e790a216bddc974af6a9bb.1796660600.git.stefano.r@variscite.com>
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

Set up the i.MX6ULL module and carrier SNVS pins under iomuxc_snvs
and supply the ADC reference on VAR-SOM. Reuse the DART carrier
description with the ULL pad wiring.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 +++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 44 +++++++++++++++++++
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 38 ++++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi | 15 ++++++-
 6 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index ca8a9383ce9c..784b69026af2 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -636,6 +636,7 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-tqma6ull2-mba6ulx.dtb \
 	imx6ull-tqma6ull2l-mba6ulx.dtb \
 	imx6ull-uti260b.dtb \
+	imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dtb \
 	imx6ull-var-som-concerto.dtb \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..bc975ffaf372
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite VAR-6ULCustomBoard for DART-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/var-6ulcustomboard/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER7__GPIO5_IO07	0x1b0b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..42ff7e589f54
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ull.dtsi"
+#include "imx6ull-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..4f8d570f5fe0
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,44 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULL
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
+&iomuxc_snvs {
+	pinctrl_brcm_bt: brcm-bt-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0 /* BT_REG_ON */
+		>;
+	};
+
+	pinctrl_brcm_wifi: brcm-wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0 /* WL_PWR */
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x1b0b0 /* WL_REG_ON */
+		>;
+	};
+
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..38845763ebd1
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite Concerto carrier board for VAR-SOM-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/concerto-board/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
+&iomuxc_snvs {
+	pinctrl_enet2_gpio: enet2-gpiogrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
+		>;
+	};
+
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
+	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index f120b1dca75c..ac41ffd353f6 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,7 +15,12 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
-&iomuxc {
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
+&iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER4__GPIO5_IO04	0x1b0b0	/* BT_REG_ON (BT_EN) */
@@ -33,4 +39,11 @@ pinctrl_enet1_gpio: enet1-gpiogrp {
 			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0 /* fec1 reset */
 		>;
 	};
+
+	pinctrl_wifi: wifi-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER2__GPIO5_IO02	0x1b0b0
+			MX6ULL_PAD_SNVS_TAMPER6__GPIO5_IO06	0x03029
+		>;
+	};
 };
-- 
2.47.3

