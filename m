Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645186;
	b=v9Kvo8ElE1csXRil3tBrXtMHIn6Whn6kdoHkwQjXncxF/vTKIC5eEjUO0kC/fgpODP/E
	 iWMYNslcykhRfBEIFPsrgFaB1rZLZPGl1IgmoNgx+gVl0mngWjjdpWEcIuA+sPIVevxwh
	 thfGIHG1n3Xfc1Vb18Dt57xnGf2HqldVe/Y7JDrS31GmQPbqAh8j0GqmuiTbr08IkKF6+
	 7lgGxfRC7gkp5KswC6v7eDwdyMxmHP8LusPdAOecfE5RDMO9aIIwilrtzyC5lUG4rK3SU
	 4mBAxw1Zbw7QfUOmupDWjNo7n+GdCl+9uASOHBSQPvB4/j8slXBogWgrcMUNZJ3Mi9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nTjYOL+K6bzblKkod+F7Ebp3YOanT6M4lr1RYYRxkBE=;
	b=whH2NzmknK00y3PD5QTN7TD1mvDYEJNjCslRMC3KUi1hpUm2tpdfUsOQjbx69A7uJIZp
	 2/5gt10xT5P6m194ypUCzEvJvFzmp41Vah1Fl6KkDPVN/VrAxNucVNwHIpe44g/m2hl3R
	 KG17PfERJU3g5uTKUI07yW6pRX6wYLn/AKFPkvZ171vvlV7W1f/XsngV7dkMbOzExCfjV
	 ttkXrn2REGeDy0M9G8Kwz810wRAncbGr20GQFJ08QeYqDOA9me2+crFmBJCFQ+KX/OS9n
	 qKMwNKYM108XIwDAbZZg+q/wlPhjjswvFG3ubn2HjbyIwbCYh0kWvENuT1aIfbyISdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T70CM0bh;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C315606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C315606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T70CM0bh
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so2831150f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645184; x=1797249984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTjYOL+K6bzblKkod+F7Ebp3YOanT6M4lr1RYYRxkBE=;
        b=T70CM0bhx2ObAoOTkBD11Ef3xxB1I8du+Oi3CTp3C3OXVbXOCTqcG6tfgXng7Cux3b
         J7nNB++USGTPfezL4EsIwH7DMO+7CmPZijZQAOFfgpDMY2gWDh8WN3jUV5pNHyL1ZZy+
         YpLCFzBWVs7nec3MBR/Wvs6MVMx29SyN28/PdKdiSgSxeeW/xofR+sGzrOJA/5cek8mw
         Qkr0BYmtwp7u1OS+bBe8bPHZlNQLI780x/hvUlj45EqW/IRj0/kZS0JYB+cjJY6+vvTY
         Jnn/T2eFKR6ZN3weE3p/L3qduxoHLGsIyZrTxjI0oo/Hdg8Opr+3UlpwkuBD7bl20h4T
         aCWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645184; x=1797249984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nTjYOL+K6bzblKkod+F7Ebp3YOanT6M4lr1RYYRxkBE=;
        b=UJo/v+W91Q40rJP4fF/fznn5XriS9eQj/fXeDBwWEGNKT9R+q5apHkkRLimNQVA/QG
         Hn6KsQFfYr5dqMMPqoPgMz/wVU3D8wtrl3llb2QLd3F0U1qLFi/PptOMxlMuncRiGNQ1
         AEDh9NVYks5bxrwM79dJ4us/edptzIXzsei5CREEt5LLqHfG0fQ/CWYuItKNS8E7Zfi0
         aUq2wowqTYkKLOZwfepezalZxzP9cxpQPhkAwrI6Gbn+IkxXc/0d/CM2rso62e6t8yn/
         M4HgpOLxlAOgeU8TfX/QBZCgSZLy+LAyCpjUzZwBFvdT1fyaSsBDDK7fvItmroJ6hDHq
         5qtw==
