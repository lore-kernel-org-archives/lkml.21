Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964878;
	b=Utfx/kjvMw9CijxFbaPMQeJWJxqGHODNn4Ar23wsgddg8EZnM7iZQfpqpLbHpjumrZp1
	 Csc2ue0inBHMRTHEN2sSyBktgj+eBGovSUb3E0SlEcOfygYqYFkI0KuYRJQ2jdFlqEztN
	 b+Bdc/nSghPxInFhTxxzxKKGI66Frz315TntP0zRP1KKvLMEmp9AEmg33zo1TuwtYxl3j
	 Ql8d1+V/u14KdSe6U3HeBr52gPN+2PlkUV1OvQBw5sif2KyXKKVM4oeRwRuE29Ac6MEis
	 TXyv0mvp8duSuozrXGPwav5Z3EnmJg8r/hTPOqRHZ63ZoDClNT3VPAtsSBUz5OEqaTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
	b=LL3RQCJJc2cWXh1Vdac3ZjbkSyR2k/rsD6QOO0WTJ3Exfv4ZVATyo0v4aB7f8MkdQHSz
	 +fwsikJtJPHWtDwhNRJmhRACcdcd/QG7+JY5Oz1j4VCz9xm7s3EwRFuUOq4S4kwTMkGou
	 Di3hqIqDF+7bi+otBQUCehioEcgys54iCqouMbV8GC7xPTfcs3qw+y3H9oWrUS8naeRrx
	 XAFSrbt6/x02mAltcwgUu1nCl1+dXmipqDz+nrrkk+OJO4WuRbZ38AK5BpQtSi0yPoMkV
	 vJzIRXPEd6OU0PNxiRGltc5eUiHBmzl2Lrj6q0Sh2Jlk9LYplA4+PvMcpSmOxXkumMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PRchsIzl;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09C3606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09C3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=PRchsIzl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so98177815e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 07:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1795964876; x=1796569676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=PRchsIzlPuIttD83y6eREmsiXcm2mUVZQf0CHYmtOI8iWgt4uK7YxsCnjnkgqMfX25
         OnIZbmLsuXh8dgOaurTuSdB2QtoxgpK12kU2O+wmMzmBYOisClxQIQZiOgMPiMfvWlNW
         4hGGeOz6x62PohyXznyhSh1l8wGqwOMdtgXII=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795964876; x=1796569676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHYaIHWCcr3aHjV3ObKLJNiC8HeUBK4L+dNhQpZt30M=;
        b=zKHeyEyDjynPPK5Rr7qcNV0fnE7kmlKD1DRDXP4C3zrC9G/JhVOksk6mnpNl+Jzx38
         AfQmjfryyHfTbJ9WzQgnoSCc7HCpsBmiVXI79WO+ddxttQVAUtKKLGwlb0bLLREKZi72
         e1ZfWxDhDP93gHEd0zOderUzuEjZFOFkmxiFeVzI4cHj+/mY2enmS5aM+DlgWAfWkSFL
         Y5XPAz/85acfjmI0j3bO9Qg+ynT7kRwoc6xVtb41nBrmRF9d6y13dSdB9gCnRlNJQsSM
         dhs5LdBMivq6I1vdfdMWtHBQwe0LCCouv0ifNFiB3ErPfKMfMjYWquzYtdcuGg+ReCbq
         svFg==
X-Forwarded-Encrypted: i=1; AL+hErHnjL+vcRuvR/CoRYY0s5JQfrilTZygTG3Mhjff1ES1qvMwDGuAOKRDK7iIZ5K6R/FrK7BXCFSXJrUPRjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z99Mp+cks8a+Kdn/apzMKTucf1grghm35S9WwY84ddnJwpatdrA
	LtbiMo5HpHbg6geQ+YvZVFqEFugD7/MCh5H1f+a8KFzYMpXAtcwIrrfgSvZzTpurVCs=
X-Gm-Gg: AZFdTZc6mQFGqTGaqyifP/Uyu8kUgaEpK49wQBM5+UyKtb6YpDC/l7Mz0AAtmhpYHkp
	AD1maKB8o0U9ziEET7MCo48DO/pMuoAoOXxnavAl4NFoGiyQVY4aRJtMn2sB5h5AkNtojoPhzZn
	fAj0kQvdzPtleyzazo8Dlh2lxy7SiPG8qLyEQ0bA7bYbXkS/DQEHLELYO1PHkgi4W3bsJA/iEfL
	gLCiwfEQR8NDQm/IW0UCgJPp9LxoUsU9gNTVtdmS0lnUYwC4BSKghnJ+1mr4ZPiTClA3/Lvzs93
	RMe4ZxX0geH6ubVj9Ut1kx2tpvcRS9T85qG7nibJ8ZNzdNvljtPn4QB+CksSSMaG/cZrg9uOC6m
	YRUWqTC7WcBnTcFXZuNoY4eeSRi90IDiAXn/l4me0a6infwPcqAFR3TsR5Ny7OmZOsWlTLdFiyD
	i189wOYaZDK3z2/sYVdu+bctVYAfk1ZXPFbvnM80ukv0jgosVe8QrRLpZy5xWyB3N4vXz9DXkcL
	LFZDP4nn/JjijU4jSAUP8UwZcNwkLvaw7p12uXw9E7Dsqbarf6JZUxIUhzD48YhUJZZI/SBAqsA
	cGFmwJzZlpyh6S2TFhFlJPSA6wpEYsIb/qNTYuzUNT077C/LTMFeKH1LjWwhhXdfCWU0AGMl34G
	X5QFGfm2SauMhox0zbB/kR9SoWhnayDqzHZ5Rh39HBq9/vQnrlBJS50JDbhDbW22U9PmvpUMqie
	dnvmdq3yO82YU7DL9MxErHjWicwQ==
