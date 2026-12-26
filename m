Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798256145;
	b=0qlMc/2cmp1cudov8iGwXzo0BCRhldbAVBRO2iaUVMBuKE2q/J9i+V+vDA6MYQ6iJi2o
	 hY8yMs0FjPdkBnAfPcjcIci1FUhaHaK2MWRfVgD0fE39p0X8Ktf4Pc/B+uekCVmQ3xk0I
	 xQqi2B2ZsmZLnRQtPRTcG4ckmU0O37Gc0NmdhSnDyorR28I5W1lTbU+kGgItHyaWEr2LF
	 zY3D6xna55JxfUxih/t4loTgAwbBr60eq5JMqJS9iC/RXVzKijKNr6IFOhSwE/kNW3frH
	 0ZEk/rLk90LkLQKn9/xPU2CiBdfxBotgVHV+UdhTyOHNmctoxo+EVPgKnHnNFDiJM1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256145;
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
	bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
	b=q6+mx1AzS/AhCvMGAON4N6nQ99jMFJDTVKbkj2A/IaJlwloeJSynjqs3LNYSB54Rj5ix
	 IVagPu4wHSKo8DNRB/NYO+BM+jSNWhSJycYRaXLjXDy+EjLIyHeMxdXPzrY5KDIDHHe8N
	 mXA9uW1Te2Vv5dMxA5NMGUGpu/HHqnWJU3qnc0nAmpLlZvEEv6jCj53tqnFXiCdIwCWa0
	 o+MJMPLNJk5yF+JLzyO4X4rsstzG/T3vocCioTLgU0D8/zA3RdoXcFhoavSXowO7T6bOZ
	 qrHia8LuRbs9PPuFLyLKRAxnTNaDUQVRMcnmsZqW9BnFawV9vYww0z+Y/ATUBlFv4hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qjrxcpey;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.40
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012040.outbound.protection.outlook.com [40.107.209.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526F4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qjrxcpey
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ISFzOC+zFKR0Lx44cyhUlld1W7nlDIAINkohmw2f37Zhd8ccLazYIGOnaecB3sv+I2kGe7x28tvidMyisTIoC5NDI6bc8vg64uybM+oiiqQartIhlnp5zBKLRtzvI4fVzVXpoNDIbijdTHOoxheC1B8/AH8LDbN0DjWpTaIyRep/OEVzLYEDWsLcrrpNghz/bwdiIXOCbDOBs+FQHewq7JJoipaZBJfAo+wxQ/9CkKEeB4x9YexdBMWfszMR/bausMMFs9QKXTs3xi0j4+UpQMhuDgxzUo9vs60ohjIrgMji7VaE2jRD+OafHoivnX9OwD8VIugZnXn00+wlWbQmgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
 b=FMNPb0TVkgkeLU9Z+BDPASou8TxaXiER6pAWF576O26GUJDbXhw0rlfm8WqLE+WavN68jI0wVRAYmm7wnlsSuGUUy3NCHL4APH3mH3inC+7nP69HGwI4JyaN6WcaM6VNwBKnKAOsYUv1kVoxZeJ4GCeQ7lEwd9i+fYNiVEsGdV5TU3ntC3pbK42/Qug9bUUJufXBMDC9uiQ+NxLTz6NnSWtrBxF55b4WycW8t9vQwfCyJFeTWv5+egSHy+q4yFtOLrtUqr5Iq5TjdR3f2HZYhHhhZTRD/zj4omy3uAEfj6jLGIW86qTcpRb6Ut1qBHJjWSA1QqmGrg/ZSgGCuRrX4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SZXBYeuYNK2fQL83+HkonHWJIgXIPZPi31mo5wVmuxA=;
 b=qjrxcpey97163ysH+XvNr5it5JRLs4Q8BxN0F99B6IPrVcxm7hkLvimJgnnZKgqhG5yduhvP5zzYjtYllsjg+6D3h8SpSap2p0IChMYnP/EcjD60mPZ7pmYiao00VaFmHoWMoLa+oWkREu7aSDnlbjOOPsDudQ8bOyy5J3GPw5w=
Received: from PH7PR17CA0034.namprd17.prod.outlook.com (2603:10b6:510:323::12)
 by SN7PR12MB8147.namprd12.prod.outlook.com (2603:10b6:806:32e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Sat, 26 Dec
 2026 03:35:41 +0000
Received: from PH7PEPF00000005.namprd04.prod.outlook.com
 (2603:10b6:510:323:cafe::57) by PH7PR17CA0034.outlook.office365.com
 (2603:10b6:510:323::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Sat,
 26 Dec 2026 03:35:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF00000005.mail.protection.outlook.com (10.167.243.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Sat, 26 Dec 2026 03:35:41 +0000
Received: from purico-9dcchost.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 21:35:40 -0600
From: Melody Wang <huibo.wang@amd.com>
To: <x86@kernel.org>
CC: LKML <linux-kernel@vger.kernel.org>, Tom Lendacky
	<thomas.lendacky@amd.com>, <ardb@kernel.org>, Melody Wang
	<huibo.wang@amd.com>
Subject: [PATCH v8 07/11] x86/sev: Add a function to contain all SEV-specific setup operations
Date: Sat, 26 Dec 2026 03:33:09 +0000
Message-ID: <9f8b9dcd729f7f61a791c11ade8850663e4fe13f.1798253969.git.huibo.wang@amd.com>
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
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000005:EE_|SN7PR12MB8147:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b3cbcfc-3398-49c3-0daa-08df630150d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nN71r2x7Qnhvpfjixxf+Yz+b7Kdg1kn8WkHdr8C7EAAUBIwouimj5job7GyzyJuzrQ3blor6/32V1aG6JCjhah04xIkqJ4UKof5xoe1gxv12hTNrvISqWM0qIxPpki4Zptz9Pd0kKUBktqE1Y1IAEy3uSrM+DyqE7hOP7T7R0ECkUFcMAxjQOMb9yjbuEe8Wx27FvaGxMGS5/fCGcW5SsYnpRHzCo/iaxmJU3KDSv8YbVJcTnnz0dslAjyeuY/kc19/j2zGpj3uwQfL4tX7nT14Cn3v20hGqoyNYk+kEXR/+pUew+IC9USi6F8o8Qa2d/qep0qfhvY8aYykXY1oepNCz0ChyfwJxzxkoQH7+/wxXQIjlRSE2HD8+7G4cIezQNpnH+X/KvUG37yi7++jNikrnF/HMNJ2aZ9h+/FRFf+DODcidi+8raW1ym7zJl4JUX2pZbRpuNMAR2k14BxU7ag0M/5CPLW411oQpvLOX6D3qWRTQFxxuYg856RQL46HmzgBNb2BS1a/JTwGk5kyD/Jkw0JGvEpfVbCV5paKjPjW7kKru5yOCFXLUBamp0ec02CbLycG0yhhUvSCEMXtWjurwz/zHfZLD4eNGyVHJV2ugRk9WITc8J5uoZ4pdVIpQS5ojMX5l4//mc4qEBvFHlLEegv9CGb+YOZpGYAq9ZlSBnGWZ96K1GK79Hyo1Lpr3i73VMUcILHNDu4vxvDb6qg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	G6veqwPzPtD/QUVpZ2Y+1w4kMVkU0z5KMR3//ITVBgCT+pFpjyglsBGyEj52LKeCpli3TDmfU+wuHwIoevzIH6nnZnci2Alyv3z+gfcK4UctoiX6akFVvHz+cOb+G8BK71D6XCE4w8Hk/jQEtPJWqksfjTXREq2iQG+hD6HL8GJYDOFosho5XuEr0IwMWb5MiRmU2DDJ+gNGlTX6FuYI1ei0tdyAGgtsVNCEoj58p7iyS+GFiVuM7Ik9PlFQnNICQ3BQzLV7GBWkNXjQRS0SsxivAl6SrlMepjnq1siWL1Nxh0SlVjoR83YrNxqUYhaz0sv12VTYLBHU4/oNjE0qIW7A+C1eosPxvIN8VH0QPDbIonPsjsvjPKUyC5ZgYD/AZ6QDLHJuJLL34SNwHMzQGR7O6CUlCqJ3trBjCsF+MMftmoScvdYH19N/tNLKv8F3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 03:35:41.1190
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b3cbcfc-3398-49c3-0daa-08df630150d2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF00000005.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8147

To make the code clean in the boot phase, add a sev_prepare() wrapper
which contains early SEV-specific checks in order to have all that code
in a single place.

No functional changes.

Signed-off-by: Melody Wang <huibo.wang@amd.com>
---
 drivers/firmware/efi/libstub/x86-stub.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/efi/libstub/x86-stub.c b/drivers/firmware/efi/libstub/x86-stub.c
index 42a0ce40260a..3c3259739d69 100644
--- a/drivers/firmware/efi/libstub/x86-stub.c
+++ b/drivers/firmware/efi/libstub/x86-stub.c
@@ -786,7 +786,7 @@ static efi_status_t exit_boot(struct boot_params *boot_params, void *handle)
 	return EFI_SUCCESS;
 }
 
-static bool have_unsupported_snp_features(void)
+static bool sev_prepare(void)
 {
 	u64 unsupported;
 
@@ -794,9 +794,9 @@ static bool have_unsupported_snp_features(void)
 	if (unsupported) {
 		efi_err("Unsupported SEV-SNP features detected: 0x%llx\n",
 			unsupported);
-		return true;
+		return false;
 	}
-	return false;
+	return true;
 }
 
 static void efi_get_seed(void *seed, int size)
@@ -937,7 +937,7 @@ void __noreturn efi_stub_entry(efi_handle_t handle,
 
 	hdr = &boot_params->hdr;
 
-	if (have_unsupported_snp_features())
+	if (!sev_prepare())
 		efi_exit(handle, EFI_UNSUPPORTED);
 
 	if (IS_ENABLED(CONFIG_EFI_DXE_MEM_ATTRIBUTES)) {
-- 
2.43.0

