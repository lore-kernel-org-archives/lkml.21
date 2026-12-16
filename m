Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797416850;
	b=L4iATq51sMoK0s2lEqO6a5XwPxYwf3243Id5AdWPlWfZSGSElNXltX6PH5+vyL6GHUzU
	 6J3nYc6ViYpI5LlhL41mtlG2o1JiT6Ul7/2qNmKQYO1yS33ChCTV4/+mVlsStVCFhWQ8Z
	 3TB45MDu4LDNTobLtLTphPfi2Xc1f60xIrEH9xmH88znnQ4T5qfddUCTTiy/klGtYSW8z
	 ymTMQVPcGL69eZQRGSTHXlQ5Jg+NgKTeDWynw08mLxDRND2Hj+DMSMYbShHGqru7+8bCY
	 L+bNbEgu1AtTQHkMgV3AqVxjDTlfu6eqH85rfJKCvuhtIs+XSQ/QgXU2XoO+1HLO/WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HNNSkAqzYG9z2EjJQ/d2x38M2rNTNXltjThg4+UfqDI=;
	b=04vh13argtgbA6Aa7gRZCXsIFgkYsJ1dZzdRZDHXfEWwiIEFHtPyaCQ/Sn5vO55dZ89V
	 fbUVY7tjSjpXrlz4Xx+lTpN1gekKwTm8tPJI5OZQOE/uEnIAFvkmsdb0bg+kek8AMEMvP
	 4NwxuseeoHnYJsUOcj6tBMR83Gnq/q6qJZg/SCjbYRt9rVjzL0pX880VbbxGfw5GC0eBf
	 D0fYnXe/EW/eQChODFoTA1g3mSbuG0ikXFU2RtZ4k/00WeZcWvhUifNUBfglLSIn8V2/W
	 xGFHIEgrJt/WtuC/kUGHdUMn9Xv1t2Z6zsHly9zpCAgYVGQE4ScTevaeYEcSaK7jSuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3nWKC+q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE338606A695;
	Wed, 16 Dec 2026 10:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3nWKC+q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797416850;
	b=cuIxBp85AVR5hOf7AYUcpZheVdcm/74L0eDY/kPE9/fVh17bn3nfdfjQh6y3L6x1pEAy
	 QjbgwQiEsk4c2hwC7kAdo9L+6GJyaENUwbgLavvVLHCCSNSRkKB9K603psHWKWcYNkzUS
	 HixodnMi1J5FzAHDNLC2gJTfLSio0EXTaK0u7N4Pm6CFCbwocbC0B7/LNCwbcf65qxllo
	 9u9uMYvlbZYN3Bmx7fBhB11BcaXKbZVZFzvn2OegB59o6CYk+rXJ25wckjykEA090kYKh
	 k2Po132fF4HQwcKKtddmysTCT4zN20g4QzyCAuHaSrNyB3oziuK0TircOty/9jAdl/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HNNSkAqzYG9z2EjJQ/d2x38M2rNTNXltjThg4+UfqDI=;
	b=3dE3cAOztb3R2nSRkJG7g6H+C7yN7mWe3qrCky11b0tUlGDELo0XnQ1R2ud5KnkGg79B
	 PJTLb/4xYyDDMmxVvGVqP0xphsosIj2EZqNsoh3x7ihf2s6tVdPiY5TPEXHsKjn2LYKjI
	 FMxFRYzLTzJlu39nfdiz4OZ9vtCl0+/hlFWgDnzrPNRBLjnFaCkR9wiKOhLAXT53Q50cb
	 JXxsogu1Ygv5ns1uq6i2/QEoJLfwb6Tuu3c0xJ21c5W4e2hOfr/xNJHCzu872RbBUe+3l
	 dQZLVU/pv524v3nU1IdlSsgyHVh26yO5PhN2V0eQE9OB7mSHGBrdpWq8BrTVd3pbKCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A2431F01573;
	Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416850;
	bh=HNNSkAqzYG9z2EjJQ/d2x38M2rNTNXltjThg4+UfqDI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P3nWKC+qZ1Z8cz5qFl1WghKXA1olZSbCZJdsKX2uB6ePn4yWJjvLV3y4n9HSxWi0Z
	 UUr+z6DDtdHJGxWf9ILhjzFuBh06vkORxTXdpjdgI90lni6QD3CHcfrjSpt8GAkS9d
	 F8sBPoNwfXzIwhTlDhaH/flkH/32KKooyQKAcC+EB/PDvsNN/HSU1P1vjqD87yj7SH
	 PKhEl+ih66SJGQTiS6FMLCmmehSrOdStowFnxdASbXkYI1n0vwD1xfwpKwfTH+K35L
	 VOKCeeYJm9yJsqtFqyxARSpZoFXLBnwhmo28QXLJIX7qHsdlFNLh4u4ZTS6E45tBTs
	 MDU/LSeLytCRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 193DE54617;
	Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Date: Wed, 16 Dec 2026 12:27:07 +0200
