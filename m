Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.200.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796734006;
	b=PMlkuPI6WyWlxsU03yax71pK/WT2ZFH974vY6fKOG6qu72wdIxvAF8HSyL6Rx3Y3bbt+
	 9En57cHQ/HphVBRhxCG6s5/DQUm+CNdumh1dpU/0cOw03kFypZiV/JAm8G2wEHg03eVLe
	 PLah1PlauIczufiYqerBLyEviiPTaRtN80YNZF8VIcwsvTCDU7XUrKW1PXioRZsFJVPK2
	 u6tmvL3LOyfEj3zncnHzrcVULu2Vvj4iO4xHpAoM4tRHkJj2TlNfCv8vXogHJ+Z7vllrF
	 nQd1suVNoiJtzzJhdb1XCf5KPMMcnUPNnhVHd+vZPiwwTN1HyGUhR4IiW3yyQZ5CLCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734006;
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
	bh=ww7opWBSfs3o4A1C++xhzBUH+2dwDO9CTRvhe5Whorw=;
	b=imNw1PwgUqfkgb+JlxrPz3KWjHN8pHdkiR3kyHpJFbTDs9ySJenvN3lt3ihg/CH57EVc
	 3OXbCjSx/DYmr0oq7qve9VQ+peEgeukfK5hXrgEzzDAeEkpFG4N+msEoQezROkbCE6o3u
	 VOvbabI6/jSpZ9Z7Rcik2fZF6ysQwTCjycm8Ha+LQZP6ni8Wo/wD+D0ve+1XZZxsol7cp
	 GeYS0W5HylQmFyPgYsPZa89QkmthlfdSf4iZ2eUQ11OF167LITMx/u79PE0EGMgQk+yH2
	 UKGq2ugCLOrDg/5NGwSPD+cWDVASp0ycbBVT7SIGrOuD3fb6UaMFJZc67qQaDPY85rQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yiHN28Me;
	arc=fail smtp.remote-ip=40.107.200.22
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012022.outbound.protection.outlook.com [40.107.200.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65FD6606A688;
	Tue,  8 Dec 2026 12:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65FD6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yiHN28Me
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qFQpMlDylw/c21/PPYURgExEh05pTvyW6qH4VLuVzEGUeYwzhbUI4UPf5+3GyBhNVBAoJN3EzVaTjIwCGzc9l5aTpCXDKCn/IegOAMPadkaHJiAKlZ73PXmhVBCj0G7O62Y4noK8+hGDoQmszGei5Tr8XnGFeG7Ex7olWbTMs1J2zqHCE92JlPnKwqBF0AThRD+cgNnCszHYZPuumcA853SYRfngoLv+GVT+7HTm88wibTiy5tfZjWhf2DH6OJQAgE9cHnsee8M5MHsjcv552lxjFO40en/o4jx/3Mh+Nz6qpyvPUkWaC2I4bgbn18W1hGvl0hYGDdici1kAydkh7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ww7opWBSfs3o4A1C++xhzBUH+2dwDO9CTRvhe5Whorw=;
 b=u1mndv12GxvZUpgmSAOp/xiJuJkwHWVNjE3T65h9zM7qjhqVSZF83/OGjfhLsivrNQE2+fmo6LDSTIdKEkqR/2Ty1/SLBdvkajw06nV3iKMdNjS7Ljo6eJBjqZdtkuQLACbC3c/8CmaVd/Klde5KQ2UX9n+h68DWC1jAaLHNgSfqNMwDI5gf8mgHlNtUjUmZTYvGlvwbIWf2zm/jJhTEAXiDB1gwkakwpXkioHxOudMcKbAS1rja5BMdYSiq+B9gN5/Mv6n5nWrpOzSnKSur+wuhel8N3OFVycogaWPOKwQK2pHbGHEeTgheJdyv1djmrvW5avjES+LDLMdybnJ0MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ww7opWBSfs3o4A1C++xhzBUH+2dwDO9CTRvhe5Whorw=;
 b=yiHN28MeOqMBrClh1tI6JVgascQhCOhfHO7yhcZ3YcG2ebwz6PDWBOA/Bpi7xB1OrJLBwow6cMU0ZPkDFROccDqaNmQpegXP41Mi+bEFNioj4upHEQ5tcgR2P3ZGQo+3l91iHQE7IOYmqQE80LD4/IJ5l8EcoP70tw4Ip3RvogY=
Received: from DM6PR05CA0042.namprd05.prod.outlook.com (2603:10b6:5:335::11)
 by SAAPR12MB116783.namprd12.prod.outlook.com (2603:10b6:802:302::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:46:37 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:5:335:cafe::43) by DM6PR05CA0042.outlook.office365.com
 (2603:10b6:5:335::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:46:37 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:36 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:33 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 3/7] EDAC/versalnet: Make get_ddr_config() return errors
Date: Tue, 8 Dec 2026 18:15:16 +0530
Message-ID: <20261208124624.460000-4-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|SAAPR12MB116783:EE_
X-MS-Office365-Filtering-Correlation-Id: c6c394f0-cf58-4d16-f3b2-08df55294c94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022115727099003|261022075727099003|261021130227099003|261021133027099003|261028144727099003|261022113327099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261026135527099003|261026121527099003|261026140227099003|261022105027099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IQCvrOH7bnznG5b9QkLN1SiFNjAqcTlHKpMCFzzN8HnYgqIAuafwYDnhNYZb0+Os2BfIT/wD/zBE8+1975XCWj52vsbMlqEMRIt9SY/UF8wJ2D+UeeH9JCAiulLjWGw7yCN8EoouAXpPi4y7Ff8EcCMJuD3HyRX96YUFTBRzdBLuZRUaCUBmabCkzd93Aohh2unMMtl9ymoGmi1zNGXPWAAv0rGN9D2UFE+gyAcoNKspBrNNS6wxmJTmD1LoSHq537fye8V4K+Em1TwrUFKxGzI1PNjJm+GIqFmc2TimQDjudR0mxS0E4lElj5v2nuXQihJZsDMPvx3/+Nu79Se7+NagtADo0ovUBJj+O4BMk4Ua+vgpCmdrPUZWPPC5d9Gv43sLMpt7inY7L8akqgsdts4elbSN0NBo2lCSLBj+wZFlHVMFoScnCWdlMWY3UlRgBkz3kx7027a/+iu4BtSvj4BaRdQjvuok1o0UyLkWJpM+k5+g39+IQu0FKY/cX+1wkKJm8OjxaypkCkM1HCgbUlDYEIOMDlUCF4kt/ejborLE5VwgLNUbv0WpUMyxeq9rWrmKTB9oBNeo98GsGyDgRYbOxHxmLiKtVGCeer692nGHpa4kIAYHGzn0jBgIfUCJ+Vi1EfHwZ6eS7itXJQItnt2T4KfULKwNoUx7GpX4l2yEqJKr8Wo0ekADPjDkQGX1BqsruPPa74NvPUQ6xwuXjA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022115727099003)(261022075727099003)(261021130227099003)(261021133027099003)(261028144727099003)(261022113327099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026140227099003)(261022105027099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AhjpdLWIZ4HnS8kYfQnAtNJnBG4DN3XogjUvZbWE6ZG4rxclxuePhrFtll1VQVC+Tundm9USRlFAWZ0316sDkJwL9gSCZbS96kwfuVt3xl82WCCfR6/p4kllB+aRup9RWZaHBYnX95JZF3eHTZ3d5Dt/hC960kX981VGgbe6eZnvHlfC4Z29M6cCeSXjpWJMtgRZNZ4pERuZ+ySQXEezdkQqQtMVC93fhHdOCKoxmwz8O/F/xDX7WniwrUo7jJA1afBOJZRw4JtIwEZHXyC559eOaMZR+OZziCg+UVyrK401NudoAgIRSYajrdTbP/CT5kURsVosoF9A99HTWFbhsLbo9Xs74DO1vUMtdk025UZJCPCPuKBcRoi+eGC3qbo62nC6zASn0MZ+oPj8ilYJp0lej4EWtqNYf6pbowK4HPAD41zc4+8C7HMTaN/Lmcs7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:37.5935
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c6c394f0-cf58-4d16-f3b2-08df55294c94
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB116783

get_ddr_config() invokes cdx_mcdi_rpc() but ignores its return value,
and proceeds even if the cdx_mcdi_rpc() returned errors. Also it
copies the data out of the response buffer without checking that
the firmware actually returned that much data.

Make get_ddr_config() return an int: propagate cdx_mcdi_rpc()'s
return code on failure, and return -EIO if the response is shorter
than expected. Update mc_probe() to check the return value and bail
out through the existing error path on failure.

Now if the mcdi rpc fails the failure is propagated to the probe.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v4:
Reordered from 5/7 to 3/7

Changes in v3:
use sizeof outbuf

Changes in v2:
New patch added to bailout if the cdx_mcdi_rpc fails.

 drivers/edac/versalnet_edac.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 6ead249025b3..1b95b3448f48 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -541,7 +541,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
 	.mcdi_request = mcdi_request,
 };
 
-static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
+static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 {
 	size_t outlen;
 	int ret;
@@ -553,9 +553,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 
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
@@ -577,8 +583,14 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++)
-		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
+	for (i = 0; i < NUM_CONTROLLERS; i++) {
+		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
+		if (ret) {
+			kfree(amd_mcdi);
+			mc_priv->mcdi = NULL;
+			return ret;
+		}
+	}
 
 	return 0;
 }
-- 
2.43.0

