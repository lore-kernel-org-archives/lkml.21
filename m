Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530238;
	b=E+9ViIKAVgBg41u4aFGo5eFYRHpEb328UGB+LZm1HGtk1nvCm2OBkMIZdNAs0yZllHt6
	 h/Tx9jId+EhchIZvITwNa7P4WqwP9K2tuz3/iS7imAj0lUH6CTQil9KKFFOQ2qq5aV3aw
	 7+70TktOfgxlUhpo1xP52d90OiYJMWrAJxCcnAy6BYlGFEOGeScF3BG59fCit9uGL/GF9
	 RYBJkO2DVnD8G3DryBIfdzJStbtGEsnTVXzprawJGnnpxdOi14C1pibt65vrF5jg1jI7x
	 3Nf1kc3Np0NyqPb2d+sfUBcuUS3lBUEpR4fxQRMOvvMUCgYApsZyuK71e1lY9MeetZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530238;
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
	bh=DhpJK99rg8JbwQpH6r7wmK9uKkiXxIUFfrv71x/zSNU=;
	b=BecXTu1bFRpUHvsip5Ugbv8V3Z2RMRemq0mqUC4KypxNhKzY/TUDBHq0+55XKldK6WMp
	 MqCEYsB+mCbNTj9jS0u4+l6BYUB8dMOsfB5NUW9Ho6k1IxQS2Ok6v5RO9NCTvGkINHvEg
	 fsPDO69PiYo53lupQDWfiumb9FPr0j9KxnZ56qYyU3BGov9Ysigi63NMglNW/1XwfIs61
	 G3dPPLZd9m6+YiVoetB6MHptFbQMVFE7t4xL1vdl2Gs82VmhCL2LROo2q7COp0AF9Ic1i
	 yGk+GXUhUIBd/1Pt7C8V4T1fAldAxg3YgcJiy87sISnqvAJ7Ff1mJadR7LF7mVc4O6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lSp9sZuC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.21
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012021.outbound.protection.outlook.com [40.107.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B842606A692;
	Tue, 29 Dec 2026 07:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B842606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lSp9sZuC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AAOec7tFs01Vh7d/djEUx1H5iE4UXOq3VvQTLJPZaqjtM4ztistlP3BzLmjwx2hkm+YNuUtXJy87JFU+4IW2ntt61GxMw36kobRfVnVwEoWcl9vWKlLBlLV5asu5fYQpVwCHdHqatkBQM4kSwboBW6PzZUL5wfMpM/yBRmqDvzsoQPI7DwcO5rN6RZ89/PTXbqZfymBqxB3DgQcsc9zDzKov/apFgChLHYiBmbA2H3EUSoy6vXGes+EyWGI3ZvD37yfak/PbvTjVDQaoXw3Gj3YYvzkZ/18COh3pdKZzu5YZfgVV91VHM9xVlup/KFNFIvYquwyp5TpZH1HJtHC31A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhpJK99rg8JbwQpH6r7wmK9uKkiXxIUFfrv71x/zSNU=;
 b=rv8PHM3nY2mJ2OIn3SZJjNhAjfKpcpjBj4nB/GfLx5zL7AjltI2X22SzI1oGnRXEE97v86VxwivPOQ8i8b+yMLPQCQEg2zc1/hy4vHqzXB+4LbiikJ5rGyQkxO3K3EKkEKDlf7h/hEDoWINsRVlaZKkNEeLx55Lg2Y8Lm5M6KoRZqA7ynfPES3MIrrx21oJ6D+A8tkgwfy6qprEy0fJjHcGJWuYylN9Ry06SEOuzcyKEuH+H/zkXopDnGsyNX/Q6BhxToSe1rNaISvT9SXe1RLjaGZ5YXxP9UKvdRJLq0AdCFzvt+4gPvbpzVzdWTZlyvgqH4nr4tZWbChNSB0y6Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DhpJK99rg8JbwQpH6r7wmK9uKkiXxIUFfrv71x/zSNU=;
 b=lSp9sZuCIRAW4fzlVPmDr1NBZYF5xE6AbWOgBqszRG3dDclB25yGq/VaglEKtrJz/EXDTZmMt+FkIyHORazqV9+02RyM2EgiBme52beW7Kcc5b/Xbxj4M17L/CR0P5sNlHjAcHsrUocuwnpXny3o/N5JG6wdAxw+VEYUJ+vvacc=
Received: from CH0PR03CA0227.namprd03.prod.outlook.com (2603:10b6:610:e7::22)
 by MN0PR12MB6246.namprd12.prod.outlook.com (2603:10b6:208:3c2::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:43:53 +0000
Received: from DS4PEPF000001BF.namprd21.prod.outlook.com
 (2603:10b6:610:e7:cafe::45) by CH0PR03CA0227.outlook.office365.com
 (2603:10b6:610:e7::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Tue, 29 Dec 2026 07:43:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001BF.mail.protection.outlook.com (10.167.23.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:53 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:52 -0600
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:49 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 6/6] EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
Date: Tue, 29 Dec 2026 13:12:47 +0530
Message-ID: <20261229074327.1526185-7-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BF:EE_|MN0PR12MB6246:EE_
X-MS-Office365-Filtering-Correlation-Id: c405fd41-f36f-46e6-b3d6-08df657f7c99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|261223233116899003|376014|82310400026|23010399003|1800799024|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	AGKHrRCBaHBbluyKaHXZ6PeDkbY1bjXCME4YfJriJ9PeuFZrjNQ1gCJkXhfJxrDRjFtifpcDHGsy040zFni7zCZxoxFSS3SQdB+gnnCStzaVTE7bEDM3rpK8uIi0KgJqUcuSjnGiCXivgTvdO38sFP5oFi1x0SpoHToAvQi9ajdflavpgVeaupJflpk4nR4Yh75nL3Sn2P9x7btVXW7p8ZKmTt+fK/Lf5F/Vs42fqD7A3xLs4QKQbXJgOA6B0ghIJqUal/rJezMVVn5HiZmsUhypM4N8O1TyFHNlQvvO48tqsArR2mX2gWSxCXkVHUqSfnYTbh6Vh/Ue5Q+urFv7JRqNlcJYSQQsk+jby/disjEJz2eE3yLlMZS3A+P+SyFaU0C90KED2Wjva1XNWOct4W7UuN2K32JNCFpi5bfIZ8kvzLk/Nn4LuGPEFcgspz3LmAXKt0nPzKX/um4JygBP84JAJd1FHfWxK1s4+ZHbv34ZRyF9GH94H/XbdMx7Kv+D8tuALJZtHuaXhydsyTm9XPH8yFDpKzT6BNinIXZXxDie0WssUJuosmlGFbC3SNAcqDocKy4pUWi0WhvAVK/uBC9hxv8x+EtD+kpPpKwJMDsmrRN3h2TM9UrVe4uzi9xY0xaFbPERw6oTtrnGlpjOn2ay07chdRMrdimVMg9IYByZC+596Z7+fSyaWYmXG3lGVB7WMPAPMgBgowe3ITi3xQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(261223233116899003)(376014)(82310400026)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Hrvx9rjAeAj97mBjOHJzhrHIwW6RWbXRG6oc/epnlb3EZhRJauR8q9kzcG8jtSWBnqodKNnvgiCXMB51wtYqYkgA1Y8recxpvEl7dHMQRSkwvPFdmpdveN/5T9WhDd+uJ8sGVqwcPmmwQkcMeL5aerd783LE+JHj4RPD9dcdjGDOgb5MnmWDOLBCcIOd8nrMhESoDq0ULPa+TM95tl6i9+60Gh/IjczRhcL6i7cJc8l+ThTDt4MjfFvXUuntPLyrw6Ug0bYfl2lmqPDwfzmJWqlWjpP7ZA5/WKOon556WGWH5jlYsey6ysMB4tBDru7aQUJ/AaJrUYpiDxWmdY5MACMzVRnTuZk+ZD2hm+fCEKTMTzD+DsgWwA52rHpmRYWh7LCs6mqc+ZLAbnsxx1hA2f9kBi8E5S8JlRw043h1ZKE8QJd4Z4bBLlCvXnoOzhBY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:53.4130
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c405fd41-f36f-46e6-b3d6-08df657f7c99
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001BF.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6246

Move platform_set_drvdata() out of init_one_mc() and into mc_probe()
so that the driver data is set once during probe rather than being
redundantly set on each memory controller initialization.

The pdev parameter in init_one_mc() and init_versalnet() is no longer
referenced. Remove it from both function signatures.

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v7:
Squashed one patch into another and
renumbered the remaining patches accordingly.

Changes in v2:
Add reviewed-by tag

 drivers/edac/versalnet_edac.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index d9d04c522256..929cbccd9c54 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -890,7 +890,7 @@ static enum dev_type get_dtype(struct mc_priv *priv, int i)
 	return dtype;
 }
 
-static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
+static int init_one_mc(struct mc_priv *priv, int i)
 {
 	struct edac_mc_layer layers[2];
 	u32 num_chans, rank, config;
@@ -947,8 +947,6 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	priv->mci[i] = mci;
 	priv->dwidth[i] = dtype;
 
-	platform_set_drvdata(pdev, priv);
-
 	return 0;
 
 err_mc_free:
@@ -961,12 +959,12 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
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
@@ -1014,6 +1012,7 @@ static int mc_probe(struct platform_device *pdev)
 	}
 
 	priv->dev = &pdev->dev;
+	platform_set_drvdata(pdev, priv);
 	mutex_init(&priv->ept_lock);
 	init_completion(&priv->rpmsg_ready);
 	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
@@ -1054,7 +1053,7 @@ static int mc_probe(struct platform_device *pdev)
 		goto err_init;
 	}
 
-	rc = init_versalnet(priv, pdev);
+	rc = init_versalnet(priv);
 	if (rc)
 		goto err_init;
 
-- 
2.44.4

