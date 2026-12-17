Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511879;
	b=04vmcAdnowGLOsD9K68430LMMX2wPFu2gdu8jsvvOAm2M4VvqkDlzY3oG7v5DraR7M7t
	 xz6aOiePRB2wmBoYcH0LKxCYIzRa8tfoJ+Oo6y7ZxY5K6VzM+GzAbTxF8nxr0HsuUV1CD
	 kKCb1qtJazeUUCMzYZFvBLMcTiIz4NQuEC3+dLQAG3unwxMkwDu2HpHDsKsPez+Zk2Uey
	 lWkFYo2pNB86NKwmFTRhDk3qipiXuPmMabx8iLpLl3gvqm82g00fGfG7VNvbYjNg9YIXs
	 RYq/CXcJJrB0CsSFagChETt25s8BtfXXXhcMqyfFdbC+5WoL97s7PrYZ9HyfVCXnBWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
	b=qVNV3UrztzUzLOQ7int5Vk8MXuzEqtJGPlHIreUpsre32VVeMfAGF+4ZQxeHES7Aecv/
	 8YbVSqJEROoJHn9AzsBwOYFsfZ0ggFPKwFLczX3GkFhlWi4l+B8v7/0cl/wRJS+ZsmT6i
	 mIkB+Ki4syEMzXgDU9QHJ5hSmIPn80Ne8FJeI5xRz7m8Th879/+Sxf4QEspwV4ioiH6Wl
	 wj+lvyJ3ajfJUi/ls9Y/3D9OmyhiCv1ozfhrkt0YEFdQJYqXeKX/Ykva7WPjEL+As/Rt7
	 Ma/CAsUTXQCnCqjblEHfRigthjOXXAvQ5p54OiN7+tcWBKljK0j6v5NsSLrv9ErmvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDCwiifK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E2D606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E2D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cDCwiifK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso483879f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511877; x=1798116677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=cDCwiifKn/2dPX8FqhXN4Ldz/pzyQmOZV3KMMZymN12niPVEOWgRRjgeIyy48JDuEq
         pLI3L+t1nNGcsA++IV3oDIjNdkL5k+JRSSmriRUMGLMRikhSn6uWf2WxcgtXi+VsHzmC
         cYSVklU3A8e9IJwpiPE3pghUVfQYRHOnte1sv62gNHHocYey0BhpR7SAm/Iiml/gqExe
         hFFoM7o37nkXV/eYJ9Cke/rOAAyWOBndVzVq4nW/AjuRH80k3RDDlnoDEaC9hn+s9H7z
         CfGkKAsbvXFdTYZOpZkiIKa1IX6/+CnRdpFSfDKNuzVuG/S4uvPIneYJzvUOZIKMst7k
         8UgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511877; x=1798116677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tG8B0N2tAQdLsn7pp1XV1VsUyk4Gr1XIeXZGYs7RvW8=;
        b=uOcutwfkQlvlTRUy7csie4X8WYTOVp+vbfONUaTcqpG6v1c1JNog79BAypxWeaIjTe
         M5+CBK2a22i9N2cISoSpyekNklHLmpV2i88lxhYiziv2nZkbtx1Yk2d9e2g9A70fVatn
         vorK49k8r4P0dYHmJ9enrZ0F6ewVss41KIPCc6NnINJ0EvQvvE9DkATlJP9V+Gz6KJMx
         JidrMlihZXKeKJHK3x8bmoumW4iKv4oNn7XYqy8Jdv7Nq/XDde58PaV4lmOivpzKAVlY
         Xv0HsQgX+AQ5zKdhU7ta6gA0Ib+gthS5hO21+RaY8d3sEt2eaEw/u0HBFoz543fR/1hg
         ueag==
X-Forwarded-Encrypted: i=1; AL+hErHpcohYd1hpnXp0mWA9e7GIs0GlBEwHU0Koy1maXt721zqaiTZYQNn8RoB1gqFwACWaICAvygI0LpLID1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuNqy2i7jUWPnngWsKcTRKZ6uUsRxgXPbW/qHRcKJY3igupPhl
	n6pBt8F7fpfFVQycnq8VfHRc3ullRZ55VYfDh4hPLxx5yI2jMKEM9WtB
X-Gm-Gg: AZFdTZcKi0b17apO6ryzFDuSJwT5B6Zn4Pm5k52ApJgLLhaK1Z4MI6XGle9DUOdpAsf
	KTuD/5w1oHXBwI07/fM/uIiJkMi5bv28Hr6B0P6RyLvyOHvPZ/q9DGkG+17Ky4VQBqo5hv9Nlt5
	Xbjgs5woZ71ixYP8/a+mQFFt/5gX/RhepX/GRl/UWH9b7PkFWMqZ6CMLkPAJav47bJ6l9J+f0E5
	2aPkgf45RBUNW7sjr1g7t+O15CwG2UmzKAteLR2gTaCewQvHwynhIihrbESPmIVxwHt1UV83ae5
	tX75FaxZN/zdufBAe+NaMp/bZHhWTnh9JUAWAh4YBYl2+8E8dKQZ26W8J3JlXrDEkYMBCfEkMo7
	cMecqOyAcUwsk5FfZ3xNpm+kxgRCQienmVpBuivx2VHEWGQQzo8cQGDMp+MlUCKUyayJzIDI/Z7
	JO0o0n2jjEb+CdTr5NPj7BIpmvo3zwHHLaosolWhEMa+SYDFu4/JWj6cP63BzJdMYcPwnzBCTHv
	uytmnOVDqKHtwu659FPWDwrFojRbgnI/ACW4dqlrOEGSNbdMMK/tihzP9tmYxh6qegHLAYL9lCa
	iI2SmYZwou4YwffGFIwMpdgPurjgF5IGSsNGMcCyJlA/PfvGdmg7RaTT033AIIDDZY8bwTnWVwf
	t70Erj/s7QsYgrPOTWXED5JsC9IhXX0F8owkYWqmqyL4MgOTxbHgHg/sQ0rrK18w5IoOEZiWyi0
	v5TzcazRgIeYQ=
