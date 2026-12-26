Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256196;
	b=OuaqmUnt2q2iWAW58M/OBA+iIdI6C3oObEJ1ER7TPE6pEUIYEp6IFi/CDVPY5OLwRM3d
	 V08YmDTiRchEHNThbSAgIGCXWKBWbM44DOTORFio5mJCkBJu9nWSSHcGjuJSGpvXBWq5M
	 aI2KFOi0lTLCc/+szsnxE0dCgmFH+AY9aBQf/1u1J1Xg24RMMth4Aw71sidlpwd3zmBCI
	 JLz2UfLfHXjAzAHHJ7qzPoKe3i4QJue0BxP44uUtavqvJhVVeo/V9Z8BMzxA9Di0Nk5m2
	 gox3uRArCSupDbujzTgNmwR9T+5LmE6yXWDc6aNY+IsqSt7YSm/cDAxjx1811do8DMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256196;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ZV+nOlLMYSyuPTMyM+AKhGMDvDkJRzVi20kmnwPL8g4=;
	b=fdEFFwIImUELVBmmv3oJwhJsRvs3iYEeR8S0XhYzhvLn6jhCGyvDnMS7AqvQjds6hZkU
	 2DAy/y/qBJKdj6WJAsBYP7BiaZ+s03ssU0vQtkAHFKgJch8HImGaNZMZaZreYHUp3xBI1
	 ysIHQLXgIe3ZRMHN23txZRChKJs98JjEiiozLbe4umi/Tk7vxpg+staewwi8TbyJQZ3Mj
	 8XIh2sBaGIdgu+MTtusfASNYW8dMug3D6JqvAF/UmzWgNc0W+u5F33Y9POWyWvkroQlUH
	 lS5Yygo7TLVQiIy9qy0j57PSRTfERxEReJgplKmzyfT2UE1DqKYB0Y9NU8m1DvSXBCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3RPv3SK5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.63
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A814606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A814606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3RPv3SK5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jgEWBTuoHfaxYc/DZ9h2kFogdHlM3bppenB8feP4LA3+hC28MDX0W/FI3qcNc5EOpVlR2eMhADGUkABIBp5t9FRpn5qUVpjiQF1ZV1a95d2uIzgQb0TzgbRWMv3MN+zSASh4lQI6aFAWQZGrf34/0S2lMpChpqrttUgkYkQPFH4afPZ8FlCTnM3JRFyhv+LR+RLtA0p+JgGLUAzOnoYwyWyUPivdXrk29MqFIHJ0zktPYsgjoJYNPTUYTcIJSYYBVXtnb/qST0Y3fMzunT+z8EroaLquaJI0ig+cV21mH8xYviDIa6yEN0QQC9f7jr3DfDctiwsZYAJ+Sw5n8pctrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZV+nOlLMYSyuPTMyM+AKhGMDvDkJRzVi20kmnwPL8g4=;
 b=PvYbIBZA/vHyf8zecORemZRYyM/CP58CDU328LBKsIpUkOctQQpHNCaJBUw3ElqcHFeI/kmdpqTao3ZJUrFMgvn5cwJ+Vi9e56ZFD6u2XDSLA4+9e0qV2dnq5yS2pE2eRL5eOFMr6Otqj6Ze1NB9yLTMh0Pk6WLCgb45MAag7y0yvBRFKJE4zoxVfxWEU7pI+FhCr8bLVORrtYiue91Eu4P++3yzAEXg2fbcCGVV/GR6CqwdP/HGxemzamtLa+m2xFSuiOwaBNOndM7+ZQHcw8UJF06TvE8wZ+dxDCrstm0h8bZ+rmpUsCvffUPL074FekRIpXbxGppL4EezcI8Wlw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZV+nOlLMYSyuPTMyM+AKhGMDvDkJRzVi20kmnwPL8g4=;
 b=3RPv3SK5IuyBfHelyG6A/S/6IIn9FygDYUJgiZMgTq0rPX8CCC6JKwUhqXA1UwnGAXxbYr6b8Zga3VZjfMGWHc/tM/6s9cOjzeME15gbgsMtyLkkhHypuIuz8tHOhBnunboq+0VCrw88+wA0FmljghOLpzfbs4zOKubt0DIQTt8=
Received: from CH2PR10CA0003.namprd10.prod.outlook.com (2603:10b6:610:4c::13)
 by SA3PR12MB8812.namprd12.prod.outlook.com (2603:10b6:806:312::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 26 Dec
 2026 03:36:31 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:610:4c:cafe::95) by CH2PR10CA0003.outlook.office365.com
 (2603:10b6:610:4c::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:36:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:36:31 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:36:30 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 10/11] x86/sev: Indicate that Alternate Injection is supported in the guest
