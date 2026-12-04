Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392234;
	b=V01jB/yQ/VE6wNV5oWVn/qKKRPkeztcXJoWZK8Y3ffbEsqjjKk/Hbwg99Tuas8XKNCU5
	 PaGSqIe6pNae5aYuJyqD7C/9RY777rCQhU6t509fyTYDliTvuXImAN7CBAhjh+ZoDoS3x
	 BRuST5yC+2ISQvul0z0rsDcvoWyLuHtwcjEOvb2V/jnfcu+wurHF7LBFAPQvsbo1T3fxo
	 ox06tbh8nd6mWQGgrr93wDCrnvI8w8DoBhZ1tA22VwhjWhiVoqg/lOy7BcpzXBGuA4Hv3
	 QetHfQF2dGmS+V3bH6BmSn9pNgyX0nqDhe4S+xurk1qT2nMaoqk9p3+Tg4hOWcZO8FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
	b=f6he9owoROzTb/W98FMhraOwonDADKqLFcYJvRQ38y4JPltfrbdJo3oj/Q2QJMwMWVQE
	 fNLFByBbyWhiYrs49EEAcXTUmstEzXUYgU6U0lOmCHBFvfZO7erreubfDiTJ1VAoW7th+
	 6ukIYfRQu+yJgE7sA44GBHVkl6EaFmNIx/Tm7dfcqzL4oXAe+BMEriXk2inhU6GomcsKx
	 uCuNraYXRpgZf2N4QMMMR3td4Hrp43g5ZCOP/Z+QMWZqpPl11VeiNm7N41LtF81X/RuLF
	 5+VFrzM/JNmet9Ai/YE2ujyZZJfTsCRKMcWR3O2D+rCWCEmlHjHfwv27aZ/lcdQmIhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8F0606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8F0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so461604b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392232; x=1796997032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=K2OV0blOmh+qQ//QiyapN8vUTyMOLA5zF8jgpVcy5/PJ3gtjrc3ZsEnUsTAB7z8aXH
         T3UjO0rvKIDaWg8HD5u6v012v9c68ESpsIDpZ2hEN8wT9wUnVNJNrRKtS8rjfSZ1tRlJ
         aL9tbcL80Ybjv2QBvGSaLsSkbDj4WcXlOCkvkQnTHnv+RRUWrJknsIlicWH+jhPolJeV
         GJkO/3+zdj5H3AV1a+Khcjhk+SSSv1YY/TRy5wdN8dNKIZ6IrVBJckxQkPakUtgidG4b
         21JbtLc4EAjoiD1GssAL+paRHJOm0N3ABK5XwjPUlVazvupHSKItAIGIMIyST9F1gU+K
         3bEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392232; x=1796997032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=qhqxhzcVlIoRN2VzqwjQ0kBM9PRx2MWVSa3Y778WjR9+2ufgeJ3GHI3JFKv9YHxlrS
         XOj8isPJKhyRUISjLHrNXgRrTyiato+tK0XtCXhcb0UMxIcXiRERSrGeqsOzqHs5FAko
         +CUwb7jSN8PwBJT7hy1qWh8vbrKBSxaKdjA6ZXWwsbDi9xVkG5RLsXb2Wpkl7NwJd/wS
         Za8g629hiLo0VD/UPRnsgHzFtl9/8A8dR2a8Mn4Y54mHGn+5a0ACH+9glRSBmF+hFGBS
         kZ2rJf5bV+qufK+XBRuoSuy6uFkA7t8EmU0U5j3jav80Ts5TeVIFfZk/upYCeIohmx9h
         1zVg==
X-Forwarded-Encrypted: i=1; AL+hErEhJXPKz+4t9gVEFciK6TcyFpjRvsxTTZO+7SWr8NWqxypC4J5LMBgtlWyDXSLdrs7x7MzS8xutexhaPg8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0py/XrtKBXd6CHzkDgdedjC+n7SCc4LXwhGjbYCq+Q7GC/MBs
	x5NGaI5POM6xdyDXArskuTyKD/KP6BIXgMYGASqE1ATLYX0q2FpOM/X0
X-Gm-Gg: AZFdTZfWKyS5r8LaK533qXoxAF5i+D8u2sPsXinKyQ+SzbMv6a6HXFiX83t0fTkGjI6
	YESB2LbosC02/SbZb/my9dHETgAAbgFUzxdZs7df1dYpuhXVYQwk3h/x8TYGtFcufHk7dRi2dED
	KLa9V0WD+goJg9VvMxjalysVak6hrTA97bIxPdg8S0ePzEdhGAPpX+X12ZGPU9TR0ZiSxgPfEP6
	u5sVCxw3B8KXnReKN0ecLIxSS9GXrH9ntOqlfbouTSgbWx94dOV6K0eWsXMWR02Wu4dxK5PqVNR
	LsaZ4Qj9cpJbZVoJqMN2aKy95DZ4+6IWlE+2uLt8boIMkVpX+N3WcNozCvyooCviuuQzCW44bkG
	zOmaqrrkmYjodBLlCZnbuqgGZVt0mwQ1vyX6Se61PQJr4szeKgkIpMp/Jm7AyksBI/ewmoQYIXY
	TQCQPhV9mh5Qit28XT4xeBpURfJhU0BqtLNwBZSLAbn5rVX/EQy8EtLUf6ASakZ79K0ZQri9Hcx
	5Y2ZfmR7sAXMf3ue3C+cGW+WMqDgCi9j9qoVMNkdaw6+bTBT/5HMJgdFPwj4LOwlEGZtV6PZZz2
	TH6Yba1DIwpdllocPUqr6RVpcp2FN6UZQw==
