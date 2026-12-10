Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796913361;
	b=IWc5Kl6IZVRlZMCPdW8CJF8mjj7WRWEVxarSF/HwmjnUUV+oyxZLcxUA+lMGV6zlAh3h
	 EF/o8esdaMY/fGiXhGYM9d41JVvv5RHq2cMzNBW1Ar9qNIt9I5lZ8Xj8Af2MAwRQNcbK3
	 ROJff0aH3CUIAHuck8crMDimAKSxvQHml4y6u6zZE1MPRDLO1eWbvxtRqBSmQvr+DOxMP
	 vKtEqclGVMt8BhPwSlWaueRRDN/5xcfpQd9dYVgNFs7czE4/eCwFIgGh2bkGrkJHwBTel
	 PN69GFsjYFzx7p/wu6sOb0zhh9+oBw1bBJwpCGfQsDmU60BKZEMiGNZc6pUvuKFw3Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913361;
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
	bh=t6KpiTscl15Typ/LjdlHoEL84Uf0fj8wPq9xV1suFeQ=;
	b=DC69hSIIDJ16UzvL66Cuskz0XAjohECFQbn0Hyaiip4wyd3Ab6ivsBXwKH4U1GxGBl53
	 KVukikx0vUkCBCyvaMLxGyUgcNgUMDGymd/x95Jia02tEXF3/hPGs83SjclxRVz+uQHIm
	 aTCAaX61JS7vpE8kVnyxs8+HzJs6OBKG3N8OVcI05Fiy4X0vgD+Dhbzzf5EyLijv+2Tlk
	 t+i9Hn1/pbatR1fJP9IHixExopP0aadgZcLE3nVEFGN/Lk+Dsjqud0u9PiySlONs0YXCl
	 hVgndc7PxKJnILn1cp9pn8039yr0bh6s4u4JQJaqsFYo9cp4kbJbNtCf6fRBWKRY/Gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HkxucOiO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.51
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011051.outbound.protection.outlook.com [40.93.194.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E78606A693;
	Thu, 10 Dec 2026 14:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E78606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HkxucOiO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rcl0iKdUOsB9yog/QNnIOpyan8LsChthUgAH8THoHybo2ItKpdTCVJJuXKAf1jFwumjisS3KpMWk5GVTvWKt2bVnpJpPd31aS5CG9hKnadV1NQ2751KwOn27n9OzwLVrJtbbekiktj/8zO8F2a756Je33RUDyf9TSRRttHyZ327oZ+cxL5/WVc+Edkj+v9KxLbgQBUIzclZTuqGJiEEO15xQHSACheJrleWl/KRriwm2YDlWYlAxCXf/cDpX9cVyDGkWjPjcxEgbN261I3NsnLcjxAguZMJjGiB9I2V+9oGMmBhHn5MfvbBSDGTdcahyJhHMtwMQNSBClVosov6g6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t6KpiTscl15Typ/LjdlHoEL84Uf0fj8wPq9xV1suFeQ=;
 b=vlTAN4x33nJqKWbqxDiuhctHM+fMpjpuEiEqi/j6f8MbCu39S9rwCCx8+JqO3gHS4MGATC6JU/qdPm9aS+rBu1ADB78k03zCe377TpK+lBRyrVQQy8EaSToP3fYdwc3pC5YfohhD0D5evo7AZUqLRjq/UfYT07i4jJzaLZLkY0gd5srNz6lp0kIMZS4HF43mpVgbmXS6G209/TQPlI7DbXlN3oXi9jZWjhBeTnmGow5QwVqbJbJvcolrNtDfJoNgq2PeezdxL29pWVfKBu0/tGW3fz3iXIEB8ARfxFrpUm3+SiMuVgLKcdYDgFSI9xhNznHA7bjVrOZ8Pvi5LCQ/4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t6KpiTscl15Typ/LjdlHoEL84Uf0fj8wPq9xV1suFeQ=;
 b=HkxucOiOHPYGxaKqd3dD2LQXyCfKALYrR+9L0hdzHoBpkuVtXCrbQMWvhFfv3Nidv5myXA+CcHxTHmO3tnmasv+eFc4SxJBLOAbuahXwAdglb6P/i9ZVJ6vLpmfC0hNhaFMUZrU1TAH/h5DG7NNbbsYkBhL/R1qwZdOrGcR/uDM=
Received: from MW4PR03CA0332.namprd03.prod.outlook.com (2603:10b6:303:dc::7)
 by SA1PR12MB5616.namprd12.prod.outlook.com (2603:10b6:806:22a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:35:49 +0000
Received: from BY1PEPF00026957.namprd05.prod.outlook.com
 (2603:10b6:303:dc:cafe::1f) by MW4PR03CA0332.outlook.office365.com
 (2603:10b6:303:dc::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:35:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF00026957.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:35:48 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 08:35:39 -0600
Received: from localhost (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Thu, 10 Dec 2026 08:35:39 -0600
From: Michal Simek <michal.simek@amd.com>
To: <linux-kernel@vger.kernel.org>, <monstr@monstr.eu>,
	<michal.simek@amd.com>, <git@amd.com>
CC: Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, "open list:OPEN FIRMWARE
 AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, "moderated
 list:ARM/ZYNQ ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH v2 2/3] arm64: zynqmp: dts: Wire gpio-delay driver for USB hub reset
Date: Thu, 10 Dec 2026 15:35:04 +0100
Message-ID: <c818712987dba8b01a517418acbc797f49e26bf1.1796913299.git.michal.simek@amd.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8741; i=michal.simek@amd.com; h=from:subject:message-id; bh=Bcya6XdlfS2AAB2Dg63qnWhd1kmy1xzXiMamFi3mbQY=; b=owGbwMvMwCG2mv3fB7+vgl8ZT6slMWRL7VjRaqH3fv+JdxrKvCuW+N0LUP4QbpZ0wL9vbXiab 2Qyf7JDRykLgxgHg6yYIst0Jh2HNd+uLRVbHpkPM4eVCWQIAxenAExETISRoUPPZQHXge56qxyu mq60BVlGkuGtp/K8z3Tw8qw9e3afI8P/srVrjoivvWEgfbyczcxXKPjXJSGmxpuvln9w4mzOTLV iAgA=
X-Developer-Key: i=michal.simek@amd.com; a=openpgp; fpr=67350C9BF5CCEE9B5364356A377C7F21FE3D1F91
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026957:EE_|SA1PR12MB5616:EE_
X-MS-Office365-Filtering-Correlation-Id: be346e28-f269-4090-c25e-08df56cae1eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|260925021311599003|10067099003|56012099006|261028144727099003|260925021911599003|260925022911599003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	YmEW9NLXTfyElnIHgCGDo3rGu/rfC/y6y4yhHOntg3JIzCOOWbMxz0tW6i8RoaSnEG5Q0cRDhT0KrMrlf2yeK7UqofRnXLUCtlUgRG6GLj1c2TZhRaF1dtZHvrQ9CL/HulvmKSyMQ/bsx899aQxsRftPsZrxVjWcegOAzRDRMsNFz8Qc93jqsKJe66WyGGRY588nNu2ixjDqQAZpW30nv1MU9YWnby6ggOHc3KFdAwzmhgfGp0IheKGjjfieJGztlo3vjdzioTcCJH3SL/4F0FmtMlif0R1KFG7xmfWB+ytGJcgrxym98vE70Ca9u4Mz78X75P+jhxyo/OSNqrgZTVL9dOmuI8xWS8wuylE+BA1IVNgCmQqfLBMrPH+w6Nv62LO47iEkmSiAn7BRRcz/Gc8jb3c45oDXAaZW35w1ec7jWmmoWfqyOKMrxvfpIJUNIBW71fozr0B4+VXIzN+Lgs+i/wpT0IiK5sFNs+nMvUDlqlS3ZJSk9PBJ5/s3oZqrKKfhf/mfh9TcQ8Djhf/m7ugC5xrJORIeTihCyS7Fyir+keIpT0Rd9dT56cCdP+5/zkwilBGtDndISgJvSUuljnPypeu8w9hYUN+G18QVjgpvEeCt4YaQxhq4dFIPvFvKJd0C/YzfBtf1cXiAobj3qw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(260925021311599003)(10067099003)(56012099006)(261028144727099003)(260925021911599003)(260925022911599003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	a6tSGM2XSRJuCl+mt6yYCk9ENlPezVo71NQkWGweesRMon+jgOiFwTXqJtSJLesp/Shxk2XVFlZmxQtS4rmII65Dv7O6k5G0PdmVxjizgNCvtkcmt8p+5ktjzpn5+XjA01yg6YGpFRm9Z0zyepjc/N40z9xpwxec20t2zXSn7b6QkbJkWGlyKUH883P1sTUqeqv0mb5P3hU51AjrHNMH49QCp6xo8eEtdCP93VDZ4FrD21JKn1VX1Ht0UPjQHaixGk5VJZikQtRWFf4N6nDCpVDbmJVRbzP65GtjSG5jneuDFgB2nh+EgIFv1o7XFv/NgUcYejAl7TSGl9/tBDGj0uLwP8yFmsDOSf7P6Kb8fdNVRg+YlbDMwXSmqrDirEm3MNQ9H10fyMxdlM5VhGrdE6AfXJJu16TJvDfrf/L/5cnVk16QQqXJn8CrOWIe6ZAQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:35:48.2336
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be346e28-f269-4090-c25e-08df56cae1eb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF00026957.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5616

USB hub requires longer delay to get out of the reset to work properly
that's why use gpio-delay to ensure enough waiting time.

The USB 3.0 peer describes the same gpio-delay reset provider, but that
provider is required only to initialize the USB 2.0 node. Mark it with
post-init-providers so the USB 3.0 node, a child of the USB controller,
does not pull that dependency back onto the controller.

Signed-off-by: Michal Simek <michal.simek@amd.com>
---

(no changes since v1)

There is dependency on:
https://patch.msgid.link/c552d657b81c55f0ac2ae78b8d8abbde5deaebdb.1795095853.git.michal.simek@amd.com
---
 .../boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso | 14 ++++++++++---
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso | 21 ++++++++++++++-----
 .../boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso | 19 +++++++++++++----
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso | 14 ++++++++++---
 .../boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso | 14 ++++++++++---
 5 files changed, 64 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
index ffc14b1f871f..d20b6ea2ad0b 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kd-g-revA.dtso
@@ -3,7 +3,7 @@
  * dts file for KD240 revA Carrier Card
  *
  * Copyright (C) 2021 - 2022, Xilinx, Inc.
- * Copyright (C) 2022 - 2023, Advanced Micro Devices, Inc.
+ * Copyright (C) 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * Michal Simek <michal.simek@amd.com>
  */
@@ -43,6 +43,13 @@ clk_25_1: clock5 { /* u92/u91 - GEM3 */
 		#clock-cells = <0>;
 		clock-frequency = <25000000>;
 	};
+
+	slg_delay: enable-delay {
+		compatible = "gpio-delay";
+		#gpio-cells = <3>;
+		gpio-controller;
+		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &can0 {
@@ -115,7 +122,7 @@ hub_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -124,7 +131,8 @@ hub_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub_2_0>;
 		i2c-bus = <&hub>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
index b82a056be2f9..b3084f44a4ca 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revA.dtso
@@ -2,7 +2,8 @@
 /*
  * dts file for KR260 revA Carrier Card
  *
- * (C) Copyright 2021, Xilinx, Inc.
+ * (C) Copyright 2021 - 2022, Xilinx, Inc.
+ * (C) Copyright 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * Michal Simek <michal.simek@amd.com>
  */
@@ -77,6 +78,14 @@ dpcon_in: endpoint {
 			};
 		};
 	};
+
+	slg_delay: enable-delay {
+		compatible = "gpio-delay";
+		#gpio-cells = <3>;
+		gpio-controller;
+		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>,
+			<&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &i2c1 { /* I2C_SCK C26/C27 - MIO from SOM */
@@ -184,7 +193,7 @@ hub_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub_1>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -193,7 +202,8 @@ hub_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub_2_0>;
 		i2c-bus = <&hub_1>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
@@ -221,7 +231,7 @@ hub1_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub1_3_0>;
 		i2c-bus = <&hub_2>;
-		reset-gpios = <&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 1 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -230,7 +240,8 @@ hub1_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub1_2_0>;
 		i2c-bus = <&hub_2>;
-		reset-gpios = <&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 1 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
index 4dcf92a2158f..fdb6eae87eb9 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kr-g-revB.dtso
@@ -3,6 +3,7 @@
  * dts file for KR260 revB Carrier Card (A03 revision)
  *
  * (C) Copyright 2021 - 2022, Xilinx, Inc.
+ * (C) Copyright 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * Michal Simek <michal.simek@amd.com>
  */
@@ -78,6 +79,14 @@ dpcon_in: endpoint {
 			};
 		};
 	};
+
+	slg_delay: enable-delay {
+		compatible = "gpio-delay";
+		#gpio-cells = <3>;
+		gpio-controller;
+		gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>,
+			<&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &i2c1 { /* I2C_SCK C26/C27 - MIO from SOM */
@@ -185,7 +194,7 @@ hub_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub_1>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -194,7 +203,8 @@ hub_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub_2_0>;
 		i2c-bus = <&hub_1>;
-		reset-gpios = <&slg7xl45106 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
@@ -222,7 +232,7 @@ hub1_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub1_3_0>;
 		i2c-bus = <&hub_2>;
-		reset-gpios = <&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 1 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -231,7 +241,8 @@ hub1_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub1_2_0>;
 		i2c-bus = <&hub_2>;
-		reset-gpios = <&slg7xl45106 4 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 1 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
index 52954761c9f3..09ed585cf91d 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revA.dtso
@@ -3,7 +3,7 @@
  * dts file for KV260 revA Carrier Card
  *
  * (C) Copyright 2020 - 2022, Xilinx, Inc.
- * (C) Copyright 2022 - 2023, Advanced Micro Devices, Inc.
+ * (C) Copyright 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * SD level shifter:
  * "A" - A01 board un-modified (NXP)
@@ -78,6 +78,13 @@ dpcon_in: endpoint {
 			};
 		};
 	};
+
+	slg_delay: enable-delay {
+		compatible = "gpio-delay";
+		#gpio-cells = <3>;
+		gpio-controller;
+		gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &i2c1 { /* I2C_SCK C23/C24 - MIO from SOM */
@@ -159,7 +166,7 @@ hub_2_0: hub@1 {
 		compatible = "usb424,2744";
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
-		reset-gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -167,7 +174,8 @@ hub_3_0: hub@2 {
 		compatible = "usb424,5744";
 		reg = <2>;
 		peer-hub = <&hub_2_0>;
-		reset-gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
diff --git a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
index e919155bac9d..50f451bcc7aa 100644
--- a/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
+++ b/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso
@@ -3,7 +3,7 @@
  * dts file for KV260 revB Carrier Card
  *
  * (C) Copyright 2020 - 2022, Xilinx, Inc.
- * (C) Copyright 2022 - 2023, Advanced Micro Devices, Inc.
+ * (C) Copyright 2022 - 2026, Advanced Micro Devices, Inc.
  *
  * Michal Simek <michal.simek@amd.com>
  */
@@ -74,6 +74,13 @@ dpcon_in: endpoint {
 			};
 		};
 	};
+
+	slg_delay: enable-delay {
+		compatible = "gpio-delay";
+		#gpio-cells = <3>;
+		gpio-controller;
+		gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &i2c1 { /* I2C_SCK C23/C24 - MIO from SOM */
@@ -146,7 +153,7 @@ hub_2_0: hub@1 {
 		reg = <1>;
 		peer-hub = <&hub_3_0>;
 		i2c-bus = <&hub>;
-		reset-gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
 	};
 
 	/* 3.0 hub on port 2 */
@@ -155,7 +162,8 @@ hub_3_0: hub@2 {
 		reg = <2>;
 		peer-hub = <&hub_2_0>;
 		i2c-bus = <&hub>;
-		reset-gpios = <&gpio 44 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&slg_delay 0 10000 10000>;
+		post-init-providers = <&slg_delay>;
 	};
 };
 
-- 
2.43.0

