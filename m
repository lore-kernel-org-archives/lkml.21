Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796722630;
	b=soYzxN/EGWrkeQdipK/QWhOrhuEooCFHYPXjw5YubmK8V9rOIdwpxPVeX2vS88OeL9/D
	 8b984smdKJRvj2dA+icbNQpj9PRBGAq7qPJfhWrCfqDcDHfy3VBT1992dI9rYUOz+IT7Q
	 De0xoisOCIll9yE4E4W8LEORq/aPeesKUmzJyh6Md1dItGhyjRon4lbCjfBQwwIbR8Uvz
	 WWg8Tp0Qvy+hzCvceCH9BB7s4fU5Mq7DydgU3PRCIuZxd4uI4KoyRrw3T1tGncAE5iw83
	 /mA7LnxAHvrmNHCNezJANDbu/bS8c5SEWGTQdMHeISmSwZyM6BysuH5IcLzJyyUIP8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722630;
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
	bh=6gjjbmiE3D73NGnJPVXIBS2OSeb4lbndRObGDyaX8Uc=;
	b=2r0dAcnn25jiO+B74HvuHbOhb5DJPhgbCc9NeihGMRxH2L7usRJyuWpaBIHCKi+REgRL
	 BBmyI01EiENa4HxlMFvJb7RcqGMhyGzfaEJQpg78cpuxV4ahZZODytpLBJp3w2kP70gt9
	 Hu/rCGrDLSWs2P2ye7pqZFPSO2FmVW8Pdm3GlyXEI4znX4pIVxJK1ZB4HoQg+9LFaOf7v
	 Zp0GGGffwStmHImDXo/t1mqAE/eGzFy1pTjceSc1SJOEsXZcd1SOpcve5/kRc2ewPLUvj
	 3AwzpZYtForhcGXUWhX/ic5ZV3LLt0bFPqT/r4iFSe58Cb58TqlRxwRyVL14Ez7ct7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U9BPZJLo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.70
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010070.outbound.protection.outlook.com [52.101.201.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABD8606A31D;
	Tue,  8 Dec 2026 09:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U9BPZJLo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r+FkddwkeKeIu9FDIEZG/hD3pCJ4RPrgV+mnO5+LpTVS4Z8jU83rFijBKKGGFlIWWxrEstSuo+BKr7IE8bXEFJY7CyIIiOJ1kibhOjiaYLImR5E9mu6641w96de0T2w5sxCsHlLz4UykZBSRqPpvPtUZlB3DlEhAWRNnmE/WZt6M9hjb0jFZxUFqFzNkDHHnQZRGKHq0Ex8IBCsVZ53Ywdr5A4C12a+RqlBa9YncCHb+xk9CJvEdBy7SymR+6oDBHv1jby6lI7UctNsebdnMlQzIdXkcNzi+9HajRB3H6FTn9bzfI+OlwluPMsMDIbgpxTf7Elz5DmiV3BMUx/xTgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6gjjbmiE3D73NGnJPVXIBS2OSeb4lbndRObGDyaX8Uc=;
 b=vcAIpxrpzdFdliJM4p0q37yzIu0BDcLqzSgIK+Ll71OJFcu4xuzW2ZPP3SwNkr5XhuqApyPC4tKbD1C8y9rqzA4A1jX6gkT14DeX4JtH9SJK1MuEGUW3Rl1OBhyVmSf80JliDR+vU+N0v2DWo6gFVQdVddxR/q8i/OyxlBHsuQyNTevG1fdXEqxYMG9CUrQPfTI6oximmWrV8si6U6ebacsYfW1qK12IH1U9FikrSbG7sewK5X0uVKUlGnPS/1oSfcirv7OCoX9odcI4uXy1hO7ET4NeNspZhv98tkJiKhj9M2psJGnlyBfaM+mQZw8qrHI60ScUJsvhmX3NbeNtNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=bootlin.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6gjjbmiE3D73NGnJPVXIBS2OSeb4lbndRObGDyaX8Uc=;
 b=U9BPZJLoAJQK8i04EuMlNIrLRvlfGpTA8Xd+DfxTDK4UaF+F4g38b0HyazWI1eHSSRbqX3iQW7l5k88AmJMh07XQrCT63CI7BHwSDu/8YOCKzaxmILirrRHVndHpvzZB1b9cjfvARtzuRxU5lNJaEn5XADCpR8cpnlprpoeyHdE=
Received: from PH8P221CA0061.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:349::17)
 by MN0PR12MB6222.namprd12.prod.outlook.com (2603:10b6:208:3c2::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 8 Dec
 2026 09:37:00 +0000
Received: from PH2PEPF00048913.namprd05.prod.outlook.com
 (2603:10b6:510:349:cafe::55) by PH8P221CA0061.outlook.office365.com
 (2603:10b6:510:349::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 09:37:00 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 PH2PEPF00048913.mail.protection.outlook.com (10.167.243.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:37:00 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 03:36:56 -0600
Received: from xhdvineethc40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 03:36:53 -0600
From: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
To: <theo.lebrun@bootlin.com>, <conor.dooley@microchip.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <vineeth.karumanchi@amd.com>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, <git@amd.com>
Subject: [PATCH net-next v3 2/3] net: macb: Add MQPRIO qdisc hardware offload support
Date: Tue, 8 Dec 2026 15:06:33 +0530
Message-ID: <20261208093646.2652922-3-vineeth.karumanchi@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH2PEPF00048913:EE_|MN0PR12MB6222:EE_
X-MS-Office365-Filtering-Correlation-Id: b210ab9c-e640-49ee-0220-08df550ecf35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	F6JXqGcE1W57cKi2vZSQGObUpVeUaBzCeGlGuAqpr9Bwh2ZrsHSiguDO6zRhsdrPGCgttTd3aMezG6ipfISA3yyUy35wPxyZsUh3Mli+3DqceW9vIOoodbGUHc0EvLnVjMlXe20p1wU75FnUxmVuhLLL/qPmfvcG150MwQq89fJKmaU2sClizwF5YNFddMSJhdZiYaNCB1IdGNldnia08DLmM5GOI6x3d3tM52PZpqogD8xb5d+E2uhLlBGGwatAR45tkUxROx+ScQlSwCf9key68F+COGHGIGVhHvJDyriKDUSKBQKhB3Yc0QX918kH9oRJ6kisR+Or06mUZkpL87yffArOOUqQCP34WGbVwK7xb7kxU9qVK0S8tQ2QWCI4uHpnPFPA2ERiD4aSxQ1mdkx2QDQsQyp7kKg4Ca4xrpEUWC+2sTqCBoHILw4eGYvwsnSUVG7WLRsXOsSNVXpb9CBJBEkuQJIvI9eAOL0BvWEn+5MQ/PiHx1xGFyN2GimYSY5LKQkXJYXMqbqMeNNS1ypclQ7tya7gQcB4eC82JpOrv17F4orbJ98gQx8i5vm7W4/frO/FqyVN3hZOmvGKE32q+mULhU/gWNZC0OEOazCaUuexYOPG9ee3DEJ8sByvzuSF8qtfV1ORvgYj9ahoQPVyrYEi4EpRXxqTET/zvonV7XloyyYB8pXfp4p0mlAKtKxrAP4hOhsf56oEQCTDgg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4GAYnlxOBdH0TiP9wgD5cABtIEziVF1c8/RsuAXS+wa7+26cx2I3L53NGD0cKBS2vHlA59+URQMIKs5Att7WIOVhacejENtbfRO54CwH4JoG50hDYP14vJPcdwYX1AIXwJfHKogDdFs3uwb6RcPfxQESpFErY1kY6tatgjTthd9H4v+l9VAYFYtRVbIXotkpnEJMEBWdGfVfyZE2YrryngNlKPvo9FC8ab1pnAo7XloLcvZ1l5DKoh0zOWbOND7MIS68AXWXyoZcHvczrW+CbszTon+vlMo99eWHcL2CH+aIMLkrPoVL7Z/ktHDyWJknCKOWUhvNQs44HrYUktyQzqIiVAmoRyLdliZ9XVsjixTGVaPmj8h5MH1wFsRZYd/jZ+Bqb7IW1nmpe0HpKJNf2xfWEExxAhEDVRqEnDv2tV1IhcTgcpNtEojdo7zwiAip
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:37:00.3406
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b210ab9c-e640-49ee-0220-08df550ecf35
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048913.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6222

Add support for TC_SETUP_QDISC_MQPRIO hardware offload, allowing
traffic class to queue mapping via the mqprio qdisc.

Implement macb_setup_mqprio() which configures TC-to-queue mappings
through netdev_set_num_tc() and netdev_set_tc_queue(), and resets
them when num_tc is zero. The driver advertises TC_MQPRIO_HW_OFFLOAD_TCS
offload level.

Add macb_tc_query_caps() to report mqprio capabilities. Setting
validate_queue_counts to true delegates queue count and overlap
validation to the mqprio core via mqprio_validate_queue_counts(),
avoiding redundant checks in the driver.

MACB gives higher queue indices higher hardware priority. Use
macb_is_tc_to_queue_priority_ordered() to reject mappings with
descending queue offsets before changing TC state, so higher
traffic classes map to higher queue indices. Report unsupported
mappings through an extack message.

Only the TC to queue mapping is offloaded. Reject with -EOPNOTSUPP and
an extack message, before changing TC state, the mqprio options the
hardware cannot honour: frame preemption (preemptible_tcs), per-TC
min_rate/max_rate shaping, the bw_rlimit shaper and the channel mode.
Otherwise they would be reported as offloaded while not enforced.

Signed-off-by: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
---
Changes in v3:
- Add macb_mqprio_check_supported() to reject mqprio options the
  hardware cannot honour (preemptible_tcs, min_rate/max_rate shaping,
  non-DCB shaper and channel mode) before changing TC state, so they
  are not silently reported as offloaded.
- Add macb_is_tc_to_queue_priority_ordered() and reject MQPRIO
  mappings with descending queue offsets; MACB assigns higher hardware
  priority to higher queue indices.
- Rebase on top of Théo's set_channels() patches, which moved
  bp->num_queues into the active context; no functional change.

Changes in v2:
- No functional change; rebased on net-next, which renamed the
  struct net_device pointer to "netdev" (was "dev"/"ndev").

 drivers/net/ethernet/cadence/macb_main.c | 115 +++++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index ffbb5c0738f8..35b2a4b8f7df 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -5145,6 +5145,117 @@ static int macb_setup_taprio(struct net_device *netdev,
 	return err;
 }
 
+static bool
+macb_is_tc_to_queue_priority_ordered(const struct tc_mqprio_qopt *qopt)
+{
+	int i;
+
+	/* Higher queue indices have higher hardware priority. */
+	for (i = 1; i < qopt->num_tc; i++) {
+		if (qopt->offset[i - 1] > qopt->offset[i])
+			return false;
+	}
+
+	return true;
+}
+
+/* MACB only offloads the TC to queue mapping: reject the mqprio options it
+ * cannot honour, so that they are not reported as offloaded.
+ */
+static int macb_mqprio_check_supported(struct tc_mqprio_qopt_offload *mqprio)
+{
+	struct netlink_ext_ack *extack = mqprio->extack;
+
+	if (mqprio->preemptible_tcs) {
+		NL_SET_ERR_MSG_MOD(extack, "Frame preemption is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (mqprio->flags & (TC_MQPRIO_F_MIN_RATE | TC_MQPRIO_F_MAX_RATE)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Per-TC min_rate/max_rate shaping is not supported");
+		return -EOPNOTSUPP;
+	}
+
+	if ((mqprio->flags & TC_MQPRIO_F_SHAPER) &&
+	    mqprio->shaper != TC_MQPRIO_SHAPER_DCB) {
+		NL_SET_ERR_MSG_MOD(extack, "Only the dcb shaper is supported");
+		return -EOPNOTSUPP;
+	}
+
+	if ((mqprio->flags & TC_MQPRIO_F_MODE) &&
+	    mqprio->mode != TC_MQPRIO_MODE_DCB) {
+		NL_SET_ERR_MSG_MOD(extack, "Only the dcb mode is supported");
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
+static int macb_setup_mqprio(struct net_device *netdev,
+			     struct tc_mqprio_qopt_offload *mqprio)
+{
+	struct tc_mqprio_qopt *qopt = &mqprio->qopt;
+	u8 num_tc = qopt->num_tc;
+	int err;
+	u8 i;
+
+	/* Handle reset case early */
+	if (!num_tc) {
+		netdev_reset_tc(netdev);
+		return 0;
+	}
+
+	err = macb_mqprio_check_supported(mqprio);
+	if (err)
+		return err;
+
+	if (!macb_is_tc_to_queue_priority_ordered(qopt)) {
+		NL_SET_ERR_MSG_MOD(mqprio->extack,
+				   "Higher traffic classes must map to higher queue indices");
+		return -EOPNOTSUPP;
+	}
+
+	/* Configure traffic classes */
+	qopt->hw = TC_MQPRIO_HW_OFFLOAD_TCS;
+
+	err = netdev_set_num_tc(netdev, num_tc);
+	if (err)
+		return err;
+
+	for (i = 0; i < num_tc; i++) {
+		err = netdev_set_tc_queue(netdev, i, qopt->count[i],
+					  qopt->offset[i]);
+		if (err)
+			goto err_reset_tc;
+
+		netdev_dbg(netdev, "MQPRIO: TC%d -> queue %u (count=%u)\n",
+			   i, qopt->offset[i], qopt->count[i]);
+	}
+
+	return 0;
+
+err_reset_tc:
+	netdev_reset_tc(netdev);
+	return err;
+}
+
+static int macb_tc_query_caps(struct net_device *netdev,
+			      struct tc_query_caps_base *base)
+{
+	switch (base->type) {
+	case TC_SETUP_QDISC_MQPRIO: {
+		struct tc_mqprio_caps *caps = base->caps;
+
+		caps->validate_queue_counts = true;
+
+		return 0;
+	}
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 static int macb_setup_tc(struct net_device *netdev, enum tc_setup_type type,
 			 void *type_data)
 {
@@ -5155,6 +5266,10 @@ static int macb_setup_tc(struct net_device *netdev, enum tc_setup_type type,
 		return -EOPNOTSUPP;
 
 	switch (type) {
+	case TC_QUERY_CAPS:
+		return macb_tc_query_caps(netdev, type_data);
+	case TC_SETUP_QDISC_MQPRIO:
+		return macb_setup_mqprio(netdev, type_data);
 	case TC_SETUP_QDISC_TAPRIO:
 		return macb_setup_taprio(netdev, type_data);
 	default:
-- 
2.43.0

