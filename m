Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918417;
	b=R5fnUhz9dw5arcL9MxYB8REq2g38MWsB48VYcOZfZtJtebAt18MnRrJip7u/Szs5MvCq
	 8oaPAW/xzfcg9iC2DW80FuCBn9FPXxh/UrjZDzQiUFRc/174E7M3lv2cYXZKC/f2R49VW
	 IOFpDQeUnIXY8ix9GEFak6u0+Mxy31dX35PkfLOzk23EKmpX9nKPv5VQEHAI+V75n5R0N
	 LRQDQ6mf2YMlHq+sfsy/FEXk4Igm8HrcaG6pxWA0vBLKS7QBjse4pZcFMs+JpJ0/lHaaN
	 jrs5AgOVVhSYu6uzv7k1mnQanCv9cw+UybteCCnB6nq/w44YKwqZNbjSn499UoaIeIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=P+GjEoE6zE39F+Y1MbFCGnvMk70bg571h5KPMw/Xmxc=;
	b=yXxLpVw8MX5RnxW/wKIpMFFanLik55mEIhgjZVMUDbDatHKA/Z68DVhXwdYGGukfqw1g
	 Mdf5goeH3K4uZ/GGsw9JSoMM8qAkSNXB1FBKBkBAf8RLmPhtI7QLFkW5ZshTMxs3xHeBf
	 xsw+zxPi5HCKezTrRwoWmyHR2P/ge0+Xy6itK2PE04pVREaazn3uaTrjd/+MgIooQeRmD
	 IMcPEs0+ked0Oh56Pzcz1buLM1Y/5fmwJdo4ypFraNNEznUcL2zrvGR/e+6EnTdOWPJ5C
	 qCvOtCAXac8L4oP/7dp7WGOjVZm/mDwAKk3/+RPbUeUnI9YlECBiV3zyweJHrJ6iiSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlFZzu50;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616EF606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616EF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlFZzu50
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1450151f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918416; x=1797523216; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+GjEoE6zE39F+Y1MbFCGnvMk70bg571h5KPMw/Xmxc=;
        b=PlFZzu50z6/vk5srpWBUHW+twKjoCvUnBWy3oYWbQAFhvACAgDHK1hVBg2mqcTSyHq
         hE4aTPJ12XVvsZtVWBmxHQaz2VcM3m7k1qntaFqHtLQSBOfhVD25o3wHu/+Km/iTcJWS
         2smz+vh+6GO6+fha8JIws8vb84p0nBUJlVZaEmNCQTgOF5DcPkBhnyPY1uq/fYB8PFsf
         U3NpTsvQTCQfandZTaamD2bblvTd7eY9Y37TjE3Qngs8TQcGVXEfRK3P95HXKpDDna6K
         ClVzso4Dw7TGr0+YTuQq7xS+YESI7p4P2l7a7jA1yN7ZSmt3dL0VyCkM4pSv9eve+dzc
         w+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918416; x=1797523216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+GjEoE6zE39F+Y1MbFCGnvMk70bg571h5KPMw/Xmxc=;
        b=DvbT2iRsbXn+IuysVlZfsB6B7GFX1NYAZx8agSbQieevCYvGkcwccd+AXsaaX9M6mR
         ujtxkkGCN/5vCWDtgM70sU8aILdwQuoUgDEICHCPcZZzrbM744V66EX7MBij30ZiPfAC
         MgLjteYLJMz95AZ88PctICMx3D6tG7i+ebrYT34aCIpr9cqZ2aoYNOnzHLvITxa57hgy
         mz/0VJ4Ia7fsn+R6dftZ+r8wMrpZmFN574cVgUlhoHpO4inGKd1M29lsyO61OHLSzsFW
         YnGMh7uE/9H/0e6+pdnPJxiLT+ThpU64A6oiTpnrOgziW0rSQdD2twdxJE69vUWxvilz
         BgLw==
X-Forwarded-Encrypted: i=1; AL+hErGRepeZOhD9lH1Q8H1fB6Nj98DyEbVJyqjz0siY0Ukcy9kR+y0xzEYv8WW1PDx/TyUt+vmRBLqgmWbJVmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwYvbsNXz4fK7tza9oNSz8VniSZgTadzOWmHPvlcFmZPfgU3xX
	AYi7p/9KmEZfwpDAVfjNijIZNPxb6ugZAOrXyGTpDSMcMzd40nz3Qn3/
