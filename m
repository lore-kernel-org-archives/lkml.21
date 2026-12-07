Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667976;
	b=FPkNau3eGNdgCJoi4CjiI6EOSPTiG1PSeDzJO5drSC9kJudrCkchezA74k4ylpfHciJ0
	 4GcGQn1TUWsuxI92RGU/6ulswwrC5ZXmDOtFup0+xVcRQgyfxbgLDpn1PM30ISR30U9a/
	 VyD39jicQu7R1w4wd1+cvGg1TIzgiWnlN6lXjmaQIt0opgCZd6zhrI3V8g7x9A2iQYnfu
	 qfMRHfwJZFBa7Rjbdwy+fQyc0Mdri23bR3i5S5f5Y8XV399uXQk2q15+r3QumA7ynW286
	 aZQtTjlOWJC8CHYvYC/OiwzeIdyQc+wDddm9fYLhBwUnV0kQLyxlwOoy2NcWh8hFHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
	b=JaT7o2aNCEIY0/6lbL7W6rESEJeZgsAd2JVw8Psb2xfZty5F6AbD5ue8mTYoBFq2pdYZ
	 U4rXqy8PFdegublH8hTT3RupggxrypCyQwCHs5pe3VWESk/U7VQCTMU2iCFChH2yJFzgs
	 0GO3BKRcbgl3XckJAkOpBdfk3SatRSl8tY/rJcvCzP+LIL323VSuFFMjKaQABZGFTLKg1
	 lFBdl4Lr8hLFwQ4IdhcQkjZyFd8ZptOWCaAoploVrSsb3PkC0krHZ3D7unOY6fYnXdALe
	 2kLDEbDUawXMghP8BJsIk1OOf5t4x8sXHY+huA/r0m/N9I/T4DDHrFzHjMn9h3lmrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irPbaeZk;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D9860A263A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D9860A263A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=irPbaeZk
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso69910f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667974; x=1797272774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=irPbaeZkdEMRRordZom6GNfkozBaSc4EGPXikWHVBUjQGqueR9Wk8AQHRlRlW8BUR4
         9A4mBN/EiV8tdnOmvHXHt9gHAXIeydXxuqZIJrBV4nvEYNpG0b1UnbBDBQQr6pLp1+dO
         sLCKmR6EhdHVTsGvJW91ObTHpNN28MTnXfCu4teDM+RW4mtlh8Pf8DkWlWOiLMrw1/eK
         c8toV7aWYpNeCZNcXAFo0o1n66oq34S6vfsQSbcr6Xg5J7+j9gWVH+1pF+GjvUPBW19w
         G3aica/FBZ45pHjhITOaJH1NnmhScJhKc+GZLq0UAUgcwxduSd4o3dsfuxFhn7jeTpt1
         qfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667974; x=1797272774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2okjMEcXCHuOUMq5LX4I64mS1uBdEIrelzxOPCTFDVk=;
        b=yRjsGp+8/qO7dtq3P9nzD3sfoST1rKKyH85veEPtYe4gzzUT2J7/Jg/1DGlNIBMYNK
         bQ5K8eoe88hF2bi8jK8zJJuhhJ8bVjV9eMBEZY10bImHORnXwyR2Ya/AVlk92ZjUWs1c
         s4Ad2fZgjWdAI9XtyPKafd5vOsVLsA1iPeVGlBQpOVon7n/qqcMLCIc5ousFbbOLwnem
         lWx+yY5VCUqnqmTnUn9cmL9HSCuzd7ux7QVdrfPpFKMaHmn7yqKQ+YOllBZ9YFvq9epf
         3oLCzJYnBMMAaYLLyCx4G3x8Ptn3WsKmgjMw4GUFNExBKHRCfG8fwV6e8Kqx9ru05jAq
         D8uw==
X-Forwarded-Encrypted: i=1; AL+hErEZ+krxyPKzEoANa1i+55C+2u9zp0tSdjSw9MaXUcqfzxFrufO8GpO0BwFnQH3bSPhXIYkXZQGas5XJMc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwIT5OWLiqKsx3vZd2cixp6sCNJk/9LUpx5tINOXYQtlQOnxO3
	eHO5Hj9PPjQxAEB4gPtewzmtzr6O8e1czHe3LPSwaanXocAfF/0Ar0YX
