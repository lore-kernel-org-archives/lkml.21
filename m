Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739217;
	b=UIW3h1O+k5QKDdVkthI0SUQrCLi5z9rpQEgaKgYAOSVhwnE1di36nmZhFGshYVux1VAP
	 ya7NpvjBoseb7x7sxBkKYO+H8+FkuV2R896AmARdn8ZrzZ+YC7RS4E9lbL7oVqkWQZn6E
	 2SL+y84pBtAAb0sssxq5AqGOVdKYrbEULomQ9JfntHevqKnvYjhkahRFVJDqobofYjemd
	 DWQBbn1tN6taGD2Gf/mwAijrifN6NinpPc+aAhHmySGNYu50bKQ2UfTb37AbU5l6+KFK8
	 1Ow1TGWF7iUX2T1t6+o4KBcHrynph9KbvmxCpENnn+30lSuzmKgcGnLP0GKn+e9RmcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739217;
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
	bh=FR0QvdtaC9dmgh3wIUU5cAMRTBkJfDCReJjI8Jmg8KE=;
	b=OWZwj4j65rO2K1YmfeQ0bRdDYQOcZl7YVBXjLOTB+JMqi0iYEhL746Zw0amlbw5b2Hlm
	 J6orWcHXinWc6cayQoJxKYd19cb2f+JKWvwceMDEzM6szMLw34uL21gjUX/qU58DEYzLz
	 7bJZHCOLIhvotFmlJ8w5HjErjX0tGYvwLiX0hDJkl+3frDYAkOtbj+zcC+uPT/wrtkck+
	 Axmg+dbL9Dk5wIVq/hdNzCQm4Us/u7g5DPHv/7Yxx6shM8WuFzVKzqYBocZ0+Ilenrbla
	 Lq7DTIWcyE128D+YxBc5n1cl0nXHOMU+hHZpY7gaCcAh9hnEqZmo4y2UnJPGsrGlqfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JyL4qzs0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.40
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010040.outbound.protection.outlook.com [52.101.69.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF52A606A6A6;
	Tue,  8 Dec 2026 14:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF52A606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=JyL4qzs0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vPonHXYwAQdoOY67IayxYLnKsFJGGw69CqmoZ+CgItLjIVpVKCHSSaVXFw3FvAK4pybcB+fFvb7DMjjHP0ujNMAM8WqY8PweEzsbGuqr8l1lOOB9Q7H1cSBpvNHn9fjYR/Mj8H3mMPU5yATpROQN5mHfpFjztw3y9M/C7cD8Om+afjswq+BlVfnlJyBDl+7YUxd8V95NbXlMXXulrIw1NVx4fkuonbErQSeuUG5iillSaow1/gvEQNQmNVWJbiKb+GTzEemMI2fYV6Ha+ER5JSQQ1441dpWLsWFU5i72gENTUfJDXxVYcuMeyZm4NF1EYmOVKMHfd5f0X2kFP5HEHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FR0QvdtaC9dmgh3wIUU5cAMRTBkJfDCReJjI8Jmg8KE=;
 b=qpNPrM0WxubmrhZYjY3ZjRHCqZ0QrmAB/EV9XcKZgHpMAzEUuv3su8+rVgOxKREagvKP0M4MJQb3//Yn7E2cjfrOUB39ZW83LKvXHOK4jka0V6aG4tCmv88BHQAJRzHWXFGUAlOYMJHQ+VhE2SF5m7K5fP/apq9nXg8n8JheMPYqnVn6RrGedWV1D6xiVirGxdoyqYeQkisPZF7/OwzRGNouw1G+aPQT7dIjf9kGrA6oXupOFZu/4x3QqcXrmsYtv5fRmd92z3R382qpiA51qN4p7QUABp9Nc0SCLaSUIGJyhRrOCf4icFs8ANvFgtSPb6HfsqiufX9W+I41lwiDhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FR0QvdtaC9dmgh3wIUU5cAMRTBkJfDCReJjI8Jmg8KE=;
 b=JyL4qzs0IoVUSQGUi0T6+UD4NzbE+LywqAzmdGNuDaAHGmFlCNGZkSRXscMlllPJid7niUEU9Nh88OEzfR0lAHZD7xQd5jCOJsXk+x+P0I/QY2bzWkiRyodw6Pb+WId6N/RANwEsJkFXpdPDTSzjECTLtwhb6+FIR3v5J0wdQSqWjsjmscZfmmSDouayvbb6kS1Zw5VHY+Sg/U2Rfd/cUd+8dU56dgIK2EvtVz49Yuzo+bBpkir9E5/C8oPAkIQHplRZSe7uG5ko2+hNO5tcoDCfS5kYHYAjWzqqWIBzAAK4FL+r8ti2vS+mmqGw+fTiQV6AcpWdLqELNP3xNOD9bg==
Received: from AS4P192CA0031.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:658::24)
 by PA4PR10MB5636.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:265::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Tue, 8 Dec 2026
 14:13:32 +0000