X-Forwarded-Encrypted: i=1; AL+hErEG19S1I5bOyhSh0/d+IMIsW80oHvDJO3k70oGpB4rih4zmLuMpqAdt/Q6Qutu9De2PchBPAxtiwyL4rxs=@vger.kernel.org
X-Gm-Message-State: APuU4Z85oC2cO7zDk5ElCC+JWP4NGa8jwXcOTiCMg6He4v+aOYhKQJSw
	IN1cgDHmAlRVwbQxOHs/zDqMw3MNjRtgaU1hNqsFsQJqJP/qw102fQBC
X-Gm-Gg: AZFdTZc9yMYDqb0k6Hh20YfIs4tGVRfmMqUi5Rr7XuuPT/y6Atx0IyY7n2CYwllRnJ6
	RflCTdUo/zH5hItk9UCFjX9HTrU07bVpPNQLORU/zS8BHQ0vUxwMTCoFLs+kFZ7U5+y1HXB4njA
	qcoMpXO2doT3+SyM+/Ypit0SHOuEyQwT1eEMFG90fsveSragp9w1Y7EaNTJBmnZMNA9RZquCWwG
	YyOBxsPCSyO534yD/8FH9+Tdr2h7//YBuG4DtEAJxVV7w2giPRdVFFbboA80mR6/vC+523XCpl7
	RrMuR1m4RLnjupI3riBjJtu2IBUyojVwu/csS+OtZF5G8t9SPLnZoVsX5h2Zk0LYbdnDhuGFeMh
	rZJ3LQXpcvCAg8ZD4jdN/1BTJJu5TvIXZ0N2vX2MleTZyypTZLOfBnvlDxLB56WIta7QL59j3TO
	CNxweXYSRaweIe/N04vSb3WowsNAgRLdUj0zTRVgIXSRtcUcMwh6um1ixzYgmwXia1lr9yFWF5C
	vcwKODfX2B4G2lm7S4DLI17tlLNgQ3uC3uLj5NbXl8y8yImAEG+RKjhz9tZ7/6xeZU3DXfUCQN8
	qqPoALcrz5wiVM0NTDrM+dYXg/bfjJ+Sv51KDn5ShrEMqUvbst60x22B9vSH/WUwe6yYRWRbkx2
	OMpaHCX/sYfanmsdU6KXRTy9zui7N
X-Received: by 2002:a05:600c:3b29:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bbeb895630mr216121525e9.14.1796645183883;
        Mon, 07 Dec 2026 04:06:23 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm413161715e9.3.2026.12.07.04.06.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:06:23 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Mon, 07 Dec 2026 13:06:18 +0100
Subject: [PATCH v2 2/3] arm64: dts: imx8mp-verdin: Add Toradex Capacitive
 Touch Display 10.1" DSI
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
Message-Id: <20261207-verdin-imx8mp-non-camera-overlays-ready-v2-2-2b083c472ba6@toradex.com>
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

Add a device tree overlay for the Toradex Capacitive Touch Display
10.1" on the Verdin DSI_1 interface. The display features an internal
Texas Instruments SN65DSI83 DSI-to-LVDS bridge driving a Riverdi
RVT101HVLNWC00 10.1" WXGA IPS TFT LCD panel. The touch input is
provided by an Ilitek ILI2132 capacitive touch controller.

The overlay is also combined with the Verdin iMX8M Plus Dahlia carrier
board device trees to provide ready-to-use DTBs in both WiFi and
non-WiFi SoM variants.

Link: https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-dsi
Link: https://developer.toradex.com/hardware/accessories/add-ons/dsi-display-adapter
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
The image is unstable on mainline until commit 4af021a97773 is reverted,
see the cover letter.
---
 arch/arm64/boot/dts/freescale/Makefile             |   7 ++
 ...x8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso | 133 +++++++++++++++++++++
 2 files changed, 140 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/Makefile b/arch/arm64/boot/dts/freescale/Makefile
