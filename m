Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667514;
	b=FPP73ES0PXv3txjYjbRqbOXDZUnDhZ3NSLu560niKnLkQolkSziDXaBwfCI+smIDpTEI
	 htoWP358JyXMpcAu17ooMXZGPTfoK79tDupFFffXIQxIPDiZ25iHBlaAE1j7/8LY6ZfWb
	 i/c3uXcI7wozX4qPrQFOqyL0uWya+fmBBm7LNTk6RE+aIYQqVEyx53SxVE4ywpXoE/sxi
	 umEJp1KmBEfcmYrZBICkB4EGw/qnLJDbB3Y18JLSPfV7sog5DJDrIhHcEXyG4dA9f8bpE
	 OxSbKebbbo64uHhzdLuxjrBRLrsRrbAI3lBApha9mCFyzkxngOv2qAacsOPcjdOaFMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667514;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=kluli6mCaNSpFYEa148aKn9MAZNbkt59groldMl/fxg=;
	b=JQlmIfMT8DtJPkMt5S5CPfmbV5tfDAKoxUafXjnsvd+7LWOKCLa3/8MxW7pfxqa0Dh4d
	 48dfRqZh8k7Ysi/rL38V8C39fSl5z3sFJ8ME1Hic6m2BrjqeqKPDQOSuRRfKJHLVcfGFS
	 gkiohFNWbZUlvCLFMBiTKF5OEMrJTQ032wcaKQoLoHu51DyfQ1X5Tv0p2aW++zbDrG5pV
	 0hVXFk0l9LqRPSDYmDjtEYdS2Z/IhcxKAsuZ+fK1mifDJR2A/7mi90dtdzA2lUVvG3Pmp
	 dFo+RvQfcwWbNvXOljO6Nh4URFpuT4WOUmPUlMFRL4nQ1UCAHyvDGW9ISSBNNsd105A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qFv44MPe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.4
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010004.outbound.protection.outlook.com [52.101.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF80606A6B9;
	Mon,  7 Dec 2026 18:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF80606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qFv44MPe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V191LSCet/0KkABnSzmeSA2QNQJfZIJUlFD/mUoqPEEITsnZyx25sVEHaWFFOAN/xOCdZiKpBklw7tx5jQ2PtqNsiUjpgdNKjx6QDKC6BehZadi3zIgxGFrTvmelZYR51Ltsw7js0TS19g33hKrK+b8MlIjCpv/wFNImMSPwphgm7JYgexXwR4URhi+DynBC7W+scyBthM9gkIO+Ag+Bz/3iTZfUZEXTEotZCIHkF8EhGuJJY7J8a3o++0tbsDPNK4HZgXRRHsHNYRRUBwH65n0XQd3oODXAQaP2YFEpl1e1sD70AfTo+0pXK98ByQen77jmjGwHIEuza4P3WrZXvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kluli6mCaNSpFYEa148aKn9MAZNbkt59groldMl/fxg=;
 b=j6/fIK/JZZDpXT1n75YW4zl3Jh66kZqeEBFIqQF55HGP+ohLhfLq/ukEpDjY8Fkyi/ekCk2O2WeN4d0LBJLIODlAqEdIwCrE7nR9g23lumfTBP+twviZEetL71SKem6nofVM0ZZteenmwk/18csOI0pH2aBcwmmbxL7VYrG67E7TpXZqr27QnED39lIv0Fnv1AZeVxNp+dYfb+8oVokq+ljfoKWefIs385fOMdBRADZJpfMQMeCb4Y5Z724qzE/MciNe0iEB8aaaEo/oK64k9ore5iIpLK57WPN385THb4bqIu7moblvD+hWcc/9x2roKxiy9NjfJsmG/8/lqyAFFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kluli6mCaNSpFYEa148aKn9MAZNbkt59groldMl/fxg=;
 b=qFv44MPeF40AIpxJX3FGRwJ8U1SMjMCG3n8kO0Ll0gL+rk6OK35Dn6YFvc6FfceNVrYSjYeWu0cGsaFKjJb4+32/58yvRfY7y8W27IFNlL+mOt/h5Y4xhBMDeo9rNjXkMwIXXuHZ1IvzWvukR5DqR8alaDeK1qq+ar8E8lktt8s=
Received: from CH0PR03CA0290.namprd03.prod.outlook.com (2603:10b6:610:e6::25)
 by DS3PR12MB637004.namprd12.prod.outlook.com (2603:10b6:8:43f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 7 Dec
 2026 18:18:22 +0000
Received: from BN3PEPF0000B36F.namprd21.prod.outlook.com
 (2603:10b6:610:e6:cafe::1d) by CH0PR03CA0290.outlook.office365.com
 (2603:10b6:610:e6::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 18:18:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN3PEPF0000B36F.mail.protection.outlook.com (10.167.243.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Mon, 7 Dec 2026 18:18:21 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:20 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 12:18:19 -0600
Received: from xhdsneeli40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 7 Dec 2026 12:18:14 -0600
From: Srinivas Neeli <srinivas.neeli@amd.com>
Date: Mon, 7 Dec 2026 23:47:38 +0530
Subject: [RFC PATCH net-next 4/4] net: xilinx: tsn: add TSS stream
 configuration handling
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-4-a984b1f35bbf@amd.com>
References: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-0-a984b1f35bbf@amd.com>
In-Reply-To: <20261207-tss_hwonly_vlan_prio_rfc_child-v1-0-a984b1f35bbf@amd.com>
To: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jamal Hadi Salim
	<jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, Nagadheeraj Rottela
	<nagadheeraj.rottela@amd.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, Michal Simek <michal.simek@amd.com>,
	<neelisrinivas18@gmail.com>
CC: <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	Srinivas Neeli <srinivas.neeli@amd.com>, <git@amd.com>
X-Mailer: b4 0.16.0
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF0000B36F:EE_|DS3PR12MB637004:EE_
X-MS-Office365-Filtering-Correlation-Id: 636ec6f3-fae4-4bf4-751d-08df548e7a18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|7416014|22082099003|18002099003|921020|56012099006|261026140227099003|261022115727099003|261026121527099003|261102123227099003|261026130827099003|261022075727099003|261021135927099003|261021123027099003|261022105027099003|261021130227099003|261021121427099003|261026135527099003|261021133027099003|261022113327099003|261028144727099003|10067099003|261009221227099003|261009223327099003|261009221727099003|261009220027099003|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	5xEbtH2woLxCyYsIberaWG9pUfpykH+ttyQ/mGsgX2nBD5IYi1LYT7ja75jXFsf/muGXYcHeR/qUrRd5e01U5uW6FfRxhy4E9lsT8/w5dm+MVid5/gk31GKy3YJO+mHv/trh9vO8eIdkbyJ3m/Sd0tDrrhnbKIz/avkHG0+2Z3iVLJ8y/w29ZRCVo+nEcfQ6SM9FAEDzGw4AT8I2t8yc8Jt3Cs5tqUFyXpV3m/ZUIKk/wBfhek/B8ZNnJWpJvJY8UXxYaCD6YAqp5I1jA6Y+yIlQ1e/HTia33mPuaEN9tpzyhgkYT/Naf97z3Fr5maFgPBL9eEja6kh973QmVuXqTGUe1RpYQgWS9jqHl3Sm5VptP1NZPcZieXiQrF+NA2Bh+9gPZ6V01158ZGLkP/Te6sJAyfqRYAknrIVeMQqLZ4ZanKCZRK3Jcil55duPJQV8DKUVt0h6kx8H446qz2b16bpgzOJ/IgYl5U555OnKsYCGEPhXgkqB5HuGdE3R+5YeX/GiQq8OLRn0n2Ewgo7cy0uuKxKR5HHNKGhNnT2tdJgP9NC3Y+CwAqM4htnFJG1Tb7de7M2sl8aIe/E+cayXfmKuFH77zfG+IbrRDwZobbB2FrnYvZ4NLRIGHXAqRSdpvPVw44cCaWlZDhogon7YMqf6HbdBYNqnfI4EVhVkp1K7eBSshYUwjN7P7J6Z8GZwpV6oFRklOeT0pMESsdIObAuGe9iJ9RbGGH4mAjeewyECXlR2A4G4azRJrQTAC83C
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(7416014)(22082099003)(18002099003)(921020)(56012099006)(261026140227099003)(261022115727099003)(261026121527099003)(261102123227099003)(261026130827099003)(261022075727099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021130227099003)(261021121427099003)(261026135527099003)(261021133027099003)(261022113327099003)(261028144727099003)(10067099003)(261009221227099003)(261009223327099003)(261009221727099003)(261009220027099003)(11063799006)(6133799003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4gWtrv8dhQ7EV74XS90UqL5FT5Zf0O/n/MwJ5GTagoOAAjcyMD0b6zyQY3hpvmdQWO2Pza7xfPbdafDceq5eqCR6eyHy3tO6ddcfEHrnzKkaccOx2s1QFdKHrwM7SQ1A9Nsjnf8/aNNeDPysUJHQB45olBeYplpLnBvFyWQ2gmV8dI3ra3vn2xcuXFVJtQl7vunnU6rNX5YzYgvmP6ZGeeZC37JAltfUNT1RpHaMQBwxlYjrZrzwXSq/iNnAdHTgZZ5ZiW2IwaKg0z26+qH++E96ka9MqZH715GdNcTQikVi5mOOUaX2K+Z/YT0Xg+K9LGLqFwlQ9XWhzdvXyGvBa0DM6mV+qJNdSm9e9X+vBIJZBwoovhzeumVFekqyKPR9NrT+Y9r3UK8mvBLVsMRoIMnWTp1u6e9oCOHnUmEDICTlz0t5+sCWELnglPJvbVHu
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:18:21.9988
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 636ec6f3-fae4-4bf4-751d-08df548e7a18
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF0000B36F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB637004

Add endpoint TC callbacks that translate recurring per-stream scheduling
requests into TADMA stream configuration.

Advertise NETIF_F_HW_TC as a fixed enabled capability when a TADMA engine
is present.

Register an unshared clsact egress block and dispatch chain-zero flower
replace and destroy requests. TSS streams are hardware only, so require
skip_sw. Accept exact destination-MAC, 802.1Q VLAN-ID and VLAN priority
matches with a single TSS action. The destination MAC and VLAN ID
identify the stream. The VLAN priority selects its traffic class: endpoint
TX queue N feeds priority queue N, so the priority selects the TX queue
and, through it, the TADMA output. Reject priorities whose queue is not
backed by TADMA. Extract the TimeAwareOffset, MaxFramesPerInterval and
Interval parameters from the TSS entry.

Validate the 1-4 frame limit, 8 ns timing alignment and available
stream/fetch-entry capacity. Use classifier cookies and priorities to
resolve stream ownership, preserve stable stream IDs on replacement and
locate streams for deletion. Flower keeps keys unique per priority, so a
filter with the same priority and VLAN priority can only replace the
current owner. Reject any other claim on a scheduled stream identity.
Require a common interval and distinct offsets across configured streams.

Prepare stream updates in a temporary configuration table, then encode
the proposed schedule as SFM entries in software memory.
Order fetch entries by offset without renumbering stream IDs, convert
the offset to 8 ns ticks and encode the frame count as count minus one.
Keep the interval as metadata for the external PTP-synchronized Qbv
cycle. TADMA has no cycle-period register.

This patch implements the configuration path only. Hardware activation
remains a placeholder that returns -EOPNOTSUPP with an extack message.

Signed-off-by: Srinivas Neeli <srinivas.neeli@amd.com>
---
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c    |  41 +++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c | 360 +++++++++++++++++++++
 drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h |  41 +++
 3 files changed, 442 insertions(+)

diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
index 7d131c6de240..e712563fb7dc 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_ep.c
@@ -30,7 +30,9 @@
 
 #include <net/dsa.h>
 #include <net/dst_metadata.h>
+#include <net/flow_offload.h>
 #include <net/netdev_queues.h>
+#include <net/pkt_cls.h>
 
 #include "xilinx_tsn.h"
 #include "xilinx_tsn_tadma.h"
@@ -552,11 +554,47 @@ static u16 ep_select_queue(struct net_device *ndev, struct sk_buff *skb,
 	return ep->mcdma_txq[queue % ep->num_mcdma_tx];
 }
 
+static LIST_HEAD(ep_tc_block_cb_list);
+
+static int ep_setup_tc_block_cb(enum tc_setup_type type, void *type_data,
+				void *cb_priv)
+{
+	struct xlnx_tsn_ep *ep = cb_priv;
+	struct flow_cls_offload *f = type_data;
+
+	if (type != TC_SETUP_CLSFLOWER)
+		return -EOPNOTSUPP;
+	if (f->command != FLOW_CLS_DESTROY && !tc_can_offload(ep->ndev))
+		return -EOPNOTSUPP;
+	return xlnx_tsn_tadma_setup_clsflower(ep->tadma, f);
+}
+
+static int ep_setup_tc(struct net_device *ndev, enum tc_setup_type type,
+		       void *type_data)
+{
+	struct xlnx_tsn_ep *ep = netdev_priv(ndev);
+	struct flow_block_offload *f = type_data;
+
+	if (type != TC_SETUP_BLOCK || !ep->tadma)
+		return -EOPNOTSUPP;
+	if (f->binder_type != FLOW_BLOCK_BINDER_TYPE_CLSACT_EGRESS) {
+		NL_SET_ERR_MSG_MOD(f->extack, "TADMA supports only clsact egress blocks");
+		return -EOPNOTSUPP;
+	}
+	if (f->command == FLOW_BLOCK_BIND && f->block_shared) {
+		NL_SET_ERR_MSG_MOD(f->extack, "TADMA does not support shared blocks");
+		return -EOPNOTSUPP;
+	}
+	return flow_block_cb_setup_simple(f, &ep_tc_block_cb_list,
+					  ep_setup_tc_block_cb, ep, ep, false);
+}
+
 static const struct net_device_ops ep_netdev_ops = {
 	.ndo_open		= ep_open,
 	.ndo_stop		= ep_stop,
 	.ndo_start_xmit		= ep_start_xmit,
 	.ndo_select_queue	= ep_select_queue,
+	.ndo_setup_tc		= ep_setup_tc,
 	.ndo_validate_addr	= eth_validate_addr,
 	.ndo_set_mac_address	= eth_mac_addr,
 };
@@ -1167,6 +1205,9 @@ static int xlnx_tsn_ep_probe(struct platform_device *pdev)
 		}
 	}
 
+	if (ep->tadma)
+		ndev->features |= NETIF_F_HW_TC;
+
 	ret = of_get_mac_address(dev->of_node, mac_addr);
 	if (ret == -EPROBE_DEFER) {
 		goto err_release_chans;
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c
index 1a196ff66195..36c20862cf15 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.c
@@ -15,12 +15,17 @@
 #include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
+#include <linux/etherdevice.h>
+#include <linux/if_vlan.h>
 #include <linux/io.h>
 #include <linux/netdevice.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
+
+#include <net/flow_offload.h>
 
 #include "xilinx_tsn_tadma.h"
 
@@ -30,6 +35,12 @@ struct xtadma_sfm_entry {
 	u32 cfg;
 };
 
+/* Per-stream configuration state. */
+struct xtadma_stream {
+	struct xlnx_tsn_tadma_stream_cfg cfg;
+	bool valid;
+};
+
 /* ALM address/length entry, mirrors the two hardware words. */
 struct xtadma_alm_entry {
 	u32 addr;
@@ -49,6 +60,11 @@ struct xtadma_alm_entry {
  * @num_buffers: DDR buffers per stream (ALM ring depth)
  * @queue_mask: bitmask of TADMA hardware queues present (BIT(qno))
  * @qno_txq: TADMA hardware queue number -> Linux TX queue index
+ * @config_lock: serializes classifier configuration changes
+ * @streams: installed configurations, published only after activation
+ * @candidate: proposed stream table for validation and encoding
+ * @sfm_order: SFM slot ordering independent of stable stream IDs
+ * @sfm: software buffer containing encoded Stream Fetch Memory entries
  */
 struct xlnx_tsn_tadma {
 	struct device *dev;
@@ -64,8 +80,339 @@ struct xlnx_tsn_tadma {
 
 	u32 queue_mask;
 	int qno_txq[TSN_TADMA_NUM_QUEUES];
+	spinlock_t config_lock; /* protects the stream table and staging */
+	struct xtadma_stream *streams;
+	struct xtadma_stream *candidate;
+	u32 *sfm_order;
+	struct xtadma_sfm_entry *sfm;
 };
 
+static u32 xtadma_stream_count(struct xlnx_tsn_tadma *td,
+			       const struct xtadma_stream *table)
+{
+	u32 sid, count = 0;
+
+	for (sid = 0; sid < td->num_streams; sid++)
+		count += table[sid].valid;
+	return count;
+}
+
+static int xtadma_queue_no(struct xlnx_tsn_tadma *td, u16 txq)
+{
+	int qno;
+
+	for (qno = 0; qno < TSN_TADMA_NUM_QUEUES; qno++)
+		if ((td->queue_mask & BIT(qno)) && td->qno_txq[qno] == txq)
+			return qno;
+	return -EINVAL;
+}
+
+/* Build the SFM image without touching registers or packet ownership. */
+static int xtadma_build_schedule(struct xlnx_tsn_tadma *td)
+{
+	u32 sid, i, n = 0;
+	int qno;
+
+	memset(td->sfm, 0, td->num_entries * sizeof(*td->sfm));
+	for (sid = 0; sid < td->num_streams; sid++) {
+		if (!td->candidate[sid].valid)
+			continue;
+		if (n == td->num_entries)
+			return -ENOSPC;
+		i = n++;
+		while (i && td->candidate[td->sfm_order[i - 1]].cfg.time_aware_offset >
+		       td->candidate[sid].cfg.time_aware_offset) {
+			td->sfm_order[i] = td->sfm_order[i - 1];
+			i--;
+		}
+		td->sfm_order[i] = sid;
+	}
+	for (i = 0; i < n; i++) {
+		const struct xlnx_tsn_tadma_stream_cfg *cfg;
+
+		sid = td->sfm_order[i];
+		cfg = &td->candidate[sid].cfg;
+		qno = xtadma_queue_no(td, cfg->txq);
+		if (qno < 0)
+			return qno;
+		td->sfm[i].tticks = cfg->time_aware_offset / XTADMA_STR_TIME_NS_PER_TICK;
+		td->sfm[i].cfg = XTADMA_STR_ENTRY_VALID |
+			FIELD_PREP(XTADMA_STR_ID_MASK, sid) |
+			FIELD_PREP(XTADMA_STR_QUEUE_MASK, qno) |
+			FIELD_PREP(XTADMA_STR_NUM_FRM_MASK, cfg->max_frames - 1);
+	}
+	/* Interval belongs to the external PTP-synchronized Qbv cycle. */
+	return 0;
+}
+
+/*
+ * Hardware activation requires TX-ring draining, SFM programming and
+ * rollback on failure. These runtime operations are not implemented.
+ */
+static int xtadma_activate_schedule(struct xlnx_tsn_tadma *td,
+				    struct netlink_ext_ack *extack)
+{
+	NL_SET_ERR_MSG_MOD(extack,
+			   "TADMA configuration-only RFC: runtime activation is omitted");
+	return -EOPNOTSUPP;
+}
+
+static int xtadma_reprogram(struct xlnx_tsn_tadma *td,
+			    struct netlink_ext_ack *extack)
+{
+	int ret;
+
+	ret = xtadma_build_schedule(td);
+	if (ret)
+		return ret;
+	return xtadma_activate_schedule(td, extack);
+}
+
+int xlnx_tsn_tadma_replace_stream(struct xlnx_tsn_tadma *td,
+				  const struct xlnx_tsn_tadma_stream_cfg *cfg,
+				  struct netlink_ext_ack *extack)
+{
+	unsigned long flags;
+	int sid = -1, free_sid = -1, cookie_sid = -1, ret = 0;
+	u32 i;
+
+	if (cfg->vid > VLAN_VID_MASK || xtadma_queue_no(td, cfg->txq) < 0 ||
+	    !cfg->max_frames || cfg->max_frames > FIELD_MAX(XTADMA_STR_NUM_FRM_MASK) + 1 ||
+	    !cfg->interval || cfg->time_aware_offset >= cfg->interval ||
+	    cfg->time_aware_offset > XTADMA_STR_TIME_TICKS_MASK * XTADMA_STR_TIME_NS_PER_TICK ||
+	    cfg->time_aware_offset % XTADMA_STR_TIME_NS_PER_TICK ||
+	    cfg->interval % XTADMA_STR_TIME_NS_PER_TICK) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TADMA requires a mapped queue, 1-4 frames and 8 ns aligned timing");
+		return -EINVAL;
+	}
+	spin_lock_irqsave(&td->config_lock, flags);
+	for (i = 0; i < td->num_streams; i++) {
+		const struct xtadma_stream *s = &td->streams[i];
+
+		if (!s->valid) {
+			if (free_sid < 0)
+				free_sid = i;
+			continue;
+		}
+		if (s->cfg.cookie == cfg->cookie)
+			cookie_sid = i;
+		if (s->cfg.vid == cfg->vid && ether_addr_equal(s->cfg.dmac, cfg->dmac))
+			sid = i;
+	}
+	/*
+	 * Flower keeps keys unique per priority, so another filter with the
+	 * same priority and VLAN priority can only be its replacement. A
+	 * different priority or VLAN priority is a second classifier claiming
+	 * a stream identity that is already scheduled.
+	 */
+	if ((sid >= 0 && td->streams[sid].cfg.cookie != cfg->cookie &&
+	     (td->streams[sid].cfg.priority != cfg->priority ||
+	      td->streams[sid].cfg.pcp != cfg->pcp)) ||
+	    (sid >= 0 && cookie_sid >= 0 && sid != cookie_sid)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TADMA stream identity is already owned by another classifier");
+		ret = -EEXIST;
+		goto out;
+	}
+	if (sid < 0)
+		sid = cookie_sid >= 0 ? cookie_sid : free_sid;
+	if (sid < 0 || (!td->streams[sid].valid &&
+			xtadma_stream_count(td, td->streams) >= td->num_entries)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TADMA stream or fetch-entry capacity exhausted");
+		ret = -ENOSPC;
+		goto out;
+	}
+	for (i = 0; i < td->num_streams; i++) {
+		const struct xtadma_stream *s = &td->streams[i];
+
+		if (!s->valid || i == sid)
+			continue;
+		if (s->cfg.interval != cfg->interval ||
+		    s->cfg.time_aware_offset == cfg->time_aware_offset) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "TADMA streams require one interval and unique offsets");
+			ret = -EINVAL;
+			goto out;
+		}
+	}
+	if (td->streams[sid].valid) {
+		const struct xlnx_tsn_tadma_stream_cfg *old = &td->streams[sid].cfg;
+
+		if (old->vid == cfg->vid && ether_addr_equal(old->dmac, cfg->dmac) &&
+		    old->pcp == cfg->pcp && old->txq == cfg->txq &&
+		    old->max_frames == cfg->max_frames &&
+		    old->time_aware_offset == cfg->time_aware_offset &&
+		    old->interval == cfg->interval) {
+			td->streams[sid].cfg = *cfg;
+			goto out;
+		}
+	}
+	memcpy(td->candidate, td->streams, td->num_streams * sizeof(*td->streams));
+	td->candidate[sid].cfg = *cfg;
+	td->candidate[sid].valid = true;
+	ret = xtadma_reprogram(td, extack);
+	if (!ret)
+		memcpy(td->streams, td->candidate, td->num_streams * sizeof(*td->streams));
+out:
+	spin_unlock_irqrestore(&td->config_lock, flags);
+	return ret;
+}
+
+int xlnx_tsn_tadma_destroy_stream(struct xlnx_tsn_tadma *td,
+				  unsigned long cookie, struct netlink_ext_ack *extack)
+{
+	unsigned long flags;
+	int ret = 0;
+	u32 sid;
+
+	spin_lock_irqsave(&td->config_lock, flags);
+	for (sid = 0; sid < td->num_streams; sid++)
+		if (td->streams[sid].valid && td->streams[sid].cfg.cookie == cookie)
+			break;
+	if (sid == td->num_streams)
+		goto out;
+	memcpy(td->candidate, td->streams, td->num_streams * sizeof(*td->streams));
+	td->candidate[sid] = (struct xtadma_stream) {};
+	ret = xtadma_reprogram(td, extack);
+	/* Release the deleted classifier cookie. No DMA buffers are owned. */
+	memcpy(td->streams, td->candidate, td->num_streams * sizeof(*td->streams));
+out:
+	spin_unlock_irqrestore(&td->config_lock, flags);
+	return ret;
+}
+
+static int xtadma_parse_match(struct flow_rule *rule,
+			      struct xlnx_tsn_tadma_stream_cfg *cfg,
+			      struct netlink_ext_ack *extack)
+{
+	const u64 supported = BIT_ULL(FLOW_DISSECTOR_KEY_CONTROL) |
+			      BIT_ULL(FLOW_DISSECTOR_KEY_BASIC) |
+			      BIT_ULL(FLOW_DISSECTOR_KEY_ETH_ADDRS) |
+			      BIT_ULL(FLOW_DISSECTOR_KEY_VLAN);
+	struct flow_match_eth_addrs eth;
+	struct flow_match_vlan vlan;
+
+	if (rule->match.dissector->used_keys & ~supported) {
+		NL_SET_ERR_MSG_MOD(extack, "TADMA supports only destination MAC and VLAN matches");
+		return -EOPNOTSUPP;
+	}
+	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_CONTROL)) {
+		struct flow_match_control control;
+
+		flow_rule_match_control(rule, &control);
+		if (memchr_inv(control.mask, 0, sizeof(*control.mask))) {
+			NL_SET_ERR_MSG_MOD(extack, "TADMA does not support control-key matches");
+			return -EOPNOTSUPP;
+		}
+	}
+	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_BASIC)) {
+		struct flow_match_basic basic;
+
+		flow_rule_match_basic(rule, &basic);
+		if (basic.mask->n_proto || basic.mask->ip_proto) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "TADMA does not support payload EtherType or IP protocol matches");
+			return -EOPNOTSUPP;
+		}
+	}
+	if (!flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_ETH_ADDRS) ||
+	    !flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_VLAN)) {
+		NL_SET_ERR_MSG_MOD(extack, "TADMA requires exact destination MAC and VLAN matches");
+		return -EINVAL;
+	}
+	flow_rule_match_eth_addrs(rule, &eth);
+	flow_rule_match_vlan(rule, &vlan);
+	if (!is_broadcast_ether_addr(eth.mask->dst) ||
+	    !is_zero_ether_addr(eth.mask->src) ||
+	    vlan.mask->vlan_id != VLAN_VID_MASK ||
+	    vlan.mask->vlan_priority != (VLAN_PRIO_MASK >> VLAN_PRIO_SHIFT) ||
+	    vlan.mask->vlan_dei || vlan.mask->vlan_eth_type ||
+	    vlan.mask->vlan_tpid != cpu_to_be16(0xffff) ||
+	    vlan.key->vlan_tpid != htons(ETH_P_8021Q)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TADMA requires exact destination MAC, 802.1Q VID and priority matches");
+		return -EOPNOTSUPP;
+	}
+	ether_addr_copy(cfg->dmac, eth.key->dst);
+	cfg->vid = vlan.key->vlan_id;
+	cfg->pcp = vlan.key->vlan_priority;
+	return 0;
+}
+
+static int xtadma_setup_replace(struct xlnx_tsn_tadma *td,
+				struct flow_cls_offload *f)
+{
+	struct netlink_ext_ack *extack = f->common.extack;
+	struct flow_rule *rule = flow_cls_offload_flow_rule(f);
+	struct xlnx_tsn_tadma_stream_cfg cfg = {
+		.cookie = f->cookie,
+		.priority = f->common.prio,
+	};
+	const struct flow_action_entry *tss;
+	int ret;
+
+	if (!f->common.skip_sw) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "TADMA streams are hardware only, use skip_sw");
+		return -EOPNOTSUPP;
+	}
+	if (f->common.protocol != htons(ETH_P_8021Q) || f->classid) {
+		NL_SET_ERR_MSG_MOD(extack, "TADMA requires protocol 802.1Q without a classid");
+		return -EOPNOTSUPP;
+	}
+	if (rule->action.num_entries != 1 ||
+	    rule->action.entries[0].id != FLOW_ACTION_TSS) {
+		NL_SET_ERR_MSG_MOD(extack, "TADMA requires a single TSS action");
+		return -EOPNOTSUPP;
+	}
+	tss = &rule->action.entries[0];
+	/* This consumer does not provide per-action hardware statistics. */
+	if (!(tss->hw_stats & FLOW_ACTION_HW_STATS_DISABLED) &&
+	    (tss->hw_stats & FLOW_ACTION_HW_STATS_ANY) != FLOW_ACTION_HW_STATS_ANY)
+		goto unsupported_stats;
+	ret = xtadma_parse_match(rule, &cfg, extack);
+	if (ret)
+		return ret;
+	/*
+	 * Endpoint TX queue N feeds priority queue N, so the VLAN priority
+	 * of the stream selects its queue and, through it, the TADMA output.
+	 */
+	cfg.txq = cfg.pcp;
+	if (xtadma_queue_no(td, cfg.txq) < 0) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "VLAN priority %u does not map to a TADMA queue",
+				       cfg.pcp);
+		return -EOPNOTSUPP;
+	}
+	cfg.time_aware_offset = tss->tss.time_aware_offset;
+	cfg.max_frames = tss->tss.max_frames;
+	cfg.interval = tss->tss.interval;
+	return xlnx_tsn_tadma_replace_stream(td, &cfg, extack);
+
+unsupported_stats:
+	NL_SET_ERR_MSG_MOD(extack, "TADMA does not support per-action hardware statistics");
+	return -EOPNOTSUPP;
+}
+
+int xlnx_tsn_tadma_setup_clsflower(struct xlnx_tsn_tadma *td,
+				   struct flow_cls_offload *f)
+{
+	if (f->common.chain_index) {
+		NL_SET_ERR_MSG_MOD(f->common.extack, "TADMA supports only chain zero");
+		return -EOPNOTSUPP;
+	}
+	switch (f->command) {
+	case FLOW_CLS_REPLACE:
+		return xtadma_setup_replace(td, f);
+	case FLOW_CLS_DESTROY:
+		return xlnx_tsn_tadma_destroy_stream(td, f->cookie, f->common.extack);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static void xtadma_clk_put(void *clk)
 {
 	clk_put(clk);
@@ -153,6 +500,7 @@ struct xlnx_tsn_tadma *xlnx_tsn_tadma_probe(struct device *dev,
 
 	td->dev = dev;
 	td->ndev = ndev;
+	spin_lock_init(&td->config_lock);
 	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(40));
 	if (ret)
 		goto err_put;
@@ -225,6 +573,18 @@ struct xlnx_tsn_tadma *xlnx_tsn_tadma_probe(struct device *dev,
 		goto err_put;
 	}
 
+	td->streams = devm_kcalloc(dev, td->num_streams,
+				   sizeof(*td->streams), GFP_KERNEL);
+	td->candidate = devm_kcalloc(dev, td->num_streams,
+				     sizeof(*td->candidate), GFP_KERNEL);
+	td->sfm_order = devm_kcalloc(dev, td->num_streams,
+				     sizeof(*td->sfm_order), GFP_KERNEL);
+	td->sfm = devm_kcalloc(dev, td->num_entries, sizeof(*td->sfm), GFP_KERNEL);
+	if (!td->streams || !td->candidate || !td->sfm_order || !td->sfm) {
+		ret = -ENOMEM;
+		goto err_put;
+	}
+
 	td->irq = of_irq_get(np, 0);
 	if (td->irq <= 0) {
 		ret = td->irq ?: -EINVAL;
diff --git a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h
index 59f65f69a3ae..89de6e29905c 100644
--- a/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h
+++ b/drivers/net/ethernet/xilinx/tsn/xilinx_tsn_tadma.h
@@ -14,6 +14,7 @@
 #define _XILINX_TSN_TADMA_H
 
 #include <linux/bits.h>
+#include <linux/if_ether.h>
 #include <linux/types.h>
 
 /* Register / memory windows (byte offsets from the TADMA reg base). */
@@ -26,6 +27,11 @@
 
 /* Stream fetch memory entry (two 32-bit words: tticks, cfg). */
 #define XTADMA_STR_ID_MASK		GENMASK(7, 0)
+#define XTADMA_STR_TIME_TICKS_MASK	GENMASK(26, 0)
+#define XTADMA_STR_TIME_NS_PER_TICK	8
+#define XTADMA_STR_NUM_FRM_MASK		GENMASK(17, 16)
+#define XTADMA_STR_QUEUE_MASK		GENMASK(21, 20)
+#define XTADMA_STR_ENTRY_VALID		BIT(31)
 
 /*
  * TADMA hardware queue numbers encoded in the SFM entry.
@@ -40,9 +46,36 @@ enum xtadma_qno {
 /* Number of TADMA hardware output queues. */
 #define TSN_TADMA_NUM_QUEUES		3
 
+/**
+ * struct xlnx_tsn_tadma_stream_cfg - one per-stream scheduling request
+ * @dmac: exact destination MAC address
+ * @vid: exact IEEE 802.1Q VLAN ID
+ * @pcp: exact IEEE 802.1Q priority code point, selects the traffic class
+ * @txq: Linux TX queue derived from @pcp, selecting a physical TADMA
+ *	 output
+ * @time_aware_offset: fetch time in nanoseconds relative to the external cycle
+ * @max_frames: frames fetched by each scheduled entry
+ * @interval: period of the external TSN cycle, in nanoseconds
+ * @priority: classifier priority owning this stream identity
+ * @cookie: opaque classifier instance identifier
+ */
+struct xlnx_tsn_tadma_stream_cfg {
+	u8 dmac[ETH_ALEN];
+	u16 vid;
+	u8 pcp;
+	u16 txq;
+	u32 time_aware_offset;
+	u32 max_frames;
+	u64 interval;
+	u32 priority;
+	unsigned long cookie;
+};
+
 struct device;
 struct net_device;
 struct xlnx_tsn_tadma;
+struct netlink_ext_ack;
+struct flow_cls_offload;
 
 /**
  * struct xlnx_tsn_tadma_qcfg - one TADMA-backed TX queue
@@ -59,4 +92,12 @@ struct xlnx_tsn_tadma *xlnx_tsn_tadma_probe(struct device *dev,
 					    const struct xlnx_tsn_tadma_qcfg *qcfg,
 					    unsigned int num_queues);
 
+int xlnx_tsn_tadma_replace_stream(struct xlnx_tsn_tadma *td,
+				  const struct xlnx_tsn_tadma_stream_cfg *cfg,
+				  struct netlink_ext_ack *extack);
+int xlnx_tsn_tadma_destroy_stream(struct xlnx_tsn_tadma *td,
+				  unsigned long cookie, struct netlink_ext_ack *extack);
+int xlnx_tsn_tadma_setup_clsflower(struct xlnx_tsn_tadma *td,
+				   struct flow_cls_offload *f);
+
 #endif /* _XILINX_TSN_TADMA_H */

-- 
2.43.0

