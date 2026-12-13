Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205496;
	b=pBo3Djgi7C7mjNkKO3F4i7ess9MeH1iEDcTsBjcsLnnqVel60cwrmgWP66ixAby9OBrV
	 Iq/IxpzsUEK8ZVYYQBh7gTjLydDe+4AhVEpJZ3SzAQaoGrrCIwMaTJRP6mCLh9Y0RkLH3
	 tTNBpiMo9ebClNPmb+ad3plkKEvSwhzfa9LWaKbvh/9igyb+wXT2nley+Hf9WQzagp5gI
	 aprF7Z9pvH3zAFAhj8pUpZxQP5SUTJUh0ryvW7lbOpxu6ONpxMiv3RSSfzYxL2xyZnApi
	 MF8XbP2WMEvhyLLLPmPj1x/T0LN1AmMXG6LcW4Xkg3K+Q4dFbM+d50ekKvwN91ElQ4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205496;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hEf5DmMvrsEmVdj+DEXmGmgfAZTu5rmpySsYh81PaSc=;
	b=3MMZXpDZxZaK9+HcG0bJg3c2bEOlCior7+Ql3GWrUqPKBUSweN/gEpXMVxU8iF6S15Qr
	 Xk38V4i3OqX2/cdbj7wZ6IoLjC5P8pFn6Pc2PdV6C8vyt1dtvzQgD/8qFMWhsjG9R8z7E
	 w/O6NK9r6cLn51qO0HPrUBsrBWP8Ndfpj8i9oWt++ddQdwkRsTz7Ofs0CzCxqfzXDNqLI
	 sB3/x0OScMgAGAip7e5vdMgcb5xpEZh1oKTA37R2dvAf/F30LjmgX07/aTtLJJuxY4sk4
	 dL5Ss66Bnuu2tzBq2iiUi4WwZpA9IrUj3oAb6lAwvApTOsL55L6bRILR2e1p6FTwXhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH89rSYC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011B5606A327;
	Sun, 13 Dec 2026 23:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UH89rSYC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205495;
	b=c132sEAV/49sPiCFLY4ITfhpzZ5DbFu/EeUpCKPvnirmBcpizRW+/xFZ7Pt94PdllNCY
	 6XWiSLDOooj47mWieWL46qHtaCpn4kwYO3D4vN8xNnLJUmlebqwZ0wSVhwaO2g3+9nA9W
	 V4R5csLs9FUER8qyPt0vsnIlnptRgsSJHbFS28/GeunqLTc2sApV8d9Xv3fJEL7TQ2fnL
	 ZPx+Plkl0luGsIr9G38SehYJ82BreenFtdIPAfLopEkv8pq7ptq3iAoiV5qN9Oudu9sNZ
	 IZF6qCOO/Ys6FAYNuNaEowMRn5UqqBtjJrTtgg7ZfoSheUsuYy6cG7TpnDNNxdXpy2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hEf5DmMvrsEmVdj+DEXmGmgfAZTu5rmpySsYh81PaSc=;
	b=SMQGMjnrr2rQvpMyn2wraZ2lRK0B9JLAwrhP2HXomaf2YaQgg1A3qgVK8iDNvtWqpNXV
	 JMB8xdNq8VIKkC/GMWCOdzP2lFBEPo1qk+47Y7XfcLjL4Nn2tynUeV1dHvqz8zJfoxD37
	 n8gmJKRSmcJR8zzKNBdS4SNx4yaSt855yqWxIpUtOTN/ASWnz4H62v0Zl87ZeeWVFQp8t
	 Ph+5bbCRbsym+Nrvjd3MiP7Swu2JMbfks+y2SNXcXAqQeizdlyu5oPJBypDsEB5yfcJ4m
	 ri6yyoRh4bgMRStVd/McnFT6/xihojskrbHylSbjHWpZT4Ik9U3LVLYitjFAkW3JKVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D9CA71F01565;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205495;
	bh=hEf5DmMvrsEmVdj+DEXmGmgfAZTu5rmpySsYh81PaSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UH89rSYCa9GapIqhEw+D9iXXUDk+a/JP3A1uWQsJDKYZpKhzgMlPZUw7nem57NQ3l
	 LcErhxzNBbRTPCNmkEEj4uJbC5ABa0XlYD688DVPT86dR9eOg3ceNiEhUTUQGe/JOG
	 iA7YkZerlwCPYkhd5BfeLCVvpf5+z3/umkvj5o6f00UCqvyf9RI3qs+72mV4Lc5yy/
	 4prnzH+3WtS34IGg8SAW3BHbpamr369zdhtzxChbIg/2+28sx73dwU5Gu+6hmS48Oo
	 eyGXOd+V8QpB11TfI+3vdI5+oyhm1JFdquZkmh07/xPcZ3dpjD22UFgWE2t6shx0UG
	 OORkpeQGKyLqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 649D35378E;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:52 +0000
