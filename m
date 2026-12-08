Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734016;
	b=I+q4qqGd1SMxPxqzOKbvA7EjdFaR1s5A3Uxk2WnnxP757SweD5u1ztNDiye2pmAB4eh4
	 CHGHWwNAab11lPltEXrMznCfkRYnYgnEgVCJQ4XTC5lIDL0JdDDItZZ4S2h4w+NFtpEXG
	 ZisA6dsaPFLZaIv6sELenrFfyROP8cuuZXx9tU4qNn0sfkOwgxG1a2axhPmGfFJ4MEk2h
	 Jxy1hskoyzVTa4G/yoLQk2g9Faq90MI6QWCO2WkiUz0CJ3JvLm1r1WoJtE4R4heDqaxdY
	 JuVZTy53v82IMHeSymyBAnSInJlaOrXMxLujRANREIIeJgi7KxWey2ikVYKAedYsSDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734016;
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
	bh=wICfSa53xmxVjizETeH+zXHDEmJmFnRAN/PLbDMBxjc=;
	b=lKnlLlZ1Kuqet1QS+0VXLHsbJa+52k7qPgLo/7DsgzcWdXxmRKdAr/iqlro1nfBxTnQN
	 UDtHmdSRRK9HjPJuGtaPmY5NRIm7/MZw1At96aFLQJl3k5NzSEq6iBJ9FqOiwlxXQwU1I
	 HbHEncGBFtoVY6vJThwIsQ/Hc2iY76FoNdTHDBdyEzVp/euT6/MmEpGYR3xJYtWGVjt8J
	 mAFq302bOGdTkCkn9tXp0cmFYcEtG7GNBBU+cjZw6GmHc8GC3fjd2xMIWAfgMx60vrvcU
	 +qhBPR9WJ0VR2SyqkGrblEaGcEQus9Jj3x6d2pcbZt7NKeZT7g2LzHRBwoYXVwxekYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SHaTZju+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.19
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012019.outbound.protection.outlook.com [52.101.53.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C95606A682;
	Tue,  8 Dec 2026 12:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C95606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SHaTZju+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k6dzSu4+l5wLRYBtodA+aavGXwcSw3NnIBOIgaNp66rNlh5UvVsc8jPp1R8e/pcoyBNICSgkLIOU+lCc7P1Py8snN5FOScmfu0UQsG6Iq56xMqQb1vHaFXjg9kuEwJUAuHQfe0/dx++07DcYkknMdgJdDKxGjIb5QTloaRmyIjs1HklSIE039+jwZE0UhS2c4sJiy7y+bS7EYJ7T2dJGb/RSNFxLbgqKOAzeeWQv2/PPD0FOaea7EHWxhjKDrfVakdjfCtaMoWu9Q6uM/c3gQ3VusuCFSUbMP1S9IJR34AavWUdJJQQ/PECldW5rKQ8vWSKAPclfaA+f18xXg5I37Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wICfSa53xmxVjizETeH+zXHDEmJmFnRAN/PLbDMBxjc=;
 b=SYeYPINhHSnpaqv6CFrVZoKVfllD/OJ/YXwRir92C5qMyyuyExC41Vo1CULgILIQxhRNwnlXNvQIWqIE2hZgU56En2ZcEPMYXKyaMlZDg/guRNDxWnxwEN674OQrmOpbexvayqwgi7xP9GYLpx/1TyUNsnTq+gur2K8Q5eIQjf/qAMLJXx9LZJ/e0fYirqvrGxhN18BXDFynhMe/TrjPl1eu1FMMMO3BrDkN+bgsi+xH1FDksRbVNCR65NYzIH5ZPmTQTv5dptXHHKiz5Am6RmzBQ5DaZ12erh4Rl+A0y+t/BWiRTFz4ITEQY1ATmQz7EDD1OZs+QuSdjBKQWSTM5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wICfSa53xmxVjizETeH+zXHDEmJmFnRAN/PLbDMBxjc=;
 b=SHaTZju+/kMOaghfznV8j/3wn/9uGlgtvlH6ht2b2YDp71fA3dsUUJTAdwwPsdF618QMmW3G1lnV3v0lJojLYPYT12dW/9vmjQeF7wMxMJBuAR3wGGNuAthvvsEeiPWxs9V2HRqrr4X9bH5oPIv3iHSYDsxnJjPQXtFYZZcNUow=
Received: from CH0PR03CA0190.namprd03.prod.outlook.com (2603:10b6:610:e4::15)
 by CH3PR12MB7572.namprd12.prod.outlook.com (2603:10b6:610:144::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:46:43 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::94) by CH0PR03CA0190.outlook.office365.com
 (2603:10b6:610:e4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Tue, 8 Dec 2026 12:46:43 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:42 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:39 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 5/7] EDAC/versalnet: Make dwidth per-controller
Date: Tue, 8 Dec 2026 18:15:18 +0530
Message-ID: <20261208124624.460000-6-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|CH3PR12MB7572:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f10bb6a-bb49-429d-de83-08df5529502f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	F5hfBqaCf6TQmdeaNTRK/FyS3QHkWtBmyrycPmbvXctOQmUhNrSQrzNKzbg1+oL90RXpeqJze6kJcpmxagj2GdOdurizVD9wSA+T0TFk//+cGe1tvmx0XrLLrVkKDy5Ovgtz5a58MW2POWLnWxjcf1OvfKt25wzbj5ldBDXuyJCwdmxLH+HbQucmaQbgHN7SKDPbGzQM4TYHFC7Hcrr5ht+1fy1udIuIroy26WO+tA3ueOO6nukUdLSmzGkF/XaaLFho3Q5AAcPk+V36an4KsEDCPBM/vC0Wy+Nleom/A9ttUm7Nw0wSkvPOyQ1IWOBtpObMy9lfDEfrNDjjxqU14T4BtGWQkJ3uHTOyayzRXSGiT21WhfbbizQUeROeF3FdXnj5MXkZkokHEgzkbscSjXJw22hpUo71e+bQKHBd6NHvYM3W8E9hwMf+5kag5QnslwZmWgGN87twpaVYAt2UXJZBhqqC+mC6k4T+IdKJeoH3ywPSBFLonML8ODb7kCoxZa6hP36WKZ6DTi7uNNXVoOlH6Xwuoc44weTIYMsb0vxzCZAquSkW8QUodW7dtdTxYykpcuotOgS/vcBPxp1ZGYr5NO+2mBqsb2IDh4VksoZs11aZVO+QEtOvh9rNbbbik5/efQvYbT6kiJwZSYoYhQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TidL+rRLkHakY720tGyQoLpiHb+Lsfcg4Bb3NJAigF1dvFsrP7qnFDmuroIMTYIfhutXrn/RJx3CAwQzrBVofIlKBGxAFJzdDI1I12XONUg6L4YiTEnW86lnhHxTbDBeAkI2756d8eQab8yyQ7Z8Y71BijaM/xSNLL770U/C5WLAhqz38XqPr5ddV/GG0A33xysJs9oqlBgpa8uuB1gW3ybTmm7S8vPSbGzL87CE36yI6skp+2vmOx3FZw65Qd936sXVqL5dM2f3P47vcAUlV/zgTyR6SNLuzQbeDEpLG4s4jLGp0sB/pDRlv9iUrLECNt0fjR0wvIGnZ6EXwHgf7s8Rw8cwRuukYzwvAmBzEVZrGdHZ/mJ0A+3MZshZAtwFhS4ES3QL5IAvQU5ej85qKF3C7pXU3wrgrYQ+Qtt9BGGTiNC0gVTOMjt+ApsHBYhE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:43.6667
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f10bb6a-bb49-429d-de83-08df5529502f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7572

Currently dwidth is a single scalar in mc_priv, so each call to
init_one_mc() overwrites the previous controller's value.

Fix this by converting dwidth to a per-controller array and passing
the device type directly to mc_init() from the detected dtype.
This also updates the DIMM device type reported in EDAC.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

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
index a988c4294b01..d11bb91e9b87 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -143,7 +143,7 @@ struct ecc_status {
  * @num_ctrl:		Number of DDR memory controllers.
  * @error_id:		The error id.
  * @error_level:	The error level.
- * @dwidth:		Width of data bus excluding ECC bits.
+ * @dwidth:		Per-controller data bus width excluding ECC bits.
  * @part_len:		The support of the message received.
  * @regs:		The registers sent on the rpmsg.
  * @adec:		Address decode registers.
@@ -157,7 +157,7 @@ struct mc_priv {
 	u32 num_ctrl;
 	u32 error_id;
 	u32 error_level;
-	u32 dwidth;
+	enum dev_type dwidth[NUM_CONTROLLERS];
 	u32 part_len;
 	u32 regs[REG_MAX];
 	u32 adec[ADEC_MAX];
@@ -403,7 +403,7 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	else
 		ilc_base_ctrl_add = ilcmem_base - low_mem_offset;
 
-	if (priv->dwidth == DEV_X16) {
+	if (priv->dwidth[controller] == DEV_X16) {
 		blk = err_addr / MC5_X16_SIZE;
 		rsh_req_addr = (blk << 8) + ilc_base_ctrl_add;
 		err_addr = rsh_req_addr * interleave * 2;
@@ -477,9 +477,9 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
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
@@ -505,7 +505,7 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
 			dimm->edac_mode = EDAC_SECDED;
 			dimm->mtype = MEM_DDR5;
 			dimm->grain = MC5_ERR_GRAIN;
-			dimm->dtype = priv->dwidth;
+			dimm->dtype = dtype;
 		}
 	}
 }
@@ -914,7 +914,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	if (rc)
 		goto err_put_dev;
 
-	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
+	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
 		rc = -ENOMEM;
@@ -922,7 +922,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	mci->pdev = dev;
-	mc_init(mci, dev);
+	mc_init(mci, dev, dt);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
@@ -931,7 +931,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dt;
+	priv->dwidth[i] = dt;
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.43.0

