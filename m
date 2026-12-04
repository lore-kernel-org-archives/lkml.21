Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357340;
	b=DXAkpWQ+HzvDiVV2qBfp7tTtSEJmJlPvHzZP8JUJDF6bmhQ0HzjEFgahykIj1c+QdHoN
	 e41Cb4NbEvLfyK7Uhssj/S4gv7WJvO3Sb0nMCTl3y3CfTfJlQZHWoWC7bK9ZbhF/WB4GR
	 r9+l9Y5DZ2uZf4CWcZ0O+FBgBq4P+FziHSE4d1Dj8RRnJbefubHf9TLW3QqqSb9TIa1OU
	 7O5q67sBzhWvA4kF4UJsALm+4cEL63LNQwBPY/diqUd3JWGv22mb9hu5Euz8gXy8hyCeE
	 pMVdApZkD8UpuTOmWrzYWHDY5Pfkgs555UnYQWFd7bkvjWZApUGINgfu6lH2kw6cc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357340;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EtjkEfM1hCIh2kG8F4EptZmWL8JvMZDc9yTJQpyIHIc=;
	b=4n7FlmLq18GLPCAGup6njvHBHORwpqCK3KBU/g58Kd5JTx0BAVUwPulA/2WijYtRoc0d
	 hESqSnem6oAaoziTHNesTRT599nGaPaLZBouwhCMwy9VliF54894kQ+cYyPklB2ms4NNK
	 oMcm06afInKcL2wZeb6yRKJ6FW31BNIBZr1O2JVTTqMEXziXB0WNpwx5ebN+VDG330Z1C
	 CDqFpNM5HmEhw4gGtZy9v/KehQP8Vu/6pZ66aTK3Vdr8UdW9nK2FarPt2JxWJl2yAQsMx
	 vRL+LjrriIvA79jtK7eOAbXDLC8JgDvz0EyQNU2e7FOEFecY+IcSFxtPEw89HBckErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uqWWQUVf;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38491606A689;
	Fri,  4 Dec 2026 04:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38491606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uqWWQUVf
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=EtjkEfM1hCIh2kG8F4EptZmWL8JvMZDc9yTJQpyIHIc=;
	b=uqWWQUVf3ajF9f+y1V1VcohiS69hXO8614G+tGcAZREZECuh82//DGwO8269FaMno80WGlO1a
	6BOV/RvadGBqoLberKoRek3ngZR1e19YLrBHOCu3UMU8ZEE3PtYSYQdrt47aNwpS/+VStAFjZ54
	WFkGmclyxnF2ux8SR85phnM=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jgdHd0WgkzRhRZ;
	Fri,  4 Dec 2026 12:07:25 +0800 (CST)
Received: from dggpemr200017.china.huawei.com (unknown [7.185.36.233])
	by mail.maildlp.com (Postfix) with ESMTPS id E204520333;
	Fri,  4 Dec 2026 12:08:50 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200017.china.huawei.com (7.185.36.233) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Fri, 4 Dec 2026 12:08:50 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 12:08:48 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Ioana Ciornei
	<ioana.ciornei@nxp.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, Dimitri Daskalakis
	<dimitri.daskalakis1@gmail.com>, Harshitha Ramamurthy
	<hramamurthy@google.com>, Larysa Zaremba <larysa.zaremba@intel.com>, "Vadim
 Fedorenko" <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v19 3/4] hinic3: Add per-queue netdev-genl stats
Date: Fri, 4 Dec 2026 12:08:34 +0800
Message-ID: <309addcd3195d2a107f91984e5966ff48b04a895.1796348433.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796348433.git.gongfan1@huawei.com>
References: <cover.1796348433.git.gongfan1@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)

This commit adds netdev_stat_ops to the hinic3 driver. It implements
get_queue_stats_rx, get_queue_stats_tx and get_base_stats, so per-queue
and device-level counters are exported through the netdev-genl qstats
interface. Map busy to tx-stop, csum_errors to rx-csum-bad, alloc_fail
to rx-alloc-fail.

get_base_stats() sums the queues between netdev->real_num_{rx,tx}_queues
and nic_dev->max_qps, matching the range the core does not sum itself.

./cli.py --spec netlink/specs/netdev.yaml\
 --dump qstats-get --json '{"ifindex": 30}'
[{'ifindex': 30,
  'rx-alloc-fail': 0,
  'rx-bytes': 13194720024,
  'rx-csum-bad': 0,
  'rx-packets': 10874477,
  'tx-bytes': 150086739354,
  'tx-hw-gso-bytes': 143674451028,
  'tx-hw-gso-packets': 2261382,
  'tx-hw-gso-wire-bytes': 150067172880,
  'tx-hw-gso-wire-packets': 99120804,
  'tx-packets': 99315841,
  'tx-stop': 0,
  'tx-wake': 0}]

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../huawei/hinic3/hinic3_netdev_ops.c         | 106 ++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index 621d8b12e247..63eb4189e319 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -5,6 +5,7 @@
 #include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <net/vxlan.h>
