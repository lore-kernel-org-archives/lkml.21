Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722636;
	b=VNdPpRjTnzv8zoaHcgMJTuxkI9D0uSEZbPuypqRLv7A2NzZGRy8AnAzJwoPCbvLrMcAm
	 vr93JTwqXqiPpqm8dOoZ/H1SlRVzo86f44wU6e3jFySKJuFEV+Hg3WYp9NWsYN6VziHYi
	 rWdxzEKHi6M60s4u+hQvXNLd9g9PV4iGaswK+s6ac40GzZPYTTRn3nK7W6z8DvYixToqh
	 JEdEdDsMbuucWiTd+nVL3lzmJtK4BoIINQhaSISs+/SanpP/jFtfmj2zCl+mQ22z2tVA4
	 ws8hDvVA0gDTlruhJU/kMrpv8iisvzAlxR0+9ioySWFzjLq+qDwaWCXkFFrYYncFYwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722636;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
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
	bh=DVvcjtaIHy9aTIp6HiKS1T2E5x6R+aOz71h46TDhWnY=;
	b=ig7VMlXDqAXigQ4b+KAEjYzwgJv56Ql23TPI8kLypwJegAOa9dWHqDdAqISQcRJd8iML
	 0mrvP1ByIvwxyXNhuAtw8izb+dRihVksz6WsC9HSPlRpB/lzIAb+aF4Cr9NtAzcryIXYB
	 r/JfGygcdVMqoWgWFu+fNzgWusho5PCxn1te5DuRVr8eMnI8afZlnriWhaTUPf1FE4DTw
	 68cGuNkjqDzNscs97fzPvlEjr5T7uCiDxtlCRxtavPO2f/8pUkLgzsHlaacdHJo3Wt55R
	 HTYofikRcIZkq+oRLkqIieGE5nW1VJ/Y4ud3GSZn2u2al6ZZpGU8cM9wNA9yESE2Cww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w9dDBBSc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.61
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011061.outbound.protection.outlook.com [52.101.57.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FB4606A32F;
	Tue,  8 Dec 2026 09:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=w9dDBBSc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E5eZ+amUOzyx1dzir8s4D1E0CpKwn+u+1iwFQJwKBL9p1aPm7mLAET9TFx8hygvMQdGVp7xOlUtIvRPTDBHZmGfmroj7fpf6bN1jzc5BdeU8ykomWotGDyoNx0PlptYZlCcRl3XzMLEhSrrKqxiaFDCNSd4AQAa+jbPbFCleSzM5NUBw2Z4jB7mSHE+Ni+pOiuBgeqK6vuErDsdtIqvpXI+tKGoBYuJb4C9PuTGeXmi0K08iWATMXXWvbMm3QqsoMfPlNzJvIiLFlALsVDyAKpO39r1W8hCsyutSrArkB7AN54XTdCAcyC3fqPCEbSArwHmRT6+QzAjc8SzaYjhXhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DVvcjtaIHy9aTIp6HiKS1T2E5x6R+aOz71h46TDhWnY=;
 b=aeXD7kjeRebKgBZUaS6S3Ye/2aKDYvKelviZzhm8WHT/H85tq6A6HhcafBUPFOYb46kvm5Je0KBygdVkgsAJ4sGzgKvDg1nAqBwt7Mgfbuyu8qw13lBteHKzbaYN8Y8BsAAGBoysKMHvliB718WCb6dG9r+j9cEEK2Mt/+FO2KYyZqq3fxDG6AHn92f1p++EwC2tnMmwtPXaCzbO13loIHCsDgDl2nrG3zVMfh+L3UvHwTMQwtoxr9D4wbGgxWv0fj5ENiUZq6rf4URYu5tJoadmKrnWOh2+fYOv+h1m2EE0/VnKxFUnTPTBfdZa041OT9Rx4bOIqmpcThQttXxBzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DVvcjtaIHy9aTIp6HiKS1T2E5x6R+aOz71h46TDhWnY=;
 b=w9dDBBScn47Zuitm01CtOvOpw8PKpiRJu6MTTfuI7xMRe1UujbSRLVAHfrR8IMCqcKkwNuebMHpyxyYEKLWgXGOEWnvGId53Acs2jIm2/FDMqbOijIpcrTsi21EIpBqdbYcYODaN8ivJY6jxQ5OgoXjyEtYifLaL47HQAhEv8NM=
Received: from CY8PR11CA0005.namprd11.prod.outlook.com (2603:10b6:930:48::18)
 by PH0PR12MB5608.namprd12.prod.outlook.com (2603:10b6:510:143::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:37:06 +0000
Received: from PH2PEPF00048916.namprd05.prod.outlook.com
 (2603:10b6:930:48:cafe::7f) by CY8PR11CA0005.outlook.office365.com
 (2603:10b6:930:48::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:37:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH2PEPF00048916.mail.protection.outlook.com (10.167.243.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:37:04 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:36:59 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:36:56 -0600
From: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
To: <theo.lebrun@bootlin.com>, <conor.dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <vineeth.karumanchi@amd.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>
Subject: [PATCH net-next v3 3/3] net: macb: Add TSN CBS TC offload support
Date: Tue, 8 Dec 2026 15:06:34 +0530
Message-ID: <20261208093646.2652922-4-vineeth.karumanchi@amd.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048916:EE_|PH0PR12MB5608:EE_
X-MS-Office365-Filtering-Correlation-Id: 07eb33bb-9ee4-4310-1c98-08df550ed1a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	2k7chAx1BHCvRyP6dwoqg9YJR0Eld6rfQ0sdHhU2Mqkv2LZbVOgKpPOXD2oVbph+qMCSXLvIsgL29suZO0lpYkw/jLb2iSFT7HU3Dsxi+OMhJbVh+hHKCD9Ne9rqEqVTGCbla0jAn8KNthk1b4z1K8ZIvtceAC3OcCLL3lHABHDKoi/tevu+n2060uBmtPEUth9uwNf313FI17FfjlRb5ceILNiapY3WCEqt4J7LHIeFIWd55Y9Tslrht2Ar3z648AeenwxNdtW7OJM/v68Qyj8SNZuelA4Rj+J99tLclR8O+uxwT3L08uLvvR2FTYsFa4vP1SnjTCXI4GoYHq+/6hfUtdAlKZ7nlWZUBreeYjGmeepaA/llccxTF88qwPFoHn83csb4J+2nALjvwCAxV31/HXxT6AlCwxhEPMypj7b3W8V0xo+2vimci5BY/tJeU0I/xcYi1lpZNe2KX9CYShgOu4f4yvRBJzoOZUpS8KIS+8lgWvy6H7opTZ968Cjy6bHD3i7hgy3YnpcJ6J/kmegASZc44w9gYIlUaueJITCLv8nhn6WtWkI3d5b7J8jKKOGt4LvJHUjsCR1Q4MtdvRR2+jhmlqCBGM6B8VQP29Vo5ElFviNPFPVDQm+WESv12H71/z4AFjHQdbIrAAXMlQcimRMiA8Mffo0zo7RIlomS6fcqxpkJAG8CyFWvZmap/JxaHoxB5cbYLlQieStKlg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0DDZ/qIqHDVcZbZY8OSdZzr33TjC57/Adw4xvg8AFQ/vti2N0r9VgAjUb7Ykuu5iAkDAfiVkXN9QrV1BFNigzWQWeufJ3ZOUS88NYle+rjyFIfxHH3LDQ+Q+v1D1U6FD15URT2TxB+WxaCh0kvraRcL1T5YSqLzlxR2p7Ts7/ctEtoaO2U45X/7tOmXsvI7a21mlUoakFBqDbhzPOc8PvNKHsacLGYhyadKw9mIMLLSnKOxmZ6G6ehBxR02mfJK8cj9MtAZ6xy+p7Rw2piKiTc+GiJ6L4NWwSlUNEu2R4d80IpHtfWq8YqnabiGeo0jEOcZtwRXSlPsvwGPJvD3S7C+CNRVOj8cKC2IGf+Q0LkRKSRF4rDsxMxNzd/ZivfPstApx00X33m4idp4qSn0qCcH9fDf31GH9XK9OjQsfNGqQox9RXx5nFSaW+WYAxJAH
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:37:04.4257
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 07eb33bb-9ee4-4310-1c98-08df550ed1a6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048916.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB5608

Add Credit-Based Shaper (CBS/IEEE 802.1Qav) TC offload support for
time-sensitive networking on GEM hardware. CBS is restricted to the two
highest-priority active queues: Queue A (configured_num_queues - 1) and
Queue B (configured_num_queues - 2), matching hardware capability.
Require at least two enabled queues and reject unsupported queue indices
on enable. Keep queue indices as int to avoid truncation.

Validate that idleslope is positive and does not exceed the link
speed, preventing negative values from bypassing the bounds check
due to signed-to-unsigned promotion.

The idle slope register value is computed differently based on hardware
variant:

  High-speed GEM: scale idleslope linearly to the full 32-bit register
  range relative to link speed.

  Standard MACB: convert the kbps idleslope into the register's native
  unit, which depends on the interface width:
    - 1G (8-bit GMII):    bytes/sec,   scale kbps by 1000/8 (125)
    - 10/100M (4-bit MII): nibbles/sec, scale kbps by 1000/4 (250)

As the register value depends on the link speed, follow the TAPRIO/ENST
implementation: reject enabling CBS while the link is down, compute the
idleslope register values for the link speed cached in bp->speed_mbps,
and cache them in bp->cbs together with that speed and the enabled
queues. macb_apply_cbs_config() programs the cached config, and is also
called on every link-up after the ENST config. If the link speed
changed, the whole cached config is dropped with a warning and CBS stays
disabled until it is reconfigured, so that the cache never mixes values
computed for different speeds. Disabling CBS is always accepted, as the
qdisc is removed regardless, and a disable request for a queue without
offloaded CBS is a no-op; the hardware is only touched while the link is
up. bp->cbs.qdisc_mask tracks the installed cbs qdiscs and is kept when
a link speed change drops the cached config, so that macb_set_channels()
keeps refusing to change the channel count while a cbs qdisc is
installed.

Serialize against the phylink link callbacks, TAPRIO and
macb_set_channels() using the existing bp->mac_cfg_lock mutex, which
also protects bp->configured_num_queues used to map the TX queue to a
hardware CBS queue. Register accesses are done under bp->lock.

As queues A and B are relative to the number of active queues, refuse
to change the channel count with -EBUSY while CBS is configured, as is
done for TAPRIO.

Only idleslope is programmed. Warn on each accepted CBS configuration
that hicredit, locredit and sendslope are not configurable and are
ignored by the driver.

Signed-off-by: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
---
Changes in v3:
- Rework the CBS implementation entirely:
  - Replace macb_cbs_add()/macb_cbs_destroy() and macb_cbs_get_queue_params()
    with a cached-config design modelled after TAPRIO/ENST. Add struct
    macb_cbs (idleslope[], speed_mbps, queue_mask, qdisc_mask) to struct
    macb to hold the cached state.
  - Add macb_apply_cbs_config() to program the hardware from the cache;
    call it on every link-up (after ENST) so CBS survives link bounces.
  - Add macb_cbs_queue() to map a TX queue to its hardware CBS queue
    relative to configured_num_queues (from Théo's set_channels() series)
    instead of the fixed bp->num_queues.
  - Serialize CBS setup against phylink callbacks, TAPRIO and
    macb_set_channels() under bp->mac_cfg_lock (mutex); do register
    accesses under bp->lock (spinlock).
  - Use bp->speed_mbps cached by phylink instead of calling
    phylink_ethtool_ksettings_get() at setup time.
  - Reject enabling CBS while the link is down instead of silently
    caching an invalid speed.
  - Drop the cached config (idleslope[], speed_mbps, queue_mask) on
    link speed change with a warning, keeping qdisc_mask so that
    macb_set_channels() stays blocked while a CBS qdisc is installed.
  - Restructure macb_setup_cbs() to handle the disable path first
    (always accepted; no-op if no CBS was offloaded on the queue).
  - Reject macb_set_channels() with -EBUSY while bp->cbs.qdisc_mask
    is set, as is done for TAPRIO.
  - Add qdisc_mask to struct macb_cbs to track installed CBS qdiscs
    separately from the hardware-programmed queue_mask.

Changes in v2:
- macb_cbs_get_queue_params() now returns the idleslope register offset
  instead of a bool flag; idleslope is programmed via
  bp->macb_reg_writel(), dropping the per-queue if/else.
- Expanded the idleslope kbps-to-hardware-unit conversion comment.
- Zero-initialize kset in macb_cbs_add() so an unpopulated link speed
  reads as 0 and is rejected.

 drivers/net/ethernet/cadence/macb.h      |  38 +++++
 drivers/net/ethernet/cadence/macb_main.c | 192 ++++++++++++++++++++++-
 2 files changed, 229 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/cadence/macb.h b/drivers/net/ethernet/cadence/macb.h
index f57240a291ff..738e0e3c2137 100644
--- a/drivers/net/ethernet/cadence/macb.h
+++ b/drivers/net/ethernet/cadence/macb.h
@@ -184,6 +184,9 @@
 #define GEM_DCFG8		0x029C /* Design Config 8 */
 #define GEM_DCFG10		0x02A4 /* Design Config 10 */
 #define GEM_DCFG12		0x02AC /* Design Config 12 */
+#define GEM_CBS_CONTROL		0x04BC /* CBS Control Register */
+#define GEM_CBS_IDLESLOPE_Q_A	0x04C0 /* CBS IdleSlope Queue A */
+#define GEM_CBS_IDLESLOPE_Q_B	0x04C4 /* CBS IdleSlope Queue B */
 #define GEM_ENST_CONTROL	0x0880 /* ENST control register */
 #define GEM_USX_CONTROL		0x0A80 /* High speed PCS control register */
 #define GEM_USX_STATUS		0x0A88 /* High speed PCS status register */
@@ -228,6 +231,12 @@
 #define GEM_ENST_ON_TIME(hw_q)		(0x0820 + ((hw_q) << 2))
 #define GEM_ENST_OFF_TIME(hw_q)		(0x0840 + ((hw_q) << 2))
 
+/* Bitfields in CBS_CONTROL */
+#define GEM_CBS_ENABLE_QUEUE_A_OFFSET	0
+#define GEM_CBS_ENABLE_QUEUE_A_SIZE	1
+#define GEM_CBS_ENABLE_QUEUE_B_OFFSET	1
+#define GEM_CBS_ENABLE_QUEUE_B_SIZE	1
+
 /* Bitfields in ENST_CONTROL */
 #define GEM_ENST_DISABLE_QUEUE_OFFSET	16
 
@@ -1370,6 +1379,34 @@ struct macb_enst {
 	u32				queue_mask;
 };
 
+/* Hardware CBS queues: A is the highest priority TX queue, B the next one */
+enum macb_cbs_queue {
+	MACB_CBS_QUEUE_A,
+	MACB_CBS_QUEUE_B,
+	MACB_CBS_NUM_QUEUES,
+};
+
+#define MACB_CBS_ALL_QUEUES	(BIT(MACB_CBS_QUEUE_A) | BIT(MACB_CBS_QUEUE_B))
+
+/**
+ * struct macb_cbs - Cached Credit-Based Shaper configuration
+ * @idleslope:  per hardware CBS queue idleslope register value
+ *              (zeroed for queues without CBS)
+ * @speed_mbps: link speed the idleslopes were computed for, 0 if no CBS
+ * @queue_mask: hardware CBS queues enabled, 0 if no CBS
+ * @qdisc_mask: hardware CBS queues with an offloaded cbs qdisc installed
+ *
+ * The idleslope register values depend on the link speed. When the link
+ * speed changes, @idleslope, @speed_mbps and @queue_mask are dropped but
+ * @qdisc_mask is kept, as the cbs qdiscs stay installed until destroyed.
+ */
+struct macb_cbs {
+	u32				idleslope[MACB_CBS_NUM_QUEUES];
+	u32				speed_mbps;
+	u32				queue_mask;
+	u32				qdisc_mask;
+};
+
 struct macb {
 	void __iomem		*regs;
 	bool			native_io;
@@ -1481,6 +1518,7 @@ struct macb {
 	const struct macb_usrio_config *usrio;
 
 	struct macb_enst enst;
+	struct macb_cbs cbs;
 };
 
 #ifdef CONFIG_MACB_USE_HWSTAMP
diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 35b2a4b8f7df..7a9ffa0612ab 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -99,6 +99,10 @@ struct sifive_fu540_macb_mgmt {
 
 #define MACB_MDIO_TIMEOUT	1000000 /* in usecs */
 
+/* CBS port transmit rate factors: 1000/interface_width */
+#define MACB_CBS_PORT_RATE_1G		125	/* 1000/8 for GMII (8-bit) */
+#define MACB_CBS_PORT_RATE_10_100M	250	/* 1000/4 for MII (4-bit) */
+
 /* DMA buffer descriptor might be different size
  * depends on hardware configuration:
  *
@@ -1021,6 +1025,84 @@ static void macb_apply_enst_config(struct macb *bp)
 		gem_writel(bp, ENST_CONTROL, bp->enst.queue_mask);
 }
 
+/* Enable bit in CBS_CONTROL and idleslope register of a hardware CBS queue */
+static const struct {
+	u32 enable;
+	u32 idleslope;
+} macb_cbs_regs[MACB_CBS_NUM_QUEUES] = {
+	[MACB_CBS_QUEUE_A] = { GEM_BIT(CBS_ENABLE_QUEUE_A), GEM_CBS_IDLESLOPE_Q_A },
+	[MACB_CBS_QUEUE_B] = { GEM_BIT(CBS_ENABLE_QUEUE_B), GEM_CBS_IDLESLOPE_Q_B },
+};
+
+/* Convert an idleslope in kbps to the units the hardware register expects
+ * at the current link speed:
+ * - High-speed GEM: fraction of port bandwidth, scaled to the full 32-bit
+ *   register range
+ * - Standard MACB: the register counts bytes/sec in 1G (8-bit GMII) mode and
+ *   nibbles/sec in 10/100 (4-bit MII) mode, so scale kbps by 1000/8 (125) or
+ *   1000/4 (250) respectively
+ */
+static u32 macb_cbs_idleslope_to_hw(struct macb *bp, u32 idleslope)
+{
+	u32 speed = bp->speed_mbps;
+
+	if (bp->caps & MACB_CAPS_HIGH_SPEED)
+		return DIV_ROUND_UP_ULL((u64)idleslope * U32_MAX, speed * 1000);
+
+	return idleslope * (speed >= SPEED_1000 ? MACB_CBS_PORT_RATE_1G :
+			    MACB_CBS_PORT_RATE_10_100M);
+}
+
+/* Program the hardware CBS queues in @cbs_queues from the cached bp->cbs
+ * config. Queues outside @cbs_queues are left untouched.
+ */
+static void macb_apply_cbs_config(struct macb *bp, unsigned long cbs_queues)
+{
+	u32 disable = 0, enable = 0;
+	unsigned int i;
+	u32 ctrl;
+
+	lockdep_assert_held(&bp->mac_cfg_lock);
+
+	/* Short-circuit to avoid writing to invalid register offsets */
+	if (!(bp->caps & MACB_CAPS_TC))
+		return;
+
+	/* The cached config is only valid for a given link speed.
+	 * At other speeds, drop the whole config and keep CBS disabled.
+	 */
+	if (bp->cbs.speed_mbps && bp->speed_mbps != bp->cbs.speed_mbps) {
+		netdev_warn(bp->netdev,
+			    "CBS dropped because link speed changed, reconfigure it\n");
+		memset(bp->cbs.idleslope, 0, sizeof(bp->cbs.idleslope));
+		bp->cbs.speed_mbps = 0;
+		bp->cbs.queue_mask = 0;
+	}
+
+	for_each_set_bit(i, &cbs_queues, MACB_CBS_NUM_QUEUES) {
+		disable |= macb_cbs_regs[i].enable;
+		if (bp->cbs.queue_mask & BIT(i))
+			enable |= macb_cbs_regs[i].enable;
+	}
+
+	guard(spinlock_irqsave)(&bp->lock);
+
+	/* Disable CBS for the selected queues.
+	 * Reconfiguring idleslope must be done with CBS disabled.
+	 */
+	ctrl = gem_readl(bp, CBS_CONTROL) & ~disable;
+	gem_writel(bp, CBS_CONTROL, ctrl);
+
+	/* The idleslope is zero if the queue has CBS disabled */
+	for_each_set_bit(i, &cbs_queues, MACB_CBS_NUM_QUEUES)
+		bp->macb_reg_writel(bp, macb_cbs_regs[i].idleslope,
+				    bp->cbs.idleslope[i]);
+
+	/* Enable CBS for all configured queues in one write */
+	if (enable)
+		gem_writel(bp, CBS_CONTROL, ctrl | enable);
+}
+
 static void macb_mac_link_up(struct phylink_config *config,
 			     struct phy_device *phydev,
 			     unsigned int mode, phy_interface_t interface,
@@ -1077,6 +1159,7 @@ static void macb_mac_link_up(struct phylink_config *config,
 	spin_unlock_irqrestore(&bp->lock, flags);
 
 	macb_apply_enst_config(bp);
+	macb_apply_cbs_config(bp, MACB_CBS_ALL_QUEUES);
 
 	if (!(bp->caps & MACB_CAPS_MACB_IS_EMAC)) {
 		macb_set_tx_clk(bp, speed);
@@ -4769,7 +4852,7 @@ static int macb_set_channels(struct net_device *netdev,
 	if (num_queues == bp->configured_num_queues)
 		return 0;
 
-	/* Protects access to bp->enst and the context swap operation. */
+	/* Protects access to bp->enst, bp->cbs and the context swap operation. */
 	guard(mutex)(&bp->mac_cfg_lock);
 
 	/* If we allow disabling a queue which has TAPRIO active, we'll keep a
@@ -4781,6 +4864,14 @@ static int macb_set_channels(struct net_device *netdev,
 		return -EBUSY;
 	}
 
+	/* CBS queues A and B are the two highest active queues. Changing the
+	 * number of queues would move the shaping onto other queues.
+	 */
+	if (bp->cbs.qdisc_mask) {
+		netdev_err(bp->netdev, "CBS configured on top 2 queues; destroy the qdisc before changing channels\n");
+		return -EBUSY;
+	}
+
 	if (running) {
 		new_ctx = macb_context_alloc(bp, num_queues, netdev->mtu,
 					     bp->configured_rx_ring_size,
@@ -5145,6 +5236,103 @@ static int macb_setup_taprio(struct net_device *netdev,
 	return err;
 }
 
+/* Map a TX queue to its hardware CBS queue. CBS is only available on the two
+ * highest priority active queues: Queue A (configured_num_queues - 1) and
+ * Queue B (configured_num_queues - 2).
+ */
+static int macb_cbs_queue(struct macb *bp, int queue)
+{
+	int num_queues = bp->configured_num_queues;
+
+	lockdep_assert_held(&bp->mac_cfg_lock);
+
+	if (queue < 0 || queue >= num_queues)
+		return -EINVAL;
+	if (queue == num_queues - 1)
+		return MACB_CBS_QUEUE_A;
+	if (queue == num_queues - 2)
+		return MACB_CBS_QUEUE_B;
+
+	return -EINVAL;
+}
+
+static int macb_setup_cbs(struct net_device *netdev,
+			  struct tc_cbs_qopt_offload *qopt)
+{
+	struct macb *bp = netdev_priv(netdev);
+	int cbs_queue;
+
+	if (qopt->enable && qopt->idleslope <= 0) {
+		netdev_err(netdev, "CBS: idleslope must be positive\n");
+		return -EINVAL;
+	}
+
+	/* Protects bp->cbs, bp->configured_num_queues and the link state. */
+	guard(mutex)(&bp->mac_cfg_lock);
+
+	cbs_queue = macb_cbs_queue(bp, qopt->queue);
+
+	if (!qopt->enable) {
+		/* Always accepted, as the qdisc is removed regardless. The
+		 * queue still maps to the hardware CBS queue it was enabled
+		 * on: macb_set_channels() is refused while bp->cbs.qdisc_mask
+		 * is set. Nothing to do if no CBS was offloaded on it.
+		 */
+		if (cbs_queue < 0 || !(bp->cbs.qdisc_mask & BIT(cbs_queue)))
+			return 0;
+
+		bp->cbs.qdisc_mask &= ~BIT(cbs_queue);
+		bp->cbs.idleslope[cbs_queue] = 0;
+		bp->cbs.queue_mask &= ~BIT(cbs_queue);
+		if (!bp->cbs.queue_mask)
+			bp->cbs.speed_mbps = 0;
+
+		/* Reprogram only the queue being configured */
+		if (bp->link_up)
+			macb_apply_cbs_config(bp, BIT(cbs_queue));
+
+		return 0;
+	}
+
+	if (bp->configured_num_queues < 2) {
+		netdev_err(netdev, "CBS: At least 2 enabled queues are required\n");
+		return -EOPNOTSUPP;
+	}
+
+	if (cbs_queue < 0) {
+		netdev_err(netdev, "CBS: Queue %d not eligible (only top 2 enabled queues support CBS)\n",
+			   qopt->queue);
+		return -EINVAL;
+	}
+
+	if (unlikely(!bp->speed_mbps)) {
+		netdev_err(netdev, "CBS: Invalid speed, link-down?\n");
+		return -EINVAL;
+	}
+
+	if ((u32)qopt->idleslope > bp->speed_mbps * 1000) {
+		netdev_err(netdev, "CBS: idleslope %d exceeds link rate %u kbps\n",
+			   qopt->idleslope, bp->speed_mbps * 1000);
+		return -EINVAL;
+	}
+
+	bp->cbs.idleslope[cbs_queue] =
+		macb_cbs_idleslope_to_hw(bp, qopt->idleslope);
+	bp->cbs.queue_mask |= BIT(cbs_queue);
+	bp->cbs.qdisc_mask |= BIT(cbs_queue);
+	bp->cbs.speed_mbps = bp->speed_mbps;
+
+	/* Reprogram only the queue being configured */
+	macb_apply_cbs_config(bp, BIT(cbs_queue));
+
+	netdev_warn(netdev,
+		    "CBS: hicredit, locredit and sendslope are not configurable; only idleslope is programmed\n");
+	netdev_dbg(netdev, "CBS: Queue %d idleslope %d kbps\n",
+		   qopt->queue, qopt->idleslope);
+
+	return 0;
+}
+
 static bool
 macb_is_tc_to_queue_priority_ordered(const struct tc_mqprio_qopt *qopt)
 {
@@ -5270,6 +5458,8 @@ static int macb_setup_tc(struct net_device *netdev, enum tc_setup_type type,
 		return macb_tc_query_caps(netdev, type_data);
 	case TC_SETUP_QDISC_MQPRIO:
 		return macb_setup_mqprio(netdev, type_data);
+	case TC_SETUP_QDISC_CBS:
+		return macb_setup_cbs(netdev, type_data);
 	case TC_SETUP_QDISC_TAPRIO:
 		return macb_setup_taprio(netdev, type_data);
 	default:
-- 
2.43.0

