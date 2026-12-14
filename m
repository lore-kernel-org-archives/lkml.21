Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241408;
	b=J+4nZjyfFC8eDpKY4mPHywDNv1+QIYZ+H1Imsmsw7L18Mg6p/Mo7cAjSwb8ia56d5cqP
	 3kTmbYRL1ubPlNBy8klZIJJkO13otL8Q2/Ba+zNC4EpmfLAQ7b9lb/cIrm21ijHfXbz+D
	 bSNfCiJBhTIhpDq1DpdBTrvdHEqpm8dREQ+ZtVSsJ/O59PcdBl7Xjlqxcou+5RVQTfTSA
	 kUo0r7OHwd6NTdsNpyP+RUc3BbvQMEtbdCIOwAep7z9IGhS9qFnUwxlyFvF9yFeCDrl0A
	 coCfts+2IPmEsbkDc/A8nzRiOUf6lzV/9Hw+yADXCgGFU0i0R+niYqixcrlXipd2aGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241408;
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
	bh=K4qOzEvmht9l4spAHt+BWFW2qLYgf/pCJXeWCs2xcz8=;
	b=nqyuZzXhCVNsOHonYU/5JBwkrL4FUUU/8chAAO2BryzI83cQvsKQQRHYHOZLZcpMwaFa
	 dNoynZFYLgP/ZgjUB703siC7CgEdvFzuvs+xCwZDxwfsKpLO3m5uPXdknH9SetC5YgwK6
	 5zDNyV1SSCWVn2mqpgYF+mN+6FOMu+/uPyvsFGYCOnx+cPoOlOnyBn73LDjYX8D/0xhWn
	 X0b5IjaCvaTjGV3bybh28UYN9eUqkXJv4SY7TNb6utJzp4B1hYwLPBWIJ6J6ntfUgLLG4
	 X1OfZk6DmpzcS9zrCv9N0Ohz+BVNvM6vk2/vffOiwW4qeLPNB1pcIE7t2HgMDRd38JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="OLh4/9Mz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.24
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012024.outbound.protection.outlook.com [40.107.200.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E2D606A32F;
	Mon, 14 Dec 2026 09:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OLh4/9Mz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PKGH+s21aGShCsUDCuR/OAjRF/5RinN0ajIZkN1OVH+1Vva2mRQZTVUQS1kFr93HW7BpD4F6F5AuCWpJg0Kjlbx4OdR9MrW859MLbYXTcz75dEtMk/UYwqdR5RF+4dG1zlzty01uwQY2TGqEUaQsa72JdrncvnDSgDbaBq2wdWk4vc2AzHjHO6iaLqpG21jB/ILGNgkpeEAWoYUNE14zhkIvCbzdNgbCbddw7lAFtHr1zLgl7iNMkVDq64QvNSxsMtDtFVsHC0546OCRHKKhtNnZZTQWPs0vSpyv47gTk4j9/sMrPY+/x8n2aLsODn07smkTWrMiqFQkDJyk2zII6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K4qOzEvmht9l4spAHt+BWFW2qLYgf/pCJXeWCs2xcz8=;
 b=U7UAv0DiTNWyKTH58JFy5LMGbx/T+Y0ihdkgUHSkOXjsnoEvXmgRmGrMpdpXYpOtMTU5UUUlbA3jwrnfvEkGjZkvEkzAshxVKyrdrCcDXW8qILphFur1pZluJx4Vqq2d8cqJa7R44eiWxRc4EV9wM/JoZKFiWJZ/XmrUxdYF+TQNbt/xQzU6apQduRuD2chgqjeGh/QoKZSO1qZ2uZ4ITHPefK+SE0uN2LmYcX7cs6tfQyJ19RCQ/MYvG9ya1nsTfrJ5glJitchynd+vVweev+cdvqUhQzG88Nzg57UHCBSfLm4Hu/PmSzZH0P3yCkEi2Fu12le3tZrxRENrunzDgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K4qOzEvmht9l4spAHt+BWFW2qLYgf/pCJXeWCs2xcz8=;
 b=OLh4/9Mz3r7kjPX/ijZHBcjxxffaZTeeekwyPHlSRJhPvjUN2o7757c1+Rp0Bpk3NXuYfO74H50iIY3kSzbDQaVJuibMyVc43+lhmvNrTBBSnDrLqdyXxVcKIZQTuaMsQceLbInolEAyx4KzffjsDQRcF35I4t/R8oCMzsrRzjDEpUtgfQQhTngcvzBY6V3lc7XQOto9SpvLAoZuBostkUa2eH6H4QvBlUuWZ0SouArUMxsleRTDBG8iit6iuN7yKjfqaRRAvFq/saXX+lmKIvol+PBWdeUS52OxJaqjb8kcFoqdBH+zFevQbm0xXZ0EpJXa4OKRTmA4zT6tGwT5bw==
Received: from CH0PR13CA0002.namprd13.prod.outlook.com (2603:10b6:610:b1::7)
 by PH8PR12MB6867.namprd12.prod.outlook.com (2603:10b6:510:1ca::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 09:43:22 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::a1) by CH0PR13CA0002.outlook.office365.com
 (2603:10b6:610:b1::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 09:43:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:43:22 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:43:02 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:43:02 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 01:42:57 -0800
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
Subject: [PATCH net-next V5 4/5] net/mlx5: nodnic: Add ethtool driver info
Date: Mon, 14 Dec 2026 11:42:20 +0200
Message-ID: <20261214094222.264902-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261214094222.264902-1-tariqt@nvidia.com>
References: <20261214094222.264902-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|PH8PR12MB6867:EE_
X-MS-Office365-Filtering-Correlation-Id: 553b1a86-8fc3-49d5-6bd1-08df59c6b147
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026121527099003|261021135927099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	026iH495xCVEIrDj2rVS6nOkNrdnwcCZsHpcwRNR6IXn5QYkbJ13mcOwrTJRNY1X9B9/JuDycjgNLnEsITowabphnrXmEqU7ENsRWAN3gBP/bD9xajC0zEa042mLcSPSXdjkNtejqAK5QxxvF7JKyENSKlT3CnWR4BMQqcyOzDNEvOk7Jp9DTUUXMEaJNDJgunj+1UFxhP1HXMkzypGP2sDIceEH4QjOdvjTdPFsd5na6Q0SDJQJHnfS1SUnBjVxJwYPXQCvqtwykC8t2MlaMjLv3P4ZSLWrH/djoPWKrpuPgmfyFGdkLBnzBx5iWwgJut7979oMKWxLKEgjO+463ZJD9Z0ShLgyc1FEWhK22X+JXILC74tE2CoLuKJXA2uvZrwUhBTeZpeXdAo0K2xD3VGM33k3ViTzLuemCdFTNCfEMIVXF2wmmyPjGdFtwpwFzvFetGPML0V2UVZhMzDa63oNkgoMaIaRJqK2QWF6QOLxg/aDIpWfJB4sYNIuja5g9O5n5PK7ekuE2uwL91pNLE4Ue5X+i9QE28q7Pz3N9iAh0XrlXKby1AamrA7csQdhvcESm3lbi+gBcik70tbiETD7vbH2Cu8HRdrzWJrp8gdWet/Gks4tlD2AmwL2UxU1WS8phEy6rZ19uy89KULKwguStffsvq0y+IcqUdFFBQAAyK37BgvFlFp6yNrJfbQKM0t9+bh6MSTC+1MDUEQ1sw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026121527099003)(261021135927099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YiKQrPJA133e44QEHyyCmV0qzATfS+UFhJDb+CMPIT5B1NxsVR+TJz1mNamZZo2VvUOrf0H6UrDkMC6TI89SX+P95/o2qm/kN7/VIRpMRMr9/KvBzPFhZ4T1RtcszxP3eqkI9UpQOxlCVOnJFk50WjXDhtCu65PcV8SFEJIPru0nVlTiwVJOI9l3iKT6JHr4nb4YKE4slvIVb53/eOpUvLs9tYqHViiwptLxQNA1r9TNH+E5zF69rbdGZ8y+u0ToTayg5FE7h2ImDbMeHQ8CNyeBu4ZcbgdjY3rs+/6e2j1cO2Vl7b5NQXRGWE0UKqveL4UZy8ZJLeB13TNi7oPryPqrEke0Z+FecAugkPc1PrM94b22NKJiS8CnVUjybZzM2FAzPBzd1mlxeGf7BKD0O83R64Qbhu7yIoLDtSZRQY9tUoTM5Zy52OaPRgUsVBJ/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:43:22.1240
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 553b1a86-8fc3-49d5-6bd1-08df59c6b147
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6867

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
index 2f85319f2d7e..9a895fa8dfa7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -1027,6 +1027,39 @@ static void mlx5_nodnic_get_stats64(struct net_device *netdev,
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
@@ -1045,6 +1078,7 @@ void mlx5_nodnic_build_netdev(struct net_device *netdev)
 	SET_NETDEV_DEV(netdev, core_dev->device);
 
 	netdev->netdev_ops = &mlx5_nodnic_netdev_ops;
+	netdev->ethtool_ops = &mlx5_nodnic_ethtool_ops;
 	netdev->request_ops_lock = true;
 
 	netdev->hw_features = NETIF_F_HW_CSUM | NETIF_F_RXCSUM;
-- 
2.44.0