X-Gm-Gg: AZFdTZf/1nnA+4pN0L9qHlGXmEkbAna94kfFncjZXqj/bUk0/mVVubFFFJT9rv7RmP3
	7YvWbxwkZOdgPl3QKJHkjjis3AEaT6Yihc05Ny2lT8G7qZTUtQA1uKaGBuKYV1WeMeP4LwAjHf6
	HNhGUM1WRE/gnQ572m+K6fR0mkfYmnfh2vnh4m6ULTqSi4QT8kMsha5I95pYAo2adTOOkEN4Xrt
	+8Y0T2B3KIZBKhkW8DP39Sg5uBW8hQAxNtuX64IIEdjtRPVip9dF+8qJuxuUydef663emA+t2oi
	RmkImArvM1HNXZ4V+FcxwAFjVBHVxT4IQEGS0f5GSwiG4boxncg0l3n8VGiDSJUhhypRGmyzoOY
	KH2TtMkE5563PFWwwDBWxxaYCUeRgRJ3FCl4bloMyA2Ysqcsx1voLVqXePUiw3//VVKd1jRttST
	sJLMRFr9jNM2yUxsgiSIozYZnMQZ7ZF8ieEvCPEsjBb//dge5YDhZajgQ+puKAMA5WYEppoXaea
	33cZmIt56VYkR69CJQ/5WFAdtDSH7eqODVI4rwVvgpkacRVS8h9s8u/xDvuz9EaOAAP3/Q8BUlX
	BeZt+cwCesNq8I2BYHKR2UJS8j3OfIGCDqatd4Ldv7bzCsnXaaoUl0vc20MFL83QAeTt7f6pZ32
	3yWkt2fwB1IDVUw==
X-Received: by 2002:a05:6000:188e:b0:4a8:b60c:e129 with SMTP id ffacd0b85a97d-4e046db9a4cmr12905832f8f.11.1796918415021;
        Thu, 10 Dec 2026 08:00:15 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13936067f8f.43.2026.12.10.08.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:00:14 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Thu, 10 Dec 2026 17:00:02 +0100
Subject: [PATCH v4 3/4] arm64: dts: imx8m{m,p}-verdin: Add shared OV5640
 overlays
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-verdin-imx8mp-hmp-camera-ready-v4-3-cdd99c8793e2@toradex.com>
References: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
In-Reply-To: <20261210-verdin-imx8mp-hmp-camera-ready-v4-0-cdd99c8793e2@toradex.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

The current and legacy Toradex OV5640 camera modules use the same connector
on Verdin iMX8M Mini and Verdin iMX8M Plus. Keeping SoC and carrier GPIO
references in the overlays would require a separate camera description for
every combination.

Use the connector nexus and stable CSI_1 media labels to describe the
camera once. Keep separate variants only for the current 27 MHz and legacy
24 MHz camera oscillators.

Build both DTBOs for installation and compose each with the two Verdin
Development Board DTBs to validate the module integrations.

Link: https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
Link: https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 arch/arm64/boot/dts/freescale/Makefile             | 10 +++
 .../dts/freescale/imx8m-verdin-ov5640-24mhz.dtso   | 17 ++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtsi    | 71 ++++++++++++++++++++++
 .../boot/dts/freescale/imx8m-verdin-ov5640.dtso    | 18 ++++++
 4 files changed, 116 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index a86861e3d801..b643605b875f 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -127,6 +127,8 @@ dtb-$(CONFIG_ARCH_MXC) += imx8dxl-hummingboard-telematics.dtb
 
 dtb-$(CONFIG_ARCH_MXC) += imx8dxp-tqma8xdp-mba8xx.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8dxp-tqma8xdps-mb-smarc-2.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8m-verdin-ov5640-24mhz.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8m-verdin-ov5640.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-beacon-kit.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-cbase.dtb
 
@@ -292,6 +294,8 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-nau8822-btl.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-ov5640-24mhz.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-ov5640.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev-uart4-mcu.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mm-verdin-wifi-dev.dtb
@@ -315,6 +319,8 @@ imx8mm-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1-dtbs := imx8mm-
 imx8mm-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2-dtbs := imx8mm-verdin-wifi-dev.dtb \
 	imx8mm-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtbo
 imx8mm-verdin-wifi-dev-nau8822-btl-dtbs := imx8mm-verdin-wifi-dev.dtb imx-tdx-nau8822-btl.dtbo
