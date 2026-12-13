Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=ePG3G2J3lP5NXSWekdRaqks7oLYWS1mKTkPnFU5o9FoDTffi2JesAue4sSazLGhXgoVu
	 4wqc+xoBvqkTgPupjVwsUd1JiKlVWiw0Wj8d3id/P+MXjE951RD5+0QwfScrnn+K4rZEC
	 RBFQqb1bFh6BC65Vp/5HOzNR27TU36uF3/FzMgC1S/y/wb0pXwEAmuhbd/Q+RPQUXlcJe
	 ++v6Ia9IGCRMHKcssqjjzq4KMRGnqPu4Aa3AKaO20kBfyf63kQfetsL48FmK5UcxGM0Td
	 BylfBFI2fAk4sdvzEo3xPSdZWlWfom38g3/K8gettpfUSy9qUnq2zviLFYuMNrq45bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
	b=ZECpT78WXhD566Ai/xa8amtJMWcIgjDOVSgx5It8MNLTQhp9zQqZc5ZIHNVp0/+/fL7W
	 xQZ6X399BsOmtI+gqU4ySo2fhOUNLVhYpRQ12wLdzKU4HSPwxfsdZUvdt2HLoSTX6c1uk
	 X19fwgq+eLml8q0DJUyC/sK6sJGShBWDvI923pQQeLK+4urIgIrEpAQri+Ds9zDDGwDhT
	 wpAOA4hGRA2SydlKR8ZBnlHSjdX9oPmsyrbpqAur7mRVZf/gGgXXMcUmw6kYC4L07urFA
	 nCD+e9EX8ce+6m4YZU7cU9ey8pCSxSvRyoQUXAjCIH55v6V6+I7uHG3l2yx5JyhhMIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883246086902
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 883246086902
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so23400135e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156284; x=1797761084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YsRtQP+gXT+3SXvEQN11gh8z5rDJX+E4ocFeG4wumrQ=;
        b=xNYOYPuoFFZpLvXV6L48oyfhWTULSWR0JieG0+i6mek5/SCSqruV5FB0ZtsfGgHpiQ
         Mnwi3WqJimD/cIrU5rNN+nRE+PddGf89O9mhSrTJFk5TakZuUFXfplK6oEXXS1YlWO3G
         /ORTzmCytcY7dtaTLsstdy5Ho4m9jDjUp8gz4fSZkjurecAQg23Ym9IllC5if0TUSkmL
         y/ADYtoEtebu2ML0i5Qnf9rodc3rn0Yib+wC77C+26zQHZMXi05c3F3agQXGUuFfOLYT
         S9LIdcx6TiOcsjEpdGgB74yi4Pj0JgKpcdvriSE9BkRDY2h61vd2A0RZijy/x+8h/T7y
         FJ/w==
X-Forwarded-Encrypted: i=1; AL+hErFbqPhiHXzSxc/PzX4Qg6Go9F3IUDQShV44mGauCm+Sg9nu/0fGIchXt+ykxICkmry/vw+msmPc7ChEQpE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JfTjMXdkbGOVZwAU6mEnNo8Vtfe8pZnnrwv9oYWeGOQGLvukI
	jlstSLmw980jafDbRv111uqIvmBRjsOddlYcDuFe+aQ2VxOlAZrx5lUc
