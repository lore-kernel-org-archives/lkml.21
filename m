Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530235;
	b=b9sOp69QnJgW4wn0aWPQ45uPdK7EmoamABh5Pz+M2hqSf5WRHmP6WTPeGbtc+jzRKii3
	 dGxBqnjfvnllGmzdFdordC5hjmdLxw3mjxrgBf/W1WuaIaY+u1kVYBuGsF6Cv9hhVjs9p
	 FG7fLt4RVfCr0ZRQIaZ/zoU1eG9cptZspJV3bUDBybwvrTmSUEoUZualKXEyWy2ANitfa
	 S53LUT6opUN2V1IfdmHGCimbB/3z1CSzwmB2NTRZojay+Ho1TlkztNGCGV8ox98UoZLwy
	 34gwZ/uih55FZEaE0dUDW2dxJFF7mgPPTupJMUkR6mrk3v6srx4IgPASzdUQJE3oSfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530235;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=VUlaZ2omhEUo4pCNqTH9XY96LrkV5qL5gYg1s8O36wM=;
	b=IqbLz8pMPptM8hQXzxEcjp/lfOW8HMlGDV1nDdzXASKCdHGbZ3EiVMOx1Glt6GljoJfL
	 TLBYT0ot7BUBwCHfnNq0jCwEY42ayWnUPEMAVezvNRstDy01Y00dxj3WP1KeOyW2uESIV
	 ymRGpK02rqTSzEeD/2F/0Wiw0c2nDBzxu1zglwvbiUsDD2A3qyCbLcEVA/yRXdanINIzE
	 rkPybhakM0aug2X+wnlAg1u8zP3K31IfUUqwSOHXxSvJf1nuMkfT/JumAywJe8Iz6Z53/
	 fNx1jquKGKT//SN9ihZAi0PXZskiXj4rBzVT7H8LtVbUxdWFQJGWxMDltRaGVvB1lGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lfARbOfX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.38
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011038.outbound.protection.outlook.com [52.101.57.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A8606A68D;
	Tue, 29 Dec 2026 07:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81A8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lfARbOfX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hB50wpENmrLzACpUGrrB3X6IQleME6i0f29gVjVzGtUlcO3C40mF3nYWd3lzk0MVNDCql2sfvRNsmPWYHnu3qN0UO3nkH6vVgXZV5y2UfmPDGTOkqkKZxLCfXS/WQL3g7yX/CJEVe7i4bcj0SzgAKaUYijMFRs5zOmWTQ7cE/9SYEJqFB+3gzgqaAd4MJKjg2ClDxqxQEqpULwGF1a8PA1flcY2KjkpcBR0eUJSsJ6a1UJNSoNWjjOlURbLhULtZOht86ToT0pnG8mB/xRMv1vtHR5JVQtJ0RYNAv4/p68HgTucVsfurKREmL7CmJhE71x/4pYCnEsIObi6l/ZYxdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VUlaZ2omhEUo4pCNqTH9XY96LrkV5qL5gYg1s8O36wM=;
 b=WDLEUBMD6W/1TfU4Ua5NiBlRfk8IPmVUMAOMlzgARsFQrPnahSG1lyNHj0QAHsPg12xAM8AbCjYw2KpgCyLGaOD2Hdjp96tHY/cGZAeDfjITP41VVcXO+3nhd85aLUNxnvbDH5XxGe4xyrE3bM1TYaPyDMw3JcuMcxxjTl1/ikKRWBSkqt0jd6JCdPuj4+szi/SUPoy6OIt1LTbbkMdpm4BjKKmz7agwqJLwKWoztWZ0vP8poLaRCcKjS/bJpcEEqPDCqrZjce6znjIIM1DeA0ab6djXyFd2lvGQZ/6ofnavb3ZoJb8QXPTstFKHH29hq00girc9tB0BdPjWbadUPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VUlaZ2omhEUo4pCNqTH9XY96LrkV5qL5gYg1s8O36wM=;
 b=lfARbOfXPJFL391QGULgJeooVpfNqOc94jb2bS4RMgwVTTGBTRr3v4kml8EqezenoLziE2gwnkzXqqHTuOd+2kcGhsw5rtUZ67iLkeCbL5h8qwT23uGRpXxR8yrwK/ir/GIpw5WMaSTHRjwRc3feKknpU/jFYFSNj+NrkS+QGGs=
Received: from DM6PR07CA0098.namprd07.prod.outlook.com (2603:10b6:5:337::31)
 by MW4PR12MB7191.namprd12.prod.outlook.com (2603:10b6:303:22d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:43:50 +0000
Received: from CH7PEPF0000001B.namprd21.prod.outlook.com
 (2603:10b6:5:337:cafe::89) by DM6PR07CA0098.outlook.office365.com
 (2603:10b6:5:337::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Tue,
 29 Dec 2026 07:43:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH7PEPF0000001B.mail.protection.outlook.com (10.167.244.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:49 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:49 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:43:48 -0800
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:45 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 5/6] EDAC/versalnet: Make dwidth per-controller
Date: Tue, 29 Dec 2026 13:12:46 +0530
Message-ID: <20261229074327.1526185-6-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF0000001B:EE_|MW4PR12MB7191:EE_
X-MS-Office365-Filtering-Correlation-Id: 037ac422-b59f-4a90-cfdf-08df657f7a8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|261223233116899003|36860700016|23010399003|1800799024|11063799006|56012099006|22082099003|18002099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XHkczGW/Fud8IpD1pYBwTx4/17RSggxxWUfFEIzGzluOV1lWBuv8TBuiZSoEMjlYS6nMOJxkt/HUOCX7p5hOjNSQO0bAQ6SwhlYNc7fOgsON1f8zqQA8qd/7G28Dyk1cpOk4jT65xj9IxDkEGi1839QZIAHuRv2rYAwzTlXbI5rbaTY8WO5pEhW/Wc/0wUI7khAMDMMAbFwVXG/gHadxazh0WNztzIvReRj4kiiXAu0IyySFptcPa2Zdf4Mw+LztKC7PNYHWLlwh/Jn5UL5yTgSlUTa3S2HPCkDMlTTzZxR5bZWnfaLiKFtwdl7Mj3iGqu2uwpIP6UOPpQNH2/qVblbwdbQMhTv+rvfB+aOQKq7HeEPQ3Mey8VaBnqSp8fC7fsSQmG8dfvY+MYPC9WFtAhwLR4Zyhq5Tgb7l0gOvB62UOCYfThI9Z4h7fTrKAOQ0uSdNSP8QZn5VWlUsigdRemJ5PaFg65Ht3R3ecJPiz2TlgECZ9FxBeGFK1G4Hy18pebgqk2RpOFech3lvasP+ItWisKXAd21qpHCPODQTCgA+zpI+vdDiHsB96WRwBrsxUQ9x+Y98PS0b+vcy4viR/KozGZFzo0pdRL7gWRGtx/htRwPpANRSRCE8RBO1WNyqf3E/0ROPqt3emhr+ABuWvg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(261223233116899003)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ptzBG3com2RKq1vWlqUs2Dc+Dog2LM1aGpyjMQfkMKBX8AiheFeXfyJu8TFzCkd5fChYNvfbtYAI6ZSWxHpU+2JceCFmGmQ3sEZb9ChwPHY7FL2IvhnZvoNKjpaKbE8wSEk/51+x6oR+fRIWoTpiqokH6PKTUoUIarSImp4ErhtHiqfLkMIJVrLx5o6cSGPcREZrytr6Memll4/O88b64uCzO2Y0JpSXVsQGC8fK3eNqLzuPrGAvCSWWUY5ghpRjrA38ahNubsG/De4hWd4zomR8M+AIkjWqd9sErU3G5lJxXdGjSnHOadT5cPDPFtRC/+bXBeLMqJevoZB5LPKYzD/VPYDjGPmLWJQ0SNSTXe2YT+qCAf/WEZlC5q8Jn+kmxjXafIQK2uDgK/XC1ZzuwxYiOv4vlM3plO0kOECsv7ez6DKYEQhYKcsY50gD66ln
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:49.9804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 037ac422-b59f-4a90-cfdf-08df657f7a8e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF0000001B.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7191

Currently dwidth is a single scalar in mc_priv, so each call to
init_one_mc() overwrites the previous controller's value.

Fix this by converting dwidth to a per-controller array and passing
the device type directly to mc_init() from the detected dtype.
This also updates the DIMM device type reported in EDAC.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v7:
Squashed one patch into another and
renumbered the remaining patches accordingly.

Changes in v6:
Reordered from 5/7

Changes in v5:
Add review tag

Changes in v4:
Update the @dwidth kerneldoc.
Reordered the patch

Changes in v3:
Updated th description to dtype
Update the memory allocation in edac_mc_alloc

Changes in v2:
https://sashiko.dev/#/patchset/20260724171945.2812749-1-shubhrajyoti.datta%40amd.com
New patch to fix shashiko review comment "this is a pre-existing
issue, but is the per-controller width overwriting the shared
state for all controllers?".

 drivers/edac/versalnet_edac.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index e72f7a953be6..d9d04c522256 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -145,7 +145,7 @@ struct ecc_status {
  * @num_ctrl:		Number of DDR memory controllers.
  * @error_id:		The error id.
  * @error_level:	The error level.
- * @dwidth:		Width of data bus excluding ECC bits.
+ * @dwidth:		Per-controller data bus width excluding ECC bits.
  * @part_len:		The support of the message received.
  * @regs:		The registers sent on the rpmsg.
  * @adec:		Address decode registers.
@@ -162,7 +162,7 @@ struct mc_priv {
 	u32 num_ctrl;
 	u32 error_id;
 	u32 error_level;
-	u32 dwidth;
+	enum dev_type dwidth[NUM_CONTROLLERS];
 	u32 part_len;
 	u32 regs[REG_MAX];
 	u32 adec[ADEC_MAX];
@@ -411,7 +411,7 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	else
 		ilc_base_ctrl_add = ilcmem_base - low_mem_offset;
 
-	if (priv->dwidth == DEV_X16) {
+	if (priv->dwidth[controller] == DEV_X16) {
 		blk = err_addr / MC5_X16_SIZE;
 		rsh_req_addr = (blk << 8) + ilc_base_ctrl_add;
 		err_addr = rsh_req_addr * interleave * 2;
@@ -485,9 +485,9 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
 	}
 }
 
-static void mc_init(struct mem_ctl_info *mci, struct device *dev)
+static void mc_init(struct mem_ctl_info *mci, struct device *dev,
+		    enum dev_type dtype)
 {
-	struct mc_priv *priv = mci->pvt_info;
 	struct csrow_info *csi;
 	struct dimm_info *dimm;
 	u32 row;
@@ -513,7 +513,7 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
 			dimm->edac_mode = EDAC_SECDED;
 			dimm->mtype = MEM_DDR5;
 			dimm->grain = MC5_ERR_GRAIN;
-			dimm->dtype = priv->dwidth;
+			dimm->dtype = dtype;
 		}
 	}
 }
@@ -928,7 +928,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	if (rc)
 		goto err_put_dev;
 
-	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
+	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
 		rc = -ENOMEM;
@@ -936,7 +936,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	mci->pdev = dev;
-	mc_init(mci, dev);
+	mc_init(mci, dev, dtype);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
@@ -945,7 +945,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dtype;
+	priv->dwidth[i] = dtype;
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.44.4

