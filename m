Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651602;
	b=MFXxXotweWa861tJtrq7dyjF1Zb1GkT+2kAdseksn/AR0o6s6o1+aHo6QPygeHBNnptU
	 SY5slAuHxemCNSN5XkKI/jorgOcBt7xFZPGWNc9zWaeWoAE8XNT/ym0Eh2QYqZZHdZ0y6
	 aeGbV5wXTs8fyf/64wacxOqVqSssDXgZimXOBJPmeLjZ6AUeCNeBjYsqZJRbw2Zlq0FSJ
	 XAzMvefykEelHVnB/1jZk74+WbTIkYdEtJqhDd3W6RTJvsYMQDh6Kc6NuIOd1UgjkeUa0
	 vuF88o/vA5Doe6Olh1VqqLOPqRdzMYRemRoE4BeWQ2MXELU4DQn8QGcVTMmO/rWytCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651602;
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
	bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=;
	b=FrAFSuHdBtbtQjq/WMncHiVVqs4sowo3Irv85aDIJhnlo1BdqzrQi9PTlRthDB5n+9UH
	 LzWqV86/JMCdLLIgKtOBGEEKR6KuitFeqg7aSjP6QWqf92anOvaoqX88wUYoa99KYk1MD
	 gT1FZwzW4AJlQZEhJfmQ7LV7G4EWrgEIKJ66b/t59DKPhbinqmOPQiribSWMertVFTwwQ
	 8oNJKJk0rbx4sfgyLh8wdW5Th3INVVLNFut0ITQ/iZPXs5PEGEjqlUZx/607d5+5frHAW
	 FYPKUW4QvnKyDpLDN08c8PgZ0N1aXfgwHK/FAel+amt/gEIKiXQCq+53VuGwiquBH5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jywge6XA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.4
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011004.outbound.protection.outlook.com [52.101.65.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F6B606A33F;
	Mon,  7 Dec 2026 13:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8F6B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Jywge6XA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UB0zEdbHlwxLcF0HLIO3A2Ic4dl/+V67uIEDuRkYtO2Y2SOh3UEIElg8Rfa0ZIKK4L/MsjCC8AjbGSHYNB22Nvi4/lvpf2e1tDVT9zYh/p5iyFdGSmjDcBaakIEtewV/SgzMQDrvTPVRFpRX9KvN8kOSqFXCnHEmZvPjI5AfOKE8/8aPNaLTFVisr6UlKTdcF2DicyyvvRkv8kTicw6Pmj1iTTAbvl6CXbyr5KX/HISW/onPSee4bRGwysU8ORByefAmprE024ODD9tMe3m8CY5R/klUqK93G6iYtrOf28GHmp1zeoeQWSVMdpklVh4+QSfmyEHb3eEK0srylC31og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=;
 b=sOWi8BcpZDkT5GamWCOpExfetbiTEQe4bX/lMSGqshgN32FO1ngw0BniGQXxoZbJL3TFwBy4Zh6lVmCpgtXuNtS2XiXBlAmqNusap+gYc31/fHhrjG+sj9HLf9eikeXQ/3H+wlxdOhtZp46O3b4dDWiwuC6+nLpZ/1OPPBhf+ekdiAhSE+5v77VIhR2XN4sIuaB+meSnyDXvNUvRpf683CUK5c3pXZnW9s5muI9RnqFk+6sKB/5eruDUQdKXzR4wr21Gqffw8ON8GAghQyEEuuDDLQEbquMsf9/HYwRTW8VH/4eR9qSRkzxKso9n4Cry/aFwlta00aBy+uX77GzR1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8X0j3cHqKtKQD+vuuBAEtSK0sfJUoIMkG/QAP/UYWa4=;
 b=Jywge6XACi4YqvOnPBnieC7lYEWypNLjB6cHOq9fxsrJs/UvKRlIJuYNi9b3YMdLrXJdVYdw4igYbbnAZ5ijv9NhDYn2Uod3PHVMns5rBt/rH21gsAzkB8mmBd2KtX1iMRLJsK2Inu1mf8OER3+jaZz3Ttf0cw0B2w9OheGUbOqztePurNVi2BjuMzQBKGekdCVqGr9GjvdeY/C1VEUN1p/Mq1Bn3EouxCiWGKqzAtBTk3xIlykPG+vg5WlxvvBRXpKCh0tCbJjKJbRejFsyLr5wZUku5JYAstbnO+lncY6pLFLePiXcnzOZjNClieDhjhk0GOxV32lQ1PsFmE5ueQ==
Received: from AS8PR04CA0090.eurprd04.prod.outlook.com (2603:10a6:20b:313::35)
 by PA1PR10MB9179.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:441::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:53:16 +0000
Received: from AM2PEPF00070CF2.eurprd02.prod.outlook.com
 (2603:10a6:20b:313:cafe::a5) by AS8PR04CA0090.outlook.office365.com
 (2603:10a6:20b:313::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:53:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF2.mail.protection.outlook.com (10.167.242.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:53:16 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:54:21 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 14:53:11 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Mon, 7 Dec 2026 14:53:04 +0100
Subject: [PATCH v9 4/5] arm64: dts: st: add bootph properties for STM32MP23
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
Message-ID: <20261207-upstream_uboot_properties-v9-4-f5fc541a9629@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF2:EE_|PA1PR10MB9179:EE_
X-MS-Office365-Filtering-Correlation-Id: 185ce29e-7ca2-434a-13eb-08df54697176
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|36860700016|1800799024|11063799006|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	EKSijbYeFGkD57pAaI6l1eVUEQy45+71GfUBK1q0cfIwwKp5ogB/BOXSouP7n1p9u41B71jOadc9lxzx7SRH35fBV+RyWptIdFrFibZssP4EmCkRLd7QZ2VTZcmXtQpz4FAy0VyiK0XiMp+ekLHQVG7YeD+c4ojQniyLcZP54m8qIOMVy7usZclz3YACIipevi/cqlVdqFYbJ20T9zSMD2CaBaBgG+0snXinOKa+kZp8ljnuHoGwhttx6/c8B2NmYyYME0h5BQmuty93ohO78ZDjpgk8moN3NjwuytUgBauGQ1rQkgpIC2QVkQSCsMMTIbZ/JzS+sDrzE5EjhbppCP/pZ1MxAIB6J7k9CmlHMPQ5pr4SAXipXTeGjkwXcP7wJygOwbGOrlWvHfWka1hrCUV8O+r1CrEdS+QIRhcLy08vy0j0tleqMlrZayRJ/CcnAcaGPd7v5erAC82hZaNNO/cKD2egmPcnUprCHxt6pI7XqClzM7e42xRrImkOytgu868cG3OkkNvMotDlGk5G76D+3PTIAyS5TDvAole6TWHjIxUnDPkxgcXMdFHDKyeKSTnlTMHScE8uNaoqelKFOPu8TXrKV9dXcB5e9cUpH8iZJCT2kdZIYXZw88SJAsqH9eVn5N+1NAhK3VycoZa5wSL4k2st/fTVgkOkJis6srrnQKObhT6YDIFgvwhfyziOn7EgOIqYxZUEKcacfWgnQQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(36860700016)(1800799024)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ln1ZLIpvDYktEEt5XcaVFr5jK3iw/EQ9AFt7/xBtqnYWztUpHNlLTUR8fQcmBb6Ogiq4crTBxWiqGjtDW23GZqWdH4/gJzBQoXXsCZMbKEs1U0b/KlVG4ytOw+YPNio8AabQASlXq7pimA2w5JN3BtUoH6sEXOXCDxesYdCJC+o3wIynAYatiFkz51e5/PLW/cK5orqHtScaUCMJDVywMhkWs6TCzILJ1rs4f3FTml1shM2x/8MB9xpDHmM3ARO8Jd2GuzwlzCrKsyFEazL/UVjGzNNUiugjjif/naaK+V/g6cuxWESjoRYRQsda1i/8CwHlBa3qzZR1zx+IBdC8m5DD1fqBXTfcNuRqDgI4GRbHssl9mVi4CMEVPG1+opNNgJEaE36oOTOmtSoNL4xhL373B9+lm9RS/FHRqOmD3TXrbB+xBVps9XLSCon9eZRd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:16.0964
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 185ce29e-7ca2-434a-13eb-08df54697176
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM2PEPF00070CF2.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR10MB9179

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
 arch/arm64/boot/dts/st/stm32mp235f-dk.dts | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp235f-dk.dts b/arch/arm64/boot/dts/st/stm32mp235f-dk.dts
index 1f9dfa390f19..3aece5e95a5f 100644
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
@@ -307,6 +367,26 @@ lvds_out0: endpoint {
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
@@ -360,6 +440,10 @@ &sdmmc1 {
 	status = "okay";
 };
 
+&syscfg {
+	bootph-all;
+};
+
 &usart2 {
 	pinctrl-names = "default", "idle", "sleep";
 	pinctrl-0 = <&usart2_pins_a>;
@@ -367,5 +451,17 @@ &usart2 {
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