X-Gm-Gg: AZFdTZd+P7PsvR2aPSd3dyOOjXTYRSygbNGwfi84Ich3C7ExrgVfxw/9KckONL2SVpT
	yoZXzSPejw4/oA3viWyn1xQHSJo54dkzexK3G1NbShN3orXOSvcZwKnY3+1UkrNhV0h47mIhbak
	WzufP/cXBLT23YDTygsylpPYPN4xCXG9JPRLOKtZAyDl6B8vX3JVJdhOmD8r75peIh4v+9L8OtN
	vsbFYZoHpEUNHt6y5QgnsYOPj/Jt94mT93Mh+hi8R92QLAQI+LJVO8CYjOZ+4B6Gl39O5qVHa63
	KHxgUAWZyPSrPsjGfSbud/tK5r2qROY1Cy9KZg8qng0b+jXlH5L0q1v8EiUOmfXEEKrHmOaDbPN
	dirisOE1uK+Ritjlm1q31RHN1pGlInPG1w90M4yxJITvdj7IQliHUHG/56jh18eUQs8fO2CNEIs
	rcET6Vnkjlprhl9jZN1ZxQbiwevK9llvWIUo+fxcG+KJCQoPInLGW+i84iXOwM08v6YuPGSyXnn
	kTvoiYjUvbM1SbgwcwBAiU3V6tnfcYOqDvkGCM/SIMeHAKLZXZhlm4h6lgT6j3S5vzuVmeU+oBc
	6XhEiptTPWProubWWz50kOAl4YjFXtwBxbNL47aXCdUS0vNvUUXzuVlginGzAASbw9oX0WBuLlO
	EI6UPsVo2OrXIWItADXnaqcrQaw==
X-Received: by 2002:a05:600c:3b83:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc368bb60amr58684475e9.34.1797156283927;
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 17/22] arm64: dts: amlogic: t7: add the VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:16 +0000
Message-ID: <20261213100421.907799-18-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Describe the T7 display: the VPU and HDMI TX node with its registers,
clocks, power domains, vsync and hot plug interrupts, and DDC and HPD
pins; the HDMI TX PHY; and the system and power controllers. The
display reaches the VPU secure bit through the system controller, and
the power domain driver switches the HDMI TX memories through the
power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 141 ++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index bdc519a49aa2..43c4a2f5ab94 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -210,6 +210,7 @@ sm: secure-monitor {
 		pwrc: power-controller {
 			compatible = "amlogic,t7-pwrc";
 			#power-domain-cells = <1>;
+			amlogic,pwrctrl = <&pwrctrl>;
 		};
 	};
 
@@ -337,6 +338,17 @@ gpio: bank@4000 {
 					gpio-ranges = <&periphs_pinctrl 0 0 157>;
 				};
 