Subject: [PATCH RFC net-next v5 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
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
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-3-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=6180;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=A1DGNbol7BBwWnLxh7wHGK2icuRPxCkkytKTX8Q1lyI=;
 b=4O5T5G18rVedMYpY3GQykfeMDg2PuImtR/Sb/e5EIQOTBq1jHKbmDL6QVhN3n/Rf+zGo+wBPL
 UXwKyN5+jgHB0gaHIBLfxhIvdO0N/jwaYZraqIalbBhCmrQOxOXC7Tl
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Use the port and fixed conduit stored in METADATA_HW_PORT_MUX to
build the destination bitmap in TXD4. Attach the source port from
RXD4 when eth_type_trans() identifies a DSA packet. This avoids
walking the DSA port or its tag operations in the data path.

The conduit can already be up when the switch binds. Allocate the
receive metadata and preserve TX destinations before registering
the MT7620 netdev when the OOB tagger is enabled. Keep the existing
NETSYS v1 allocation in the open path.

OpenAI Codex (GPT-6) assisted with the implementation, tests and
changelog in response to Sashiko review.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 88 +++++++++++++++++++++++------
 1 file changed, 71 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 02061c9cee73..5387471d74d3 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -138,7 +138,10 @@ static const struct mtk_reg_map mt7620_reg_map = {
 #define MT7620_GDMA_STRPCRC	BIT(16)
 #define MT7620_GDMA_CSUM_EN	GENMASK(22, 20)
 #define MT7620_PDMA_BT_16DWORDS	(2 << 4)
+#define MT7620_TX_DMA_FP_BMAP	GENMASK(27, 20)
+#define MT7620_TX_DMA_LAST_PORT	4
 #define MT7620_RX_DMA_L4_VALID	BIT(23)
+#define MT7620_RX_DMA_SP		GENMASK(21, 19)
 
 static const struct mtk_reg_map mt7986_reg_map = {
 	.tx_irq_mask		= 0x461c,
@@ -1698,6 +1701,18 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 	int i, n_desc = 1;
 	int queue = skb_get_queue_mapping(skb);
 	int k = 0;
+	u32 pdma_txd4 = 0;
+
+	if (IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB) &&
+	    MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620)) {
+		struct metadata_dst *md_dst = skb_metadata_dst(skb);
+
+		if (md_dst && md_dst->type == METADATA_HW_PORT_MUX &&
+		    md_dst->u.port_info.lower_dev == dev &&
+		    md_dst->u.port_info.port_id <= MT7620_TX_DMA_LAST_PORT)
+			pdma_txd4 = FIELD_PREP(MT7620_TX_DMA_FP_BMAP,
+					       BIT(md_dst->u.port_info.port_id));
+	}
 
 	txq = netdev_get_tx_queue(dev, queue);
 	itxd = ring->next_free;
@@ -1714,6 +1729,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 		return -ENOMEM;
 
 	mtk_tx_set_dma_desc(dev, itxd, &txd_info);
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620))
+		WRITE_ONCE(itxd_pdma->txd4, pdma_txd4);
 
 	itx_buf->flags |= MTK_TX_FLAGS_SINGLE0;
 	itx_buf->mac_id = mac->id;
