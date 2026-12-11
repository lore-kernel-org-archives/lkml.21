Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977307;
	b=ZLTyXpgwp3prr4xZd6VkojpeqJCG3xrWwKgNW5JrkObMjFvDjzFYtD5M4VehudbauEgr
	 jg+GEHz0cj9M0g+BdUqyp9wNc1n8V6EREQzkzXJenk6vNfYynuKVGoxRddhGOOWVK3hh0
	 A4WCRx6wzG9QIj8dtu25ZII+kFqZhEQprtpIC2HKkhE0VMDSxvJmHtsidkhlo9po6vUA8
	 Elb8OYPV6l+jGORoByivO7SrNwFa/pHbeFt2iwYmA/aBGNo635AQxxDqf3mahVaxvq+Ij
	 5yyjrTHweBjxTydmCH8Ed67tHvDawGGHAQ2DUv0gUaBfTROLaNBY29ix6EkmT49J3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977307;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=cyIeTJUGWNvvHmE29Ev/4l3sYkrGU39/+NwR/1TKTo8=;
	b=lMvzbNVTonuY/T7h6p2Nlww9FR0oD9b8KHSsnRsgkwngmCgsHsvm9TlZA2WLfGrgw2Zr
	 bEJ/R1RBQtq+yInpEON7PnPvFEZrjlfDhfCghWkjkAqHMRVQwAOeTiDPh0lFveAMgB4ty
	 TOoVA4oCeRsx8qoxHXsWNA04u3gpx2xDmXWoQgE8o77e4R3jemFcFiuVeFe+G/UeNfuVm
	 D4XzPVTyMV1qWJkPHCWm2NHgQfjlWJ+x8BJd4Ivx/IBJium4Fz95oy39osNS7oMfkGCWb
	 dtRvUF7QBmMNWQEW6L8flcfpQezM8876bUdUkhuXCC32XSN+Kuv3edMB6EnFHENIZTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Wou4oysx;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBADF60A260B;
	Fri, 11 Dec 2026 08:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBADF60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=Wou4oysx
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=cyIeTJUGWNvvHmE29Ev/4l3sYkrGU39/+NwR/1TKTo8=;
	b=Wou4oysxgu5lxXkjawTOC6vmCsyWS2jSV6cl7ncVMVjC7pfzpPekK6/4ewpbnfG5/oiaMln2K
	r3r0zMdFH2nPkMpR3T9TosHLbYXS5TQ5jHzej20EHYhJlVMuBNypy60opg6hzxAfXp1jllGaRLW
	3f+K9hxPnXq3Hi2YZX5dHzM=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jm2Z14p1qz1K99l;
	Fri, 11 Dec 2026 16:20:09 +0800 (CST)
