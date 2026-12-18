Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573962;
	b=Pzao4o3arhc3QrecrCc1c3rDbfvzYUWo64nTj6feVFfKGSwXHHELMo30ZdmaS3+OqJYU
	 9pZGklUWSdoPDZRVfxUr/Y33Qs/0Z8eZQqXXZG+SanWwOqo9kKUQRs6eTEdz7gKzQOGBT
	 xA/Jf0nyW8FsR/dbyGaeZyyzscIgmS6deuMdNGEUQ7M2b++vUECof4CaclTYjNehPGqIN
	 pi+u6UWfTS8Aht1VBhU7S7YVv3rc0w30RHSUVn3B+VQGCMZgCyKgAab6V5ZkEKXRmtUWd
	 GrriakZv+ggSL5NmphJQhsmi1ZN2QGjx5wH5NhDFKp6uFJoF3Z9Vsv9h10obOPc2b2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573962;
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
	bh=m0ZneyeKF3mF6AuRfo3EauXe4a0WXKjwQRF+zU5TONk=;
	b=ShmXdf59NICr2WgOC0VXmWkRMimYYpMRnDYVJbNH+urUuB36g/6dTXJiOP3cKkDX2Mdc
	 Iw2PbzHgwog2AA0DIhQO89avjpzvrLgXpEMwVKw6tVe8JmESa7oFdqo/ZVMm1ha8wkW2v
	 W+jfbY1NXi/KaN7suyj1eO2CvwBC6bu+zZ9JxIcZ4wZxN6+w4gZ5hvHPvl6kOE8nYBIMC
	 dctI54kCMQlmLS+aKtIekrZEXM4azdHn9PUbxGqU3wLT1gRAzDtNhF8mHpAIoDqES8vrU
	 LFiP56vXrTVPJO38Hvp6vh0MD4fzn96wYrYo/7cPKlb3c3AdOQ/OxWZeCrP54yuxQcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S1SuGM1u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.61
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012061.outbound.protection.outlook.com [40.107.200.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34D606A32F;
	Fri, 18 Dec 2026 06:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E34D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S1SuGM1u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RfnRjefwNfz19LRrJA7GHBGV1fKm/pRQdLA1RjnK1enAZP3MjEF64R2hze9kkH4sB+9m4Ehw2C5kFjUoS0DB0fvf4Rxl6u4UpsodcqyrEAx44kPqek222RzEipmftMPk7vyJdMSDeMrTqiqIWTHmNuERE+/QzZ9bvIt/6kiAe+XV2fKUjad7lUyd0Ym2s0jAFmUSSApfc514l9vFiKSb/XzzuXyZzvMfRc+JFGJOaDTI7Wm5Ky+pzFdXKGTK6FjJg4Wai8Zig/cS1/mS+ouBzKiTuagYdp2VzGODaeXnUXS7YwK09/YGa9KnndIPJZq3jrjX96Va89GtqT7QJZO1FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m0ZneyeKF3mF6AuRfo3EauXe4a0WXKjwQRF+zU5TONk=;
 b=VCT2CNs909zVx0oEoCzdG5zlMlMP49aol8ioN3TuRPTy8TkK7LV+rjf/wCh1TTyx38BPPMoeUeQyYBT0t4CcTUHnob2XRdC39yLrUbGA05gObNWVLqnP9NoXPtMrEiN7rvdJHJHBK9ZrExc5h+KNCD/JcyEZ/GZEu/JBxvnnLjMlhJXDMo8B1wJ+ufmtwczo3kwwGDhoojj3++NlVIy3auo13dqrQFvbtuSuZysLstqg4moqgimRM0+jS0fDQ78Hh6/AYHgn9SnDqkRTT7oJf6AL3zkCvn3LgwXsNB86XKxsgfqnR002N7zBZqBCUnU4qaqKgdOtIEUpQ29yP6eQow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lunn.ch smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m0ZneyeKF3mF6AuRfo3EauXe4a0WXKjwQRF+zU5TONk=;
 b=S1SuGM1uX5iOTHra0yBlrHHhWIS6tJq6OuUVoCpyKYsp6MinyibgUBYDn0HjoHoRJrJlc/LEGzugkWg2zXjuhYPDtQpaRKvZ9JiYVX1MN+NwRzdYIo1K8AsqFhyp0BgCd5OsBTbcHt8gW57NCfgiw/CCD1H62nMlS0m/qqnzj2j7PoXKqcYI+k/8395AR3az9aj+zIluJnmPKt5iq8xlZbv2cs2L/N+6K9YhV9LXKlW44SKetani4knPWQWIUW/6X5BFlBpOa78J1UUMrs4K8upfn07KQpCXiIj8kznViyQd2+7rntXr0DzGpE3feXoiRT/l0B1sNjDt3yXwOi+DPQ==
Received: from SJ2P220CA0011.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:5da::15)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 06:05:56 +0000
Received: from SJ1PEPF000037B6.namprd05.prod.outlook.com
 (2603:10b6:a03:5da:cafe::a3) by SJ2P220CA0011.outlook.office365.com
 (2603:10b6:a03:5da::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 06:05:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 SJ1PEPF000037B6.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 06:05:55 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:37 -0800
Received: from rnnvmail203.nvidia.com (10.129.68.9) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 22:05:37 -0800
Received: from vdi.nvidia.com (10.127.8.10) by mail.nvidia.com (10.129.68.9)
 with Microsoft SMTP Server id 15.2.2562.58 via Frontend Transport; Thu, 17
 Dec 2026 22:05:32 -0800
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
Subject: [PATCH net-next V6 5/5] net/mlx5: nodnic: Add health monitoring
Date: Fri, 18 Dec 2026 08:04:45 +0200
Message-ID: <20261218060445.2261979-6-tariqt@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037B6:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: bb252dce-64e6-457e-b22a-08df5cccfac7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|82310400026|36860700016|23010399003|11063799006|56012099006|6133799003|261009223027099003|18002099003|22082099003|261102123227099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261021135927099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	FAAKaxNsRCAPEd4VNXGunpU/PKtwbR9dNOpxgXDls82iV2Ku/YOa4KO02svOLGHOjUVUoZR0kf49/sfg0SfjPIqMfOuSODnV6zlIDkRdC2fVRIp6KrRY+N4A9unTwSWsXY5bOw5Ev2kRs17GBEcvrYHtQA58FkHdIWGWXFCjl20Htrl1ucajQOr4sNctMvKFxG5Xbh1OvhWYnWYeELwuZ/Zpi65/hzVhrAnAZAPjj41kj/VEdArQCJ2A1lC1RFbdFvKasK5XMIa0R2/wsSipzaq/1bKpn144K2+JhrPaZXOoW7AhzunQGLZ5V4rh8wTHBosM8JS0awBzAthXZBMh9CRhoviD0EHa/8JvtEttQZHviDobcE9/BBLmSfZngQWya8O3Ka+XBsMv42eiTL47X2K2YuDdGvJTXFiz3kQ2yJS83HUGS196pl8PBsr7oy1oRQFwcgpahfRKDg2KVGMMxvbqf7UYaxoBoUQRDKn7EGm5oIqfabduVd5BpSvtB9zcWD3OE0Tzyjwiaf0TKwYD3kIdANdcytQ0TRV7RHrCQYYRNwJH8IL+tVPVkbkPbWdyf/yCX4ybSa+bhjvtgvWHnxkkkqi2LAIRRciw2qZoz4mWPP/ZZEgSxjlxA2UrPqm5twFeSt0vA6sM7dv6ztXBLirVp5pSimFbsNS0VN7Zfkxke8NVsxNkHrCfBuviSohwerNbeIwlLGPveLwLce/PHQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(56012099006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261021135927099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	/UnP/mMpGGBsG6Ua1xmOgHSsvMrIVjt52g/+G4uIjgLm8bjFv2bsa3f8hJDLUSINxBQ7WRGl/Yj28DfV30Z3ywKPbjnT13684w7HGXqYuDP5AFn6t66OOxMxKcdLfeVhimNAsDewLMJ2qjERX9W9U4z67OdB3ipnsnPRJGmy2XhGgsC+VtN0l1YKtmfX4axyeg4uWQu1E3XuS5rDyq1Y/sM98F8iYWdYhrD/RAFJqGwpF0tWk+D3Qz01rWIKwIMvWUlrBAL+pClf+VKW2fgR9DJZ6P057jYRfI6m5eQeD/uopCa+4w+SGR2qDBnd3AO3XcG2xrUS3whIz+YPno+9pXCuaI9DxpelMQwENd/PSFe5AFZ63f2xQ1H3oHXUYeZ5k2aGL3NXo8ppoyurAU4ezMjE0ob2G7x93Ec8liYCb5D+lR6v0v8BcUyMYi6wMkY2
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:05:55.9675
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb252dce-64e6-457e-b22a-08df5cccfac7
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037B6.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999

From: Shahar Shitrit <shshitrit@nvidia.com>

Monitor firmware health by periodically polling the health buffer from
the initialization segment.

Detect fatal device conditions, firmware health counter stalls, and
syndrome changes. Report health errors together with their severity.

On a fatal condition, mark the device as being in an internal error
state and fail any later ndo_open with -EIO. An interface that is
already open is left as is, and the state is not cleared until the
driver is unbound. Recovery from fatal errors is not handled here.

Start and stop health polling as part of the device probe and remove
flows.

Signed-off-by: Shahar Shitrit <shshitrit@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
---
 .../ethernet/mellanox/mlx5/nodnic/Makefile    |   2 +-
 .../net/ethernet/mellanox/mlx5/nodnic/en.h    |  12 +
 .../ethernet/mellanox/mlx5/nodnic/en_cfg.c    |   6 +
 .../ethernet/mellanox/mlx5/nodnic/health.c    | 303 ++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/nodnic/main.c  |   2 +
 .../ethernet/mellanox/mlx5/nodnic/nodnic.h    |  26 ++
 6 files changed, 350 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/mellanox/mlx5/nodnic/health.c

diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/Makefile b/drivers/net/ethernet/mellanox/mlx5/nodnic/Makefile
index 25865d7244d8..c60418875e2c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/Makefile
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/Makefile
@@ -5,4 +5,4 @@
 
 obj-$(CONFIG_MLX5_NODNIC) += mlx5_nodnic.o
 
-mlx5_nodnic-y := main.o en.o en_cfg.o tx.o rx.o nodnic_pci_vsc.o
+mlx5_nodnic-y := main.o en.o en_cfg.o tx.o rx.o nodnic_pci_vsc.o health.o
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
index 5264566d2335..c7d754462a81 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.h
@@ -117,6 +117,16 @@ struct mlx5_nodnic_cq {
 	struct napi_struct	napi;
 };
 
+struct mlx5_nodnic_health {
+	struct health_buffer __iomem   *health;
+	__be32 __iomem		       *health_counter;
+	struct timer_list		timer;
+	u32				prev_counter;
+	int				miss_counter;
+	u8				synd;
+	u32				fatal_error;
+};
+
 struct mlx5_nodnic_priv {
 	struct mlx5_nodnic_core_dev *core_dev;
 	struct net_device *netdev;
@@ -130,6 +140,8 @@ struct mlx5_nodnic_priv {
 	struct mlx5_nodnic_cq	cq;
 	struct mlx5_nodnic_ring	working_buffer; /* for FW use only */
 
+	struct mlx5_nodnic_health health;
+
 	struct mlx5_nodnic_sq_stats sq_stats ____cacheline_aligned_in_smp;
 	struct mlx5_nodnic_rq_stats rq_stats;
 };
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
index f3bf9776f0b7..30b254a9d33e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
@@ -913,6 +913,12 @@ static int mlx5_nodnic_open_locked(struct net_device *netdev)
 	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
 	int err;
 
+	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR) {
+		netdev_err(netdev,
+			   "Cannot open: device is in a fatal error state\n");
+		return -EIO;
+	}
+
 	err = mlx5_nodnic_init_uar_map(dev);
 	if (err)
 		return err;
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
new file mode 100644
index 000000000000..a2038eea9717
--- /dev/null
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
@@ -0,0 +1,303 @@
+// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
+// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+#include <linux/kernel.h>
+#include <linux/random.h>
+#include <linux/timer.h>
+#include <linux/types.h>
+
+#include "en.h"
+#include "nodnic_ifc.h"
+#include "nodnic.h"
+
+#define MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS 2000
+#define MLX5_NODNIC_MAX_MISSES	3
+
+enum nodnic_rfr_severity_bit_offsets {
+	NODNIC_CRR_BIT_OFFSET = 0x6,
+	NODNIC_RFR_BIT_OFFSET = 0x7,
+};
+
+enum {
+	MLX5_NODNIC_SEVERITY_MASK	= 0x7,
+	MLX5_NODNIC_SEVERITY_VALID_MASK	= 0x8,
+};
+
+enum  {
+	MLX5_NODNIC_SENSOR_NO_ERR,
+	MLX5_NODNIC_SENSOR_PCI_COMM_ERR,
+	MLX5_NODNIC_SENSOR_PCI_ERR,
+	MLX5_NODNIC_SENSOR_NIC_DISABLED,
+	MLX5_NODNIC_SENSOR_NIC_SW_RESET,
+	MLX5_NODNIC_SENSOR_FW_SYND_RFR,
+};
+
+static unsigned long get_next_poll_jiffies(void)
+{
+	return jiffies + msecs_to_jiffies(MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS) +
+	       get_random_u32_below(HZ);
+}
+
+static bool sensor_pci_not_working(struct mlx5_nodnic_health *health)
+{
+	struct health_buffer __iomem *h = health->health;
+
+	return (ioread32be(&h->fw_ver) == 0xffffffff);
+}
+
+static u8 mlx5_nodnic_get_nic_state(struct mlx5_nodnic_core_dev *dev)
+{
+	return (ioread32be(&dev->iseg->cmdq_addr_l_sz) >> 8) & 7;
+}
+
+static int mlx5_nodnic_health_get_rfr(u8 rfr_severity)
+{
+	return rfr_severity >> NODNIC_RFR_BIT_OFFSET;
+}
+
+static bool sensor_fw_synd_rfr(struct mlx5_nodnic_core_dev *dev)
+{
+	struct mlx5_nodnic_health *health = &dev->priv->health;
+	struct health_buffer __iomem *h = health->health;
+	u8 synd = ioread8(&h->synd);
+	u8 rfr;
+
+	rfr = mlx5_nodnic_health_get_rfr(ioread8(&h->rfr_severity));
+
+	if (rfr && synd)
+		mlx5_nodnic_core_dbg(dev, "FW requests reset, synd: %d\n",
+				     synd);
+
+	return rfr && synd;
+}
+
+static
+u32 mlx5_nodnic_health_check_fatal_sensors(struct mlx5_nodnic_core_dev *dev)
+{
+	u32 nic_state;
+
+	if (pci_channel_offline(dev->pdev))
+		return MLX5_NODNIC_SENSOR_PCI_ERR;
+	if (sensor_pci_not_working(&dev->priv->health))
+		return MLX5_NODNIC_SENSOR_PCI_COMM_ERR;
+
+	nic_state = mlx5_nodnic_get_nic_state(dev);
+	if (nic_state == MLX5_NODNIC_ISEG_NIC_INTERFACE_DISABLED)
+		return MLX5_NODNIC_SENSOR_NIC_DISABLED;
+	if (nic_state == MLX5_NODNIC_ISEG_NIC_INTERFACE_SW_RESET)
+		return MLX5_NODNIC_SENSOR_NIC_SW_RESET;
+
+	if (sensor_fw_synd_rfr(dev))
+		return MLX5_NODNIC_SENSOR_FW_SYND_RFR;
+
+	return MLX5_NODNIC_SENSOR_NO_ERR;
+}
+
+static const char *mlx5_nodnic_fatal_error_str(u32 err)
+{
+	switch (err) {
+	case MLX5_NODNIC_SENSOR_PCI_COMM_ERR: return "PCI communication error";
+	case MLX5_NODNIC_SENSOR_PCI_ERR:      return "PCI error";
+	case MLX5_NODNIC_SENSOR_NIC_DISABLED: return "NIC disabled";
+	case MLX5_NODNIC_SENSOR_NIC_SW_RESET: return "NIC SW reset";
+	case MLX5_NODNIC_SENSOR_FW_SYND_RFR:  return "FW synd RFR";
+	default:                       return "unknown";
+	}
+}
+
+static int mlx5_nodnic_health_get_crr(u8 rfr_severity)
+{
+	return (rfr_severity >> NODNIC_CRR_BIT_OFFSET) & 0x01;
+}
+
+static int mlx5_nodnic_health_get_severity(u8 rfr_severity)
+{
+	return rfr_severity & MLX5_NODNIC_SEVERITY_VALID_MASK ?
+	       rfr_severity & MLX5_NODNIC_SEVERITY_MASK : LOGLEVEL_ERR;
+}
+
+/* Syndrome values from health buffer (same as mlx5_ifc.h) */
+static const char *mlx5_nodnic_hsynd_str(u8 synd)
+{
+	switch (synd) {
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FW_INTERNAL_ERR:
+		return "firmware internal error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_DEAD_IRISC:
+		return "irisc not responding";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_HW_FATAL_ERR:
+		return "unrecoverable hardware error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FW_CRC_ERR:
+		return "firmware CRC error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_FETCH_PCI_ERR:
+		return "ICM fetch PCI error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_PAGE_ERR:
+		return "HW fatal error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ASYNCHRONOUS_EQ_BUF_OVERRUN:
+		return "async EQ buffer overrun";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_EQ_IN_ERR:
+		return "EQ error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_EQ_INV:
+		return "Invalid EQ referenced";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_FFSER_ERR:
+		return "FFSER error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_HIGH_TEMP_ERR:
+		return "High temperature";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_ICM_PCI_POISONED_ERR:
+		return "ICM fetch PCI data poisoned error";
+	case MLX5_NODNIC_ISEG_HEALTH_SYNDROME_TRUST_LOCKDOWN_ERR:
+		return "Trust lockdown error";
+	default:
+		return "unrecognized error";
+	}
+}
+
+static const char *mlx5_nodnic_loglevel_str(int level)
+{
+	switch (level) {
+	case LOGLEVEL_EMERG:
+		return "EMERGENCY";
+	case LOGLEVEL_ALERT:
+		return "ALERT";
+	case LOGLEVEL_CRIT:
+		return "CRITICAL";
+	case LOGLEVEL_ERR:
+		return "ERROR";
+	case LOGLEVEL_WARNING:
+		return "WARNING";
+	case LOGLEVEL_NOTICE:
+		return "NOTICE";
+	case LOGLEVEL_INFO:
+		return "INFO";
+	case LOGLEVEL_DEBUG:
+		return "DEBUG";
+	}
+	return "Unknown log level";
+}
+
+static void mlx5_nodnic_print_health_info(struct mlx5_nodnic_core_dev *dev)
+{
+	struct mlx5_nodnic_health *health = &dev->priv->health;
+	struct health_buffer __iomem *h = health->health;
+	u8 synd = ioread8(&h->synd);
+	u8 rfr_severity;
+	int severity;
+	int i;
+
+	if (!synd)
+		return;
+
+	if (sensor_pci_not_working(&dev->priv->health)) {
+		mlx5_nodnic_core_err(dev, "PCI slot is unavailable\n");
+		return;
+	}
+
+	rfr_severity = ioread8(&h->rfr_severity);
+	severity = mlx5_nodnic_health_get_severity(rfr_severity);
+
+	mlx5_nodnic_log(dev, severity,
+			"Health issue observed, %s, severity(%d) %s:\n",
+			mlx5_nodnic_hsynd_str(synd), severity,
+			mlx5_nodnic_loglevel_str(severity));
+
+	for (i = 0; i < ARRAY_SIZE(h->assert_var); i++)
+		mlx5_nodnic_log(dev, severity, "assert_var[%d] 0x%08x\n", i,
+				ioread32be(h->assert_var + i));
+
+	mlx5_nodnic_log(dev, severity, "assert_exit_ptr 0x%08x\n",
+			ioread32be(&h->assert_exit_ptr));
+	mlx5_nodnic_log(dev, severity, "assert_callra 0x%08x\n",
+			ioread32be(&h->assert_callra));
+	mlx5_nodnic_log(dev, severity, "raw fw_ver 0x%08x\n",
+			ioread32be(&h->fw_ver));
+	mlx5_nodnic_log(dev, severity, "time %u\n", ioread32be(&h->time));
+	mlx5_nodnic_log(dev, severity, "hw_id 0x%08x\n",
+			ioread32be(&h->hw_id));
+	mlx5_nodnic_log(dev, severity, "rfr %d\n",
+			mlx5_nodnic_health_get_rfr(rfr_severity));
+	mlx5_nodnic_log(dev, severity, "crr %d\n",
+			mlx5_nodnic_health_get_crr(rfr_severity));
+	mlx5_nodnic_log(dev, severity, "severity %d (%s)\n", severity,
+			mlx5_nodnic_loglevel_str(severity));
+	mlx5_nodnic_log(dev, severity, "irisc_index %d\n",
+			ioread8(&h->irisc_index));
+	mlx5_nodnic_log(dev, severity, "synd 0x%x: %s\n", synd,
+			mlx5_nodnic_hsynd_str(synd));
+	mlx5_nodnic_log(dev, severity, "ext_synd 0x%04x\n",
+			ioread16be(&h->ext_synd));
+
+	if (mlx5_nodnic_health_get_crr(rfr_severity))
+		mlx5_nodnic_core_warn(dev, "Cold reset is required\n");
+}
+
+static void mlx5_nodnic_poll_health(struct timer_list *t)
+{
+	struct mlx5_nodnic_priv *priv = timer_container_of(priv, t,
+							   health.timer);
+	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
+	struct mlx5_nodnic_health *health = &priv->health;
+	struct health_buffer __iomem *h = health->health;
+	u32 fatal_error, count;
+	u8 prev_synd;
+
+	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR)
+		return;
+
+	fatal_error = mlx5_nodnic_health_check_fatal_sensors(dev);
+
+	if (fatal_error && !health->fatal_error) {
+		mlx5_nodnic_core_err(dev, "fatal error detected: %s (%u)\n",
+				     mlx5_nodnic_fatal_error_str(fatal_error),
+				     fatal_error);
+		priv->health.fatal_error = fatal_error;
+		WRITE_ONCE(dev->state, NODNIC_DEVICE_STATE_INTERNAL_ERROR);
+		if (fatal_error != MLX5_NODNIC_SENSOR_PCI_COMM_ERR &&
+		    fatal_error != MLX5_NODNIC_SENSOR_PCI_ERR)
+			mlx5_nodnic_print_health_info(dev);
+		return;
+	}
+
+	count = ioread32be(health->health_counter);
+	if (count == health->prev_counter)
+		++health->miss_counter;
+	else
+		health->miss_counter = 0;
+
+	health->prev_counter = count;
+	if (health->miss_counter == MLX5_NODNIC_MAX_MISSES) {
+		mlx5_nodnic_core_err(dev,
+				     "device's health compromised - reached miss count\n");
+		health->synd = ioread8(&h->synd);
+		mlx5_nodnic_print_health_info(dev);
+	}
+
+	prev_synd = health->synd;
+	health->synd = ioread8(&h->synd);
+	if (health->synd && health->synd != prev_synd)
+		mlx5_nodnic_print_health_info(dev);
+
+	mod_timer(&health->timer, get_next_poll_jiffies());
+}
+
+void mlx5_nodnic_start_health_poll(struct mlx5_nodnic_core_dev *dev)
+{
+	struct mlx5_nodnic_health *health = &dev->priv->health;
+
+	timer_setup(&health->timer, mlx5_nodnic_poll_health, 0);
+	health->fatal_error = MLX5_NODNIC_SENSOR_NO_ERR;
+	health->miss_counter = 0;
+	health->prev_counter = 0;
+	health->synd = 0;
+	health->health = &dev->iseg->health;
+	health->health_counter = &dev->iseg->health_counter;
+
+	health->timer.expires = jiffies +
+			msecs_to_jiffies(MLX5_NODNIC_HEALTH_POLL_INTERVAL_MS);
+	add_timer(&health->timer);
+}
+
+void mlx5_nodnic_stop_health_poll(struct mlx5_nodnic_core_dev *dev)
+{
+	struct mlx5_nodnic_health *health = &dev->priv->health;
+
+	timer_delete_sync(&health->timer);
+}
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
index b905deda56dc..0e511970402a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/main.c
@@ -807,6 +807,7 @@ static int mlx5_nodnic_probe_one(struct pci_dev *pdev,
 	dev->netdev_registered = true;
 
 	dev->state = NODNIC_DEVICE_STATE_UP;
+	mlx5_nodnic_start_health_poll(dev);
 
 	pci_save_state(pdev);
 
@@ -832,6 +833,7 @@ static void mlx5_nodnic_remove_one(struct pci_dev *pdev)
 	if (!dev)
 		return;
 
+	mlx5_nodnic_stop_health_poll(dev);
 	mlx5_nodnic_event_irq_cleanup(dev);
 	mlx5_nodnic_cleanup_netdev(dev);
 	mlx5_nodnic_dev_cleanup(dev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
index c44b0fdbe601..65747b560320 100644
--- a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
+++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
@@ -78,6 +78,32 @@ struct mlx5_nodnic_core_dev {
 	enum mlx5_nodnic_device_state	state;
 };
 
+static inline void mlx5_nodnic_printk(struct mlx5_nodnic_core_dev *dev,
+				      int level, const char *format, ...)
+{
+	struct device *device = dev->device;
+	struct va_format vaf;
+	va_list args;
+
+	if (WARN_ONCE(level < LOGLEVEL_EMERG || level > LOGLEVEL_DEBUG,
+		      "Level %d is out of range, set to default level\n",
+		      level))
+		level = LOGLEVEL_DEFAULT;
+
+	va_start(args, format);
+	vaf.fmt = format;
+	vaf.va = &args;
+
+	dev_printk_emit(level, device, "%s %s: %pV", dev_driver_string(device),
+			dev_name(device), &vaf);
+	va_end(args);
+}
+
+#define mlx5_nodnic_log(__dev, level, format, ...)			\
+	mlx5_nodnic_printk(__dev, level, "%s:%d:(pid %d): " format,	\
+			   __func__, __LINE__, current->pid,		\
+			   ##__VA_ARGS__)
+
 void mlx5_nodnic_start_health_poll(struct mlx5_nodnic_core_dev *dev);
 void mlx5_nodnic_stop_health_poll(struct mlx5_nodnic_core_dev *dev);
 
-- 
2.44.0