+imx8mm-verdin-wifi-dev-ov5640-24mhz-dtbs := imx8mm-verdin-wifi-dev.dtb imx8m-verdin-ov5640-24mhz.dtbo
+imx8mm-verdin-wifi-dev-ov5640-dtbs := imx8mm-verdin-wifi-dev.dtb imx8m-verdin-ov5640.dtbo
 imx8mm-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi-dtbs := imx8mm-verdin-wifi-dev.dtb \
 	imx8mm-verdin-tdx-panel-cap-touch-7inch-dsi.dtbo
 imx8mm-verdin-wifi-dev-uart4-mcu-dtbs := imx8mm-verdin-wifi-dev.dtb imx-tdx-uart-mcu.dtbo
@@ -815,6 +821,8 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-nau8822-btl.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-ov5640-24mhz.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-ov5640.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-ivy.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1.dtb
@@ -837,6 +845,8 @@ imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
 	imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 imx8mp-verdin-wifi-dev-nau8822-btl-dtbs := imx8mp-verdin-wifi-dev.dtb imx-tdx-nau8822-btl.dtbo
+imx8mp-verdin-wifi-dev-ov5640-24mhz-dtbs := imx8mp-verdin-wifi-dev.dtb imx8m-verdin-ov5640-24mhz.dtbo
+imx8mp-verdin-wifi-dev-ov5640-dtbs := imx8mp-verdin-wifi-dev.dtb imx8m-verdin-ov5640.dtbo
 imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
 	imx8mp-verdin-wifi-mallow.dtb \
 	imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640-24mhz.dtso b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640-24mhz.dtso
new file mode 100644
index 000000000000..91b71530074d
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640-24mhz.dtso
@@ -0,0 +1,17 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Module 5MP OV5640 with 24 MHz oscillator on Verdin CSI_1.
+ *
+ * https://developer.toradex.com/hardware/legacy-products/other/csi-camera-module-5mp-ov5640/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8m-verdin-ov5640.dtsi"
+
+&clk_ov5640_osc {
+	clock-frequency = <24000000>;
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
new file mode 100644
index 000000000000..1234245f96aa
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtsi
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Common device tree include for Toradex OV5640 CSI camera on Verdin CSI_1.
+ */
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	clk_ov5640_osc: ov5640-xclk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+	};
+
+	reg_ov5640: regulator-camera {
+		compatible = "regulator-fixed";
+		/* CAM_1_CON_PWRCTRL, pin 24 */
+		gpios = <&verdin_csi_1_connector 3 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-name = "V_CSI";
+		startup-delay-us = <5000>;
+	};
+};
+
+&verdin_csi_1_capture {
+	status = "okay";
+};
+
+/* Verdin I2C_4_CSI */
+&verdin_i2c_4_csi {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	camera@3c {
+		compatible = "ovti,ov5640";
+		reg = <0x3c>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio5>, <&pinctrl_gpio6>;
+		clocks = <&clk_ov5640_osc>;
+		clock-names = "xclk";
+		AVDD-supply = <&reg_ov5640>;
+		DOVDD-supply = <&reg_ov5640>;
+		DVDD-supply = <&reg_ov5640>;
+		/* CAM_1_CON_PWRDWN, pin 22 */
+		powerdown-gpios = <&verdin_csi_1_connector 1 GPIO_ACTIVE_HIGH>;
+		/* CAM_1_CON_RST, pin 11 */
+		reset-gpios = <&verdin_csi_1_connector 0 GPIO_ACTIVE_LOW>;
+
+		port {
+			ov5640_to_verdin_csi_1_rx: endpoint {
+				clock-lanes = <0>;
+				data-lanes = <1 2>;
+				remote-endpoint = <&verdin_csi_1_rx_in>;
+			};
+		};
+	};
+};
+
+&verdin_csi_1_rx {
+	status = "okay";
+};
+
+&verdin_csi_1_rx_port {
+	verdin_csi_1_rx_in: endpoint {
+		data-lanes = <1 2>;
+		remote-endpoint = <&ov5640_to_verdin_csi_1_rx>;
+	};
+};
diff --git a/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtso b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtso
new file mode 100644
index 000000000000..332811f53743
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8m-verdin-ov5640.dtso
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex CSI Camera Set 5MP OV5640 on Verdin CSI_1.
+ *
+ * https://developer.toradex.com/hardware/accessories/cameras/csi-camera-module-5mp-ov5640-arducam
+ * https://www.toradex.com/accessories/csi-camera-ov5640
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include "imx8m-verdin-ov5640.dtsi"
+
+&clk_ov5640_osc {
+	clock-frequency = <27000000>;
+};

-- 
2.43.0

