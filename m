Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722620;
	b=aAxZTZ5B7sRLHhvXEo0Mcv+wvbOEyBwXGT+CEIrUaRZqLd/ojsqTabdSqyrGCHTZO9HG
	 KBlOswQNwEXsMlKJR/80FPna6cmrfn1DjLFO6FQDJPzsgulA348gQ09Hi0XIOzE/TDNTQ
	 oHpCBpzr/9AXMeznTBFug02J93dQPJwUjXoXd9LuvWB+dHBwUkCsN7kjXYO+YXNKiBwJN
	 k6yN+VsoQ9RtQb8k5trDXiIiw58dNuV2BhVjuo8r0ifqt+hG1US5h+EqSh1r9QR/zdCkx
	 HV6c6hp930W6BGyQx+UedEGkmVylzuyBVQnttWXKasPCwBkmA9op26ezSa1empuQp8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722620;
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
	bh=Gw0kmWClaN7apy+aAO4RuJ2cLbB4taxa3+Qygo63WzY=;
	b=Kyg2W9bHxD7GDDkBk+MqB3/9lLf3o7brcmTwrBSSArW61f5aeiwQ8j6mm3Ci4EPwHEAP
	 5XPliDMP3KnQO5+xtSFMI5urinLbFTRSpptuGCmn4rfq7uKNoy3taYOrBy5wxxvWB72FT
	 qej9L/WJIQu+ekvLPsioClgXLogk9T9Gz8hWT083clhk9sMQ9ojRgqvrFvSijzDZTmTOw
	 J5kYFSepfSFWP0kgRCO0pR9qOBWB69jK7m2KmmC2XTTrsG8+RADrHzip9uZHZpY70ld8W
	 fmLx6HaB6ywiL0qXD1d/+Fk2S7HOpJXm7/dSzkIiyWjmCRIWvWii87XuNoYQwWZw9LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="zyI/H797";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.45
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010045.outbound.protection.outlook.com [52.101.193.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496DA606A333;
	Tue,  8 Dec 2026 09:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496DA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zyI/H797
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kZVP0Exa149ThAWa+YyyAmRJo6yp8jxQBCysLzPRjvSs9qPf297q6xvyJ9JPHTxcWOk3qu+o++fZSCwMsz7GA1JsQFSX7G23OZNT/r42VKXIhxqcJMwUW8flRBEDLCrfJG1qc3ZGfE+xPQ1n5PcsETN3pLamQWs9lo2xuQaHAlLwVzdtCC8qnICOYtwoUZkDgqunWoDVoA5b9X+DzbOHY2oTsv2q9s2ZLAdnZ82xtUw0rmafYCmx+6y4Ljikr9auvVsQxIPl7LYfIFNkhcjFOKl7RIWyT4Mbz7/c6LnFfnid3CE+Q7nYhDnCqe4/6nVi/0Xxh0Q29LrQGhCZCrJg0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gw0kmWClaN7apy+aAO4RuJ2cLbB4taxa3+Qygo63WzY=;
 b=glC5WDhgEpJHJ3pl4NZKJWX/NwI3KjxDHRgfLQMcTi2H9/WCRc7czRAlWi5zY4eSMV1IwQ8+3VIIb6a/cxnHPDdUTPKX5lEE0YaMvWKJzTbbLbV+CnvxLMwNdnIWNVWBej+bfMI/KQyvk8u/+TSbyQX/IF1ygvh5oIvYmUalyShgtpbKI3p9v9RiD6I9jhBLoZwG2hWZ6UI/Lh/iqGmCHaqLduJWALrMChagI0utR98VGNXVpbpYZ+jpFFbx8dOade6Bgq1TvKpx7uOzrAm4LZOZcFZuJbWGwQtWqIr+TZvAhjphQuRiEZXi/AaLYVBkLGJjvuH5FlaC7PuLEw5dig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gw0kmWClaN7apy+aAO4RuJ2cLbB4taxa3+Qygo63WzY=;
 b=zyI/H797TB9CYaG0JDp+zXg3HDPwh8MK5O6arjJ2L585izqHEDM5Mcmk7Bca2byIKaUOi/4iTvqyT5nIyo9NVU67UrPH75ajzbJGu7/zQPexW8POj0It57kNnzD40JwqiqpqBA2w6KmWWQZ/3MMJjyPuWDp/b/C1w/TxE3IoF3A=
Received: from PH8P221CA0063.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::15)
 by LV5PR12MB9825.namprd12.prod.outlook.com (2603:10b6:408:2ff::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:36:56 +0000
Received: from PH2PEPF00048913.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::4f) by PH8P221CA0063.outlook.office365.com
 (2603:10b6:510:349::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:36:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH2PEPF00048913.mail.protection.outlook.com (10.167.243.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:36:56 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:36:52 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:36:50 -0600
From: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
To: <theo.lebrun@bootlin.com>, <conor.dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <vineeth.karumanchi@amd.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>
Subject: [PATCH net-next v3 1/3] net: macb: Rename MACB_CAPS_QBV to MACB_CAPS_TC
Date: Tue, 8 Dec 2026 15:06:32 +0530
Message-ID: <20261208093646.2652922-2-vineeth.karumanchi@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
References: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048913:EE_|LV5PR12MB9825:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a7aa173-229e-4a66-a5ef-08df550ecce3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|36860700016|82310400026|18002099003|22082099003|56012099006|261028144727099003|261026140227099003|10067099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	CgmMRnST5ZZFJRg3M2UUKtYwFMhW5hsNn9HH6eQX9PTtsfKd96dMuDWmpeMeRa1n4l5xdkkRFikXZb6CIFqwed1K5kNy5NzgfSKNqN1/0yF8MmUu6m41fEuCH/LY1oGTzHPemokNKne5cGjXYEfyhTxtmj3Tk5m7PaVnZVyVzx6XyXqCPyQKAV1NBRTBQPaANrvihzMB++etQSSnE3LGCHUSAV4c7tbntb/eYVd7wW6NaZzkUMItm6RyixkyNIUcESN6/swXumRSJvLuWdBTCAXSoFifWS0t/XAI9EwXNfg1YlhvIopBumh2YARnAkWmM+YlRE4X6PbAYgog4n0LsrR7LFe1i05UDa5hFsHYaaBue+DA/3hsXK9oOEcUsNqH6BSD8BbMRpCweqKgPOMJ/stlrJlIIPVPpwni2VEtu+dS4j/146YwzwfJ1y5vBpCm1J5Bfd6NC7Hk0JwKmCK7CH73RQfvdipa+oz5EJtd3r2q7qtpH5HSBKoincR+SSPxxqo88acGO0W+7FnitoTKUp887ltTW7teFbY4iMzOPn70H3QMxokwC1tkQPyYlzfu0vYGQ0dLU/Xj1rx5eMeXlZWK0hnh2fQ6lfnOhNX08QoVjpNcg04Pbj1+tP84qUozOriREyUuM15ecE1FsPKmX+R1ndD2VdokiSmvPjL0DnRxu2VODlEhP9Q0aV3utSBXaTRAsSL8YiJtRYZ5vwaV5w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(36860700016)(82310400026)(18002099003)(22082099003)(56012099006)(261028144727099003)(261026140227099003)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	KbrmpQGtyj65jS2nyowOQg6g6Xxdhnz+LK81WHmtUVjdVf59U7hs/nlDTLelL2XLEwUHO6dbxqAzY/fr8i7XE87t1vX7Dm1PJ+A2MXiLreyQL1yih8s2IJ7Oq+pAkreBdchnGuBokE0qGlWZDJmbGPcmkgDeWGEuJHZMg44rJ3WPmfi/xmL1ySSnsT5MbDKXznf8i58Zcr2Y99+CG1mac48kJTEq0hTY6d+HAFVBG69bYrsp8FoaqwPoeukv+qPXhWx3Pifp5MsR9H7svRSCUQN29+vPM2r9w18XUkI4KwzlE2p8WqAOWePSWbDalNZhz/yScRZLorUfdFE8sA55EDs/aVs/QDSJFTrQsevFiJ6GxU8GWebMYn2iJ6IplIHlOyAEt2+VQJwEL5u0Mn3Db6HjhJNj68sm5nTMeeAK58u2UvjaDw3GuNcgXUzOy6Hp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:36:56.4585
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a7aa173-229e-4a66-a5ef-08df550ecce3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048913.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9825

The MACB_CAPS_QBV capability flag was originally introduced to
gate TAPRIO/QBV support. However, GEM IP versions that support
QBV also implement multiple TSN clauses.

TSN support cannot be reliably detected at runtime because the
DCFG1 layout varies across GEM revisions. On newer revisions,
bit 1 is exclude_qbv and bit 24 is exclude_cbs. On older revisions,
such as GEM r1p6f4, bit 1 denotes SERDES and bit 24 is reserved
and reads as zero. Keep using the platform capability flag to
identify hardware with TSN offload support.

Rename MACB_CAPS_QBV to MACB_CAPS_TC to reflect its broader role
as a traffic-control offload capability flag that can be reused
by other TSN features. The supported TSN offloads are handled
through macb_setup_tc().

Since NETIF_F_HW_TC is set only on MACB_CAPS_TC platforms and gates
all traffic-control offloads, move its check from macb_setup_taprio()
into macb_setup_tc() so it covers every offload type dispatched from
there. No functional change for TAPRIO.

Signed-off-by: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
---
Changes in v3:
- Squash "Move TC capability and PM checks to macb_setup_tc()" (v2 patch
  2/4) into this patch; the two preparatory refactors are now a single
  commit with no functional change.
- Extend the commit message to explain why runtime detection of TSN
  support is unreliable (DCFG1 layout differs across GEM revisions).
- Dropped Reviewed-by as the patch was significantly reworked.

Changes in v2:
- No functional change; rebased on net-next.

 drivers/net/ethernet/cadence/macb.h      |  2 +-
 drivers/net/ethernet/cadence/macb_main.c | 22 +++++++++++-----------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb.h b/drivers/net/ethernet/cadence/macb.h
index f8335b9fd129..f57240a291ff 100644
--- a/drivers/net/ethernet/cadence/macb.h
+++ b/drivers/net/ethernet/cadence/macb.h
@@ -781,7 +781,7 @@
 #define MACB_CAPS_MIIONRGMII			BIT(9)
 #define MACB_CAPS_NEED_TSUCLK			BIT(10)
 #define MACB_CAPS_QUEUE_DISABLE			BIT(11)
-#define MACB_CAPS_QBV				BIT(12)
+#define MACB_CAPS_TC				BIT(12)
 #define MACB_CAPS_PCS				BIT(13)
 #define MACB_CAPS_HIGH_SPEED			BIT(14)
 #define MACB_CAPS_CLK_HW_CHG			BIT(15)
diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index b4963a632884..ffbb5c0738f8 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -979,7 +979,7 @@ static void macb_apply_enst_config(struct macb *bp)
 	size_t q;
 
 	/* Short-circuit to avoid writing to invalid register offsets */
-	if (!(bp->caps & MACB_CAPS_QBV))
+	if (!(bp->caps & MACB_CAPS_TC))
 		return;
 
 	guard(spinlock_irqsave)(&bp->lock);
@@ -5131,9 +5131,6 @@ static int macb_setup_taprio(struct net_device *netdev,
 {
 	int err = 0;
 
-	if (unlikely(!(netdev->hw_features & NETIF_F_HW_TC)))
-		return -EOPNOTSUPP;
-
 	switch (taprio->cmd) {
 	case TAPRIO_CMD_REPLACE:
 		err = macb_taprio_setup_replace(netdev, taprio);
@@ -5154,6 +5151,9 @@ static int macb_setup_tc(struct net_device *netdev, enum tc_setup_type type,
 	if (!netdev || !type_data)
 		return -EINVAL;
 
+	if (unlikely(!(netdev->hw_features & NETIF_F_HW_TC)))
+		return -EOPNOTSUPP;
+
 	switch (type) {
 	case TC_SETUP_QDISC_TAPRIO:
 		return macb_setup_taprio(netdev, type_data);
@@ -5471,8 +5471,8 @@ static int macb_init_dflt(struct platform_device *pdev)
 		netdev->hw_features |= NETIF_F_HW_CSUM | NETIF_F_RXCSUM;
 	if (bp->caps & MACB_CAPS_SG_DISABLED)
 		netdev->hw_features &= ~NETIF_F_SG;
-	/* Enable HW_TC if hardware supports QBV */
-	if (bp->caps & MACB_CAPS_QBV)
+	/* Enable TC offload for TSN-capable hardware */
+	if (bp->caps & MACB_CAPS_TC)
 		netdev->hw_features |= NETIF_F_HW_TC;
 
 	netdev->features = netdev->hw_features;
@@ -6329,7 +6329,7 @@ static const struct macb_config mpfs_config = {
 		MACB_CAPS_JUMBO |
 		MACB_CAPS_GEM_HAS_PTP |
 		MACB_CAPS_USRIO_HAS_TSUCLK_SOURCE |
-		MACB_CAPS_QUEUE_DISABLE | MACB_CAPS_QBV,
+		MACB_CAPS_QUEUE_DISABLE | MACB_CAPS_TC,
 	.dma_burst_length = 16,
 	.init = init_reset_optional,
 	.usrio = &mpfs_usrio,
@@ -6361,13 +6361,13 @@ static const struct macb_config sama7g5_emac_config = {
 };
 
 static const struct macb_config sam9x7_config = {
-	.caps = MACB_SAMA7G5_CAPS | MACB_CAPS_QBV,
+	.caps = MACB_SAMA7G5_CAPS | MACB_CAPS_TC,
 	.dma_burst_length = 16,
 	.usrio = &sama7g5_gem_usrio,
 };
 
 static const struct macb_config sama7d65_config = {
-	.caps = MACB_SAMA7G5_CAPS | MACB_CAPS_QBV,
+	.caps = MACB_SAMA7G5_CAPS | MACB_CAPS_TC,
 	.dma_burst_length = 16,
 	.usrio = &sama7g5_gem_usrio,
 };
@@ -6376,7 +6376,7 @@ static const struct macb_config versal_config = {
 	.caps = MACB_CAPS_GIGABIT_MODE_AVAILABLE | MACB_CAPS_JUMBO |
 		MACB_CAPS_GEM_HAS_PTP | MACB_CAPS_BD_RD_PREFETCH |
 		MACB_CAPS_NEED_TSUCLK | MACB_CAPS_QUEUE_DISABLE |
-		MACB_CAPS_QBV | MACB_CAPS_TXQSEGALLOC |
+		MACB_CAPS_TC | MACB_CAPS_TXQSEGALLOC |
 		MACB_CAPS_USRIO_HAS_MII,
 	.dma_burst_length = 16,
 	.init = init_reset_optional,
@@ -6387,7 +6387,7 @@ static const struct macb_config versal_config = {
 static const struct macb_config eyeq5_config = {
 	.caps = MACB_CAPS_GIGABIT_MODE_AVAILABLE | MACB_CAPS_JUMBO |
 		MACB_CAPS_GEM_HAS_PTP | MACB_CAPS_QUEUE_DISABLE |
-		MACB_CAPS_NO_LSO | MACB_CAPS_EEE | MACB_CAPS_QBV |
+		MACB_CAPS_NO_LSO | MACB_CAPS_EEE | MACB_CAPS_TC |
 		MACB_CAPS_TXQSEGALLOC,
 	.dma_burst_length = 16,
 	.init = eyeq5_init,
-- 
2.43.0

