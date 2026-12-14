Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241403;
	b=F0/SeToLcs19HNhOdAbRqBCIftnf/JMWKwuxaBbhtsHTh3VZL89osU9L9YLQgC9cwiPI
	 lWrOwbxKYoesR0zYegxuqBH32f+jmKwU1fcwVnyWVy+Pk8Nej3Hpzrd5lOnd5Pai8PBlF
	 nkWAoDxESjgfG+w6AzeMTq4DYAgnMEtAuctY7mFEwpSxi+8Wr/9LARPkYcYKbDCBoIaHz
	 Y9A+5pCTxW33nq9zFj7OhsBjRvO3fZTC6cvtxVCTOd5TZw8sobc+iW+BqEgcVfpJ+V/aK
	 YAvxLBYEk49qhAVLaKeJsNeq6VkNXBZ0LetAuKOLJAtrunkZ2NsqdkzjsEb0uHDYV8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241403;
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
	bh=AFLUT3/u2zKUEqit1sir9ifjRO8GDp0HxY+eG4x+eYQ=;
	b=tXy2ZgDhAKwnCkBndUo82vZfja+QEKQjWuAoQGLOng9RAsZzG5CqmGgMTo2nuLD46ABk
	 3iwtSBDc7woQrPWO92+pOB6GerbSqnM5qLQOl0oRl5lZgBBxrU+fh338TZj9bmcvCYGwz
	 oghrGvh+8jNpk3p8jhyvA09DdJB/FA9KGtZQJQ0VjJ0awFPEUmbqX39W2UP4ilRK+btCB
	 p80o/R9lZV/z1gbqDjb+5tYrA1EGRJfoTzypjNPXw7gl1yDiyar1AmWtoOUx7DDmbK5wi
	 7ytRnJI5jCOF2q6EnCvyPIU4S6D1mzpiSfh+H4wvTEJt1aCvNdGOiU+v1zat6GMkcBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oWJ8ugCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.11
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010011.outbound.protection.outlook.com [40.93.198.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A992E606A31D;
	Mon, 14 Dec 2026 09:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A992E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oWJ8ugCk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NmIS9SpuYXILS7/0cELgvI32REnkxAHdw5iXJpTl8P4SFJi/IZ9FEyfWH1uFNDgIbdX5/lyWqC3j4KSbYxSKUob2GNheRZRfciip9xekom3Mtdci9rovW8vlm7oA2nI2NmYj5LkUYAYBlG64/FXFRWsv/kHRhRWtWs9McPLh0MvNk8iWTkvfN8/vxoljHI7PnEs3pPUp2I7dwOXsaEGb9X/t60zuaT+AYTVfuLY7AEA4IL/9NBUql7u/+l6eC5XfyJrob2GTTICmRtLCh9WxrwRs0INjSQLc7teDqSZ7q1vJn/fUkqkdNRD5bBowqKsD/MFMyM4abvuvZ0k2Lfny8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AFLUT3/u2zKUEqit1sir9ifjRO8GDp0HxY+eG4x+eYQ=;
 b=UZg+DNmEyi9akrerNbfxsegWTkWqad9HxR4ACs30WIpmFYdCVqS900IGtKHghi3TejXZoGY3960+GbLAmij9xyazfVYieUInnV/xFyHtNJxUBxDs7+josA+mMv5XXTBS2J20YLft1dHuu1uWnacJhX2uRluSgozIWBvqNI8NKn6CicTIdVae/Z4ashV85Z3EYDcPg+JSLIMPsWE+D42tzWeMoRuuM9SlP37MjIe8i0ISe6eI8turbn3RrJB6sj93rN9Q0uMe0+KTmPs/x+SjR8cxt4zv/oMqd8XgzyD1Tc18sS9Y/wJYgeHJteD9s44Lap0Zbi6bzNhErNCZDy1/KA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AFLUT3/u2zKUEqit1sir9ifjRO8GDp0HxY+eG4x+eYQ=;
 b=oWJ8ugCkajLEB/tCLT79xe8P5K8imhuze798GONdIgZka8YJkJ//RicFjdWhGlZdPEJ1FPuOo8MpUSb+MDhagh8K7vrbSoFDD9iVKDNg15BTWXYTz/lG7FQoW1XsFdhWPANUjbvwCGHih34qnuuVcduZKvQxXI/Jhy3jS7GIhN/MFuNIFp4TJxk/DU3I83jRkZA1s9Z48f5tq0mRroCn52T0CGzWFTWUyj5wU6DZcaI08N6UYoShIgq2SRm1XIafkL4WBvu9z0DP/GVIj1YBCZNHec6qf+qjIKah1W6kHtTFLnUDUVTy3yqvsxCOCk7TKPesbhLZYQUfDxm7qwYClw==
Received: from CH0PR13CA0019.namprd13.prod.outlook.com (2603:10b6:610:b1::24)
 by CH3PR12MB7737.namprd12.prod.outlook.com (2603:10b6:610:14d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 09:43:15 +0000
Received: from DSM2EPF0000000A.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::13) by CH0PR13CA0019.outlook.office365.com
 (2603:10b6:610:b1::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 09:43:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DSM2EPF0000000A.mail.protection.outlook.com (10.167.23.4) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 09:43:14 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:42:57 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 14 Dec
 2026 01:42:57 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.10)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Mon, 14
 Dec 2026 01:42:52 -0800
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
Subject: [PATCH net-next V5 3/5] net/mlx5: nodnic: Add TX/RX statistics
Date: Mon, 14 Dec 2026 11:42:19 +0200
Message-ID: <20261214094222.264902-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000A:EE_|CH3PR12MB7737:EE_
X-MS-Office365-Filtering-Correlation-Id: f78a5313-0b8d-4148-36c0-08df59c6acf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261021135927099003|261021123027099003|261022105027099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info:
	m2mC6NrnKo6J/I1R9qt4XTp80wM5jknKFpGKqdSEWeDA9j70txmcke2kSqQ10CCRdWj9cdLGaFl4dspAjFT/WZTj4Z7Fq8e9q5M0EARBwaqon5N2QFGwHK8yHg2QfZ8pIqDxN672zV/mezhZb3uIZMMg5DHZuEyDL1+HDmdcoYf7cxCo4FGZKUDWmXbZn02Syb/B/3eyPppaB/hb28Cyxwi3whGejmnlL9slEMo6F6IvXPky0+gtqQmmg1vJAFDkQ+nwW/yzNVtlhmdSoLe4EqU+y2NQRn5dAEsKCX9AROTVQpdHB/khnaA+sddHqyXKBUKGTi4kUkINpyv+MEhMnh8suC2lOiYIrM4Zi71J+1f0HUmRQxG3wErltlwcw8FqUVNAvOdgAYeaktbBcjuzgUCz8k650pyZYUVFs5O1jishgshMtsozrHHAwLQk+f7S8LIlgUMp7+bwJHwjXic4jZ9jtd7pf86KsPBkqDr+PyMnsKpd68gARDhIHRAQ5h2A9r3KsD59rrqAlswAA/Eh1ztfSxCuiHI0zmYq5voU0Aj3/iZV9HDurD/cl/eAmNlMDoSu6hjmgJ77697pDQvg9hUM0cQ6+WWd0YUxg4MMkU75KYvx/OgkqhWm5G6WFNU2wK50sO2xun6fCbjF5td4uMvBR9AkVuUUmXC0v4hQZt+PzPgCph6ODLjgehvTlOi/6oJMXHJcyfw298VgFuu2eg==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aqheWrQ2YOB9zerPMLAGmzKU6L6E92nNXJu19P7NyuIrlF2cxnJxYdrSpa5HYUCHSuxBpfqZsNnZW9oUWKHIpKNPH20Ix0KCjbYkzxtsspFW1uoU+Ctu7J9SqeSrOboS6SrARDJ0AOj9vVcCsewH16Boc9knUN2yEb1OLqwLxn1UPicxBmTxHtkj5lb9w20rdc/XnmxynI3NiYq0ZEJyrRRvKa0kG8N1oTYT5fHA+dNLaEOtML2QTs8/1OFsiqOelsbPz8xALZCXP6DwPL//bvGivv7PbxgSGYzLSYUCplDWaQHsalPW2sxw87DfZvaJPZODSmhvwXcUE/2JmkFTwcZY/5oSVNtBgoQkNL9+dSCE9swQSGuqBsNcrsi6edQlvkioifi95VBjKuybnvBQWkVksCPnuqxhPgFhaC4cpbqQRm5FKK4uak2BTPJcS73K
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:43:14.8454
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f78a5313-0b8d-4148-36c0-08df59c6acf0
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB7737

From: Shahar Shitrit <shshitrit@nvidia.com>

Add TX and RX packet and byte statistics, as well as TX drop
accounting.
Update the counters from the data path and expose them through
ndo_get_stats64.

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
index edb30a1b80b5..d1060d3fda63 100644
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
index 7baf97030ac4..d22650c735d1 100644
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
@@ -109,6 +124,9 @@ struct mlx5_nodnic_priv {
 	struct mutex state_lock; /* protects Interface state */
 	unsigned long state;
 
+	struct mlx5_nodnic_sq_stats sq_stats;
+	struct mlx5_nodnic_rq_stats rq_stats;
+
 	struct mlx5_nodnic_sq	sq;
 	struct mlx5_nodnic_rq	rq;
 	struct mlx5_nodnic_dbr	dbr; /* one shared dbr for TX and RX */
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
index 9a89d04efa4e..2f85319f2d7e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -989,10 +989,49 @@ int mlx5_nodnic_close(struct net_device *netdev)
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
 
@@ -1021,6 +1060,9 @@ static void mlx5_nodnic_init_priv(struct mlx5_nodnic_priv *priv,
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
index c0dba88b49e0..c7910998f53e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
@@ -151,6 +151,9 @@ netdev_tx_t mlx5_nodnic_xmit(struct sk_buff *skb, struct net_device *netdev)
 
 	err = mlx5_nodnic_tx_write_wqe(sq, skb, wqe);
 	if (err) {
+		u64_stats_update_begin(&priv->sq_stats.xmit_syncp);
+		u64_stats_inc(&priv->sq_stats.dropped);
+		u64_stats_update_end(&priv->sq_stats.xmit_syncp);
 		dev_kfree_skb_any(skb);
 
 		return NETDEV_TX_OK;
@@ -174,6 +177,15 @@ u16 mlx5_nodnic_sq_get_pi(struct mlx5_nodnic_sq *sq, u16 pc)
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
@@ -187,6 +199,7 @@ void mlx5_nodnic_handle_send_cqe(struct mlx5_nodnic_cq *cq,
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

