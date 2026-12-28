Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475354;
	b=ieEIrOXbWw4NDbKcwuF23jPqOGmf6CEEhzOyW3XCIwnKNkrzsY4V5tFyu2llpiL4CFCs
	 Op/lwhiVRsibSkCBKQPhcpIAQhMvsbNNI56CW5mbiJc3taeVPopuZUTGgqaqLtk8GqYXg
	 7Jgj+SMD7Zn8igbdVupMhKNHdDILhcaCrRh/7ytqjIJJmyy3JchQ71bBlauLsOfBGBwTa
	 3JJ1tPfC5RjTw3GQp6EkkyXrlz+TcqAJ82AAnhvn+89TyHFF2ncjC1SQd1ewSCnMaM/y6
	 YjtRclt8hvRsJ990iAQCh1QgGU5VW2isBDYP1KsGCtb5gq5ZVx09hO5QBtTWcIivgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475354;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uoJRPJTRApmZIEdtDpg5U37xOcpZ4mPwzmPONZ1eBEI=;
	b=pVo7tFxYxAtHsVYgTHDWf8ywN2LFJNKxcZhAT1CG+zOLidCqGD9bZu/MKpRNJ5GZJUc1
	 T6/PUor/IxUYVwHnKp3yd7AL2hYlb4zFjvsf5X1WClbcYTTCTzkCIHruwxqQO1h7C7BDf
	 ZWOO2bFRMjSj0AB6DguNowYVoiAgf3elYlj49YHswcPKASmi0xH6lFomUdf+ADOlLcY4P
	 UKGGroIWk1D4stPI6mCY30qfde2OuYqSkjZOc2Da71fn43zpm599NHhYirOcSCcHb+VFD
	 JzEQ5N7SGE7Jc3ZLNsTDNsaRyxXA5k6O3duKHIjTpejPATI0k1Ni3+kOAHIFsvU+vXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gwPrjiDu;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B849606A31F;
	Mon, 28 Dec 2026 16:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B849606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gwPrjiDu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=uo
	JRPJTRApmZIEdtDpg5U37xOcpZ4mPwzmPONZ1eBEI=; b=gwPrjiDuqrLY1s5U/x
	bH+IwKe6gYi1lKwQLck1weca2BGNu+yF1fgHENkuQT2QBL7Pk5bhHCg+ult5rXRc
	2emTMDr8Nlwwzy0Ux4nqLJyQ3fDMZ7JRBc3+rdZHvc4bY4/DWr75yW/XuBY6JHVW
	drl6R8Z9e4BeJK/EwiphcxM1g=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDn1Y9NjjJrwwAPOg--.3840S2;
	Tue, 29 Dec 2026 00:29:02 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 4/8] arm64: dts: qcom: y700: enable WiFi, Bluetooth, audio and DisplayPort
Date: Tue, 29 Dec 2026 00:29:01 +0800
Message-ID: <20261228162901.6736-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-12-dts-cover-20261228@163.com>
References: <river-v2-12-dts-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgDn1Y9NjjJrwwAPOg--.3840S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4kuFy3Gr1UAF4DJF4xZwb_yoWrtF1xpF
	y3GFs7K392gF40va1DJr1j9r4rW39YkFWrCrnYkry8Cw1jk34DtFZYyF1SgF1UWFW8J3y3
	XFWagF929F4Dtw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUJ5rUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7A4eImsyjk4MyQAA3C

Enable the QCA6390 WiFi/BT, the ADSP/Q6 audio path (WCD9385, dual
CS35L45) and the USB-C DisplayPort output (4 lanes, HBR3 link
frequencies) for the Lenovo Legion Y700.
Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 .../boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi  | 56 ++++++++++++-------
 1 file changed, 37 insertions(+), 19 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
index b3945bcd4..c23831985 100755
--- a/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250-lenovo-tb9707f.dtsi
@@ -385,10 +385,10 @@ mailbox_region {
 	};
 };
 
