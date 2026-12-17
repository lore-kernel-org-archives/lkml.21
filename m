Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511876;
	b=RY0dB2NpGkAL1z617diD+nndx3evopjJG+ymHk5II1b3gcFAs8ZOebK2SpZIASj4dgad
	 5p1r0ygUhwblCbOZbmBUMfJ8zFo8YHmfewpHIFMVjJzhhkjYfHsnCeB9Wh3GvvVVqlWqc
	 cAzIXjT05nNEkixSWa7NsOe2hBHwwJbkfvIeFqEdQGOUL5kPwWHRlreEkvsWDn1ju6/Tw
	 j78grpkdLRNHcjn/rRtK4e9DX+uISDt+NeQl9GOMpbvERVAXAzl/qmR1ayPMn0goOz1Cs
	 IJBhN7rR8ezC9a3Tb/d8vBtM9r+iZl+4WicKLjrrBZQ6SsN3MlW2dJj/P4xxM9/G4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
	b=QMbLzWEVwY9oVJGM3hCJgJy4GKhP++P/qjKP4fIvs9xEdHCVJnU4qtr38XAekr+FbiMH
	 D1QrZsMWE1pJlLPOwMzMTT0+qjQdzdu/HyNMCixFJ01XYrq/4QaSkv9OrSeMFwEDU0kjE
	 EtTO76ZNiq0V9a5QfO7O57tewERaExnWlUfj2iQVeFTXHBBN+1SnUXf6t1b5FSdecego5
	 2KkYLvm84Uw73NDUebXaEYwIoLkwPcqKyUXDJRQ5zOBUm54PLOeUXyZExFuw7HvKBduAK
	 2xHVEo8PX7P/AQaVPhmP6AXhnKjdeMJgUBs4gMpBOSooJawZ3rqAH1fH8sBbrnUQANg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UT5+7RB1;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F41F606A69A
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F41F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UT5+7RB1
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491971ac844so557440f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511874; x=1798116674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
        b=UT5+7RB1ch5zO7dPgI6CV6lAvV8Pup+qlQZGqiPwbcXc/h8B/lKGRUyf6HSV1Lpu6a
         wXfuMUyoQSQZ70/tjS3bLt0w0j/jATN1zXtNGDPHOu2JtGav25mNxXpllMlwhPtVC1L+
         PrlGqFQSXI0VzQIsCZEZGa8IX8dloRNgYW+rbi20gD918gEWiFSb0DpFI6oU+IAbHyJq
         sRl5QIzSi5aymfozl4+fyGu+nwLyOWNJ6o6QAqnfxWvOAevqlraOahA5sJO4TuGO4O2g
         Jfxn1oz7MGGudBQ5h5LEgX5eR4IPehsgEhANxZTdEPjxjfu+WyBi5yoo2j+VtLxImRT7
         HLfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511874; x=1798116674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=836sShdEJycaPsl8KmUebwE3Vxo4pW0NRc5hx05XW+E=;
        b=xCCBAoEwYjfiRzx5HM9sL4WD6GFZXQr6DpaxfOPgIVc+4VzFKqAblZ6LlkABzgnPMd
         sQPG/QD05nGWHhxETeb+/8YA905hzz0utD5Bj9PEM87aMf7mgLMbrATiagGe2ak0KLAs
         4d2ObcdfliV6iNE43indqcvt5FjGdiD7u6A2GG3/PFFFlP33RquvsLshLyhOGl4iuwXb
         mS/75b/9Azn/jf78QqS8G/qvI4mEEMG9QZLl5os4C1n4vkejN9xNfK0sh8Cb+GIEcAlQ
         71sDMHsNewFq6XjocgNVmYBjrYel15qbjtK3ZjHez/NmZTvl41YeoRsxylbriWocUUE8
         OB0g==
X-Forwarded-Encrypted: i=1; AL+hErFWHUf24zzAVT7WGrh8HaWsiVGhobkmXsXXoyfTO3lGyhXJEraYWsMy9oqdwZ1Yms6oS2Ou4QDCWkzKcZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7iIkLsuCDVLsQz8CINDOVZfZUzINBczWW9kuGploi8aOeLZ10
	IzV+nkdYZ7cFWScI/dKq8keWWI2EBdoVN+IY2Bvse9ZJYmvF4Kq5LVYR
