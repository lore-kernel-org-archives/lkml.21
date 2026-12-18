Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573955;
	b=Jwv+kMmjtGXQk4rDI9dm2RSbgrNW26nSlGOVVGDnneMND6gnM1rEApOu+BklkZEGa8rg
	 RyrwqceIEmwgex0LGC+mP6dgDfU+72914h8Pm1VQks1YYKg4L7Su4qY0uPHg9ajCN32eG
	 ReTGDSgFpUveb9maunU4SNons9ih+kiMepup2OoKiQvI6+U64GcuiYcggJ3RDhAOdUInQ
	 whVsSZ7+lHzvhU1DjABaKLIqFGOVsTW1aQBoAcWTdbxnzB8wMeLPbuTJPVPFDBaSegyu5
	 V0AE/hVhlgHk+nxLzlpvHcA20QmCA9X9sI/5VauChqEF1HVFMdJeJKF+lJcCAZJCaTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573955;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=X7w1YE4bkadrbiOCSZIVevL9C1UZxXEpcDZ3AiJbx+A=;
	b=fOwMWy2gnXz2FJdaeNdDcaMLjAz92zXZ+UYNK1Xb0xG/R/SHnhz6ffpsapFUhJIRK8FO
	 8U/O7S4N5naPUtacPK6De+qoW22TubGpcXmdUQow7+y/lqG2uhfGy9vlMfspijXWtP19V
	 OVOljuRBnsKGrkqK8K06sCVFk+yzmnfSV65WG5exfcbLtYlMBxZU0OPTjVNnJd+SJsBsg
	 +tHzsUWAQXNz8qzDP2d2nGVe9+k2rBa2QMq4J8/Tlc0W6MCEMDlkj6GtAIggrVGW9QKJU
	 0SwMhgf3CZpJyP0uJEzUwRNXvWTngy5hKi+L4hj6V0SnHYYDdMCEH2DMWu1r5atU/3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t2Bj7sFR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.41
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013041.outbound.protection.outlook.com [40.93.201.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5311606A32D;
	Fri, 18 Dec 2026 06:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5311606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=t2Bj7sFR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n44FuhOTOkHQo2qy6SGpgrGK9JAG72NhIFRZNqkvhp/M8468k13h+4yKTKgU0AZiiYkYx7Jprlvkl5iTxIOcLbA/JmpSElzMGq/sBMUrW/+AI0lvc2lsjKiaqYM3Klsl1EQzyxKopTdEyQqaCARNGRrxjXLKsAQeZdKNGUXE3UPl5xmzSq6kYj3xgPAJKOQtJAfrf77HAjJ+gwFVSv9akO3fTYRBHHlhOnBlkzL0qkXP3oahXn86/sCcxpw2ykk+RS4wAWPGd79ceFlzok9U/9Yk7dEBFQ3QMjD25N9fyGZDmwMdggEmPbkG6kBcJ60DSC8T+C+IH6FmY68N0bDdvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X7w1YE4bkadrbiOCSZIVevL9C1UZxXEpcDZ3AiJbx+A=;
 b=s0fPIjsaB6fuzTLDrchhmpxelixN0aFcztUbwXTcbYGNx8+ZwLemKdgtw2p75a3P+PzzSrL9JTuKD+s4xDBskyA/bM1Km4LkQVMtMavuIqxPDroTsut8jve7pNXhclDmOWR3nIksYX8S9p0V59HAVRU62QX6okgEfLHC+yd9v5Wr5CXgV93ILki75opqEhUKV9qRLbY4o76rDwtwIQ+gnfUhZxnjdcsqAYOB/KV/WeL0zJVlWH4p1BaDNP5AzE7gTSbSBLaFFuxrAjDFrnSzNCd/Ngn462RHZy18hJl0I5jQ1jkRhah1vg1Apwr0KyBpXA2hwA+opKFd4KHDxg5bCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X7w1YE4bkadrbiOCSZIVevL9C1UZxXEpcDZ3AiJbx+A=;
 b=t2Bj7sFR+dh4bLJawvK8vDVcWAH4RwSrOxv6eLAeYZnXLIye54AixWyEvDAtSspherTyPto4Jlg1IT6saLcT6NRm76H04d8i6PamRvo652Wu39nXt+mgvN11fAat+N/R9DJIO6K2cZJkwi50J9O05RRjkAK/FqWS0fnMGVfHxe9O2bgtiPH4vcgvbyKb1hFuR9A6Xk729HqRcq8Jx6x4XP5qB45LrdSLakosYWuwtA8JziMbnyFKa7TYe45mL3IFCE0vuuljaifkIHtW4QR0CSIF3Xiu9YXLNIgvHSZ1eEWTAP9Rt+nWo/aisL3VKEK0+lxmtrOwpvLkCbiDgvSJFg==
Received: from SJ2P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5da::11)
 by IA1PR12MB7496.namprd12.prod.outlook.com (2603:10b6:208:418::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 06:05:50 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:a03:5da:cafe::72) by SJ2P220CA0004.outlook.office365.com
 (2603:10b6:a03:5da::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:05:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:05:50 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:32 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:32 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Thu, 17
 Dec 2026 22:05:27 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "open
 list" <linux-kernel@vger.kernel.org>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>, Simon Horman <horms@kernel.org>, Mark Bloch
	<mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky
	<leon@kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net-next V6 4/5] net/mlx5: nodnic: Add ethtool driver info
