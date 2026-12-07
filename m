Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651604;
	b=ixKqmIvOFGJzTWOaoxRU5shyCvmy/fpzEq1eHCZyxR6YIO/MHWwVrT8NZabJ+++6fsf6
	 ZY49oF2XdAQKll5yCQySrwhzey4M4w52iZ3NmouZMxgvLfRzUa163i0DIID1bZIN29bbo
	 +yUOz9fLwhDFlVDRrEV2ovDvgrzOY1eWbck1+fZaNWjfIUZaS2bvOMQCjiharFNyvyTsg
	 VIjfAvaMP74rMgSurz3t44aGwfyD51YiPOBToxNDJ5e7lUTiSGU8sFhHbOvkf+/75/9t7
	 UGP2GxJ0CyZogMcdlegEJaj3Ay0ckCG/dR1qA+WRF1RnOP98fURAV0QgEbzEmtfqnFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651604;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=vr++P3HFOvoAy/zZNPqgROQqcm8rkDNMv0wS6+0UrAc=;
	b=RRmv/IOtb3TSWCbUFeBCjgM3PyxDZnMDRufLy8MR8oXMq7KtlPd4RchLTHE6hyxPzIim
	 T6SDAU6IsoXzoGoUQZ5sD0NJg4q0Gn7+ocLa9Wr0x69hJYEeUaUXHHq2Yz1toEnDJCEIW
	 T/4TlUNpodggPZoJHAiUlsMxdE80EhsbAjEDTRyk5XPHB6LLMDfZCe43fYwFitsXuFagJ
	 VNV8PoD1uXRFbnax2ZytCPDcqA0xhtHYg+Mj9eq6cl73BHSNrbaOoFsi3QtUXWp3pNWdQ
	 Cn8A6MRqH9Exn8ATEtXhOzfL6xCzilYOBupraQHmaJrVA9foigho8RPyAurg8BvJP+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hKfem4FB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.41
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012041.outbound.protection.outlook.com [52.101.66.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4C6606A330;
	Mon,  7 Dec 2026 13:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4C6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hKfem4FB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T1x31d+jbzGuldRxl7dYACnIgH5eVLr2Y4Uz8NfpMFGaE+m2WhSxPCUI+u5ocJlB5Ce+QtZg3D7K3TANnHi5ufF8T473fEUMUqqT0KcWZ3EBDArWp6fSIGZFfMfCcyUFPY6rtFH3Ybge5edigm3yzBau9SeFU4fHL/j9+BtRhGmKyR8Ut5JvPjqA8CRxltcNCeN1/rfsLHBFB1W9KyG5yBT8O5MdX5tJtdf5nzUWAxw+yj7LvNwGz6DJFVV2v90Ag8Ev7Ks4Eq0OUeWMIgI9a+MfXL9mWysTQCBcjysEo8BAV2PeR7bcYNhnMwV80lN/viBE7c8xp61Rm5ynetwwyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vr++P3HFOvoAy/zZNPqgROQqcm8rkDNMv0wS6+0UrAc=;
 b=Ym2uMRbj5Xc4jUWJ51mmCN62WJWrX0LMrEiEa9OTxS9i41FRmt2TKrxoIKGBEjILZjvcIzSZSJDcxTVT0IGNMVpXWn29+rorwqqwNYlUAr9rM9zYeHKoR40SFnsZA+Hk2nxgM1opW6RV+i4F6zIJrhj3d3J97yG02znkjh7g/um2FX7WTymoxsXB6ta3fiR7RM9yFYuqleKIi0h8dp2Imtv+r8PoVzvrwe2PSkhr7eWmcIS5K5Q/xi6geYgKVtWymEQXfXxMvOlTMitNxcrk8atzrXO7T8Kshtcwg0t64fkeKc7uc7WF1ctpH++X+mp1IGGVqi3veadWZnoZxV6sUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vr++P3HFOvoAy/zZNPqgROQqcm8rkDNMv0wS6+0UrAc=;
 b=hKfem4FB1o90X0zA6+YUKdmGP/y4ocGe/Wnpxe06Hp0jTUsECO8MahI0ObKi3w8kEf3QjYBmUtta2qeIOQA4oDqM2o8osLN5v2zmYUoGKJgp6VDgezkFtIiIzoacOUo08jVhh3M2e4QiVSX4GQBwpDDNXmU1ayJ77Lm6lanmHaldBR5d/ihmAPkhrxyFDwxeBAvyOUMEkBu5s0vNFN+i0iToblOMrXwa9kxXT3VM7bWf8s/lsJA3DjXly0mADsWU4mY8u/1bGAiK+lrE5VJtQkA5hH6CZka3gELZsUGjwm/kSYGthfVS86yKzyUKn70OYvaoqtp3j6rtsWLYYKAlPA==
Received: from AS8PR04CA0081.eurprd04.prod.outlook.com (2603:10a6:20b:313::26)
 by BR0PR10MB813206.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:2c8:5a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:15 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:313:cafe::88) by AS8PR04CA0081.outlook.office365.com
 (2603:10a6:20b:313::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:15 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:19 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:10 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:02 +0100
Subject: [PATCH v9 2/5] arm: dts: st: add bootph properties for STM32MP15
 boards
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
Message-ID: <20261207-upstream_uboot_properties-v9-2-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
In-Reply-To: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Patrick Delaunay <patrick.delaunay@foss.st.com>, Christoph Niedermaier
	<cniedermaier@dh-electronics.com>, Marek Vasut <marex@denx.de>, Marek Vasut
	<marex@nabladev.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<kernel@dh-electronics.com>, Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF2:EE_|BR0PR10MB813206:EE_
X-MS-Office365-Filtering-Correlation-Id: 75611fec-4b4d-4317-352c-08df546970ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	dy1sHEAMgW0MOLeY1WgxMEjhuttxMzFeGATLY6SlBhKoe58wjk21g4DImUPUZP3/EdLk07/nTJWdw6p/395L+QhNR2fRKB2e3GoFEctnKL18lxfm6MIMvqGyljetXyekN3ZyvmzkGcCCMMrl26W39XGNn0bDymKG+LjzuMYacokhYUdNBw/y4OmhHEaAL6iP6z/w7b6iH6bkY+OwSEnRPV0SqJduN/WW6w8+U72Vt6b4fx/2Y2KGOCmtT5lTR2D+sTiAsn4JJIpq2m0Hcq9LF6g/+5xPnvdf+DoT9eZtpuvUJOQtTjRe0Oe0D3PPz4RVJ/PQx+SpUec7+/aBVZWxsoqqPdfj/8kXQw/549sqy9V3DaVICPBSJcnQSJyJcH5tVv4KJD+7An/pmHHiJc2h17zWJkfQGJv4K4uFPjkuU+yncE3SmrgsvApuaSptnqMt5/xgUAAMwCOy9kJG07KCFmXTgUA54nycbyj+ZYYRSeMoh6R+hoFeBNPQbjFMfnHAwvgIZzW9oWbFxd4OhwKst4Wqx6oZKmUjgwqTuZo40kQxEo5BR9d0mOM3ST5rtLelrtUIrJDsXxv6h+UybKXeE5PQzk9pfDyPVvZlJedORP1trfdemCcBB/P3leNaRui8b6PMM7RADjyJ6OgGTo2fVIdHQPe+lYHwlkSfn6KxsqjusDneajAThnzmeWllQ3yx4WR+4D2LnZNJ+i0aMaLHYg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BfLfwCeHxz4KXJlZ/6dNOBjC2YUXY41YoZPAtnKahjiS0wlzYgCvuCS3RWUh6WceNVqxIyFKDOQglQyn2HSp5nhXO0UUZ6t/zzlLiYwZQsmpKljW0XzHhrdnS/lLyn96CQ5jpI8xpSxa+PhdmFgesks+gadxAD+yJAWmRBesJlv8pwX02zZfDKyrc78LJ9N+hCiPq/23LH28tiUjjuOrUEOXW9LhgfU0ntlne7V7TJuxDS3Egti1e4q69l5FQ0kxl9OjaDZoGkoBDZFJ28A1309WZLgGYk2qL1rXLFO5rD3PLh4Bfwt9wQD1b3A25biOkkM6Y7i2wdDYyZiwmMyPJo7lD6F9Lf9L1wEnLy//1e4vkkqEqcPJyhUHCXpgZtUmLSO5OtJ0oPP8VMwG6E1QY5/r5GkMEABGvgcJr8DZh0XKcXPfI0W43fzYxGtdYl/Q
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:15.1986
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 75611fec-4b4d-4317-352c-08df546970ee
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR10MB813206

The bootph-all flag was introduced in dt-schema
(dtschema/schemas/bootph.yaml) to define node usage across
different boot phases.

Mirror the bootph-* phase flags that U-Boot currently sets in its
arch/arm/dts/*-u-boot.dtsi overlays for these boards. This describes
the nodes needed by early boot stages (timer, gpio, syscfg, clock,
uart, ...) in the upstream device tree, so U-Boot no longer needs to
add them in its overlays.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 .../boot/dts/st/stm32mp151a-dhcor-testbench.dts    | 262 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts   | 261 ++++++++++++++++++++
 .../boot/dts/st/stm32mp153c-dhcor-drc-compact.dts  | 262 ++++++++++++++++++++
 .../boot/dts/st/stm32mp157a-dhcor-avenger96.dts    | 266 +++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts      |  53 ++++
 arch/arm/boot/dts/st/stm32mp157a-dk1.dts           | 157 ++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts  | 180 ++++++++++++++
 .../dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts | 177 ++++++++++++++
 ...m32mp157a-microgea-stm32mp1-microdev2.0-of7.dts | 146 +++++++++++
 .../stm32mp157a-microgea-stm32mp1-microdev2.0.dts  | 152 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts    | 261 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts | 261 ++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts      |  53 ++++
 arch/arm/boot/dts/st/stm32mp157c-dk2.dts           | 154 ++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts      |  86 +++++++
 arch/arm/boot/dts/st/stm32mp157c-ed1.dts           | 172 +++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts      | 108 ++++++++-
 arch/arm/boot/dts/st/stm32mp157c-ev1.dts           | 221 +++++++++++++++++
 arch/arm/boot/dts/st/stm32mp157c-odyssey.dts       | 172 +++++++++++++
 19 files changed, 3400 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts b/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
index e0f828ecc2fa..b9e030846de9 100644
--- a/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
+++ b/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
@@ -14,4 +14,266 @@ / {
 	compatible = "dh,stm32mp151a-dhcor-testbench",
 		     "dh,stm32mp151a-dhcor-som",
 		     "st,stm32mp151";
+
+	bootph-all;
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+	regulators {
+		bootph-all;
+	};
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_b {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_c {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_b {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
 };
diff --git a/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts b/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts
index b4e504f026ce..8a07ee8310fd 100644
--- a/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts
+++ b/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts
@@ -18,12 +18,123 @@ / {
 	model = "DH electronics STM32MP153C DHCOM DRC02";
 	compatible = "dh,stm32mp153c-dhcom-drc02", "dh,stm32mp153c-dhcom-som",
 		     "st,stm32mp153";
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &cryp1 {
 	status = "okay";
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
 &m_can1 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
@@ -37,3 +148,153 @@ &m_can2 {
 	pinctrl-1 = <&m_can2_sleep_pins_a>;
 	status = "okay";
 };
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-pre-ram;
+	regulators {
+		bootph-pre-ram;
+	};
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp153c-dhcor-drc-compact.dts b/arch/arm/boot/dts/st/stm32mp153c-dhcor-drc-compact.dts
index c8b9818499ea..3585cefa549f 100644
--- a/arch/arm/boot/dts/st/stm32mp153c-dhcor-drc-compact.dts
+++ b/arch/arm/boot/dts/st/stm32mp153c-dhcor-drc-compact.dts
@@ -20,6 +20,118 @@ / {
 	compatible = "dh,stm32mp153c-dhcor-drc-compact",
 		     "dh,stm32mp153c-dhcor-som",
 		     "st,stm32mp153";
+
+	bootph-all;
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
 };
 
 &m_can1 {
@@ -28,3 +140,153 @@ &m_can1 {
 	pinctrl-1 = <&m_can1_sleep_pins_c>;
 	status = "okay";
 };
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-pre-ram;
+	regulators {
+		bootph-pre-ram;
+	};
+};
+
+&pwr_regulators {
+	bootph-pre-ram;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_b {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_c {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_d {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-dhcor-avenger96.dts b/arch/arm/boot/dts/st/stm32mp157a-dhcor-avenger96.dts
index 275167f26fd9..2938b39e483f 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-dhcor-avenger96.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-dhcor-avenger96.dts
@@ -20,6 +20,118 @@ / {
 	model = "Arrow Electronics STM32MP157A Avenger96 board";
 	compatible = "arrow,stm32mp157a-avenger96", "dh,stm32mp157a-dhcor-som",
 		     "st,stm32mp157";
+
+	bootph-all;
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
 };
 
 &m_can1 {
@@ -35,3 +147,157 @@ &m_can2 {
 	pinctrl-1 = <&m_can2_sleep_pins_a>;
 	status = "disabled";
 };
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-pre-ram;
+	regulators {
+		bootph-pre-ram;
+	};
+};
+
+&pwr_regulators {
+	bootph-pre-ram;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_b {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_c {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_b {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_io {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts b/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts
index 2f4d212de3e9..bb416a4de811 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts
@@ -17,6 +17,10 @@ aliases {
 		watchdog0 = &arm_wdt;
 	};
 
+	clocks {
+		/delete-property/ bootph-all;
+	};
+
 	reserved-memory {
 		optee@de000000 {
 			reg = <0xde000000 0x2000000>;
@@ -42,6 +46,10 @@ &dsi {
 	clocks = <&rcc DSI>, <&scmi_clk CK_SCMI_HSE>, <&rcc DSI_PX>;
 };
 
+&etzpc {
+	/delete-property/ bootph-all;
+};
+
 &gpioz {
 	clocks = <&scmi_clk CK_SCMI_GPIOZ>;
 };
@@ -54,10 +62,19 @@ &hash1 {
 &i2c4 {
 	clocks = <&scmi_clk CK_SCMI_I2C4>;
 	resets = <&scmi_reset RST_SCMI_I2C4>;
+	/delete-property/ bootph-all;
+};
+
+&i2c4_pins_a {
+	/delete-property/ bootph-all;
+	pins {
+		/delete-property/ bootph-all;
+	};
 };
 
 &iwdg2 {
 	clocks = <&rcc IWDG2>, <&scmi_clk CK_SCMI_LSI>;
+	/delete-property/ bootph-all;
 };
 
 &m4_rproc {
@@ -74,6 +91,15 @@ &mdma1 {
 &optee {
 	interrupt-parent = <&intc>;
 	interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_LEVEL_LOW)>;
+	bootph-some-ram;
+};
+
+&pmic {
+	/delete-property/ bootph-all;
+};
+
+&pwr_regulators {
+	/delete-property/ bootph-all;
 };
 
 &rcc {
@@ -94,3 +120,30 @@ &rng1 {
 &rtc {
 	clocks = <&scmi_clk CK_SCMI_RTCAPB>, <&scmi_clk CK_SCMI_RTC>;
 };
+
+&scmi {
+	bootph-some-ram;
+};
+
+&scmi_clk {
+	bootph-some-ram;
+};
+
+&scmi_reset {
+	bootph-some-ram;
+};
+
+&sdmmc1 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-dk1.dts b/arch/arm/boot/dts/st/stm32mp157a-dk1.dts
index 0da3667ab1e0..1b314bc71ce0 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-dk1.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-dk1.dts
@@ -22,4 +22,161 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
 };
diff --git a/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts b/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts
index 60ce4425a7fd..d546ef9e59bf 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-ctouch2.dts
@@ -24,6 +24,118 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
 };
 
 &sdmmc1 {
@@ -35,9 +147,21 @@ &sdmmc1 {
 	pinctrl-2 = <&sdmmc1_b4_sleep_pins_a>;
 	st,neg-edge;
 	vmmc-supply = <&v3v3>;
+	bootph-all;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &uart4 {
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&uart4_pins_a>;
@@ -45,5 +169,61 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&v1v8 {
+	bootph-all;
+};
+
+&v2v8 {
+	bootph-all;
+};
+
+&v3v3 {
+	bootph-all;
+};
+
+&vdd {
+	bootph-all;
+};
+
+&vdd_ddr {
+	bootph-all;
+};
+
+&vdd_sd {
+	bootph-all;
+};
+
+&vdd_usb {
+	bootph-all;
+};
+
+&vdda {
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vref_ddr {
+	bootph-all;
+};
+
+&vtt_ddr {
+	bootph-all;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts b/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts
index f8e404346396..61106278b972 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-icore-stm32mp1-edimm2.2.dts
@@ -42,6 +42,42 @@ panel_out_bridge: endpoint {
 			};
 		};
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &dsi {
@@ -56,6 +92,58 @@ &dsi_out {
 	remote-endpoint = <&bridge_in_dsi>;
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &i2c6 {
 	i2c-scl-falling-time-ns = <20>;
 	i2c-scl-rising-time-ns = <185>;
@@ -91,7 +179,12 @@ bridge_out_panel: endpoint {
 	};
 };
 
+&iwdg2 {
+	bootph-all;
+};
+
 &ltdc {
+	bootph-some-ram;
 	status = "okay";
 
 	port {
@@ -101,6 +194,22 @@ ltdc_out_dsi: endpoint {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
 &sdmmc1 {
 	bus-width = <4>;
 	disable-wp;
@@ -110,9 +219,21 @@ &sdmmc1 {
 	pinctrl-2 = <&sdmmc1_b4_sleep_pins_a>;
 	st,neg-edge;
 	vmmc-supply = <&v3v3>;
+	bootph-all;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &uart4 {
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&uart4_pins_a>;
@@ -120,5 +241,61 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&v1v8 {
+	bootph-all;
+};
+
+&v2v8 {
+	bootph-all;
+};
+
+&v3v3 {
+	bootph-all;
+};
+
+&vdd {
+	bootph-all;
+};
+
+&vdd_ddr {
+	bootph-all;
+};
+
+&vdd_sd {
+	bootph-all;
+};
+
+&vdd_usb {
+	bootph-all;
+};
+
+&vdda {
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vref_ddr {
+	bootph-all;
+};
+
+&vtt_ddr {
+	bootph-all;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0-of7.dts b/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0-of7.dts
index 5116a7785201..b88ebc073e7e 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0-of7.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0-of7.dts
@@ -64,6 +64,94 @@ panel_in: endpoint {
 			};
 		};
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
 };
 
 &i2c2 {
@@ -75,9 +163,14 @@ &i2c2 {
 	status = "okay";
 };
 
+&iwdg2 {
+	bootph-all;
+};
+
 &ltdc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&ltdc_pins>;
+	bootph-some-ram;
 	status = "okay";
 
 	port {
@@ -88,6 +181,7 @@ ltdc_ep0_out: endpoint {
 };
 
 &pinctrl {
+	bootph-all;
 	ltdc_pins: ltdc-0 {
 		pins {
 			pinmux = <STM32_PINMUX('G', 10, AF14)>,	/* LTDC_B2 */
@@ -125,6 +219,18 @@ pins {
 	};
 };
 
