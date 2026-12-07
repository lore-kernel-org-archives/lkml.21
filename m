Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645187;
	b=YIpcDYdvcfWfAz2DeyV5Inv1j3oWTsI78eZ44rtKsZ8gYXLgsvlG37NZnoLGt50qwqvV
	 b6CX2JGoQFQYOmWT7sjs9XUcpnwoC+PF8R2p19H3dOw3X1kb1WcmakLfYhoq5FTlj9o3b
	 QrNhpOjLnj0v75c2ut0P5J6RFMfoCm6V+T5wT2Hazk1kQ/nSAn4BofcQWRbccgFV6RapH
	 tduXKOLETW4HIpyRm/K2zoiT4Z95Oe7a8vzFpTeoGbpmJ5KsMJQiCof4yG6oincgDu8gK
	 CYnaKQMvERe3yOUMQCtKK9XhWTggt+PIaDnJ4QHyjhp/MV9/JUcb3hXlKfbsKdEP+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
	b=qHlDXBGfhS+N+zGYJ1K7F3HGoTPvy0eon6lhcDIBcxT0eR1DdEikRwOxZq1UMjU1cTKy
	 24KtYlducZ6CqmcMZq+61E7INy0oxW2FIAhkGsSm6pbdgEtENk5i/2qdtWpNdlXEn2e8M
	 bih92nXVsnoBeVH85/8dIRPLA6UFHag0qxh3i32Vor5LuP03ND1iKROZD9h1wBv5K621B
	 pWRVufUaSiJLnVLgdcCrC1InC2+WC/SDTia5YReO1kvbARzlak9MohZ0SO7NDawka48PM
	 RY0ylpNmly7376fx3puvDC9pGE0OM0M1UzbOxho5hKCjQ++8NkKJvYib1lEmpz8UA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ps2HtQ+7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740F8606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740F8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ps2HtQ+7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so25054615e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645185; x=1797249985; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
        b=ps2HtQ+7x53iodH957fNsmVxoflylSld1R76SUH6ji2Zl+Xw462Va6DAhzU4ueLFxH
         1sVn4VkD8uA5BppZLgYb0A2Nu4Gc9w2n+kOxfjrFUQE67AfyAWyPJPVUqxYDGspiqOR/
         YyWyLHo+fbPOSwoksz/k//7d8y9wlVUrQR4dY9iBDk9gvhU+U+19iN75JCMx7gD9wUBb
         nR6da+opGMFiyWkZ33T7cD9K4PSSnFQrc32Iii/PX4X6NphY+xqnHwiwDjL0riMSMVB7
         ToHOZwl4X6bO0lRMhit28f02YEZr59OsGf7QquU/ugWnZtev5+OrGRntt9LMhK4sBTFp
         x9lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645185; x=1797249985;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NEkCHmeUcAbKCvTaAOBgdAXcH9wj2MubG5HtpK4oiSo=;
        b=WKZrwtVS18KY1g12aWEG/i50wYKFckMLU4jFrMxk3JzRYISHr16EfTLyQyFTrCaCCs
         E6kWN+EnOCxoNASx9o74IIS6K45sFRxu6Dpe5AQdMYGt/00OC4gLbpToSdyRWknkOSFN
         P2Bt/spkz7qTh2A7iO07a24/Nh3UrpXVIQn0WpfwUzY0TPuA5/3ZN4xH/qLeMPXCBgR5
         +a0U2U+m/2yX4KGOTmpa6HOZgGiLsFoMeGEaDuF5XuDuSwYCUUM9Y6CBje2QBRpCZMXI
         J9uhWhc0MfoeZ4goZu0DOTch5X1kLI1ANan/vO8YOPmEyL5F11U99Aro3AQwYe3XWZl5
         7w/Q==
X-Forwarded-Encrypted: i=1; AL+hErGRa9cSAj+zhOklHCJV83usd1hcugOJr0Bi0U3F/fpl2mbuvKhUry2SY4bQ0N+AVImSmx0SE+X++7g/yUw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZCydu6IJsZKm9dftL7HvZEF50Ownw2B/lSSgganAsFoIZVhOY
	ZzmvICXJ4Mm7bU82ZAblk1lnEeuJDNm/B1z0oM9tY58zva3c/oMLE6cO
