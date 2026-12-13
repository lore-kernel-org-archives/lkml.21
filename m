Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121090;
	b=rZgSEPpq5S44RS279VvX3QOqyjj7naBHjTMQVLKkak8LgJPg6VtrlT22l0cAeCe0j+cr
	 MQNwels/3MJp+t3MgbGfNHDB8YhmFapE690rEKrLNR5C8Ak6V1Sp4IkHvsZag4eNFzGcp
	 exnvzmCyyqZWHUHihfSrJ9I8ONi8ho58yq8YsWdg8C1y6G6/WNf1ZjCchjGkUtwcg2JPG
	 eYgTCgfoOYthTkP5GXS0WE7baCcSLHWuegwL2k5Biz63Z3FhZhkfP6JYvgVGcYzjm1m/5
	 6OcHbJuF/RhDj4vXWnNxTgCSHS+SRtNoZb2VZSPm9vqsTArL/eD9hUerynll8/l+q0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121090;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eI7WWvh4BfQN1LA7JlJQatbPjKHYVDCx4F2u43Nr4aM=;
	b=iuuYgiub7zK3B+Mu6H+4jkRnA8wjYKdKWAOTmYnWEFCHcmxVyCm2H9VEsGNz5iY0B2F7
	 mExYxM5XnJwFt0ESp10wFFXQ9h2QNPV3sENX779kAZcy5QFDr2h5RH1Tj+fCcJ39Qd0Ee
	 YALa45HsINK6Y9GHVSw8N4dxMcxlmxLmUdp1a2iii2ThplpKjaICciOzNYApav833JqGO
	 xqNLpigRwLiOcfVE3NUMP6grClSbWXGLg7nexaICtHappMUVvRft4w6HK1T2Q0hlX2HQz
	 0pZP7QDURS3ifYs4PKhj1+nAStmePDXchXP1F2sVW58W8vJ+a03JeSMZAnKvYb58Lig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAjoMtZx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFF7606A336;
	Sun, 13 Dec 2026 00:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAjoMtZx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121090;
	b=D4KR91Wy/sa5QN+PXLrQ+PLk+ZyOhXAh2JwfMWCxzPFXPw2EaICwNg7AyU/GUm1cGH7x
	 AFB+6cFYiitro3rYFLDBTx9qNrWyqV9UNe2athy3o5EQvT5bpxEqlFpPKFkfntufmpx4i
	 ETpLqVRGrBVJRmiwS6/ARCjhMoPBbGIxdej9VUfqwXFk3IETIrC4zd84brOGRLViPzbJW
	 Oj15xqcmO2wKT8lC4tWCFqak9sY4NFveYvzOjwkqNyECMWBUGuanLC66PCQz4pkWmpr6Z
	 GhO11MmZdCMk9+1Ug3bRqTeiEW1qfV6/BipJrG44s0SAkdjK3FpBdj5ZlgG8kBHSu8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121090;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eI7WWvh4BfQN1LA7JlJQatbPjKHYVDCx4F2u43Nr4aM=;
	b=zUNucWzxgOwLFU94P/tnT3nP7NdnyroaZaa9dWCnmXV2YYt8pkRFNuIVs4aa2iwT2l2j
	 kxHKtrg5tuQ/xOFDzy1xm1qOK8P8Spr9GmA8idhM2nF5QprL5qLWxr+7DAgXfT+oAzuN+
	 pWUcPGVDwYhSNcuHeiLCfA/ltwQ3V9UIlxsAhn91j0XvNZbmoRXdB+JXU5JhDhgIm1wWp
	 9+JD7qtHPOSE5Za6SDEuErvtbkrwbISNWCZ/40KN+5/j5adgDVc9z7kcOo99gkv24JKwB
	 jxNRH1LjtNrysAsuFODg6HWb4EiWJIvTh7j97UVkceCdSiI20TvEfGnID8V/0T6YfkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85A891F01563;
	Sun, 13 Dec 2026 00:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121090;
	bh=eI7WWvh4BfQN1LA7JlJQatbPjKHYVDCx4F2u43Nr4aM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YAjoMtZxllugcla3wp8JNlXwwrPrB0qtoEgxzxoDjz2clWNIqhaYu1AMygjqWz0Oa
	 r1amQQe738iXpHBxKidYw8Tsi+1aUvvataW1g3cLS6uIjju5OyvId3wuJtYiFWvKGb
	 4aQs0pChmZTRfeMema5dabiRGUDSyRb9Qb4EQ51MHi08MW3Fl1I06WtjWitqTBIRkP
	 IX25ZYCKrvLw/kdolvkDvxZ/4EaqjEBbWyx2Scn5jyw/B7BiUBPKU6gJ7y+iJoiwS8
	 LA2VvRGhIC7ti7FResATczBaAeZ2L1I+E2W8gdfL6LZzWQnCqWNuODo3Fxjly3MoNO
	 S1QiDqw1iGHLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E055153157;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 00:18:02 +0000
