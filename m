Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796739225;
	b=m9tT3thwLL+sWrv5xC/pTQuUTAzExVfUWdhaqopNPMJjVm/eEkAY3UfNq/bJqbnxAkM/
	 8lwmksBK+cLVsxEln2ai0rhGaQH7tomMJTNDM0qUioaq1Id9A6V0vTCRqpmN7rhLEo0jW
	 QmmXtVXpOQhMSjYeGjDfNjH4WxMPMJGew8dUeqyT5UUdCGLc6spCdcKZaUTNpSIq3rRbJ
	 bXqeNp80jMCouQrZiSY0NmizCuQ0sPwZeIP3BfeelmRuNsvYU4eUcv2OXzgBQjScpki8B
	 zbvDRJYFaiahwnYbgemZH7hHsWrV4c0TqYUpoyc3Zvq7N+EWcCZB3fnArjT5bIem/Tw==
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
	bh=jMmNq4+1xyzw4wmTLzWZJG6dBnkRD5RdRawc1OWO6m4=;
	b=jlc8na/yOoOXLlGzpaH1j2Xp1K0EXP8xIpXsJLs/0KxZy8A6E+/IycgxSez2KZmyAk+A
	 dFYMMP6DkGpPeOb2lohv/Ke3wy5znAzji/tkce/ZPcUY+S6tVpgklQSCZAI0x9jyY7m5R
	 t3VUv/qXV7zynMrBmuKcSvQi9Nro1ZWKFtaORFfCEcX0YD9mNXkXVtdCUa6IFFwFUqjeK
	 /TkQo2OP/Z0YKeFV8ObTZb9NjYzI7cE4VxL+LITVHFv9jiWyeYn6qvyDobGYwb4jBdCC/
	 9KvEoh9ZnIC7Z6V66o4fghisMpkUIjzqWv5gpRvJ25lg1fqeYEPEIRZnNf+bI32hAHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=POqqTZXr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.11
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013011.outbound.protection.outlook.com [40.107.162.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380F6606A68D;
	Tue,  8 Dec 2026 14:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380F6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=POqqTZXr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hVVK0sWlCW8vFfKIwqvxj5e3ByZLiqcqDjrIWIDzDeokXON9w1SX33Os6xXtM3NYr0ikCG/aSJePRz/JR+0mLhIIUTbNT5kKY4T2Mw9ohevVMskUGn1EsgI4SkM4Q9jEyNKjU92CcrDwPJZxociT7ZFJKh9j0G1QgL4PLmE9iphFvZznjY3iU0JcRwr9NFwPeCrJXYK7c0zWwCbUaZrWAUXUS7D9YK4gqWVITxpu7aPiD66WomMWsx7IblgVQ3Z1Te/skmGzWOaRWc4Kh6oQXPAaBV2hAHbZ5yQaMImHUDHhQfh7qACiVKM/10HMEAUlSPSag0pBe+1Dwoe3J67yBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jMmNq4+1xyzw4wmTLzWZJG6dBnkRD5RdRawc1OWO6m4=;
 b=bXkeKITrtnTj8t+bQR10stcKVbBCMZj/64A70S0rzHHrduyvW3tdTyi3eBIrhLenXGnpah6iVjsefxYUwW5I1YGdOJ/s9D11Zc0CMbkQFW7yGepukl23LUDhbuuipjvcjaw74uSH8d9oucfh4lLYbeAHbas1eAACmUZ5QJR3X2JpT0E89CeKDAeq7lQBg0NT0XhgSzQYCT95FmAKbwnKzfpTwrRDlILNhW5WVtAA+uDWPh2Zp2uRFXd5YpH4tAXU0R695GVtw3DBKjnYLjXM0sFUuM8sh0mG2Gdvo4h+I03ZFlGGkbrTN9Ic9zmD8bdcjFj0cB3RST8ZXCWsyN6yRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jMmNq4+1xyzw4wmTLzWZJG6dBnkRD5RdRawc1OWO6m4=;
 b=POqqTZXrXvW102DmnLOSZA9OnmqH/e7xonJD95UweXxhfelvguYBIt0JQpqhXNbl606oAtXVMJoCIough8OCPmVSbuESI5GfXy0fGDrFBI7c5uhrFQpGzHQHjQ8zID72oYv8gu4YAUL9V5rkYwSKXo5jKpZ5Lup/AbPbf/s3EYBPQeLQcrkpCNF9jrf2svwkY3jnhZdunTCfLNEsjujh61kxIzg/+Sn8E4lq2PxeBaCZNENGmHg0SvaS1h3527xzRV4Whrtqsz4CAz/DjkXwI9Gjcup/F3EL/E9tZFvcuEEkEgfO7m3eudNlAWH0EVZ2eNGi8FB/WMgOtlDOF12y7Q==
Received: from PAZP264CA0177.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:236::24)
 by AM7PR10MB3953.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:17a::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 14:13:35 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:102:236:cafe::58) by PAZP264CA0177.outlook.office365.com
 (2603:10a6:102:236::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 14:13:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 14:13:35 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:14:57 +0100
Received: from localhost (10.48.87.93) by STKDAG1NODE1.st.com (10.75.128.132)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 15:13:33 +0100
From: Patrice Chotard <patrice.chotard@foss.st.com>
Date: Tue, 8 Dec 2026 15:13:28 +0100
Subject: [PATCH v7 10/10] ARM: arm64: defconfig: Enable NVMEM_STM32_TAMP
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
Message-ID: <20261208-upstream_nvram_reworked-v7-10-d525bdd0b66b@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|AM7PR10MB3953:EE_
X-MS-Office365-Filtering-Correlation-Id: 26879370-32d0-424c-1f9d-08df5535726a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|7416014|376014|1800799024|36860700016|11063799006|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	VcSWnF7kUFWMJi8pVWgvS05Ofj+PEOoDE+Inc/x4rR7HLJgUzg4uNhJN1tetmrasIwhnStIgBiJq2L1ESf46k2KLiBIngbr6eGLilWA3WiNxFcB7z/cXlNzZzpH+WC+PtXQLLXy68lhZiWuyQvBmi8H7CMusvm44iT3KiDpCAJx4AJoyhSwTYeVja1oGuTRMC5kW8za7sCBXOXyqM6pqHl8dROotDB8NXcu7kqkYE78AC7Hgxvzb56fouP8FsVffdSYE2snGOPqu4vKc1jQkSUHYvi6XAkIHiWX1LI0RozV4M7Tu5XkYxnv+QsR2NkKh4DUPjvdZAA1lxxCQLVM0JVN81+Omy4NaJWeBenYfAFTGuYk5WoXm5N9URhoJK01Vx+mzjCgXnCaU3peGZlUW3v/xEkSMHJwrM+9SHk7tazVksw7uEiUv2tPZAQ6zj3RB1iQvSkjMiu5asoHUiZUZh40++zMZ45PBOs0zEcbeQYNH5UnaHVq+SA4mQiO3Gv6EEomRjp/t+0qrozf6wbYGAENrVwoZbd0HCCUcCECPpzjMyWl1Xw0wfY+frzflKdVW9D9zde/5fD/JWTiN9LvnoycosmtgjGIXXKruSe96IfGZpgJN9x83dB+5Vinwudpn1uxxUQu7vO1QlMVuc1VeFqMDeobyp3tCHWyTwHB/60BW5e3Vsb6sFo3r2nsOu+yksa26D64LE2cMmrHr67pV7w==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(7416014)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nHAQ9nmqwARP1IdzIFGIpUNd+W+livhLG7lcKcqK3EF2raj10rFeyLY8Si0n9bPLo4F7kL+a3pn7PBTTdZxexzXXYd9L/hrD8fMOnmFfqInCZ86i0lAAq/1Iq1fbzO33sQQMuIExHyHQDpoxtkEA/CKjOFbdC145PVHSmRaP8Ecu7BMTajEiGVwRvAkpV3L5tJZukgp3WqaN+mht4UizglxzvxfaLRl299xm/iGokHuvEFN8NyAIz0x1EGjM8bv/6E8ipOFaRfrDMnyQZDWXrU20NWwZaS6yKPosE7M3IQeMdv81oEYa4ilu5XXqyAfLjlCzaSN6JyZJ+fsYlNNpFWqH4vCNEd5OHJOzkAEJcg/jxrQ82HaEhVtqOIadRb3aYdPI8EJE1AyyH8l1uTmXesOaBPncglbDZZ6pPKMw2opTHLB3dMaMgva+nk8Y+nHh
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:13:35.0683
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26879370-32d0-424c-1f9d-08df5535726a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3953

Enable stm32-tamp-nvram driver as module in defconfig.
This driver is needed on STM32MP2 platforms to get access
to TAMP backup registers.

Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21..42c06ab99123 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1737,6 +1737,7 @@ CONFIG_NVMEM_ROCKCHIP_EFUSE=y
 CONFIG_NVMEM_ROCKCHIP_OTP=y
 CONFIG_NVMEM_SNVS_LPGPR=y
 CONFIG_NVMEM_SPMI_SDAM=m
+CONFIG_NVMEM_STM32_TAMP=m
 CONFIG_NVMEM_SUNXI_SID=y
 CONFIG_NVMEM_UNIPHIER_EFUSE=y
 CONFIG_NVMEM_ZYNQMP=m

-- 
2.43.0

