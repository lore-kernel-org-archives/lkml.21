Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649578;
	b=HhBzzkF0yWdQCr4SGH3fgS7jxmqQjQhe/pXwxl4/7L9IIWFW7Nq8FMRfL9jGxIIBBKIP
	 c3+VRNYVHBTj6E+CoOQeVJkOCX7sWi62cTeDHEjQpu1xU1gCO+xKkSEHejH5C/Chmb3Nl
	 nAE8sMhtJw9Jp5xSDmv3EjfYmtIiG247lrtPuTNkH8ODuDLP9m9xX6Md165qF0NSl7lGn
	 SNshjgMolMLci1h0E6eTC3xzdhbpqL20qBHDCF3A7PcKZP5Fz7gbdwPR8zCELJPyVmz4y
	 YUQCxLI/xXQU+4pLheDZMC/aG/E2cxi6Ie+reZlCC5TpYTRbmRhu+8qLvNskS0gABxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qfXRInMHs9YCyf+EuGrRcJUPWfxXO6Q19tK9Sl5R7+o=;
	b=BqrXJvRmVp9fMohr3T+CtHoDdUD3ZgXtJTYebpcNfna+Ptbyky0Rkoe9w/t3iJsXV1F3
	 nhrQOwGnpjc0R1jB6oPKe4/vpaIpPDlmJbDAor9rZv3d0miXj7rOImach/uwC8+JMCsYW
	 RqTSI13GIsqVyoCuoCgxstTWzD6JYuqRPrtNyZvAM/ELQeTxRouwvalFxY9Y+pOoAxYu3
	 UT4EE/aVh04HxK3cL2es4kUjsvnEXB3OATc5bUXthpEZ4Q2JgjJFfRkm/cppVfLUzTlhc
	 oWm7MkdjQmmRi2DR6ysReuzFVTLYQLTmqcHFGGA+QJEsRaieY68cS7uKxIcWRtajtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VjMEEv8;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455A8606A6B8
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455A8606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VjMEEv8
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff4679153so6312691f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798649576; x=1799254376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfXRInMHs9YCyf+EuGrRcJUPWfxXO6Q19tK9Sl5R7+o=;
        b=0VjMEEv8YbKZ54ff3jDJpDmxPIR8vmT7tXOo0EMJLuHaKdgTKe4z+Asty7Med5rj6S
         78JEDyDe6CJ8p8n/5kUmqimbWep15rctpy18CCADWmPWgctRGURIBjPEZEyUwQ27boB+
         RRaTPATk3bvgRbYDmmhrAOydDQdDi1eqkbJ7+4JM1J8GFBKoUVokuJ+xABY8BxhIaN04
         B4uIYCKNnX+QBs7R5Ae7qcYva6lKunJgwV0J8FdkPwPRW36YsbIZ4z3ZUlAKJFGQJoav
         MOX48eZIPzGW56J8KkgwMPI71+bdkZ22db73icjtaofnecNB5cQDSSqQM84ds+w9VebR
         b2eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649576; x=1799254376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qfXRInMHs9YCyf+EuGrRcJUPWfxXO6Q19tK9Sl5R7+o=;
        b=FcMl6ngsOACZw7zokiK18sgrK08V7Zt8rrTBTe06M4369uCZwGF3SK2WNkHmZwpt9b
         M+zi4BhyhBBRo9Vc3ilcTBn41sKm8ptLQ+X4UssAzAHhghFL+OgPRq1x2eCogAUyAojY
         8Jc1CK6fLjlXT7op9CQpB9NNSS0SZ7w5uO32ADjLD8a7c6hNAcvXlwBvkgPcK9AoQ71r
         dnHIYqoajhRVFR6rCbR7936AMT59Qct+8wU6SB51k4VErLnnobXwMvOvWqPI86rH19rB
         T1N7m4HHisa5JujzUNhEd/PuNnxSSruCRG4KwNVPw4dhDpULlFi/3lpuFUgtqyai24RO
         JZeQ==