@@ -1758,6 +1775,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 				goto err_dma;
 
 			mtk_tx_set_dma_desc(dev, txd, &txd_info);
+			if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) && new_desc)
+				WRITE_ONCE(txd_pdma->txd4, pdma_txd4);
 
 			tx_buf = mtk_desc_to_tx_buf(ring, txd,
 						    soc->tx.desc_size);
@@ -2490,6 +2509,17 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			dev_sw_netstats_rx_add(netdev, skb->len);
 		skb->protocol = eth_type_trans(skb, netdev);
 
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620) &&
+		    skb->protocol == htons(ETH_P_XDSA)) {
+			unsigned int port;
+
+			port = FIELD_GET(MT7620_RX_DMA_SP, trxd.rxd4);
+			if (port < ARRAY_SIZE(eth->dsa_meta) &&
+			    eth->dsa_meta[port])
+				skb_dst_set_noref(skb,
+						  &eth->dsa_meta[port]->dst);
+		}
+
 		/* When using VLAN untagging in combination with DSA, the
 		 * hardware treats the MTK special tag as a VLAN and untags it.
 		 */
@@ -3788,15 +3818,44 @@ static int mtk_max_gmac_mtu(struct mtk_eth *eth)
 	return max_mtu;
 }
 
+static int mtk_dsa_metadata_init(struct mtk_eth *eth)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
+		struct metadata_dst *md_dst = eth->dsa_meta[i];
+
+		if (md_dst)
+			continue;
+
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			return -ENOMEM;
+
+		md_dst->u.port_info.port_id = i;
+		eth->dsa_meta[i] = md_dst;
+	}
+
+	return 0;
+}
+
 static int mtk_open(struct net_device *dev)
 {
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct mtk_mac *target_mac;
-	int i, err, ppe_num, mtu;
+	int err, ppe_num, mtu;
 
 	ppe_num = eth->soc->ppe_num;
 
+	if (!mtk_is_netsys_v2_or_greater(eth) &&
+	    mtk_uses_dsa(dev) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3864,22 +3923,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (mtk_uses_dsa(dev) && !eth->prog) {
-		for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
-			struct metadata_dst *md_dst = eth->dsa_meta[i];
-
-			if (md_dst)
-				continue;
-
-			md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
-						    GFP_KERNEL);
-			if (!md_dst)
-				return -ENOMEM;
-
-			md_dst->u.port_info.port_id = i;
-			eth->dsa_meta[i] = md_dst;
-		}
-	} else {
+	if (!mtk_uses_dsa(dev) || eth->prog) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -5324,6 +5368,11 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 	eth->netdev[id]->netdev_ops = &mtk_netdev_ops;
 	eth->netdev[id]->base_addr = (unsigned long)eth->base;
 
+	/* The conduit can be opened before the switch binds. */
+	if (IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB) &&
+	    MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		netif_keep_dst(eth->netdev[id]);
+
 	eth->netdev[id]->hw_features = eth->soc->hw_features;
 	if (eth->hwlro)
 		eth->netdev[id]->hw_features |= NETIF_F_LRO;
@@ -5686,6 +5735,11 @@ static int mtk_probe(struct platform_device *pdev)
 			err = -EINVAL;
 			goto err_unreg_netdev;
 		}
+		if (IS_ENABLED(CONFIG_NET_DSA_TAG_MTK_OOB)) {
+			err = mtk_dsa_metadata_init(eth);
+			if (err)
+				goto err_unreg_netdev;
+		}
 	}
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {

-- 
2.53.0