X-Received: by 2002:a05:6000:26d0:b0:4ec:b7a9:efa5 with SMTP id ffacd0b85a97d-4ecb7a9efccmr990113f8f.23.1797511877068;
        Thu, 17 Dec 2026 04:51:17 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:16 -0800 (PST)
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
Subject: [PATCH v7 15/19] ARM: dts: imx6ul: Update the existing Variscite Concerto boards
Date: Thu, 17 Dec 2026 13:50:11 +0100
Message-ID: <9342660d999301b27c8c36c4cb9c44c2b39c2892.1797508448.git.stefano.r@variscite.com>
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

Add GPIO bus recovery on I2C1 and describe the touchscreen on
the Concerto carrier. Move UART5 into the i.MX6UL and i.MX6ULL
carrier files so the common file can also be used on i.MX6ULZ,
which lacks UART5.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Move the SNVS pin changes and the switch to SoC-specific carrier
   files to the earlier fix. Keep the UART5, I2C and touchscreen
   changes here.

v5->v6:
 - Move the SoC-specific carrier files to the module patches.

v4->v5:
 - Reuse the existing Concerto common file and add I2C1 bus recovery
   and the external touchscreen.

v2->v3:
 - Use a falling-edge interrupt for the touchscreen.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  7 ----
 .../imx/imx6ul-var-som-concerto-board.dtsi    | 14 +++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 41 +++++++++++++++----
 .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  4 +-
 .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  4 +-
 .../imx/imx6ull-var-som-concerto-board.dtsi   | 14 +++++++
 .../nxp/imx/imx6ull-var-som-concerto-full.dts |  4 +-
 .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  4 +-
 8 files changed, 68 insertions(+), 24 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 48660fa34647..91c376d983d0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -64,13 +64,6 @@ &i2c2 {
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
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
index b9d9acaca247..b44093b393c0 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6UL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6UL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 5abb620801ee..cdd5be9738a8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -55,10 +55,27 @@ &can1 {
 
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
@@ -93,6 +110,20 @@ MX6UL_PAD_UART3_RX_DATA__GPIO1_IO25	0x1b0b0	/* GPLED2 */
 		>;
 	};
 
+	pinctrl_i2c1: i2c1grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__I2C1_SCL		0x4001b8b0
+			MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
+		>;
+	};
+
+	pinctrl_i2c1_gpio: i2c1-gpio-grp {
+		fsl,pins = <
+			MX6UL_PAD_CSI_PIXCLK__GPIO4_IO18	0x1b0b0
+			MX6UL_PAD_CSI_MCLK__GPIO4_IO17		0x1b0b0
+		>;
+	};
+
 	pinctrl_rtc: rtcgrp {
 		fsl,pins = <
 			MX6UL_PAD_JTAG_MOD__GPIO1_IO10		0x1b0b0 /* RTC alarm IRQ */
@@ -151,14 +182,6 @@ &uart1 {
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
index caac6c58e2ad..10ffdb3989f8 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ul-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
index 98cd3895b20c..158d6fab44b1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
@@ -11,11 +11,11 @@
 
 #include "imx6ul-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6UL CPU)";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
index 609670c03a63..38845763ebd1 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-board.dtsi
@@ -9,6 +9,14 @@
 
 #include "imx6ul-var-som-concerto-common.dtsi"
 
+/* ttymxc4 UART */
+&uart5 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart5>;
+	uart-has-rtscts;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet2_gpio: enet2-gpiogrp {
 		fsl,pins = <
@@ -16,6 +24,12 @@ MX6ULL_PAD_SNVS_TAMPER5__GPIO5_IO05	0x1b0b0
 		>;
 	};
 
+	pinctrl_ft5x06_ts_gpio: ft5x06-ts-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER9__GPIO5_IO09	0x80000000
+		>;
+	};
+
 	pinctrl_gpio_key_wakeup: gpio-keys-wakeupgrp {
 		fsl,pins = <
 			MX6ULL_PAD_SNVS_TAMPER8__GPIO5_IO08	0x17059
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
index 22a3232074ef..825553f297e4 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
-#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-wifi-brcm.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
+#include "imx6ull-var-som-concerto-board.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
 #include "imx6ul-var-som-enet1.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
index 82d4c5f1f213..c943133abc93 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
@@ -10,11 +10,11 @@
 
 #include "imx6ull-var-som.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ull-var-som-concerto-board.dtsi"
-#include "imx6ul-var-som-sd.dtsi"
 #include "imx6ul-var-som-enet2.dtsi"
-#include "imx6ul-imx6ull-var-wm8904.dtsi"
 #include "imx6ul-var-som-lvds-panel.dtsi"
+#include "imx6ul-var-som-sd.dtsi"
 
 / {
 	model = "Variscite VAR-SOM-6UL Concerto Board (6ULL CPU)";
-- 
2.47.3

