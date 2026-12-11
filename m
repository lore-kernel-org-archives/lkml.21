Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.19.12.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969352;
	b=EbvdhLC9fkbEHG1MLoZgLPI/yM1tVbQdgeHDc4S8VEOMVRreVPZhwvG7ML1cDZTQUkve
	 topcppEqxed0W6hIZb0deLTJkRWwv3g3z3PYp1z1FJoADgTuXfkLtka/m4o1CK77bXbxc
	 yB69B+foaF7r4NJpBW9cepKIFqz1RL9VprGzQxABDFkokvvjQ5l9WwTCpwLRxm2llNGYB
	 euL5rEuwkyzCvtv1AASN7iiBck9NlkB3mq+zQys5kVaZqyq5WBQrRA0ywa33m4bCUJLGs
	 dpg77ASEifmU60gfR5DxvX+1k1u9Mu443EzCEosAWnGmg2kEzi7Dn9tKy6HOBez7iUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969352;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=;
	b=UtGi1X+bA/61TY7nL6LZZXalMh2mmZzr9FqXJ+dcOqUtlUctW4UTuj4FGw1pFn905scy
	 5HjHd5W4FoscrMlkzuWaiAM0iCkwCUkhEY0FDwU27ONMYoBskN/YT6R5JQ0vETbMzc5/N
	 exsCQnh564YReJQAPscnivnI3H53ngy0Pr3JwcMTFR7y4TbD4gdKzErW0f175EZEE2+XR
	 zHHoRLJulAaEhmkjuZJQRlebOLO+/xx9tGCX+VHGuPwe3nSkWfvGVRJZKiA+FNVnQIffW
	 6Ym+oxp4Uox5Q1zE+/jMkb/YJPBtrHWhV6Lu7KcRcjFJ32ZKGc6ENkBHdXOBA7Pso3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=norik.com;
	spf=pass smtp.mailfrom=norik.com;
	dkim=pass header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=FXy0eHXm;
	arc=none smtp.remote-ip=46.19.12.180
Received: from cp2.siel.si (cp2.siel.si [46.19.12.180])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4909606A31A;
	Fri, 11 Dec 2026 06:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4909606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=norik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=norik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=norik.com header.i=@norik.com header.a=rsa-sha256 header.s=default header.b=FXy0eHXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=norik.com;
	s=default; h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=aR9lg0zdlytMNRoqR1jae+vu0Ubzy5fEq8GcUfOtD20=; b=FXy0eHXmudZg4LsFqYM7YUatc/
	XHioCjzbaWf2N9MO+VApOvxPpAUuYwFtb/7uxrEMJhVM2uyl+W/750gR9DdaccvZJY6Py1BnXJsyC
	78yBSFnJV0ry+aXEOyeLLZI0bwHi9WjEfyBpcBF6VqUygpPVIdnV2Mrgr+aVNxiaNGC986Iv7tigi
	AnBEU5HResMEoT1g5iJJz3lj2sBr229KoiG5ukZcAWtbKq/JBuhYa23sbxbk9pc1aOA/8KTIBrSFP
	eOlXcnfrDOmkBtsQFKBCuxH0WP5qrp7yAOuMCBRTVjwGDkbRQR+exyMNpaI6Lk+8OR1tqbjZMSXkN
	ryFxa/LQ==;
Received: from 89-212-21-243.static.t-2.net ([89.212.21.243]:38256 helo=and-HP-Z4..)
	by cp2.siel.si with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <andrej.picej@norik.com>)
	id 1xbtob-00000002eih-2Z03;
	Fri, 11 Dec 2026 07:09:09 +0100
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
Subject: [PATCH v3] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Fri, 11 Dec 2026 07:08:57 +0100
Message-Id: <20261211060857.3998466-1-andrej.picej@norik.com>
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
NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on at 3.3 V in
suspend.

Signed-off-by: Andrej Picej <andrej.picej@norik.com>
---
Changes in v3:
- Set the NVCC_SD1 suspend voltage to 3.3 V, so that LDO1_STBY_VOLT is
  programmed and does not depend on the PMIC OTP default (Sashiko review)
- Link to v2: https://lore.kernel.org/all/20261208123514.1960035-1-andrej.picej@norik.com/

Changes in v2:
- Also keep NVCC_SD1 (reg_nvcc_sd1) on in suspend, it supplies the usdhc1
  pins and WL_REG_ON of the powered card (Sashiko review)
- Link to v1: https://lore.kernel.org/all/20261203130049.2041041-1-andrej.picej@norik.com/
---

 .../boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts   | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
index 6043e7d16306..efbe7a309616 100644
--- a/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8mm-phyboard-polis-rdk.dts
@@ -218,6 +218,15 @@ &pcie_phy {
 	status = "okay";
 };
 
+&reg_nvcc_sd1 {
+	regulator-state-mem {
+		/delete-property/ regulator-off-in-suspend;
+		regulator-on-in-suspend;
+		regulator-suspend-max-microvolt = <3300000>;
+		regulator-suspend-min-microvolt = <3300000>;
+	};
+};
+
 /* RTC */
 &rv3028 {
 	interrupt-parent = <&gpio1>;
@@ -304,6 +313,7 @@ &usdhc1 {
 	assigned-clocks = <&clk IMX8MM_CLK_USDHC1>;
 	assigned-clock-rates = <200000000>;
 	bus-width = <4>;
+	keep-power-in-suspend;
 	mmc-pwrseq = <&usdhc1_pwrseq>;
 	non-removable;
 	no-1-8-v;
-- 
2.34.1

