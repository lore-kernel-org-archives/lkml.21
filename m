Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734013;
	b=QQa77OJeEzNrgGGRTqluud48tZvWGxSSTwdQlcnZd/uKtGFnP0z49EaaAxJsqJKZ4t+s
	 SSdqTZ09HoSCWEdI6mIooLwvuea8Vi3WRWET7/Mn2WQn4HKqrd1MVCAq9pTcliPv863tJ
	 +CKqD9qGeRQ9bsKS14RqqkOLZ0jAMQHpSp5QrlJvJmu7cq04kvgr9Gb/f2+s9NSHAgBl/
	 UKFT2oAMXN0xYMP1G1SSs74wtp6YGgs140vFff8quRw/E73kIq9eUzow37OBbxEt6WEkE
	 5iDuarTUxklOP8gXIarGtCTt5M+qQYm/ZRnu/oU6P0YbUDNSkJ9vGLbx03neIpMVbEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734013;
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
	bh=Hc0cwmRSCoISudQEHApXiq7bOen7DCzl9smytTRuldU=;
	b=Nzq+gK2Mjajr5y2QpkvciJk+WOC2F/SBjpXlg0xJDJf1rjhcl8V9G+v0VFtFK1EP+s9+
	 eJE/DNP/9KKoczSXyMbEevrKpow5d438sWL5Pfo0wzrX4b787ja2Xc78PdgLJzxcKEWGF
	 mmQywzNFyct8LKXtjCrgxkYgvEw4fqQ8AFQ/En+cWm9g42l1Xs1Hs3BuN/zvNIw008tKe
	 MXvpXR9U7py9e3sTKGqbhZ5zF5WCRysVhTOTdJDP0edeBjOiCaRuh+IluT2LmFhMY8MR7
	 vQGThnjGhdNKODh/SeHkqOVUfkJRixQJO672Dd5XfMm1mPCvz2C3+oX0s4QGNCDszSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G7LCxtJ8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.33
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012033.outbound.protection.outlook.com [40.107.200.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716B7606A33C;
	Tue,  8 Dec 2026 12:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716B7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G7LCxtJ8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=urK/snez1JQJPsdlcFrZ4sNYr+16aEgSLLY3XvvWe5Kz4EwKLFlsBoI/Mg9EuL2lvykkOQCgr1A0W/ucQDbMBfPPAS/qsvErDO5Zsf8ivDcb+iYuLovGR+9XXLKnqGeBstLujOPo6fpGV4TMqi8gsTuz5VSx8wXDDHANvLxcYB9NHndQSJ++8QPpNtJFiKSfhyhhQVKebIBF1eP9OVG+bXC5pRmcsn5lDXvr+n39KsTgYVntREdPNMnrKR+2cIuPNCrU7RSB3oUZdK7ws6xxRwrRQA0bFuoNn7RbZcU0dkFAQEz7qKOCgl11BNTfCwtrk9MrabgGBidvz0tLuEKz4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hc0cwmRSCoISudQEHApXiq7bOen7DCzl9smytTRuldU=;
 b=Od7ziLgcJptY1ojGpVcGUMUkAwmEMJViVc5EJNSlo/quqsJe2HFpy5FEVG3afIR6zsSRZfX62EWy9POrqTpVbguZSw2B14n5wQkweGNMRHAL3J297y6VoqSaQSzx1m5/aRt62b6lYNWNdVO3X8mnO6nA0an/oQT8bg288gH4VXHyjuY87r2m5Kta1RadtFluFPrv++aSGdnC6SH5VU/QiBpBNsgGH6Y8Lz6oI2+5SCLjZJo6KzV4U5vLwuJ6KarwmcaaPKAa5jMetc0PQcKqZBbAoG3HaIr4JwKeMY8RLj2TKzRpEI8yuPCReoGycz7LaOtaipU4Y2yVxDqtYcfNfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hc0cwmRSCoISudQEHApXiq7bOen7DCzl9smytTRuldU=;
 b=G7LCxtJ8LnuCCv0LOZ8FT6I5LcxStvs8Xk553s5xQQU4wkPgYlEi07KW14c+mVm4TbMsr2OHin3Ar2osM18ZWQYbskIxgLcjd7J9WAk7vTM/V3egxsTjHsT8cwCIVycziNLw4kJ8iBvxfCJOY4oRClddBNyKItWrLv/ULuYW5TM=
Received: from CH0PR03CA0184.namprd03.prod.outlook.com (2603:10b6:610:e4::9)
 by LV2PR12MB084712.namprd12.prod.outlook.com (2603:10b6:408:415::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:46:49 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:610:e4:cafe::2e) by CH0PR03CA0184.outlook.office365.com
 (2603:10b6:610:e4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.0 via Frontend Transport; Tue, 8 Dec 2026 12:46:49 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:48 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:45 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 7/7] EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
Date: Tue, 8 Dec 2026 18:15:20 +0530
Message-ID: <20261208124624.460000-8-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|LV2PR12MB084712:EE_
X-MS-Office365-Filtering-Correlation-Id: b878e0ef-19ff-4210-069d-08df55295392
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	AA8OVlEdtS/ROyB36nsaDhuFWTsDjW+j05ocfhZZNA8C8YJ9p/tmEmUnDSX7m1NXQxrS/EXn6sz9ZRpttJEV7k6ah6LHAVCfDy/eP/CPjiA8YgD/RMHy6SStIpRcFToXsqQlPg50YZXxoZCdrcLilf7ECY/bKT9QsNiPggs2TLZdyYdqNoI2WoHiTv4LgNin3r2k/dfuDnopyc1dVKqVfz/fR3vRBwMbA+ljR79LAKfqlP5U4G7qN6HQx+zyKQ3s3Pf5jRdWRrJHbofHaxG5QWSWwlb9En5pAbqCgz+RG8s/rE5tbUlHDYbClIaEFMjM6zqSfHCIvkFZVpjLG7+UyxiBBzCBTUOzcWJzPeoGrv9KRa7iG7gvTwQYavzexAsxiR/rwoq+HX47FE/LvbOuvcPh/aREWlYXWijOQAOzkCfbIJw6GRmhiSr4euXG5L1diUK2MRw7NNhMx3mNIINkEbfPtW3fqRXgPfHfxkdY8wo+9ZDYGCpVMKK6ueouZ5GWR3nzfAOR0kQlDuYHuxipJ5rG0F1gZINYkUGp/AtHq8NOb7LOC3b2o6zUbkoaqI5HLFmRygTuMCAvmWcoOaYav/Ku8KTYsaTU+s4QneU3pbjlzbhBgaIQpTpSwFIHQuKbVrXX80b69SakAPW0PLNOxbE6ByWRhDNDFJowUGW3pTeM1f6TJOPyGkoN296LSa7WOqM/Aug25UBuNB2eXvHF2Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lkOfLfDXaWwZ0wqX/lcrWPI2tf/t7GMRDrHhGVCSxusXQTxSCZ2v6y02ZkIXm/14YvzYD7w1wgltqODbwSTvuPX9rjx4oqNR4aPp0cixOAiL8k6Qc5dzk4/IeZSeHqZi0SnQmDsaNZGSXplg7NPBGEy2j91ez6qCuHl+IciAY6OZOmMMFIzg+4QfepN5an6qX1xBO7n9yVjgVCAkTt8GeYHqXJNX81YojOICAvpZ+b3zjBpMFijORkJvDgcIhJY8pMmFynQg4Xhahi5TFqXwTrD1EYMZ+3BvpNKWgK5r79wBkuIAXQRI2SiMAkikln61VQ1MuFQzqCbsTrzGxMmttF7j9BOkTOOL8q1PqgVkmDm7GMO8IiX1FcuULSgnzGi6irCFAIdDXRZjycQR5m9IoTDQk3sUhfe2WipM5/TMgM+uQpCWIRSqLF/8CxKRe5vc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:49.3434
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b878e0ef-19ff-4210-069d-08df55295392
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB084712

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
index c61cdaa612c0..9b2e42bbd1e4 100644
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
 	priv->dwidth[i] = dt;
 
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
@@ -1098,7 +1097,7 @@ static int mc_probe(struct platform_device *pdev)
 		goto err_init;
 	}
 
-	rc = init_versalnet(priv, pdev);
+	rc = init_versalnet(priv);
 	if (rc)
 		goto err_init;
 
-- 
2.43.0

