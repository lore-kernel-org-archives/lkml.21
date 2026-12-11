Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025025;
	b=ifj/hO0bFCZEGr/93iLXQ1y52AEPWGN8lZwyie60ltSNd/+8SW4j3w7zHxFEcqTf6Xb5
	 9eoJ9cqSBRLnYsnUUNq8WIc+LjZwT+rvBOVbdeHIwm+O4+RmqAXbfYZ5SDQ11lm+h8eH0
	 jLV7Iqitzzy8COMqAugaPQNvYn/RwodlkGLOtYXNrSpyd6kmmjYAh2PIVDbsXvaheLcbI
	 DJCDQnAiIwt0ZaHtafIUKDpHq1DMNsGi4NVPKDBPeR8X2t7fA4qDkrlIlFTTCMzmzD///
	 NfkwwbTmIPli391C2XYlmjEWURe0lRdECRWCBFox9YjqbCNRvJw0iMB6Wve6HgqgfEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025025;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gx9xHCFaWK1xZ3nu+f/Oe2ZXX0DvvqBrd+ziKPsSJ2Q=;
	b=HuSgfnldVw8UrjKPG7yF7RhE0nucC8YBBbbkQ/pwKimWlr257jOPZF+ijYGwuuVZHJh8
	 ZL2UKrzqJpgGrp85t7zTFs5XYTak6d5Q4R65Xi0mBglVTuRdVW9iBlJfvAx6QKzQl1Jwf
	 dqY8w8eeuYW9a0TJwIVAPzLZoW4UOMGwj6ozYYm2tYBu018PXZjE0TB+BXVOPprursow9
	 LfG0RtE9SU4dN/kHQJhvsNrXdc2R1/cM7oFx9/K82sH+y8GYUc22Itaaa2H6Wd4RdqKzE
	 07TeN+5bjzhZ5qugsgMXqOtMFNWmfQYE4KNW+xL/4SLlpROt7onONrT4qBLvixy1aSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXhgzy0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D44606A68B;
	Fri, 11 Dec 2026 21:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXhgzy0u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025025;
	b=Y5PDVNkeXlKMIKhdoFEtq0+38Hc3TW8dPRsv8wEJUkQNjLZmrKzpwaQp6FrRiNLbBCzr
	 9umD5S2ODtZYuuPvKQ8ToFxPb9Z/aImKlODxuFmno9hW9nxe5Ldv/F6vSiEWy3/v3B6sU
	 WEzbIJuPlFS9FdOpcuLTHQr0rwBi3vyXumJGRBY0H0TrL8uktk18NTVHRcOdTKyw7/ZXq
	 wufWdslOaOyNwfKJkB6goKSWDraAz/XDlMd2p+FSh8Q7z6ORTQvyEbFSbR2nbI6fC5FgZ
	 lXBm53dKxYyJT3JxYWwRLSsGvzJus9Zp6l8AiN/WHzm5oJ470suagRGTJLVjPvl2DIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025025;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gx9xHCFaWK1xZ3nu+f/Oe2ZXX0DvvqBrd+ziKPsSJ2Q=;
	b=KzM6khXAUgf7M9bpNT4wxMdNO07dYWcotIJJpLe05nTcCRCSSkj6Sv+/Utu0D3Yx4p5V
	 EKMvEO3F1/NHwhlUGxZwcGZqUx3k8IFVOVJ54pseK1KHGkM/o50Lg7rVwXZr4GiOO1Uma
	 He3NJOzDvW8g3EXwOPNptEv9lmMVnwNNfs1NQq8Su+DKXABu97Nrb4Y23VJhRDApuCbJ6
	 iHEsNCDrZdVtL9PAnbhCGSQ0GLsMhjWwYzq1oEuySQ+98tdyD9BdZraw3d3WJktoQPmBt
	 7K1gkRhNcfl+upM3uV26gXzQBR2jlKCb8vXlJNQn9iX1uss/8j3rMh27ZNHiF2/Kn7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A8341F01565;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025025;
	bh=Gx9xHCFaWK1xZ3nu+f/Oe2ZXX0DvvqBrd+ziKPsSJ2Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fXhgzy0u3jiJpO7DYaqHKbLE5nwlGpe9OSn39kDTRB2gHe4osPoGYthdM0EL2rD4l
	 b1lOrVQHHPIOxxBNHxTX8WfPfi4fWlA7hbe7BvSo7g8fg64dV7syGz9P59qaYpPmI8
	 56TTQagl+wC0KKIBkYUW8yqxeoK1Pswb4pvL2vlEfWw9MLIe6YziZVz6xdL1RO0bnw
	 syXHWFIVFBUJfg3+qGPaSlRiusbA5IwgUL564HLiZrWZHw0kXI3UOovZjQGlR+sL15
	 fXWc6zgs2BXI88gRfyIDxvZLk9rNpwuVvwZ4mPV4FPIl1OxXdH4t3c9puI4qMrD1AS
	 a+bVR+B+iLhKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A49752ACB;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:03 +0000
Subject: [PATCH RFC net-next v3 3/8] net: ethernet: mtk_eth_soc: carry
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
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-3-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=6797;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=OUKyXlonbeHyw//TX6s56OnBmxxQXrZQSp424NvO1E8=;
 b=+XInt6TdvWCRm5WdhxhDaJu7zlyvgtluzeCTYECV+9gX/K0/9jeNinRBMKBx+yS47EA4i7Qd2
 53MHSCt1dEMDD1r/ZPDGRIRoXC6xxtOyHJJnmlpXr6VotoLZS0hCMeZ
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