+#include <net/netdev_queues.h>
 
 #include "hinic3_hwif.h"
 #include "hinic3_nic_cfg.h"
@@ -857,7 +858,112 @@ static const struct net_device_ops hinic3_netdev_ops = {
 	.ndo_start_xmit       = hinic3_xmit_frame,
 };
 
+static void hinic3_get_queue_stats_rx(struct net_device *netdev, int i,
+				      struct netdev_queue_stats_rx *stats_rx)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_rxq_stats *rxq_stats;
+	struct hinic3_rxq *rxq;
+	unsigned int start;
+
+	if (unlikely(i < 0 || i >= nic_dev->max_qps))
+		return;
+
+	rxq = &nic_dev->rxqs[i];
+	rxq_stats = &rxq->rxq_stats;
+	do {
+		start = u64_stats_fetch_begin(&rxq_stats->syncp);
+		stats_rx->bytes = rxq_stats->bytes;
+		stats_rx->packets = rxq_stats->packets;
+		stats_rx->csum_bad = rxq_stats->csum_errors;
+		stats_rx->alloc_fail = rxq_stats->alloc_fail;
+	} while (u64_stats_fetch_retry(&rxq_stats->syncp, start));
+}
+
+static void hinic3_get_queue_stats_tx(struct net_device *netdev, int i,
+				      struct netdev_queue_stats_tx *stats_tx)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_txq_stats *txq_stats;
+	struct hinic3_txq *txq;
+	unsigned int start;
+
+	if (unlikely(i < 0 || i >= nic_dev->max_qps))
+		return;
+
+	txq = &nic_dev->txqs[i];
+	txq_stats = &txq->txq_stats;
+	do {
+		start = u64_stats_fetch_begin(&txq_stats->syncp);
+		stats_tx->bytes = txq_stats->bytes;
+		stats_tx->packets = txq_stats->packets;
+		stats_tx->stop = txq_stats->busy;
+		stats_tx->hw_gso_wire_packets = txq_stats->gso_wire_packets;
+		stats_tx->hw_gso_wire_bytes = txq_stats->gso_wire_bytes;
+		stats_tx->hw_gso_packets = txq_stats->gso_packets;
+		stats_tx->hw_gso_bytes = txq_stats->gso_bytes;
+		stats_tx->wake = txq_stats->wake;
+	} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
+}
+
+static void hinic3_get_base_stats(struct net_device *netdev,
+				  struct netdev_queue_stats_rx *stats_rx,
+				  struct netdev_queue_stats_tx *stats_tx)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	int i;
+
+	stats_rx->bytes = 0;
+	stats_rx->packets = 0;
+	stats_rx->csum_bad = 0;
+	stats_rx->alloc_fail = 0;
+	stats_tx->bytes = 0;
+	stats_tx->packets = 0;
+	stats_tx->stop = 0;
+	stats_tx->hw_gso_wire_packets = 0;
+	stats_tx->hw_gso_wire_bytes = 0;
+	stats_tx->hw_gso_packets = 0;
+	stats_tx->hw_gso_bytes = 0;
+	stats_tx->wake = 0;
+
+	/* Match the core: the base range starts at the active queue
+	 * count, not at q_params.num_qps, which can lag behind.
+	 */
+	for (i = netdev->real_num_rx_queues; i < nic_dev->max_qps; i++) {
+		struct netdev_queue_stats_rx rx = {0};
+
+		hinic3_get_queue_stats_rx(netdev, i, &rx);
+
+		stats_rx->bytes += rx.bytes;
+		stats_rx->packets += rx.packets;
+		stats_rx->csum_bad += rx.csum_bad;
+		stats_rx->alloc_fail += rx.alloc_fail;
+	}
+
+	for (i = netdev->real_num_tx_queues; i < nic_dev->max_qps; i++) {
+		struct netdev_queue_stats_tx tx = {0};
+
+		hinic3_get_queue_stats_tx(netdev, i, &tx);
+
+		stats_tx->bytes += tx.bytes;
+		stats_tx->packets += tx.packets;
+		stats_tx->stop += tx.stop;
+		stats_tx->hw_gso_wire_packets += tx.hw_gso_wire_packets;
+		stats_tx->hw_gso_wire_bytes += tx.hw_gso_wire_bytes;
+		stats_tx->hw_gso_packets += tx.hw_gso_packets;
+		stats_tx->hw_gso_bytes += tx.hw_gso_bytes;
+		stats_tx->wake += tx.wake;
+	}
+}
+
+static const struct netdev_stat_ops hinic3_stat_ops = {
+	.get_queue_stats_rx  = hinic3_get_queue_stats_rx,
+	.get_queue_stats_tx  = hinic3_get_queue_stats_tx,
+	.get_base_stats      = hinic3_get_base_stats,
+};
+
 void hinic3_set_netdev_ops(struct net_device *netdev)
 {
 	netdev->netdev_ops = &hinic3_netdev_ops;
+	netdev->stat_ops = &hinic3_stat_ops;
 }
-- 
2.43.0

