Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460010;
	b=qnvZSWs6E8yI7YE0dBc8aGXtsIUQ2JZ9SY0/dcyKjSU/Yuay2pNVg6HwsW3x76FwQlv/
	 2RN0AX6VCNjJqkvUBmH+BJpv5nOgJoDD7yn64Zt1zZtCeK0or+NfQs0cFXi8Yr+1NbHoI
	 FbwdadAuI2bB+Xn66eN0Htr9MKD+EsdQB7BIzyLTEhVdc7tD6CkePWogJgGkKinMlkeRG
	 picJD3wrJkgdgIsgU3AYEwGZVHxOHg2q54tc2D57PUNqDl43QTew226/nCjMWySnUnxn+
	 cHQldAJgIGlurKofbBfqI/m4KOddC0hkI4wamCRrDwLA0RU9jYpr6099119kGKGTshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460010;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CGEK4fzwdM4vprT54ZdPXB2UcV6/922NgoFm0rpl77s=;
	b=Ayv23w+I0Au+IjGtbFi0rWYmVt0F2KrrqdNc7/3Z4Mwa9OjXU6aAHnNOtoUv7eaibarT
	 +8uarlKBRz5aLEsSOUjvViKLuZ8ybnCCW/ag6s20WiykupTTc1YW8H7PGCZ/3CPG/nRuS
	 c7UFCUP8z1VqcJZ7BbK2BxEY4t428QOq9Y7/eXUVSajSKBOVjyypgNJ9fNB1zdLs+/MUD
	 1YJcy68wQIoD9n2JB2LNp4z3yGzSkrP76IFsa4k07h3NGD0oMWnUWjDjF1x5DbTKlbmIV
	 xUDZfPMHwCqn+DEZDxynKo1641CS5VEaMjR613eWd8uouiiEXghhI2IoPUdP09y7mwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=seZGW63+;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D565606A332;
	Sat,  5 Dec 2026 08:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D565606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=seZGW63+
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=CGEK4fzwdM4vprT54ZdPXB2UcV6/922NgoFm0rpl77s=;
	b=seZGW63+6KI1+eB5tU7lbxggevNiuOp8aYQZ3s6ASFjkNdOvXLq1Ja5UWrmOTDzBoVQvTBx+x
	tJVAwgPCUiAiXRQnpphhL0zA0Jtqp96+wmoF3qLVBdW1bzAEBV+1bt/DFSH/wpifOGewp0Lao+v
	o9TvAde7R3pFSIklDSydRWA=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jhMH527PyzmV7W;
	Sat,  5 Dec 2026 16:39:29 +0800 (CST)
Received: from dggpemr200008.china.huawei.com (unknown [7.185.36.59])
	by mail.maildlp.com (Postfix) with ESMTPS id 473B94058A;
	Sat,  5 Dec 2026 16:39:59 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200008.china.huawei.com (7.185.36.59) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Sat, 5 Dec 2026 16:39:59 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 16:39:56 +0800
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
Subject: [PATCH net-next v20 3/4] hinic3: Add per-queue netdev-genl stats
Date: Sat, 5 Dec 2026 16:39:02 +0800
Message-ID: <f70c942beb20693685e79a05fefb017732644594.1796460256.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796460256.git.gongfan1@huawei.com>
References: <cover.1796460256.git.gongfan1@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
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
 .../huawei/hinic3/hinic3_netdev_ops.c         | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index bc7b733e308b..9925c1337119 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -5,6 +5,7 @@
 #include <linux/if_vlan.h>
 #include <linux/netdevice.h>
 #include <net/vxlan.h>
+#include <net/netdev_queues.h>
 
 #include "hinic3_hwif.h"
 #include "hinic3_nic_cfg.h"
@@ -857,7 +858,95 @@ static const struct net_device_ops hinic3_netdev_ops = {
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
+		stats_rx->bytes = u64_stats_read(&rxq_stats->bytes);
+		stats_rx->packets = u64_stats_read(&rxq_stats->packets);
+		stats_rx->csum_bad = u64_stats_read(&rxq_stats->csum_errors);
+		stats_rx->alloc_fail = u64_stats_read(&rxq_stats->alloc_fail);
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
+		stats_tx->bytes = u64_stats_read(&txq_stats->bytes);
+		stats_tx->packets = u64_stats_read(&txq_stats->packets);
+		stats_tx->stop = u64_stats_read(&txq_stats->busy);
+		stats_tx->hw_gso_wire_packets =
+			u64_stats_read(&txq_stats->gso_wire_packets);
+		stats_tx->hw_gso_wire_bytes =
+			u64_stats_read(&txq_stats->gso_wire_bytes);
+		stats_tx->hw_gso_packets =
+			u64_stats_read(&txq_stats->gso_packets);
+		stats_tx->hw_gso_bytes =
+			u64_stats_read(&txq_stats->gso_bytes);
+		stats_tx->wake = u64_stats_read(&txq_stats->wake);
+	} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
+}
+
+static void hinic3_get_base_stats(struct net_device *netdev,
+				  struct netdev_queue_stats_rx *stats_rx,
+				  struct netdev_queue_stats_tx *stats_tx)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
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
+	netdev_stat_queue_sum(netdev,
+			      netdev->real_num_rx_queues, nic_dev->max_qps,
+			      stats_rx,
+			      netdev->real_num_tx_queues, nic_dev->max_qps,
+			      stats_tx);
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