Received: from AMS1EPF00000099.eurprd02.prod.outlook.com
 (2603:10a6:20b:658:cafe::50) by AS4P192CA0031.outlook.office365.com
 (2603:10a6:20b:658::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF00000099.mail.protection.outlook.com (10.167.242.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:32 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:42 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:31 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:25 +0100
Subject: [PATCH v7 07/10] arm64: dts: st: add TAMP backup register in
 stm32mp231.dtsi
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
Message-ID: <20261208-upstream_nvram_reworked-v7-7-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
In-Reply-To: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>, Srinivas Kandagatla
	<srini@kernel.org>, Russell King <linux@armlinux.org.uk>
CC: Simeon Marijon <simeon.marijon@foss.st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Patrice Chotard <patrice.chotard@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000099:EE_|PA4PR10MB5636:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a3fab82-fcb3-431d-fc8b-08df553570f0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|7416014|22082099003|18002099003|11063799006|261102123227099003|261021121427099003|261009223027099003|56012099006|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	AVwxdFWB0f0EZ7w4vNwYEUPal/kzVI0mQpbF91GzIO8lfJZFPGNU9K5ZH6sfBEruIUI3q6nMlpk4NKGwVlbwp6OX3d2oBVmiGK+Yjtxj8u8SB9+nUC9Hsm7uL50RnX0S4gWKlRzXsWb5PjUI/e5dScIrNS2QFLsImEtP8aIHU4aM11rvwTmFGR8kVTHtXp1Kdw04gA0jwxx0TxRVHum18731Oe/vYGCT6zLT6iHDB+DNOsDLJ0H3EJyKEFL+8sR6/nRE8nignRvqXtazy/gStDs3WtyT2bYbs25r1LCbg5uFGuCw/SqOjWNoD/IEleesHS21ZEclWXVDav/9Ej/+PHfYMRBjEgi1FTz7FzERWkRcz8uMPQhCGFOsS1Gt5Y9kVmOH6mF/1I83mXeeTEGpVMO3B/POPoslDyOBfnDsYUAkxoMPG37iLeAY9wEDqB4/v0Am0wCSNOhcsO8gZRbs5GZk/8GAEVYRCCX7b+MJmWIknkJT65EVHqK1+6Xq0RHPOBO0autTWOTLuwaTTIO8fHRK1gBJFzZf4Rdeya8W/drKAKCQYQRUiCC8Gx2Um6JEs7cPNT6FykC41w1ymS3mEyemciiCdq5TauncWKplZ6gswFUmf/BYE1m8Rf3jw0JihDHOgd5bRpgHaGFpZcL+A9YXXEOuFJg2VlJqgHbASlGOB4V3Yb/z1Ak9Rv8CoXSfeFlHLGkCNh3+lYBPw4zItw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(11063799006)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Jo05aJo4NtMqzYdXhXZTrCW6X6Qtf92aVM+nifs5s4grkZXS5L6ecMhDyW40vu194W2BRgahqLrsfDfAG2JEi1aW1nFZ0Rq64QqxCUbu188XY058eRLn1CBAsJgd2XMRwrTgohhPUs0TDgwXibaDPBCeU4P66OXPa5gahyfPKzsyOSxGmBuVT5dtqF3e2lvbjwV6z2ZTa1b+9ygmUBTFnK4ZRbitVoa2aXNwXJFOMzkwbctjn3ZULLI53mX6fok63XwIyqOHy/uBxHMFkEdhr7b/KT3I2rnIr9K2YJ+6x/PRI9fV40yqvlceipBEEWItnTsu11wF37JmKKXttP8YbLG38xiryLxrCIRLCD2yW9URDOayuUFtwHaKTbXw00Gze+/KDTtTgLCGC5wzgBIpCtqf9BkoGW2dUE+7sYUEIX+QUIdrpJVgNiVNM/wgkzeZ
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:32.5466
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a3fab82-fcb3-431d-fc8b-08df553570f0
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000099.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR10MB5636

TAMP backup registers allow information sharing between different
software components/execution levels.
They are described individually as nvmem cells.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/boot/dts/st/stm32mp231.dtsi | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/arch/arm64/boot/dts/st/stm32mp231.dtsi b/arch/arm64/boot/dts/st/stm32mp231.dtsi
index fefbf6f4f153..a1392aa9cab6 100644
--- a/arch/arm64/boot/dts/st/stm32mp231.dtsi
+++ b/arch/arm64/boot/dts/st/stm32mp231.dtsi
@@ -1265,6 +1265,37 @@ rtc: rtc@46000000 {
 			status = "disabled";
 		};
 
+		tamp: tamp@46010000 {
+			compatible = "st,stm32-tamp", "syscon", "simple-mfd";
+			#address-cells = <1>;
+			#size-cells = <1>;
+			reg = <0x46010000 0x400>;
+			ranges;
+
+			nvram: nvram@46010100 {
+				compatible = "st,stm32mp25-tamp-nvram";
+				reg = <0x46010100 0x200>;
+
+				nvmem-layout {
+					compatible = "fixed-layout";
+					#address-cells = <1>;
+					#size-cells = <1>;
+
+					boot_mode: tamp-bkp@180 {
+						reg = <0x180 0x4>;
+					};
+
+					rsc_tbl_addr: tamp-bkp@184 {
+						reg = <0x184 0x4>;
+					};
+
+					rsc_tbl_size: tamp-bkp@188 {
+						reg = <0x188 0x4>;
+					};
+				};
+			};
+		};
+
 		pinctrl_z: pinctrl@46200000 {
 			compatible = "st,stm32mp257-z-pinctrl";
 			ranges = <0 0x46200000 0x400>;

-- 
2.43.0