Received: from dggpemr100008.china.huawei.com (unknown [7.185.36.32])
	by mail.maildlp.com (Postfix) with ESMTPS id D65FF40572;
	Fri, 11 Dec 2026 16:21:38 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100008.china.huawei.com (7.185.36.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 16:21:38 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 16:21:36 +0800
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
Subject: [PATCH net-next v21 1/4] hinic3: Add ethtool statistic ops part(1/2)
Date: Fri, 11 Dec 2026 16:21:26 +0800
Message-ID: <a0eb231fad1207f9be5481af7af9f1c335ff5b31.1796977631.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796977631.git.gongfan1@huawei.com>
References: <cover.1796977631.git.gongfan1@huawei.com>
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

This commit adds per-queue TX/RX software counters and firmware-backed
vport and physical port statistics to the hinic3 driver. It implements
the .get_strings, .get_sset_count and .get_ethtool_stats callbacks so
these can be read with ethtool -S.

TX packet/byte counters are updated from hinic3_tx_poll() when the
device completes the descriptors, so in-flight and flushed skbs are
not reported as sent.  tx-stop is counted only when the queue is
really stopped, using the return value of netif_subqueue_try_stop()
and netif_subqueue_maybe_stop().

TX packets and bytes are counted as wire packets and wire bytes.  For
GSO skbs the driver precomputes the number of segments the device will
send: the hardware raises an MSS below HINIC3_TX_MSS_MIN, so the count
is ceil(payload / max(gso_size, HINIC3_TX_MSS_MIN)).  The repeated TCP
header length is added to the byte count, and the segment count is
clamped to at least one.

Hardware checksum failures are no longer added to
rtnl_link_stats64.rx_errors; they are reported through the standard
rx-csum-bad qstats instead, so rtnl rx-errors keeps only the
non-checksum receive errors.

hinic3_rx_poll() is also the first writer of rxq_stats.packets and
rxq_stats.bytes.  This makes hinic3_net_dim() sample real traffic and
therefore changes the default adaptive RX coalescing behavior; before
this patch DIM was sampling zeros.  The RX byte count uses the
coalesced pkt_len plus the (num_lro - 1) repeated L2/L3/L4 headers,
while the packet count uses num_lro, so packets and bytes follow the
same wire-packet rule.

The per-queue counters are stored as u64_stats_t and accessed with the
u64_stats helpers, so the xmit/NAPI writers and the stats readers do
not race on 64-bit, where u64_stats_sync is a no-op.

HINIC3 currently depends on 64BIT.  On 64-bit u64_stats_sync is a no-op
and u64_stats_t is atomic, so the disjoint submit/completion counters do
not race.  A separate syncp would only be needed if 32-bit support is
added; it is intentionally left as a follow-up.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_ethtool.c   | 255 ++++++++++++++++++
 .../ethernet/huawei/hinic3/hinic3_hw_intf.h   |  11 +
 .../net/ethernet/huawei/hinic3/hinic3_irq.c   |   5 +-
 .../huawei/hinic3/hinic3_mgmt_interface.h     |  37 +++
 .../huawei/hinic3/hinic3_netdev_ops.c         |  15 +-
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.c   |  64 +++++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.h   | 108 ++++++++
 .../net/ethernet/huawei/hinic3/hinic3_rx.c    |  97 +++++--
 .../net/ethernet/huawei/hinic3/hinic3_rx.h    |  24 +-
 .../net/ethernet/huawei/hinic3/hinic3_tx.c    | 195 +++++++++++---
 .../net/ethernet/huawei/hinic3/hinic3_tx.h    |  29 +-
 11 files changed, 762 insertions(+), 78 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
index 90fc16288de9..ad8d4cd03003 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
@@ -13,8 +13,11 @@
 
 #include "hinic3_lld.h"
 #include "hinic3_hw_comm.h"
+#include "hinic3_hwif.h"
 #include "hinic3_nic_dev.h"
 #include "hinic3_nic_cfg.h"
+#include "hinic3_tx.h"
+#include "hinic3_rx.h"
 
 #define HINIC3_MGMT_VERSION_MAX_LEN     32
 
@@ -409,6 +412,255 @@ hinic3_get_link_ksettings(struct net_device *netdev,
 	return 0;
 }
 
+struct hinic3_stats {
+	char name[ETH_GSTRING_LEN];
+	int  offset;
+};
+
+#define HINIC3_U64_STAT_SIZE_CHECK(type, member) \
+	BUILD_BUG_ON_ZERO(sizeof_field(type, member) != sizeof(u64))
+#define HINIC3_QSTAT_SIZE_CHECK(type, member) \
+	BUILD_BUG_ON_ZERO(sizeof_field(type, member) != sizeof(u64_stats_t))
+
+#define HINIC3_FUNC_STAT(_stat_item) {	\
+	.name   = #_stat_item, \
+	.offset = offsetof(struct l2nic_vport_stats, _stat_item) \
+		  + 0 * HINIC3_U64_STAT_SIZE_CHECK(struct l2nic_vport_stats, \
+						   _stat_item) \
+}
+
+static struct hinic3_stats hinic3_function_stats[] = {
+	HINIC3_FUNC_STAT(tx_unicast_pkts_vport),
+	HINIC3_FUNC_STAT(tx_unicast_bytes_vport),
+	HINIC3_FUNC_STAT(tx_broadcast_pkts_vport),
+	HINIC3_FUNC_STAT(tx_broadcast_bytes_vport),
+
+	HINIC3_FUNC_STAT(rx_unicast_pkts_vport),
+	HINIC3_FUNC_STAT(rx_unicast_bytes_vport),
+	HINIC3_FUNC_STAT(rx_broadcast_pkts_vport),
+	HINIC3_FUNC_STAT(rx_broadcast_bytes_vport),
+};
+
+#define HINIC3_PORT_STAT(_stat_item) { \
+	.name   = #_stat_item, \
+	.offset = offsetof(struct mag_cmd_port_stats, _stat_item) \
+		  + 0 * HINIC3_U64_STAT_SIZE_CHECK(struct mag_cmd_port_stats, \
+						   _stat_item) \
+}
+
+static struct hinic3_stats hinic3_port_stats[] = {
+	HINIC3_PORT_STAT(mac_tx_fragment_pkts),
+	HINIC3_PORT_STAT(mac_tx_undersize_pkts),
+	HINIC3_PORT_STAT(mac_tx_undermin_pkts),
+	HINIC3_PORT_STAT(mac_tx_jabber_bad_pkts),
+	HINIC3_PORT_STAT(mac_tx_jabber_good_pkts),
+	HINIC3_PORT_STAT(mac_tx_oversize_pkts),
+	HINIC3_PORT_STAT(mac_tx_ieee_jabber_pkts),
+	HINIC3_PORT_STAT(mac_tx_bad_pkts),
+	HINIC3_PORT_STAT(mac_tx_bad_octs),
+	HINIC3_PORT_STAT(mac_tx_err_all_pkts),
+	HINIC3_PORT_STAT(mac_tx_from_app_good_pkts),
+	HINIC3_PORT_STAT(mac_tx_from_app_bad_pkts),
+
+	HINIC3_PORT_STAT(mac_rx_undermin_pkts),
+	HINIC3_PORT_STAT(mac_rx_jabber_good_pkts),
+	HINIC3_PORT_STAT(mac_rx_ieee_jabber_pkts),
+	HINIC3_PORT_STAT(mac_rx_bad_pkts),
+	HINIC3_PORT_STAT(mac_rx_bad_octs),
+	HINIC3_PORT_STAT(mac_rx_send_app_good_pkts),
+	HINIC3_PORT_STAT(mac_rx_send_app_bad_pkts),
+	HINIC3_PORT_STAT(mac_rx_unfilter_pkts),
+};
+
+#define HINIC3_TXQ_STAT(_stat_item) { \
+	.name   = "txq%d_"#_stat_item, \
+	.offset = offsetof(struct hinic3_txq_stats, _stat_item) \
+		  + 0 * HINIC3_QSTAT_SIZE_CHECK(struct hinic3_txq_stats, \
+						_stat_item) \
+}
+
+#define HINIC3_RXQ_STAT(_stat_item) { \
+	.name   = "rxq%d_"#_stat_item, \
+	.offset = offsetof(struct hinic3_rxq_stats, _stat_item) \
+		  + 0 * HINIC3_QSTAT_SIZE_CHECK(struct hinic3_rxq_stats, \
+						_stat_item) \
+}
+
+static struct hinic3_stats hinic3_tx_queue_stats[] = {
+	HINIC3_TXQ_STAT(skb_pad_err),
+	HINIC3_TXQ_STAT(offload_err),
+	HINIC3_TXQ_STAT(map_frag_err),
+	HINIC3_TXQ_STAT(unknown_tunnel_pkt),
+};
+
+static struct hinic3_stats hinic3_rx_queue_stats[] = {
+	HINIC3_RXQ_STAT(other_errors),
+	HINIC3_RXQ_STAT(rx_buf_empty),
+};
+
+static u16 hinic3_get_hw_stats_strings(struct hinic3_nic_dev *nic_dev, u8 *p)
+{
+	u16 i, cnt = 0;
+
+	for (i = 0; i < ARRAY_SIZE(hinic3_function_stats); i++) {
+		ethtool_puts(&p, hinic3_function_stats[i].name);
+		cnt++;
+	}
+
+	if (!HINIC3_IS_VF(nic_dev->hwdev)) {
+		for (i = 0; i < ARRAY_SIZE(hinic3_port_stats); i++) {
+			ethtool_puts(&p, hinic3_port_stats[i].name);
+			cnt++;
+		}
+	}
+
+	return cnt;
+}
+
+static void hinic3_get_qp_stats_strings(struct hinic3_nic_dev *nic_dev, u8 *p)
+{
+	u16 i, j;
+
+	for (i = 0; i < nic_dev->max_qps; i++) {
+		for (j = 0; j < ARRAY_SIZE(hinic3_tx_queue_stats); j++)
+			ethtool_sprintf(&p,
+					hinic3_tx_queue_stats[j].name, i);
+	}
+
+	for (i = 0; i < nic_dev->max_qps; i++) {
+		for (j = 0; j < ARRAY_SIZE(hinic3_rx_queue_stats); j++)
+			ethtool_sprintf(&p,
+					hinic3_rx_queue_stats[j].name, i);
+	}
+}
+
+static void hinic3_get_strings(struct net_device *netdev,
+			       u32 stringset, u8 *data)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	u16 offset;
+
+	switch (stringset) {
+	case ETH_SS_STATS:
+		offset = hinic3_get_hw_stats_strings(nic_dev, data);
+		hinic3_get_qp_stats_strings(nic_dev,
+					    data + offset * ETH_GSTRING_LEN);
+
+		break;
+	}
+}
+
+static int hinic3_get_sset_count(struct net_device *netdev, int sset)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	int count, q_num;
+
+	switch (sset) {
+	case ETH_SS_STATS:
+		q_num = nic_dev->max_qps;
+		count = ARRAY_SIZE(hinic3_function_stats) +
+			(ARRAY_SIZE(hinic3_tx_queue_stats) +
+			 ARRAY_SIZE(hinic3_rx_queue_stats)) *
+			q_num;
+
+		if (!HINIC3_IS_VF(nic_dev->hwdev))
+			count += ARRAY_SIZE(hinic3_port_stats);
+
+		return count;
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
+static u16 hinic3_get_ethtool_port_stats(struct net_device *netdev, u64 *data)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct mag_cmd_port_stats *ps;
+	u16 i = 0, j;
+	char *p;
+	int err;
+
+	ps = kmalloc_obj(*ps);
+	if (!ps)
+		goto err_zero_stats;
+
+	err = hinic3_get_phy_port_stats(nic_dev->hwdev, ps);
+	if (err) {
+		kfree(ps);
+		netdev_err_once(netdev, "Failed to get port stats from fw\n");
+		goto err_zero_stats;
+	}
+
+	for (j = 0; j < ARRAY_SIZE(hinic3_port_stats); j++, i++) {
+		p = (char *)ps + hinic3_port_stats[j].offset;
+		data[i] = le64_to_cpu(*(__le64 *)p);
+	}
+
+	kfree(ps);
+
+	return i;
+
+err_zero_stats:
+	memset(&data[i], 0, ARRAY_SIZE(hinic3_port_stats) * sizeof(*data));
+
+	return i + ARRAY_SIZE(hinic3_port_stats);
+}
+
+static void hinic3_get_drv_queue_stats(struct net_device *netdev, u64 *data)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_txq_stats txq_stats = {};
+	struct hinic3_rxq_stats rxq_stats = {};
+	u16 i = 0, j, qid;
+	char *p;
+
+	for (qid = 0; qid < nic_dev->max_qps; qid++) {
+		hinic3_txq_get_stats(&nic_dev->txqs[qid], &txq_stats);
+		for (j = 0; j < ARRAY_SIZE(hinic3_tx_queue_stats); j++, i++) {
+			p = (char *)&txq_stats +
+			    hinic3_tx_queue_stats[j].offset;
+			data[i] = u64_stats_read((const u64_stats_t *)p);
+		}
+	}
+
+	i = nic_dev->max_qps * ARRAY_SIZE(hinic3_tx_queue_stats);
+	for (qid = 0; qid < nic_dev->max_qps; qid++) {
+		hinic3_rxq_get_stats(&nic_dev->rxqs[qid], &rxq_stats);
+		for (j = 0; j < ARRAY_SIZE(hinic3_rx_queue_stats); j++, i++) {
+			p = (char *)&rxq_stats +
+			    hinic3_rx_queue_stats[j].offset;
+			data[i] = u64_stats_read((const u64_stats_t *)p);
+		}
+	}
+}
+
+static void hinic3_get_ethtool_stats(struct net_device *netdev,
+				     struct ethtool_stats *stats, u64 *data)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct l2nic_vport_stats vport_stats = {};
+	u16 i = 0, j;
+	char *p;
+	int err;
+
+	err = hinic3_get_vport_stats(nic_dev->hwdev,
+				     hinic3_global_func_id(nic_dev->hwdev),
+				     &vport_stats);
+	if (err)
+		netdev_err_once(netdev,
+				"Failed to get function stats from fw\n");
+
+	for (j = 0; j < ARRAY_SIZE(hinic3_function_stats); j++, i++) {
+		p = (char *)&vport_stats + hinic3_function_stats[j].offset;
+		data[i] = le64_to_cpu(*(__le64 *)p);
+	}
+
+	if (!HINIC3_IS_VF(nic_dev->hwdev))
+		i += hinic3_get_ethtool_port_stats(netdev, data + i);
+
+	hinic3_get_drv_queue_stats(netdev, data + i);
+}
+
 static const struct ethtool_ops hinic3_ethtool_ops = {
 	.supported_coalesce_params      = ETHTOOL_COALESCE_USECS |
 					  ETHTOOL_COALESCE_PKT_RATE_RX_USECS,
@@ -417,6 +669,9 @@ static const struct ethtool_ops hinic3_ethtool_ops = {
 	.get_msglevel                   = hinic3_get_msglevel,
 	.set_msglevel                   = hinic3_set_msglevel,
 	.get_link                       = ethtool_op_get_link,
+	.get_strings                    = hinic3_get_strings,
+	.get_sset_count                 = hinic3_get_sset_count,
+	.get_ethtool_stats              = hinic3_get_ethtool_stats,
 };
 
 void hinic3_set_ethtool_ops(struct net_device *netdev)
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_hw_intf.h b/drivers/net/ethernet/huawei/hinic3/hinic3_hw_intf.h
index cfc9daa3034f..6b0f486ba590 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_hw_intf.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_hw_intf.h
@@ -53,6 +53,17 @@ static inline void mgmt_msg_params_init_default(struct mgmt_msg_params *msg_para
 	msg_params->timeout_ms = 0;
 }
 
+static inline void
+mgmt_msg_params_init_in_out(struct mgmt_msg_params *msg_params, void *in_buf,
+			    void *out_buf, u32 in_buf_size, u32 out_buf_size)
+{
+	msg_params->buf_in = in_buf;
+	msg_params->buf_out = out_buf;
+	msg_params->in_size = in_buf_size;
+	msg_params->expected_out_size = out_buf_size;
+	msg_params->timeout_ms = 0;
+}
+
 enum cfg_cmd {
 	CFG_CMD_GET_DEV_CAP = 0,
 };
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_irq.c b/drivers/net/ethernet/huawei/hinic3/hinic3_irq.c
index 4ff5c97639e8..2ee7eb26d107 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_irq.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_irq.c
@@ -24,8 +24,9 @@ static void hinic3_net_dim(struct hinic3_nic_dev *nic_dev,
 	    !nic_dev->adaptive_rx_coal)
 		return;
 
-	dim_update_sample(irq_cfg->total_events, rxq->rxq_stats.packets,
-			  rxq->rxq_stats.bytes, &sample);
+	dim_update_sample(irq_cfg->total_events,
+			  u64_stats_read(&rxq->rxq_stats.packets),
+			  u64_stats_read(&rxq->rxq_stats.bytes), &sample);
 	net_dim(&rxq->dim, &sample);
 }
 
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_mgmt_interface.h b/drivers/net/ethernet/huawei/hinic3/hinic3_mgmt_interface.h
index c5bca3c4af96..a2fe66a40b3f 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_mgmt_interface.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_mgmt_interface.h
@@ -143,6 +143,41 @@ struct l2nic_cmd_set_dcb_state {
 	u8                   rsvd[7];
 };
 
