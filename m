Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189318;
	b=SvK7ClXt3cortVDZlRkJ8Y72TNE9Ab7bxmPq3+Ka9J3VIRc4HV9KoVktDhOQKzsWjsUS
	 tdO1qs6zZE8/Jyqa0Ag/KPvummxI9oU/jEOOxQIHueX7Hj4S0Fh9hjx4vYp/Wf2uga/VI
	 NdMMpy7WH3UQSWZ/4OFJvsY4q/FBD3EW/wmIkQ4EsOwS/ZLB0HbCI1bt3KCxIGPxejNr+
	 2ZRqrDQPHkFKynZHzETc+m/l2fAzk5bHGLowPUF0UUfNoVnVxgPskJ1C/onroR3Vh4ARa
	 TAbr0lNkQAqDL+e1CvhuoBgeqbVLn1vI74109KbqP0rgkQZi5nZi5lIFQAWYy8hFgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=s5/eTeJu+bFKeUJVpeLQCoDTlUmX1XZiSUqRxBB1yOU=;
	b=JERwAd/NATLZrjIM0zJ7aGahQrZo8T+avd5IlOKJZVf786qUr4iuIvyxodB0pdDWOsAN
	 QPUA3pNJcM9S5Xyzem4GRZ7FW5qXCw9uPK+j23yFEDceHkQwP2dPczx6tgK1hl/reMHkb
	 C0dOlOboV41JYdgaD6MhPJ6L6fmL85DCdQvALwY9T6jbae5hEoXOnPPdkXhemnb2ghgYS
	 KEea2/lGEfEyz4FIzA5wHxjTdaM9hWXZzHG9r18EO+du/IYf03Xq3QO/LxIzxH7umaloO
	 E+ryTU1VmdRxaPfB4wF1OsqAGP7ycjr0ImfHdv+37Q8KllfmNjUXW374gqNI50Wbc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fgj+KtNn;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C930C606A31D;
	Sun, 13 Dec 2026 19:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C930C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fgj+KtNn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=s5
	/eTeJu+bFKeUJVpeLQCoDTlUmX1XZiSUqRxBB1yOU=; b=fgj+KtNnKKp3rnaGXk
	CX+iT7SMrszK0LFnGnamzOc2UYS06T72lftkO4QKy0a4teDyJyqqqJuKR8M1Bvlj
	Tp6aHyEqDJCZxB4iD3nHyxIpHaE2OwhOc6eBUJvFzMFL0VcvHjjLp+gcoY6Uz2u0
	OvanVkKCZvHNysU8UFO7qS6ik=
Received: from localhost (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBXU3e27h5r4luqKQ--.54074S2;
	Mon, 14 Dec 2026 03:15:03 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH] arm64: dts: qcom: reparent the DSI link clocks at runtime
Date: Mon, 14 Dec 2026 03:15:01 +0800
Message-ID: <20261213191501.29151-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:PCgvCgBXU3e27h5r4luqKQ--.54074S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ary5ArykZFW5ZFWxJF43ZFb_yoW3Gr47pF
	y7Ca1agws29a4Yg347KrnrJry8X3s7Ka45Jasrury8AayUAFykWrZrKFn2ga4DKF1kZ3y7
	XFyUJF1xJrZ5Za7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piG2NtUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6RdLUGse7rfqUwAA3w

The DISPCC byte and pixel RCGs are reparented at runtime now, after the
DSI PHY PLLs have been enabled, because the mux update cannot complete
while the PLLs are off.  Drop the assigned-clock-parents from the DSI
nodes of sm8550, sm8650 and sar2130p and pass the PHY PLL clocks and the
RCG clocks to the DSI host instead.

The bonded dual-DSI board that pointed the slave's link clocks at the
master PHY (sm8650-ayaneo-pocket-s2) is updated as well, the DSI driver
now reparents a slave to the clock master itself.

Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clocks
work as before.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi        | 32 ++++++++++++-------
 arch/arm64/boot/dts/qcom/sm8550.dtsi          | 32 ++++++++++++-------
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts |  3 --
 arch/arm64/boot/dts/qcom/sm8650.dtsi          | 32 ++++++++++++-------
 4 files changed, 60 insertions(+), 39 deletions(-)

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
index 48fbf0650..ac3621e2e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
@@ -1229,9 +1229,6 @@ &mdss_dsi0_phy {
 &mdss_dsi1 {
 	vdda-supply = <&vreg_l3i_1p2>;
 
-	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
-				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
-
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

