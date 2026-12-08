Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739225;
	b=taYs1L+u1JO9XJO33f2hAK8Wmxnf+n1tcVB+G45q6IJSBxv0KQ6YS1lYO8vZJrTabpbZ
	 gTpuynD95mFWUN9mTJUtgB4SHWwCD+rV6MejDBBKAwwf+usCuwkWrMskfi2wHpyiLB3QV
	 mSsz61UfJpGNzZ4vYtVxw5vPraznDFZUFzNzyo9YQofxEIzQZt1AcrTcVKmulNorJdFko
	 yCZD9g32gJ/rCbqyE9MSitZ7tY+zML7Ss3Nm3zwi3Muvpbpbu0/lybvnJOElMDV619CzL
	 QxME5hvQCc5XP1sCggma6zrbxihIZB+BmyLk1s7PD9ubD/KYZVYg4P8TGzd+oDXHC4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739225;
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
	bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=;
	b=VPgJD1co9jokRFL1sA+HSEnqKKND+8mqLD/sR6eCD5rvhkUbOUyxXYTXIJ65RWUDZk93
	 E+M2FlwmFB8cs/k/PgFyIHQouQEug9Ezooss2ds/aThZ5wKmU4hBUGPG4OuZaNxgnpKbo
	 2oOexkjNnXF83Wz1pXTMyMnSsb6gCpRVusPefj1o9lvXY0DSnL3hm4pMNFgdm55Tk6Aqx
	 VsCaODb5Izbk0GWZLPOHRLX3pR89G4TFqIrQSxlkxnbJDG4G49Wi7pFyQWXHkSq8qNu8t
	 wWgizKqZCTMAqPqIGFIr10MPFZjFkC+ubh8AgC7nqLyVHxhI9nNKz9Md2Lz6yy7F2og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="c9eHLp/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011041.outbound.protection.outlook.com [52.101.70.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1B8606A330;
	Tue,  8 Dec 2026 14:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=c9eHLp/R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdRzzT4lTnd6j02ZJZYfOLMEZtoc+O73l3URAnXwYA/+W3tjnNSON5i4nVIRqmYPNVImnRpfYb+kpv81U6SfaKWpFORiO+u/d0aWkt/d1ZtyfFGnnoAZ/ANe/UjVVl7cNnHY9wU03TeSk1zDMEiFxdEM6jLaptK8N4s1Bt5lP7wTR1Wb2BAwbW4zy/XFLD5GmcukkH3f5MNFVWFhPB9nyAhjtIXncuvtU3YDQ60TDcXpPDYktoATO1lNhG11nD5+BQhc12Q6DTF+wMyVGxI1uM3RuHDkzwU5o+Bha4bDwW6cD2ay/BshBsb5Mr7KTKU/ZTxu8PrMMJ+ZGLJf6PTy4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=;
 b=G1zBWndKZLJAq9VWk/DsXFjYYniZgz5V7TedrPvPnQpaN8+P5RT0T4VPR2WZx2vcMzLEDDBOgO7FhphI4zxtll6kWv0s61jI6pmYITfdsH3QbJxNMHs0vHcADQkL6hiViafeUHo8UOyumKS3DiFaWRhD3tU29A70xLqtgGBcSpd/lt8A7QbM8HUKbM+SlyCj97Qs0n8Hq/QFO5txTnJOgglf2JTBQOcrG6RVks/cgSpz8PiJxn6BH1r9YibUk97ZBG7xpJ7ggXiZ1konOvO4cG6kADHmOF7OdlQICXRIdxVV9V4778VHg8SE9CUbXFyo8unNQzo/52xbh9Zd47VZtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5VXzf4Wa1lhX2ksPd9/hpcbYb6TN8p+z49lAEiFxys=;
 b=c9eHLp/RWn9RA3LFfE/NfbQ+vFy4WCx87iYkz1YCHJa9KKRoWHejnPi2vT6WYOnevY/SpymHSE8VwSjhmZYuzg5oSQ4TO1ECfQfzmRlYmFZBVhSc0klkvGOvTxQOZ6yROto2HvyW6xkEQx0rYyTEFDSC81ikrwS9aW7W1W6emuDTiuKCE94y+ALTIG7ycVfy5zf12ognxFBmNRbnO1J/hCtzVEJkVsC1B1RkdRa/f9vpgc77ngkhHUNHAxS1UksPwOUVT9HA8wk9x3zJLVDVgrAWYpkmT2HWdBFqhwbhhFfpTtnM9yT5paCzKwmLnRNEKAui+c+PtWnMT8ig8cuCdQ==
Received: from AM6PR10CA0096.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:209:89::32)
 by PAWPR10MB791956.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4c7::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:35 +0000
