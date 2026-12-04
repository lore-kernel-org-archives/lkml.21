Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796402342;
	b=OhozWfZO6LFQV0+PfImAMyBJkSO0tiivdoexP0H+o+cSAf1ob/AGog8tFNROHKNbga5s
	 01pfa+RNeEQ0v2bAa55tWe0GKeM82+KUNQXDDp7ffd73Vglyn+WpBm1JssueCIxp8vVjB
	 zrMxph2di2UH7PcxWUT9114tSF45H+QVGsNIfYUNXv15dAP6TR6XudP56qNZ3LY5fIQCR
	 6e3m32t7znx9NnsoQAc9alpi/liapm2gpAaJJzO3iwWT1mv3hFHmvvx6VDewgszinOJcE
	 qwQ+Dv7UkiXDYc/vjcWA77ZdByDGq4JhwTFlBSyN9WtksEL3Lc6Sy+ZJREWJjHgCO8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402342;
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
	bh=Zp1ZoC3CJqfhDAFZJgrh35fBmTyg9iiZPg7z9xKqGh8=;
	b=l1fzDAEXBkHaVqpSpuq5bo3M5UmMwyTz74XOsZbovmlWkk1clsY64WoVnTl4km82/aZI
	 rly2FkmO2xpGqbnFP+SnntLIuMvFDhiDpWORUB7Kh/3dgLY1T8FEzvdh/Ec+/Uwb98qiY
	 Cj24JglMxeajRqSMFWkc0sRUnec7Ek5nlcINulmEekthB9loG1LTVtxrlHgQEFVMwEe48
	 KrR6NCHzIkhtukBe0iomJHebOa3cce6i+i8lPi+64daGkRGCbEAImbio2O+krAIhIpn6n
	 HixjYvyJg3SAn8NwlxzpdExAbcCw7ANotGl4A1a129olZJJHaIbb9h2npSquiO42dOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fXh7KLaN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013065.outbound.protection.outlook.com [52.101.83.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845A3606A6BD;
	Fri,  4 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845A3606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=fXh7KLaN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WUH5lSG0EmOcPfEI3/8GGhsTRQKg8kmey9V9sKJvKS926HDZ4/kCO97mw+aEpKz9hnqteMFSS+W7FN4DkLeak5PjmaGznXz3Uajuw0l2Sq30owF6Y2EnKGz0kV291Nn1T0T6gorHmqdf+M4PLKTrqKoVokmk23dMbakJZRVDHi4aKkMz7tG2dIikZX0m9ifIvWPbxFonGkmCxRLQNR5yw8J6otL+oGWM1hp395E3HDpHszkF53kDt1/+jICLm5Gpq1pZlqFytIK4pmtsoLVNpVdMY2FLuKNuGqgv5h0sd/cU7kBieT7SIiAY2YsxrsW0sSz6pFq9/QGKFCjXAq+gQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zp1ZoC3CJqfhDAFZJgrh35fBmTyg9iiZPg7z9xKqGh8=;
 b=r/z9qL6p3tcz1wFtlFXyT6L9V3BEiAucV0wP8EBLgSCQj32pUHAF9WHIsp/Chf/I7VUiCUXshe2af3xh1rsW4NlGH/+jUWN4plDJmirNSyDzg2LP6tZA1lOZmu9VmHJmoI7eCF+CG2fxA6FFmKYQi+bndMuRw7oHHA5kC1J6cj4mFzpy7TyiMzg1mBnWfwgujh2HaM/1uF06S+Zzoep50F9ExwM3cY2AQeMxCKy0wksqlbZhN9m0+PymNUNTSZSZxtRAE9ffrh2NVBb3jNw3BXu8YocmkFe9TXOG6FJNaKWZRpH8eUJnV6seTABPgDzyqL4U0r46ZDgShGLpNDUj6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zp1ZoC3CJqfhDAFZJgrh35fBmTyg9iiZPg7z9xKqGh8=;
 b=fXh7KLaNlSQOg1HlsKjPBa+sk3uWFDkJs/Ouxa2t0uBkTSCjP0ibVNZ0cXBW8Kg7kwEs3PV1ke5v/EIuwUeBzEKbalVxWkIQ2xNueuCVIS/+Ns4AJOpW4gK98tAar695EW7qq150MW9f7PzN9hIEoifAaD8Ixmi81W/ON3vtFqNR3A0bq4z/h7raLy71kq1FKrPn/J8YEF59w5d5WcN2Hc5LqBrGVFmE2EBZ5gX7gSkYZiPrJx+FK1fgulF5eQQXaUzS992Q1GyaT33xc4OsyHywmO81CRp7ftD35o45tjPFNInIAtpCXKMADX4BhsT2Iiuaz+FwpaM2pgMZzREq8g==
Received: from DU6P191CA0033.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::8) by
 GV1PR10MB6611.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:83::22) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.4; Fri, 4 Dec 2026 16:38:52 +0000
