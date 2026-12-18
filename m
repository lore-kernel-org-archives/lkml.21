Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573951;
	b=4RGm70kmF8glKscPRiqpud2NFHUUqdp4jL+FP5jb0SrrMC6Y0uxCP1rewOES3NOufr/M
	 apM2ZskGG4aMJHNVY9U5X1acasZEA7IgN9tYiAb8oK+sTp0PlYgTlX77jASsw+9wRdicI
	 LClrzR1TE2BG0KoPgtZ+SXJ/QV95UIvQL8GJHWJ1ZQ99ZDPiYS5qZxX4WLq/j0GI7Tk5e
	 v1Dl4Nrbf+TkdtXzsXtat1WluSUu2ver1AYnn7AdbCAI4YvqQpY0dYZV+vjE9YDdNpwdB
	 ZdXs2A/auzny1IYbXQwo7HC222gWo4jNhFjBCEv1Qe51U1EIOlNlbuYREwUONzE40mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573951;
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
	bh=P9RaOWF6piaDl/APU1N207EPWq8XoZYIpGW+B1zTZGc=;
	b=bHkCWABvkldLdlGh9GQoiQgbBdNEVcFeokXuACprmVk2ra723769vMFVvmgiD5eMsMq2
	 pyiH7EeIGnnT7KQoOztBOCTaBoLMcgmpc/xUzCJQcNx2g7JgHdVH7VwwprwUzuExwUKSH
	 fKHvCb1e3idc6L/v5VrrZb3gLMw/60Tlj3Q5IAo2D7X85/0e7dYSZtDG+NmiXaxBmeU2W
	 AaVNX2E2181QVZ10uh1/wYB2ru3scrIxd7O3bymJi5AHABZi5atapsIfiGc/o1vMk7jEt
	 vlU9PSXvth6aYVmwGUOzC8ApZfGVyDEPkWJgvguy2L9hIX4xcYGoefmD90MRY6kf+8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="FtahR4/d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.23
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012023.outbound.protection.outlook.com [40.107.209.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59B9606A339;
	Fri, 18 Dec 2026 06:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59B9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=FtahR4/d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pstqoO3TpH7GfYJe8iH21/XFjVBPhWxHpq4p372Yu+myWCRRCVo65cNhuW+I49ln6ZGg49f6iqJwBLuZsEx1+SbmXrpaYHhDSXZcEA8P8rkaGFpBi3NHWuAthOUPsC+Qmd1/DdnDQY65K158KeHkUsDcQGI9/OBuqqx7Nu0z/WfQ33iZZJgJL+G/Gk5YXu9ohb3bhE2WiIKjIQw+bMc6cYWhE8TT4ELu8uZdu/mZvpXRARNYuasPXg2RX1o2Hf3ydBbsSImN5HL0HWa2WY+JSk+p5Pd9rY0wUAzygVWPclm7kKYBCCzcOqvY/IimQR2aFJK0XAKMQzK7/VhUVWYMbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P9RaOWF6piaDl/APU1N207EPWq8XoZYIpGW+B1zTZGc=;
 b=tiqJ/0Ta82JVH7EWHN7h8LxqPSYr8uhf7Px1y3E9EM8Y0QgH+9Qn1TeyV0fkhWlDsNxXqgF7FRD04//diGUIf1SXP1soVSupY+K9BO+lYxLZ/LiBhmywklupvOG8OhE/dSYrj1yiPY6Kf8zjRLxirkHfSxVpSgc8omitpLILlkIIq5gv/EjdDgdwc60DkhHKFJHhcXXht67ZwGygh0YHO6yFzF/Ngq8EYJGLInNX/C3jALazeRATsv7NDeA0QMEeZPP5fi9wXwnx6eoq0IZaVf4P0JrJdwv9Wrvkvux5ToDkqF/XP5YBEmeHjSYyglMWfuqllFZkwDFSdw1ZhhAaNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P9RaOWF6piaDl/APU1N207EPWq8XoZYIpGW+B1zTZGc=;
 b=FtahR4/d8JthQAT3Jg7eYRSiIZoRbc0fLdUPS/9aEVfkaHtyiotvO84b0iO2zA5lszXDUuRjI8UuS04odsHIKMKGCMDUlTMoq72gktQMJSlCMjNUf+63JlGs7CtWXwfGPjBqJ+xIb0kTIYAiHSwqjx6IuWmoFIGdregO48T/ZKCx/c8cptCKU7wugO7E57QwgdUm073vACvnSqIhw0xBC6FPp3R2XbvhseLWyTX9Y4k7gw3zylp0xuM/E6fl1CXdRS9QMABanRU+BEb7tuMB1y4IsdM9XaD918rvPceKK4NYK5J0/TJZvA9fLnWcDZKRXvLJLo3e6AWk2nTJZbFkaw==
Received: from DS7PR05CA0004.namprd05.prod.outlook.com (2603:10b6:5:3b9::9) by
 PH7PR12MB8154.namprd12.prod.outlook.com (2603:10b6:510:2b9::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 06:05:45 +0000
Received: from DM3PEPF000265C1.namprd03.prod.outlook.com
 (2603:10b6:5:3b9:cafe::57) by DS7PR05CA0004.outlook.office365.com
 (2603:10b6:5:3b9::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 06:05:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DM3PEPF000265C1.mail.protection.outlook.com (10.167.23.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:05:44 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:27 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:27 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Thu, 17
 Dec 2026 22:05:22 -0800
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
Subject: [PATCH net-next V6 3/5] net/mlx5: nodnic: Add TX/RX statistics
Date: Fri, 18 Dec 2026 08:04:43 +0200
Message-ID: <20261218060445.2261979-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C1:EE_|PH7PR12MB8154:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f877903-c2e1-45c4-1ddc-08df5cccf404
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|82310400026|23010399003|376014|7416014|56012099006|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261009223027099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	9n4dcHlxWvUmpjGpX6Y416wo8soWSZ3odTXaFmRdskxs/pR3wcLbZb7hKVMLYlIRAiUGaBBwZ9QwZ5QPxOPall0ThwDcxoqjNhpcDOVTPvn57BFkqhIdjqmVRGAwYaf2ieCo7WOy8o4cbJXXB/B1b+BRsq0kbNyiUCJCuNPWgfSDMbp5BMHZsg30JwKVvvER9OJ8NowjbV2tu0e7YmNnVV7xlmsxJljV+ZG4dkZV/jNHmvVFSeHSGgl6OmIuEATe2YvchIUq5kVMPFxaNDhWOwqEslh++MXdhA65oGjmpkolO/VyP+z1ZgXvkMuIE1ZVwWQMabiZEFXCpbzalHKxt/1uFKAylUCitO1irEboDX9HkPrPEAm2jeI2vywo6Vv1VHriy1w/a7PS2qbi/E6PawVqXll22ZMPAAZyBLkbaBgN9Xf+m99HkwfYAPkdQMEYLtukjlPhlBrorq3MjiVi8JbgPWrVan04DdCYEiO4z2Kp35uGpTbJ7wDX/1oh3IiVogQlUFvS2dx1i3v3ANGDXouTzHR2UdwfnXr3xdeR8pJPu30+n2OODZh9Swn8kIROe6WoQRsg8URUKSyWQY6OObIMmZS0bXTcYyzgUzcyQ0umd0h/0K+sXt9QbGUSvZfbC0r3zw1apaHip5tzn1vf5sgllzpteKTO6f6KK3i3V7hLIrOILd7bMNktziGkBKYk4cc58G9T4ybyemikNT/rZw==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009223027099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HCIQLyTjHW8pOqfVAz0yGMHILFAPSPYbUOMX04k9fwpT1l/sCPqpv1EkMtyV4GeZ6FEvuSr3Pmhp+s7IcEtGHwKN/0h3y13Eaxcx7EdYPYRUpuSSnIVlN/Fw2ywIuUIWg4wdsBjZwFYiYVoSjTL0JqPTZn3lBtZMD8vlmF6E9IMIOtNyAPinyT0a7/TzifuDrEAKiZ+IhxZWksGxKNRHb/GJ7aZqqov1v2kFifV4QFdjpnRyHZ3b3ASZr2wVKhBUf41L6X0NG9uRILa2B4LNgP9tMZeB7wEWcrY0A6/rOS+PmEC+KwvutSTOND4UtwRMPm+Xj2+WvBJU+6DsiJAoGlS7l7jHiGdUjhzGpm27DLl2W6RszIgSbWJw2MRKbHc5eoj5XGi4GheTKr4KlYiql90IPWB0O61b7hecch6BJiNXE+Nwi4cdY2obKK6o35AJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:05:44.5617
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f877903-c2e1-45c4-1ddc-08df5cccf404
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DM3PEPF000265C1.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8154

From: Shahar Shitrit <shshitrit@nvidia.com>

Add TX and RX packet and byte statistics, and count TX packets dropped
in the xmit path.
Update the counters from the data path and expose them through
ndo_get_stats64.

TX packets and bytes are counted when the device completes a WQE,
including completions with error. Like mlx5e, a packet that was handed
to the device counts as transmitted whether or not the device later
reports an error for it. Packets still pending when the queue is closed
are freed without being counted.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../net/ethernet/mellanox/mlx5/nodnic/en.c    | 11 +++--
 .../net/ethernet/mellanox/mlx5/nodnic/en.h    | 18 ++++++++
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    | 42 +++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/nodnic/rx.c    |  5 +++
 .../net/ethernet/mellanox/mlx5/nodnic/tx.c    | 13 ++++++
 .../net/ethernet/mellanox/mlx5/nodnic/tx.h    |  3 ++
 6 files changed, 89 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
index cbea731fbdd2..fa2a789f3576 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
@@ -85,10 +85,15 @@ static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
 
 	if (opcode == OPCODE_CQ_SEND_ERR) {
 		struct mlx5_nodnic_sq *sq = &priv->sq;
-		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
+		struct mlx5_nodnic_tx_wqe_info *wi;
+		u16 sq_pi;
 
-		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
-					      napi_budget);
+		sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
+		wi = &sq->wqe_info[sq_pi];
+
+		mlx5_nodnic_sq_stats_inc(&priv->sq_stats, wi);
+
+		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
 	} else {
 		struct mlx5_nodnic_rq *rq = &priv->rq;
 		u16 ci = wqe_counter & (rq->ring.num_entries - 1);
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
index d403facb042e..5264566d2335 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
@@ -12,6 +12,7 @@
 #include <linux/skbuff.h>
 #include <linux/timer.h>
 #include <linux/types.h>
+#include <linux/u64_stats_sync.h>
 
 #define MLX5_NODNIC_RING_ENTRIES	1024
 #define MLX5_NODNIC_CQE_SIZE_B		64
@@ -44,6 +45,20 @@ enum mlx5_nodnic_cqe_opcode {
 	OPCODE_CQ_INVALID,
 };
 
+struct mlx5_nodnic_sq_stats {
+	struct u64_stats_sync syncp; /* NAPI */
+	u64_stats_t packets;
+	u64_stats_t bytes;
+	struct u64_stats_sync xmit_syncp; /* ndo_start_xmit */
+	u64_stats_t dropped;
+};
+
+struct mlx5_nodnic_rq_stats {
+	struct u64_stats_sync syncp;
+	u64_stats_t packets;
+	u64_stats_t bytes;
+};
+
 struct mlx5_nodnic_ring {
 	void *wq;
 	dma_addr_t dma_handle;
@@ -114,6 +129,9 @@ struct mlx5_nodnic_priv {
 	struct mlx5_nodnic_dbr	dbr; /* one shared dbr for TX and RX */
 	struct mlx5_nodnic_cq	cq;
 	struct mlx5_nodnic_ring	working_buffer; /* for FW use only */
+
+	struct mlx5_nodnic_sq_stats sq_stats ____cacheline_aligned_in_smp;
+	struct mlx5_nodnic_rq_stats rq_stats;
 };
 
 void mlx5_nodnic_build_netdev(struct net_device *netdev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
index 41d3730d0b84..6b14ea9dcae5 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -986,10 +986,49 @@ int mlx5_nodnic_close(struct net_device *netdev)
 	return err;
 }
 
+static void mlx5_nodnic_update_sq_stats(const struct mlx5_nodnic_sq_stats *sq,
+					struct rtnl_link_stats64 *s)
+{
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&sq->syncp);
+		s->tx_packets = u64_stats_read(&sq->packets);
+		s->tx_bytes = u64_stats_read(&sq->bytes);
+	} while (u64_stats_fetch_retry(&sq->syncp, start));
+
+	do {
+		start = u64_stats_fetch_begin(&sq->xmit_syncp);
+		s->tx_dropped = u64_stats_read(&sq->dropped);
+	} while (u64_stats_fetch_retry(&sq->xmit_syncp, start));
+}
+
+static void mlx5_nodnic_update_rq_stats(const struct mlx5_nodnic_rq_stats *rq,
+					struct rtnl_link_stats64 *s)
+{
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&rq->syncp);
+		s->rx_packets = u64_stats_read(&rq->packets);
+		s->rx_bytes = u64_stats_read(&rq->bytes);
+	} while (u64_stats_fetch_retry(&rq->syncp, start));
+}
+
+static void mlx5_nodnic_get_stats64(struct net_device *netdev,
+				    struct rtnl_link_stats64 *stats)
+{
+	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
+
+	mlx5_nodnic_update_sq_stats(&priv->sq_stats, stats);
+	mlx5_nodnic_update_rq_stats(&priv->rq_stats, stats);
+}
+
 static const struct net_device_ops mlx5_nodnic_netdev_ops = {
 	.ndo_open		= mlx5_nodnic_open,
 	.ndo_stop		= mlx5_nodnic_close,
 	.ndo_start_xmit		= mlx5_nodnic_xmit,
+	.ndo_get_stats64	= mlx5_nodnic_get_stats64,
 	.ndo_features_check	= mlx5_nodnic_check_features,
 };
 
@@ -1019,6 +1058,9 @@ static void mlx5_nodnic_init_priv(struct mlx5_nodnic_priv *priv,
 	priv->netdev = netdev;
 	priv->core_dev = core_dev;
 	mutex_init(&priv->state_lock);
+	u64_stats_init(&priv->sq_stats.syncp);
+	u64_stats_init(&priv->sq_stats.xmit_syncp);
+	u64_stats_init(&priv->rq_stats.syncp);
 }
 
 static void mlx5_nodnic_cleanup_priv(struct mlx5_nodnic_priv *priv)
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
index 7736a1f24ea5..58d6b033f5f6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
@@ -140,6 +140,11 @@ void mlx5_nodnic_handle_recv_cqe(struct mlx5_nodnic_cq *cq,
 
 	page_pool_dma_sync_for_cpu(rq->page_pool, page, 0, byte_count);
 
+	u64_stats_update_begin(&priv->rq_stats.syncp);
+	u64_stats_inc(&priv->rq_stats.packets);
+	u64_stats_add(&priv->rq_stats.bytes, byte_count);
+	u64_stats_update_end(&priv->rq_stats.syncp);
+
 	skb = napi_build_skb(page_address(page), PAGE_SIZE);
 	if (unlikely(!skb))
 		goto err_recycle;
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
index 36d5c8856e9e..881bde21fc21 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
@@ -146,6 +146,9 @@ netdev_tx_t mlx5_nodnic_xmit(struct sk_buff *skb, struct net_device *netdev)
 
 	err = mlx5_nodnic_tx_write_wqe(sq, skb, wqe);
 	if (err) {
+		u64_stats_update_begin(&priv->sq_stats.xmit_syncp);
+		u64_stats_inc(&priv->sq_stats.dropped);
+		u64_stats_update_end(&priv->sq_stats.xmit_syncp);
 		dev_kfree_skb_any(skb);
 
 		return NETDEV_TX_OK;
@@ -169,6 +172,15 @@ u16 mlx5_nodnic_sq_get_pi(struct mlx5_nodnic_sq *sq, u16 pc)
 	return pc & (sq->ring.num_entries - 1);
 }
 
+void mlx5_nodnic_sq_stats_inc(struct mlx5_nodnic_sq_stats *stats,
+			      const struct mlx5_nodnic_tx_wqe_info *wi)
+{
+	u64_stats_update_begin(&stats->syncp);
+	u64_stats_inc(&stats->packets);
+	u64_stats_add(&stats->bytes, wi->num_bytes);
+	u64_stats_update_end(&stats->syncp);
+}
+
 void mlx5_nodnic_handle_send_cqe(struct mlx5_nodnic_cq *cq,
 				 struct mlx5_cqe64 *cqe, int napi_budget)
 {
@@ -182,6 +194,7 @@ void mlx5_nodnic_handle_send_cqe(struct mlx5_nodnic_cq *cq,
 	pi = mlx5_nodnic_sq_get_pi(sq, be16_to_cpu(cqe->wqe_counter));
 	wi = &sq->wqe_info[pi];
 
+	mlx5_nodnic_sq_stats_inc(&priv->sq_stats, wi);
 	mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.h
index baffa6f2b92b..a072654c1ba5 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.h
@@ -8,6 +8,7 @@
 #include <linux/types.h>
 #include <linux/skbuff.h>
 
+struct mlx5_nodnic_sq_stats;
 struct mlx5_nodnic_sq;
 struct mlx5_nodnic_cq;
 struct mlx5_cqe64;
@@ -51,6 +52,8 @@ struct mlx5_nodnic_tx_wqe {
 
 netdev_tx_t mlx5_nodnic_xmit(struct sk_buff *skb, struct net_device *dev);
 u16 mlx5_nodnic_sq_get_pi(struct mlx5_nodnic_sq *sq, u16 pc);
+void mlx5_nodnic_sq_stats_inc(struct mlx5_nodnic_sq_stats *stats,
+			      const struct mlx5_nodnic_tx_wqe_info *wi);
 void mlx5_nodnic_handle_send_cqe(struct mlx5_nodnic_cq *cq,
 				 struct mlx5_cqe64 *cqe, int napi_budget);
 void mlx5_nodnic_complete_send_wqe(struct mlx5_nodnic_sq *sq,
-- 
2.44.0

