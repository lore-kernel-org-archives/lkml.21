Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797028122;
	b=wKi8qJ8u7zXjMruc8ZPGjJhEW305NXZK03ERLphAF4wjGLZnZvjELvyIDox4Yjd6eytO
	 DSi8hIG0MqgaCuwUErQ8rWFfmsvEyBEXKX47HNzbixfpKpG1eiun7fxk+mpQHM1/d+Cxi
	 I5UuWLUdHrONZrYWB4CNP+OCDDkifwgJ5vWG7xb/aRv5zQQaJzANpjdLAqbtTi3jcKb/m
	 M0A5uL0xMyv0jAqHWmZsgigFOswwvf9KflvWjFOMpP/yDauVT01KlsqHyxl5zPAqE/Q+Q
	 f3+jEgG91qIIYzx5w39bAvqnFA8HrlPBH8N7gHIzWSXA4vDbo55iIEmNpDP6L0IIB2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028122;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zERDIoB/lpBM2Pq1jYzlOmc9OMa8PzTBQWZ8ruZH6TQ=;
	b=eaNUxFWMxU+zsE6YgY2it6jJWWXW0x0IERQJMZKEsWt49AEYH2fMX+hvfPjPoh/ZkVb0
	 wll+qvnDIU9UfZa3OkhZMTOFf85LINaub7xvCX/jzjyPJchHjcuQOKoD1E/ZPv7oo6eLv
	 ibql0TLwvFX84qTc33gpkTyNYpjqA3Fp3/8GweF3BrUrGlPvghc0zRPNvcPayj13yr4ZT
	 0AHnzMjH9dOJ0+mVIZgfmwyfyvuoCDrNgnj2VW2nunYT4iLdP43V9m0ZJnc3YXkjj4aFl
	 KHB1mzcu654H8sH/DJeuwuMUzPRZwwjmrpX9rfgWVkq2FA86hSwpOjTwBhnRumIodEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obNILc9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9538E606A338;
	Fri, 11 Dec 2026 22:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obNILc9D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028122;
	b=oLLA+cjBEFkQDfZ0ieQTER1fS8Gm2xVu4uUqxWso2dRDpJVhj8KecAzIFk6CUhxt3Qqe
	 mhOWtsd6M1/Qic3mgANpaqbRE5DKOWtu9PhFO/LOqRJWPo3F679M4+aOQMDtv/yBZcmK/
	 8rmui4PVTbjZlZp1pbqmFFZftu9DvTR5727YeAV/vKszabmPvgyUcS9jSqaFeumBDIfm/
	 pR6Y/nCsdvFrsQhTupvPnbPaH2Y/ib3IiAo1OamJ6M9syKA2ugrowAq8yTDFzQHlZCjpb
	 VbWezeMpg4oXAkMMHj9y4GCIc5IVYOh5nKk2EIjeQTL8Qkb57bBV9ajceWrfxIa5RWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028122;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zERDIoB/lpBM2Pq1jYzlOmc9OMa8PzTBQWZ8ruZH6TQ=;
	b=mUhoAkrcR396tJ+nX+ZqQPef6AvNxFwxDdDi9NluV0FzLUKaxzLSO5/zKNEoNFYSbwdq
	 Kdjm+WiHPRGNmHz/IsXVzzNOt0Cvq/ODGZwKQUojRunr6KrWtWWsI8kYF2a4fdMAA4cEU
	 bWzFEo2Rq4fYE8D8O1S3eE3SGJvxyqIWrh4Ai5rerEMMPfQfnNEjkJ8WScqxEdIMOa+dI
	 10G0vWTfICeTQEaPMdnH+/A6NEZ8AsuyI9nPsV6D87//+Re2VOMFF1Y6dtNx2mAf62Tpp
	 llrWtWOwXT6SyVy4oLTXlgLwXVe3kpwyZp+pGSvyj8JZPHx8MR80Dhi51OsyrA9RPHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A523A1F01565;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028122;
	bh=zERDIoB/lpBM2Pq1jYzlOmc9OMa8PzTBQWZ8ruZH6TQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=obNILc9Dt6Q9Bpv8kIWHHr0eQPL2zxB0/EfYanM97UAc/b8ka3hkvgvR+5/lfaBGL
	 rRdgYOZS8HfYcZ/dBtbYGpCoWeHvcLRs8mQ82YQXokyYsyEbiXQrdK+HieMCZLsLxN
	 AZqGa+3x9m/i177hvFqnjpj6jSJwvcn/i8KGVll1V0vDsnihLhHHRNMAWIUumWF9lj
	 4+zvKJQclXhCLKKZVJjJcj8OBJAeJfVE2aITYKBIZQex2zp4g5LwkPwzKPCLR6eq7t
	 XCDp5jPrWGjHkpDsuS2Oh1P8InWBeZYxBm3C49k9WXWSgUQLHh2Xpzv8OqB3cLaEhE
	 dPrpWOXEVqlKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25DBF52B42;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:28:41 +0000