Translate between the mtk-oob tagger's METADATA_HW_PORT_MUX metadata
and the MT7620 DMA descriptors: write the destination port map to TXD4
and attach the source port reported in RXD4 on receive.

Move the allocation of the per-port metadata destinations into a
helper and call it before the PHY is connected and DMA is started, so
that a failed allocation is unwound like any other open failure. The
condition for the existing NETSYS v1 hardware untagging path is
unchanged. MT7620 allocates them at probe time, before the conduit is
registered.

Keep the destination on transmitted skbs so the metadata survives
until the driver's transmit path.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 95 +++++++++++++++++++++++------
 1 file changed, 78 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index cc275c8a706a..e82f33a9b3af 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -33,6 +33,8 @@
 #include "mtk_eth_soc.h"
 #include "mtk_wed.h"
 
+static bool mtk_uses_mtk_oob(struct net_device *dev);
+
 static int mtk_msg_level = -1;
 module_param_named(msg_level, mtk_msg_level, int, 0);
 MODULE_PARM_DESC(msg_level, "Message level (-1=defaults,0=none,...,16=all)");
@@ -137,7 +139,10 @@ static const struct mtk_reg_map mt7620_reg_map = {
 #define MT7620_GDMA_STRPCRC	BIT(16)
 #define MT7620_GDMA_CSUM_EN	GENMASK(22, 20)
 #define MT7620_PDMA_BT_16DWORDS	(2 << 4)
+#define MT7620_TX_DMA_FP_BMAP	GENMASK(27, 20)
+#define MT7620_TX_DMA_LAST_PORT	5
 #define MT7620_RX_DMA_L4_VALID	BIT(23)
+#define MT7620_RX_DMA_SP		GENMASK(21, 19)
 
 static const struct mtk_reg_map mt7986_reg_map = {
 	.tx_irq_mask		= 0x461c,
@@ -1694,6 +1699,17 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 	int i, n_desc = 1;
 	int queue = skb_get_queue_mapping(skb);
 	int k = 0;
+	u32 pdma_txd4 = 0;
+
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) &&
+	    mtk_uses_mtk_oob(dev)) {
+		struct metadata_dst *md_dst = skb_metadata_dst(skb);
+
+		if (md_dst && md_dst->type == METADATA_HW_PORT_MUX &&
+		    md_dst->u.port_info.port_id <= MT7620_TX_DMA_LAST_PORT)
+			pdma_txd4 = FIELD_PREP(MT7620_TX_DMA_FP_BMAP,
+					       BIT(md_dst->u.port_info.port_id));
+	}
 
 	txq = netdev_get_tx_queue(dev, queue);
 	itxd = ring->next_free;
@@ -1710,6 +1726,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 		return -ENOMEM;
 
 	mtk_tx_set_dma_desc(dev, itxd, &txd_info);
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620))
+		WRITE_ONCE(itxd_pdma->txd4, pdma_txd4);
 
 	itx_buf->flags |= MTK_TX_FLAGS_SINGLE0;
 	itx_buf->mac_id = mac->id;
@@ -1754,6 +1772,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 				goto err_dma;
 
 			mtk_tx_set_dma_desc(dev, txd, &txd_info);
+			if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) && new_desc)
+				WRITE_ONCE(txd_pdma->txd4, pdma_txd4);
 
 			tx_buf = mtk_desc_to_tx_buf(ring, txd,
 						    soc->tx.desc_size);
@@ -2480,6 +2500,17 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			dev_sw_netstats_rx_add(netdev, skb->len);
 		skb->protocol = eth_type_trans(skb, netdev);
 
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620) &&
+		    mtk_uses_mtk_oob(netdev)) {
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
@@ -3727,6 +3758,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
 #endif
 }
 
+static bool mtk_uses_mtk_oob(struct net_device *dev)
+{
+#if IS_ENABLED(CONFIG_NET_DSA)
+	return netdev_uses_dsa(dev) &&
+	       dev->dsa_ptr->tag_ops->proto == DSA_TAG_PROTO_MTK_OOB;
+#else
+	return false;
+#endif
+}
+
 static int mtk_device_event(struct notifier_block *n, unsigned long event, void *ptr)
 {
 	struct mtk_mac *mac = container_of(n, struct mtk_mac, device_notifier);
@@ -3780,15 +3821,44 @@ static int mtk_max_gmac_mtu(struct mtk_eth *eth)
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
+	    (mtk_uses_dsa(dev) || mtk_uses_mtk_oob(dev)) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3856,22 +3926,7 @@ static int mtk_open(struct net_device *dev)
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
@@ -5286,6 +5341,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 	eth->netdev[id]->netdev_ops = &mtk_netdev_ops;
 	eth->netdev[id]->base_addr = (unsigned long)eth->base;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		netif_keep_dst(eth->netdev[id]);
+
 	eth->netdev[id]->hw_features = eth->soc->hw_features;
 	if (eth->hwlro)
 		eth->netdev[id]->hw_features |= NETIF_F_LRO;
@@ -5664,6 +5722,9 @@ static int mtk_probe(struct platform_device *pdev)
 			err = -EINVAL;
 			goto err_unreg_netdev;
 		}
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			goto err_unreg_netdev;
 	}
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {

-- 
2.53.0