+struct l2nic_port_stats_info {
+	struct mgmt_msg_head msg_head;
+	u16                  func_id;
+	u16                  rsvd1;
+};
+
+struct l2nic_vport_stats {
+	__le64 tx_unicast_pkts_vport;
+	__le64 tx_unicast_bytes_vport;
+	__le64 tx_multicast_pkts_vport;
+	__le64 tx_multicast_bytes_vport;
+	__le64 tx_broadcast_pkts_vport;
+	__le64 tx_broadcast_bytes_vport;
+
+	__le64 rx_unicast_pkts_vport;
+	__le64 rx_unicast_bytes_vport;
+	__le64 rx_multicast_pkts_vport;
+	__le64 rx_multicast_bytes_vport;
+	__le64 rx_broadcast_pkts_vport;
+	__le64 rx_broadcast_bytes_vport;
+
+	__le64 tx_discard_vport;
+	__le64 rx_discard_vport;
+	__le64 tx_err_vport;
+	__le64 rx_err_vport;
+};
+
+struct l2nic_cmd_vport_stats {
+	struct mgmt_msg_head     msg_head;
+	u32                      stats_size;
+	u32                      rsvd1;
+	struct l2nic_vport_stats stats;
+	u64                      rsvd2[6];
+};
+
 struct l2nic_cmd_lro_config {
 	struct mgmt_msg_head msg_head;
 	u16                  func_id;
@@ -234,6 +269,7 @@ enum l2nic_cmd {
 	L2NIC_CMD_SET_VPORT_ENABLE    = 6,
 	L2NIC_CMD_SET_RX_MODE         = 7,
 	L2NIC_CMD_SET_SQ_CI_ATTR      = 8,
+	L2NIC_CMD_GET_VPORT_STAT      = 9,
 	L2NIC_CMD_CLEAR_QP_RESOURCE   = 11,
 	L2NIC_CMD_CFG_RX_LRO          = 13,
 	L2NIC_CMD_CFG_LRO_TIMER       = 14,
@@ -272,6 +308,7 @@ enum mag_cmd {
 	MAG_CMD_SET_PORT_ENABLE = 6,
 	MAG_CMD_GET_LINK_STATUS = 7,
 
+	MAG_CMD_GET_PORT_STAT   = 151,
 	MAG_CMD_GET_PORT_INFO   = 153,
 };
 
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
index 943310274a69..bc7b733e308b 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
@@ -800,9 +800,9 @@ static void hinic3_get_stats64(struct net_device *netdev,
 		txq_stats = &txq->txq_stats;
 		do {
 			start = u64_stats_fetch_begin(&txq_stats->syncp);
-			bytes = txq_stats->bytes;
-			packets = txq_stats->packets;
-			dropped = txq_stats->dropped;
+			bytes = u64_stats_read(&txq_stats->bytes);
+			packets = u64_stats_read(&txq_stats->packets);
+			dropped = u64_stats_read(&txq_stats->dropped);
 		} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
 		stats->tx_packets += packets;
 		stats->tx_bytes   += bytes;
@@ -814,11 +814,10 @@ static void hinic3_get_stats64(struct net_device *netdev,
 		rxq_stats = &rxq->rxq_stats;
 		do {
 			start = u64_stats_fetch_begin(&rxq_stats->syncp);
-			bytes = rxq_stats->bytes;
-			packets = rxq_stats->packets;
-			errors = rxq_stats->csum_errors +
-				 rxq_stats->other_errors;
-			dropped = rxq_stats->dropped;
+			bytes = u64_stats_read(&rxq_stats->bytes);
+			packets = u64_stats_read(&rxq_stats->packets);
+			errors = u64_stats_read(&rxq_stats->other_errors);
+			dropped = u64_stats_read(&rxq_stats->dropped);
 		} while (u64_stats_fetch_retry(&rxq_stats->syncp, start));
 		stats->rx_packets += packets;
 		stats->rx_bytes   += bytes;
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
index de5a7984d2cb..e4a3fa6fb8db 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
@@ -738,3 +738,67 @@ int hinic3_get_pause_info(struct hinic3_nic_dev *nic_dev,
 	return hinic3_cfg_hw_pause(nic_dev->hwdev, MGMT_MSG_CMD_OP_GET,
 				   nic_pause);
 }
+
+int hinic3_get_vport_stats(struct hinic3_hwdev *hwdev, u16 func_id,
+			   struct l2nic_vport_stats *stats)
+{
+	struct l2nic_cmd_vport_stats vport_stats = {};
+	struct l2nic_port_stats_info stats_info = {};
+	struct mgmt_msg_params msg_params = {};
+	int err;
+
+	stats_info.func_id = func_id;
+
+	mgmt_msg_params_init_in_out(&msg_params, &stats_info, &vport_stats,
+				    sizeof(stats_info), sizeof(vport_stats));
+
+	err = hinic3_send_mbox_to_mgmt(hwdev, MGMT_MOD_L2NIC,
+				       L2NIC_CMD_GET_VPORT_STAT, &msg_params);
+
+	if (err || vport_stats.msg_head.status) {
+		dev_err_once(hwdev->dev,
+			     "Failed to get function statistics, err: %d, status: 0x%x\n",
+			     err, vport_stats.msg_head.status);
+		return -EFAULT;
+	}
+
+	memcpy(stats, &vport_stats.stats, sizeof(*stats));
+
+	return 0;
+}
+
+int hinic3_get_phy_port_stats(struct hinic3_hwdev *hwdev,
+			      struct mag_cmd_port_stats *stats)
+{
+	struct mag_cmd_get_port_stats_in ps_in = {};
+	struct mag_cmd_get_port_stats_out *ps_out;
+	struct mgmt_msg_params msg_params = {};
+	int err;
+
+	ps_out = kzalloc_obj(*ps_out);
+	if (!ps_out)
+		return -ENOMEM;
+
+	ps_in.port_id = hinic3_physical_port_id(hwdev);
+
+	mgmt_msg_params_init_in_out(&msg_params, &ps_in, ps_out,
+				    sizeof(ps_in), sizeof(*ps_out));
+
+	err = hinic3_send_mbox_to_mgmt(hwdev, MGMT_MOD_HILINK,
+				       MAG_CMD_GET_PORT_STAT, &msg_params);
+
+	if (err || ps_out->head.status) {
+		dev_err_once(hwdev->dev,
+			     "Failed to get port statistics, err: %d, status: 0x%x\n",
+			     err, ps_out->head.status);
+		err = -EFAULT;
+		goto out;
+	}
+
+	memcpy(stats, &ps_out->counter, sizeof(*stats));
+
+out:
+	kfree(ps_out);
+
+	return err;
+}
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
index 5d52202a8d4e..bcfdc8c7367d 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
@@ -129,6 +129,110 @@ struct mag_cmd_get_xsfp_present {
 	u8                   rsvd[2];
 };
 
+struct mag_cmd_port_stats {
+	__le64 mac_tx_fragment_pkts;
+	__le64 mac_tx_undersize_pkts;
+	__le64 mac_tx_undermin_pkts;
+	__le64 mac_tx_64_oct_pkts;
+	__le64 mac_tx_65_127_oct_pkts;
+	__le64 mac_tx_128_255_oct_pkts;
+	__le64 mac_tx_256_511_oct_pkts;
+	__le64 mac_tx_512_1023_oct_pkts;
+	__le64 mac_tx_1024_1518_oct_pkts;
+	__le64 mac_tx_1519_2047_oct_pkts;
+	__le64 mac_tx_2048_4095_oct_pkts;
+	__le64 mac_tx_4096_8191_oct_pkts;
+	__le64 mac_tx_8192_9216_oct_pkts;
+	__le64 mac_tx_9217_12287_oct_pkts;
+	__le64 mac_tx_12288_16383_oct_pkts;
+	__le64 mac_tx_jabber_bad_pkts;
+	__le64 mac_tx_jabber_good_pkts;
+	__le64 mac_tx_oversize_pkts;
+	__le64 mac_tx_ieee_jabber_pkts;
+	__le64 mac_tx_bad_pkts;
+	__le64 mac_tx_bad_octs;
+	__le64 mac_tx_good_pkts;
+	__le64 mac_tx_good_octs;
+	__le64 mac_tx_total_pkts;
+	__le64 mac_tx_total_octs;
+	__le64 mac_tx_uni_pkts;
+	__le64 mac_tx_multi_pkts;
+	__le64 mac_tx_broad_pkts;
+	__le64 mac_tx_pause_pkts;
+	__le64 mac_tx_pfc_pkts;
+	__le64 mac_tx_pfc_pri0_pkts;
+	__le64 mac_tx_pfc_pri1_pkts;
+	__le64 mac_tx_pfc_pri2_pkts;
+	__le64 mac_tx_pfc_pri3_pkts;
+	__le64 mac_tx_pfc_pri4_pkts;
+	__le64 mac_tx_pfc_pri5_pkts;
+	__le64 mac_tx_pfc_pri6_pkts;
+	__le64 mac_tx_pfc_pri7_pkts;
+	__le64 mac_tx_control_pkts;
+	__le64 mac_tx_err_all_pkts;
+	__le64 mac_tx_from_app_good_pkts;
+	__le64 mac_tx_from_app_bad_pkts;
+
+	__le64 mac_rx_fragment_pkts;
+	__le64 mac_rx_undersize_pkts;
+	__le64 mac_rx_undermin_pkts;
+	__le64 mac_rx_64_oct_pkts;
+	__le64 mac_rx_65_127_oct_pkts;
+	__le64 mac_rx_128_255_oct_pkts;
+	__le64 mac_rx_256_511_oct_pkts;
+	__le64 mac_rx_512_1023_oct_pkts;
+	__le64 mac_rx_1024_1518_oct_pkts;
+	__le64 mac_rx_1519_2047_oct_pkts;
+	__le64 mac_rx_2048_4095_oct_pkts;
+	__le64 mac_rx_4096_8191_oct_pkts;
+	__le64 mac_rx_8192_9216_oct_pkts;
+	__le64 mac_rx_9217_12287_oct_pkts;
+	__le64 mac_rx_12288_16383_oct_pkts;
+	__le64 mac_rx_jabber_bad_pkts;
+	__le64 mac_rx_jabber_good_pkts;
+	__le64 mac_rx_oversize_pkts;
+	__le64 mac_rx_ieee_jabber_pkts;
+	__le64 mac_rx_bad_pkts;
+	__le64 mac_rx_bad_octs;
+	__le64 mac_rx_good_pkts;
+	__le64 mac_rx_good_octs;
+	__le64 mac_rx_total_pkts;
+	__le64 mac_rx_total_octs;
+	__le64 mac_rx_uni_pkts;
+	__le64 mac_rx_multi_pkts;
+	__le64 mac_rx_broad_pkts;
+	__le64 mac_rx_pause_pkts;
+	__le64 mac_rx_pfc_pkts;
+	__le64 mac_rx_pfc_pri0_pkts;
+	__le64 mac_rx_pfc_pri1_pkts;
+	__le64 mac_rx_pfc_pri2_pkts;
+	__le64 mac_rx_pfc_pri3_pkts;
+	__le64 mac_rx_pfc_pri4_pkts;
+	__le64 mac_rx_pfc_pri5_pkts;
+	__le64 mac_rx_pfc_pri6_pkts;
+	__le64 mac_rx_pfc_pri7_pkts;
+	__le64 mac_rx_control_pkts;
+	__le64 mac_rx_sym_err_pkts;
+	__le64 mac_rx_fcs_err_pkts;
+	__le64 mac_rx_send_app_good_pkts;
+	__le64 mac_rx_send_app_bad_pkts;
+	__le64 mac_rx_unfilter_pkts;
+};
+
+struct mag_cmd_get_port_stats_in {
+	struct mgmt_msg_head head;
+
+	u8                   port_id;
+	u8                   rsvd0[3];
+};
+
+struct mag_cmd_get_port_stats_out {
+	struct mgmt_msg_head      head;
+
+	struct mag_cmd_port_stats counter;
+	u64                       rsvd1[15];
+};
+
 enum link_err_type {
 	LINK_ERR_MODULE_UNRECOGENIZED,
 	LINK_ERR_NUM,
@@ -215,4 +319,8 @@ int hinic3_del_vlan(struct hinic3_hwdev *hwdev, u16 vlan_id, u16 func_id);
 int hinic3_get_pause_info(struct hinic3_nic_dev *nic_dev,
 			  struct hinic3_nic_pause_config *nic_pause);
 
+int hinic3_get_vport_stats(struct hinic3_hwdev *hwdev, u16 func_id,
+			   struct l2nic_vport_stats *stats);
+int hinic3_get_phy_port_stats(struct hinic3_hwdev *hwdev,
+			      struct mag_cmd_port_stats *stats);
 #endif
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
index ad6b65fce9c9..4d1fac0de9e5 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.c
@@ -28,25 +28,26 @@
 
 #define HINIC3_LRO_PKT_HDR_LEN_IPV4     66
 #define HINIC3_LRO_PKT_HDR_LEN_IPV6     86
+/* Fixed L2/L3/L4 header estimate, matching the older hinic driver.
+ * The per-segment error is small; computing eth_get_headlen() on the
+ * completion path would add per-packet cost for every LRO segment.
+ */
 #define HINIC3_LRO_PKT_HDR_LEN(cqe) \
-	(RQ_CQE_OFFOLAD_TYPE_GET((cqe)->offload_type, IP_TYPE) == \
+	(RQ_CQE_OFFOLAD_TYPE_GET(le32_to_cpu((cqe)->offload_type), IP_TYPE) == \
 	 HINIC3_RX_IPV6_PKT ? HINIC3_LRO_PKT_HDR_LEN_IPV6 : \
 	 HINIC3_LRO_PKT_HDR_LEN_IPV4)
 
 static void hinic3_rxq_clean_stats(struct hinic3_rxq_stats *rxq_stats)
 {
 	u64_stats_update_begin(&rxq_stats->syncp);
-	rxq_stats->bytes = 0;
-	rxq_stats->packets = 0;
-	rxq_stats->errors = 0;
-	rxq_stats->csum_errors = 0;
-	rxq_stats->other_errors = 0;
-	rxq_stats->dropped = 0;
-	rxq_stats->rx_buf_empty = 0;
-
-	rxq_stats->alloc_skb_err = 0;
-	rxq_stats->alloc_rx_buf_err = 0;
-	rxq_stats->restore_drop_sge = 0;
+	u64_stats_set(&rxq_stats->bytes, 0);
+	u64_stats_set(&rxq_stats->packets, 0);
+	u64_stats_set(&rxq_stats->errors, 0);
+	u64_stats_set(&rxq_stats->csum_errors, 0);
+	u64_stats_set(&rxq_stats->other_errors, 0);
+	u64_stats_set(&rxq_stats->dropped, 0);
+	u64_stats_set(&rxq_stats->rx_buf_empty, 0);
+	u64_stats_set(&rxq_stats->alloc_fail, 0);
 	u64_stats_update_end(&rxq_stats->syncp);
 }
 
@@ -147,6 +148,8 @@ static u32 hinic3_rx_fill_buffers(struct hinic3_rxq *rxq)
 {
 	u32 i, free_wqebbs = rxq->delta - 1;
 	struct hinic3_rx_info *rx_info;
+	struct u64_stats_sync *syncp;
+	unsigned long flags;
 	dma_addr_t dma_addr;
 	int err;
 
@@ -155,8 +158,13 @@ static u32 hinic3_rx_fill_buffers(struct hinic3_rxq *rxq)
 
 		err = rx_alloc_mapped_page(rxq->page_pool, rx_info,
 					   rxq->buf_len);
-		if (unlikely(err))
+		if (unlikely(err)) {
+			syncp = &rxq->rxq_stats.syncp;
+			flags = u64_stats_update_begin_irqsave(syncp);
+			u64_stats_inc(&rxq->rxq_stats.alloc_fail);
+			u64_stats_update_end_irqrestore(syncp, flags);
 			break;
+		}
 
 		dma_addr = page_pool_get_dma_addr(rx_info->page) +
 			rx_info->page_offset;
@@ -170,6 +178,11 @@ static u32 hinic3_rx_fill_buffers(struct hinic3_rxq *rxq)
 				rxq->next_to_update << HINIC3_NORMAL_RQ_WQE);
 		rxq->delta -= i;
 		rxq->next_to_alloc = rxq->next_to_update;
+	} else if (free_wqebbs == rxq->q_depth - 1) {
+		syncp = &rxq->rxq_stats.syncp;
+		flags = u64_stats_update_begin_irqsave(syncp);
+		u64_stats_inc(&rxq->rxq_stats.rx_buf_empty);
+		u64_stats_update_end_irqrestore(syncp, flags);
 	}
 
 	return i;
@@ -328,8 +341,25 @@ static void hinic3_rx_csum(struct hinic3_rxq *rxq, u32 offload_type,
 	u32 ip_type = RQ_CQE_OFFOLAD_TYPE_GET(offload_type, IP_TYPE);
 	u32 csum_err = RQ_CQE_STATUS_GET(status, CSUM_ERR);
 	struct net_device *netdev = rxq->netdev;
+	bool hw_csum_failed;
 	bool l2_tunnel;
 
+	/* HW ensures that only 1 bit is set in csum_err. */
+	if (unlikely(csum_err == HINIC3_RX_CSUM_IPSU_OTHER_ERR)) {
+		u64_stats_update_begin(&rxq->rxq_stats.syncp);
+		u64_stats_inc(&rxq->rxq_stats.other_errors);
+		u64_stats_update_end(&rxq->rxq_stats.syncp);
+	}
+
+	hw_csum_failed = csum_err &&
+		csum_err != HINIC3_RX_CSUM_HW_CHECK_NONE &&
+		csum_err != HINIC3_RX_CSUM_IPSU_OTHER_ERR;
+	if (unlikely(hw_csum_failed)) {
+		u64_stats_update_begin(&rxq->rxq_stats.syncp);
+		u64_stats_inc(&rxq->rxq_stats.csum_errors);
+		u64_stats_update_end(&rxq->rxq_stats.syncp);
+	}
+
 	if (!(netdev->features & NETIF_F_RXCSUM))
 		return;
 
@@ -387,8 +417,12 @@ static int recv_one_pkt(struct hinic3_rxq *rxq, struct hinic3_rq_cqe *rx_cqe,
 	u16 num_lro;
 
 	skb = hinic3_fetch_rx_buffer(rxq, pkt_len);
-	if (unlikely(!skb))
+	if (unlikely(!skb)) {
+		u64_stats_update_begin(&rxq->rxq_stats.syncp);
+		u64_stats_inc(&rxq->rxq_stats.alloc_fail);
+		u64_stats_update_end(&rxq->rxq_stats.syncp);
 		return -ENOMEM;
+	}
 
 	/* place header in linear portion of buffer */
 	if (skb_is_nonlinear(skb))
@@ -554,6 +588,7 @@ int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget)
 {
 	struct hinic3_nic_dev *nic_dev = netdev_priv(rxq->netdev);
 	u32 sw_ci, status, pkt_len, vlan_len;
+	u64 rx_packets = 0, rx_bytes = 0;
 	struct hinic3_rq_cqe *rx_cqe;
 	bool poll_again = false;
 	bool oom = false;
@@ -580,8 +615,15 @@ int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget)
 
 		nr_pkts++;
 		num_lro = RQ_CQE_STATUS_GET(status, NUM_LRO);
-		if (num_lro)
+		if (num_lro) {
 			num_wqe += hinic3_get_sge_num(rxq, pkt_len);
+			rx_packets += num_lro;
+			rx_bytes += (num_lro - 1) *
+				HINIC3_LRO_PKT_HDR_LEN(rx_cqe);
+		} else {
+			rx_packets++;
+		}
+		rx_bytes += pkt_len;
 
 		rx_cqe->status = 0;
 
@@ -604,5 +646,30 @@ int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget)
 	if (unlikely(oom))
 		hinic3_rx_oom_schedule(rxq->netdev, rxq->q_id);
 
+	if (rx_packets) {
+		u64_stats_update_begin(&rxq->rxq_stats.syncp);
+		u64_stats_add(&rxq->rxq_stats.packets, rx_packets);
+		u64_stats_add(&rxq->rxq_stats.bytes, rx_bytes);
+		u64_stats_update_end(&rxq->rxq_stats.syncp);
+	}
 	return poll_again ? budget : nr_pkts;
 }
+
+void hinic3_rxq_get_stats(struct hinic3_rxq *rxq,
+			  struct hinic3_rxq_stats *stats)
+{
+	struct hinic3_rxq_stats *rxq_stats = &rxq->rxq_stats;
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&rxq_stats->syncp);
+		u64_stats_set(&stats->csum_errors,
+			      u64_stats_read(&rxq_stats->csum_errors));
+		u64_stats_set(&stats->other_errors,
+			      u64_stats_read(&rxq_stats->other_errors));
+		u64_stats_set(&stats->rx_buf_empty,
+			      u64_stats_read(&rxq_stats->rx_buf_empty));
+		u64_stats_set(&stats->alloc_fail,
+			      u64_stats_read(&rxq_stats->alloc_fail));
+	} while (u64_stats_fetch_retry(&rxq_stats->syncp, start));
+}
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.h b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.h
index 06d1b3299e7c..0c2776fc4026 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_rx.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_rx.h
@@ -8,6 +8,10 @@
 #include <linux/dim.h>
 #include <linux/netdevice.h>
 
+/* rx cqe checksum err */
+#define HINIC3_RX_CSUM_HW_CHECK_NONE    BIT(7)
+#define HINIC3_RX_CSUM_IPSU_OTHER_ERR   BIT(8)
+
 #define RQ_CQE_OFFOLAD_TYPE_PKT_TYPE_MASK           GENMASK(4, 0)
 #define RQ_CQE_OFFOLAD_TYPE_IP_TYPE_MASK            GENMASK(6, 5)
 #define RQ_CQE_OFFOLAD_TYPE_TUNNEL_PKT_FORMAT_MASK  GENMASK(11, 8)
@@ -30,16 +34,14 @@
 	FIELD_GET(RQ_CQE_STATUS_##member##_MASK, val)
 
 struct hinic3_rxq_stats {
-	u64                   packets;
-	u64                   bytes;
-	u64                   errors;
-	u64                   csum_errors;
-	u64                   other_errors;
-	u64                   dropped;
-	u64                   rx_buf_empty;
-	u64                   alloc_skb_err;
-	u64                   alloc_rx_buf_err;
-	u64                   restore_drop_sge;
+	u64_stats_t packets;
+	u64_stats_t bytes;
+	u64_stats_t errors;
+	u64_stats_t csum_errors;
+	u64_stats_t other_errors;
+	u64_stats_t dropped;
+	u64_stats_t rx_buf_empty;
+	u64_stats_t alloc_fail;
 	struct u64_stats_sync syncp;
 };
 
@@ -125,4 +127,6 @@ int hinic3_configure_rxqs(struct net_device *netdev, u16 num_rq,
 			  u32 rq_depth, struct hinic3_dyna_rxq_res *rxqs_res);
 int hinic3_rx_poll(struct hinic3_rxq *rxq, int budget);
 
+void hinic3_rxq_get_stats(struct hinic3_rxq *rxq,
+			  struct hinic3_rxq_stats *stats);
 #endif
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
index f92568f0f00b..91178d96d4e6 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.c
@@ -19,17 +19,20 @@
 static void hinic3_txq_clean_stats(struct hinic3_txq_stats *txq_stats)
 {
 	u64_stats_update_begin(&txq_stats->syncp);
-	txq_stats->bytes = 0;
-	txq_stats->packets = 0;
-	txq_stats->busy = 0;
-	txq_stats->dropped = 0;
-
-	txq_stats->skb_pad_err = 0;
-	txq_stats->frag_len_overflow = 0;
-	txq_stats->offload_cow_skb_err = 0;
-	txq_stats->map_frag_err = 0;
-	txq_stats->unknown_tunnel_pkt = 0;
-	txq_stats->frag_size_err = 0;
+	u64_stats_set(&txq_stats->bytes, 0);
+	u64_stats_set(&txq_stats->packets, 0);
+	u64_stats_set(&txq_stats->busy, 0);
+	u64_stats_set(&txq_stats->dropped, 0);
+
+	u64_stats_set(&txq_stats->skb_pad_err, 0);
+	u64_stats_set(&txq_stats->offload_err, 0);
+	u64_stats_set(&txq_stats->map_frag_err, 0);
+	u64_stats_set(&txq_stats->unknown_tunnel_pkt, 0);
+	u64_stats_set(&txq_stats->gso_wire_packets, 0);
+	u64_stats_set(&txq_stats->gso_wire_bytes, 0);
+	u64_stats_set(&txq_stats->gso_packets, 0);
+	u64_stats_set(&txq_stats->gso_bytes, 0);
+	u64_stats_set(&txq_stats->wake, 0);
 	u64_stats_update_end(&txq_stats->syncp);
 }
 
@@ -97,8 +100,12 @@ static int hinic3_tx_map_skb(struct net_device *netdev, struct sk_buff *skb,
 
 	dma_info[0].dma = dma_map_single(&pdev->dev, skb->data,
 					 skb_headlen(skb), DMA_TO_DEVICE);
-	if (dma_mapping_error(&pdev->dev, dma_info[0].dma))
+	if (dma_mapping_error(&pdev->dev, dma_info[0].dma)) {
+		u64_stats_update_begin(&txq->txq_stats.syncp);
+		u64_stats_inc(&txq->txq_stats.map_frag_err);
+		u64_stats_update_end(&txq->txq_stats.syncp);
 		return -EFAULT;
+	}
 
 	dma_info[0].len = skb_headlen(skb);
 
@@ -117,6 +124,9 @@ static int hinic3_tx_map_skb(struct net_device *netdev, struct sk_buff *skb,
 						     skb_frag_size(frag),
 						     DMA_TO_DEVICE);
 		if (dma_mapping_error(&pdev->dev, dma_info[idx].dma)) {
+			u64_stats_update_begin(&txq->txq_stats.syncp);
+			u64_stats_inc(&txq->txq_stats.map_frag_err);
+			u64_stats_update_end(&txq->txq_stats.syncp);
 			err = -EFAULT;
 			goto err_unmap_page;
 		}
@@ -260,6 +270,9 @@ static int hinic3_tx_csum(struct hinic3_txq *txq, struct hinic3_sq_task *task,
 		if (l4_proto != IPPROTO_UDP ||
 		    ((struct udphdr *)skb_transport_header(skb))->dest !=
 		    VXLAN_OFFLOAD_PORT_LE) {
+			u64_stats_update_begin(&txq->txq_stats.syncp);
+			u64_stats_inc(&txq->txq_stats.unknown_tunnel_pkt);
+			u64_stats_update_end(&txq->txq_stats.syncp);
 			/* Unsupported tunnel packet, disable csum offload */
 			return skb_checksum_help(skb);
 		}
@@ -531,6 +544,7 @@ static netdev_tx_t hinic3_send_one_skb(struct sk_buff *skb,
 				       struct hinic3_txq *txq)
 {
 	struct hinic3_sq_wqe_combo wqe_combo = {};
+	struct hinic3_io_queue *sq = txq->sq;
 	struct hinic3_tx_info *tx_info;
 	struct hinic3_sq_task task;
 	u16 wqebb_cnt, num_sge;
@@ -539,33 +553,45 @@ static netdev_tx_t hinic3_send_one_skb(struct sk_buff *skb,
 	u16 owner, pi = 0;
 	u8 saved_sq_owner;
 	u32 offload;
+	u32 pkt_len;
 	int err;
 
-	if (skb_put_padto(skb, MIN_SKB_LEN))
+	if (skb_put_padto(skb, MIN_SKB_LEN)) {
+		u64_stats_update_begin(&txq->txq_stats.syncp);
+		u64_stats_inc(&txq->txq_stats.skb_pad_err);
+		u64_stats_update_end(&txq->txq_stats.syncp);
 		goto err_out;
+	}
 
 	offload = hinic3_tx_offload(skb, &task, &queue_info, txq);
 	num_sge = skb_shinfo(skb)->nr_frags + 1;
 	/* assume normal wqe format + 1 wqebb for task info */
 	wqebb_cnt = num_sge + 1;
+	pkt_len = skb->len;
 
-	if (unlikely(hinic3_wq_free_wqebbs(&txq->sq->wq) < wqebb_cnt)) {
+	if (unlikely(hinic3_wq_free_wqebbs(&sq->wq) < wqebb_cnt)) {
 		if (likely(wqebb_cnt > txq->tx_stop_thrs))
 			txq->tx_stop_thrs = min(wqebb_cnt, txq->tx_start_thrs);
 
-		netif_subqueue_try_stop(netdev, txq->sq->q_id,
-					hinic3_wq_free_wqebbs(&txq->sq->wq),
-					txq->tx_start_thrs);
-
+		if (!netif_subqueue_try_stop(netdev, txq->sq->q_id,
+					     hinic3_wq_free_wqebbs(&sq->wq),
+					     txq->tx_start_thrs)) {
+			u64_stats_update_begin(&txq->txq_stats.syncp);
+			u64_stats_inc(&txq->txq_stats.busy);
+			u64_stats_update_end(&txq->txq_stats.syncp);
+		}
 		return NETDEV_TX_BUSY;
 	}
 
 	if (unlikely(offload == HINIC3_TX_OFFLOAD_INVALID)) {
+		u64_stats_update_begin(&txq->txq_stats.syncp);
+		u64_stats_inc(&txq->txq_stats.offload_err);
+		u64_stats_update_end(&txq->txq_stats.syncp);
 		goto err_drop_pkt;
 	} else if (!offload) {
 		wqebb_cnt -= 1;
 		if (unlikely(num_sge == 1 &&
-			     skb->len > HINIC3_COMPACT_WQEE_SKB_MAX_LEN))
+			     pkt_len > HINIC3_COMPACT_WQEE_SKB_MAX_LEN))
 			goto err_drop_pkt;
 	}
 
@@ -588,12 +614,37 @@ static netdev_tx_t hinic3_send_one_skb(struct sk_buff *skb,
 
 	tx_info->skb = skb;
 	tx_info->wqebb_cnt = wqebb_cnt;
+	if (skb_is_gso(skb) &&
+	    (skb_shinfo(skb)->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
+		tx_info->hdr_len = skb->encapsulation ?
+			skb_inner_tcp_all_headers(skb) :
+			skb_tcp_all_headers(skb);
+	else
+		tx_info->hdr_len = 0;
+
+	if (skb_is_gso(skb) && tx_info->hdr_len) {
+		u32 payload = pkt_len > tx_info->hdr_len ?
+			pkt_len - tx_info->hdr_len : 0;
+		u32 mss = max_t(u32, skb_shinfo(skb)->gso_size,
+				HINIC3_TX_MSS_MIN);
+		u32 segs = DIV_ROUND_UP(payload, mss);
+
+		tx_info->wire_segs = max_t(u32, segs, 1);
+	} else if (skb_is_gso(skb)) {
+		tx_info->wire_segs = max_t(u32, skb_shinfo(skb)->gso_segs, 1);
+	} else {
+		tx_info->wire_segs = 1;
+	}
 
-	netif_subqueue_sent(netdev, txq->sq->q_id, skb->len);
-	netif_subqueue_maybe_stop(netdev, txq->sq->q_id,
-				  hinic3_wq_free_wqebbs(&txq->sq->wq),
-				  txq->tx_stop_thrs,
-				  txq->tx_start_thrs);
+	netif_subqueue_sent(netdev, txq->sq->q_id, pkt_len);
+	if (!netif_subqueue_maybe_stop(netdev, txq->sq->q_id,
+				       hinic3_wq_free_wqebbs(&sq->wq),
+				       txq->tx_stop_thrs,
+				       txq->tx_start_thrs)) {
+		u64_stats_update_begin(&txq->txq_stats.syncp);
+		u64_stats_inc(&txq->txq_stats.busy);
+		u64_stats_update_end(&txq->txq_stats.syncp);
+	}
 
 	hinic3_prepare_sq_ctrl(&wqe_combo, queue_info, num_sge, owner);
 	hinic3_write_db(txq->sq, 0, DB_CFLAG_DP_SQ,
@@ -604,6 +655,9 @@ static netdev_tx_t hinic3_send_one_skb(struct sk_buff *skb,
 err_drop_pkt:
 	dev_kfree_skb_any(skb);
 err_out:
+	u64_stats_update_begin(&txq->txq_stats.syncp);
+	u64_stats_inc(&txq->txq_stats.dropped);
+	u64_stats_update_end(&txq->txq_stats.syncp);
 	return NETDEV_TX_OK;
 }
 
@@ -611,18 +665,28 @@ netdev_tx_t hinic3_xmit_frame(struct sk_buff *skb, struct net_device *netdev)
 {
 	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
 	u16 q_id = skb_get_queue_mapping(skb);
-
-	if (unlikely(!netif_carrier_ok(netdev)))
-		goto err_drop_pkt;
+	struct hinic3_txq *txq;
 
 	if (unlikely(q_id >= nic_dev->q_params.num_qps))
+		goto err_qid_out;
+
+	txq = &nic_dev->txqs[q_id];
+
+	if (unlikely(!netif_carrier_ok(netdev)))
 		goto err_drop_pkt;
 
-	return hinic3_send_one_skb(skb, netdev, &nic_dev->txqs[q_id]);
+	return hinic3_send_one_skb(skb, netdev, txq);
 
 err_drop_pkt:
+	u64_stats_update_begin(&txq->txq_stats.syncp);
+	u64_stats_inc(&txq->txq_stats.dropped);
+	u64_stats_update_end(&txq->txq_stats.syncp);
 	dev_kfree_skb_any(skb);
+	return NETDEV_TX_OK;
 
+err_qid_out:
+	dev_core_stats_tx_dropped_inc(netdev);
+	dev_kfree_skb_any(skb);
 	return NETDEV_TX_OK;
 }
 
@@ -758,9 +822,18 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
 {
 	struct net_device *netdev = txq->netdev;
 	u16 hw_ci, sw_ci, q_id = txq->sq->q_id;
+	unsigned int gso_wire_packets = 0;
+	unsigned int gso_wire_bytes = 0;
 	struct hinic3_tx_info *tx_info;
+	unsigned int wire_packets = 0;
 	unsigned int bytes_compl = 0;
+	unsigned int gso_packets = 0;
+	unsigned int wire_bytes = 0;
+	unsigned int gso_bytes = 0;
 	unsigned int pkts = 0;
+	unsigned int wake = 0;
+	unsigned int gso_segs;
+	struct sk_buff *skb;
 	u16 wqebb_cnt = 0;
 
 	hw_ci = hinic3_get_sq_hw_ci(txq->sq);
@@ -775,13 +848,31 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
 		    ((hw_ci - sw_ci) & txq->q_mask) < tx_info->wqebb_cnt)
 			break;
 
+		skb = tx_info->skb;
 		sw_ci = (sw_ci + tx_info->wqebb_cnt) & txq->q_mask;
 		net_prefetch(&txq->tx_info[sw_ci]);
 
 		wqebb_cnt += tx_info->wqebb_cnt;
-		bytes_compl += tx_info->skb->len;
+		bytes_compl += skb->len;
 		pkts++;
 
+		gso_segs = tx_info->wire_segs;
+		wire_packets += gso_segs;
+		if (skb_is_gso(skb)) {
+			u32 wire_len = skb->len;
+
+			gso_packets++;
+			gso_bytes += skb->len;
+			gso_wire_packets += gso_segs;
+			if (tx_info->hdr_len)
+				wire_len += (gso_segs - 1) * tx_info->hdr_len;
+			gso_wire_bytes += wire_len;
+
+			wire_bytes += wire_len;
+		} else {
+			wire_bytes += skb->len;
+		}
+
 		hinic3_tx_unmap_skb(netdev, tx_info->skb, tx_info->dma_info);
 		napi_consume_skb(tx_info->skb, budget);
 		tx_info->skb = NULL;
@@ -789,9 +880,49 @@ bool hinic3_tx_poll(struct hinic3_txq *txq, int budget)
 
 	hinic3_wq_put_wqebbs(&txq->sq->wq, wqebb_cnt);
 
-	netif_subqueue_completed_wake(netdev, q_id, pkts, bytes_compl,
-				      hinic3_wq_free_wqebbs(&txq->sq->wq),
-				      txq->tx_start_thrs);
+	if (!netif_subqueue_completed_wake(netdev, q_id, pkts, bytes_compl,
+					   hinic3_wq_free_wqebbs(&txq->sq->wq),
+					   txq->tx_start_thrs)) {
+		wake = 1;
+	}
+
+	if (pkts || wake) {
+		u64_stats_update_begin(&txq->txq_stats.syncp);
+		u64_stats_add(&txq->txq_stats.bytes, wire_bytes);
+		u64_stats_add(&txq->txq_stats.packets, wire_packets);
+		if (gso_packets) {
+			u64_stats_add(&txq->txq_stats.gso_bytes, gso_bytes);
+			u64_stats_add(&txq->txq_stats.gso_packets, gso_packets);
+			u64_stats_add(&txq->txq_stats.gso_wire_bytes,
+				      gso_wire_bytes);
+			u64_stats_add(&txq->txq_stats.gso_wire_packets,
+				      gso_wire_packets);
+		}
+		if (wake)
+			u64_stats_add(&txq->txq_stats.wake, wake);
+		u64_stats_update_end(&txq->txq_stats.syncp);
+	}
 
 	return pkts == HINIC3_TX_POLL_WEIGHT;
 }
+
+void hinic3_txq_get_stats(struct hinic3_txq *txq,
+			  struct hinic3_txq_stats *stats)
+{
+	struct hinic3_txq_stats *txq_stats = &txq->txq_stats;
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&txq_stats->syncp);
+		u64_stats_set(&stats->busy,
+			      u64_stats_read(&txq_stats->busy));
+		u64_stats_set(&stats->skb_pad_err,
+			      u64_stats_read(&txq_stats->skb_pad_err));
+		u64_stats_set(&stats->offload_err,
+			      u64_stats_read(&txq_stats->offload_err));
+		u64_stats_set(&stats->map_frag_err,
+			      u64_stats_read(&txq_stats->map_frag_err));
+		u64_stats_set(&stats->unknown_tunnel_pkt,
+			      u64_stats_read(&txq_stats->unknown_tunnel_pkt));
+	} while (u64_stats_fetch_retry(&txq_stats->syncp, start));
+}
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.h b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.h
index 00194f2a1bcc..317e92bb9e39 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_tx.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_tx.h
@@ -101,16 +101,19 @@ struct hinic3_sq_wqe_combo {
 };
 
 struct hinic3_txq_stats {
-	u64                   packets;
-	u64                   bytes;
-	u64                   busy;
-	u64                   dropped;
-	u64                   skb_pad_err;
-	u64                   frag_len_overflow;
-	u64                   offload_cow_skb_err;
-	u64                   map_frag_err;
-	u64                   unknown_tunnel_pkt;
-	u64                   frag_size_err;
+	u64_stats_t  packets;
+	u64_stats_t  bytes;
+	u64_stats_t  busy;
+	u64_stats_t  dropped;
+	u64_stats_t  skb_pad_err;
+	u64_stats_t  offload_err;
+	u64_stats_t  map_frag_err;
+	u64_stats_t  unknown_tunnel_pkt;
+	u64_stats_t  gso_wire_packets;
+	u64_stats_t  gso_wire_bytes;
+	u64_stats_t  gso_packets;
+	u64_stats_t  gso_bytes;
+	u64_stats_t  wake;
 	struct u64_stats_sync syncp;
 };
 
@@ -122,6 +125,8 @@ struct hinic3_dma_info {
 struct hinic3_tx_info {
 	struct sk_buff         *skb;
 	u16                    wqebb_cnt;
+	u16                    hdr_len;
+	u16                    wire_segs;
 	struct hinic3_dma_info *dma_info;
 };
 
@@ -138,7 +143,7 @@ struct hinic3_txq {
 	struct hinic3_tx_info   *tx_info;
 	struct hinic3_io_queue  *sq;
 
-	struct hinic3_txq_stats txq_stats;
+	struct hinic3_txq_stats txq_stats ____cacheline_aligned;
 } ____cacheline_aligned;
 
 struct hinic3_dyna_txq_res {
@@ -160,4 +165,6 @@ netdev_tx_t hinic3_xmit_frame(struct sk_buff *skb, struct net_device *netdev);
 bool hinic3_tx_poll(struct hinic3_txq *txq, int budget);
 void hinic3_flush_txqs(struct net_device *netdev);
 
+void hinic3_txq_get_stats(struct hinic3_txq *txq,
+			  struct hinic3_txq_stats *stats);
 #endif
-- 
2.43.0