-/* Audio DSP bring-up is not complete; keep the remoteproc disabled. */
+/* Audio DSP (QDSP6/ADSP) for WCD9385, CS35L45 and the Q6 audio services. */
 &adsp {
 	firmware-name = "qcom/sm8250/adsp.mbn";
-	status = "disabled";
+	status = "okay";
 };
 
 &apps_rsc {
@@ -847,17 +847,17 @@ &mdss_dsi1_phy {
 	status = "okay";
 };
 
-/* QCA6390 Wi-Fi bring-up is not complete; do not leave PCIe deferred. */
+/* QCA6390 Wi-Fi (ath11k PCIe endpoint). */
 &pcie0 {
 	vdda-supply = <&vreg_l5a_0p88>;
 	vddpe-3v3-supply = <&vddpe_3v3>;
-	status = "disabled";
+	status = "okay";
 };
 
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l5a_0p88>;
 	vdda-pll-supply = <&vreg_l9a_1p2>;
-	status = "disabled";
+	status = "okay";
 };
 
 &pcieport0 {
@@ -916,10 +916,16 @@ PDO_FIXED(9000, 2000, 0)
 			     PDO_FIXED(12000, 1500, 0)>; /* vendor dtbo:458 has 5V/3A+9V/3A+12V/2.25A but that assumes the SMB1396 pump; no pump here, so conservative: 12V at 1.5A = 18W. PDO entries are cell lists: no commas between them. */
 
 		/*
-		 * Do not advertise DisplayPort Alt Mode while mdss_dp is disabled.
-		 * Otherwise TCPM binds typec_displayport even to non-DP partners and
-		 * the probe fails with -EPROTO during every boot.
+		 * DisplayPort Alt Mode declaration (matching qrb5165-rb5.dts).
+		 * Must sit directly under connector (sibling of ports) so TCPM
+		 * registers port0.0 and binds typec_displayport.
 		 */
+		altmodes {
+			displayport {
+				svid = /bits/ 16 <0xff01>;
+				vdo = <0x00001c46>;
+			};
+		};
 
 		ports {
 			#address-cells = <1>;
@@ -1517,6 +1523,9 @@ &txmacro {
 
 &vamacro {
 	status = "okay";
+	/* Vendor fragment@47: va-vdd-micb-supply = S4A, va-dmic-sample-rate = 600000. */
+	vdd-micb-supply = <&vreg_s4a_1p8>;
+	qcom,dmic-sample-rate = <600000>;
 };
 
 &swr1 {
@@ -1756,7 +1765,8 @@ cs35l45_1: speaker@30 {
 		#sound-dai-cells = <1>;
 		reset-gpios = <&tlmm 131 GPIO_ACTIVE_HIGH>;
 		interrupt-parent = <&tlmm>;
-		interrupts = <68 IRQ_TYPE_EDGE_BOTH>;
+		/* Vendor DTBO: <0x44 0x08>, i.e. TLMM 68, level-low. */
+		interrupts = <68 IRQ_TYPE_LEVEL_LOW>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&cs35l45_reset_default &cs35l45_irq_default>;
 		vdd-a-supply = <&vreg_s4a_1p8>;
@@ -1772,7 +1782,7 @@ cs35l45_2: speaker@31 {
 		#sound-dai-cells = <1>;
 		reset-gpios = <&tlmm 131 GPIO_ACTIVE_HIGH>;
 		interrupt-parent = <&tlmm>;
-		interrupts = <68 IRQ_TYPE_EDGE_BOTH>;
+		interrupts = <68 IRQ_TYPE_LEVEL_LOW>;
 		pinctrl-names = "default";
 		pinctrl-0 = <&cs35l45_reset_default &cs35l45_irq_default>;
 		vdd-a-supply = <&vreg_s4a_1p8>;
@@ -2164,18 +2174,26 @@ &sdhc_2 {
  * DisplayPort over USB-C (DP Alt Mode, 2-lane HBR2 + USB 3.0 Pin Assignment D).
  */
 &mdss_dp {
-	/*
-	 * Bring-up: keep the DP controller disabled.  MDSS is a component master
-	 * and waits for the DP component; with the old config it stays in
-	 * EPROBE_DEFER (aux_bridge has no drm_bridge / typec@1500 defers) so the
-	 * DRM card never registers and the panel stays dark.  DP over USB-C can
-	 * be brought back once the typec chain is debugged.
-	 */
-	status = "disabled";
+	status = "okay";
 };
 
 &mdss_dp_out {
-	data-lanes = <0 1>;
+	/*
+	 * The VG2781-4K and similar 4K60 monitors only advertise USB-C DP pin
+	 * assignments C/E (4 lanes).  With 2 lanes HBR2 the link tops out at
+	 * 4K30.  The SM8250 combo PHY and NB7VPQ904M redriver both support the
+	 * four-lane DP-only path; use all four lanes.  This was verified with
+	 * the VG2781-4K (C/E); a D-mode USB3 + 2-lane-DP dock is not verified
+	 * with this max-lane setting (use the 2-lane subsystems9 DTB for that).
+	 */
+	data-lanes = <0 1 2 3>;
+	/*
+	 * Without this property the MSM DP link parser falls back to HBR2
+	 * (5.4 Gbps/lane), limiting 2-lane output to 4K30.  The SM8250 combo
+	 * PHY has HBR3 tables and the connector advertises HBR3; allow the
+	 * full RBR/HBR/HBR2/HBR3 range.  The sink/cable still negotiate down.
+	 */
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 	remote-endpoint = <&usb_1_qmpphy_dp_in>;
 };
 
-- 
2.43.0

