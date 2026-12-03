Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796331502;
	b=tZdZkiJMlPanbI4SkW12luU3e3cYXH+3o+sI6qYCeuCz9fKrFZZWnETsIaPLV7LlI0bT
	 htQWXNtv9qLT4s0yQztG5MTmxytlXFT/xMMqNsRKbXZY5yt6diCNMvNeLjBrR5rqw8TuE
	 8MRe9zPwSQ5DfzSb1yBzV81WVM4Q6QHNgk55Hz5Ty/MBjdsfQaefLylfaxkRwK1hJRerI
	 C4p957dnqJntufqEL+kkGU54pMTzR923O01oQCtbOtSIUku5wPGzi5uACqDeyKTMGbimU
	 lYug3hJgnwp9y7R5gsGD84HjnI58wFxWbLFKXUf46G9kOgSQjHTR1Q14DoBRYZlHm+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331502;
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
	bh=t9sceCrYI54lduXfEPXnK5ZllD+YM2ia4WETbkxKknE=;
	b=aT0BxayfS4hbyayj81bjTDnp9Z1cguMHCl/X6LdWZojKOaOBPGUwqiQjEfF9UhKOCc58
	 cFAuQ4+VblTKkvwYVpG9eIKrt20rOhKoiueJWepybKeZ+WmtSnoRm4QVpA839pQWmWRiq
	 SItOp/d12tqwxV8KoTDkioh3y4YDe+ZhqnbGE0vudmjuX+AACCBkCq4WALlOOrZMvnSBz
	 MG5J0+rxBDvmoBttgGa+ASi3peLYGbtvdoy3gCjzESp6YoVpZH7oswRCdQKeZBDTlCXF8
	 BfHtR5zURBZt208c+RVNHvoAySc0Lv3xNssTPfRuy90FG092jzXxqqdyAmswFLklA+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gfgn1pOi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.3
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010003.outbound.protection.outlook.com [52.101.193.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F60606A332;
	Thu,  3 Dec 2026 20:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55F60606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Gfgn1pOi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=caE96gJNfkQGzd+ViinZPrdeQyRh5cdh6QkI59IuJJj+A/RIKJRA2Ie3HKVDu2QZ2fwS71D7eWO2VMXgbWFA00wXQEE+68Ifa/meZ4zFKv5gbV0nWZIlzpQKyqzIgjNLn+iBUBjERWuxsfVlsMCsziQ+qxPSUjKBsdIqh2xlf5UK7v3Mz3eGxPbeHtyyCrAtOHYwUYhHIFbzYyPkV3MrMN4UV1Sv076uSH5tDEQd2HAadG0WioVoP2GvtPDHpWBRH7Z8lG45W7xUY4qIb6UU737rX+sT4aa/1VAHiRKDNvwuRvuN/NYyqLNY8gMrRjl+CcB+mjCOMEeLOZJ3rvz4hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t9sceCrYI54lduXfEPXnK5ZllD+YM2ia4WETbkxKknE=;
 b=djSen8mM/1e7k+3ZVzaOX3GfKywE30+knRu0aEvAqW6yFODT0QADpICQQqovl40X2CKQAZ+8ulesABLiSjzxaKEzUZfxk9rzJKkkdm6t8VYfpEikzFNbjkDSQu2DDXN4u0O/Rq1cp82H/tPnFenR77EP1j+z69nJaO0aT/ictBdd77jTideh9u1BS+AJlmy6ReMPNM6FWg7NcELG9FJA5bg4BAOwBPOdOf/lFHJpxZnTwz8/juGiLsuwpV9MXskKkQwpKoOH7E8fLy8F0oDrCWhyAwj4RlmY2k23HikhcKR0GD6kDyFx5r9gYUm8tFaUKM0h6MaYrc/U5kkA+jcELw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t9sceCrYI54lduXfEPXnK5ZllD+YM2ia4WETbkxKknE=;
 b=Gfgn1pOi+6IbBTWki/qytnY8vI5yHq2fDhd1ijc/4I2Qg5ATx+3PxqiGn/ZhZrWvscWtlzDzd+8FWkPNDJ+alscmaJICJy03I37CSgw9s0000eghC1THhTr66fVn9f4UDtu42LeleyHWTV53TOTXIiTRzEypJGN90oZiHPAEEstFsW8wj6lQV83+VTgVbp8TgqBieeJCAvjAX+vZUo+d9j14JeubBQ+of0hP1khrWD3pLEFyzOjmQ/pxj6K+7TjxztAAC5vzOkPGd+msDgs7BK8MfkkzHAbsdkiZfCEaRMQDCNHN56g9RENbPAX/dSi56ZJxp7yxIAkKMasomsvysQ==
Received: from MN2PR15CA0085.namprd15.prod.outlook.com (2603:10b6:208:1b4::38)
 by IA1PR12MB9531.namprd12.prod.outlook.com (2603:10b6:208:596::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:58:15 +0000
Received: from IA0PEPF00000041.namprd04.prod.outlook.com
 (2603:10b6:208:1b4:cafe::a6) by MN2PR15CA0085.outlook.office365.com
 (2603:10b6:208:1b4::38) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 20:58:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 IA0PEPF00000041.mail.protection.outlook.com (10.167.249.171) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 20:58:09 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:43 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 12:57:43 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.7)
 with Microsoft SMTP Server id 15.2.2562.57 via Frontend Transport; Thu, 3 Dec
 2026 12:57:40 -0800
From: Tariq Toukan <tariqt@nvidia.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, <netdev@vger.kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
CC: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>, "open
 list" <linux-kernel@vger.kernel.org>, Shahar Shitrit <shshitrit@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>
Subject: [PATCH net-next V4 3/5] net/mlx5: nodnic: Add TX/RX statistics
Date: Thu, 3 Dec 2026 22:57:19 +0200
Message-ID: <20261203205721.4090361-4-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: IA0PEPF00000041:EE_|IA1PR12MB9531:EE_
X-MS-Office365-Filtering-Correlation-Id: d92a140c-5e0c-4136-ab9a-08df51802368
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261026121527099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003|261021135927099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	xpAyEFjcudsOyQ1XoHeXSJdz/Tlxwjhe1ErQMbHvXjuLMBJYnWzLppX2jLWO/PEcygBbT3mIx4C/NxiU8+iUTakR6MZHDPZ6dXAqykjguXAl3LS1rAVJOntIZjhOcw46BnmH32NQAeqhnpNa8n4Jh5y1O1db7j7m+eddOISfY+2yfMqioAXU9GGNKGgqRDVRBlQWZMV/61fUC3GHG3m2rWE9s4cAZKWjj6R9eKFOYk6NgO9cEqgkEZZs87eo6i0Fd0wa2Yhw8LQ9yCDmNzXEtqxmJXlMtUJEvjcIWP7m/eK0Qk210mzsHQ8qU5jeY/YXWPwUCUiZeCWjLvm8AK8ZNBkshTOC1+3/9qzrZ3qMrtP7/r8tnVYfcClM7yK76d2SXlWWeRDRMIlP3AlTkmHCXEl06TnpIE7JH93CBA18NE2ywGUTgDn/7TuiLiZa8e1O1undGgiW+3KD41jAgoplnxKIEGWEsgKYoJdsc//wKRxbucFlRVev36a8vwZ5C8+1hLeT7DNYDLopcK7U1UZFUwBhKULBnve55kB8wccsQrxFhaT5sIxo8rLOlRYY1SzcG3VLY92PnXlSN4d3K/DxQnxtFge7skc0W51q+39pNdte6EHGEtCsDI+MA475zLmy6ahfqikVQ1nCqG43jzhF9EN9KDIiOuI0ycQhasuS34RXH92Bm8rRdZW/aMkkX8Tj034cQQA0Z9PEytGicoRw4A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003)(261021135927099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	yy/661JwqO/xtBYUG8mp4i4IPie2XZnXEUXPK7z6+Z0asNQ3tRdcmovI8FuEHZ3pgI3nS4z7ZGzLJn+GNxtpq3OlDOXNR19GiybzRcJEdgjCZaEK/zT9hRI9MC3T6XT3vB182cp2zol/6bh0Ci8XcBx7pJMIZgGUh40PVYWFIR7mFPG4ZRClNj2GkzHXz+nVOtmd8mLJufBV68FV3lzo8gWjCwMYeYPGd5QC8RXlsNUjtFzd0jYW76TWjd4YF5gkEkdtGaMMermUataYlkU/9pZqOXTRHYaj063vqrrMY+YhHQfwdAGfYXL45FtfpLQMIERD6LPGHUypudFaYvbSmbyNfQhmOAG373BZy915KY6eTNVMqkhAOCd0hCGHIJZNxpkK/go4zZ0lIlR+E6rhynfk1KnLe7SihWVhpU3AIEY0QoyxYDFEy407KglPm9BC
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:58:09.9944
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d92a140c-5e0c-4136-ab9a-08df51802368
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	IA0PEPF00000041.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9531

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
index 6cbdfaf7cc01..a8f5ce5507d5 100644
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
index f2d52cfe91c0..a5812a2205d6 100644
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
@@ -115,6 +130,9 @@ struct mlx5_nodnic_priv {
 	struct mutex state_lock; /* protects Interface state */
 	unsigned long state;
 
+	struct mlx5_nodnic_sq_stats sq_stats;
+	struct mlx5_nodnic_rq_stats rq_stats;
+
 	struct mlx5_nodnic_sq	sq;
 	struct mlx5_nodnic_rq	rq;
 	struct mlx5_nodnic_dbr	dbr; /* one shared dbr for TX and RX */
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
index b6adec5fc50d..68cdb074448d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -992,10 +992,49 @@ int mlx5_nodnic_close(struct net_device *netdev)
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
 
@@ -1024,6 +1063,9 @@ static void mlx5_nodnic_init_priv(struct mlx5_nodnic_priv *priv,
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

