Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991024;
	b=tCpgfkPpTUDeQ9nnSldqDE6W+FBa8SDLNHWiD8ZD5k+QgxIQ4e8rKMsjLnQyTc0/8k8J
	 IvKkkEp6r1TPZ1fgEqp3KpGWwdWJ6BZ2xKU5rasjqEJMxSgD+ES9fqFvthEU+hSsZrTbW
	 vuaXg0nwb8kohpLWVlUoQm9vDolmlPxODUDsMyUkkNFfsRHgGXdD8Wo2la0J2+SIQJ5No
	 Y8AqDej5RCDGBsgkGgIFOPyU3YqWx0FhGYJfmbPR+DzUL8GIDXqjPJirGjPO04LuOMpTg
	 5cUfaBcgoMGzVjfNIOb94EwqEgJMIbNSiWST4z2nAQDd3lVsx/si9zLS7LnipGLRIIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991024;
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
	bh=exBu1Vcix1mrYmov4pKiWINs5ETSWqoNUXeIcwQmh3Y=;
	b=pdOYJxyIv68K2QJZxFlb1OEC0w772VPrGI3IdVw5u7xMZcFUFwQ1socij2wG8ODWZK3i
	 y23/fSrwNqIVxrXcqtJ2a73oith4EHVP32Go0AWtzt35Io6fFeCw/SpQ6oP9Qnbe/FvBB
	 njdulL3/LarmLFIW7AI3zCb6P6X7RN7xZBI9JgCC/az1izDvmtqE7dDgCnO6PF2BqxWfJ
	 4V7tISAjHnY92HcOAOxaTLBdXA7xmKKax1dA9V3Y9sSmP2rqBi4YTR+TsRXm9uEtRwOlk
	 1Sw6L5nqCLZ92ErukmJ0bHX3Mqvgbt2rxFCxZmE31DkHp5WFx/p1ncanFp+MDi6fQEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cxm4MaBU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.60
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012060.outbound.protection.outlook.com [40.107.209.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864F1606A68D;
	Fri, 11 Dec 2026 12:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864F1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cxm4MaBU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nWjwiowpQYY3Q/LDuASN4QHBu6ToV4Yyr4Z9UTaHqlUfizhnG0FcojEZliQxgsQulc6rVsRjaphK3W15nCbvO0TTh0g5r8RCEOUohQ2+dCJmWlxHvJzJIkSBSPbOemT1/6MEStE6Y87/9rlhnzl71nmGsQpIhmFOoyznjby6VkmpINTnIxuErCNB2PaATZr8HMpxnd1vWGI/3Z4fg2JFKCJfO0CtUzYP8favFvjsjbS6U71fVDrx6QUXXlsLmjCAbL2r6LV819dwdDKag8unvz1erK9cF7b3zjHhWv5CJAcXJ7InoIerqqm6CsV+pKUzuY4GSasQR0nPtMZO/wqoIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=exBu1Vcix1mrYmov4pKiWINs5ETSWqoNUXeIcwQmh3Y=;
 b=DyqhK0aGglzhsDBSBmbdu+HbiNGaBwrfqM2odaxFS8r/C8pxiZcFdHboWfqX23cWlembfVBh4zQWfQvgCKoVFAssyL929WfBDDYCkKyremOei2rO5P8ywKcgq4WxO2ybCQZsp2e1XZJ2IKqHkB8HwKFMUeBwMKyVvxnazePFbLy1yZnE9O6Xdux4awK95FFss21Z3KYRbbzv/mx7kgJ7BgUzMyRitYwRCi0pv6NY2Vezz5QvRQ3gyUTI0iy+G1C3JJPCKo8yT3FMd7Iqo8JoIOVLq3jrL4Dn+2w2Hg5JxdYTPbn50o7so7EwUU/IweEQdkqwYh4jMMvJzeodtJs6rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=exBu1Vcix1mrYmov4pKiWINs5ETSWqoNUXeIcwQmh3Y=;
 b=cxm4MaBUVuS1fixKF/+QEDsG2a7vQtxxwego1XmObHNhJpvy1hZtLmp14YJqukmaQmgQhxS/4s4Odra3cOyyINGDTO9yyjbCe0owvNLBjrVeFJJ3j+MRa6GtMo7EKlZxuB5rzUoMJ8KI3pMvB0mgWyw5jrWqd9QS3dsnccNtM5o=
Received: from BL1PR13CA0285.namprd13.prod.outlook.com (2603:10b6:208:2bc::20)
 by PH7PR12MB6719.namprd12.prod.outlook.com (2603:10b6:510:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 12:10:18 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::24) by BL1PR13CA0285.outlook.office365.com
 (2603:10b6:208:2bc::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 12:10:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:10:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:10:02 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:59 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 7/7] EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
Date: Fri, 11 Dec 2026 17:38:13 +0530
Message-ID: <20261211120936.1762656-8-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 2932bb0d-5489-4a48-cc1d-08df577fb8bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|56012099006|261021123027099003|261102123227099003|261022075727099003|10067099003|261021121427099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	JYSmxc5Jouo1Dth2hXuXkPSRhsdvkWS1P+IrraaEWGE3qNcUhBsIOXpu7+bwPCEaF3iECbxv0DBRU52L8FbVCvNLmF7DIhjX7SYZ+dRJR/KbZeMD8cjg1VFR5S1w1ztKDoOm24RF6E74WQnd1Ye+jf2/6rUtWPhoM4HBLFto3Ti25S3tp1OYW1ru3MH9X9WLQHgQKMPfuSpPVpSCvxoFe9OfJJWn53Hoqybw38fnPUsOo7JDxUfFHC230mZQUPR3R6Xsh7sh49ylPiKCPQjTPzRwpRlUhBPsnnRx2SWw6e4EBAhqtVpUykcvNjA+Ub88xSWJ7gUjUV5Wvj1ZDR6OVS5pLKRtnik71BWvf5v/3haQEVANrfD9npUIuCm94L5KndZP/M1HHlBc/0+dJx6Cdx3yuL6mHfZLjrGF449QpaJgxD+qLcxbEAGtvq+zKqmHqXVUn04WmI6Q30+GCiHu2Evris75DwN9a0VP8AV8pBrBTmabaEEBA/KdRrOqTRFbldx/bMqc6GqyqDxtWAOAP2BsEckqJqqqaoucbct4a6ccHXL15phCz5Eh2pRm2a+pIvfx/ieZAugUjPhTqX/hhd4OQ1cnzCGeXXANefbKKPCiVGkGiXyq6ogelPNKyhYfxqo9/oV2LeTi6AQJUThFMDjxG+MgQV5FiFqrUbWQVbRCFpivxyVLu0kZoWGuzFnR0dwBGyy4kL4JhMoeEaIq6Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(56012099006)(261021123027099003)(261102123227099003)(261022075727099003)(10067099003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4IbU86+eyQIdtm2B/3cfEyXFUr2EeTdXoYuKyzsP8/uFJQ6neWJp7duiwr64oMyzoLVqrlMPcIoRPdp/e5ODGSToIrsO0XHvjV4AqNIEF0iHFh5/2lBBS7/jhxjlRE8Zj5qIrmc9xhwajRxcn25n9mj7/dVTvbpwB35DiaB2JeKbN7v/NHLZmruxCaTOhKJWB7wI8W4IRU/4Bu4UpmXRH164iB9SgMBYGA9XBC1rh+1dhLYPWpGmXa/2tLTxaL6v3577fF00U5kiiZqTQEQwQKv2nthSAxjruHFkJOfr8/oVXEgbxi1lnhTDPDVO+axYzCU79IEkkuHSjuvly9XPVw1UC+e5Ekqsixo+tdS5jRDl92+GkshZ8yoxTRBNQnd9jMCpsueiuFbVevLwzBZRceAB9ZlNJKTE2VBBKr4h23tmIsoBZ0tpChEBVpPPKdAh
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:10:18.1233
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2932bb0d-5489-4a48-cc1d-08df577fb8bb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719

Move platform_set_drvdata() out of init_one_mc() and into mc_probe()
so that the driver data is set once during probe rather than being
redundantly set on each memory controller initialization.

The pdev parameter in init_one_mc() and init_versalnet() is no longer
referenced. Remove it from both function signatures.

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

(no changes since v2)

Changes in v2:
Add reviewed-by tag

 drivers/edac/versalnet_edac.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 614d8c149ddd..af61e141ee67 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -935,7 +935,7 @@ static enum dev_type get_dtype(struct mc_priv *priv, int i)
 	return dtype;
 }
 
-static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
+static int init_one_mc(struct mc_priv *priv, int i)
 {
 	struct edac_mc_layer layers[2];
 	u32 num_chans, rank, config;
@@ -992,8 +992,6 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	priv->mci[i] = mci;
 	priv->dwidth[i] = dtype;
 
-	platform_set_drvdata(pdev, priv);
-
 	return 0;
 
 err_mc_free:
@@ -1006,12 +1004,12 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	return rc;
 }
 
-static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
+static int init_versalnet(struct mc_priv *priv)
 {
 	int rc, i;
 
 	for (i = 0; i < priv->num_ctrl; i++) {
-		rc = init_one_mc(priv, pdev, i);
+		rc = init_one_mc(priv, i);
 		if (rc) {
 			while (i--)
 				remove_one_mc(priv, i);
@@ -1059,6 +1057,7 @@ static int mc_probe(struct platform_device *pdev)
 	}
 
 	priv->dev = &pdev->dev;
+	platform_set_drvdata(pdev, priv);
 	mutex_init(&priv->ept_lock);
 	init_completion(&priv->rpmsg_ready);
 	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
@@ -1099,7 +1098,7 @@ static int mc_probe(struct platform_device *pdev)
 		goto err_init;
 	}
 
-	rc = init_versalnet(priv, pdev);
+	rc = init_versalnet(priv);
 	if (rc)
 		goto err_init;
 
-- 
2.43.0