X-Forwarded-Encrypted: i=1; AL+hErFh6cnu2GiSyd3C7DeAXOOOGv4aFoL9+igwDbNvAo/4Wes1XOLPviyIu9T3n/VRT/NhaV/T1m9F0Xh6N/0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgkC9E8wmPy1oE+FWoKSR2/kPZGUpzKs07ri982bjqzCE3o5sz
	b8MyDtKURa6iu5QHQ4cdQkZk2ub5LlbE4Az74jxvWXdK4MLL+tzmFY+E
X-Gm-Gg: AZFdTZej7sTYXrZX+KG3Yj2IQyC8o0pM0+vxermDjEELIETDQN1Qbg3j5Fhv174diGo
	ICTh2s+jdLLoxmGfuI7P7UKj6ekdpUSTl5Y3pCxsKYIKWfXhGkf/KrtuWqLH0QSliWb+XVxy67u
	p+eXbc/e9QZrD1Xdp+udYlvzYv1vPokLXZ47McouTTTJO5QhqC000PPpvfog1RDTz3qhn/EuVRC
	ulsJPiHDvgGfxiYPBh9p0rDC40esBeBGyM2+lbChcQpVzfYCTX0d+nn7vpCaz+2uTuspAeW76ZV
	DqcA070fGV5kph8L9iijJ76J7d25j58mq7vXVBASYJYsWFfwqQh4OKNwyFeA8ySTTPZ2B8uMAd1
	Q9o7M8hl45ibWc5B5ELIg58u/Q7u4H3eCEgECB3TvXZjK6eEuS3rGnTLZBIVWOoeFnCmtT2sczb
	r20TwkXElur0DFmqUx2mX1lUGa6Wr0WdFknOEfzBppMDaJot6MxxekR4ebaOXed8BCjcYxjE7Dg
	OHO16Gk6ulN5kiiu75ly78lJWeUtyOy1E2NPqOX+r+4ybD2Q1vQ7XXPprtz+V7bpX5trnCM9V1a
	09aDxMNpS3H5ZDQCAGMbAePkg5bz1Y1/xwRus/uNT/5eCluk1kXaMHQbUmnZ90Tl+03NjRPGkIg
	C97idJvgbUtgslQEFj+9+FP+Nrjxb3TzA4p8ARUWZ7DcF+WK8xngz9xTzgmWDPDKA4BbghQ9CmV
	jdEhi/IzHPB1sz
X-Received: by 2002:a05:600c:a316:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bdcf85c5e6mr298542525e9.3.1798649575523;
        Wed, 30 Dec 2026 08:52:55 -0800 (PST)
