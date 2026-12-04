Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401791;
	b=C+SpscdhIZPhvxBfKZ/3SpOIBreWLnMfZPBBAUotXHj2ERLsE26GQIc/WYwg3PPWCoYF
	 f3Hn1sF5HU2bNRVSgvsX60idbE2LoScDWk/lMhZfeEUzXm5mZjLNFnF4VFBVHemjzWJHb
	 AhloOeDgcT+YH+tziaI4eZ5hNCg+45MByre2l1XHnprt4U7VoKjAutHHJGfBcuNluYNSO
	 tvngTynsp4TuzJyoI/l/AhDWSzSf2j3JbUPGVO7dnF9rRujjWQibvY0udRo9vW3wSbyIb
	 +HGhS9qlIqQZ0HIHOgNj11SsC4VvB1NxATVYw4basIMnaBt9evqu58rxzhlkobVM0gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401791;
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
	bh=egFwtLt/UWUbV2l65Y5QduZXEZepwd3oEVBIaJk2ee8=;
	b=fDD+m0cvgvrhHXAqv5ygTQ/U07Zh5xEsztqvpKBCS8xfu7BQ29KbLRNLknNdJ+0GTdhl
	 QA/jO2tpTQjmQfq0rzCwDtEfwVYd3FnoL7oxMVbgkKwXjwVPGZI//1BOgcOkJfpupLuiz
	 8aR2T7cLjTV1omgJUBK/HiUdcxO0HM8YHGisOytvJRE1ePbm16bTqQJvpB2395L16OISw
	 nnyphG+d/5eY2ML7qtT3aCe7dGkytudVFSmiq1NqSIC80aKBHLaCzCXw99fQPVqEx3NM/
	 hYBRMfgTZPPDkCLaRQZm7+ObS7Ngp67F6wWiNQbXz8fbHNIYyD5OoZY++GdrcPPShWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UCSXx3NP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.56
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013056.outbound.protection.outlook.com [40.93.196.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5FC606A33A;
	Fri,  4 Dec 2026 16:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF5FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UCSXx3NP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sfDwk7i0UmAwNcNCMsZBu3IqZJGjmtyx6Wzh1E6hF14hLcNuQgAITRjzJobtrIaGhRyCJZ2VEWgVBwBB7DhsIetdhhInIGZtUb6LJwpM4EzIj6pXzj65yLU9LuVfgTaLnAAdRSp4IhmDaWmW+5/xKqLV/xRSsmiXOhuAIVMOlVINNlQr8+a4E91I779ZSeeHgzXbOZMckZUhuL01jRIlGxIOCXHstLNmlI/NO492cK5POiOUVx5DxkvSL9/dh8iZnwtu9R19lsIOS7TOuaOzjyubvp+Ny+HsQZyDGuujtAff6o8VRs/n+NCF0YHslNvLC0QI1/MJN962QbJwVr7FKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=egFwtLt/UWUbV2l65Y5QduZXEZepwd3oEVBIaJk2ee8=;
 b=dblJW6zNPKHCdScS//BXovoJURkIpxMjtTmRfk615soMgihprMb/l090utIjoiIg6hL6Tj8IFC1fzChd2v7ZmjfRr1iXGfShD3QpFBqGzN+fbFOyNFcq4OzMMAwQucNowQ3J+rm8SXWchi9mqTku1k1c7bLTiZO3Tw0y1Ao8oldOV0f3GYNZwhY/VNh8/m1Cwz8nyZtOf+ZITV9GZiIfxNipx+EiVTzDrRI9i+BwNyf8nv5uBKQSkaL1l/GffOoH4XlvJPAAmtf3IFW+K1DLw99pSnZUq/Iq1mWkxEu8YwBfoWWp7mo+b+ecgYIhJbla3ZvifLNx9iHfmuO/KMIQ/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=egFwtLt/UWUbV2l65Y5QduZXEZepwd3oEVBIaJk2ee8=;
 b=UCSXx3NP2qsawo94qmqzVrC0zqlpG5SGsz475Oq2mqkfPyDwIUGLdNRptNS/jjl2NeUhHDWWwFC00JJc6wwfgk9Tj53wGQHyUIJkRFS5wuhnjh2JJrXe2X13MXG35c1+cQtiwJHJpj8K4aovxhrmZT2+khY5+jMmnYYnf/qM08M=
Received: from CH2PR14CA0030.namprd14.prod.outlook.com (2603:10b6:610:60::40)
 by SA1PR12MB8643.namprd12.prod.outlook.com (2603:10b6:806:387::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:29:45 +0000
Received: from CH01EPF000BE94C.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::91) by CH2PR14CA0030.outlook.office365.com
 (2603:10b6:610:60::40) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:29:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94C.mail.protection.outlook.com (10.167.244.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:29:45 +0000
Received: from quartz-7b1chost (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 10:29:44 -0600
From: Yazen Ghannam <yazen.ghannam@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <tony.luck@intel.com>, <x86@kernel.org>,
	Yazen Ghannam <yazen.ghannam@amd.com>
Subject: [PATCH 1/4] EDAC/mc: Add missing LPDDR5 entry to edac_mem_types[]
Date: Fri, 4 Dec 2026 10:29:30 -0600
Message-ID: <20261204162933.372518-2-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204162933.372518-1-yazen.ghannam@amd.com>
References: <20261204162933.372518-1-yazen.ghannam@amd.com>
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
X-ClientProxiedBy: satlexmb07.amd.com (10.181.42.216) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94C:EE_|SA1PR12MB8643:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a374613-580d-4214-5e38-08df5223cebc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|22082099003|18002099003|56012099006|10067099003|11063799006|261102123227099003|261022075727099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	aqgX7QCTQvNO7zKnYvDU9Au+T3hOw30XaSJpMixxS4i3eYwy6eP9lsiXY2APBMwNtqLFrcCDfDvMANHYSIKb1AB1Y1KWgxygZbLCb94uHWiJ4FbAg7P08Jbobjqh2phPF8Q9emIdOCAdyvFbhRcjdi9KoMDmS0M41B+tRy0P0k6pkhVrTR+CJOchPeqrNS1ofGoym0dZmFDNyL0QKkQuXcjfuX47pIxSvbvyTHkE0j+y3xA9WHxcRIhIgXQPAFIUjvZFIqfVA1qW4LpiIhJNnizWyRd7IZDYtTT+fTOKhnqeXM47E9Wgao4llFeg7OKLwQDZRmtNcSd9kn8fs+ZJpD4kIIaoJN12sqOIijEuq/eRGSXozqNl0jaes2CPqskilRXlTus0qjWKBTkzw0NaiSBncjmnEv08KfPy9eOTpOdZ4lxfSBTfHg6oCAbG17EuTxcQJEEoJIJizoy/jrrNRaf3a6fDlCDnPEU6B5pVdaueFKTrgyyOlgFs7UmJMrEM/2hH7VlLf3OcxGoJIzFeQ8quTlsmQBTv2eMh7cQdnJTNPkLirZQvfMd7dDThoj1qU7gHXvuodHWXiE6eB3iK+MgdLbL89znNPXRtSJ0k82e61skzSdQgq5I2RZYbQN4sANCMjFg6pN3CnxwGj7gCyWzeIsy9ht3+Ss9z+kdQY0DJNT4JMbPnhkyJM820RwImnFO/Dvb8bzVJ4mrDt/V83g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(22082099003)(18002099003)(56012099006)(10067099003)(11063799006)(261102123227099003)(261022075727099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	al+vt/r7zzNAFiVLN2k0A8072OLiHG1Hj8o5BZw5NhKgBGx+h1z2eLLtAsXp6/ZXNUR2E+YPwEauqVpsOtPj0TwZKt4gqlhmBGrhA4ZqmWKxW1XiD2/B5TpqGV27L7V4UJzBkIjtLkDRblChI1zRbPWcC1Qin4Hb/bwqInPxnX5ImU4TUBROe1imy9JK4TBL6DhxlTNSIylRZSGqsG6Vb0dK+0SJPtogi6+mYlkPxJ4N4LetqlqIOdkzU2FDdlXaILMXLb+CffsL15s4CsIz9PAClQBBqqpVNK9QMcE73EkAUE7ETmJ5fnw+QXuTl3YYEXKp6esYB/I6uclxcjCLo/9WhiDmDlqPw5d6Iz0H0+Ei5S7AzYS2H4r0nvebklTlFhpR+AY1cN6FTzGx9ozafQ1ueZXO7OOrvpV3Ywex++Drhc/Mx3xMep+qyEOtGQND
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:29:45.5101
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a374613-580d-4214-5e38-08df5223cebc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8643

edac_mem_types[] has no MEM_LPDDR5 entry. So dimm_mem_type in sysfs
prints "(null)" for LPDDR5, which igen6_edac reports on Panther Lake-H.

Fixes: 114bfa24eacb ("EDAC/igen6: Fix memory topology parsing for Panther Lake-H SoCs")
Signed-off-by: Yazen Ghannam <yazen.ghannam@amd.com>
---
 drivers/edac/edac_mc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/edac/edac_mc.c b/drivers/edac/edac_mc.c
index fd70caa85574..3452bfbe99c7 100644
--- a/drivers/edac/edac_mc.c
+++ b/drivers/edac/edac_mc.c
@@ -163,6 +163,7 @@ const char * const edac_mem_types[] = {
 	[MEM_DDR5]	= "Unbuffered-DDR5",
 	[MEM_RDDR5]	= "Registered-DDR5",
 	[MEM_LRDDR5]	= "Load-Reduced-DDR5-RAM",
+	[MEM_LPDDR5]	= "Low-Power-DDR5-RAM",
 	[MEM_NVDIMM]	= "Non-volatile-RAM",
 	[MEM_WIO2]	= "Wide-IO-2",
 	[MEM_HBM2]	= "High-bandwidth-memory-Gen2",
-- 
2.55.0

