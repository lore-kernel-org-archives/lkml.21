Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797211270;
	b=vEh2CeHlH3UtCTlgPFrtqPSXfYh2sd2U5QdE6BcMqQRn2aeoYxjzkkVPe2fDqbsiMgg6
	 b1uUvuVoXSHUKXIwlgxbYmn2W1D7prAnNIa3PKhp18de1V5d9LD4LMI4tpMR8kpGiRDuL
	 7dabF82iWQCJoJtIi1+jSE6Ms2bZov+G0s7THpl+Ol/I+tUOjcFRXFmkl9I9peQ2GSlnR
	 slxOI+HP7l4uFdbKsrxP55sT9WYTz7HbgDmgtb1skwkAs5Sz9KnA+Ug6mgxELKdzZtZjf
	 qkHMCDrfcw9NYA4wowDXWmYtMQSACzrZENvKuluzxSpfO/Q7dO7qYm+B/Do9P8eeQBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211270;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=zCLogpbEONbke9ytlszFIyKB5kbM+GUtlPX1pnk105Z/ig4o5ftmoQy/YaVKF3CMwTX9
	 mNTLc57YzM/PWVuTFGJAEIsgO7QWsrPmIop7CpgwK92dqfURkJ8aMx3hKx4bgfrNXZ8DF
	 kP4W0ToABnzxjsawp9JLzGkeuUB7iZSVtMaeh0UGg8Y3Uia1K7/xfUyUYn71IfhvlkFq1
	 qyfYQAJcRZDPu78UO98h+dWBBuVpnXmRDRAN0wHc5W9Aod05hrxH4n810M7Es41AimpfW
	 +jXLFBcQk+cD3GFXyU+LXNUMsKgOLP7qUmgEwHoUoB8Fm05+jpfyuUq0hLUonasXZ/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrLOSfLP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6284606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrLOSfLP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797211269;
	b=Ina6TmexXC/9o8g05H6pd0XEC9k18Kq2kXa7LGatkvUGtkKt+SEFaW/GwUj4EQ9ArGF4
	 16AlZsFrQRQF73ajkdmDYJ4zYijMTKqrEPTBsJRwR60g7/HSTzJuuliYr6X8rsaLjvuEi
	 KHNttUxeFedy05e6bkN6oylmP+KjLX88a+w9whfK/sFYRSQF+fWouIArtE5KM2YqeZTwP
	 dARkGJDgvEa0szjAn5go+y+udKQcj2KSpqWyQnvfWPgLGUQZkbBshSVlwScm0/0JTJjPS
	 2oQqLvxvWmSMyNJwuSH81C/ECQLa7VaBw4N+gOeBwfACCk89D66urbQSyfL9P69nKqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797211269;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=sP8Ax1ZqUwB+U4hzD1lFLPSm33Z3bi07SpciUpVd+rDY8vx2IOMlIdsrVN2qhBtkoBMr
	 jQoXTiKEjizetE+nOUoRV9LcvAh8Hg2efLfZiB6aobSEoJo+q3q8x2l7BXLKxEmFYqBdR
	 KY8k3RLrbsz48kGsJthm4qHEfb+GN4/HrKj0ghXGPMc7GOCjLCmW0lvB4L4JPfSGcrnMC
	 JsrfgEECqFB/+e5GhH1Cx76r8T4dOEbYriV5sxxLNilA0+fEv+KfOE1HkOKVDhI/lG73U
	 3AmSJjX13vI1Tuo2yoLK1Ba+F+T50n5cpIx2j2NdLuwmz3AO0CQHrxGf3UcUkvaBhaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 593231F0156F;
	Mon, 14 Dec 2026 01:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211269;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nrLOSfLPsUlYallMMB/KeJf91k0CGjnL8OeGHSpPhtOiQaiq2UofyNOoRazYn6Tsh
	 yeVJes3rQj8B6XT6q1gvOTLGMWz/SlLfx6bXik+ilLCKvBVh8AtfjAGudDEW2zHZj+
	 NlmbDk8hISQ0OC68GEzrEZiuZad52LmG5w+nMgRxiI/rL0FpjBKrH3ZmRG33njwlig
	 btUGMpkvddG9Go8Piw7iGb65BtNR07ckEx/ZuoB+LusxnfU+V6hKW3WSiJJAFvwRnS
	 nFP0B5ukbsP2/xH+B8raxtO9tybxD13xdEBWPx2dJEINk4kZ3VhH9YInRHpjkk1jMp
	 YaEhYE9welV4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7DFD5383C;
	Mon, 14 Dec 2026 01:21:07 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 09:21:07 +0800