Received: from bojack.localdomain ([185.2.144.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm496283455e9.0.2026.12.30.08.52.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:55 -0800 (PST)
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
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Maud Spierings <maudspierings@gocontroll.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Shawn Guo <shawnguo@kernel.org>
Subject: [PATCH v1 3/3] arm64: dts: imx952-var-dart: Add support for Variscite Sonata board
Date: Wed, 30 Dec 2026 17:51:49 +0100
Message-ID: <2b583d7a195f94430a307618d96e2b0387727724.1798555375.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798555375.git.stefano.r@variscite.com>
References: <cover.1798555375.git.stefano.r@variscite.com>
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

Add device tree support for the Variscite Sonata carrier board with
the DART-MX952 system on module.

The Sonata board includes:
- microSD card slot
- USB host ports and a dual-role USB-C port
- UART interfaces
- GPIO expanders, buttons and LEDs
- RTC and TPM
- Capacitive and resistive touch interfaces
- SoC and SPI CAN controllers

Add a Cortex-M7 variant with remoteproc support and the peripherals
reserved by the M7 firmware.

Link: https://variscite.com/carrier-boards/sonata-board/
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 arch/arm64/boot/dts/freescale/Makefile        |   3 +
 .../dts/freescale/imx952-var-dart-m7.dtsi     |  68 +++
 .../freescale/imx952-var-dart-sonata-m7.dts   |  71 +++
 .../dts/freescale/imx952-var-dart-sonata.dts  | 467 ++++++++++++++++++
 4 files changed, 609 insertions(+)
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
 create mode 100644 arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index a86861e3d801..27a05231f950 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -1150,6 +1150,9 @@ dtb-$(CONFIG_ARCH_MXC) += imx952-evk-mqs.dtb
 
 dtb-$(CONFIG_ARCH_MXC) += imx952-frdm.dtb
 
+dtb-$(CONFIG_ARCH_MXC) += imx952-var-dart-sonata.dtb \
+			   imx952-var-dart-sonata-m7.dtb
+
 imx8mm-kontron-dl-dtbs			:= imx8mm-kontron-bl.dtb imx8mm-kontron-dl.dtbo
 imx8mm-kontron-bl-lte-dtbs		:= imx8mm-kontron-bl.dtb imx8mm-kontron-bl-lte.dtbo
 
diff --git a/arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi b/arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
new file mode 100644
index 000000000000..7353d388d894
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx952-var-dart-m7.dtsi
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Cortex-M7 configuration for the Variscite DART-MX952
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ */
+
+/ {
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		m7_reserved: memory@80000000 {
+			no-map;
+			reg = <0 0x80000000 0 0x1000000>;
+		};
+
+		vdev0vring0: vdev0vring0@88000000 {
+			reg = <0 0x88000000 0 0x8000>;
+			no-map;
+		};
+
+		vdev0vring1: vdev0vring1@88008000 {
+			reg = <0 0x88008000 0 0x8000>;
+			no-map;
+		};
+
+		vdev1vring0: vdev1vring0@88010000 {
+			reg = <0 0x88010000 0 0x8000>;
+			no-map;
+		};
+
+		vdev1vring1: vdev1vring1@88018000 {
+			reg = <0 0x88018000 0 0x8000>;
+			no-map;
+		};
+
+		vdev0buffer: vdev0buffer@88020000 {
+			compatible = "shared-dma-pool";
+			reg = <0 0x88020000 0 0x100000>;
+			no-map;
+		};
+
+		rsc_table: rsc-table@88220000 {
+			reg = <0 0x88220000 0 0x1000>;
+			no-map;
+		};
+	};
+
+	cm7: remoteproc-cm7 {
+		compatible = "fsl,imx95-cm7";
+		mbox-names = "tx", "rx", "rxdb";
+		mboxes = <&mu7 0 1>,
+			 <&mu7 1 1>,
+			 <&mu7 3 1>;
+		memory-region = <&vdev0buffer>, <&vdev0vring0>, <&vdev0vring1>,
+				<&vdev1vring0>, <&vdev1vring1>, <&rsc_table>,
+				<&m7_reserved>;
+		memory-region-names = "vdev0buffer", "vdev0vring0", "vdev0vring1",
+				      "vdev1vring0", "vdev1vring1", "rsc-table",
+				      "m7-reserved-ddr";
+	};
+};
+
+&mu7 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts b/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
new file mode 100644
index 000000000000..2f440da1c550
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata-m7.dts
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright 2027 Variscite Ltd.
+ */
+
+#include "imx952-var-dart-sonata.dts"
+#include "imx952-var-dart-m7.dtsi"
+
+/ {
+	model = "Variscite DART-MX952 M7 on Sonata-Board";
+
+	/* SAI3 requires eDMA2, which is reserved for the Cortex-M7. */
+	sound-wm8904 {
+		status = "disabled";
+	};
+};
+
+/* Reserve the peripherals used by the Cortex-M7 firmware. */
+&edma1 {
+	status = "reserved";
+};
+
+&edma2 {
+	status = "reserved";
+};
+
+&flexcan1 {
+	status = "reserved";
+};
+
+/* Keep Linux I2C, SPI and UART controllers running in PIO mode. */
+&lpi2c3 {
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
+&lpi2c4 {
+	status = "reserved";
+};
+
+&lpi2c8 {
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
+&lpspi7 {
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
+&lpuart1 {
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
+&lpuart3 {
+	status = "reserved";
+};
+
+&lpuart5 {
+	/delete-property/ dmas;
+	/delete-property/ dma-names;
+};
+
+&lpuart8 {
+	status = "reserved";
+};
+
+&sai3 {
+	status = "disabled";
+};
diff --git a/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
new file mode 100644
index 000000000000..5e6d5676c4ae
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx952-var-dart-sonata.dts
@@ -0,0 +1,467 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Variscite Sonata carrier board for DART-MX952
+ *
+ * Link: https://variscite.com/carrier-boards/sonata-board/
+ *
+ * Copyright (C) 2027 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/leds/common.h>
+#include "imx952-var-dart.dtsi"
+
+/ {
+	model = "Variscite DART-MX952 on Sonata-Board";
+	compatible = "variscite,var-dart-mx952-sonata",
+		     "variscite,var-dart-mx952",
+		     "fsl,imx952";
+
+	aliases {
+		gpio0 = &gpio1;
+		gpio1 = &gpio2;
+		gpio2 = &gpio3;
+		gpio3 = &gpio4;
+		gpio4 = &gpio5;
+		i2c0 = &lpi2c1;
+		i2c1 = &lpi2c2;
+		i2c2 = &lpi2c3;
+		i2c3 = &lpi2c4;
+		i2c4 = &lpi2c5;
+		i2c5 = &lpi2c6;
+		i2c6 = &lpi2c7;
+		i2c7 = &lpi2c8;
+		mmc0 = &usdhc1;
+		mmc1 = &usdhc2;
+		mmc2 = &usdhc3;
+		serial0 = &lpuart1;
+		serial4 = &lpuart5;
+		serial7 = &lpuart8;
+		spi6 = &lpspi7;
+	};
+
+	chosen {
+		stdout-path = &lpuart1;
+	};
+
+	clk_osc_can0: clock-osc-40m {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <40000000>;
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		button-back {
+			gpios = <&pca6408_1 7 GPIO_ACTIVE_LOW>;
+			label = "Back";
+			wakeup-source;
+			linux,code = <KEY_BACK>;
+		};
+
+		button-down {
+			gpios = <&pca6408_1 6 GPIO_ACTIVE_LOW>;
+			label = "Down";
+			wakeup-source;
+			linux,code = <KEY_DOWN>;
+		};
+
+		button-home {
+			gpios = <&pca6408_1 4 GPIO_ACTIVE_LOW>;
+			label = "Home";
+			wakeup-source;
+			linux,code = <KEY_HOME>;
+		};
+
+		button-up {
+			gpios = <&pca6408_1 5 GPIO_ACTIVE_LOW>;
+			label = "Up";
+			wakeup-source;
+			linux,code = <KEY_UP>;
+		};
+	};
+
+	gpio-leds {
+		compatible = "gpio-leds";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_leds>;
+
+		led-heartbeat {
+			label = "Heartbeat";
+			gpios = <&gpio3 27 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "heartbeat";
+		};
+	};
+
+	reg_usdhc2_vmmc: regulator-vmmc-usdhc2 {
+		compatible = "regulator-fixed";
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_reg_usdhc2_vmmc>;
+		regulator-name = "VDD_SD2_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		gpio = <&gpio3 7 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		off-on-delay-us = <12000>;
+	};
+};
+
+&flexcan1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_flexcan1>;
+	status = "okay";
+};
+
+&gpio1 {
+	status = "okay";
+};
+
+&lpi2c3 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default", "gpio", "sleep";
+	pinctrl-0 = <&pinctrl_lpi2c3>;
+	pinctrl-1 = <&pinctrl_lpi2c3_gpio>;
+	pinctrl-2 = <&pinctrl_lpi2c3_gpio>;
+	sda-gpios = <&gpio2 28 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	scl-gpios = <&gpio2 29 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
+	status = "okay";
+
+	pca9534: gpio@22 {
+		compatible = "nxp,pca9534";
+		reg = <0x22>;
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <17 IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	/* Capacitive touch controller */
+	ft5x06_ts: touchscreen@38 {
+		compatible = "edt,edt-ft5206";
+		reg = <0x38>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_captouch>;
+		reset-gpios = <&pca6408_2 4 GPIO_ACTIVE_LOW>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <13 IRQ_TYPE_EDGE_FALLING>;
+		touchscreen-size-x = <800>;
+		touchscreen-size-y = <480>;
+		touchscreen-inverted-x;
+		touchscreen-inverted-y;
+		wakeup-source;
+	};
+
+	typec@3d {
+		compatible = "nxp,ptn5150";
+		reg = <0x3d>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_ptn5150>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <14 IRQ_TYPE_LEVEL_HIGH>;
+
+		port {
+			typec_dr_sw: endpoint {
+				remote-endpoint = <&usb1_drd_sw>;
+			};
+		};
+	};
+
+	/* DS1337 RTC module */
+	rtc@68 {
+		compatible = "dallas,ds1337";
+		reg = <0x68>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_rtc>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <12 IRQ_TYPE_EDGE_FALLING>;
+		wakeup-source;
+	};
+};
+
+&lpi2c4 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&pinctrl_lpi2c4>;
+	pinctrl-1 = <&pinctrl_lpi2c4>;
+	status = "okay";
+};
+
+&lpi2c8 {
+	pca6408_1: gpio@20 {
+		compatible = "nxp,pcal6408";
+		reg = <0x20>;
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <17 IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	pca6408_2: gpio@21 {
+		compatible = "nxp,pcal6408";
+		reg = <0x21>;
+		gpio-controller;
+		#gpio-cells = <2>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <17 IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	st33ktpm2xi2c: tpm@2e {
+		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
+		reg = <0x2e>;
+		label = "tpm";
+		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
+	};
+
+};
+
+&lpspi7 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_lpspi7>;
+	cs-gpios = <&gpio2 4 GPIO_ACTIVE_LOW>,
+		   <&gpio1 7 GPIO_ACTIVE_LOW>;
+	status = "okay";
+
+	/* Resistive touch controller */
+	ads7846: touchscreen@0 {
+		compatible = "ti,ads7846";
+		reg = <0>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_restouch>;
+		interrupt-parent = <&gpio2>;
+		interrupts = <24 IRQ_TYPE_EDGE_FALLING>;
+		pendown-gpio = <&gpio2 24 GPIO_ACTIVE_LOW>;
+		spi-max-frequency = <1500000>;
+		wakeup-source;
+		ti,x-min = /bits/ 16 <125>;
+		ti,x-max = /bits/ 16 <4008>;
+		ti,y-min = /bits/ 16 <282>;
+		ti,y-max = /bits/ 16 <3864>;
+		ti,x-plate-ohms = /bits/ 16 <180>;
+		ti,pressure-max = /bits/ 16 <255>;
+		ti,debounce-max = /bits/ 16 <10>;
+		ti,debounce-tol = /bits/ 16 <3>;
+		ti,debounce-rep = /bits/ 16 <1>;
+		ti,settle-delay-usec = /bits/ 16 <150>;
+		ti,keep-vref-on;
+	};
+
+	/* CAN controller */
+	can0: can@1 {
+		compatible = "microchip,mcp251xfd";
+		reg = <1>;
+		clocks = <&clk_osc_can0>;
+		interrupt-parent = <&gpio5>;
+		interrupts = <15 IRQ_TYPE_LEVEL_LOW>;
+		microchip,rx-int-gpios = <&gpio2 22 GPIO_ACTIVE_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_can>;
+		spi-max-frequency = <12000000>;
+	};
+
+};
+
+/* Console */
+&lpuart1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart1>;
+	status = "okay";
+};
+
+/* Header (J6.4, J6.6) */
+&lpuart8 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_uart8>;
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "otg";
+	hnp-disable;
+	srp-disable;
+	adp-disable;
+	usb-role-switch;
+	disable-over-current;
+	samsung,picophy-pre-emp-curr-control = <3>;
+	samsung,picophy-dc-vol-level-adjust = <7>;
+	status = "okay";
+
+	port {
+		usb1_drd_sw: endpoint {
+			remote-endpoint = <&typec_dr_sw>;
+		};
+	};
+};
+
+&usb2 {
+	dr_mode = "host";
+	adp-disable;
+	hnp-disable;
+	srp-disable;
+	disable-over-current;
+	status = "okay";
+};
+
+&usdhc2 {
+	pinctrl-names = "default", "state_100mhz", "state_200mhz", "sleep";
+	pinctrl-0 = <&pinctrl_usdhc2>, <&pinctrl_usdhc2_gpio>;
+	pinctrl-1 = <&pinctrl_usdhc2_100mhz>, <&pinctrl_usdhc2_gpio>;
+	pinctrl-2 = <&pinctrl_usdhc2_200mhz>, <&pinctrl_usdhc2_gpio>;
+	pinctrl-3 = <&pinctrl_usdhc2>, <&pinctrl_usdhc2_gpio>;
+	cd-gpios = <&gpio3 0 GPIO_ACTIVE_LOW>;
+	vmmc-supply = <&reg_usdhc2_vmmc>;
+	bus-width = <4>;
+	status = "okay";
+};
+
+&scmi_iomuxc {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_hog>;
+
+	pinctrl_hog: hoggrp {
+		fsl,pins = <
+			/* GPIO Expanders shared IRQ */
+			IMX952_PAD_GPIO_IO37__WAKEUPMIX_TOP_GPIO5_IO_17		0x31e
+		>;
+	};
+
+	pinctrl_can: cangrp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO35__WAKEUPMIX_TOP_GPIO5_IO_15		0x31e
+			IMX952_PAD_GPIO_IO22__WAKEUPMIX_TOP_GPIO2_IO_22		0x31e
+		>;
+	};
+
+	pinctrl_captouch: captouchgrp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO33__WAKEUPMIX_TOP_GPIO5_IO_13		0x31e
+		>;
+	};
+
+	pinctrl_flexcan1: flexcan1grp {
+		fsl,pins = <
+			IMX952_PAD_PDM_CLK__AONMIX_TOP_CAN1_TX			0x39e
+			IMX952_PAD_PDM_BIT_STREAM0__AONMIX_TOP_CAN1_RX		0x39e
+		>;
+	};
+
+	pinctrl_gpio_leds: ledgrp {
+		fsl,pins = <
+			IMX952_PAD_CCM_CLKO2__WAKEUPMIX_TOP_GPIO3_IO_27		0x31e
+		>;
+	};
+
+	pinctrl_lpi2c3: lpi2c3grp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO28__WAKEUPMIX_TOP_LPI2C3_SDA		0x40000b9e
+			IMX952_PAD_GPIO_IO29__WAKEUPMIX_TOP_LPI2C3_SCL		0x40000b9e
+		>;
+	};
+
+	pinctrl_lpi2c3_gpio: lpi2c3gpiogrp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO28__WAKEUPMIX_TOP_GPIO2_IO_28		0x31e
+			IMX952_PAD_GPIO_IO29__WAKEUPMIX_TOP_GPIO2_IO_29		0x31e
+		>;
+	};
+
+	pinctrl_lpi2c4: lpi2c4grp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO30__WAKEUPMIX_TOP_LPI2C4_SDA		0x40000b9e
+			IMX952_PAD_GPIO_IO31__WAKEUPMIX_TOP_LPI2C4_SCL		0x40000b9e
+		>;
+	};
+
+	pinctrl_lpspi7: lpspi7grp {
+		fsl,pins = <
+			/* j16.4 ADS7846 */
+			IMX952_PAD_GPIO_IO04__WAKEUPMIX_TOP_GPIO2_IO_4		0x3fe
+			/* j14.4 MCP2518FDT */
+			IMX952_PAD_UART2_TXD__AONMIX_TOP_GPIO1_IO_7		0x3fe
+			IMX952_PAD_GPIO_IO05__WAKEUPMIX_TOP_LPSPI7_SIN		0x3fe
+			IMX952_PAD_GPIO_IO06__WAKEUPMIX_TOP_LPSPI7_SOUT		0x3fe
+			IMX952_PAD_GPIO_IO07__WAKEUPMIX_TOP_LPSPI7_SCK		0x3fe
+		>;
+	};
+
+	pinctrl_ptn5150: ptn5150grp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO34__WAKEUPMIX_TOP_GPIO5_IO_14		0x31e
+		>;
+	};
+
+	pinctrl_reg_usdhc2_vmmc: regusdhc2vmmcgrp {
+		fsl,pins = <
+			IMX952_PAD_SD2_RESET_B__WAKEUPMIX_TOP_GPIO3_IO_7	0x31e
+		>;
+	};
+
+	pinctrl_restouch: restouchgrp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO24__WAKEUPMIX_TOP_GPIO2_IO_24		0x31e
+		>;
+	};
+
+	pinctrl_rtc: rtcgrp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO32__WAKEUPMIX_TOP_GPIO5_IO_12		0x31e
+		>;
+	};
+
+	pinctrl_uart1: uart1grp {
+		fsl,pins = <
+			IMX952_PAD_UART1_RXD__AONMIX_TOP_LPUART1_RX		0x31e
+			IMX952_PAD_UART1_TXD__AONMIX_TOP_LPUART1_TX		0x31e
+		>;
+	};
+
+	pinctrl_uart8: uart8grp {
+		fsl,pins = <
+			IMX952_PAD_GPIO_IO13__WAKEUPMIX_TOP_LPUART8_RX		0x31e
+			IMX952_PAD_GPIO_IO12__WAKEUPMIX_TOP_LPUART8_TX		0x31e
+		>;
+	};
+
+	pinctrl_usdhc2_gpio: usdhc2gpiogrp {
+		fsl,pins = <
+			IMX952_PAD_SD2_CD_B__WAKEUPMIX_TOP_GPIO3_IO_0		0x31e
+		>;
+	};
+
+	pinctrl_usdhc2: usdhc2grp {
+		fsl,pins = <
+			IMX952_PAD_SD2_CLK__WAKEUPMIX_TOP_USDHC2_CLK		0x158e
+			IMX952_PAD_SD2_CMD__WAKEUPMIX_TOP_USDHC2_CMD		0x138e
+			IMX952_PAD_SD2_DATA0__WAKEUPMIX_TOP_USDHC2_DATA0	0x138e
+			IMX952_PAD_SD2_DATA1__WAKEUPMIX_TOP_USDHC2_DATA1	0x138e
+			IMX952_PAD_SD2_DATA2__WAKEUPMIX_TOP_USDHC2_DATA2	0x138e
+			IMX952_PAD_SD2_DATA3__WAKEUPMIX_TOP_USDHC2_DATA3	0x138e
+			IMX952_PAD_SD2_VSELECT__WAKEUPMIX_TOP_USDHC2_VSELECT	0x51e
+		>;
+	};
+
+	pinctrl_usdhc2_100mhz: usdhc2-100mhzgrp {
+		fsl,pins = <
+			IMX952_PAD_SD2_CLK__WAKEUPMIX_TOP_USDHC2_CLK		0x158e
+			IMX952_PAD_SD2_CMD__WAKEUPMIX_TOP_USDHC2_CMD		0x138e
+			IMX952_PAD_SD2_DATA0__WAKEUPMIX_TOP_USDHC2_DATA0	0x138e
+			IMX952_PAD_SD2_DATA1__WAKEUPMIX_TOP_USDHC2_DATA1	0x138e
+			IMX952_PAD_SD2_DATA2__WAKEUPMIX_TOP_USDHC2_DATA2	0x138e
+			IMX952_PAD_SD2_DATA3__WAKEUPMIX_TOP_USDHC2_DATA3	0x138e
+			IMX952_PAD_SD2_VSELECT__WAKEUPMIX_TOP_USDHC2_VSELECT	0x51e
+		>;
+	};
+
+	pinctrl_usdhc2_200mhz: usdhc2-200mhzgrp {
+		fsl,pins = <
+			IMX952_PAD_SD2_CLK__WAKEUPMIX_TOP_USDHC2_CLK		0x15fe
+			IMX952_PAD_SD2_CMD__WAKEUPMIX_TOP_USDHC2_CMD		0x13fe
+			IMX952_PAD_SD2_DATA0__WAKEUPMIX_TOP_USDHC2_DATA0	0x13fe
+			IMX952_PAD_SD2_DATA1__WAKEUPMIX_TOP_USDHC2_DATA1	0x13fe
+			IMX952_PAD_SD2_DATA2__WAKEUPMIX_TOP_USDHC2_DATA2	0x13fe
+			IMX952_PAD_SD2_DATA3__WAKEUPMIX_TOP_USDHC2_DATA3	0x13fe
+			IMX952_PAD_SD2_VSELECT__WAKEUPMIX_TOP_USDHC2_VSELECT	0x51e
+		>;
+	};
+};
-- 
2.47.3