Subject: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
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
Message-Id: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
In-Reply-To: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=3438;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=02ebuVbUgPMCJsetQ8IvRG4m+WrIkHt38a+n2/GYvqw=;
 b=jM8KuyfG3/VEGvCb/s5inACHF2AHcghfC0F2Ljb5ow79ZMqyddMQUZcEP/Y4jiqRpWasJdtCd
 hwWnkXm34z5ALqgskoq568a0xeXlanQMlIz60gUPolmR/IbT1fjF4wX
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
Reply-To: nergzd@nergzd723.xyz
Content-Transfer-Encoding: 7bit

From: Maksym Holovach <nergzd@nergzd723.xyz>

Kaanapali has a second DSI controller at 0x9ac3000 with its PHY at
0x9ac4000, fed by INTF2 of the DPU. Describe them and pass the PHY's
byte and pixel clocks to the display clock controller, so boards with a
dual-link DSI panel can use both links.

Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 90 ++++++++++++++++++++++++++++++++-
 1 file changed, 88 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index cf17ccd20d3a..4de925ee4355 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4204,6 +4204,7 @@ port@1 {
 						reg = <1>;
 
 						dpu_intf2_out: endpoint {
+							remote-endpoint = <&mdss_dsi1_in>;
 						};
 					};
 
@@ -4363,6 +4364,91 @@ mdss_dsi0_phy: phy@9ac1000 {
 
 				status = "disabled";
 			};
+
+			mdss_dsi1: dsi@9ac3000 {
+				compatible = "qcom,kaanapali-dsi-ctrl", "qcom,mdss-dsi-ctrl";
+				reg = <0x0 0x09ac3000 0x0 0x1000>;
+				reg-names = "dsi_ctrl";
+
+				interrupts-extended = <&mdss 5>;
+
+				clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_INTF_CLK>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
+					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
+					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_ESYNC1_CLK>,
+					 <&dispcc DISP_CC_OSC_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
+				clock-names = "byte",
+					      "byte_intf",
+					      "pixel",
+					      "core",
+					      "iface",
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "esync",
+					      "osc",
+					      "byte_src",
+					      "pixel_src";
+
+				operating-points-v2 = <&mdss_dsi_opp_table>;
+
+				power-domains = <&rpmhpd RPMHPD_MMCX>;
+
+				phys = <&mdss_dsi1_phy>;
+				phy-names = "dsi";
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				status = "disabled";
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_dsi1_in: endpoint {
+							remote-endpoint = <&dpu_intf2_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_dsi1_out: endpoint {
+						};
+					};
+				};
+			};
+
+			mdss_dsi1_phy: phy@9ac4000 {
+				compatible = "qcom,kaanapali-dsi-phy-3nm";
+				reg = <0x0 0x09ac4000 0x0 0x1cc>,
+				      <0x0 0x09ac4200 0x0 0x280>,
+				      <0x0 0x09ac4500 0x0 0x400>;
+				reg-names = "dsi_phy",
+					    "dsi_phy_lane",
+					    "dsi_pll";
+
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&rpmhcc RPMH_CXO_CLK>;
+				clock-names = "iface",
+					      "ref";
+
+				#clock-cells = <1>;
+				#phy-cells = <0>;
+
+				status = "disabled";
+			};
 		};
 
 		dispcc: clock-controller@9ba2000 {
@@ -4382,8 +4468,8 @@ dispcc: clock-controller@9ba2000 {
 				 <0>,
 				 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
 				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
-				 <0>,
-				 <0>;
+				 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+				 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 			power-domains = <&rpmhpd RPMHPD_MMCX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.56.1