Subject: [PATCH v8 6/6] arm64: dts: qcom: reparent the DSI link clocks at
 runtime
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
Message-Id: <20261214-rcg-v7-v8-6-a404ce074255@163.com>
References: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
In-Reply-To: <20261214-rcg-v7-v8-0-a404ce074255@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797211264; l=9036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=LYPWWKbn2mFxx8UUI55J6FVYh6DQCMDDjYCXZXkta5M=;
 b=U6SWssgLWaD1/Ye0yLe4M0qmtrZ/F2sVT0KIAmSByxQe5nFwK3/CtXsK8cH393d5PhGcg1qsP
 cBIIfi/DvCGDsYzKh3yz7bak2Nyz4QvKhflEqc1gkbgg49p/VB+qpln
X-Developer-Key: i=zy349931@163.com; a=ed25519;
 pk=hK76ZUNMQCDoS1asHLzFDYD4z4nK3TOXKcb30dSPTVI=
X-Endpoint-Received: by B4 Relay for zy349931@163.com/20261214 with
 auth_id=1867
X-Original-From: Yong Zhang <zy349931@163.com>
Reply-To: zy349931@163.com
Content-Transfer-Encoding: 7bit

From: Yong Zhang <zy349931@163.com>

The DISPCC byte and pixel RCGs are reparented at runtime now, after the
DSI PHY PLLs have been enabled, because the mux update cannot complete
while the PLLs are off.  Drop the assigned-clock-parents from the DSI
nodes of sm8550, sm8650 and sar2130p and pass the PHY PLL clocks and the
RCG clocks to the DSI host instead.

The bonded dual-DSI board that pointed the slave's link clocks at the
master PHY (sm8650-ayaneo-pocket-s2) provides the master PHY PLL clocks
for its slave host now, which the DSI driver picks up through the
per-host clocks.

The new device trees need a kernel with the runtime reparenting: an older
kernel ignores the additional clocks and, without the
assigned-clock-parents, leaves the RCGs on their reset parent.  The DTB
and the kernel are built and shipped together.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clocks
work as before.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             | 32 ++++++++++++++--------
 arch/arm64/boot/dts/qcom/sm8550.dtsi               | 32 ++++++++++++++--------
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      | 15 ++++++++--
 arch/arm64/boot/dts/qcom/sm8650.dtsi               | 32 ++++++++++++++--------
 4 files changed, 73 insertions(+), 38 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005..60f99ae21 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -2228,20 +2228,24 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -2324,20 +2328,24 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 03f6d40ed..0b4d3abd6 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -4294,20 +4294,24 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -4389,20 +4393,24 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
 				power-domains = <&rpmhpd RPMHPD_MMCX>;
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
diff --git a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
index 48fbf0650..cb4de399d 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
@@ -1229,8 +1229,19 @@ &mdss_dsi0_phy {
 &mdss_dsi1 {
 	vdda-supply = <&vreg_l3i_1p2>;
 
-	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
+	/*
+	 * DSI1 is the slave, its link is clocked by the PHY PLLs of DSI0.
+	 */
+	clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK>,
+		 <&dispcc DISP_CC_MDSS_BYTE1_INTF_CLK>,
+		 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
+		 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
+		 <&dispcc DISP_CC_MDSS_AHB_CLK>,
+		 <&gcc GCC_DISP_HF_AXI_CLK>,
+		 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+		 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+		 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+		 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 
 	qcom,dual-dsi-mode;
 	qcom,sync-dual-dsi;
diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6..c3af670d3 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5771,18 +5771,22 @@ mdss_dsi0: dsi@ae94000 {
 					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 
@@ -5868,18 +5872,22 @@ mdss_dsi1: dsi@ae96000 {
 					 <&dispcc DISP_CC_MDSS_PCLK1_CLK>,
 					 <&dispcc DISP_CC_MDSS_ESC1_CLK>,
 					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
-					 <&gcc GCC_DISP_HF_AXI_CLK>;
+					 <&gcc GCC_DISP_HF_AXI_CLK>,
+					 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>,
+					 <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
+					 <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
+					 <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
 				clock-names = "byte",
 					      "byte_intf",
 					      "pixel",
 					      "core",
 					      "iface",
-					      "bus";
+					      "bus",
+					      "dsi_pll_pixel",
+					      "dsi_pll_byte",
+					      "byte_src",
+					      "pixel_src";
 
-				assigned-clocks = <&dispcc DISP_CC_MDSS_BYTE1_CLK_SRC>,
-						  <&dispcc DISP_CC_MDSS_PCLK1_CLK_SRC>;
-				assigned-clock-parents = <&mdss_dsi1_phy DSI_BYTE_PLL_CLK>,
-							 <&mdss_dsi1_phy DSI_PIXEL_PLL_CLK>;
 
 				operating-points-v2 = <&mdss_dsi_opp_table>;
 

-- 
2.56.1


