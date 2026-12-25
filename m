Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181657;
	b=qSS3rUi1TbA+IuPqwnTjbiLIHm3+B6tEVgCSl9OuBWyr8odI8R9Ci0pucv4XadleYHWz
	 ajZWozveikCd/89A9tf5uZeNUN1czLF1YxcCn0VkiDZuNqYGz3+wdm84u4/aAHKN8U8by
	 kHdAJFYDw6ziik8qr6OkAVicVflj1gmt/ZNh7sBK4BQcQ3EOVeXF1H7eMCvc85LZSnsnh
	 /PWct1sL3wZSC4ewX69Cj+7BOpogjyPZC/FnXKr3M9l3VciuUBBUSMHxIzynUEjYOeBfY
	 /AkR8+wWMZ1BzIs1wH7Ffsk1lPFo3KbC1QDfZ5dJrz+oI6AA96BaJ8MA3dlNs5asUjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181657;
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
	bh=vwnwAyOTZ7WPKILWaeFPAuScgTuRm+AcXCG48/R4NFk=;
	b=FQTFgrmNoSLaMOws8LfhnShMEiwp7jxrsNVlwuO+TuYsAkJOJMPGgQR3vt3IGMdG/vJl
	 y2IF7Eiwd650S31RewICxJsgv530zswsWJYwKmx1GiJO0Sk5YyTojL/YZhvaDzY/LknpM
	 JEZ2bOJO1EgVQgBX7cw7JP3OH2bxyxFLw7Dg4UKtpl3KaVGRKzqR+nBFQTkVeaTZ88WDS
	 9SStAS/GTEOfthVZPwEFXy9QveZi72B7SCvO3uIdL24bjq6siQ/7QpSyhzpKt1PSELKBC
	 kHF/Rc3pkuqioh5FkUJ6Q8NkoCsjtbVsAh+YpqkaZGc8RAsKwChQ0KyxrhLz2svtEVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cagnowXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.13
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012013.outbound.protection.outlook.com [40.93.195.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17032606A321;
	Fri, 25 Dec 2026 06:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17032606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cagnowXh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aCV03E7PmwnVmiRNEa0ihrxiqLH8cDT9T1XvQagstPGx9d25rBBbrTsR99tT0RPh3gZsPn85cZLNpMCXhe78gn9+2ouJcnE5wJTX/HlzdxHCAM7TK2FxwfNuOjRkuRFRal4VouBvWooC0s9ODo5bk4outWqSM2Gv98vsCLsJC/4jmkgyfuZqlgCTmKZuiS2t34GKpe52Td1EqA5snhAZNl76AjcoNsE8oBoGn0ODtUJPjw3cjGPR6ACVmyJXXVOv8ow1/pnag7mL4/8QQwlvxNcUFKrlX7mpIwF+78KtXlkonMLokg64n4rNr5N6J59+AiswyJuphe4iwsc95+GC9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vwnwAyOTZ7WPKILWaeFPAuScgTuRm+AcXCG48/R4NFk=;
 b=LUJaKpWDJ2AgOze7Bhef4CUnteaziW41jk27AJMTWOoAyZsM7HAdt+J+Vas6Du3gSvEkntD9YQx0ApmQhU0hIhXvUW7i7x3E6a2f3B0wqyaAbLEZM4a2NoAA2rtOaVysYxpmUUB2lg+iGtbMGGZfcEq/VXKop0nMZP/Uk1YcVdVaVM3am1YWTkaSnxD7Wt/jLpYXIKUY9OHb7idVxvVgKMUbGW2Q2Gfaa1dPk56JUkc3Prh6UtC8I3MnuzaWPp2zgXIykm+Rz6zQR8KgJkt+JGnlShc5QdkrvWTDxcFfZu/95NWkuC/9mvsdzAktEcVLyRGlnZQ84iFElmnvV3PH5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vwnwAyOTZ7WPKILWaeFPAuScgTuRm+AcXCG48/R4NFk=;
 b=cagnowXh63qbL6oZkyxfUzZ7YaFZp4+LcY++nFW5C1q3AwY244JqOaEWysALoSEMStEXjToZJKsxLRklZ/AXuvULhBEgdt0E8r84tewMMZBaZTuD1K3Hl5TnoU6s9oqxF1+66WLdqRiYaBU0EhFm9XB2uCkN4mqi/aOOMAQJjrQ=
Received: from SJ0PR13CA0080.namprd13.prod.outlook.com (2603:10b6:a03:2c4::25)
 by CH3PR12MB473303.namprd12.prod.outlook.com (2603:10b6:610:34c::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 06:54:13 +0000
Received: from MW1PEPF0001888F.namprd03.prod.outlook.com
 (2603:10b6:a03:2c4:cafe::6f) by SJ0PR13CA0080.outlook.office365.com
 (2603:10b6:a03:2c4::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 25
 Dec 2026 06:54:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF0001888F.mail.protection.outlook.com (10.167.249.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:54:12 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:54:12 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:54:11 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:54:08 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 6/7] EDAC/versalnet: Make dwidth per-controller
Date: Fri, 25 Dec 2026 12:23:38 +0530
Message-ID: <20261225065339.317471-7-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888F:EE_|CH3PR12MB473303:EE_
X-MS-Office365-Filtering-Correlation-Id: eebc0a58-f5a8-4692-c10c-08df6253e26d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	YgrF5Cg35TIILl8bLsEjhHEZsVZFjwmcKFiktttcaJbrHrDAoY7+KwECJWD+Ffu9zQwcjAV3PVBKjXRhApsSpjetKjZP3Y4iNpln4f0w4cXes75ZOJjsM6UZsb2NugdFH4L3MgBrcC4nRCHf09rq0cHBe4+uPZ3OsyTDHSDHKlVcFGG5ta+CDWU14BIcJTtplBjeYrG19iQrnTApE9sl9cLDo/oB/uTpubsNYAq1tg8S4o85heULL7O2M58HLqvZUVRurmhk7lTB5e9k5EeU0aGp81V/q7bz4i01EzTN2iuzORYZLOk/hqL0wzV3TBteyllW7n3kZ2I0d92f4JDvWW52reFUfUdGyf5raAnXdaQQ5g91+hnqz8PEBpa8vum+T726wFvQ76rDrOzmVuCxPpi0LHhMd9IHv4F2sYbDz2DTm/11tLLH54/6DU+5LGZLEz5WvZOImGXNmImApAPE1H6/8HnwUzZbWA9FDWYsH3AyrYc2Y8igqD7LJK2ew6pWg0WTpkE5M0h1iUtNY4A/vK3BTaancir04eIsVC8UXKvmWqUZoV9DnQQXLOMkSkoMxejtty+ZRInMgQM52RnpTCILrw6Di5WV442eVNcp+Ic80MOoN6VGJ+vx6Ac6D9XfoGO8NDRxwpDIxDhzYjpH/w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9FVboWVyOcZpbCBD6D8fPKDnVDIbY50vteJ4yl1688xVlM1FXCNOsvZNLE4Fu1/Nfeh7oMy6FWM/U2j6ooWKPVn41Cf/BsEiWsW0poFVjdpOIO+xKJSIt4gc1f4/jZmY+AnrzLPxDCizI5Zz/keXQWZ08mksv87xWCAze7BN+7xdy3QM2N4yGQqiz9MQWbt7Hn3JLxfRZLLa2LiKkBoQ27F7QA+1rOZ/vW3RXN4YBjk394Bm+guhtLMXFeQ55v5lnon+tgr9XF0AFc9N2eh+HC2MDdEHBP1G63i/F/F4ypeoiSCv2OMVi/szY3Wk/dbQh/1RWlYc70xJ3MZt08icY2+z1JHgiZ2eZKENnpyj2sSBWWM9w2ZNQNdKozrgdtj+T/mWkV/+TNLFj88Q/TjhpUqHqMgJ8r0IAmuER8pXv8FW3YmpJG6ML6/E2flx5hNn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:54:12.9206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eebc0a58-f5a8-4692-c10c-08df6253e26d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB473303

Currently dwidth is a single scalar in mc_priv, so each call to
init_one_mc() overwrites the previous controller's value.

Fix this by converting dwidth to a per-controller array and passing
the device type directly to mc_init() from the detected dtype.
This also updates the DIMM device type reported in EDAC.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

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
index 301cf82909e6..fd682c4aa168 100644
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
@@ -923,7 +923,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	if (rc)
 		goto err_put_dev;
 
-	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
+	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
 		rc = -ENOMEM;
@@ -931,7 +931,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	mci->pdev = dev;
-	mc_init(mci, dev);
+	mc_init(mci, dev, dtype);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
@@ -940,7 +940,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	}
 
 	priv->mci[i] = mci;
-	priv->dwidth = dtype;
+	priv->dwidth[i] = dtype;
 
 	platform_set_drvdata(pdev, priv);
 
-- 
2.43.0