index 39c214feefa6..cd5a27c91387 100644
--- a/arch/arm64/boot/dts/freescale/Makefile
+++ b/arch/arm64/boot/dts/freescale/Makefile
@@ -802,6 +802,7 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dsi-to-hdmi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-dsi-to-lvds-tdx-panel-cap-touch-10inch-v2.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-dahlia-dsi-to-hdmi.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-dahlia-tdx-panel-cap-touch-10inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-dahlia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-dev-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-dev-uart4-mcu.dtb
@@ -811,9 +812,11 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-mallow.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-yavia-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-yavia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-nonwifi-zinnia.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v1.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-tdx-panel-cap-touch-10inch-lvds-v2.dtbo
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-dsi-to-hdmi.dtb
+dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia-tdx-panel-cap-touch-10inch-dsi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dahlia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-hdmi.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1.dtb
@@ -831,10 +834,14 @@ dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-yavia.dtb
 dtb-$(CONFIG_ARCH_MXC) += imx8mp-verdin-wifi-zinnia.dtb
 
 imx8mp-verdin-nonwifi-dahlia-dsi-to-hdmi-dtbs := imx8mp-verdin-nonwifi-dahlia.dtb imx8mp-verdin-dsi-to-hdmi.dtbo
+imx8mp-verdin-nonwifi-dahlia-tdx-panel-cap-touch-10inch-dsi-dtbs := imx8mp-verdin-nonwifi-dahlia.dtb \
+	imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtbo
 imx8mp-verdin-nonwifi-dev-dsi-to-hdmi-dtbs := imx8mp-verdin-nonwifi-dev.dtb imx8mp-verdin-dsi-to-hdmi.dtbo
 imx8mp-verdin-nonwifi-dev-uart4-mcu-dtbs := imx8mp-verdin-nonwifi-dev.dtb imx-tdx-uart-mcu.dtbo
 imx8mp-verdin-nonwifi-yavia-dsi-to-hdmi-dtbs := imx8mp-verdin-nonwifi-yavia.dtb imx8mp-verdin-dsi-to-hdmi.dtbo
 imx8mp-verdin-wifi-dahlia-dsi-to-hdmi-dtbs := imx8mp-verdin-wifi-dahlia.dtb imx8mp-verdin-dsi-to-hdmi.dtbo
+imx8mp-verdin-wifi-dahlia-tdx-panel-cap-touch-10inch-dsi-dtbs := imx8mp-verdin-wifi-dahlia.dtb \
+	imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtbo
 imx8mp-verdin-wifi-dev-dsi-to-hdmi-dtbs := imx8mp-verdin-wifi-dev.dtb imx8mp-verdin-dsi-to-hdmi.dtbo
 imx8mp-verdin-wifi-dev-dsi-to-lvds-tdx-panel-cap-touch-10inch-v1-dtbs := \
 	imx8mp-verdin-wifi-dev.dtb \
diff --git a/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
new file mode 100644
index 000000000000..93eac76a06a7
--- /dev/null
+++ b/arch/arm64/boot/dts/freescale/imx8mp-verdin-tdx-panel-cap-touch-10inch-dsi.dtso
@@ -0,0 +1,133 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * Copyright (c) Toradex
+ *
+ * Toradex Capacitive Touch Display 10.1" on Verdin DSI_1.
+ * On Dahlia (X17) and Development Board (X48), DSI_1 is exposed via a
+ * Samtec LSS-130 connector and requires the Toradex DSI Display Adapter
+ * to convert to FFC/FPC connector.
+ *
+ * https://developer.toradex.com/hardware/accessories/displays/capacitive-touch-display-101inch-dsi
+ * https://www.toradex.com/accessories/capacitive-touch-display-10.1-inch-dsi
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
+		compatible = "riverdi,rvt101hvlnwc00", "panel-lvds";
+		backlight = <&backlight_pwm3>;
+		data-mapping = "vesa-24";
+		height-mm = <136>;
+		width-mm = <217>;
+
+		/*
+		 * 69.3 MHz instead of the panel data sheet's 71.1 MHz: the default
+		 * video PLL rate of 1039.5 MHz divides to it exactly.
+		 */
+		panel-timing {
+			clock-frequency = <69300000>;
+			de-active = <1>;
+			hactive = <1280>;
+			hback-porch = <64 64 64>;
+			hfront-porch = <72 72 72>;
+			hsync-active = <0>;
+			hsync-len = <32 32 32>;
+			pixelclk-active = <1>;
+			vactive = <800>;
+			vback-porch = <15 15 15>;
+			vfront-porch = <15 15 15>;
+			vsync-active = <0>;
+			vsync-len = <8 8 8>;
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

