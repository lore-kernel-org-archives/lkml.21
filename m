Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331509;
	b=xBRKBwjrRZ2GpVfJEa9XdAXKrKaw5Wdp/5L9T55YlF7w2WKkfAwmFeU0wfty/vzV4FRR
	 xr5JC4V5SOhQjVc3cfWsJPAKiLfB2WGJLB64mk1QEAcvQt0zQorQyy5ve5KBAf1YAlJvV
	 l+KoDwSaN7KsgxziijmCREzVKEGvzBAQEIWeh9HPGFoy5m1mfo05dRWkSDxVMieTnLEWk
	 t0cJqz9qJBJUMATwgIxblXnHfKECjMCk2FOKHAEig7hPQzW8kmdNFI4gD9II1LP/p5EZc
	 PZpPkvGa7ZqQkOuH9sk7fb26MOQSk9qrvTa/AcLiBPK9vAgL7z6WK8StUTWwGORis0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331509;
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
	bh=Ct320nWK/YMO8gJDCiFAVcN+cLVIgSdcsQpLi9nQMFE=;
	b=pSzfakvhFmtcepAQp5ilbUZNXm3e8v516nfIwLuofLVCeUJbTKuEge8jkBkneKPa4PCu
	 Oux4HP3lCXSPbrN7xTrKDI4rjXcfXEhi0CciQZEYwyBi/Ejj10cc9HVwN2+AKv8QLIqTG
	 AWlIufaKqS3HLQLuAnkwa+WYYlvo3MRoEBBdpj+4YA0zSwTHR9rkBdYx5RTIcPv1r2KHQ
	 Tvg9S+xOpww+MRhlR2WpulrSLx6IinXuepF/NuJmG9P6Z45plyq+j7bf2l2mt2pgLv0qd
	 8AKOkkuQcSeo3irPGKIIYPVDGQgzT+74nmkxWb0Xo0Gawxgw0ivG15khVqbmlVn9a5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="Y+/XOlYW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6586F606A6A1;
	Thu,  3 Dec 2026 20:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6586F606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y+/XOlYW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YnE8pqxhQpf4FG4vwlrPi/expXzYOAsNuYDrUn1JPso1Ezir2nHKKW16ZkbTe9SrvZDa2pZu2vpdg/iF2DwPsS4iS3s0AkVRninVm4mnxIdXZSrOIVOo03uUCTJ+NZjH7tqEb/f41q3q2GgtaamF9OwBqax5nrP9AeBnW/R39DuDIgT48Q96Msvnu512VAOfxN2W0GsfMlYuVU4Je6ndz0lXawAuI1g/Wvx0snU1SvAXvXnSFChTiAen1Y1mcWlekttsWe9QAduOHNCnuv1G4ydueJ5K19nNGPL8pYDm+g524TG8MgK9FBUytcH5IU0CLW5b3DpcPIsvitGZ06fKHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ct320nWK/YMO8gJDCiFAVcN+cLVIgSdcsQpLi9nQMFE=;
 b=vEdYXuQWv8347u+X6SdpIr6VQxhzUpXCndbTL4r0QtJPayyUDXeK+zvA5xjIbGZgk6zaRn3KjvO2MAodaa8NbY2taQX4mfVJhS9W4d39hCWDh51yWOaeKViD2l7LPQ3EVdQ2JtK3iShPlejQG5Lh6rtEc4UGiyBeAGrbvGDMm7SaORU+Peq8iU9fsMOBkQkw4BD36N/TPECbulFOXSJ0mpdd/exD1/wyv7dKFy1MaO64HrUVOuBfhZp9wQy2xceHTTZUf8dRln3058lLeJQ6U8DTeRSZEi5E/wN5Yrnd34yNHQRzxosGaEsmK2ea+NvcTtmfDX8jKRiKxpUxU95TLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ct320nWK/YMO8gJDCiFAVcN+cLVIgSdcsQpLi9nQMFE=;
 b=Y+/XOlYW/kJuoJNQDOsi2nR6aA2jnMWTRZg9/M3jRLSYfD0Nbv9M3jhARafsupT3XDLf705u3dgoaT+744FqnF4sbi2xYH6gDydYZU+Dbw4yE3kZYX9vfpaBjfHNsmP4l0yYzRx95vI+YLvxaoK4ljR9O9fl/Cs81M+PAOR9RNuVY6qZSpcSRdWy0AaERgRtR/hnQLjF0FUfZNqz+ysjhrmRXBfzYh1/LhoZJ3mZVrcuoncciKb5sFwH6k923vnf5YawnkxBFXU5iBDldwp70+pCqwpUE5Ky2iDLop1NCz7DnceA9z+KSHH2Y4vko2uBVVyHqXMIt4t+1v1XzJboFg==