X-Gm-Gg: AZFdTZd0xVOVlzh/JPhYrfRkYwWLCDtyo1dQBKRIHazOL/wB3B5e+qC7tsfkVJWqLWB
	2nbPXU6FDROqbn9/MPt6XIUISypqK78bx6g1xnvETbQQaGfVa3Q6R/PffCWXXWESLPVoJj2R2tt
	Xyajkg9fuLUOW4KpoOj1lIlH9uKkIJsW2AOKPr4e3ykvgh00XIqvlUZkWWJ7ISXjGzXdblH1ayK
	H//rUeSo7NHuEeVmjcoENg2fagB0hsmRqGmU5I+jHuFWjfDepeW60YsVSPjMfD1A1+w/j1yhSLe
	mrwjQ2NeuKmRm0jBbC9SKaw5GbyKg3VNXSCQfgg2qI+7Qkomd87tJ89d9bGmUnrbfVY0WeL4il/
	cclZxd6dv1s1AN6XM63XQJDP4a8RegEAWgzcB1V2RhnGDTq9fgmBeUVWlqwrIyFDLLoQGRdnfmd
	keVDVCVb/DhCP+h5s3aMOR3eXzLZ5ZOpRlkda+/ZMeb7Y6zpu2go13z6ZgR1k+XUtL0V9kq4O+H
	0PfyejEvo1oHA5B0+oJRgFQvlF4qOfQHi4lIGeW20jIQ0HGxgg+45Q2cp/VUZ4s6vBPFifc2wJu
	vqZdMAA1H93cCHjt3w4rlJ4EwIb04/0etGvVu25Z76Zw8paXz98ggZzONG0+uuiumgQ4tHIYzNq
	kZfUXBJUlDlcUi/m7K8mdUjynFD5FXbpQWBifmRRA+zglvM6LV5CoQzvsdqfchufbudQS6meD4j
	Cg
X-Received: by 2002:a05:6000:2613:b0:4ba:a47a:f21c with SMTP id ffacd0b85a97d-4dd80ec0d52mr794594f8f.5.1796667973550;
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:13 -0800 (PST)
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
Subject: [PATCH v6 08/13] ARM: dts: imx6ulz: Extend Variscite support and add a DART-6UL board
Date: Mon,  7 Dec 2026 19:25:51 +0100
Message-ID: <8833bf65dd46e926e3da5ba138dc1b2443c6b0d1.1796660600.git.stefano.r@variscite.com>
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

Describe the DART and VAR-SOM i.MX6ULZ modules and their carrier
pads. Disable the unavailable peripherals and omit the display option.

Register the eMMC VAR-6ULCustomBoard with microSD and WM8904 as
the first board using the DART module on this SoC.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - Split out the i.MX6ULZ module and carrier changes. Include the
   DART board with eMMC, microSD and WM8904 and its Makefile entry
   here so the ULZ wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  3 +-
 .../imx/imx6ulz-var-dart-6ulcustomboard.dtsi  | 18 +++++++
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts | 21 ++++++++
 .../boot/dts/nxp/imx/imx6ulz-var-dart.dtsi    | 51 +++++++++++++++++++
 .../imx/imx6ulz-var-som-concerto-board.dtsi   | 38 ++++++++++++++
 .../arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi | 51 +++++++++++++++++++
 6 files changed, 181 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index 784b69026af2..43194d511a30 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -641,7 +641,8 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
 	imx6ulz-bsh-smm-m2.dtb \
-	imx6ulz-bsh-smm-m2b.dtb
+	imx6ulz-bsh-smm-m2b.dtb \
+	imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dtb
 
 imx7d-colibri-emmc-aster-tdx-panel-cap-touch-7inch-parallel-dtbs := \
 	imx7d-colibri-emmc-aster.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..c2b27175e32a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..58deb9e27364
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ulz.dtsi"
+#include "imx6ulz-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
+#include "imx6ulz-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ulz",
+		     "fsl,imx6ulz",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
new file mode 100644
index 000000000000..b6a3518a3769
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
new file mode 100644
index 000000000000..5a11e43027a4
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som-concerto-board.dtsi
@@ -0,0 +1,38 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-concerto-common.dtsi"
+
+&can1 {
+	status = "disabled";
+};
+
+&fec2 {
+	status = "disabled";
+};
+
+&lcdif {
+	status = "disabled";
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
new file mode 100644
index 000000000000..01087cfd504a
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-som.dtsi
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite VAR-SOM-6ULZ
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/var-som-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-var-som-common.dtsi"
+
+&fec1 {
+	status = "disabled";
+};
+
+&pxp {
+	status = "disabled";
+};
+
+&tsc {
+	status = "disabled";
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
-- 
2.47.3

