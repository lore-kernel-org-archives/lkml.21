Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918407;
	b=ol3BKVv7A1NEEAKUL6+Y4hI9xDrsIwN0hvRp3Lf0ZwLC4zxd+Arhmbrhklx1+/0K3E4T
	 uhGuJBAnCcjHsakAUfInw3wA5WsJXTpezfqRb6+2ZtfL0BkEVn0EZlHty009hu0pSSdbe
	 ROP9SMgzb3GD2KgAef8mib6k2ww76s6VwWkEMlUoxNzvOD8MuMmjV3O6qcocjojfxiOpB
	 2enN4cNFm0Dh6xE/38yTymRUJzuqay+qqn88A7UhMaLNs1ebnuK1bqaI6np5yEVz4y/gt
	 pWx6JKVQmvPzhep6l+4/ywjUWgbvCnWzPJYnFjOt2qNfDaI1j9Qra3g9NoxI90rDOzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918407;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqWznMOq3rYJWYMOZsmQWNKOwFqCanZA2vhNZ0TwV8M=;
	b=kdeDls24pfleJARhYpGbklTBpVn+q8Q9Flz3NsQU5i0Q8tdZtiKscdullIMTtOhKSlhv
	 Eo+koK3yZcY2uty3R3bH1+eHUXRN+yZXjvgEUy4g1bqqNsLESaSmwJNKqmrvw1zb9usFx
	 f3ssi77GLkqvfcY9iLrJ+zxcIKb+SRUYwJBUkga1yTqq8lbNjY9Yg/HQV+CnCCVEweCyl
	 sZLoRw185Z11FmkDKOs1SG/3OMQvkxKbzRgKOMk+4WXFKzowuv3wCHf4fNejCPLTRzAri
	 ZmdgHBrk2r+Qb9JytENTVMW3NN5w7Js5Tx9swVDvqGcrCeWYqgEoaTOsDsZKJbbI8bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu6Cz5kc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCE2606A339;
	Thu, 10 Dec 2026 16:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu6Cz5kc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796918407;
	b=ycN/B4u+c1I8AMC2plI0bC2FUHpU2WGUwLGTXxueWo7mfwNP59KNneeUh4+HWbw7uo7i
	 cvkTZVl/WArZUs2W2T8lwEX5gIGcFnmbV1ahhQyQRZa/fPHyyeI3cA7JgoS7sQUcI3frd
	 J9BxK9FJL4S66ahbX++PopPjksZ0bb43g5CjWZR6pqUs36ZJyvT5BfUn0WYywR6L4mv14
	 stRvMxZRDK6nxVMLu+lranp8UHeSYaUyQ2e+K6cGmmoXfl2mb+32asgE7ypifYu/BH7aR
	 Z1fCKen7Rbpa/4VLqgPrhbRmmZeBlr4A2sZepVo1YX9TSaJTVQD1d6O1kMUAGNX0ELQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796918407;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NqWznMOq3rYJWYMOZsmQWNKOwFqCanZA2vhNZ0TwV8M=;
	b=VlIdtBucjT/yzqmV5tgFKoNbJeGqJ77LEuWwuHk3LUweuurG7RIw7M2k8oAYFSrJLzgX
	 oJD/ALvEg6VMbhmChuzgKitLc/dxG7zC6uKljfdejkX7kHeAr02LDOaeYnL6zt9CycbXl
	 WpA1fwJIUyLB4gc9WOw7XdQV+KXIhUDbh1RFjz08F3FKDqF8Grjs6LAplprtKfPlG4fjO
	 YpCNk8gpH1UOLg9po4d8+PK7daqk50CCeRDSqIS8if2yezMkJr+KgrtesjviefCXEcTLN
	 qefX3S4cpIPRvBQUPZ1ubUx83Kj+3iiduy7txGq1hNDiLd27kdndUfx4/CZgt2raf1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5073C1F00A14;
	Thu, 10 Dec 2026 16:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918407;
	bh=NqWznMOq3rYJWYMOZsmQWNKOwFqCanZA2vhNZ0TwV8M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nu6Cz5kcA4GiM03diMXhJJpvZmL/fkGv80XtOq4gv0G9Xn0hmnz6YUO5QGitUYh9b
	 0/nhLjI6UFwJxgUNGmEc+YYMUho9fL2Y/qU0TZfupXTo9HW4stZg3X2TDgWJVUttpG
	 8I84snvnY1C7WURMzm0h9W2tZh5VHJnje3eA7IjkqCjctcAyFFwj6aZUDplyZLcLw8
	 7V3G/6TG/6uPC6iJkVxloZAmYqbB4sOpGtdrrxqXM54bhQh9gqoNfalF4eo/RDX3YH
	 5pFQY1PT2DzxUlWnagAMo+4z61wgEtrVySvfuNV84h7kVDvITZsZLPC59YWC3X80pq
	 KfP6tVRETwgaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF6EB52172;
	Thu, 10 Dec 2026 16:00:05 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:00:07 +0000
