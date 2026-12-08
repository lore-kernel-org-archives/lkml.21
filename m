Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743863;
	b=to4HmPMdk+wcRoYOJ4KiMSiN/2HGYJM00XtyJUFST+0nxPdExQtqo/4kOyz0jq1q6nk/
	 fShVuLlXGVg2mpzGYMGo5fV+qru4avIdrUBYV5nCV1SUuIbPWimt5s0RLAnCsy0I8TkF1
	 KcTn/6x57O2goG2YlzUU6iMtzMZX6x5iiKGFGF1Q42JSFArx6auobUjdqcdkREfDwzx2W
	 IP+Hs3Va4zOoZ5HwKRH/l5UwiuWmX2gFGhpouvko7bZ67gMFxg8IW5yJkYpnioINf8ioq
	 GMrCtZczAo3TKBE75aCewXVBM1kXxNzFoW6/6tHAT7zcRY0htvObX6A1+LxsBUifndA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743863;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjNDcYxBFj3eRnjTb/rJS+fT9c3G+SlWvsUFX4PZyl8=;
	b=o5CyoUVvXCPJ0696TxYjKqij8XlJrO5ktIhsZDeI9drI/gf+fnL7h8CvGEMe+BN++vDp
	 SwfVS0GgbIgML0AewTaiKF7zmGt8BOQB2x0luShYX0cUSRIuCT4WvN/8hG6Ur99oCfdFB
	 qnkdKv7Jx8rAzwYtbWY8NYGVOGns+Y+TeYuaUqwie+gG3GoNVELcxi6sr7ZVIceHdVUE4
	 9Gsdu+0W+AiSEkom1/EV0+CgnouYzXMvGHd198n/mUR5YaG3PKwRJFStm24E/wmXCNZHM
	 WtFrDosmV80JwlCaSbVIB73Ldq4cXh+K1rhArX5P6pfXLzNkLFBjbcG1bdCiO7Sm51A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8vsDlS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED592606A333;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8vsDlS8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743862;
	b=dG8EzSLsUk6jAAsVLZiHJNsKXKdjqyFN+mDxmS3KkYxClwlUBtiS9xtuF4/tkgVOXW4l
	 UhUk3/qN5l/zbOnLMneVyKrAHbsiRQyRZNLZnEgZ1Y135MEPnoE+3q77J4afZ6ZZaQHOl
	 Pay+qRhbYyaL4Rb5PsuWZPbaQak2+LClry3vWKoym3xX4RC/fTlGtlvYoCwz80qP4tKcD
	 Prjm/oJdirqcTYxLxAfUyzdPumNIeygJcMYa0vQ9hk250VPQ/RdMq5zwJ6JBiJJbMMwB8
	 kUALphUdV5bAXNCqRdzaST/RSdLtVLsha5uuBcwUD/2vyvfVHBTIOAw9wh4eMNeXhXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743862;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjNDcYxBFj3eRnjTb/rJS+fT9c3G+SlWvsUFX4PZyl8=;
	b=daTE0ZUnAf5ZYubQf+sgEHEUv5N/xzPzCFFPqv7mKeszTe+14CyhAe/4aZ8JvdZs253a
	 KqYjRoObnHyqniJoWaE0qRcje4rlmCjqn1mwViz2BWya3fHil7gbn54sAMrQXYTLpEZyn
	 WVAWdMOpTBFVhvIP7REVZR9W/i9OLyBYY9y3bVx/z+EqVF48jHbvWQqs9aiogT9TFLAfC
	 c9dMkfyP1L9gTkBhwa7sgGZzvzagzpj1BOd4GLjPep1rYPgfEqrgZU0XrlyaclygzpL1B
	 6bLChEpW6oZAraPRNZ0GjyT6fXwFYgs2Y098bckNbfCMvwFjmyKelLENduwtL9Ju2WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A1761F00A07;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743862;
	bh=kjNDcYxBFj3eRnjTb/rJS+fT9c3G+SlWvsUFX4PZyl8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N8vsDlS8pXLYO+PeeQNz1gyv2EYF6/8LCZVLuTJ0dv9Nuf19AIpAtUHJwneDMGoFw
	 Coukq91PPE/emwuG9YAh72gCRAgXF7VOucER4fupgMLxMd+VEZys+4PhLCjF9paKgT
	 ZlPTjTNWDe467Pp5a5oDHwWs4rlo4irqS78kBbahYvtYqSAPKwS1Y4rS+rmIEgEHzL
	 V8+ZMc1yn9nQHe72NPb+RrZizWm/hSFktRmJK/pcaLB34QIxsTFnnhfaq3OQmhGJqH
	 xtMvkiWER11xDJ1o0ZLjIfdL5mwwqIr+SwahBNJLXxz65tMoWyjo9WSvMp18k5J7zN
	 aroJIWplmMTcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7F9051384;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:30:34 +0000
