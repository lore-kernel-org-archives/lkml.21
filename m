Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991013;
	b=MzpOrC097kJI/RjQ/iyaUQU6OmU4CfwRfyymgs6+dxUNtUrqDOh5En4ht87J//fLXijn
	 /hU7BXT0UlMkUZ9ExBF4Fie11koH40feZdSrEDFBxZUb3peSaE3EbM2NItig6v7q+Lb06
	 tavspD6lZe90kufZ6PUek6rq0MtAkphT0e0qe1v4a49cLu1b4R4nFG5M1InL35//v0yu6
	 Dbq1ZoyUxpybqiLsSQi8gPJwhj+cAzp8gRJ2awopOh2LZFy0aTW9x5EuSZzBq+alMUAAb
	 KAaV1KFGal0tQLfa0mE5nB+a4Fr29upAyghL4gsqvRov0rlBHOpiTgTD7WYpTul7VQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991013;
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
	bh=FPOBsEHeBBKRd8BULVFYJXwLiElPUvdvv4xdiafgpx8=;
	b=4H0u0/4pHqSlWaK8f7WCptExDoRx9NQ+hh8ia1L9hsPP6+nLqwC/+SZk8wh/zMJ83Oua
	 DY8UdfJq3K42JRwcVspTRaw7q3sPAB8ReAl8t1GuLz+uxL5cbeycw/YdFB57mxzwZcOJH
	 Yc7ldCSKHSeuwhbKUXP1tn1x7HnrQuAjXUb89Jiv0ZepvcOeNcNjKRgRpaJUuZnn08EFU
	 J32+1nMw7DgsE8LGK+XMQD6D42J20vgeOzNiBvmujctIjlWHNzsNdLPfcsFk2rGt3gkfy
	 Jaz7pbUM+0EJL9nJJN9mGopt5UT78a3HuaXFmBbqxyNnglkvBt2D68LVNJ6nlnk1vuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z97jVuLl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.53
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012053.outbound.protection.outlook.com [52.101.48.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D650606A68D;
	Fri, 11 Dec 2026 12:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D650606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z97jVuLl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vC1hXrN31Y9BRQ08AEVxTKdfJSReX4FIKMh5RD2tKUUgqbNquiuTVmRsk3WuNsntD/oGDQRduzIVkzOw6/oINoWzl7vMvDQ751eQpphY68fSUDD0vKXi2dOTfK7peN0zjPvW+HU+2k+HkgRxL4K0SuGQR+t/7DjLnUyE0W2P6WboaYFA0vYT9W4JeeQlA4JoMoaLaqARp65m3ICfx5GcAjpmfxrZ8sJVzX9gVMdx368ov20l1Bcq/E8TEYwQKP4zauQznBUDvsWBtBjyO61GkhpCwChOXtq6mcqiqnpf+ycFce3nYW7rZ/jIB8IN7ZV/LqGrnZC7Tg83eEoh5EUwHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FPOBsEHeBBKRd8BULVFYJXwLiElPUvdvv4xdiafgpx8=;
 b=wUQaow32J2TEfuwrUkdC1Nwy/vpoo7WCfvkrT0ndPUmNQhjCjSGXRUPC/TMjkqR6U78+3DB0xBfznLxorXFMtUR4fBy8aVmte8g2FQYunGZ9DOYVd2FbbYFyj1OVTslmIRfUcQPWFSPhh2q6jB1CjpN+22I+0IpWvWx48YbMTmOqKXxWadmSsaaJxL6YNp17WJoDh3RtKs6+5eYyXij+fx5Q9Qpbfm2mPBauEFnE592iSFxfWIsvS4EqEu6hXkaJ5ccon0AOqB5q0KwgVQKS1HNEV3vYCe0wqh1kfRF8TZvu6Ycd5gxxpH11VsmiNk2a/p1jsvB4RZqf8sMZ+2B7LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FPOBsEHeBBKRd8BULVFYJXwLiElPUvdvv4xdiafgpx8=;
 b=Z97jVuLlf0j8XlxqP+ju0kcniHPQj5B7bAp8LIJxia0ac+0dbIbU7KSXVH8I5LxuQKDow+kWxjOEm+ZD8mNz3wAiRRv280p0r0n1+2GVP9kofp4lDS7wktpg/j5Ko9Do5zJwGIVO3xfFpuwFCi+eKuj0D7a32P3TgkEY+rjOHOc=
Received: from BL1PR13CA0276.namprd13.prod.outlook.com (2603:10b6:208:2bc::11)
 by DS4PR12MB9610.namprd12.prod.outlook.com (2603:10b6:8:277::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:10:09 +0000
Received: from MN7PEPF0000014B.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::7) by BL1PR13CA0276.outlook.office365.com
 (2603:10b6:208:2bc::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.0 via Frontend Transport; Fri, 11
 Dec 2026 12:10:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014B.mail.protection.outlook.com (10.167.254.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:10:08 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:57 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:56 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:53 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 5/7] EDAC/versalnet: Make dwidth per-controller
Date: Fri, 11 Dec 2026 17:38:11 +0530
Message-ID: <20261211120936.1762656-6-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014B:EE_|DS4PR12MB9610:EE_
X-MS-Office365-Filtering-Correlation-Id: 96b95af3-9d25-47ce-10b0-08df577fb31b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|376014|36860700016|11063799006|261009223027099003|13003099007|22082099003|18002099003|261028144727099003|10067099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	3f7Yx5nZ/I7VES2OgWvFoL8llHpDgIsoC+33sRvfZDkv2/liYiZzRfxlC/EAjQ404uWAY9inzvuLxis49r8F3BzUgrJKhN9TOEz1WDwR0gUFe2ET4VHtwvJ/+gXk0Ui8KWmx9Lqyj6biz6ibn1fpEWev1vJEY5sowbWjES97HYd0xwIB8GtFp0NYSdbZYiN7R6QdeV9mGgQi4A+fTu62N9IFhYB4K1txpxY2tstFCCjk92Uf75FghxU+AlTuz4+1ObOZNJrCr/dsBq6Q+vkoSG3BMrhtx/RcKIC5YPlqZ7JqyCNqz+hYLGZihEIUlTH15UP7Htsrh6grfRdj/tLH3fnQWsgwMD2T9LfOaBYQ/CcuqZpMknWfP+WvQtX3QpbTgqm0OYHeEy4vpYZ0D1FN7CAxwbHyq2SCSPmVQEzLPY4CkwBV1PydzoQXV1rTLJHVnYpMi1vh4rvM0k0lVS23t1JXMr49rNWEKxhXXnTpF9YOGzg8OXcQt5M15HqGpn8rKArD4EeuAVkfJ4q4ClYUZ21+DegOu5biNbjuc2x4HeYf+cuiCC1hGkma+6YLtv7MhXE21e6OpHz2L8KzAghXcDmh5RsxCT0CsIJnwoA1Q+8vgFuuHh7bW58wk6Gozlae3gJQsv6wsXwSPtPHmfk7hg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(376014)(36860700016)(11063799006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KaKSNKyAVMgAd1J9e4OQ+RhaIcEtRiEcsZbU6JKK4iWBZk0J6fvnHd2aaJaUkmvlfW0Q8kt+lJ2muv2wGRCVzwKplRwVOmAfwv9YETdhRYV5h+hEtH+TRGDEWalDUbBvdXN2c7FlLZGLLANO5HYjdzhM/WK4wbwi8cAVXcNrp/QVM6OKtP+yt1b5m+bkFZPoALSsKqTS+2c+ZAYbFUFbeJjR1XPVdOInRIdlSuZ5Auyty6NxFeu33Z5XGnPEMmh1iFutk4sHR8CQfynxLqo9f8SSqgV0aBq3cLs46ubfD1H7cM5CYIZq/Pz6quBZ7ivzDUVADXwwm8Mwvfgk1yLEmOU9isoqsYBZF5ENTof1QlNM8gJ10dIsIZFUvmczVflWimK2GUENgai6LnjS0nwybyf3MtqoKJu5dRT23+6lilI58fzOeW/fhTbhWK6lIOn2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:10:08.6823
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96b95af3-9d25-47ce-10b0-08df577fb31b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9610

Currently dwidth is a single scalar in mc_priv, so each call to
init_one_mc() overwrites the previous controller's value.

Fix this by converting dwidth to a per-controller array and passing
the device type directly to mc_init() from the detected dtype.
This also updates the DIMM device type reported in EDAC.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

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
index f39fdbfbd720..e436aea12a44 100644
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
@@ -915,7 +915,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	if (rc)
 		goto err_put_dev;
 
-	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
+	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
 		rc = -ENOMEM;
@@ -923,7 +923,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	mci->pdev = dev;
-	mc_init(mci, dev);
+	mc_init(mci, dev, dtype);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
@@ -932,7 +932,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dtype;
+	priv->dwidth[i] = dtype;
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.43.0

