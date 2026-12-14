Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230055;
	b=x1VgwuC+VAakdAGEraPPTlMsDY25JaeOLQO5uTzfEVv183QHGNfJ0ZyNSoKDFcU+q4F5
	 i8J6gZpxV7m0RuNu7DTNgDsvG4cUXYUckahkyIKzAtkWEFUE8kBO109oZzFkTVNr4oi51
	 MizoU2t+kNtWhBruGv9uPhwGK0zrF+uwc5EhGw8N+wsrW7ONZtE9URU+iSn3MvPVCdJ2x
	 yL0ixLdUmmLi4HNBylapH03TsxkA8ixykun8+/Y5wsrsjd00pi7cAC6GugBnIrzNsck2t
	 IUGzWaDSm9WZz9yJ/uE/3h6sOH+irNOxCrw83Af9LDlnhehnx5U3SoUrtjaePIeb41A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=1ZZnNe6dN20n2IoeeFfDCJ+WTokXSkL4jFLBZLNU9ZZFWtKkcYNBFZGyRueRh+SFGEwT
	 DnjFzxYXt8ulU0AmLFmBVsSJwl+VrmJ9cdYKZSWCxzDjn0iDNnOGv5Ok+TBvVkJlUi4sB
	 VAXozPbusJzga99NWSyF/yAjxzCdDyzTiHILjor58P8RU4dj1mw6hhRa0cgRZkSttFrzz
	 7EIHLs+CGwwRsVURX84hETAl8Snaxh7+kuQTWQneLOKdmuk5vGUWbfLS1aVnJ9ycoTtYq
	 qIa7l9A8J0QhcPY5cuScK0TDovf2b/1SHMucg/mRNd22qp6NcQ+DC7sR3dkQPn+yhQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRSSf3ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A69606A6B0
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lRSSf3ij
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230055;
	b=G31hB7UhM+iiAq0v611Ta9mBrPuIo4uQuYvljU1PMgCClxHVyQpkfdDV7pgUSCy7J9/Z
	 NRrfCsOUQmxEBFUv93NtiMqc1VHDnuTqEwJWTX5oUa768NIvA+t1D9oY+JbetF5tM26+k
	 3uwC2rqiXY5qMyvX3JJqTZP47tA8GUvGqr6znmB2aMECYDzpeTfYuKBV9DY1rXffDrTbo
	 Q/LFPt3f5ycO5j3d71XfJNJodKIziDmmMnNPVboC2ZmCO78eTwh9m+OLhbXwgmxsn51NW
	 PaPPC69zYfDBsUoLL/1aYPsrrjwFqwUBQJVk/CpA+kX94odf/TPykXDr5mOk02d5fnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	b=eGvMCuPti107CeL/X4BHs8Qn4h4iSUwLRPshPyGyOI7tT6Brmykg4P/mjyHoG3xF71vV
	 N6VC0mHJchpknc1bsH/iStO4XCLdqqwfzmU2rypsgU7RkMQXHeYL49ZDeE/kdELliHihf
	 bMj7sQ43tDea5pMTn68F5nJ9pi0RkU8Z6sx4Gl8CSzuEdSY4Rl+43TMy373M79+KtoZhh
	 4L6hSD2yKeyf3p6vh0Cj2x24rNtkRLxMF9tz09b3jZXzi+zyGoGsrCuJRJG2/HEUUguFk
	 4EQE3D9VBsmM/PzOvJniKNIIgicWOwMu715M7h+IHljSavG5eYv8vPRw+ROjWQB0LGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DCD7B1F0156C;
	Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230055;
	bh=lYnaCI4SP4KNhUzlKIzSQ9dPAVbSAFHTVOj24VQJbfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lRSSf3ijWojWlYKK4useolVLbg2nnidS4j74eOJ4S7B4W+QldhKgDTkOtS5O5Y6Pg
	 IlwNSVqDQqLms/s6GtZaEZoaGhEy4V6ru9cVznvKoLKezjnSijcL1hMDoXrBfrn8xy
	 b/952LNT59AeTeu58GMjaIxSi0Q73O/2mbN8OdGen6zyAIxb/xInrdwBfLigXyf2Hg
	 yoYAKrW+BgnGH55wOUXhIf3ZyI1npH6Vcs0oF29jV/Xz38wbStM0bC78U8/50YIbzf
	 PgiCcD+4Xk5b+a+Mzb118/E5oEpXiC3K7Z738BYz5mLxpBhAatmR+/sTspbyJnuAbU
	 sVn5z7cHR11yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6670B539D9;
	Mon, 14 Dec 2026 06:34:14 +0000 (UTC)
From: Yong Zhang via B4 Relay <devnull+zy349931.163.com@kernel.org>
Date: Mon, 14 Dec 2026 14:34:14 +0800
Subject: [PATCH v11 7/7] arm64: dts: qcom: reparent the DSI link clocks at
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
Message-Id: <20261214-rcg-v7-v11-7-dde6d57773d9@163.com>
References: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
In-Reply-To: <20261214-rcg-v7-v11-0-dde6d57773d9@163.com>
To: konradybcio@kernel.org
Cc: Yong Zhang <zy349931@163.com>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230051; l=9036;
 i=zy349931@163.com; s=20261214; h=from:subject:message-id;
 bh=LYPWWKbn2mFxx8UUI55J6FVYh6DQCMDDjYCXZXkta5M=;
 b=85zM9iNpc0jdyRrbvEXIIifmwPTmN4ff7dr8wxQ40SwZBo9Ns3rmW/30nPt57pK3poEG1o8ks
 QgnHvpk8G6kBtydKB2+RRs5SczQOu4+KGzptvFox87vI5j1rXOHCAlQ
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