Subject: [PATCH net 1/2] net: ethernet: mtk_eth_soc: fix PDMA TX buffer
 ownership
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
Message-Id: <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743860; l=4554;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=TsTOq6ya/sH1/Rekb/dIiJIklIkV/kZFMicAZELKx8o=;
 b=mluZQywsIdo7HBei8+ETqGZljdithHjtqDA7YH05iIVKccr4TYbRxpsCBnOVDUqeWYeepKVXc
 MRoIfm5u1bGC9we4Afk+PuXmG9TEHNgsBm1xLNvWpC7iu5cwywinFbt
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

PDMA packs two DMA buffers into each descriptor and completes
descriptors one at a time. mtk_tx_map() stores the skb in the tx_buf of
the first descriptor, so mtk_poll_tx_pdma() frees a multi-descriptor skb
as soon as its first descriptor completes, while later descriptors still
point at its fragments.

Keep the skb on the last descriptor of the frame instead. QDMA keeps
its current placement.

The same function has three related problems on the PDMA path:

- The descriptor slot is chosen from the fragment index, so a fragment
  that is split because it exceeds the maximum buffer length reuses a
  slot that is already populated. Alternate on the number of mapped
  segments instead.

- The error unwind stops at the descriptor that was about to be used.
  When that descriptor is the ring tail it has not been mapped, and
  when the failing segment shares the previous descriptor, that
  descriptor is skipped. Track the last descriptor that was actually
  mapped and unwind through it.

- The linear head is mapped with dma_map_single() but unmapped with
  dma_unmap_page(). Use the matching call; fragments keep the page API.

These were found by code inspection while preparing MT7620 support,
which uses the same PDMA path with scatter-gather. They have not been
reproduced on MT7628/MT7688 hardware.

Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 30 ++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 6c8b039fad41..afc92e39c5fa 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -1422,10 +1422,16 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
 		}
 	} else {
 		if (dma_unmap_len(tx_buf, dma_len0)) {
-			dma_unmap_page(eth->dma_dev,
-				       dma_unmap_addr(tx_buf, dma_addr0),
-				       dma_unmap_len(tx_buf, dma_len0),
-				       DMA_TO_DEVICE);
+			if (tx_buf->flags & MTK_TX_FLAGS_SINGLE0)
+				dma_unmap_single(eth->dma_dev,
+						 dma_unmap_addr(tx_buf, dma_addr0),
+						 dma_unmap_len(tx_buf, dma_len0),
+						 DMA_TO_DEVICE);
+			else
+				dma_unmap_page(eth->dma_dev,
+					       dma_unmap_addr(tx_buf, dma_addr0),
+					       dma_unmap_len(tx_buf, dma_len0),
+					       DMA_TO_DEVICE);
 		}
 
 		if (dma_unmap_len(tx_buf, dma_len1)) {
@@ -1597,7 +1603,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	const struct mtk_soc_data *soc = eth->soc;
-	struct mtk_tx_dma *itxd, *txd;
+	struct mtk_tx_dma *itxd, *txd, *last_mapped;
 	struct mtk_tx_dma *itxd_pdma, *txd_pdma;
 	struct mtk_tx_buf *itx_buf, *tx_buf;
 	int i, n_desc = 1;
@@ -1626,6 +1632,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 		     k++);
 
 	/* TX SG offload */
+	last_mapped = itxd;
 	txd = itxd;
 	txd_pdma = qdma_to_pdma(ring, txd);
 
@@ -1638,7 +1645,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 			bool new_desc = true;
 
 			if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) ||
-			    (i & 0x1)) {
+			    !(k & 0x1)) {
 				txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
 				txd_pdma = qdma_to_pdma(ring, txd);
 				if (txd == ring->last_free)
@@ -1673,12 +1680,19 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 			setup_tx_buf(eth, tx_buf, txd_pdma, txd_info.addr,
 				     txd_info.size, k++);
+			last_mapped = txd;
 
 			frag_size -= txd_info.size;
 			offset += txd_info.size;
 		}
 	}
 
+	/* PDMA completes descriptors individually. Keep the skb until all
+	 * of its mapped fragments have been consumed.
+	 */
+	if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
+		itx_buf = mtk_desc_to_tx_buf(ring, txd, soc->tx.desc_size);
+
 	/* store skb to cleanup */
 	itx_buf->type = MTK_TYPE_SKB;
 	itx_buf->data = skb;
@@ -1725,9 +1739,11 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 		if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
 			itxd_pdma->txd2 = TX_DMA_DESP2_DEF;
 
+		if (itxd == last_mapped)
+			break;
 		itxd = mtk_qdma_phys_to_virt(ring, itxd->txd2);
 		itxd_pdma = qdma_to_pdma(ring, itxd);
-	} while (itxd != txd);
+	} while (true);
 
 	return -ENOMEM;
 }

-- 
2.53.0