Date: Sat, 26 Dec 2026 03:33:12 +0000
Message-ID: <4f20cd7ff75b3328721298d6cd894393e3ab70c9.1798253969.git.huibo.wang@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798253969.git.huibo.wang@amd.com>
References: <cover.1798253969.git.huibo.wang@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|SA3PR12MB8812:EE_
X-MS-Office365-Filtering-Correlation-Id: 820ee3d7-015f-451a-bb26-08df63016e9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|82310400026|23010399003|261223233116899003|36860700016|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	na+O00cCY3W2Rs/eqwBz/hzfg9t1jOAZ3SbeQEaPwiOhF7gVUE7dwzYYBZNGI3URDirLY1maJ3YVR29OAjB1yIB3xLg2t/KEI82BoHBWJTidBLQXrvMmZAK+uvHSflRKdNvfqXhLnK3Z6zdG9azpfcDCMZpvbHwcMCB9pFtPvlAPepESTeqJZ5jsrJuPEzxhu+atBlGvPUe3FqKV0LlAAx01SW3OOAsec4S3TyRcZ/w+Bw7a1Lf7bNw5VC0LzcIqGR0jZQZ71U+Na9ZYfvCgW+IxeTinXYl4gp44EbN2WHJSjMxvK3hRR7Byh8rnDd8z3RFDn1ou9ggILgG0c8SlzVlR6uEZz3c9w3l6d+ibqAWuoHLRypOsVwFEPLwnGPThgdkfS78qrD3eYjhYD0woRrprn8apu1v01PjVtvHedpFc1/FxY7cUXn0Vwog9Tyq6E6MzPt7W6VqM+5jXecJQH8CIUARwHDzHi5zhnrIUPwxrq6NhIUNl/j4Q7gl91ZJuWfhY/XP1AonYorA7TytiTnnP+eOtIvmv/yDM7y2NFLir4MG21j8LGVGE29ixtRqq9wFdBWL9zXqXrH1rgQ6o2nJf9wHLSzco7JCB0Vc1x6KNmbG4DMTpR5hY5aNajQY3p6FWIr2Mm4ZpHcvGq8B1QwjAlVh7BkLCMOkSHOd9AnGucoKTW12xCner9AYW+O8YsNQB5kJEgOXDG/z0njpviQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(23010399003)(261223233116899003)(36860700016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	02rgAIiK9Y1r6tze9HD2zZ2KXVbayulSjUXnsWJimHsMqzUDpKnJ397IWaIn88wkCdW6XILWx77XZbInkt05KpZnvbTc6ggVae0wgCIkH3UvblzbKcOtNhuXjkTF2YLYTZbLFYPsmfLFcKEsksN8WYh/3OE2QLd4qlYNgBTiMM61FWpluHGO+F+NsWQ5ROU+gchd502ose7150+USo81PTwAca0D9o8MuJArwME9mY1vnxLTLE5gKnDtNViQSSHCrOpttJxTB73hUfa8bdGDAhyD3oXcB6B8J4XQcWTBn4Ajh+CW0nPkIif38loZtNo32b43S21GBFzaT1Nl0RC0rVpHhGFynkPIIVmTwEi+65g1DUGp4sdUxfo1pTSCAabdE0k0pjYOahv/hLconua10ATUYlKWMtbEysykmuFSghxMvTNR8wDBfFXMmTN52Czx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:36:31.1194
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 820ee3d7-015f-451a-bb26-08df63016e9a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8812

Now the Alternate Injection support is complete, add it to the present
SNP features.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 arch/x86/boot/compressed/sev.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/x86/boot/compressed/sev.c b/arch/x86/boot/compressed/sev.c
index 211df8182830..c632b3637f21 100644
--- a/arch/x86/boot/compressed/sev.c
+++ b/arch/x86/boot/compressed/sev.c
@@ -198,6 +198,12 @@ bool sev_es_check_ghcb_fault(unsigned long address)
 #define SNP_FEATURE_SECURE_AVIC		0
 #endif
 
+#ifdef CONFIG_AMD_ALTERNATE_INJ
+#define SNP_FEATURE_ALTERNATE_INJ	MSR_AMD64_SNP_ALTERNATE_INJ
+#else
+#define SNP_FEATURE_ALTERNATE_INJ	0
+#endif
+
 /*
  * SNP_FEATURES_IMPL is the mask of SNP features that are implemented
  * by the guest kernel. As and when a new feature is implemented in the
@@ -206,7 +212,8 @@ bool sev_es_check_ghcb_fault(unsigned long address)
 #define SNP_FEATURES_IMPL	(MSR_AMD64_SNP_DEBUG_SWAP |	\
 				 MSR_AMD64_SNP_SECURE_TSC |	\
 				 SNP_FEATURE_SECURE_AVIC |	\
-				 MSR_AMD64_SNP_ESMT_PROT)
+				 MSR_AMD64_SNP_ESMT_PROT |	\
+				 SNP_FEATURE_ALTERNATE_INJ)
 
 u64 snp_get_unsupported_features(u64 status)
 {
-- 
2.43.0