Received: from AMS1EPF0000009D.eurprd02.prod.outlook.com
 (2603:10a6:209:89:cafe::2b) by AM6PR10CA0096.outlook.office365.com
 (2603:10a6:209:89::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000009D.mail.protection.outlook.com (10.167.242.74) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:33 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:43 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:33 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:27 +0100
Subject: [PATCH v7 09/10] ARM: multi_v7_defconfig: Enable NVMEM_STM32_TAMP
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
Message-ID: <20261208-upstream_nvram_reworked-v7-9-d525bdd0b66b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AMS1EPF0000009D:EE_|PAWPR10MB791956:EE_
X-MS-Office365-Filtering-Correlation-Id: 3dba1646-ecf6-4e69-e20b-08df553571be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|7416014|376014|1800799024|36860700016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	jdDCMfL01cJ3as5KhXotxg4U9mur45VdNDhlOO4DFrLc8+HyVgy0OApoT1uupgLOhbGw/bfMj8JCaHYWVotb2RXFnQlJ9znF2td/F2Bz2ApN8rF5Qlz3y7blkLH4xIdUM4GDOUplww90a6hy68Y8AoYOJZGgvzwPu/MDsjktSWQd2yWaxWPzSmI8KeIoWdMDMkNb8y8xpS7Iyv5Tz+1RkunzHPfrYbaf9WGg5zbHDUqe8ShAuvfjSDf0PWa5xYBp3QpudinA8WKUM9cZtpAAM4lwLjxtVGdFzs0GXvP7C0+7s5chIKRCWCFFCHfRS5YbH7k4zqiTh6dKm+Ay42uHxYspiudQxQ5QWUpLCRpiCZemUkwPkvXceexn9GnB8GJ4RWlIawTQITumEcxhvoadGaleBFY+a7iQYevn0lVP4/0qrQVimQS2+J97iVPTuBXKPTWMhxqwyaeNu60vgh7WbhNA1vblvR7wi4u8NY4OQZQlAutBDHZpjpbl3V1TugVj9yOBVzBING13zTp9cTbzIGwSsCCEFBB/vlJ8f0/30UKb/Kfn9UZQuU3sSro3STyTD4wH8P1WlxNsgQT1VJooTm7dsLEwhfNBLPE8gN2l3729LgAo2ULnKQvl78KPQGNzSS+AIyX/JoIoxgtEsKgLGP4AhVi9LSREewdt1pivs6/MCDWJLtg5ismJDUdxVjs3hwr6wkThaQMA3CMjB+XtsQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(7416014)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W9SdgoZiE2iZls6rpiS09p1dMdTGw3bIPJYEitC9NvsNO0Jk2xBBMZ7ZDGLY4ED8gVc5DSyNWynXlzYNl2fTWlfskKVoDDWB1cGlG45mpj7FEJn12Dojh5cLsxVKUNP3ghqG3NiKkumn/oJnQFkQg4PZ1xoL3RewsNRHOeNz1Iuo8ZhJyvRLSF54BD7xdyjtRTbA1u2LQvbvBSWT4W9txfu1Veml6V8Lazpwl1xcT0NgmKT/wC+yDOpQf14gjgLedypNYrRNmJ/HziaOyQspI7UdClky8uJibp1SwWbN5MXW6qsd2AWoFZ3Q1T4goO/4wBtOUcSXntuMRZIgTL8sK5nurVRM0S6AwQfPVTjArH1YP7toQ0DLfCRc6S6+8n44jsBZcx5tLGYJX1S7TKI+Yq7LcTMuJBy+hZr69/cvCeRobTrSeMauoW+nqnh6j0cg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:33.9074
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dba1646-ecf6-4e69-e20b-08df553571be
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000009D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR10MB791956

Enable stm32-tamp-nvram driver as module in multi_v7_defconfig.
This driver is needed on STM32MP1 platforms to get access
to TAMP backup registers.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm/configs/multi_v7_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi_v7_defconfig
index 069d5a49f01c..5dce10ccbfc0 100644
--- a/arch/arm/configs/multi_v7_defconfig
+++ b/arch/arm/configs/multi_v7_defconfig
@@ -1260,6 +1260,7 @@ CONFIG_NVMEM_QCOM_QFPROM=y
 CONFIG_NVMEM_RMEM=m
 CONFIG_NVMEM_ROCKCHIP_EFUSE=m
 CONFIG_NVMEM_STM32_ROMEM=m
+CONFIG_NVMEM_STM32_TAMP=m
 CONFIG_NVMEM_SUNXI_SID=y
 CONFIG_NVMEM_VF610_OCOTP=y
 CONFIG_FSI=m

-- 
2.43.0