Date: Fri, 18 Dec 2026 08:04:44 +0200
Message-ID: <20261218060445.2261979-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261218060445.2261979-1-tariqt@nvidia.com>
References: <20261218060445.2261979-1-tariqt@nvidia.com>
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
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|IA1PR12MB7496:EE_
X-MS-Office365-Filtering-Correlation-Id: 536c27f2-d6fb-48d5-02dc-08df5cccf73f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261021135927099003|261102123227099003|261026121527099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	LzAbYJftpxR5Pp8NSOGBngvB1u6L8ePA6eWf5fp/stTd98ndmb1ufN9atfS7MpQ3vcMtv5BN42bkiKptImTJuZEL1ZMw/laJMrOJeEL7kytf2TT2Yvy4Isd2W5RXftGuM/67NMjZhHbCAdfpw8r8T8kRb8PJ8LXmDm3H7y2Q4lKVuiaEQ6tNz8LTOrGtiEkzMszdFeK7RqUC0ZlIwEXSQcLFeHPzpbZQ1t5x+vFWvxFMen7Jwhri0mrGQBZsSAGKtpaCdaT0n8S+UJY+sh1gowXEMHmQRBbuegVoOl6BNzgP6qev2qRrWYKSa2pE3kRgu2EGZOyDFCyGzYBTkY6qe8QDIJTGNPHHvcUXAUEg67JV3yeH9Bak2RvAp1/StNeun4VJrHQkYjkM2XXxMTeaGEvnSQd6TdKwtELGsijU0nNtmYeJtvltsL+bIBt+4ySXaoWvgGFLVSqB4CdNjre/kRl4+n521ccbMwI4KN+BH4+O6PZVfeOe31GyqRlgTob8ZxHpW90zKlzSt+vBCvOXNU2VZ13LU0ecPHpNtWEDU/X9l+VigRUYxw0sGTVMlrpOUGSCAmWd4xZE1PpKCjMtupbZjyQzW0JSk09ZvxisSNLZJiO8S4zRw9TcGklWYaIeeE4lA/h0l4XxyVfOBFQRfTOOkJJLpO2ZJ51CnVimO+VODRfKgpQjHvd3rb9+0wP6L9o483zEmv29Yl4w09jCfA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026121527099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+R5uvP2YnbPfruBJhJV8IMQi2PFj2XqvkHWEVKLazNmrHfbGNP4fo5MPKlPn+gHtknx8NPGgFh2RANcR103GaGiO8DyOQi9egxw2Yz7I7j16HPg0XVuh2ELtpvU5qL0LC9Y846w9XuM5Sl1ktIYBjmhoxEB7QCcxU1nJ068F0j/DsZQO0W0jmKwuh7Hn++4IptJ4MGGy5XlPwQSHBIKpsq+OZlqS7NuFYBIH/sFWGlZeR+XUtNLKv4iwPlTVAtC4eAP/vPN/Ht8Wmz5Fcw0lY1HodmF9Xo63OMuEciwfJqym0XqnoTlR3CzoQwshwMddHEBZ1alZ0YBbJFTqOK4Z6cnvt0r5yoe3zurD0Z8cZlVZRu7ht7AIz7B62chgSaw2wrOGHcRPNngO9brvky3UCcy9TxWMdsp36s80/hv2Q7FulOPlG4ehbrCZxyhJQYx7
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:05:50.0702
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 536c27f2-d6fb-48d5-02dc-08df5cccf73f
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7496