X-Received: by 2002:a05:6a00:2d85:b0:8a0:70ff:aaf0 with SMTP id d2e1a72fcca58-8de2e5cd379mr1743482b3a.49.1796392232314;
        Fri, 04 Dec 2026 05:50:32 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:31 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:54 +0700
Subject: [PATCH v6 2/3] arm64: dts: qcom: msm8953: add CAMSS node and MCLK
 pinctrl states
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-2-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Add the camera subsystem (CAMSS) node and MCLK0/1/2 pin control states
to the Qualcomm MSM8953 SoC Devicetree.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953.dtsi | 145 ++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953.dtsi b/arch/arm64/boot/dts/qcom/msm8953.dtsi
index 753167c3f861903dfe6168ea672b8e487f7e6813..396472ba8f2805696f44d280873e699e7ca10c8e 100644
--- a/arch/arm64/boot/dts/qcom/msm8953.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8953.dtsi
@@ -753,6 +753,27 @@ i2c_6_sleep: i2c-6-sleep-state {
 				bias-disable;
 			};
 
+			camss_mclk0_default: camss-mclk0-default-state {
+				pins = "gpio26";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk1_default: camss-mclk1-default-state {
+				pins = "gpio27";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk2_default: camss-mclk2-default-state {
+				pins = "gpio28";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				pins = "gpio29", "gpio30";
 				function = "cci_i2c";
@@ -1214,6 +1235,130 @@ mdss_dsi1_phy: phy@1a96400 {
 			};
 		};
 
+		camss: camss@1b00020 {
+			compatible = "qcom,msm8953-camss";
+
+			reg = <0x1b00020 0x10>,
+			      <0x1b30000 0x100>,
+			      <0x1b30400 0x100>,
+			      <0x1b30800 0x100>,
+			      <0x1b34000 0x1000>,
+			      <0x1b00030 0x4>,
+			      <0x1b35000 0x1000>,
+			      <0x1b00038 0x4>,
+			      <0x1b36000 0x1000>,
+			      <0x1b00040 0x4>,
+			      <0x1b31000 0x500>,
+			      <0x1b10000 0x1000>,
+			      <0x1b14000 0x1000>;
+			reg-names = "csi_clk_mux",
+				    "csid0",
+				    "csid1",
+				    "csid2",
+				    "csiphy0",
+				    "csiphy0_clk_mux",
+				    "csiphy1",
+				    "csiphy1_clk_mux",
+				    "csiphy2",
+				    "csiphy2_clk_mux",
+				    "ispif",
+				    "vfe0",
+				    "vfe1";
+
+			clocks = <&gcc GCC_CAMSS_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI0RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI1RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI2RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_ISPIF_AHB_CLK>,
+				 <&gcc GCC_CAMSS_MICRO_AHB_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AXI_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AXI_CLK>;
+			clock-names = "ahb",
+				      "csi0",
+				      "csi0_ahb",
+				      "csi0_phy",
+				      "csi0_pix",
+				      "csi0_rdi",
+				      "csi1",
+				      "csi1_ahb",
+				      "csi1_phy",
+				      "csi1_pix",
+				      "csi1_rdi",
+				      "csi2",
+				      "csi2_ahb",
+				      "csi2_phy",
+				      "csi2_pix",
+				      "csi2_rdi",
+				      "csi_vfe0",
+				      "csi_vfe1",
+				      "csiphy0_timer",
+				      "csiphy1_timer",
+				      "csiphy2_timer",
+				      "ispif_ahb",
+				      "micro_ahb",
+				      "top_ahb",
+				      "vfe0",
+				      "vfe0_ahb",
+				      "vfe0_axi",
+				      "vfe1",
+				      "vfe1_ahb",
+				      "vfe1_axi";
+
+			interrupts = <GIC_SPI 51 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 52 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 153 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 78 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 79 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 315 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 55 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 57 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 29 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csiphy0",
+					  "csiphy1",
+					  "csiphy2",
+					  "ispif",
+					  "vfe0",
+					  "vfe1";
+
+			iommus = <&apps_iommu 0x14>;
+
+			power-domains = <&gcc VFE0_GDSC>,
+					<&gcc VFE1_GDSC>;
+			power-domain-names = "vfe0", "vfe1";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		cci: cci@1b0c000 {
 			compatible = "qcom,msm8953-cci";
 			reg = <0x1b0c000 0x4000>;

-- 
2.47.3