+				hdmitx_ddc_pins: hdmitx-ddc {
+					mux {
+						groups = "hdmitx_sda_w13",
+							 "hdmitx_sck_w14",
+							 "hdmitx_hpd_in";
+						function = "hdmitx";
+						bias-disable;
+						drive-strength-microamp = <4000>;
+					};
+				};
+
 				emmc_ctrl_pins: emmc-ctrl {
 					mux-0 {
 						groups = "emmc_cmd";
@@ -687,6 +699,12 @@ hdmi: clock-controller@81c0 {
 				#clock-cells = <1>;
 			};
 
+			hdmi_tx_phy: phy@8200 {
+				compatible = "amlogic,t7-hdmi-tx-phy";
+				reg = <0x0 0x8200 0x0 0x18>;
+				#phy-cells = <0>;
+			};
+
 			mclk: clock-controller@8300 {
 				compatible = "amlogic,t7-mclk-pll";
 				reg = <0x0 0x8300 0x0 0x18>;
@@ -697,6 +715,16 @@ mclk: clock-controller@8300 {
 				#clock-cells = <1>;
 			};
 
+			pwrctrl: system-controller@c000 {
+				compatible = "amlogic,t7-pwrctrl", "syscon";
+				reg = <0x0 0xc000 0x0 0x100>;
+			};
+
+			sysctrl: system-controller@10000 {
+				compatible = "amlogic,t7-sysctrl", "syscon";
+				reg = <0x0 0x10000 0x0 0x220>;
+			};
+
 			sec_ao: ao-secure@10220 {
 				compatible = "amlogic,t7-ao-secure",
 					     "amlogic,meson-gx-ao-secure",
@@ -894,6 +922,119 @@ hevc_tsensor: temperature-sensor@9a000 {
 				amlogic,secure-monitor = <&sm 5>;
 			};
 		};
+
+		vpu_hdmi: display@ff000000 {
+			compatible = "amlogic,t7-vpu-hdmi";
+			reg = <0x0 0xff000000 0x0 0x40000>,
+			      <0x0 0xfe300000 0x0 0x100>,
+			      <0x0 0xfe380000 0x0 0x1000>;
+			reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+			interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "vsync", "hpd";
+			clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+				 <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+				 <&hdmi CLKID_HDMI_PLL>,
+				 <&clkc_periphs CLKID_VPU>,
+				 <&clkc_periphs CLKID_VAPB>,
+				 <&clkc_periphs CLKID_HDMITX_SYS>,
+				 <&clkc_periphs CLKID_HDMITX_PRIF>,
+				 <&clkc_periphs CLKID_HDMITX_200M>,
+				 <&clkc_periphs CLKID_HDMITX_AUD>,
+				 <&clkc_periphs CLKID_VCLK>,
+				 <&clkc_periphs CLKID_CTS_ENCP>,
+				 <&clkc_periphs CLKID_CTS_ENCL>,
+				 <&clkc_periphs CLKID_HDMITX_PIXEL>,
+				 <&clkc_periphs CLKID_HDMITX_FE>,
+				 <&clkc_periphs CLKID_HDMITX_PNX>;
+			clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+				      "vapb", "hdmitx_sys", "hdmitx_prif",
+				      "hdmitx_200m", "hdmitx_aud", "vclk",
+				      "cts_encp", "cts_encl", "hdmi_tx",
+				      "hdmi_tx_fe", "hdmi_tx_pnx";
+			assigned-clocks = <&clkc_periphs CLKID_VPU_0_SEL>,
+					  <&clkc_periphs CLKID_VPU_0>,
+					  <&clkc_periphs CLKID_VPU>,
+					  <&clkc_periphs CLKID_VAPB_0_SEL>,
+					  <&clkc_periphs CLKID_VAPB_0>,
+					  <&clkc_periphs CLKID_VAPB>,
+					  <&clkc_periphs CLKID_HDMITX_SYS_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_SYS>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PRIF>,
+					  <&clkc_periphs CLKID_HDMITX_200M_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_200M>,
+					  <&clkc_periphs CLKID_HDMITX_AUD_SEL>,
+					  <&clkc_periphs CLKID_HDMI_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VID_PLL_SEL>,
+					  <&clkc_periphs CLKID_VCLK_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCP_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_FE_SEL>,
+					  <&clkc_periphs CLKID_CTS_ENCL_SEL>,
+					  <&clkc_periphs CLKID_HDMI_TX_PNX_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PIXEL_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_FE_SEL>,
+					  <&clkc_periphs CLKID_HDMITX_PNX_SEL>;
+			assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV3>,
+						 <0>,
+						 <&clkc_periphs CLKID_VPU_0>,
+						 <&scmi_clk CLKID_FCLK_DIV4>,
+						 <0>,
+						 <&clkc_periphs CLKID_VAPB_0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV5>,
+						 <0>,
+						 <&scmi_clk CLKID_FCLK_DIV3>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL_DIV>,
+						 <&clkc_periphs CLKID_HDMI_VID_PLL>,
+						 <&clkc_periphs CLKID_VID_PLL_SEL>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV2>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_VCLK_DIV1>,
+						 <&clkc_periphs CLKID_HDMI_TX>,
+						 <&clkc_periphs CLKID_HDMI_TX_FE>,
+						 <&clkc_periphs CLKID_HDMI_TX_PNX>;
+			assigned-clock-rates = <0>,
+					       <666666667>,
+					       <0>,
+					       <0>,
+					       <250000000>,
+					       <0>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <200000000>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>,
+					       <0>;
+			power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+					<&pwrc PWRC_T7_VI_CLK1_ID>,
+					<&pwrc PWRC_T7_VI_CLK2_ID>;
+			power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+			phys = <&hdmi_tx_phy>;
+			amlogic,secure-monitor = <&sm>;
+			amlogic,sysctrl = <&sysctrl>;
+			pinctrl-0 = <&hdmitx_ddc_pins>;
+			pinctrl-names = "default";
+			status = "disabled";
+		};
 	};
 
 	thermal-zones {
-- 
2.56.1

