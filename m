Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651601;
	b=EK18fzhuX1ntpvRZKhhVwdT/8ucxih9HcR44WZpvXWve21/7CKY19ynC+LYeIiz9whbZ
	 zb8L9ZFMicgjYJeaanBeBcgXs7LjYGRwTh9TDkfZwzZj/M4B8SBktdNYOU1B7jnGXQzm5
	 5JCbSXPAqs2LnScqiOKJmkhzIJNF4lOGwOzEl5ERtaw9ysuFyZ01tJ63KAuwCgWMmjTLv
	 VRj8XF3cUhndqlY17ieqHZNWbF/sUOwMe1EvQoXLD+T93/lfL5G4l8Ok6H3L5NkF6/1cL
	 ddTnAaldOzYoAxqnSpcIlsuxisNRErNgOJS9D2ScDf6UMMdAAgFElc9YHSVGOQ56p5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651601;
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
	bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=;
	b=i4RQXV6WsvU5wsqr161VDxVDEB9YNGGcXFSp5sWT982HxMJWXdS9gsD9ka2y5w0ZRkCn
	 l2KZFRIoStvBFZVJObQ5XlxcjJfDlTOaX955/k0HvIDWTuJDVKBU9QXysihhrKJeP16Re
	 KvHQ3L7z4PigadbJ6IHjWvmE6rFp7pfrFpG8ZhZm2VppmAn8VCmwVeF0/89GMqCFQjdPD
	 Pwbg9zhpwB8AXfi8w5lGsqJRjqcGOqmAmH4mkESGKjNUYYptz2KybrQYIrXL8UJUvK96Z
	 KbsbWTR2Jrt82RW0BHXCZpEHVWbH4/0/g/OeqpPgcUe3PMn7+zVgCD6F0DodT8HwxRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Mz08Ldd8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.29
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011029.outbound.protection.outlook.com [52.101.70.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1386606A33B;
	Mon,  7 Dec 2026 13:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1386606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Mz08Ldd8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iFRr7gSqdJwt0DoXtTaYaC/MUVGMsYFhJzgAN3dqAib8u/nIhNUCdHmgia1ICOMn5XvhetKtfZHpGP6fJzAhaOSzU/wFBv7ih8K6FuGc0iLTghnDD5MQ04/YLaK5REgEV0Db+rs4fXEsRNSjHZHVVWjpozqGHF9/k/FnuBLtzlACF1ueNPog/i4RrmtKvN718j/mz8BxQhmwJB++izken2QQtoNMGS4GuGvEJN0jrpLhg6VbHZ20vyqh6I/KWiZUEKo8wtY8QKifPnIPHjq+ZYJW3/egq4PFfrByakR743Zj3xo7WAPv18J9yCtkb2J8GaEFx/eHLQYchyNKJ3lmDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=;
 b=hJFsZCiPU/rO9tsSIeN4kpYwJhRADalBQY3zHMTbHGOmNlAQAxH0o0rRTEqen7/cgbOLpeOqV1D99SQVRqUtk18qDtfNmszbH+tYGoNmIIdwhT+jVGAxsbEtABEHqXRREydhr1lKjOIv8cA6BGXydBZbVq6EABWSWJOaAEa9wck4ZY0pP8lEv36xKqIpsJToUxX3OTzfP9ntu5mCk8b2GF9nPbprvOHB7u1V42GuZNA62AroYOK3kKhTskkni/lc6fCSWWeG4oV0Zdsvb156Mt0gXAsS4xs7uf4AKi87D9J1TpfdV5M0EN/XX2WVskYc2+8rH+O2hNfUlSmQbKh4aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=86NjHK/Hqs2qAwtaKXARFvzbyVsqk1YOTlPVBWnZ7bI=;
 b=Mz08Ldd8k4nOeriQeJn28/zVFgdbMppTUn4PzovqUoo1qBUiEZRLI34WOspO7v/Q7zBG3LFAJLCFG6Anl+G+sPZ8zKAW0MeUmlsfVLZzGq2XYKsS3fIM7WqWgfpNEuKPM9I6gLtRXQvNaMIHOtthi0ZYHqsprMTDj6e6HAFBBEO99hRhaFsOfXug5OSmaf5hJjgjNhGYCN87PVd9/wiVTRM7HMPkcUoFudXw1rPLCV5NEpAYHwfa8erLAxQ7pXrt9LuCCoVssq3GfthXHAGcSK97VS/miuQcLO/VBtOe9ACLOT8nmZr4zmzbADVHB5TWdx9widglhBjPb8bqwO9srA==
Received: from AS8PR04CA0066.eurprd04.prod.outlook.com (2603:10a6:20b:313::11)
 by GVXPR10MB9183.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1dc::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:14 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:313:cafe::a3) by AS8PR04CA0066.outlook.office365.com
 (2603:10a6:20b:313::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:13 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:19 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:09 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:01 +0100
Subject: [PATCH v9 1/5] arm: dts: st: add bootph properties for STM32MP13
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
Message-ID: <20261207-upstream_uboot_properties-v9-1-f5fc541a9629@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF2:EE_|GVXPR10MB9183:EE_
X-MS-Office365-Filtering-Correlation-Id: ec58934f-672f-4736-5f88-08df54697010
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	XIrKN3BFWZOwvTHYomiMVYHsAZ8MQRpus/1pi47fZIh1PkEpCT5QSS/Wq6NTYXwwyEjkaYq9ctmVI3Hx9giRFZuzKYx9qiziZr652uuexZtToDcwN/jaeM+/bzhKhy1K+FZVJF8N8+DhyvUx5M7yyO+LpUKS1wfMfq7YKhwXHKqZui6wNXhZkcWT+XglEca1uoeC4oYswl8MOfhreCpW8VAgw4q8EPmgLcL9RSxoaKa9Bsevl3a4d1en0+rvY3DY8x50fAMfgElySj9QAAjGhXi0U9YPpKc1o8FVXbAMB+Ro8Og/Ueq7zDLgRPEMnkEOdx3Y5wwS4BuIe+M8HQv/fguaX0WPxF0IvQN65CUY7MMQwqPNoMXSlXHJnheoDhpt8aoUvfrDlCxooi003BnMoDTmi/0AIdE/gPYHGB4AV2Q3r4NDFnE91COBiVZBdlBMGKJi0jDadfd/n9jva+JU5vF/XtDK5bxJDttOhnBnK5csj3jZshRVzHe1LSnUBXsyypLAPdH8230GkjZQioUduF5NQt01k+dolqJuoMEC/RwHYgjCSkVqhbmGBnBoVwFBqjSgeXg/T8oQl2Akvfeq2/QzHLafHFHAuDxBqFv+RO1V2CuV1ajbGG1ZxfCNxC07NdMqKfQcRMPfnmEJbGEAsp0+5Qg0jXB4pYPscE0BF8bO972kQu/llr/xOvGTe0BR9fkKGlnrx5HP8omo+KHP5w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	shVTNn3uvBNZ0vqE2FVnuWQJFjADmUg+xrWODe2hf3oOnd/NO2RqSwRGPjrt4DQGwyy95vKWS4ahUh/4uwvoiGRJ+o2aCcb6PE4ANFOpS14OqsM/6N0AV3dRzU7Szxi8KhCv0p+cZz6x/7QeH+g+HEx9lOUBJnWMRVmL1i0XZHw4JNYs5u9yEhCiBsRErB5E1OaPmAJ7en/PIiI5t6W4ZuKrfzrq1IXh5btBGuXzsP5us6RCz4xwgZQ6AN6EPlP8K/uxvTNiYYOHmEJdSSks4M5ZIxEr0+jn6KJc2TFUQtVZxbR0dQVoOr9qHfXy/9wtUD3F+d9YbropP346fur8Pv4oXBFCsqVZ5voh/+7gfX0MPxQx8TXn2KhPHF14vumtR6eMkB1Z+VB1YIK2e6HxdwKtCCj2kFHnMH0/Ow1r+QaRnvDPOYlAU72A1EYlHmYB
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:13.7490
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ec58934f-672f-4736-5f88-08df54697010
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB9183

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
 arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts | 126 +++++++++++++++++++++++
 arch/arm/boot/dts/st/stm32mp135f-dk.dts          |  96 +++++++++++++++++
 2 files changed, 222 insertions(+)

diff --git a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts b/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
index 9b8baed6a022..bb60e8ef673d 100644
--- a/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
+++ b/arch/arm/boot/dts/st/stm32mp135f-dhcor-dhsbc.dts
@@ -31,6 +31,20 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	firmware {
+		optee {
+			bootph-all;
+		};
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
 
 &adc_1 {
@@ -74,6 +88,10 @@ channel@12 {
 	};
 };
 
+&bsec {
+	bootph-all;
+};
+
 &ethernet1 {
 	nvmem-cell-names = "mac-address";
 	nvmem-cells = <&ethernet_mac1_address>;
@@ -176,11 +194,20 @@ led@1 {
 	};
 };
 
+&etzpc {
+	bootph-all;
+};
+
+&flash0 {
+	bootph-all;
+};
+
 &gpioa {
 	gpio-line-names = "", "", "", "",
 			  "", "DHSBC_USB_PWR_CC1", "", "",
 			  "", "", "", "DHSBC_nETH1_RST",
 			  "", "DHCOR_HW-CODING_0", "", "DHSBC_HW-CODE_2";
+	bootph-all;
 };
 
 &gpiob {
@@ -188,6 +215,7 @@ &gpiob {
 			  "", "", "", "DHCOR_BT_HOST_WAKE",
 			  "", "", "", "",
 			  "", "DHSBC_nTPM_CS", "", "";
+	bootph-all;
 };
 
 &gpioc {
@@ -195,6 +223,7 @@ &gpioc {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "", "", "", "";
+	bootph-all;
 };
 
 &gpiod {
@@ -202,6 +231,7 @@ &gpiod {
 			  "", "DHCOR_RAM-CODING_0", "", "",
 			  "", "DHCOR_RAM-CODING_1", "", "",
 			  "", "DHSBC_HW-CODE_1", "", "";
+	bootph-all;
 };
 
 &gpioe {
@@ -209,6 +239,7 @@ &gpioe {
 			  "", "", "", "",
 			  "", "DHSBC_nTPM_RST", "", "",
 			  "DHSBC_nTPM_PIRQ", "", "DHCOR_WL_HOST_WAKE", "";
+	bootph-all;
 };
 
 &gpiof {
@@ -216,6 +247,7 @@ &gpiof {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "DHCOR_WL_REG_ON", "DHSBC_USB_PWR_CC2", "", "";
+	bootph-all;
 };
 
 &gpiog {
@@ -223,6 +255,7 @@ &gpiog {
 			  "", "", "", "",
 			  "DHSBC_nETH2_RST", "DHCOR_BT_DEV_WAKE", "", "",
 			  "DHSBC_ETH1_INTB", "", "", "DHSBC_ETH2_INTB";
+	bootph-all;
 };
 
 &gpioh {
@@ -230,6 +263,7 @@ &gpioh {
 			  "", "", "", "",
 			  "", "", "", "",
 			  "", "", "", "";
+	bootph-all;
 };
 
 &gpioi {
@@ -237,6 +271,7 @@ &gpioi {
 			  "DHCOR_BT_REG_ON", "DHCOR_PMIC_nINT",
 			  "DHSBC_BOOT0", "DHSBC_BOOT1",
 			  "DHSBC_BOOT2", "DHSBC_USB-C_DATA_VBUS";
+	bootph-all;
 };
 
 &i2c1 { /* Expansion connector: SDA:pin27 SCL:pin28 */
@@ -265,6 +300,10 @@ &i2c5 { /* Expansion connector: SDA:pin3 SCL:pin5 */
 	/delete-property/dma-names;
 };
 
+&iwdg2 {
+	bootph-all;
+};
+
 &m_can1 { /* Expansion connector: TX:pin16 RX:pin18 */
 	pinctrl-names = "default", "sleep";
 	pinctrl-0 = <&m_can1_pins_a>;
@@ -279,12 +318,45 @@ &m_can2 { /* Expansion connector: TX:pin22 RX:pin26 */
 	status = "okay";
 };
 
+&pinctrl {
+	bootph-all;
+};
+
 &pwr_regulators {
 	vdd-supply = <&vdd>;
 	vdd_3v3_usbfs-supply = <&vdd_usb>;
 	status = "okay";
 };
 
+&qspi {
+	bootph-all;
+};
+
+&qspi_bk1_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&qspi_clk_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&qspi_cs1_pins_a {
+	bootph-all;
+	pins {
+		bootph-all;
+	};
+};
+
+&rcc {
+	bootph-all;
+};
+
 &sai1 { /* Expansion connector: SCK-A:pin12 FS-A:pin35 SD-A:pin38 SD-B:pin40 */
 	clocks = <&rcc SAI1>, <&rcc PLL3_Q>, <&rcc PLL3_R>;
 	clock-names = "pclk", "x8k", "x11k";
@@ -293,6 +365,18 @@ &sai1 { /* Expansion connector: SCK-A:pin12 FS-A:pin35 SD-A:pin38 SD-B:pin40 */
 	pinctrl-1 = <&sai1a_sleep_pins_a &sai1b_sleep_pins_a>;
 };
 
+&scmi {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
+&scmi_reset {
+	bootph-all;
+};
+
 &scmi_voltd {
 	status = "disabled";
 };
@@ -322,6 +406,10 @@ &spi3 { /* Expansion connector: MOSI:pin19 MISO:pin21 SCK:pin22 nCS:pin24 */
 	status = "disabled";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers5 { /* Expansion connector: CH3:pin31 */
 	/delete-property/dmas;
 	/delete-property/dma-names;
@@ -354,6 +442,21 @@ timer@c {
 	};
 };
 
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
 &usart1 { /* Expansion connector: RX:pin33 TX:pin37 */
 	pinctrl-names = "default", "sleep", "idle";
 	pinctrl-0 = <&usart1_pins_b>;
@@ -390,6 +493,7 @@ &usbotg_hs {
 };
 
 &usbphyc {
+	bootph-all;
 	status = "okay";
 	vdda1v1-supply = <&reg11>;
 	vdda1v8-supply = <&reg18>;
@@ -434,12 +538,21 @@ connector {
 	};
 };
 
+&vdd {
+	bootph-all;
+};
+
+&vdd_ddr {
+	bootph-all;
+};
+
 /* LDO2 is expansion connector 3V3 supply on STM32MP13xx DHCOR DHSBC rev.200 */
 &vdd_ldo2 {
 	regulator-always-on;
 	regulator-boot-on;
 	regulator-min-microvolt = <3300000>;
 	regulator-max-microvolt = <3300000>;
+	bootph-all;
 };
 
 /* LDO5 is carrier board 3V3 supply on STM32MP13xx DHCOR DHSBC rev.200 */
@@ -448,4 +561,17 @@ &vdd_sd {
 	regulator-boot-on;
 	regulator-min-microvolt = <3300000>;
 	regulator-max-microvolt = <3300000>;
+	bootph-all;
+};
+
+&vddcore {
+	bootph-all;
+};
+
+&vddcpu {
+	bootph-all;
+};
+
+&vref_ddr {
+	bootph-all;
 };
diff --git a/arch/arm/boot/dts/st/stm32mp135f-dk.dts b/arch/arm/boot/dts/st/stm32mp135f-dk.dts
index 716e806d9a62..d1a4118550a7 100644
--- a/arch/arm/boot/dts/st/stm32mp135f-dk.dts
+++ b/arch/arm/boot/dts/st/stm32mp135f-dk.dts
@@ -45,6 +45,12 @@ clk_mco1: clk-mco1 {
 		};
 	};
 
+	firmware {
+		optee {
+			bootph-all;
+		};
+	};
+
 	memory@c0000000 {
 		device_type = "memory";
 		reg = <0xc0000000 0x20000000>;
@@ -128,6 +134,14 @@ panel_in_rgb: endpoint {
 		};
 	};
 
+	psci {
+		bootph-some-ram;
+	};
+
+	soc {
+		bootph-all;
+	};
+
 	v3v3_ao: v3v3-ao {
 		compatible = "regulator-fixed";
 		regulator-name = "v3v3_ao";
@@ -172,6 +186,10 @@ &arm_wdt {
 	status = "okay";
 };
 
+&bsec {
+	bootph-all;
+};
+
 &crc1 {
 	status = "okay";
 };
@@ -243,6 +261,46 @@ phy0_eth1: ethernet-phy@0 {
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
 &i2c1 {
 	pinctrl-names = "default", "sleep";
 	/* SDA on PE8 = CN8.27, SCL on PD12 = CN8.28 */
@@ -378,6 +436,7 @@ goodix: goodix-ts@5d {
 
 &iwdg2 {
 	timeout-sec = <32>;
+	bootph-all;
 	status = "okay";
 };
 
@@ -394,6 +453,14 @@ ltdc_out_rgb: endpoint {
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
 &rtc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rtc_rsvd_pins_a>;
@@ -405,6 +472,14 @@ rtc_lsco_pins_a: rtc-lsco-0 {
 	};
 };
 
+&scmi {
+	bootph-all;
+};
+
+&scmi_clk {
+	bootph-all;
+};
+
 &scmi_regu {
 	scmi_vdd_adc: regulator@10 {
 		reg = <VOLTD_SCMI_STPMIC1_LDO1>;
@@ -428,6 +503,10 @@ scmi_v3v3_sw: regulator@19 {
 	};
 };
 
+&scmi_reset {
+	bootph-all;
+};
+
 &sdmmc1 {
 	pinctrl-names = "default", "opendrain", "sleep";
 	pinctrl-0 = <&sdmmc1_b4_pins_a &sdmmc1_clk_pins_a>;
@@ -484,6 +563,10 @@ spi5_dma_pool: dma-sram@1000 {
 	};
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &timers3 {
 	/delete-property/dmas;
 	/delete-property/dma-names;
@@ -577,9 +660,21 @@ &uart4 {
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
 &uart8 {
 	pinctrl-names = "default", "sleep", "idle";
 	/* TX on PE1 = CN8.37, RX on PF9 = CN8.33 */
@@ -648,6 +743,7 @@ usbotg_hs_ep: endpoint {
 };
 
 &usbphyc {
+	bootph-all;
 	status = "okay";
 };
 

-- 
2.43.0

