Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744785;
	b=HxBzASsSQUdzLz06K7ZkQUyLsH/DiamjGDzn51chf4mIuQPKw2tIaLUgrxBzN9dpSSHo
	 CXRXeC4FviRcnGHOBnvdcDp2eod9gGi1TgOC5b9/frZa2Z5QUDl0LA2c/DqAWS5UrFp5g
	 fU8LogBaiG2qtgrZHBe1TWcJ6rlRkxxkvp74WiW6eA+0rT9qD1CDGuYTFVCD6GyNyAkCt
	 PmuIbnybbXf65ZXU3T1yLCUwDFaGt5nFi4IAFLyfJVSZOH+/evjiB//M1Zi5rs2JB1R1l
	 QiUzMdtxbAfUb6SGa6Gg8QkfnPsQeUAzZNYHz7bH9IxwHqGbM3iswjGEFRvkzKsPLQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tRpypDGKPBjPPjiafAyQuTy8XpoylLhb6/Wk3DW2S30=;
	b=Oybl+qL3eJX3nYZsyeZ5EbeBywoj4mTkfhP7U8QQTuJ6nECWpO1g+KqwN4a+YJOVgeHY
	 q5z9yHKAsHJBfDh43GmlTT0gKDvGpPOZW5TENYjX6+H0THSMuvuSpwPT5Xn5ak0aP2A/4
	 vWBpVuVXvDJ0SYjBR4a65KdHBH5EhzlrwTSEbYtelP9vq7ljN1XyL/w624n99/0InlRil
	 bvzlwBxzxRRcCBWUoxPpWi9tsMlqwjdlyw03u1BybHLJTtKVi3/VqYATlekGLSSoNOr0/
	 wcswxepScKZvxLtaa1Yeody4W+ZG3gKNWi/L6B0tXamuUEHvBdv5u5yYCrvtipJAH5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNBp7lIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE38D606A33E;
	Tue,  8 Dec 2026 15:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNBp7lIT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744785;
	b=yPGV/+8H932Q29Zq32rOy8vXlyWjBMjAIsKWYpgxoCVirQoWq3daefhlJgjFNrD8+6Mq
	 mW49+kPITErz3LC0dM9OKXHQd6qhzsXdqb54/AlHb9oBvoY1bLsfkARrwaLoQmWxGvVPE
	 M8qGqMV/G2UgcCkwJfCJY1ybALzqinhGir/H+aRg46KW2oOvlcm7XDQszP5p7rk7He3J9
	 DNeWBwQL7BvCW2L4vSQRawb/6IFya8+fb189ZeM0KccC9yJjPwvV4X65GkHr1LEDzC1WY
	 FncHUaZfIbeo8U4Qv0MtrNj3Y+QoPZyBbd1XRaR72f8ehdwcpdegG1rpMYk8rvUkBPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tRpypDGKPBjPPjiafAyQuTy8XpoylLhb6/Wk3DW2S30=;
	b=T7niri3kecQRhNJ+53MKjbxjHQne+M3u9Oq/PnvCvcW4yEC7EeBva/xovDVWMpCectqp
	 3G1Z03aeNhKxiXScxfithrpaBM5QwlZbb0SoBOA8yy5nsDKB1VgNjDyz21Zk1slI2B9op
	 S9/BzC8DpvETq8FiXoxKss7CEQB5TtMUoMmHOYVv5lFW/Y7kr2pDqo/UKfOfm9LkXmM/1
	 NsmwleRG25zWr2DOjAOEixutO1h0yAE/hL+yzhvX1lQ7zjyuZxIezSSWG7lj//La+Efob
	 SMi5pVBxSBR0tvwjdN/rs8E1m+le65iLaXXfCokUJzr8nadR0dYh5pl4EgwV5Y2BtWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EBB11F00A07;
	Tue,  8 Dec 2026 15:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744785;
	bh=tRpypDGKPBjPPjiafAyQuTy8XpoylLhb6/Wk3DW2S30=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mNBp7lIT/g+Xz4DfK9tW4KZdOyxQkRQlI/G851B3wEOJl0TKIqTv+RBr8HGKZV46N
	 MKkpBBdb4wW+WxsUt6k8GdKUQKzxFRUnryvvrZ4se658VQ+9llN9FpGRPq+5gFfeBB
	 uxwHdF5g0MACONa2Mp1g1+wwuxmmblMJqmN1nvJswfSJW27GGSNoFN9cdjOXqSsWl9
	 OV2dmzzXo/GV5ajeIWDxNEIG06u42Wv5YV8vFhF+mgP9pFsC9uc4+wbGW9xnXiJ9bC
	 vYH05iKAS6k4JVKeTqW6Siz1YXw9W8LdSpPH36yHrK2oEAHMFJiPsjZx5k1a//S8An
	 SbuomRkoWoCEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C666513D9;
	Tue,  8 Dec 2026 15:46:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:46:09 +0000