X-Received: by 2002:a05:600c:4e02:b0:4a4:4d57:8462 with SMTP id 5b1f17b1804b1-4bb88812b1cmr604494975e9.24.1795964876150;
        Sun, 29 Nov 2026 07:07:56 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm878325255e9.7.2026.11.29.07.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 07:07:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Sun, 29 Nov 2026 16:07:36 +0100
Message-ID: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

Add boot phase properties to the resources needed during the boot
process.

The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
watchdog, PMIC, GPIO and boot device access.

Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
Based on imx/dt64, which includes the board device tree files.

 .../dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi     | 11 +++++++++++
 arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi | 10 ++++++++++
 2 files changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
index 5338aeb6ec92..5e96159cbd16 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp-ctouch2.dtsi
@@ -40,6 +40,7 @@ reg_usdhc2_vmmc: regulator-usdhc2 {
 		regulator-max-microvolt = <3300000>;
 		gpio = <&gpio2 19 GPIO_ACTIVE_HIGH>;
 		enable-active-high;
+		bootph-pre-ram;
 	};
 };
 
@@ -49,6 +50,10 @@ &flexcan2 {
 	status = "okay";
 };
 
+&gpio2 {
+	bootph-pre-ram;
+};
+
 &i2c2 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
@@ -71,6 +76,7 @@ &pwm2 {
 &uart2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_uart2>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -109,6 +115,7 @@ &usdhc2 {
 	cd-gpios = <&gpio2 12 GPIO_ACTIVE_LOW>;
 	bus-width = <4>;
 	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -137,6 +144,7 @@ pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_RESET_B__GPIO2_IO19	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_uart2: uart2grp {
@@ -144,6 +152,7 @@ pinctrl_uart2: uart2grp {
 			MX8MP_IOMUXC_UART2_RXD__UART2_DCE_RX	0x40
 			MX8MP_IOMUXC_UART2_TXD__UART2_DCE_TX	0x40
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2: usdhc2grp {
@@ -156,11 +165,13 @@ MX8MP_IOMUXC_SD2_DATA2__USDHC2_DATA2	0x1d0
 			MX8MP_IOMUXC_SD2_DATA3__USDHC2_DATA3	0x1d0
 			MX8MP_IOMUXC_GPIO1_IO04__USDHC2_VSELECT	0xc0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc2_gpio: usdhc2gpiogrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_SD2_CD_B__GPIO2_IO12	0x1c4
 		>;
+		bootph-pre-ram;
 	};
 };
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
index 33066247cd2c..6cc02780a0c3 100644
--- a/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx8mp-icore-mx8mp.dtsi
@@ -29,6 +29,7 @@ &i2c1 {
 	clock-frequency = <100000>;
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_i2c1>;
+	bootph-pre-ram;
 	status = "okay";
 
 	pca9450: pmic@25 {
@@ -38,8 +39,11 @@ pca9450: pmic@25 {
 		pinctrl-names = "default";
 		pinctrl-0 = <&pinctrl_pmic>;
 		reg = <0x25>;
+		bootph-pre-ram;
 
 		regulators {
+			bootph-pre-ram;
+
 			buck1: BUCK1 {
 				regulator-always-on;
 				regulator-boot-on;
@@ -119,6 +123,7 @@ &usdhc3 {
 	pinctrl-0 = <&pinctrl_usdhc3>;
 	pinctrl-1 = <&pinctrl_usdhc3_100mhz>;
 	pinctrl-2 = <&pinctrl_usdhc3_200mhz>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -126,6 +131,7 @@ &wdog1 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_wdog>;
 	fsl,ext-reset-output;
+	bootph-pre-ram;
 	status = "okay";
 };
 
@@ -135,12 +141,14 @@ pinctrl_i2c1: i2c1grp {
 			MX8MP_IOMUXC_I2C1_SCL__I2C1_SCL		0x400001c3
 			MX8MP_IOMUXC_I2C1_SDA__I2C1_SDA		0x400001c3
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_pmic: pmicgrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_NAND_CE0_B__GPIO3_IO01	0x1c0
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3: usdhc3grp {
@@ -157,6 +165,7 @@ MX8MP_IOMUXC_NAND_CE3_B__USDHC3_DATA6	0x1d0
 			MX8MP_IOMUXC_NAND_CLE__USDHC3_DATA7	0x1d0
 			MX8MP_IOMUXC_NAND_CE1_B__USDHC3_STROBE	0x190
 		>;
+		bootph-pre-ram;
 	};
 
 	pinctrl_usdhc3_100mhz: usdhc3-100mhzgrp {
@@ -195,5 +204,6 @@ pinctrl_wdog: wdoggrp {
 		fsl,pins = <
 			MX8MP_IOMUXC_GPIO1_IO02__WDOG1_WDOG_B	0xc6
 		>;
+		bootph-pre-ram;
 	};
 };
---
base-commit: 8cfe8506008e75f27c7299715bf3ab75732ee18c
branch: engicam-imx8mp-icore-bootph

-- 
2.43.0