Subject: [PATCH RFC net-next v3 3/3] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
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
Message-Id: <20261210-mt7620-ethernet-rfc-20261208-v3-3-f9325975190a@gmail.com>
References: <20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com>
In-Reply-To: <20261210-mt7620-ethernet-rfc-20261208-v3-0-f9325975190a@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796918404; l=9551;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=524BDz8qj27WFU7COYCzToO+4kKQUaXLopgt8SzrLhs=;
 b=KTioBVC5gduQQxE4dJDRkGjl/8jOvQgEHENcdTc4Y0Q5bp6pptGyDzBJQYHASwU/+msJZykCx
 MUolOB6ELBRDeVBycMmXJFNtDdn6q/Ff3S+LZ05mXXg77yvfULig4E5
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Read the CPU GDM1 clear-on-read counters while the conduit is up.
Accumulate the 32-bit samples in the existing 64-bit hardware stats.
Drain the counters after stopping PDMA and before a forced reset.
Readers use the cached totals, including while the interface is down.

Report good frames and FCS errors through the ethtool MAC group. Add
receive errors, collisions and aborts to the standard link statistics
while keeping their software traffic and watchdog counts.
Expose the IP/TCP/UDP checksum error count as a driver statistic.

The good-byte counter does not specify IEEE data-and-padding octets.
The flow-control counter does not distinguish PAUSE from other control
frames in the register description. Leave those counters unexported.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_20121101.pdf
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 112 ++++++++++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |   1 +
 2 files changed, 97 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 68892130b5b8..cc275c8a706a 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1164,15 +1164,21 @@ void mtk_stats_update_mac(struct mtk_mac *mac)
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
+		u32 base = eth->soc->reg_map->gdm1_cnt;
+
+		hw_stats->tx_packets += mtk_r32(eth, base + 0x04);
+		hw_stats->tx_skip += mtk_r32(eth, base + 0x08);
+		hw_stats->tx_collisions += mtk_r32(eth, base + 0x0c);
+		hw_stats->rx_packets += mtk_r32(eth, base + 0x24);
+		hw_stats->rx_overflow += mtk_r32(eth, base + 0x28);
+		hw_stats->rx_fcs_errors += mtk_r32(eth, base + 0x2c);
+		hw_stats->rx_short_errors += mtk_r32(eth, base + 0x30);
+		hw_stats->rx_long_errors += mtk_r32(eth, base + 0x34);
+		hw_stats->rx_checksum_errors += mtk_r32(eth, base + 0x38);
+	} else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
 		hw_stats->tx_packets += mtk_r32(mac->hw, MT7628_SDM_TPCNT);
 		hw_stats->tx_bytes += mtk_r32(mac->hw, MT7628_SDM_TBCNT);
 		hw_stats->rx_packets += mtk_r32(mac->hw, MT7628_SDM_RPCNT);
@@ -1247,6 +1253,24 @@ static void mtk_stats_update(struct mtk_eth *eth)
 	}
 }
 