X-Gm-Gg: AZFdTZcYIFiIGT3mZOi1kQIzBIT4W3H/dqOEjUNvjLD/pPcttL/eUuaFwPzowNUy6D7
	SpYIa2sUBB+Cl9Bfc4U+XcblL08vFJELBcVrnueq7thuHBcUqhkjgfDij7WI1lB/QqwxcREbI1q
	iyv9vD14wALSQELToQqBDmwvBMseKdUiMaZHJXRbmOfxdXAeU9y6XDPSu3QrJp3akBiMIHI7xvA
	CMBLwz8XraWdEWnl0Y3hv1lv4+55hnVWhLIpWugXQpcNyI+B/qlJsq6fazinYLQ0Qnt5bfloZtM
	qwsPSNySD4Bqx/Lr9tK0r4AMZp84Xo2fTKC/dUfJzG3b8ICZyt1qhswotgpPD8X2ol/7mLtjo8x
	6LMPm3jp6VhkEog4Y+Yu6PF+Ss0KzOlTPryywovoP/Hzjdym5m9Qu7Fxl/MH6PcMXFasDjU3ECs
	4TaOIC8bP/GdhtOgRpr5EbGHW7gPD4+PuiIrjEDboRQaSzPRisW3pXHYJHYeS5Nhb9K2M3NRcAz
	bQcMwhQ/r05QHT5zEED3FTN5PP4nwcW4mbnQzRD1H535e9avPSzLMfd+tou1BcFEgIrhPTWfaV1
	1sFVxsc8Nppdv3RWQCCICZC6p3rdPiKAk9bDZILwGtEaROKOp431ptRfonjUMCpxszO+EDI/tLE
	6xcpRFSZ9TLcskaFWH38vH2fl4UwwQA==
X-Received: by 2002:a05:600c:8b23:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bbeb899f1cmr195542545e9.14.1796645184822;
        Mon, 07 Dec 2026 04:06:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Mon, 07 Dec 2026 13:06:19 +0100