X-Gm-Gg: AZFdTZd344iUsnrCjLF4NjjyVHrhgPZ/nCvo9W4I29x+z2haxwBSpoy7XJH9eWTODPB
	Gw3qXNXQIf+gSM6MsDKtmACUCHXaiXUyHrzXEsxGXRY6m5w0tXTkti7iD+O9/Re/p3ZMmeNswqg
	kpON7mrT05WTxmPiOn9t+QGWLjaKxRE2B87JrPZYezZzUwq95ap1Czj2+7gLyfkO8lGKgVuq68J
	GGw7bFe8iXil/FYp5l9eWjVwAWR0FbqBkPnwTn+DDGR72gI/VDBYQwOqEphFC6oy3gI7N9cnLoq
	cfBn9mWLfZWmhmsLBt09Rj49NShOgv5UbqVzsMocypX0D1tGlYoDLDPaH8lqyT2Kya4aU5yBQdf
	lF4egrTUaTC2u7vV8OIdyBd1U0R5WrHQ7XwfIqmJVxa76F4GDtD9HCFAgTjMYvau5J8nR/4nn6T
	YSiUkj+jisMAqVYVLTWj8FTVbkert6IZxyEEyBXaeSermuaRGZ3L9SN80lDvoZBKfSxh9pgahY0
	b0wPB4UoSzC/cQ7rRhXN3eMmV6ETowcdAR9CzR6IN6X4QEDFL3o/hp1tlPsTflxbE9ylPz/E7lU
	CjD6bde5KzjsqHG5inlv6LRUqClB5EgYRAK0nSSRWolZHAY7suQuV2Y8rYK2gzzC1sA1VbaJ9rI
	9xotBEaY3ZxbPL65/6jxJ44CvMS78ngSZkGWp7pwxXkVy4ceiO8RD0Xv3VCi0zBPT2QdfXyEmQL
	AJtDi5267WHXs=
X-Received: by 2002:a05:6000:22c9:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4ec1fa54ba6mr3215964f8f.23.1797511873721;
        Thu, 17 Dec 2026 04:51:13 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:13 -0800 (PST)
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
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 13/19] ARM: dts: imx6ul: Add WM8904 audio to VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:09 +0100
Message-ID: <e469015df8b06a181f614a159069c68e845da585.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

Connect the WM8904 to SAI2 and configure I2C2 with GPIO bus
recovery on VAR-SOM-6UL. Share the codec and sound card between
the two modules. Set the audio PLL rate for SAI2 and add the
microphone routes on DART-6UL.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Keep the WM8904 and its clock setup together. Add the WM8731 with
   the first boards that use it.
 - Drop the CPU supply properties already present in the SoC DTSI.

v5->v6:
 - Move the VAR-SOM-6UL CPU supplies, ADC reference and I2C2 setup to
   the codec patch.

v4->v5:
 - Reuse the existing SAI2 file and enable the WM8904 on all four
   existing Concerto boards.

v1->v2:
 - Share the WM8904 description and keep the DART microphone routing in
   a separate file.

 .../imx/imx6ul-imx6ull-var-dart-wm8904.dtsi   | 17 +++++
 .../dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi  |  5 ++
 .../nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi    | 68 +++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    | 24 +++++++
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
 ...z-var-dart-emmc-sd-card-6ulcustomboard.dts |  3 +-
 11 files changed, 124 insertions(+), 7 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
new file mode 100644
index 000000000000..236022f3da10
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+
+&sound_wm8904 {
+	simple-audio-card,routing =
+		"Headphone Jack", "HPOUTL",
+		"Headphone Jack", "HPOUTR",
+		"IN1L", "Line In Jack",
+		"IN1R", "Line In Jack",
+		"IN2L", "Microphone Jack",
+		"IN2R", "Microphone Jack",
+		"Microphone Jack", "MICBIAS";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index e4c3ffff8176..4d9662fb3a5a 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -37,6 +37,11 @@ touch_3v3_regulator: regulator-touch-3v3 {
 	};
 };
 
