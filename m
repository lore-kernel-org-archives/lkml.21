Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181661;
	b=wmxZNzMOPEf3dBwQ5fL702pf6yLJmKFqaNeeOyNhTcgAiGGeHvQe8i6EziedvLa6pZrY
	 YIEZZRJg0gl0P50j3urG0eSSwWFz5JSEqqkOATv9FELLu95U6czK7Bnc/NgKr+VifedQK
	 3YyAKdgI4H9hvYHxr9whWvd1e1/mVFgsFBk6YhZDqeZ3F+StBN/Nrg60oo/FfZTYIuZo7
	 yFaMfFZ1knzYjGMCZfEE8xbiBblhc7VMnH6Ioj0UqFOuI94KPROGuxQMOTn5OcTqG657D
	 wLpd3//DLOi7d5oE54k2ZaDd2rh+niO1B3BTbnSwopVrdiqBs3FyZp0r2RWmXVz2vsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181661;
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
	bh=sMUGhv5UVa8Y8Rv+waqfP2OWQcn898UvZvnieA8npRg=;
	b=D8/Wa39ERrde1FxTbWXpnOBrLCIXcxRUTnS+UV/9i3XOphT8qRuw0hUroZ5EiwPS9fga
	 nQG1ynnXzyn9tsbi7VfoYCk51r/7r5MUxfHWdGn2wJwEj3BygXZVwYjvGuYmpPOoy2tF2
	 pHlCLFC5znvqSYJcZGKRmz3ZifNdnINU8fCl/5KQvTvhl5BYvncX00gulTNTsF+GsjHhl
	 6kUsdY95cjrG9ZmeSeA0/KkyqWHKo/MqytpXhnWzGJKQx7v1kWT7FHgBq7cwLLjZTM4nH
	 VJzgk9a9Vh1lpZdtAsws3kO5RFMMqOK3eNIL8UzcKZcyd6GabHAM8y6P9yH33dsem4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OgdhMIvJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.33
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010033.outbound.protection.outlook.com [52.101.201.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D8D606A320;
	Fri, 25 Dec 2026 06:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D8D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OgdhMIvJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dSD+f5QJiswHFXHkMjq8RX+KQbBpUSse46cksp4zvmldEFlyfNYIYuuDictKG3FmGk8RrF/5NwVpyXKRYjkykJBwnV9Ie+RkmL8gNDGPnGj6THwBpA9G2mtC/TWT7rq1tTmFs2sgUnV1b0gAI222qCDNWM+p1rA0BLagLSCu+eO4xfNHOxEh2T6+VoKi2TfNQA/UyxRxBm/WBN0td9NMc2EsKdOu/+ktCKjRoIJGceTXFLwq/OUvwiHiiosCY2FZ4fddkIC3cghILDPt4MxfuWuI8M+He1iXRiIsu/U1BfNfD4NxBfM78IDogJRGBQLdjjfejs5mnN3MzU+atBU8aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sMUGhv5UVa8Y8Rv+waqfP2OWQcn898UvZvnieA8npRg=;
 b=lj5EL5mWndtX9FKccTjBpEShNFsbxX5eHPPyCJyIQF/fGHACkCHFlL1NCAkf4fznzoxaXbByLlxhXLQK6S8/ZySoC9T2V2m0VZhnk14zgh0TX+CUhAxdDL07xpvGfhddCbTOqwNkJufLa+6AtgeOc08c+oEeHARPAMIMGuy5EuN/j94ey3j6zNP6O6PGJ81T8YCTGXleX7gDbfHf9hOLy4eLwFR5xgxx8v/Z5XmmtH7UP3vclR8EfafAE8+wu0LNYI5l8a099NPm21OVP9JSe4ven0zAQxtNF5rph2ft6OZaELL/bZ3iNSI7JKmhVyFm0oofeFdT0cgqck1yGeJphg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sMUGhv5UVa8Y8Rv+waqfP2OWQcn898UvZvnieA8npRg=;
 b=OgdhMIvJJJtgEqraEYUwA3xgGKjHqVTh1lzMp+/5iCqyt8ahprlSY5G8dnqAVzEEBppQjknwmVJrpHdv43s+7h+u0FT0ZoNCTQT6d1nRqbL6hWlP3BJ9yj8Tp3cigBdLOiF02vJf8sBIhk96Hec3O4huIJx5HcDTarXYKAnBR3E=
Received: from BYAPR01CA0057.prod.exchangelabs.com (2603:10b6:a03:94::30) by
 CY8PR12MB8196.namprd12.prod.outlook.com (2603:10b6:930:78::17) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Fri, 25 Dec 2026 06:54:17 +0000
Received: from MW1PEPF0001888E.namprd03.prod.outlook.com
 (2603:10b6:a03:94:cafe::8d) by BYAPR01CA0057.outlook.office365.com
 (2603:10b6:a03:94::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 06:54:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF0001888E.mail.protection.outlook.com (10.167.249.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:54:16 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:54:16 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:54:15 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:54:11 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 7/7] EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
Date: Fri, 25 Dec 2026 12:23:39 +0530
Message-ID: <20261225065339.317471-8-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF0001888E:EE_|CY8PR12MB8196:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fdc9f35-e9ab-4d8e-e0a3-08df6253e4ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|36860700016|82310400026|261223233116899003|1800799024|261009223027099003|10067099003|261102123227099003|261021123027099003|56012099006|261021121427099003|261022075727099003|11063799006|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	c6Vza0WcVBR/kZNvWTZAzT0bZzT1yhly64nA7xMH/M0/bXyBJHio9Z8S2XwsEXClUrBA7Iance+xMSy054Nxer/8Nr+dUbuzd+py+CFlqyGxFEvuJcNLOgUrutL5HJJi3ltAzJdQQVwJGGZLzD/j9DIYI0G+LbEgNZ8aVhEDBrEZu8VI55z/FtAJoR2FEYKtS4mOADArCzYKjTi54/l7Z4v1pMnwYN6dilfwmoAN6mPXqW6yCDVmt3kPWzK7L+TztbuJU0e0N8ZID2F4gzn/uI/Ys+dbU3OHg6PyHoTpsDpqJ6rUYy1g5msoHmlB1pSYRWn1AT6PtDXrJcgH6FnZKqOXvoHPZbgy5LG5VAPx+qAOoKRoVKuE25Liov/xjTRUAsRMgQasIXeh8u5k+e1CIxVMbfqq/+386+w6jZKVe/viEAMkLSCrh47r1YMf6Yilo7WDSrLYQWO+XMm4s5W2fhHMJTvz3ilAe+ugbiGke2Sq7qfz1LtGr/6mRTJzJxw4uT70xxvF1E+PZEjcLPeoOr/f58SJi+057PK9qRllP8UW2EMo4qoMx9bfjFdaLrOBallBh189iNM6Px/s2OfZw9MsfGgccdfDrfc3jqh43V5TLxgjO7Rs9gMa1+EuSn235UZXQ/T/FQ8MD1AIiYv8XsYBPrqJBcKWx3trgy1dJO7fzw9d/yTylIyJYUGROzZeXQsATViZ7O59aA8QjuaWLw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(82310400026)(261223233116899003)(1800799024)(261009223027099003)(10067099003)(261102123227099003)(261021123027099003)(56012099006)(261021121427099003)(261022075727099003)(11063799006)(22082099003)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iXRb1WM/3P2BxsFkTXHNuIhpmiocgwlCTAPoYzFEDvz5acr6kL4jkqwJdm4dVv1N1QbSVey2sIaKiLBEn/Uqs2+NuAPSl48EgofqATwG/HZxoUqfqsIvNB/BY9AXSncSImmNZc8IKermZ+e+vd5ePU51zC1IegcPEB7kzd8jd7tJSBjzG4igtb60hwgF75TaojRLliVgDJbEYuaLoKe7qxgl5aQBa33og1lXlWqrXutkK9dz1bpuhkbSIgNx96UDwWDDOnAIJrN3Fuzqwbldvs9uVMoG+nc67xAPh3jlnOH3YlzfnZc9AtmZhwA7Oh5LixYdHP7+VHIZP+1S+5H54ay6lgx61Ql23KkH+3/MaXy0lT1ga689Pv8TxrQ43mxm6aBdIqcORUpLSGnqeOYOVAhJrXpJInEXW2wX671Pv6mHqkd2YOVRfd+R61Oj+vDp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:54:16.6819
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fdc9f35-e9ab-4d8e-e0a3-08df6253e4ab
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF0001888E.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8196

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
index fd682c4aa168..091be3b0cd11 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -885,7 +885,7 @@ static enum dev_type get_dtype(struct mc_priv *priv, int i)
 	return dtype;
 }
 
-static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
+static int init_one_mc(struct mc_priv *priv, int i)
 {
 	struct edac_mc_layer layers[2];
 	u32 num_chans, rank, config;
@@ -942,8 +942,6 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	priv->mci[i] = mci;
 	priv->dwidth[i] = dtype;
 
-	platform_set_drvdata(pdev, priv);
-
 	return 0;
 
 err_mc_free:
@@ -956,12 +954,12 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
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
@@ -1009,6 +1007,7 @@ static int mc_probe(struct platform_device *pdev)
 	}
 
 	priv->dev = &pdev->dev;
+	platform_set_drvdata(pdev, priv);
 	mutex_init(&priv->ept_lock);
 	init_completion(&priv->rpmsg_ready);
 	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
@@ -1049,7 +1048,7 @@ static int mc_probe(struct platform_device *pdev)
 		goto err_init;
 	}
 
-	rc = init_versalnet(priv, pdev);
+	rc = init_versalnet(priv);
 	if (rc)
 		goto err_init;
 
-- 
2.43.0

