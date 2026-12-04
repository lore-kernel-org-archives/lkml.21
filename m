Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402336;
	b=d2GShlHQG7B5ErOkw8FqIRAhcaZRQKiYa6oPwuGAyCx58bddkzHESsNzBXHuGZzjcFcs
	 wrKusrRJBLdiV9A1xr7ahuaKDijRbBPOVnkJbLMKMxrLwxkoh6UPLGu6ONk9YRltjdF+1
	 VdHgfpV+c1n8OzWtfmIM6bgueyhc8EmbQ6a7pPxzTln9QVSrHpzhUjOc46HsJiyGXC4ly
	 Hl9iN/qOpjq+GZq6zVbd6/JN5isqQDbPIZaj9KG3MlcBnLL+kMLDHpdeWqpy/FChgF3Bj
	 uMDsRVeRbsDQ5HwkKkNw8Q6MEIqoNr1I/Z7d3cGIQWZtY8kH5RV5LNGs8NMjCR54KfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402336;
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
	bh=cKd5J5SlSbbSQAnAavIuNgB3jE/EvYxbztWJZkKAt+k=;
	b=IA2sXAI+12Pq3+2NQaDj8Yk+nGH4jqx3Mskg69UJkAUVJsG8hqS3ECwDuqH3wh9OzF+Q
	 C5xp2vK6ElrhchTnLIaqfep9ADkHkD1PvZTlJB69eDMedPkZ522ytjnX8ow+1FVvNW0mg
	 oTijPpFqJHVOITjmmCBkJHg9C5oplm87/5b2n6GZEUMWfaEcf5jVtcduf19PguC0YOlxg
	 oX5Jwi6Qd8aGcByVddxYIACwCX8fQD5UU/lhFAivNqk7ahPiySqI+/wb5v9YGH5CiPAlh
	 9MeW4kPtn0MaM7UCp1Z2wUZVTRmsLKU4RqHy9/PyQot6E3qzm4D+/It71tTdjgrs0LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NWSBs3Oh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.26
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013026.outbound.protection.outlook.com [40.107.162.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF6D606A6A2;
	Fri,  4 Dec 2026 16:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF6D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NWSBs3Oh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v2vOzxq/QzcDOAfDzS+7qZInmIMbfdhiAVdjxQzwprJeTtFSvWForYRKfo5UnltD9QhwZDAvyql+I2pcDnferY9wexgpwzCzaKZYadGnVJcPYCAicpmRG085FvjQc8OAVR03nkIdxJEzkKSHDFuS3xNnbrBE0TiaKI0VfeuoN+1cbM2Tuxnpsaf5mbON/LwYvhiJ8YZAw4a+91wttW5ScM9pGH2+a6GuIb3lE7ENxYFTQtwua2u8TSn5HIszT+VrOvz7Gu0O2vWLJwxsnSBXDFEZ/2Jh4qG0vH9Whs270kQTIuIK6elVwVR8TzSC1rpIY8HBZl6FcQTX8ASgafvhoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cKd5J5SlSbbSQAnAavIuNgB3jE/EvYxbztWJZkKAt+k=;
 b=VU01tmLKigT80R1jOgLvRrxo69TVuuHZIohc+97lAkYlc1RlQJdSxy7dY1rPBcG1sjH5lzn+UsKt8kOrWrI3fDsOEpgsG1cqF1//Tap/epGzCeHcaRIHwf04DFOWKT0Tk1OBCwUGT2ydvNS9NMpwFv13rVC2MZ0p+JCoZZQwMPchoY7ykdqHj1NVt+JjJtABA6BJiXPGAc4l5hynN2CZtfESr9S42VM6GoruGOEC2H6/u254RfqWLBDABApK4WQuYuurX7zntETL0zLnNV5FgELMe6CxDf+3v1GGkynGnQdKUcONrQ7m0VtdIQVT7SIxO0qPzpHRSCDDRudpoET1gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cKd5J5SlSbbSQAnAavIuNgB3jE/EvYxbztWJZkKAt+k=;
 b=NWSBs3Oh4o4jWRRC/YJYb4UJrEoktaF4cPv0PFHBZAjucov8YXXqoIKI+sGFRBaFevcS3c3ueeCJvUwIRQalNxrXuWGBS4Ig9sc62Lpr512wWQRO54tn9FkdG67EfjateaqbqYhrhUP27HFpzoFrhELwIYeMpqdNSAwGReOa+jDy97LcxHLEjsx9Tep4IdESwLju6C+K4YPHfdWy+Jv2gBoVT+hBrgT49MHGiDjO20WfX+sa8HE+gpd1Fchh+HXLli6IK8K6djqelPI14NqSl+cWp5s0FF5jwwhTZshOujDEXhzszOjqq2SKHo76avLaM5EH3z2BDeb/CjZAifxA2Q==
Received: from DU6P191CA0046.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::20)
 by PAWPR10MB7847.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:364::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 16:38:51 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::58) by DU6P191CA0046.outlook.office365.com
 (2603:10a6:10:53f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:38:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:38:51 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:40:11 +0100
Received: from localhost (10.252.10.163) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:38:50 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 4 Dec 2026 17:38:31 +0100
Subject: [PATCH v8 4/5] arm64: dts: st: add bootph properties for STM32MP23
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
Message-ID: <20261204-upstream_uboot_properties-v8-4-d6d1e68661cc@foss.st.com>
References: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
In-Reply-To: <20261204-upstream_uboot_properties-v8-0-d6d1e68661cc@foss.st.com>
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
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|PAWPR10MB7847:EE_
X-MS-Office365-Filtering-Correlation-Id: 875aeac5-7764-42c1-9163-08df52251443
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|7416014|23010399003|11063799006|18002099003|22082099003|3023799007|261022075727099003|261021123027099003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	CqYAjx1bnQ4BLKtvHogsy0p1NYyljSpnKT90lC8dIv4nUeqXcYrmImiXtTVo9OmnLWL9AyoK2jKetYATsam57UT77PVkpxEh8iWIjQVoHNF18AJOW5NVydwYel8aip/yzPmA8YBfglSNm7j+qtWxbl507cxVvjJISWsYpFjc7HRw1DNsYFTSP3J3IAcbA7rIZ3MZaHvIQLnSDfVm7NZeYLkojvYBRDJLuxgL9qvIUvXgVcUSfd/5iZsCdKRSSt7056mHQ+2Jz4I3y3/hdfiM4QAwZlJI8f6rrNZsgXaoU8VmqIBCPclMUUjz5oXXZW/V7pC1iNNF9ZP0oh3F1MQgxW/+pJI0oqxQmR/ZIOF6FPvnTWkF0Zvxcj/KiEi95DwfB1tKPtVfCkKVfkpgKd/pmZizlpgOCWzlxIHf4wmLesIGg5dIOaIDLFqtYQ/2NUsjbeXwa/+k9SSxnqKienwMDILcMjYMqIleJCv0KcGzO9XRU7AuNaSTLCPebxlJUB+5+om7SJMXsUQQgAl75fM9+a98tneaNzVx171feioXsgw5PAMcg2kPLlWDYRad4pvjoK6PArrxHrF7JBl+22vV5zuQHHk2hTiWXv9opyJ7DpgD41bqZMLnRdY7lvQ8QSGWA8jBx2oDZt88Or+tSIFzyyRbD/sYJekh8/Dao1JFXRWlwpH48XvKWx08HEFwtakE65EtLxlUVwrqN0uOAvub/g==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(7416014)(23010399003)(11063799006)(18002099003)(22082099003)(3023799007)(261022075727099003)(261021123027099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LMxRJRuz7YKN0k7xUITtjZe4qVc/04bAeNjxDNNW+Ul8ZLHZ6YVQFurBuU0tcSNbJVeYGPmdNCMt6ywug1eegXns3VrydWa6N1X1Vfgxb3fFIfWf262opvXhqUYviu6o2Qs72ZpSMJAwYu7pEfgQrxKoyPJ1KR8j+3YInDAqBzOfxIOkdBiGKJ5SqPalgmib+LwPVaAQ8U8qM27r0T/Tb0MVVj4I9Nq8FfjM272W3kQ2O/EnDgtDmJvGg7aTCJzYZCFb+idkZbxX17t2L6nxKYyMJN1aVniAgHQsrA3hALtAOUkv8y7UzKpjoIwQBh6BXFaZwDMH8/T/yb1QB3vGb3EBXC3+C4ygSe8GFv3dVLxAEVBSUv373cGnEEqDjEefvn+N8EruySnDdCEaTIKyxLZxxKksM/0Wsul05OdU6twZvHq4i2O3SZMBwPII5Fvk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:38:51.6039
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 875aeac5-7764-42c1-9163-08df52251443
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB7847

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
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts | 92 +++++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
index 1f9dfa390f19..cc575246b88b 100644
--- a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
@@ -37,6 +37,16 @@ clk_ext_camera: clk-ext-camera {
 		};
 	};
 
+	firmware {
+		optee {
+			bootph-all;
+		};
+
+		scmi {
+			bootph-all;
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 
@@ -130,6 +140,10 @@ panel_lvds_backlight: backlight {
 		status = "okay";
 	};
 
+	psci {
+		bootph-all;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -141,6 +155,10 @@ fw@80000000 {
 			no-map;
 		};
 	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &arm_wdt {
@@ -148,6 +166,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &csi {
 	vdd-supply =  <&scmi_vddcore>;
 	vdda18-supply = <&scmi_v1v8>;
@@ -206,8 +228,13 @@ phy1_eth1: ethernet-phy@1 {
 	};
 };
 
+&gpioa {
+	bootph-all;
+};
+
 &gpiob {
 	/* Enable the IMX335 power line */
+	bootph-all;
 	imx335-en-hog {
 		gpio-hog;
 		gpios = <11 GPIO_ACTIVE_HIGH>;
@@ -216,6 +243,38 @@ imx335-en-hog {
 	};
 };
 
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
+&gpioz {
+	bootph-all;
+};
+
 &i2c2 {
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&i2c2_pins_b>;
@@ -277,6 +336,7 @@ &iwdg2 {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -307,6 +367,22 @@ lvds_out0: endpoint {
 	};
 };
 
+&pinctrl {
+	bootph-all;
+};
+
+&rcc {
+	bootph-all;
+};
+
+&rifsc {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vddio1: regulator@0 {
 		regulator-min-microvolt = <1800000>;
@@ -360,6 +436,10 @@ &sdmmc1 {
 	status = "okay";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart2_pins_a>;
@@ -367,5 +447,17 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&usart2_pins_a {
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