+&clks {
+	assigned-clocks = <&clks IMX6UL_CLK_PLL4_AUDIO_DIV>;
+	assigned-clock-rates = <786432000>;
+};
+
 &fec1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet1>, <&pinctrl_enet1_gpio>, <&pinctrl_enet1_mdio>;
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
new file mode 100644
index 000000000000..c95dbf3824af
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-audio.dtsi"
+
+/ {
+	sound_wm8904: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,bitclock-master = <&sound_master>;
+		simple-audio-card,format = "i2s";
+		simple-audio-card,frame-master = <&sound_master>;
+		simple-audio-card,name = "wm8904audio";
+		simple-audio-card,routing =
+			"Headphone Jack", "HPOUTL",
+			"Headphone Jack", "HPOUTR",
+			"IN1L", "Line In Jack",
+			"IN1R", "Line In Jack";
+		simple-audio-card,widgets =
+			"Microphone", "Microphone Jack",
+			"Headphone", "Headphone Jack",
+			"Line", "Line In Jack";
+		simple-audio-card,mclk-fs = <256>;
+
+		simple-audio-card,cpu {
+			sound-dai = <&sai2>;
+		};
+
+		sound_master: simple-audio-card,codec {
+			sound-dai = <&codec>;
+		};
+	};
+};
+
+&i2c2 {
+	codec: audio-codec@1a {
+		compatible = "wlf,wm8904";
+		reg = <0x1a>;
+		#sound-dai-cells = <0>;
+		clocks = <&clks IMX6UL_CLK_SAI2>;
+		clock-names = "mclk";
+		AVDD-supply = <&reg_3p3v>;
+		CPVDD-supply = <&reg_3p3v>;
+		DBVDD-supply = <&reg_3p3v>;
+		DCVDD-supply = <&reg_3p3v>;
+		MICVDD-supply = <&reg_3p3v>;
+		wlf,drc-cfg-names = "default", "peaklimiter", "tradition",
+				    "soft", "music";
+		/*
+		 * Config registers per name, respectively:
+		 * KNEE_IP = 0,   KNEE_OP = 0,     HI_COMP = 1,   LO_COMP = 1
+		 * KNEE_IP = -24, KNEE_OP = -6,    HI_COMP = 1/4, LO_COMP = 1
+		 * KNEE_IP = -42, KNEE_OP = -3,    HI_COMP = 0,   LO_COMP = 1
+		 * KNEE_IP = -45, KNEE_OP = -9,    HI_COMP = 1/8, LO_COMP = 1
+		 * KNEE_IP = -30, KNEE_OP = -10.5, HI_COMP = 1/4, LO_COMP = 1
+		 */
+		wlf,drc-cfg-regs = /bits/ 16 <0x01af 0x3248 0x0000 0x0000>,
+				   /bits/ 16 <0x04af 0x324b 0x0010 0x0408>,
+				   /bits/ 16 <0x04af 0x324b 0x0028 0x0704>,
+				   /bits/ 16 <0x04af 0x324b 0x0018 0x078c>,
+				   /bits/ 16 <0x04af 0x324b 0x0010 0x050e>;
+	};
+};
+
+&sai2 {
+	assigned-clock-rates = <0>, <11565177>;
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
index 6c87e3ad8c94..418ec6d0a4ed 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,12 +8,13 @@
 #include "imx6ul.dtsi"
 #include "imx6ul-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ul-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6UL, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6UL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ul-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ul",
 		     "fsl,imx6ul";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 14357015dc90..48660fa34647 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -53,6 +53,16 @@ &clks {
 	assigned-clock-rates = <786432000>;
 };
 
+&i2c2 {
+	clock-frequency = <100000>;
+	pinctrl-names = "default", "gpio";
+	pinctrl-0 = <&pinctrl_i2c2>;
+	pinctrl-1 = <&pinctrl_i2c2_gpio>;
+	scl-gpios = <&gpio4 20 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	sda-gpios = <&gpio4 19 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_i2c1: i2c1grp {
 		fsl,pins = <
@@ -61,6 +71,20 @@ MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
 		>;
 	};
 
+	pinctrl_i2c2: i2c2-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_VSYNC__I2C2_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c2_gpio: i2c2-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_HSYNC__GPIO4_IO20		0x1b0b0
+			MX6UL_PAD_CSI_VSYNC__GPIO4_IO19		0x1b0b0
+		>;
+	};
+
 	pinctrl_tsc: tscgrp {
 		fsl,pins = <
 			MX6UL_PAD_GPIO1_IO01__GPIO1_IO01	0xb0
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
index c6aa4de365d7..7288122c26da 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index c7b06de38859..98cd3895b20c 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
index aa0a7eade4da..42ff7e589f54 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,12 +8,13 @@
 #include "imx6ull.dtsi"
 #include "imx6ull-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ull-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ull",
 		     "fsl,imx6ull";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 22524f1522eb..62ff3a50951f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -14,7 +14,7 @@
 #include "imx6ul-var-som-wifi.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 04e6dd6bb329..82d4c5f1f213 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -13,7 +13,7 @@
 #include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-var-som-audio.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
index 3b541625d76d..58deb9e27364 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ulz-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -8,11 +8,12 @@
 #include "imx6ulz.dtsi"
 #include "imx6ulz-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-dart-wm8904.dtsi"
 #include "imx6ulz-var-dart-6ulcustomboard.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card on VAR-6ULCustomBoard";
+	model = "Variscite DART-6UL with i.MX6ULZ, eMMC, SD card & WM8904 support on VAR-6ULCustomBoard";
 	compatible = "variscite,dart-6ul-imx6ulz-emmc-sd-card-6ulcustomboard",
 		     "variscite,dart-6ul-imx6ulz",
 		     "fsl,imx6ulz",
-- 
2.47.3