Subject: [PATCH RFC net-next 3/3] net: ethernet: mtk_eth_soc: expose the
 MT7620 CPU GDM1 counters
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
Message-Id: <20261208-mt7620-ethernet-rfc-20261208-v1-3-44b4251d6e6d@gmail.com>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744782; l=8506;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=UVlFF4rMFRoL3bDKCdqy9mF6Yh/z3kA5ZuKIvNHpuwg=;
 b=LxmqLck7C/K6mI10MQ8mMpxIilUB0RucnB3DQ2YbJrvF2JIeA6BRrxqlra2aIHUm4YKanTh98
 eHOAbJ/025QAayhm8ay26KvFeIKX4POXxD+wbHnqmS7DIxcFulVQ+fk
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620 conduit only reports software interface counters. Its CPU
GDM1 MIB uses different offsets from NETSYS, so the generic hardware
statistics path would read unrelated registers, and the switch port MIB
does not account for frames the frame engine drops for checksum or
length errors.

Add the twelve CPU GDM1 counters to ethtool: bytes, packets, TX skips
and collisions, RX overflow, FCS, length and checksum errors, and flow
control frames. The rtnetlink counters stay in software.

The registers are 32 bits wide and clear on read. Accumulate them in
the existing 64-bit statistics under the statistics lock, poll them
once per second while the conduit is open, and serialise ethtool reads
with that worker. Cancel the worker before DMA is shut down, drain the
counters on close and before a forced frame engine reset, and return
the cached totals while the interface is down or resetting.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_20121101.pdf
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 99 +++++++++++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  1 +
 2 files changed, 86 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index ffbd75244710..8fee03b6ca53 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -267,6 +267,28 @@ static const struct mtk_ethtool_stats {
 	MTK_ETHTOOL_XDP_STAT(tx_xdp_xmit_errors),
 };
 
+#define MT7620_MIB_STAT(x, reg) \
+	{ #x, offsetof(struct mtk_hw_stats, x) / sizeof(u64), reg }
+
+static const struct {
+	char str[ETH_GSTRING_LEN];
+	u16 offset;
+	u16 reg;
+} mt7620_mib[] = {
+	MT7620_MIB_STAT(tx_bytes, 0x00),
+	MT7620_MIB_STAT(tx_packets, 0x04),
+	MT7620_MIB_STAT(tx_skip, 0x08),
+	MT7620_MIB_STAT(tx_collisions, 0x0c),
+	MT7620_MIB_STAT(rx_bytes, 0x20),
+	MT7620_MIB_STAT(rx_packets, 0x24),
+	MT7620_MIB_STAT(rx_overflow, 0x28),
+	MT7620_MIB_STAT(rx_fcs_errors, 0x2c),
+	MT7620_MIB_STAT(rx_short_errors, 0x30),
+	MT7620_MIB_STAT(rx_long_errors, 0x34),
+	MT7620_MIB_STAT(rx_checksum_errors, 0x38),
+	MT7620_MIB_STAT(rx_flow_control_packets, 0x3c),
+};
+
 static const char * const mtk_clks_source_name[] = {
 	"ethif",
 	"sgmiitop",
@@ -1187,15 +1209,18 @@ void mtk_stats_update_mac(struct mtk_mac *mac)
 	struct mtk_hw_stats *hw_stats = mac->hw_stats;
 	struct mtk_eth *eth = mac->hw;
 
-	/* MT7620 uses a different MIB layout. The conduit keeps software
-	 * netdev counters.
-	 */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
-		return;
-
 	u64_stats_update_begin(&hw_stats->syncp);
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		u64 *data = (u64 *)hw_stats;
+		int i;
+
+		/* CPU GDM1 counters clear on read, unlike the switch port MIB. */
+		for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+			data[mt7620_mib[i].offset] +=
+				mtk_r32(eth, eth->soc->reg_map->gdm1_cnt +
+					mt7620_mib[i].reg);
+	} else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
 		hw_stats->tx_packets += mtk_r32(mac->hw, MT7628_SDM_TPCNT);
 		hw_stats->tx_bytes += mtk_r32(mac->hw, MT7628_SDM_TBCNT);
 		hw_stats->rx_packets += mtk_r32(mac->hw, MT7628_SDM_RPCNT);
@@ -1270,6 +1295,24 @@ static void mtk_stats_update(struct mtk_eth *eth)
 	}
 }
 