Received: from DB1PEPF000509F1.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::53) by DU6P191CA0033.outlook.office365.com
 (2603:10a6:10:53f::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:38:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509F1.mail.protection.outlook.com (10.167.242.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:38:52 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:40:12 +0100
Received: from localhost (10.252.10.163) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 17:38:51 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Fri, 4 Dec 2026 17:38:32 +0100
Subject: [PATCH v8 5/5] arm64: dts: st: add bootph properties for STM32MP25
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
Message-ID: <20261204-upstream_uboot_properties-v8-5-d6d1e68661cc@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: DB1PEPF000509F1:EE_|GV1PR10MB6611:EE_
X-MS-Office365-Filtering-Correlation-Id: edb15ffe-11d8-41dc-9fba-08df52251481
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|1800799024|36860700016|23010399003|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	7yCjNff7xQQOzdNY4O8H/eeVRVFs4KMPhpEYYisAkB+UTlYdHrDaftYT+9/OrCj60YCVMPQrAJEMowd6/1NWr5QXc0aMB9jySdGx0QauypwPoWUJCyX9AtrFByUIAD4xKyZU8ROGC/xmuRhsL2+3dYVRTI2I9Dn/YWW59geUbEs1iQS/9bIM6lPvA9rO9+HHWxHrQk+Kjscr1QMqti5VlF/vGjvlD3Jxl8rTC9UxcX2RButSYcFAU4A0M6nSEKoE61GMvD6DFy+1L8k16pRrJQnElDYoLNgW9bg68LeUBi0Zc5Z2mpFuKfitrBYrnjpYCq1eHQ+pZtcwebui3fsw5ISM0pcCiK7LR6L6lXcAezLjnoOi6FSrXZkrBXQyMh5qHQlcBKC77B2Z7+fF63syl/AIzf0q2Smo2XUk8VjHuz88OeRlYdb/N6KIx8TORJJWRl03YIoRvFYoBA9axaBQ3m6btaaBuvQEy1c9tYH3sP0tnff32Vq3+bFnWkeWkiFZ3sVFs+gbAx5Q155xcHO3cj0izFWu7VeN1e3IUCAaKScaWQsO+hiKrvp8usxQDv6u+x8VX3SmkNFyCIo1FbMjUeitiov6qpTOkfJ8D5wbdhH5dkWCVmBc9ZVV/NcJuTx7aqwf3T2Or+8m8g3AiNXpl6wqSe9l/iLmzpC37ezd/124fP69Q3e5GnA81wYlorc+bIojnU/DOCxFuE5xkYQTDQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(1800799024)(36860700016)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LF+y0xG/1zfRQYcQ3Azu6AlQ+Bre1gYfJYoG20bEuA5MHvvzDmiHc6vj+2/Z6z9O4SsG+A9Mce0auy1oTm/3K66nuUqfgDFon4KWC9g6k2q74KGcSjrnAAKsbS+jL684HXgE1N7tPv8GozsZ249t9xjpLy5Y03/j3wS7VcpVUv2pFqxgPqRanT7yz6BkhTDcTSRICC1WV4787lDIugVX8EXG/fzctA17WB8sFfP9WIdZ2uKU7k/WlCit2GOhQUAJPVwhC47YTCo/8rhpzJIaBeLEXj0WcaoJ6b9fW3RfNr5m7LLdK4F35dcI2qVAQuNbeDLyGAFkHjqk/Dc4CaWHUzLB803a/7ph7dXGjPB3wOWtvW9XD4NkCssSqNCcqTjLcRNiRiorCQS58ytRTO1bb1MGYE7kEVYK0TvJ/wcijS2u3/6IkS+lywvH3OdmRk26
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:38:52.0040
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: edb15ffe-11d8-41dc-9fba-08df52251481
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F1.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6611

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
 arch/arm64/boot/dts/st/stm32mp257f-dk.dts  | 101 +++++++++++++++++++++++++++++
 arch/arm64/boot/dts/st/stm32mp257f-ev1.dts | 101 +++++++++++++++++++++++++++++
 2 files changed, 202 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts b/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
index 00210a2052af..8bd1e8666d7d 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-dk.dts
@@ -150,6 +150,24 @@ fw@80000000 {
 			no-map;
 		};
 	};
+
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
+	psci {
+		bootph-all;
+	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &arm_wdt {
@@ -157,6 +175,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &csi {
 	vdd-supply =  <&scmi_vddcore>;
 	vdda18-supply = <&scmi_v1v8>;
@@ -215,8 +237,13 @@ phy1_eth1: ethernet-phy@1 {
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
@@ -225,6 +252,46 @@ imx335-en-hog {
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
 	pinctrl-0 = <&i2c2_pins_b>;
@@ -285,6 +352,7 @@ &iwdg2 {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -315,6 +383,22 @@ lvds_out0: endpoint {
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
@@ -385,6 +469,10 @@ &sdmmc2 {
 	status = "okay";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart2_pins_a>;
@@ -392,5 +480,18 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
+
+&usart2_pins_a {
+
+	bootph-all;
+	pins1 {
+		bootph-all;
+	};
+
+	pins2 {
+		bootph-all;
+	};
+};
diff --git a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
index 181f07421649..3c4e2f50d57c 100644
--- a/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
+++ b/arch/arm64/boot/dts/st/stm32mp257f-ev1.dts
@@ -76,6 +76,16 @@ ddr_channel: sdram-channel-0 {
 		io-width = <32>;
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
 	imx335_reset_delay: imx335-reset-delay {
 		compatible = "gpio-delay";
 		#gpio-cells = <3>;
@@ -131,6 +141,10 @@ panel_lvds_backlight: backlight {
 		status = "okay";
 	};
 
+	psci {
+		bootph-all;
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -155,6 +169,10 @@ vdiv_ana0: voltage-divider-ana0 {
 		full-ohms = <1030000>;
 		status = "disabled";
 	};
+
+	soc@0 {
+		bootph-all;
+	};
 };
 
 &adc_12 {
@@ -176,6 +194,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &combophy {
 	clocks = <&rcc CK_BUS_USB3PCIEPHY>, <&rcc CK_KER_USB3PCIEPHY>, <&pad_clk>;
 	clock-names = "apb", "ker", "pad";
@@ -262,8 +284,41 @@ phy0_eth2: ethernet-phy@1 {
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
 &gpioi {
 	/* Enable the IMX335 power line */
+	bootph-all;
 	imx335-en-hog {
 		gpio-hog;
 		gpios = <0 GPIO_ACTIVE_HIGH>;
@@ -272,6 +327,18 @@ imx335-en-hog {
 	};
 };
 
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
@@ -340,6 +407,7 @@ timer {
 };
 
 &ltdc {
+	bootph-all;
 	status = "okay";
 	port {
 		ltdc_ep0_out: endpoint {
@@ -419,10 +487,26 @@ pcie@0,0 {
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
 &rtc {
 	status = "okay";
 };
 
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vddio1: regulator@0 {
 		regulator-min-microvolt = <1800000>;
@@ -499,6 +583,10 @@ &spi8 {
 	status = "disabled";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers3 {
 	status = "disabled";
 	counter {
@@ -564,9 +652,22 @@ &usart2 {
 	pinctrl-2 = <&usart2_sleep_pins_a>;
 	/delete-property/dmas;
 	/delete-property/dma-names;
+	bootph-all;
 	status = "okay";
 };
 
+&usart2_pins_a {
+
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
 &usart6 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart6_pins_a>;

-- 
2.43.0

