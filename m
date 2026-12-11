Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991008;
	b=TXVnnMOE2Xn/X1VWmJw18Ke9/2c6DvjYvloi5AJVt+KQMc2pFoCtKCjppPz0I8DwENB+
	 LPO9caPbmTTcdguUH98U+sLFg2oSDkxyVSXBZ26rqxF8RtU7HeDHn6yizmWeDISpBkxTJ
	 PzMf51fk+D2Phbh7itZEifC2LY8T3yABvPpW1Tn7S9lN0D99QWH7lM/Q4YlAGR/DG96qg
	 h8co2fkQSN8i6bBQHG/cH+yXont61clC10xHK8MxS9MtDqwKi9UgLFgbj7G4M/lBsEBik
	 bhLAs9ozei8aEoz7ZrriKvSolsNgLC3gvlmrgZJogc1ETnLVM8uZoMc7USo+720mKkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991008;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=7bqh+MP2SELPGtzwSvP8EySOpKdJEgSFqoTVLU6BDm4=;
	b=VNeIqNOS5VQjyqc1LuL6W5KwYwzWQT03y0NF2XoDQywWlwS04WDfgY420TAUi89cvrCF
	 TUOcWCt0hXmGTXNHqISralDiaSy2SB/ls4JMmYhvtYIDbt5SKt/UflHV/vLKIwNihcBD6
	 reSHE7EBu26jQw9yijiObDMQr2xjHDY9zNRuYt4zlrYA6r/TdGg5wxIHZUoudnTNGBbEN
	 UfhiEXQZnTAInTj2vTLOAcoYwO/U8i12scUY48DM9AKy5T0opNeR2VtD28xapaz7Xvdxo
	 h/T7tDbwzRqhQdqrMl43ereI4DhDT44w/RQ1mNQIPtOfH9nsF5rL2WDmI+HJgIcM6cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=srY0MvoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.20
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013020.outbound.protection.outlook.com [40.93.201.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE891606A325;
	Fri, 11 Dec 2026 12:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE891606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=srY0MvoI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQxqsFee0dr9uGPyniNPGpMSWEKe3pL+DSFVs8jmM1NIB50Gku2wf1mlM3TrH7OeMgsVF/dGK+zAlbzsuNlTtg0wlSfqTHXpNBvVkEW+4+hdGSl3xQUDRtAFMc7mIfFC65yf5BaL/5UWbqC4/hoADE2hYbw0w9id/S3YhU7RmsVFggiBsxuPIZOw/MPFYVWNAtRqM/1uI1ww4WfjcrDmrw47X22cV3yjHDALI2SACPvGjXmIYkAVIZy5JV/EYrwWhbd/3Xm41YtKvyu5sCAuY6YQ/qWx0wl2bgbjXZuud0wK8sKwQ0lmoh6ooq+iOsEeZ1flDQLZvywfm2TSCBrk5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7bqh+MP2SELPGtzwSvP8EySOpKdJEgSFqoTVLU6BDm4=;
 b=NTOveT8d+IUiTPAnRzp9AAO+oPDvkxqdSMtJ0t8pWooMfWDWfsXfhl23SqwGlNO8jFyDYb6pUYa6HYKAJ/NvIFCbuXwVV1XkYmHxFt5rY1PEy5OUtMCi/uX4dJ/b7tQR0SFGFM3+0/OHYtB+77oEWNhQV9b/21A+CZhle8gI7rYTMleAZcsyyBzwtpnr7BRglmWObLj8LNT0Tza+NutwZC4d7jHCftzUyFlJrwWvmE6TyY63Ql+ClpwfnvPwxB9oW2DkqHI1etrM3tsbieL6+wb0tGS1FUbb/xj2nfyWgYUZARcuUJ88S75Cmz7cC0t2ltV0Yuk52ACG9/RXsF594g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7bqh+MP2SELPGtzwSvP8EySOpKdJEgSFqoTVLU6BDm4=;
 b=srY0MvoIDnr+15R4Es5EOLr1VdYzrAlWji8rERcxH823P1DKyAoLg2LSyr6absh9THAap3jzqtEsm/h3TMKrcJ53YUnrHLnscheUWhdJX7HCCX+eDdOxGXm8Q5wGj7dsO9/oBqahUv346jf8Y9OmP1llYA4JwQg8UoYCT5VrBcY=
Received: from BL0PR01CA0036.prod.exchangelabs.com (2603:10b6:208:71::23) by
 IA1PR12MB6435.namprd12.prod.outlook.com (2603:10b6:208:3ad::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:10:00 +0000
Received: from MN7PEPF0000014F.namprd04.prod.outlook.com
 (2603:10b6:208:71:cafe::8a) by BL0PR01CA0036.outlook.office365.com
 (2603:10b6:208:71::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 12:09:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014F.mail.protection.outlook.com (10.167.254.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:09:59 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:46 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:43 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 2/7] EDAC/versalnet: Make get_ddr_config() return errors
Date: Fri, 11 Dec 2026 17:38:08 +0530
Message-ID: <20261211120936.1762656-3-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014F:EE_|IA1PR12MB6435:EE_
X-MS-Office365-Filtering-Correlation-Id: 8da4f668-02fa-4cf3-cbc2-08df577fad6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|376014|1800799024|11063799006|6133799003|261009223027099003|261021133027099003|261021121427099003|261021130227099003|261021135927099003|261021123027099003|18002099003|261102123227099003|22082099003|261026140227099003|261022113327099003|56012099006|261022075727099003|261022105027099003|261026135527099003|261026130827099003|261026121527099003|261022115727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	X6Tz9/xs9STk6wJeldnaSQT5Tb/KveFJ1ExEkKSMY6prNHX3fDFKmNeFJsQQPX1Jxpy3U3pQXxdN3Ky0VoTjQdiXRukarDQCLXboR6VgH8OoUYJChMarRPIZmMqjoGNPnXO4e33rAiuik8oKRT2ts9Lgw/76pl0XHk5MPF5A35pL8SXFDQ01OI8QPLGmfPA/8L56CXkM7XkSEoDFn9xdCx/f6a7N0qCuaAGVmxS9gNIT46upHdYKpjCdwhFkqb4WeTOz81hmGxLJMyBFoA9nGjQARFHUMUBPp8/n1/laB1tQtsntlvIb6vmBNnVYPLCMKJxAqhuLMCcUaGN+WBXkq2BCSWB39Nsb/Xg6G240q0UrRtl/jfrUQLS9XAH23478N87+Y2aoamhlJrn5NaIhFH31YXDpxzdG2lAZGx47/PzJ8/zqUrFCp2TJTfaluFkNWN1Il153p8egFXHnaPrT7J2YcwJRCofghghMWmPlrgbNc9xKBFGC+VgvWJTsU26qz7H5g0YuLn2fJjQMCgQBcVI32rQkwb4JWmYSkFSXb/+xLWIVCVaG/muXyp1lHFaoKN7jjFiVRBZrQNAMP7CDk8zKcRAmfXL1/Y/GcaELPswStjd3ktnyS/N2C8IIVxJx7y4pX3TEamOkgfoOXc8HAXFT6ENAMU1zeVH0vigwBAvmw4b+WXgS51oQL7njQ9CYNJr7cKf9Ui9k55i5R8HF6w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(261021133027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021123027099003)(18002099003)(261102123227099003)(22082099003)(261026140227099003)(261022113327099003)(56012099006)(261022075727099003)(261022105027099003)(261026135527099003)(261026130827099003)(261026121527099003)(261022115727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VOkObF3+yoHYTFSG0TH2MVK0Zm1ELlujhgHqwXyEe8rWT6m442vxwl6Prpg+mLrz0KYWZ2GNXrzr9Itik8rJHP+p6dwUCZjpXTGMtYqBNROh4i1u5ELbe0qt/X5RnhXIUC5Y/BFhwB78lndylWiqX+j7DGz2YqPnPjRpOSdaipm5iYXglqCUXEoe6PKM8MR4HU6X+B0XLluMVXhTZttZQnLAE0oaKQiqYXnK+K7ww6g6CfH7ZNyYm+VlSxwCvE2H+nqP8rfcD0TgmsMuViB3MGDBquYK7Dj2W+1W6dJYBvRUsrFY1sfCHtO4RDVeMkmKYWrYhydS9xh+CS+GsmZ5isP7nIZLOdni5uGsyM7JKUh3Qim7sbbou4E4Kzih2IoEkTiVdt68hPjbqAwShsN35D2TD751gMZ4RglyowmpNysSyC6BhaBUR5wRwdD3JZX8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:09:59.1793
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8da4f668-02fa-4cf3-cbc2-08df577fad6f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6435

get_ddr_config() does not report failures when reading the DDR
configuration from firmware. If the request fails or the reply is
incomplete, the driver carries on with an invalid configuration.
Report these failures to the caller and fail the probe when the DDR
configuration cannot be read.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v5:
Fix the error path for the when the get_ddr_config fails
Update the setup_mcdi instead of the probe
Update commit message

Changes in v4:
Reordered from 5/7 to 3/7

Changes in v3:
use sizeof outbuf

Changes in v2:
New patch added to bailout if the cdx_mcdi_rpc fails.

 drivers/edac/versalnet_edac.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 6965c7bdc919..73feb7b061aa 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -539,7 +539,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
 	.mcdi_request = mcdi_request,
 };
 
-static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
+static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 {
 	size_t outlen;
 	int ret;
@@ -551,9 +551,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 
 	ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, sizeof(inbuf),
 			   outbuf, sizeof(outbuf), &outlen);
-	if (!ret)
-		memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
-		       (ADEC_NUM * 4));
+	if (ret)
+		return ret;
+
+	if (outlen < sizeof(outbuf))
+		return -EIO;
+
+	memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
+
+	return 0;
 }
 
 static int setup_mcdi(struct mc_priv *mc_priv)
@@ -575,8 +581,15 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++)
-		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
+	for (i = 0; i < NUM_CONTROLLERS; i++) {
+		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
+		if (ret) {
+			cdx_mcdi_finish(amd_mcdi);
+			kfree(amd_mcdi);
+			mc_priv->mcdi = NULL;
+			return ret;
+		}
+	}
 
 	return 0;
 }
-- 
2.43.0

