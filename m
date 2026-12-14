Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216454;
	b=3kFCc8AKMOJhnLWoZCo4mlyoTrGQbrr+g8j2vj0DCur2hgxNkFn5y9i4J31qghezh3nI
	 oW3TvI30v/q9oX+Gz6BQ/j6xeV6gsFvPhfCKmfR3dsTODENWIrYKSXSpEY4eta0UV2Kwj
	 HmNUs+dJpy9A3sZ0lG4b4E2ybK684WhRqH+xh5k2WUU+JM0J+VsWPMddb+VQihKkQ1hMC
	 r9fMevDd+Q+knRdyvCy/UXURIo+N8X4qy7UKAy+1JaUMDa4HEr2JypqphBj+7dBzdkTMC
	 bCFyMte23oKOu+LloDPVxEn8FZqd8W1NsYr9VQvFaW3MFMHMcxAom4GNMa0yll6EuZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216454;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=25zEgSGAbw5Ud08C5wLufr/SEM+OD0WKCmyu4L3ZYp9ga1fAxHrkT3A+PBsMgMDAtt7E
	 ByeMw5gcUTBfoJDOOvuiP2wghNrc8R9qOOGTtS9mXOh8I3VRUw+02tXBCggI7EDVCu2sc
	 HwZoFHmL+SXU+Ndl0IIW921uSsVyLHRRosXPuhVdAgSIksVj8RhxZcxeZP+44DuHzq1hq
	 6iTm29EFcOmvbLdXd+6gAGDTe5QRaY9MbQtegVVcgim0HPAud4M5ZKE5r8I+3xupNzmra
	 AIuXAC5xAaRLSadbOLWe6d57hX4b3wGwX7O/rwKobydCqo1gYnZ5AHUfCQweZAzUQRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1fnHDbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B25606A6AA
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1fnHDbQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216454;
	b=044+CaOLp/a5h3DUTaieo3ksGIBAlYq5J+T5uydTztHFnGccVA0C+G2sWjSkqvfAS8MT
	 sgyCZom7O4U6mkXKt55FiK1osNxhJcThlFADdScYQHnBKEC1DfSVEDb17DTaVopF91Ml5
	 +cKk+/utKKvER35Tcnq4KooCAUI144G6BT+Fma1ZhsptG3TeZiiz6bg0wMdJq9AZ12LRp
	 KXjgvIgFTs0ijcnxfuY+0YI+Qo/A3rJp0e/OisbN7w/gyEay740T7pBmpfKw2XPoVob/G
	 Tczw64lRqDN0EpReecUBq4Dh1BXKN9I25uBS4OGBvi+uWHy94IUjMbfK28m9W4jVCLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216454;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=SQHVm3KOYZ7GOkrZY2oxolANdPlfOzqajZk+P4Ij3/MwYu7ridInoUk7XBUsCxOa7Y6e
	 NIHhq7cSG6tvDzE7EpS3te+6TmfEjnKimXudWwIczTP83US4IM/1iVy3H3vh9N+itXIOy
	 KfUZ9tYtqEqVNOBSptEcT4zchl4IV+99/NnhOukasNARdtrR0xYypWYJY63lZLkdR+3ME
	 9LZUafA2om41nGeLh2xxsLkOD+pI/mN6CgUdAnjc9EkXs8ICpLWFHpnHvbZawjs4z4Uq6
	 mfUW38JvgaJeFCfaDfqJypOQ0zfevzp5+NHitXjmQnYZf0qnb3cn7N+wID2cucDSj7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A04A61F01569;
	Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216454;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R1fnHDbQil9PmRvCrmOpFKlxJrCHn78s8syxykdV+ZUjDG0t8Rpg6wK8hTN8qvrrd
	 7K7XR/4rK+w9Hy2OQ6kjth2Rg+EWEK7+kh7E3exx3e4wQlUPAKGeQE39VoLudUyJT0
	 RV3ZmGdCpb8t5b/K3xpwzuOnCh98pjsuMxzf7XDg8CD1FtrE9Mxn4brQQDZp0VgoQB
	 cp3RG26Y5w+5EGJRvsrUfXrBxo7nzT/xc5AO8lVVDP/ZSyQFeGuIHF7IPYkbWSnC+Q
	 V+Yr1qeDCZc2qRL6ASgK4S3l3V08NQ8lQNBgKXbRK245i3SCAtUHc3eBQEHcMQtLS3
	 o5Wh0V2p8ZwGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 30E2F53880;
	Mon, 14 Dec 2026 02:47:32 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 10:47:32 +0800
Subject: [PATCH v9 7/7] arm64: dts: qcom: reparent the DSI link clocks at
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
Message-Id: <20261214-rcg-v7-v9-7-43a04ed7c811@163.com>
References: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
In-Reply-To: <20261214-rcg-v7-v9-0-43a04ed7c811@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216448; l=9036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=LYPWWKbn2mFxx8UUI55J6FVYh6DQCMDDjYCXZXkta5M=;
 b=dIdojOxZ6A4aTfCZuGKa8vI/X3Z1DmRRjhEIbdnuj0hxPLu+fplfB5KeClOZcpdGWiX/QvaQT
 3mfv3An85ssAtK5G02TkLZO5A7Q8Qg0Lz/F1poA1RjrZYEuYkim3OVC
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


