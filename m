Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762368;
	b=BCDMPSB3DTsWjql//fooKbOvNDiLAa/tOTuIdWR+WRnYtzO3alFyFhWO1mGge/IWTOKJ
	 a6CpSIOz5PCUbDyLKUE8CQLTB+bUzTtft2OSl9ZW0Qf2iUaV5+a1kSu64FkKLOr3GyADx
	 9oa7RabXc66x9dPV+SeDIhDp2nSxnE927CDYkaMjRQyURo1BtN8ZotQvXXu5XRDNgXdQc
	 JGmhD5Wlk2N1KEB+J1+AVU7EThRtwhCAljZWMFKiIpDC9Wxj1aaq2Wn10klNAXheYk98N
	 NUpp69/bHKpRWesG5vSJq4//BiG4RTl/e8Lw8Ec/0FIfDjSclco1qJ4VsN7fOcaeGyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lU/MaETwV4WrEHPF4vWnkEkscBEFfZpTpSluTNAZU6g=;
	b=YIfDFGdAmc+Ums8aZfhSXVsZSgOIJDNhPcNA9+heqnnf+8YeUxq3mUczz94TVIhX9Mio
	 a4se5WriduZQmKGbOjZ4maHI5IH4AEl5yHp1MuewkEcU5XLGv0swA+1DJXu0s8o1mX+8s
	 EwHWjNq32HPHYVlAjcMP92Dxxa1QJK+xFEWXgzMd1Ju3YDNjzsuBhlPwjR7EQhzJy2Wtr
	 Pp5nF9gtx5t1huVCIfOezwdR/svyOghRBANmOz3HqInGQpR5xNvzYO8fYnwfPRPMYYLet
	 8M5b6i1pH/4X7C9zlJeziLFb/3mTpDlkfem0Z3ckY9RhsOsm83vVRnsTW1404B6GGwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsTWiB45;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B975606A697;
	Tue,  8 Dec 2026 20:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsTWiB45
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762368;
	b=e5N+wa2OwTf6pMng+oQXabZJG4mXKNzgMtYlwvr2wGBb/LLQfWkBEDxrWtkdrTzYBeV+
	 YwtFnqDvEoC9crrd1M2oVi7MT84vJDu6tB69pZDaLSL2F/yFanPR/P7qQHbYhgcoMxw9S
	 1QPGJjtg+WYiak3w7Cb5RNDdaceT8gJXamEG7v8jEa9F2+cHrnIlms+zARkbV0qygltmG
	 7c8AFTs8y/0aL3KkZNPtIO1RXsgj1rOg1BPZbQiyxnFIZI/fjTsq/d/28GZTyHPakaoS/
	 ec07Ztzr9yC8GutYg84zTaUK5Ojnu7iIAqmQ7BXAb3G3Q6Sws7CWc/M/q4vILNmy4FQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lU/MaETwV4WrEHPF4vWnkEkscBEFfZpTpSluTNAZU6g=;
	b=Mw7LKDCOrH7y9jVcBWxWHVVhnLiV5++f8sbu36gmOiulxGY5PJRNYSkq2Ee+vPbwNBTO
	 tjYm7vEkvjT4ZgqlFKCUWwsOfxw1C05aH8ZcUnfa4IEPoZ2cluj4VWXwED9vt7g0KzDRi
	 JxAR9yC9PTytEJB8GTlFs7T5IZQ6JMrFd7RVPi92ZtzofK77cNSS1vnd0E326JIC91V7K
	 C0JKCJG3VnUrK4NEL7AIi1NjjDhJRO6xRi4kdYcgWXtRVPDF7h7bnm55mp5YEmVegqIRF
	 JYE80pZkl8YwvqY6OdvTw+VYb4knb7iySY3MSbeaLzGRSnKsDpVcE8tCAeGwwpxnLcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9150F1F00A06;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762368;
	bh=lU/MaETwV4WrEHPF4vWnkEkscBEFfZpTpSluTNAZU6g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IsTWiB456ITBy7Lb5C2Pn2r3P092O/fgrrkBzd5g1UrzFntU/FjzjKGJVXPFMpdEO
	 52QDUifw14k8VKY7aNdxAllGg1cZoua1XmjkcuQN+xd7gkIbF7yxaZYPuUdPZhuZbP
	 XsJQVFeNKSMj+AWePAVyYhdg3EyD+tu/+jrmmyQ31Y5WgoWMB1IJaTWuDXCwUyfmtB
	 ySJXWklvG0BIXTiBmvkl+TNOAA24rbitOePV7Sc8bsJpW7+j/mIXZM5dHS13MQKE/8
	 g14dhtXbYcRpmcAcvSeC6UzZUJIekrzCVAJVYyqyKkBlb/lmJS9Xy3xQ7ieaE75Vhj
	 nSyK9VoXqxbKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1F092515A0;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:28 +0000