Subject: [PATCH RFC net-next v5 6/6] net: ethernet: mtk_eth_soc: report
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
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-6-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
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
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=9187;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=/raCTAFuty55G4v1bblXhrDRk/TIWR2T2H+ThPoa4vk=;
 b=vY0pKoz6HlJ05obsIby+Y/WmQpWSpGDLCI1rzZaHbbDgI/B1jvfRvRX+CtXagEg2fw1yaursT
 H7rO/3taKy0AJ2C9Wz8d+a80Hd7SnEsqRYwkjb9axfwLKYuihEM9AaV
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

GDM1 counts packets with a bad IP, TCP or UDP checksum and forwards
them to the stack. Report that device-wide count as rx-csum-bad via
the netdev family. There is no per-queue breakdown.

The good-byte counter does not specify IEEE data-and-padding octets.
The flow-control counter does not distinguish PAUSE from other control
frames in the register description. Leave those counters unexported.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_20121101.pdf
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 120 +++++++++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |   1 +
 2 files changed, 109 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 1218fdfcd66e..02061c9cee73 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -27,6 +27,7 @@
 #include <net/dsa.h>
 #include <net/dst_metadata.h>
 #include <net/netdev_lock.h>
+#include <net/netdev_queues.h>
 #include <net/page_pool/helpers.h>
 #include <linux/genalloc.h>
 
@@ -1164,15 +1165,21 @@ void mtk_stats_update_mac(struct mtk_mac *mac)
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
@@ -1247,6 +1254,25 @@ static void mtk_stats_update(struct mtk_eth *eth)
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
+	struct delayed_work *dw = to_delayed_work(work);
+	struct mtk_eth *eth = container_of(dw, struct mtk_eth,
+					   mt7620_stats_work);
+
+	mt7620_stats_read(eth);
+	schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+}
+
 static void mtk_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *storage)
 {
@@ -1255,7 +1281,24 @@ static void mtk_get_stats64(struct net_device *dev,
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
+		storage->rx_errors += checksum_errors +
+				      storage->rx_over_errors +
+				      storage->rx_crc_errors +
+				      storage->rx_length_errors;
 		return;
 	}
 
@@ -3813,8 +3856,12 @@ static int mtk_open(struct net_device *dev)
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
@@ -3869,7 +3916,10 @@ static bool mtk_stop_dma(struct mtk_eth *eth, u32 glo_cfg)
 		break;
 	}
 	if (i == 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
-		int err = mt7620_reset_fe(eth);
+		int err;
+
+		mt7620_stats_read(eth);
+		err = mt7620_reset_fe(eth);
 
 		if (err) {
 			dev_err(eth->dev, "PDMA reset failed: %d\n", err);
@@ -3902,6 +3952,9 @@ static int mtk_stop(struct net_device *dev)
 	if (!refcount_dec_and_test(&eth->dma_refcnt))
 		return 0;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		cancel_delayed_work_sync(&eth->mt7620_stats_work);
+
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
@@ -3915,8 +3968,11 @@ static int mtk_stop(struct net_device *dev)
 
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
@@ -4995,7 +5051,44 @@ static u16 mtk_select_queue(struct net_device *dev, struct sk_buff *skb,
 	return queue;
 }
 
+static void mt7620_get_base_stats(struct net_device *dev,
+				  struct netdev_queue_stats_rx *rx,
+				  struct netdev_queue_stats_tx *tx)
+{
+	struct mtk_mac *mac = netdev_priv(dev);
+	struct mtk_hw_stats *hw = mac->hw_stats;
+	unsigned int start;
+
+	do {
+		start = u64_stats_fetch_begin(&hw->syncp);
+		rx->csum_bad = hw->rx_checksum_errors;
+	} while (u64_stats_fetch_retry(&hw->syncp, start));
+}
+
+static const struct netdev_stat_ops mt7620_stat_ops = {
+	.get_base_stats	= mt7620_get_base_stats,
+};
+
+static void mt7620_get_eth_mac_stats(struct net_device *dev,
+				     struct ethtool_eth_mac_stats *stats)
+{
+	struct mtk_mac *mac = netdev_priv(dev);
+	struct mtk_hw_stats *hw = mac->hw_stats;
+	unsigned int start;
+
+	if (stats->src == ETHTOOL_MAC_STATS_SRC_PMAC)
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
 static const struct ethtool_ops mt7620_ethtool_ops = {
+	.get_eth_mac_stats	= mt7620_get_eth_mac_stats,
 	.get_link_ksettings	= mtk_get_link_ksettings,
 	.get_drvinfo		= mtk_get_drvinfo,
 	.get_msglevel		= mtk_get_msglevel,
@@ -5223,8 +5316,10 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 	mac->phylink = phylink;
 
 	SET_NETDEV_DEV(eth->netdev[id], eth->dev);
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
 		eth->netdev[id]->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
+		eth->netdev[id]->stat_ops = &mt7620_stat_ops;
+	}
 	eth->netdev[id]->watchdog_timeo = 5 * HZ;
 	eth->netdev[id]->netdev_ops = &mtk_netdev_ops;
 	eth->netdev[id]->base_addr = (unsigned long)eth->base;
@@ -5399,6 +5494,7 @@ static int mtk_probe(struct platform_device *pdev)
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