From: Shahar Shitrit <shshitrit@nvidia.com>

Implement the get_drvinfo ethtool operation to report the driver name,
firmware version, and PCI bus information.
Read the firmware revision from the initialization segment and expose
it together with the driver information through ethtool.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
index 6b14ea9dcae5..f3bf9776f0b7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -1024,6 +1024,39 @@ static void mlx5_nodnic_get_stats64(struct net_device *netdev,
 	mlx5_nodnic_update_rq_stats(&priv->rq_stats, stats);
 }
 
+static u16 mlx5_nodnic_fw_rev_maj(struct mlx5_nodnic_core_dev *dev)
+{
+	return ioread32be(&dev->iseg->fw_rev) & 0xffff;
+}
+
+static u16 mlx5_nodnic_fw_rev_min(struct mlx5_nodnic_core_dev *dev)
+{
+	return ioread32be(&dev->iseg->fw_rev) >> 16;
+}
+
+static u16 mlx5_nodnic_fw_rev_sub(struct mlx5_nodnic_core_dev *dev)
+{
+	return ioread32be(&dev->iseg->cmdif_rev_fw_sub) & 0xffff;
+}
+
+static void mlx5_nodnic_get_drvinfo(struct net_device *netdev,
+				    struct ethtool_drvinfo *drvinfo)
+{
+	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
+	struct mlx5_nodnic_core_dev *mdev = priv->core_dev;
+
+	strscpy(drvinfo->driver, KBUILD_MODNAME, sizeof(drvinfo->driver));
+	snprintf(drvinfo->fw_version, sizeof(drvinfo->fw_version),
+		 "%d.%d.%04d", mlx5_nodnic_fw_rev_maj(mdev),
+		 mlx5_nodnic_fw_rev_min(mdev), mlx5_nodnic_fw_rev_sub(mdev));
+	strscpy(drvinfo->bus_info, dev_name(mdev->device),
+		sizeof(drvinfo->bus_info));
+}
+
+static const struct ethtool_ops mlx5_nodnic_ethtool_ops = {
+	.get_drvinfo	= mlx5_nodnic_get_drvinfo,
+};
+
 static const struct net_device_ops mlx5_nodnic_netdev_ops = {
 	.ndo_open		= mlx5_nodnic_open,
 	.ndo_stop		= mlx5_nodnic_close,
@@ -1042,6 +1075,7 @@ void mlx5_nodnic_build_netdev(struct net_device *netdev)
 	SET_NETDEV_DEV(netdev, core_dev->device);
 
 	netdev->netdev_ops = &mlx5_nodnic_netdev_ops;
+	netdev->ethtool_ops = &mlx5_nodnic_ethtool_ops;
 	netdev->request_ops_lock = true;
 	netdev->priv_flags |= IFF_DISABLE_NETPOLL;
 
-- 
2.44.0