Subject: [PATCH RFC net-next 3/8] net: ethernet: mtk_eth_soc: carry MT7620
 DSA ports in DMA descriptors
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
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-3-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=7349;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=9FPYuV8mvY//MIZkb+lfhI4tlZ3QNKqSs4bzT3Fm3Q8=;
 b=uIAaprMEbr1THlMOfyg/epoRaCmoSpn6y5ua+6C8GoMoVduoW5cF8+2GMjX6bAllvPd13lt/y
 tNU1XA3BtVHClMqaRn0bIGXr/J7csqzeE925RgFESXGAkDg2oF6aNgs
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
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  1 +
 2 files changed, 77 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index eb3119efa109..07e1a9400d80 100644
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
@@ -135,7 +137,10 @@ static const struct mtk_reg_map mt7620_reg_map = {
 #define MT7620_CDMA_CSUM_EN	GENMASK(2, 0)
 #define MT7620_GDMA_CSUM_EN	GENMASK(22, 20)
 #define MT7620_PDMA_BT_16DWORDS	(2 << 4)
+#define MT7620_TX_DMA_FP_BMAP	GENMASK(27, 20)
+#define MT7620_TX_DMA_LAST_PORT	5
 #define MT7620_RX_DMA_L4_VALID	BIT(23)
+#define MT7620_RX_DMA_SP		GENMASK(21, 19)
 
 static const struct mtk_reg_map mt7986_reg_map = {
 	.tx_irq_mask		= 0x461c,
@@ -1617,8 +1622,7 @@ static void mtk_tx_set_dma_desc_v1(struct net_device *dev, void *txd,
 	WRITE_ONCE(desc->txd3, data);
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
-		/* Let the switch perform normal destination lookup. */
-		data = 0;
+		data = FIELD_PREP(MT7620_TX_DMA_FP_BMAP, info->port_map);
 	} else {
 		data = (mac->id + 1) << TX_DMA_FPORT_SHIFT;
 	}
@@ -1726,6 +1730,17 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 	int i, n_desc = 1;
 	int queue = skb_get_queue_mapping(skb);
 	int k = 0;
+	u8 port_map = 0;
+
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) &&
+	    mtk_uses_mtk_oob(dev)) {
+		struct metadata_dst *md_dst = skb_metadata_dst(skb);
+
+		if (md_dst && md_dst->type == METADATA_HW_PORT_MUX &&
+		    md_dst->u.port_info.port_id <= MT7620_TX_DMA_LAST_PORT)
+			port_map = BIT(md_dst->u.port_info.port_id);
+	}
+	txd_info.port_map = port_map;
 
 	txq = netdev_get_tx_queue(dev, queue);
 	itxd = ring->next_free;
@@ -1779,6 +1794,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 			txd_info.size = min_t(unsigned int, frag_size,
 					      soc->tx.dma_max_len);
 			txd_info.qid = queue;
+			txd_info.port_map = port_map;
 			txd_info.last = i == skb_shinfo(skb)->nr_frags - 1 &&
 					!(frag_size - txd_info.size);
 			txd_info.addr = skb_frag_dma_map(eth->dma_dev, frag,
@@ -2517,6 +2533,17 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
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
@@ -3734,6 +3761,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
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
@@ -3787,15 +3824,44 @@ static int mtk_max_gmac_mtu(struct mtk_eth *eth)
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
@@ -3863,22 +3929,7 @@ static int mtk_open(struct net_device *dev)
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
@@ -5274,6 +5325,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 	eth->netdev[id]->netdev_ops = &mtk_netdev_ops;
 	eth->netdev[id]->base_addr = (unsigned long)eth->base;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		netif_keep_dst(eth->netdev[id]);
+
 	eth->netdev[id]->hw_features = eth->soc->hw_features;
 	if (eth->hwlro)
 		eth->netdev[id]->hw_features |= NETIF_F_LRO;
@@ -5652,6 +5706,9 @@ static int mtk_probe(struct platform_device *pdev)
 			err = -EINVAL;
 			goto err_unreg_netdev;
 		}
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			goto err_unreg_netdev;
 	}
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index d33fd82cb704..70942e1496ef 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1140,6 +1140,7 @@ struct mtk_tx_dma_desc_info {
 	u32		size;
 	u16		vlan_tci;
 	u16		qid;
+	u8		port_map;
 	u8		gso:1;
 	u8		csum:1;
 	u8		vlan:1;

-- 
2.53.0