Received: from MN2PR15CA0100.namprd15.prod.outlook.com (2603:10b6:208:1b4::18)
 by CY5PR12MB6276.namprd12.prod.outlook.com (2603:10b6:930:f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 20:58:17 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:208:1b4:cafe::34) by MN2PR15CA0100.outlook.office365.com
 (2603:10b6:208:1b4::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 20:58:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 20:58:16 +0000
Received: from rnnvmail203.nvidia.com (10.129.68.9) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:47 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail203.nvidia.com
 (10.129.68.9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:46 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 3 Dec
 2026 12:57:43 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "open
 list" <linux-kernel@vger.kernel.org>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V4 4/5] net/mlx5: nodnic: Add ethtool driver info
Date: Thu, 3 Dec 2026 22:57:20 +0200
Message-ID: <20261203205721.4090361-5-tariqt@nvidia.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <20261203205721.4090361-1-tariqt@nvidia.com>
References: <20261203205721.4090361-1-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|CY5PR12MB6276:EE_
X-MS-Office365-Filtering-Correlation-Id: 65888559-4bcc-4614-886d-08df51802700
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261026121527099003|261021135927099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	JfHGg2Rt2AXepGkSCFu23H0g7Ikg0q7NHQWeHffkZgogiWpPkQ/axgFKmhoWi90fqGOJBlSXWNyyfrWG2fsqEAih0E3Hs07VzfqyRH1bVR+Eo6OlGkdmRIj0qVYaoSC2EUIMYz/rCZkKcJV13HXYvBSM+7t2e0qZU3XFrZPbc2VMaautTUtr5tCf8n9VmKjSjAxrGFn6q2E2lXFFbDPegY2NhkHYReHJjGoQcFopRx72x4z3hF+8Wfp3S/H01YyoA9L01QqFGQ+v6jwgC0wzLNP3Hrl8+02uUNV0+iKi1i/ipA03bWV38om68Xm4jvMgGTC2XbnEzp3Sbj2UNJfOxnhThJkXRbCoiDbArIA6attLlNcxNuG9thEom9pxLoGJvnMzfaUR8isvNyWpJLaIHwhmLZj4VaLL724gzZaQKMiTaLtZ+bkH+/svofY/qCHHhDHK57mOf9Fbu80wdjyvf2Zw8aB/lSnV+3MerFcRWfq0DAV/F/xfVh5q2lXEQd5ODprdSMqt+9K6UcP7oU4U1c/e7anDWiWXFMhOrtbBjNxC1WXWnKp8ZrepO7ryK/F176T+kUshduAqW9NVQBeU0e0lxSChoFXY6RqjAmekRe8u9UeFnDCS+OW+WH5sLtgghwqp58IIoQ+WyRmdR7/eMcVA9fVPhRx+T6LFJeFaDkxJrbp57kUXICzUEs2YHqkaoKwmj5inU1GDMEiQzXIk6w==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261021135927099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SZLd+afCpGxyCtHPBWWq0tax5ewN+K3e4iPcQ6w3hIbt4F3kT/HrlByOL+jP+IWpftE7OV0ye3SLqp8bEvjKFjIL6RslB/Z20LwuKXQWcOnVoNXWzWVmls1Mwu01/ReUev+tUhuvBEsE3VvwD6km257wLAeryCvbkKurz231shqydE9qFL1yx7Q2E+qJWtrR73VaSjDxDkCOJn/9/M35aIqQFj76vc/6W3NjIPSX7ufgQvv6mG+TXfI1l5z8DXlpsTwwYjqsimD6vn3z7i+fXzcKiY5iWHGcXZQrg/s+ONIGQARYudFkBl1ljlf5/ldVyhCOOHthV2uptL1VCrmmxmcGq5zlWqtcS8ArpMaMATnowB8+kQcHijfEUlczLPveQ8/N08LgrozytYufnbOCZf62PC8U37PoAHBncxLVirJg1VH3+QwwqclwobekDtfp
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:58:16.0175
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65888559-4bcc-4614-886d-08df51802700
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6276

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
index 68cdb074448d..8eebd86e7a74 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -1030,6 +1030,39 @@ static void mlx5_nodnic_get_stats64(struct net_device *netdev,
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
@@ -1048,6 +1081,7 @@ void mlx5_nodnic_build_netdev(struct net_device *netdev)
 	SET_NETDEV_DEV(netdev, core_dev->device);
 
 	netdev->netdev_ops = &mlx5_nodnic_netdev_ops;
+	netdev->ethtool_ops = &mlx5_nodnic_ethtool_ops;
 	netdev->request_ops_lock = true;
 
 	netdev->hw_features = NETIF_F_HW_CSUM | NETIF_F_RXCSUM;
-- 
2.44.0