+static void mt7620_stats_read(struct mtk_eth *eth)
+{
+	struct mtk_mac *mac = eth->mac[0];
+
+	spin_lock_bh(&mac->hw_stats->stats_lock);
+	mtk_stats_update_mac(mac);
+	spin_unlock_bh(&mac->hw_stats->stats_lock);
+}
+
+static void mt7620_stats_poll(struct work_struct *work)
+{
+	struct mtk_eth *eth = container_of(to_delayed_work(work), struct mtk_eth,
+					   mt7620_stats_work);
+
+	mt7620_stats_read(eth);
+	schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+}
+
 static void mtk_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *storage)
 {
@@ -1255,7 +1279,22 @@ static void mtk_get_stats64(struct net_device *dev,
 	unsigned int start;
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		u64 checksum_errors;
+
 		dev_get_tstats64(dev, storage);
+		do {
+			start = u64_stats_fetch_begin(&hw_stats->syncp);
+			checksum_errors = hw_stats->rx_checksum_errors;
+			storage->collisions = hw_stats->tx_collisions;
+			storage->tx_aborted_errors = hw_stats->tx_skip;
+			storage->rx_over_errors = hw_stats->rx_overflow;
+			storage->rx_crc_errors = hw_stats->rx_fcs_errors;
+			storage->rx_length_errors = hw_stats->rx_short_errors +
+						    hw_stats->rx_long_errors;
+		} while (u64_stats_fetch_retry(&hw_stats->syncp, start));
+		storage->tx_errors += storage->tx_aborted_errors;
+		storage->rx_errors += checksum_errors + storage->rx_over_errors +
+				      storage->rx_crc_errors + storage->rx_length_errors;
 		return;
 	}
 
@@ -3809,8 +3848,12 @@ static int mtk_open(struct net_device *dev)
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
@@ -3865,7 +3908,10 @@ static bool mtk_stop_dma(struct mtk_eth *eth, u32 glo_cfg)
 		break;
 	}
 	if (i == 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
-		int err = mt7620_reset_fe(eth);
+		int err;
+
+		mt7620_stats_read(eth);
+		err = mt7620_reset_fe(eth);
 
 		if (err) {
 			dev_err(eth->dev, "failed to reset busy PDMA: %d\n", err);
@@ -3898,6 +3944,9 @@ static int mtk_stop(struct net_device *dev)
 	if (!refcount_dec_and_test(&eth->dma_refcnt))
 		return 0;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		cancel_delayed_work_sync(&eth->mt7620_stats_work);
+
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
@@ -3911,8 +3960,11 @@ static int mtk_stop(struct net_device *dev)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
 		mtk_stop_dma(eth, eth->soc->reg_map->qdma.glo_cfg);
-	if (mtk_stop_dma(eth, eth->soc->reg_map->pdma.glo_cfg))
+	if (mtk_stop_dma(eth, eth->soc->reg_map->pdma.glo_cfg)) {
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+			mt7620_stats_read(eth);
 		mtk_dma_free(eth);
+	}
 
 	for (i = 0; i < ARRAY_SIZE(eth->ppe); i++)
 		mtk_ppe_stop(eth->ppe[i]);
@@ -4756,7 +4808,7 @@ static void mtk_get_drvinfo(struct net_device *dev,
 	strscpy(info->driver, mac->hw->dev->driver->name, sizeof(info->driver));
 	strscpy(info->bus_info, dev_name(mac->hw->dev), sizeof(info->bus_info));
 	info->n_stats = MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ?
-			0 : ARRAY_SIZE(mtk_ethtool_stats);
+			1 : ARRAY_SIZE(mtk_ethtool_stats);
 }
 
 static u32 mtk_get_msglevel(struct net_device *dev)
@@ -4791,8 +4843,11 @@ static void mtk_get_strings(struct net_device *dev, u32 stringset, u8 *data)
 	struct mtk_mac *mac = netdev_priv(dev);
 	int i;
 
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		if (stringset == ETH_SS_STATS)
+			ethtool_puts(&data, "rx_checksum_errors");
 		return;
+	}
 
 	switch (stringset) {
 	case ETH_SS_STATS: {
@@ -4812,7 +4867,7 @@ static int mtk_get_sset_count(struct net_device *dev, int sset)
 	struct mtk_mac *mac = netdev_priv(dev);
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
-		return sset == ETH_SS_STATS ? 0 : -EOPNOTSUPP;
+		return sset == ETH_SS_STATS ? 1 : -EOPNOTSUPP;
 
 	switch (sset) {
 	case ETH_SS_STATS: {
@@ -4852,9 +4907,13 @@ static void mtk_get_ethtool_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
 
-	/* MT7620 has no NETSYS MIB block; rtnetlink uses software counters. */
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		do {
+			start = u64_stats_fetch_begin(&hwstats->syncp);
+			data[0] = hwstats->rx_checksum_errors;
+		} while (u64_stats_fetch_retry(&hwstats->syncp, start));
 		return;
+	}
 
 	if (unlikely(test_bit(MTK_RESETTING, &mac->hw->state)))
 		return;
@@ -4982,7 +5041,27 @@ static u16 mtk_select_queue(struct net_device *dev, struct sk_buff *skb,
 	return queue;
 }
 
+static void mtk_get_eth_mac_stats(struct net_device *dev,
+				  struct ethtool_eth_mac_stats *stats)
+{
+	struct mtk_mac *mac = netdev_priv(dev);
+	struct mtk_hw_stats *hw = mac->hw_stats;
+	unsigned int start;
+
+	if (!MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ||
+	    stats->src == ETHTOOL_MAC_STATS_SRC_PMAC)
+		return;
+
+	do {
+		start = u64_stats_fetch_begin(&hw->syncp);
+		stats->FramesTransmittedOK = hw->tx_packets;
+		stats->FramesReceivedOK = hw->rx_packets;
+		stats->FrameCheckSequenceErrors = hw->rx_fcs_errors;
+	} while (u64_stats_fetch_retry(&hw->syncp, start));
+}
+
 static const struct ethtool_ops mtk_ethtool_ops = {
+	.get_eth_mac_stats	= mtk_get_eth_mac_stats,
 	.get_link_ksettings	= mtk_get_link_ksettings,
 	.set_link_ksettings	= mtk_set_link_ksettings,
 	.get_drvinfo		= mtk_get_drvinfo,
@@ -5374,6 +5453,7 @@ static int mtk_probe(struct platform_device *pdev)
 	eth->rx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->rx_dim.work, mtk_dim_rx);
 	INIT_DELAYED_WORK(&eth->reset.monitor_work, mtk_hw_reset_monitor_work);
+	INIT_DELAYED_WORK(&eth->mt7620_stats_work, mt7620_stats_poll);
 
 	eth->tx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->tx_dim.work, mtk_dim_tx);
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index ec1dfea10905..8b2c4b824c80 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1328,6 +1328,7 @@ struct mtk_eth {
 	struct clk			*clks[MTK_CLK_MAX];
 	struct reset_control		*rst_fe;
 	bool				fe_reset_pending;
+	struct delayed_work		mt7620_stats_work;
 
 	struct mii_bus			*mii_bus;
 	unsigned int			mdc_divider;

-- 
2.53.0