+static void mt7620_stats_read(struct mtk_eth *eth)
+{
+	struct mtk_hw_stats *stats = eth->mac[0]->hw_stats;
+
+	spin_lock_bh(&stats->stats_lock);
+	mtk_stats_update_mac(eth->mac[0]);
+	spin_unlock_bh(&stats->stats_lock);
+}
+
+static void mt7620_stats_poll(struct work_struct *work)
+{
+	struct mtk_eth *eth = container_of(work, struct mtk_eth,
+					 mt7620_stats_work.work);
+
+	mt7620_stats_read(eth);
+	schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+}
+
 static void mtk_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *storage)
 {
@@ -3812,8 +3855,12 @@ static int mtk_open(struct net_device *dev)
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
-	if (mtk_is_netsys_v2_or_greater(eth) ||
-	    MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+		return 0;
+	}
+
+	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
 	if (mtk_uses_dsa(dev) && !eth->prog) {
@@ -3868,6 +3915,7 @@ static void mtk_stop_dma(struct mtk_eth *eth, u32 glo_cfg)
 		break;
 	}
 	if (i == 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		mt7620_stats_read(eth);
 		reset_control_assert(eth->rst_fe);
 		usleep_range(60, 120);
 		reset_control_deassert(eth->rst_fe);
@@ -3892,6 +3940,9 @@ static int mtk_stop(struct net_device *dev)
 	if (!refcount_dec_and_test(&eth->dma_refcnt))
 		return 0;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		cancel_delayed_work_sync(&eth->mt7620_stats_work);
+
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
@@ -3907,6 +3958,9 @@ static int mtk_stop(struct net_device *dev)
 		mtk_stop_dma(eth, eth->soc->reg_map->qdma.glo_cfg);
 	mtk_stop_dma(eth, eth->soc->reg_map->pdma.glo_cfg);
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		mt7620_stats_read(eth);
+
 	mtk_dma_free(eth);
 
 	for (i = 0; i < ARRAY_SIZE(eth->ppe); i++)
@@ -4754,7 +4808,7 @@ static void mtk_get_drvinfo(struct net_device *dev,
 	strscpy(info->driver, mac->hw->dev->driver->name, sizeof(info->driver));
 	strscpy(info->bus_info, dev_name(mac->hw->dev), sizeof(info->bus_info));
 	info->n_stats = MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ?
-			0 : ARRAY_SIZE(mtk_ethtool_stats);
+			ARRAY_SIZE(mt7620_mib) : ARRAY_SIZE(mtk_ethtool_stats);
 }
 
 static u32 mtk_get_msglevel(struct net_device *dev)
@@ -4789,8 +4843,12 @@ static void mtk_get_strings(struct net_device *dev, u32 stringset, u8 *data)
 	struct mtk_mac *mac = netdev_priv(dev);
 	int i;
 
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		if (stringset == ETH_SS_STATS)
+			for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+				ethtool_puts(&data, mt7620_mib[i].str);
 		return;
+	}
 
 	switch (stringset) {
 	case ETH_SS_STATS: {
@@ -4810,7 +4868,8 @@ static int mtk_get_sset_count(struct net_device *dev, int sset)
 	struct mtk_mac *mac = netdev_priv(dev);
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
-		return sset == ETH_SS_STATS ? 0 : -EOPNOTSUPP;
+		return sset == ETH_SS_STATS ? ARRAY_SIZE(mt7620_mib) :
+					     -EOPNOTSUPP;
 
 	switch (sset) {
 	case ETH_SS_STATS: {
@@ -4850,9 +4909,20 @@ static void mtk_get_ethtool_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
 
-	/* MT7620 has no NETSYS MIB block; rtnetlink uses software counters. */
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		if (netif_running(dev) && netif_device_present(dev) &&
+		    !test_bit(MTK_RESETTING, &mac->hw->state))
+			mt7620_stats_read(mac->hw);
+
+		data_src = (u64 *)hwstats;
+		do {
+			start = u64_stats_fetch_begin(&hwstats->syncp);
+			for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+				data[i] = data_src[mt7620_mib[i].offset];
+		} while (u64_stats_fetch_retry(&hwstats->syncp, start));
+
 		return;
+	}
 
 	if (unlikely(test_bit(MTK_RESETTING, &mac->hw->state)))
 		return;
@@ -5371,6 +5441,7 @@ static int mtk_probe(struct platform_device *pdev)
 	eth->rx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->rx_dim.work, mtk_dim_rx);
 	INIT_DELAYED_WORK(&eth->reset.monitor_work, mtk_hw_reset_monitor_work);
+	INIT_DELAYED_WORK(&eth->mt7620_stats_work, mt7620_stats_poll);
 
 	eth->tx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->tx_dim.work, mtk_dim_tx);
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 45f4b4ed877e..d33fd82cb704 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1355,6 +1355,7 @@ struct mtk_eth {
 	struct rhashtable		flow_table;
 
 	struct bpf_prog			__rcu *prog;
+	struct delayed_work		mt7620_stats_work;
 
 	struct {
 		struct delayed_work monitor_work;

-- 
2.53.0