Subject: [PATCH v2 3/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 7" DSI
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
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-3-2b083c472ba6@toradex.com>
References: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
In-Reply-To: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-0-2b083c472ba6@toradex.com>
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Add a device tree overlay for the Toradex Capacitive Touch Display 7"
on the Verdin DSI_1 interface. The display features an internal Texas
Instruments SN65DSI83 DSI-to-LVDS bridge driving a Riverdi
RVT70HSLNWCA0 7" WSVGA IPS TFT LCD panel. The touch input is provided
by an Ilitek ILI2132 capacitive touch controller.

The overlay is also combined with the Verdin iMX8M Plus Development
Board device tree to provide a ready-to-use DTB for the WiFi SoM
variant.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-7inch-dsi
Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 arch/arm64/boot/dts/freescale/Makefile             |   4 +
 ...mx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso | 134 +++++++++++++++++++++
 2 files changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index cd5a27c91387..dd6f1fb43682 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -815,6 +815,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-zinnia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-tdx-panel-cap-touch-10inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia.dtb
@@ -824,6 +825,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v1.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-nau8822-btl.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-ivy.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1.dtb
@@ -856,6 +858,8 @@ imx8mp-verdin-wifi-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
 	imx8mp-verdin-dev-mezzanine-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 imx8mp-verdin-wifi-dev-nau8822-btl-dtbs := imx8mp-verdin-wifi-dev.dtb imx-tdx-nau8822-btl.dtbo
+imx8mp-verdin-wifi-dev-tdx-panel-cap-touch-7inch-dsi-dtbs := imx8mp-verdin-wifi-dev.dtb \
+	imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtbo
 imx8mp-verdin-wifi-mallow-tdx-panel-cap-touch-10inch-lvds-v1-dtbs := \
 	imx8mp-verdin-wifi-mallow.dtb \
 	imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso
new file mode 100644
index 000000000000..594315e9b95c
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-7inch-dsi.dtso
@@ -0,0 +1,134 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 7" on Verdin DSI_1.
+ * On Dahlia (X17) and Development Board (X48), DSI_1 is exposed via a
+ * Samtec LSS-130 connector and requires the Toradex DSI Display Adapter
+ * to convert to FFC/FPC connector.
+ *
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-7inch-dsi
+ * https://www.toradex.com/accessories/capacitive-touch-display-7-inch-dsi
+ * https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
+ * https://www.toradex.com/accessories/verdin-dsi-display-adapter
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+&{/} {
+	backlight_pwm3: backlight-pwm3 {
+		compatible = "pwm-backlight";
+		brightness-levels = <0 45 63 88 119 158 203 255>;
+		default-brightness-level = <4>;
+		power-supply = <&reg_3p3v>;
+		/* Verdin PWM_3_DSI (SODIMM 19) */
+		pwms = <&pwm3 0 6666667 0>;
+	};
+
+	panel-lvds-bridge {
+		compatible = "riverdi,rvt70hslnwca0", "panel-lvds";
+		backlight = <&backlight_pwm3>;
+		data-mapping = "vesa-24";
+		height-mm = <86>;
+		width-mm = <154>;
+
+		/*
+		 * Use a combined horizontal sync and back porch of 160 pixels. Treating
+		 * the panel data sheet's 160-pixel back porch separately from the sync
+		 * pulse results in unstable display output.
+		 */
+		panel-timing {
+			clock-frequency = <51200000>;
+			de-active = <1>;
+			hactive = <1024>;
+			hback-porch = <100 100 100>;
+			hfront-porch = <16 160 216>;
+			hsync-active = <0>;
+			hsync-len = <50 60 140>;
+			pixelclk-active = <1>;
+			vactive = <600>;
+			vback-porch = <23 23 23>;
+			vfront-porch = <1 12 126>;
+			vsync-active = <0>;
+			vsync-len = <1 10 20>;
+		};
+
+		port {
+			panel_lvds_bridge_in: endpoint {
+				remote-endpoint = <&dsi_lvds_bridge_out>;
+			};
+		};
+	};
+};
+
+/* Verdin I2C_2_DSI */
+&i2c2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	bridge@2c {
+		compatible = "ti,sn65dsi83";
+		reg = <0x2c>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_10_dsi>;
+		/* Verdin GPIO_10_DSI (SODIMM 21) */
+		enable-gpios = <&gpio4 28 GPIO_ACTIVE_HIGH>;
+		vcc-supply = <&reg_1p8v>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				dsi_lvds_bridge_in: endpoint {
+					data-lanes = <1 2 3 4>;
+					remote-endpoint = <&mipi_dsi_out>;
+				};
+			};
+
+			port@2 {
+				reg = <2>;
+
+				dsi_lvds_bridge_out: endpoint {
+					remote-endpoint = <&panel_lvds_bridge_in>;
+				};
+			};
+		};
+	};
+
+	touchscreen@41 {
+		compatible = "ilitek,ili2132";
+		reg = <0x41>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&pinctrl_gpio_9_dsi>,
+			    <&pinctrl_i2s_2_bclk_touch_reset>;
+		/* Verdin GPIO_9_DSI (SODIMM 17) - TOUCH_INT# */
+		/* Rising edge avoids spurious interrupts from the noisy falling edge. */
+		interrupt-parent = <&gpio4>;
+		interrupts = <25 IRQ_TYPE_EDGE_RISING>;
+		/* Verdin I2S_2_BCLK (SODIMM 42) - TOUCH_RESET# */
+		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
+	};
+};
+
+&lcdif1 {
+	status = "okay";
+};
+
+&mipi_dsi {
+	samsung,esc-clock-frequency = <16000000>;
+
+	status = "okay";
+};
+
+&mipi_dsi_out {
+	remote-endpoint = <&dsi_lvds_bridge_in>;
+};

-- 
2.43.0