+&pinctrl_z {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
 &sdmmc1 {
 	bus-width = <4>;
 	disable-wp;
@@ -134,9 +240,21 @@ &sdmmc1 {
 	pinctrl-2 = <&sdmmc1_b4_sleep_pins_a>;
 	st,neg-edge;
 	vmmc-supply = <&vdd>;
+	bootph-all;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &uart4 {
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&uart4_pins_a>;
@@ -144,9 +262,21 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 /* J31: RS323 */
 &uart8 {
 	pinctrl-names = "default";
@@ -155,3 +285,19 @@ &uart8 {
 	/delete-property/dma-names;
 	status = "okay";
 };
+
+&vdd {
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vddq_ddr {
+	bootph-all;
+};
+
+&vin {
+	bootph-all;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0.dts b/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0.dts
index d949559be020..b24fcbd65fbc 100644
--- a/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0.dts
+++ b/arch/arm/boot/dts/st/stm32mp157a-microgea-stm32mp1-microdev2.0.dts
@@ -25,6 +25,118 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
 };
 
 &sdmmc1 {
@@ -36,9 +148,21 @@ &sdmmc1 {
 	pinctrl-2 = <&sdmmc1_b4_sleep_pins_a>;
 	st,neg-edge;
 	vmmc-supply = <&vdd>;
+	bootph-all;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &uart4 {
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&uart4_pins_a>;
@@ -46,9 +170,21 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 /* J31: RS323 */
 &uart8 {
 	pinctrl-names = "default";
@@ -57,3 +193,19 @@ &uart8 {
 	/delete-property/dma-names;
 	status = "okay";
 };
+
+&vdd {
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vddq_ddr {
+	bootph-all;
+};
+
+&vin {
+	bootph-all;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts b/arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts
index 6dd8216c235e..156a69a6d6d8 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-dhcom-pdk2.dts
@@ -18,15 +18,276 @@ / {
 	model = "DH electronics STM32MP157C DHCOM Premium Developer Kit (2)";
 	compatible = "dh,stm32mp157c-dhcom-pdk2", "dh,stm32mp157c-dhcom-som",
 		     "st,stm32mp157";
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &cryp1 {
 	status = "okay";
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
 &m_can1 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
 	pinctrl-1 = <&m_can1_sleep_pins_a>;
 	status = "okay";
 };
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-pre-ram;
+	regulators {
+		bootph-pre-ram;
+	};
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts b/arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts
index 7067a860aaff..c78007116163 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-dhcom-picoitx.dts
@@ -18,12 +18,123 @@ / {
 	model = "DH electronics STM32MP157C DHCOM PicoITX";
 	compatible = "dh,stm32mp157c-dhcom-picoitx", "dh,stm32mp157c-dhcom-som",
 		     "st,stm32mp157";
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &cryp1 {
 	status = "okay";
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-pre-ram;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
 &m_can1 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
@@ -37,3 +148,153 @@ &m_can2 {
 	pinctrl-1 = <&m_can2_sleep_pins_a>;
 	status = "okay";
 };
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-pre-ram;
+	regulators {
+		bootph-pre-ram;
+	};
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&qspi {
+	bootph-pre-ram;
+};
+
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&reg11 {
+	bootph-pre-ram;
+};
+
+&reg18 {
+	bootph-pre-ram;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
+&usb33 {
+	bootph-pre-ram;
+};
+
+&usbotg_hs {
+	bootph-pre-ram;
+};
+
+&usbotg_hs_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&usbphyc {
+	bootph-pre-ram;
+};
+
+&usbphyc_port0 {
+	bootph-pre-ram;
+};
+
+&usbphyc_port1 {
+	bootph-pre-ram;
+};
+
+&vdd_usb {
+	bootph-pre-ram;
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts b/arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts
index 41ba8a5b756b..ee5078b1e12e 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-dk2-scmi.dts
@@ -17,6 +17,10 @@ aliases {
 		watchdog0 = &arm_wdt;
 	};
 
+	clocks {
+		/delete-property/ bootph-all;
+	};
+
 	reserved-memory {
 		optee@de000000 {
 			reg = <0xde000000 0x2000000>;
@@ -48,6 +52,10 @@ &dsi {
 	clocks = <&rcc DSI>, <&scmi_clk CK_SCMI_HSE>, <&rcc DSI_PX>;
 };
 
+&etzpc {
+	/delete-property/ bootph-all;
+};
+
 &gpioz {
 	clocks = <&scmi_clk CK_SCMI_GPIOZ>;
 };
@@ -60,10 +68,19 @@ &hash1 {
 &i2c4 {
 	clocks = <&scmi_clk CK_SCMI_I2C4>;
 	resets = <&scmi_reset RST_SCMI_I2C4>;
+	/delete-property/ bootph-all;
+};
+
+&i2c4_pins_a {
+	/delete-property/ bootph-all;
+	pins {
+		/delete-property/ bootph-all;
+	};
 };
 
 &iwdg2 {
 	clocks = <&rcc IWDG2>, <&scmi_clk CK_SCMI_LSI>;
+	/delete-property/ bootph-all;
 };
 
 &m4_rproc {
@@ -80,6 +97,15 @@ &mdma1 {
 &optee {
 	interrupt-parent = <&intc>;
 	interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_LEVEL_LOW)>;
+	bootph-some-ram;
+};
+
+&pmic {
+	/delete-property/ bootph-all;
+};
+
+&pwr_regulators {
+	/delete-property/ bootph-all;
 };
 
 &rcc {
@@ -100,3 +126,30 @@ &rng1 {
 &rtc {
 	clocks = <&scmi_clk CK_SCMI_RTCAPB>, <&scmi_clk CK_SCMI_RTC>;
 };
+
+&scmi {
+	bootph-some-ram;
+};
+
+&scmi_clk {
+	bootph-some-ram;
+};
+
+&scmi_reset {
+	bootph-some-ram;
+};
+
+&sdmmc1 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-dk2.dts b/arch/arm/boot/dts/st/stm32mp157c-dk2.dts
index 1ec3b8f2faa9..a9c4b51f3985 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-dk2.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-dk2.dts
@@ -29,6 +29,42 @@ wifi_pwrseq: wifi-pwrseq {
 		compatible = "mmc-pwrseq-simple";
 		reset-gpios = <&gpioh 4 GPIO_ACTIVE_LOW>;
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &cryp1 {
@@ -62,6 +98,58 @@ &dsi_out {
 	remote-endpoint = <&panel_in>;
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &hdp {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&hdp2_gpo &hdp2_pins_a>;
@@ -79,7 +167,23 @@ touchscreen@38 {
 	};
 };
 
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
 &ltdc {
+	bootph-some-ram;
 	status = "okay";
 
 	port {
@@ -93,6 +197,26 @@ ltdc_ep1_out: endpoint@1 {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
 &rtc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rtc_rsvd_pins_a>;
@@ -103,6 +227,21 @@ rtc_lsco_pins_a: rtc-lsco-0 {
 	};
 };
 
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
 /* Wifi */
 &sdmmc2 {
 	pinctrl-names = "default", "opendrain", "sleep";
@@ -127,6 +266,21 @@ brcmf: wifi@1 {
 	};
 };
 
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 /* Bluetooth */
 &usart2 {
 	pinctrl-names = "default", "sleep", "idle";
diff --git a/arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts b/arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts
index 2fad04ed6016..7791c58d677c 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-ed1-scmi.dts
@@ -17,6 +17,10 @@ aliases {
 		watchdog0 = &arm_wdt;
 	};
 
+	clocks {
+		/delete-property/ bootph-all;
+	};
+
 	reserved-memory {
 		optee@fe000000 {
 			reg = <0xfe000000 0x2000000>;
@@ -47,6 +51,10 @@ &dsi {
 	clocks = <&rcc DSI>, <&scmi_clk CK_SCMI_HSE>, <&rcc DSI_PX>;
 };
 
+&etzpc {
+	/delete-property/ bootph-all;
+};
+
 &gpioz {
 	clocks = <&scmi_clk CK_SCMI_GPIOZ>;
 };
@@ -59,10 +67,19 @@ &hash1 {
 &i2c4 {
 	clocks = <&scmi_clk CK_SCMI_I2C4>;
 	resets = <&scmi_reset RST_SCMI_I2C4>;
+	/delete-property/ bootph-all;
+};
+
+&i2c4_pins_a {
+	/delete-property/ bootph-all;
+	pins {
+		/delete-property/ bootph-all;
+	};
 };
 
 &iwdg2 {
 	clocks = <&rcc IWDG2>, <&scmi_clk CK_SCMI_LSI>;
+	/delete-property/ bootph-all;
 };
 
 &m4_rproc {
@@ -79,6 +96,15 @@ &mdma1 {
 &optee {
 	interrupt-parent = <&intc>;
 	interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_LEVEL_LOW)>;
+	bootph-some-ram;
+};
+
+&pmic {
+	/delete-property/ bootph-all;
+};
+
+&pwr_regulators {
+	/delete-property/ bootph-all;
 };
 
 &rcc {
@@ -99,3 +125,63 @@ &rng1 {
 &rtc {
 	clocks = <&scmi_clk CK_SCMI_RTCAPB>, <&scmi_clk CK_SCMI_RTC>;
 };
+
+&scmi {
+	bootph-some-ram;
+};
+
+&scmi_clk {
+	bootph-some-ram;
+};
+
+&scmi_reset {
+	bootph-some-ram;
+};
+
+&sdmmc1 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins {
+		/delete-property/ bootph-pre-ram;
+	};
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-ed1.dts b/arch/arm/boot/dts/st/stm32mp157c-ed1.dts
index 6c7dfbee2952..8636c733c48b 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-ed1.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-ed1.dts
@@ -118,6 +118,18 @@ vin: vin {
 		regulator-max-microvolt = <5000000>;
 		regulator-always-on;
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
 };
 
 &adc {
@@ -146,6 +158,30 @@ channel@6 {
 	};
 };
 
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
 &crc1 {
 	status = "okay";
 };
@@ -171,6 +207,58 @@ &dts {
 	status = "okay";
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &hash1 {
 	status = "okay";
 };
@@ -182,6 +270,7 @@ &i2c4 {
 	i2c-scl-rising-time-ns = <185>;
 	i2c-scl-falling-time-ns = <20>;
 	clock-frequency = <400000>;
+	bootph-all;
 	status = "okay";
 	/* spare dmas for other usage */
 	/delete-property/dmas;
@@ -328,6 +417,13 @@ watchdog {
 	};
 };
 
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
 &ipcc {
 	status = "okay";
 };
@@ -339,9 +435,14 @@ &iwdg1 {
 
 &iwdg2 {
 	timeout-sec = <32>;
+	bootph-all;
 	status = "okay";
 };
 
+&ltdc {
+	bootph-some-ram;
+};
+
 &m4_rproc {
 	memory-region = <&retram>, <&mcuram>, <&mcuram2>, <&vdev0vring0>,
 			<&vdev0vring1>, <&vdev0buffer>;
@@ -354,9 +455,26 @@ &m4_rproc {
 	status = "okay";
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+};
+
 &pwr_regulators {
 	vdd-supply = <&vdd>;
 	vdd_3v3_usbfs-supply = <&vdd_usb>;
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
 };
 
 &rng1 {
@@ -384,9 +502,32 @@ &sdmmc1 {
 	sd-uhs-sdr25;
 	sd-uhs-sdr50;
 	sd-uhs-ddr50;
+	bootph-pre-ram;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
 &sdmmc2 {
 	pinctrl-names = "default", "opendrain", "sleep";
 	pinctrl-0 = <&sdmmc2_b4_pins_a &sdmmc2_d47_pins_a>;
@@ -400,9 +541,28 @@ &sdmmc2 {
 	vmmc-supply = <&v3v3>;
 	vqmmc-supply = <&vdd>;
 	mmc-ddr-3_3v;
+	bootph-pre-ram;
 	status = "okay";
 };
 
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
 &timers6 {
 	status = "okay";
 	/* spare dmas for other usage */
@@ -420,9 +580,21 @@ &uart4 {
 	pinctrl-2 = <&uart4_idle_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &usbotg_hs {
 	vbus-supply = <&vbus_otg>;
 };
diff --git a/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts b/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts
index d14506e9b6f0..673dcee400d2 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts
@@ -17,6 +17,10 @@ aliases {
 		watchdog0 = &arm_wdt;
 	};
 
+	clocks {
+		/delete-property/ bootph-all;
+	};
+
 	reserved-memory {
 		optee@fe000000 {
 			reg = <0xfe000000 0x2000000>;
@@ -48,6 +52,10 @@ &dsi {
 	clocks = <&rcc DSI>, <&scmi_clk CK_SCMI_HSE>, <&rcc DSI_PX>;
 };
 
+&etzpc {
+	/delete-property/ bootph-all;
+};
+
 &gpioz {
 	clocks = <&scmi_clk CK_SCMI_GPIOZ>;
 };
@@ -60,14 +68,19 @@ &hash1 {
 &i2c4 {
 	clocks = <&scmi_clk CK_SCMI_I2C4>;
 	resets = <&scmi_reset RST_SCMI_I2C4>;
+	/delete-property/ bootph-all;
 };
 
-&iwdg2 {
-	clocks = <&rcc IWDG2>, <&scmi_clk CK_SCMI_LSI>;
+&i2c4_pins_a {
+	/delete-property/ bootph-all;
+	pins {
+		/delete-property/ bootph-all;
+	};
 };
 
-&m_can1 {
-	clocks = <&scmi_clk CK_SCMI_HSE>, <&rcc FDCAN_K>;
+&iwdg2 {
+	clocks = <&rcc IWDG2>, <&scmi_clk CK_SCMI_LSI>;
+	/delete-property/ bootph-all;
 };
 
 &m4_rproc {
@@ -77,6 +90,10 @@ &m4_rproc {
 	reset-names = "mcu_rst", "hold_boot";
 };
 
+&m_can1 {
+	clocks = <&scmi_clk CK_SCMI_HSE>, <&rcc FDCAN_K>;
+};
+
 &mdma1 {
 	resets = <&scmi_reset RST_SCMI_MDMA>;
 };
@@ -84,6 +101,29 @@ &mdma1 {
 &optee {
 	interrupt-parent = <&intc>;
 	interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(2) | IRQ_TYPE_LEVEL_LOW)>;
+	bootph-some-ram;
+};
+
+&pmic {
+	/delete-property/ bootph-all;
+};
+
+&pwr_regulators {
+	/delete-property/ bootph-all;
+};
+
+&qspi_cs1_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&qspi_cs2_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins {
+		/delete-property/ bootph-pre-ram;
+	};
 };
 
 &rcc {
@@ -104,3 +144,63 @@ &rng1 {
 &rtc {
 	clocks = <&scmi_clk CK_SCMI_RTCAPB>, <&scmi_clk CK_SCMI_RTC>;
 };
+
+&scmi {
+	bootph-some-ram;
+};
+
+&scmi_clk {
+	bootph-some-ram;
+};
+
+&scmi_reset {
+	bootph-some-ram;
+};
+
+&sdmmc1 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	/delete-property/ bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins1 {
+		/delete-property/ bootph-pre-ram;
+	};
+
+	pins2 {
+		/delete-property/ bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	/delete-property/ bootph-pre-ram;
+	pins {
+		/delete-property/ bootph-pre-ram;
+	};
+};
diff --git a/arch/arm/boot/dts/st/stm32mp157c-ev1.dts b/arch/arm/boot/dts/st/stm32mp157c-ev1.dts
index beba90ab1a2a..45b8f59ec6d9 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-ev1.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-ev1.dts
@@ -24,6 +24,7 @@ chosen {
 	};
 
 	clocks {
+		bootph-all;
 		clk_ext_camera: clk-ext-camera {
 			#clock-cells = <0>;
 			compatible = "fixed-clock";
@@ -73,6 +74,18 @@ panel_backlight: panel-backlight {
 		default-on;
 		status = "okay";
 	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
 };
 
 &cec {
@@ -81,6 +94,26 @@ &cec {
 	status = "okay";
 };
 
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
+};
+
 &cs_cti_cpu0 {
 	status = "okay";
 };
@@ -195,6 +228,10 @@ phy0: ethernet-phy@0 {
 	};
 };
 
+&etzpc {
+	bootph-all;
+};
+
 &fmc {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&fmc_pins_a>;
@@ -213,6 +250,54 @@ nand@0 {
 	};
 };
 
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &i2c2 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c2_pins_a>;
@@ -271,6 +356,17 @@ joystick_pins: joystick-pins {
 	};
 };
 
+&i2c4 {
+	bootph-all;
+};
+
+&i2c4_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
 &i2c5 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c5_pins_a>;
@@ -282,7 +378,12 @@ &i2c5 {
 	status = "okay";
 };
 
+&iwdg2 {
+	bootph-all;
+};
+
 &ltdc {
+	bootph-some-ram;
 	status = "okay";
 
 	port {
@@ -299,6 +400,22 @@ &m_can1 {
 	status = "okay";
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
 &qspi {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&qspi_clk_pins_a
@@ -314,6 +431,7 @@ &qspi_bk2_sleep_pins_a
 	reg = <0x58003000 0x1000>, <0x70000000 0x4000000>;
 	#address-cells = <1>;
 	#size-cells = <0>;
+	bootph-pre-ram;
 	status = "okay";
 
 	flash0: flash@0 {
@@ -323,6 +441,7 @@ flash0: flash@0 {
 		spi-max-frequency = <108000000>;
 		#address-cells = <1>;
 		#size-cells = <1>;
+		bootph-pre-ram;
 	};
 
 	flash1: flash@1 {
@@ -335,6 +454,93 @@ flash1: flash@1 {
 	};
 };
 
+&qspi_bk1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_bk2_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&qspi_cs2_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
+&sdmmc1 {
+	bootph-pre-ram;
+};
+
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc1_dir_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_a {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
 &sdmmc3 {
 	pinctrl-names = "default", "opendrain", "sleep";
 	pinctrl-0 = <&sdmmc3_b4_pins_a>;
@@ -416,6 +622,21 @@ timer@b {
 	};
 };
 
+&uart4 {
+	bootph-all;
+};
+
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
+
 &usart3 {
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&usart3_pins_b>;
diff --git a/arch/arm/boot/dts/st/stm32mp157c-odyssey.dts b/arch/arm/boot/dts/st/stm32mp157c-odyssey.dts
index a8b3f7a54703..759a8bb1919e 100644
--- a/arch/arm/boot/dts/st/stm32mp157c-odyssey.dts
+++ b/arch/arm/boot/dts/st/stm32mp157c-odyssey.dts
@@ -20,6 +20,42 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	clocks {
+		bootph-all;
+	};
+
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+};
+
+&bsec {
+	bootph-all;
+};
+
+&clk_csi {
+	bootph-all;
+};
+
+&clk_hse {
+	bootph-all;
+};
+
+&clk_hsi {
+	bootph-all;
+};
+
+&clk_lse {
+	bootph-all;
+};
+
+&clk_lsi {
+	bootph-all;
 };
 
 &dcmi {
@@ -54,6 +90,58 @@ phy0: ethernet-phy@7 { /* KSZ9031RN */
 	};
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&gpioa {
+	bootph-all;
+};
+
+&gpiob {
+	bootph-all;
+};
+
+&gpioc {
+	bootph-all;
+};
+
+&gpiod {
+	bootph-all;
+};
+
+&gpioe {
+	bootph-all;
+};
+
+&gpiof {
+	bootph-all;
+};
+
+&gpiog {
+	bootph-all;
+};
+
+&gpioh {
+	bootph-all;
+};
+
+&gpioi {
+	bootph-all;
+};
+
+&gpioj {
+	bootph-all;
+};
+
+&gpiok {
+	bootph-all;
+};
+
+&gpioz {
+	bootph-all;
+};
+
 &i2c1 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c1_pins_a>;
@@ -65,6 +153,45 @@ &i2c1 {
 	/delete-property/dma-names;
 };
 
+&i2c2 {
+	bootph-all;
+};
+
+&i2c2_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&iwdg2 {
+	bootph-all;
+};
+
+&ltdc {
+	bootph-some-ram;
+};
+
+&pinctrl {
+	bootph-all;
+};
+
+&pinctrl_z {
+	bootph-all;
+};
+
+&pmic {
+	bootph-all;
+};
+
+&pwr_regulators {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
 &sdmmc1 {
 	pinctrl-names = "default", "opendrain", "sleep";
 	pinctrl-0 = <&sdmmc1_b4_pins_a>;
@@ -75,14 +202,59 @@ &sdmmc1 {
 	st,neg-edge;
 	bus-width = <4>;
 	vmmc-supply = <&v3v3>;
+	bootph-pre-ram;
 	status = "okay";
 };
 
+&sdmmc1_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2 {
+	bootph-pre-ram;
+};
+
+&sdmmc2_b4_pins_a {
+	bootph-pre-ram;
+	pins1 {
+		bootph-pre-ram;
+	};
+
+	pins2 {
+		bootph-pre-ram;
+	};
+};
+
+&sdmmc2_d47_pins_d {
+	bootph-pre-ram;
+	pins {
+		bootph-pre-ram;
+	};
+};
+
 &uart4 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart4_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&uart4_pins_a {
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};

-- 
2.43.0

