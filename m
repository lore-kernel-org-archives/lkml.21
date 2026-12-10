Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913357;
	b=W1BLGhNPEmVjU2z0qW6ayUlGkTS6AQsBFDSzDl+BDxUrVFMtVSCXBvxpBBXQR/Z/4oGe
	 y92im/9orDTKRBxje4r0NWoAhPqNvTZbYQr00ljVOdHszogQiipYZjBoS4GM9Xp0w3WtS
	 f2PMZ/kMwZEpQtU59Fmy1HWMmMhCP+8ZPX1iBwdO1P9mBC12F9iosqEUZJmqdmwY4gCBI
	 Q/3S+W7VpxtHlM1a91CwjHsrE4unx696BcoA5sCEhVtQop1zj8RHjaAHI2P9UVuf8Y+Sa
	 EGD0iLlyC3lzKN7pbNATWruUDweQ8uc8Iz3THSUtCOu7tsYTBafcMfjhwTzC2y1qi9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913357;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	bh=oiiegAja2vxhYQKkh8RgFDqHFyqz6YzsYeD3Co3mKNI=;
	b=Toz19OT1qcR6NPzW+UtmMqUnbPIBg7TwquZsK+d6QJRsfpT1hOjSGjzGz7RmRnn1TLdz
	 iJhJLV1qwVnW2mHexJM7cDzFNssPm6aBUDYwzB9ls+u4XoavUxzC7wY2YpGaLmiJuIdHa
	 xkkXtkFJTx6AhJpFEvvXE/6YhhTcrLTqh6vtNs/Gm0szCDZAxdcsRrMKWhcHgyFnIq7jY
	 JWnLwkf4b1X3EjSPUzMM/SpXcoJgUGfrmsuck+8BHx++M7z5fW7FKaa9ihwZGL1Qe6w5d
	 YxpE2mqKR5abzSWIoTdFU8DYDQ8s62ckI2SFKAghlvO6ZBKN7CgJCIvWCd/OpUR+jng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jp863LP7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.37
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010037.outbound.protection.outlook.com [52.101.201.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12FC606A693;
	Thu, 10 Dec 2026 14:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12FC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jp863LP7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpPXikkVTgKuv+Hp/r45I+O+Gzn2Zr3J8HcWm76OxQsT6n+SDrgXfe6PYAutNk/Gxz8EYpBE1iX+yrV0MW2CQj1RzDzSpivu4t90YoM8U5oeGpVGfpQ4MhT3meMUlo8uq3ZO7ekDmMcgciYrJqJHQZmWrUNWgJluK+BKWfIVG42fC2FQbKIYBUGtEAeGTMlbTAhCrALi5dX0TNBQLY2wxtFFMZ/dBOqsOZOH4PPlKiT709O6I92U3K80UalHr+b9Lu9W2rvqL2sh3KsD1usxs6WAu/aLEPE7H0PxI7SJBxgjS7iFiGeRAMNxS8SJF3T7L5aWMzpaPOrja//woMc/1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oiiegAja2vxhYQKkh8RgFDqHFyqz6YzsYeD3Co3mKNI=;
 b=nkK3nFYeffPDFR7+bxPhp+wKiiLZar+M9U10TEOTfA8HjQWcep0xSgSInNoXtKdPH6sTVcw4tSg7/2hUprfA2gkQ4yEY80u3Lufdm+A68yS68jbSK/ZB5e2qPakxP+9EULxrXBgnhGsFAB6kjpTBGH75gYqb/zfIgZsMEacQsyUHAkR+r0yaR3kHBf7+bf7g0OFtC8WLVMTPSxRF4iwM9DdzP5OtTXWINy6TRkCLF6fcmLLsZJtEhSzEdIPo4Ke7zLog/YQRRe4AAIYdtfiZA07NJshLmUnMH2rjAvN3Vk3hkgGf9gG4zJVgB/7E5XtgMflck4Wzv9jfpPdAuYaJsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oiiegAja2vxhYQKkh8RgFDqHFyqz6YzsYeD3Co3mKNI=;
 b=Jp863LP7Hhpb54a0zWyDmk2nN4u2d0rngIgcf9ErStOf5OCj16oGzifv6XvcKgX0nSkJ8UyS7UhjDJ3BfCzgesiBG4+sOLRM7WYFvJgrsrELTCL80XTeXxEBlEK/O/IOUryVFBT7934BaT3MYcFFIgiAuxvOzAHZjp/gorXBo7A=
Received: from SJ0PR03CA0051.namprd03.prod.outlook.com (2603:10b6:a03:33e::26)
 by IA3PR12MB531186.namprd12.prod.outlook.com (2603:10b6:208:714::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 14:35:53 +0000
Received: from BY1PEPF0002695D.namprd05.prod.outlook.com
 (2603:10b6:a03:33e:cafe::56) by SJ0PR03CA0051.outlook.office365.com
 (2603:10b6:a03:33e::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.592.11 via Frontend Transport; Thu,
 10 Dec 2026 14:35:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002695D.mail.protection.outlook.com (10.167.244.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:35:52 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:35:47 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:35:47 -0600
From: Michal Simek <michal.simek@amd.com>
To: <linux-kernel@vger.kernel.org>, <monstr@monstr.eu>,
	<michal.simek@amd.com>, <git@amd.com>
CC: Shaikh Mohammed Suhan <suhan.sm@amd.com>, Conor Dooley
	<conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring
	<robh@kernel.org>, "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE
 BINDINGS" <devicetree@vger.kernel.org>, "moderated list:ARM/ZYNQ
 ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v2 3/3] arm64: zynqmp: dts: Add USB hub supply regulators to SOMs
Date: Thu, 10 Dec 2026 15:35:05 +0100
Message-ID: <51f6d33c6c8222d4751f9768f6fa2cae6fce463e.1796913299.git.michal.simek@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796913299.git.michal.simek@amd.com>
References: <cover.1796913299.git.michal.simek@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7298; i=michal.simek@amd.com; h=from:subject:message-id; bh=tDDh1L7f6ImkJP0518u+BGQpNAW9nYgLMhlkCLVg7v4=; b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRL7Vjxg2+bhdSUhJMvjQ5U9m0++9jmzY2oV+EJpmwmm xz57URyO0pZGMQ4GGTFFFmmM+k4rPl2banY8sh8mDmsTCBDGLg4BWAi3Q8Y/orldl8+s36jQMqh 166tL2bz8NioX2lm4ll0Rbkj6rJpmTEjw5nf9wPc+hKcWM2u/Gn+Nvus+DYlP83Eja8dRRIb/kc /YQYA
X-Developer-Key: i=michal.simek@amd.com; a=openpgp; fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002695D:EE_|IA3PR12MB531186:EE_
X-MS-Office365-Filtering-Correlation-Id: aa12e184-dfe8-44bb-d1f7-08df56cae49d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|22082099003|18002099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261026140227099003|10067099003|261102123227099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	V7BqTBA3hSt1oBg1lI7taK76LAIf1v13qYnBZ7vwf2xI8jURbdxS1Uk62RLs3XjvOtUxiWWZyMJ82gDrcw6YDL2HMl8wthyPyNqG4h06P2PCwzzZbz4A4jhQidToWDvH+xaKN1v/LFmhjIIUohnS6sTOFg4uxZxdDlKnrWgft2AgKPhAUFNMGT8QFNsDAr1M0UN2173LEEdAjTSfT7wXGGrF6yuwAzt+shFg5T7xkcHtBMLYJ4V6qhbEJAVE/PDUJ+T5gWpn7JHgXmTER/eSbIYaQy8T/okGVoGXY0sXPS8ADVda80X3EMHGhneXuy0gT0W8OhYLstREP7wj9DYlSuDXLCU67CKgHMeiTr0ek+NXSSfChzbVf/KG771os9RxufOg7W8o72zv3sSjHMo3+HETEoSFU/XSXvMY/6JBqBcdogyQtTEkk6cx3zNaG2VOtgwrfpSfOCENn31vK4TcWW2mOxL3lDn/QEcVZh04edhHQ+ncHPxdq9ojtLt794rVqWhK3vXNMja66qEJecaOdViyjtyvDZ16xxAni06MVPeSh0sD2X41OysifObcr/HWvPZsPcWUbEavSOJildHe7QSi5llGREcnh+156lEYDRnK4eJv/YwZj5qP1CIxkpclDkZnGszATxDMROrtU7qYyD/y27+13SzxOMPYe2lzv82t6QkYx0XVw66y+CfdgkUw0bl2IVwA2ynIrlhml/H4EQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(22082099003)(18002099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261026140227099003)(10067099003)(261102123227099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	UBf6RkSxy37fOMrZp9sBga+PMlpFv+XExkoZvpThq10deCbLUtONXgrqLgTY21pK+/EwM5Tq/NTOTMd3VvFx5LOg8k5n0RqpWgi4QFLK2W6KY5MSOf3GjgucGiDilh01BX9v1p4oGKcedrXjTjPnMVstDC1G65u9bdguF1b3oXjmIBdHAjdnqdAcmQCJ4ifGY8Ks8CeL7FIrYbFRv8TDWKxquL9zsrff2w0UOJYS2mvRFaftNMRguC6yzX0pTPlVreUSm4NCshTNVbj9/fDdr4doV+17nIQ3cSrMvpNbD5J3PHlHeSlmSo44nHQn2QlWA/rDeqUfBj8hpt+wfuQLOY8fhW6fhb9zzlHGxoLukBUXNrdxRdni765zMOdTqszTgjZ+ZinNQOTmKPzBkvPhbDVpIzJExf3Dir6353MydIITSc+16aFxbX5EJUe7ncaN
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:35:52.8092
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa12e184-dfe8-44bb-d1f7-08df56cae49d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0002695D.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB531186

From: Shaikh Mohammed Suhan <suhan.sm@amd.com>

Add fixed supply regulators for the onboard USB hub (USB5744).

The USB hub requires two always-on power rails:
- vdd:  3.3V main supply
- vdd2: auxiliary supply

Model these rails as fixed regulators and reference them from the hub
node to accurately describe the hardware.

Signed-off-by: Shaikh Mohammed Suhan <suhan.sm@amd.com>
Signed-off-by: Michal Simek <michal.simek@amd.com>
---

(no changes since v1)

 .../boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso | 20 +++++++++++++++++
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso | 22 +++++++++++++++++++
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso | 22 +++++++++++++++++++
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso | 20 +++++++++++++++++
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso | 20 +++++++++++++++++
 5 files changed, 104 insertions(+)

diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
index d20b6ea2ad0b..ba5d761805a7 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
@@ -50,6 +50,24 @@ slg_delay: enable-delay {
 		gpio-controller;
 		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
 	};
+
+	vdd_usb_hub: regulator-vdd-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb_hub";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd2_usb_hub: regulator-vdd2-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd2_usb_hub";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
 };
 
 &can0 {
@@ -123,6 +141,8 @@ hub_2_0: hub@1 {
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub>;
 		reset-gpios = <&slg_delay 0 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
index b3084f44a4ca..791ae9954173 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
@@ -86,6 +86,24 @@ slg_delay: enable-delay {
 		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>,
 			<&slg7xl45106 4 GPIO_ACTIVE_LOW>;
 	};
+
+	vdd_usb_hub: regulator-vdd-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb_hub";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd2_usb_hub: regulator-vdd2-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd2_usb_hub";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
 };
 
 &i2c1 { /* I2C_SCK C26/C27 - MIO from SOM */
@@ -194,6 +212,8 @@ hub_2_0: hub@1 {
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub_1>;
 		reset-gpios = <&slg_delay 0 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -232,6 +252,8 @@ hub1_2_0: hub@1 {
 		peer-hub = <&hub1_3_0>;
 		i2c-bus = <&hub_2>;
 		reset-gpios = <&slg_delay 1 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
index fdb6eae87eb9..b9ae01cddcae 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
@@ -87,6 +87,24 @@ slg_delay: enable-delay {
 		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>,
 			<&slg7xl45106 4 GPIO_ACTIVE_LOW>;
 	};
+
+	vdd_usb_hub: regulator-vdd-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb_hub";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd2_usb_hub: regulator-vdd2-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd2_usb_hub";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
 };
 
 &i2c1 { /* I2C_SCK C26/C27 - MIO from SOM */
@@ -195,6 +213,8 @@ hub_2_0: hub@1 {
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub_1>;
 		reset-gpios = <&slg_delay 0 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -233,6 +253,8 @@ hub1_2_0: hub@1 {
 		peer-hub = <&hub1_3_0>;
 		i2c-bus = <&hub_2>;
 		reset-gpios = <&slg_delay 1 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
index 09ed585cf91d..9b37cff42e26 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
@@ -85,6 +85,24 @@ slg_delay: enable-delay {
 		gpio-controller;
 		gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
 	};
+
+	vdd_usb_hub: regulator-vdd-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb_hub";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd2_usb_hub: regulator-vdd2-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd2_usb_hub";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
 };
 
 &i2c1 { /* I2C_SCK C23/C24 - MIO from SOM */
@@ -167,6 +185,8 @@ hub_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
 		reset-gpios = <&slg_delay 0 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
index 50f451bcc7aa..657aa73f741c 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
@@ -81,6 +81,24 @@ slg_delay: enable-delay {
 		gpio-controller;
 		gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
 	};
+
+	vdd_usb_hub: regulator-vdd-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd_usb_hub";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd2_usb_hub: regulator-vdd2-usb-hub {
+		compatible = "regulator-fixed";
+		regulator-name = "vdd2_usb_hub";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
 };
 
 &i2c1 { /* I2C_SCK C23/C24 - MIO from SOM */
@@ -154,6 +172,8 @@ hub_2_0: hub@1 {
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub>;
 		reset-gpios = <&slg_delay 0 10000 10000>;
+		vdd-supply = <&vdd_usb_hub>;
+		vdd2-supply = <&vdd2_usb_hub>;
 	};
 
 	/* 3.0 hub on port 2 */
-- 
2.43.0