Subject: [PATCH RFC net-next v4 5/5] net: ethernet: mtk_eth_soc: report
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
Message-Id: <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028117; l=9551;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ipHumdS5KV0hpZKaJ0aVKwpXwmxIbX6wa/oHGFKEm9Y=;
 b=SXVmY+HtMEqQ2R1Ebr0tcmGQkvyydbZJz4q+ZU0umx4q+x1J3GO6CxYHTBg72jTeX3cZqcqPz
 a4jkle8vDIMAMrqsaVMjO5d0v+gZbgdiSYuzmgY0L6CK5pg/JBzPjMV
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
index dc123447aac5..28873d398cbd 100644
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
 
@@ -3815,8 +3854,12 @@ static int mtk_open(struct net_device *dev)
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
@@ -3871,7 +3914,10 @@ static bool mtk_stop_dma(struct mtk_eth *eth, u32 glo_cfg)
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
@@ -3904,6 +3950,9 @@ static int mtk_stop(struct net_device *dev)
 	if (!refcount_dec_and_test(&eth->dma_refcnt))
 		return 0;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		cancel_delayed_work_sync(&eth->mt7620_stats_work);
+
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
@@ -3917,8 +3966,11 @@ static int mtk_stop(struct net_device *dev)
 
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
@@ -4765,7 +4817,7 @@ static void mtk_get_drvinfo(struct net_device *dev,
 	strscpy(info->driver, mac->hw->dev->driver->name, sizeof(info->driver));
 	strscpy(info->bus_info, dev_name(mac->hw->dev), sizeof(info->bus_info));
 	info->n_stats = MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ?
-			0 : ARRAY_SIZE(mtk_ethtool_stats);
+			1 : ARRAY_SIZE(mtk_ethtool_stats);
 }
 
 static u32 mtk_get_msglevel(struct net_device *dev)
@@ -4800,8 +4852,11 @@ static void mtk_get_strings(struct net_device *dev, u32 stringset, u8 *data)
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
@@ -4821,7 +4876,7 @@ static int mtk_get_sset_count(struct net_device *dev, int sset)
 	struct mtk_mac *mac = netdev_priv(dev);
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
-		return sset == ETH_SS_STATS ? 0 : -EOPNOTSUPP;
+		return sset == ETH_SS_STATS ? 1 : -EOPNOTSUPP;
 
 	switch (sset) {
 	case ETH_SS_STATS: {
@@ -4861,9 +4916,13 @@ static void mtk_get_ethtool_stats(struct net_device *dev,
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
@@ -4991,7 +5050,27 @@ static u16 mtk_select_queue(struct net_device *dev, struct sk_buff *skb,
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
@@ -5383,6 +5462,7 @@ static int mtk_probe(struct platform_device *pdev)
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


