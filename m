Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733333;
	b=IjZ4Up2DxpVlq4R8yHux2AdRQLfJPJ+o4BfBnHtpnXt9HZvJ+yKUHpKZhv+7GPZRnNi7
	 cqPaUPDBZprtg9u+Tuf20uFtDz4oLRxjiXb7N27lmrueLcJRTvGg9H9FSZWifE75LYgR0
	 cECJeTbEamBr87uFNxUsyX15rDSRTV/XERMFldmTcwdy6Q46tOKwEvMwj9Lc+lQJ2LUjb
	 J2l8GxdIdXgvPsKmplmjjNuiICGSGGTtB1TrvCbrk/h/o56quaKtdqpBgp6mN5M5m2Pmu
	 b/gJM6xj9PIS/B616Xw4ARsAYgMEosBfvmVwCNELHNyG9GeoMA2nkhs/H5H35TS+oUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733333;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=d6Rhtw/S6ea/xRx3zJ/1+HhUf2RH/MfsH6hDmpDoBO8=;
	b=AWEW/JNyc3tzXSXeJSouxi6eHBFJlzqqWFLtrcUcZ0yJVBognQyIgFVADcs40lW8mXP3
	 vh++MVIdWICpGfhfAgF/MTqS31VYhcRFgJc2vCP+zpa+r+O0Qdp3EWeOlwG4TsDxbHY7B
	 2fKZrfSywt4H4bKims1KFVa2rfl8pupsMIwnInq40FWwZTz6N2obn3NzwXKuxhObV2wZg
	 jffxEdx1FkswlKUThLGaOT1bhSZyfEc1pLrQfsNrr/cNgUHmM/L/i4n33JDaZF+wL04ln
	 1ZAEOf3JDbW/uNl0OkdC6PFzUcUtWIAzQB3UFxU5/TFIsntp9Zz6oYtwRwOUstC2/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=CTeWd48u;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1AD606A33B;
	Tue,  8 Dec 2026 12:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B1AD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=CTeWd48u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=d6Rhtw/S6ea/xRx3zJ/1+HhUf2RH/MfsH6hDmpDoBO8=; b=CTeWd48unuwigeuh7I8YLfi8vM
	LF+7X2ymQxVIiSXVQGfMieiqPyVNsMOe4ZCpoKPNJVdmfokaGw2fCnaNAunIuMkEZjI+PD3yO6XHi
	qeRZbWdugJ9f6TgA0GEM8FCD51L0FAUpa7hJndyEa/2eaZvzqJ89JUsM3hbwbtwnan6nOg9WutALJ
	iI6CG3h4FWk46s6gdWhpl+6nidOOLGm87wJRRsseKzAMopVwv5d2LpI+MOTlczGYnTuq8VIba2VR/
	t086J8FgUvUJ+SPuC4vXiP06srknj3HVd4dea3Ja665zNRQqjOmqdiHYuA99obybmUKYGmSonnWLX
	2mkoNJ9Q==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:46796 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xauPs-0000000H8YP-3x3F;
	Tue, 08 Dec 2026 13:35:30 +0100
From: Andrej Picej <andrej.picej@norik.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Andrej Picej <andrej.picej@norik.com>
Subject: [PATCH v2] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Tue,  8 Dec 2026 13:35:14 +0100
Message-Id: <20261208123514.1960035-1-andrej.picej@norik.com>
X-Mailer: git-send-email 2.34.1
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cp2.siel.si
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - norik.com
X-Get-Message-Sender-Via: cp2.siel.si: authenticated_id: andrej.picej@norik.com
X-Authenticated-Sender: cp2.siel.si: andrej.picej@norik.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 

Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
mmc_sdio_suspend() warns and the card stops responding (-110).

Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on in suspend.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
Changes in v2:
- Also keep NVCC_SD1 (reg_nvcc_sd1) on in suspend, it supplies the usdhc1
  pins and WL_REG_ON of the powered card (Sashiko review)
- Link to v1: https://lore.kernel.org/all/20261203130049.2041041-1-andrej.picej@norik.com/
---

 .../boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts      | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..c010585862a7 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -218,6 +218,13 @@ &pcie_phy {
 	status = "okay";
 };
 
+&reg_nvcc_sd1 {
+	regulator-state-mem {
+		/delete-property/ regulator-off-in-suspend;
+		regulator-on-in-suspend;
+	};
+};
+
 /* RTC */
 &rv3028 {
 	interrupt-parent = <&gpio1>;
@@ -304,6 +311,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1

