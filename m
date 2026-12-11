Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009188;
	b=zEi/5jCj28V+nvjLqe+3eJjYT4nL8Waej7c90NJNXslnoF0EaMC31giOcbXeRgHrkIE3
	 kxtsSN56qSnDF35B6kxdUaiC6heVU8kTWvntXOJzQh3DiZtPgkLIHbQpOa7koadWxU9JD
	 22qMLtuRPxb7cNJYDB2abHHaDr0QKiCkGC2MM6SGwo/qI6gvh94PeahcBDjB6X7rXZF0J
	 1UCbd50yto1DU25AZfYOtzIgrFKLrtiCrKYrR6zYJDfi28FovD2L/b5QPTClJutwq9YV/
	 mfXlsapW9sCuQZ0AgK3dMaDVW1koj/TyqWCMa/55fPHhZAUvtu8KvvnRE1gs435GFog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009188;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=vXcAXCDor51e8OsBmR0dKtwxXtwpO1DjNqSxcjm65/M=;
	b=SjjAldWnQlFioXXPAjCoaT9qjUMz5g3YL/po5BEUjjpA7LPeStAz8HD3u1M2bnbfsqvw
	 OtfIilEUKU/HKp30kO6EXWj0oc4LMH94knyqXp4fOU+zHqVCjh4JX02zeZA0FHgS/5p5m
	 zQlIp/mSvSA32s/f6xqBrfRz4HkfABUcSUNHJLkfV5ZE0h+o1bBNqeA5cdOiuoeNMbQw0
	 5zOStdA7715XWaFDJIB7CvYcPUbLYhjtLOk801uUj++FpQvi5uuBRMWjjoPUmY+uqzlPo
	 rFGrmvJIVsMCRgaRcJm9sAUNa0FaQYcnT3zHTX2GwqMfWup8tgHeSPWip4wFgwH+noQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YtE172bX;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F29E606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F29E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YtE172bX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 4EE791A1A53;
	Fri, 11 Dec 2026 17:13:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2299B60223;
	Fri, 11 Dec 2026 17:13:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D67711ED0CC1;
	Fri, 11 Dec 2026 18:12:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797009184; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vXcAXCDor51e8OsBmR0dKtwxXtwpO1DjNqSxcjm65/M=;
	b=YtE172bXMOHFw6ZoLpSN2Pjvu7ah0ytu1+MgAYLpWmDgf9gcL0QaSYb5P6mohi9s1Al5fq
	WjG00VxaEzNhZfjqxg+RZ4rCfvSI2aJXM+UqeseK59Hk5qAqFG6jHwdD/RWEE5Um7s99gV
	xrclM8YZBZ8jj2EoARoPPq9SgGemmfXUfzWXC/9LJZFC4ZFoHmqFCRy6+DA7Akzr+rEW+8
	P6gM3VrdxOcxVnlE0N5KRD4JE59QrAb7Hh0rLdNW2ZoLnd+ymGE5DiNH8X625Uh+Rdf/7b
	vearqICIEt3zudb0awtQkmPZzv8RXcFVpRkTtiJi5ZrcvU0AB4okFjZkBBEG5w==
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
Date: Fri, 11 Dec 2026 18:12:27 +0100
Subject: [PATCH net-next v10 1/7] net: macb: move macb_tx_complete() ahead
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-macb-set-channels-v10-1-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
In-Reply-To: <20261211-macb-set-channels-v10-0-c64d63c6c722@bootlin.com>
To: Conor Dooley <conor.dooley@microchip.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Simon Horman <horms@kernel.org>, 
 Kevin Hao <haokexin@gmail.com>, Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Nicolai Buchwitz <nb@tipi-net.de>, Paolo Valerio <pvalerio@redhat.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Vineeth Karumanchi <vineeth.karumanchi@amd.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The macb_tx_complete() function will soon have a new caller,
which lives earlier in the file.

It will also get modified. To avoid drowning those changes in the
move, do it as a two-step operation. Here, only move code around.

This implies moving ptp_one_step_sync() and macb_tx_unmap() which
are called by macb_tx_complete().

Signed-off-by: Théo Lebrun <theo.lebrun@bootlin.com>
---
 drivers/net/ethernet/cadence/macb_main.c | 264 +++++++++++++++----------------
 1 file changed, 132 insertions(+), 132 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
index 9f6111661b40..002f4374ead1 100644
--- a/drivers/net/ethernet/cadence/macb_main.c
+++ b/drivers/net/ethernet/cadence/macb_main.c
@@ -862,6 +862,138 @@ static void macb_mac_link_down(struct phylink_config *config, unsigned int mode,
 	mutex_unlock(&bp->mac_cfg_lock);
 }
 
+static bool ptp_one_step_sync(struct sk_buff *skb)
+{
+	struct ptp_header *hdr;
+	unsigned int ptp_class;
+	u8 msgtype;
+
+	/* No need to parse packet if PTP TS is not involved */
+	if (likely(!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP)))
+		goto not_oss;
+
+	/* Identify and return whether PTP one step sync is being processed */
+	ptp_class = ptp_classify_raw(skb);
+	if (ptp_class == PTP_CLASS_NONE)
+		goto not_oss;
+
+	hdr = ptp_parse_header(skb, ptp_class);
+	if (!hdr)
+		goto not_oss;
+
+	if (hdr->flag_field[0] & PTP_FLAG_TWOSTEP)
+		goto not_oss;
+
+	msgtype = ptp_get_msgtype(hdr, ptp_class);
+	if (msgtype == PTP_MSGTYPE_SYNC)
+		return true;
+
+not_oss:
+	return false;
+}
+
+static void macb_tx_unmap(const struct macb_info *info,
+			  struct macb_tx_skb *tx_skb, int budget)
+{
+	if (tx_skb->mapping) {
+		if (tx_skb->mapped_as_page)
+			dma_unmap_page(&info->pdev->dev, tx_skb->mapping,
+				       tx_skb->size, DMA_TO_DEVICE);
+		else
+			dma_unmap_single(&info->pdev->dev, tx_skb->mapping,
+					 tx_skb->size, DMA_TO_DEVICE);
+		tx_skb->mapping = 0;
+	}
+
+	if (tx_skb->skb) {
+		dev_consume_skb_any(tx_skb->skb);
+		tx_skb->skb = NULL;
+	}
+}
+
+static int macb_tx_complete(struct macb_queue *queue, int budget)
+{
+	struct macb *bp = queue->bp;
+	struct macb_txq *txq = macb_txq(queue);
+	unsigned int q = queue - bp->queues;
+	struct macb_context *ctx = bp->ctx;
+	unsigned long flags;
+	unsigned int tail;
+	unsigned int head;
+	int packets = 0;
+	u32 bytes = 0;
+
+	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
+	head = txq->head;
+	for (tail = txq->tail; tail != head && packets < budget; tail++) {
+		struct macb_tx_skb	*tx_skb;
+		struct sk_buff		*skb;
+		struct macb_dma_desc	*desc;
+		u32			ctrl;
+
+		desc = macb_tx_desc(ctx, q, tail);
+
+		/* Make hw descriptor updates visible to CPU */
+		rmb();
+
+		ctrl = desc->ctrl;
+
+		/* TX_USED bit is only set by hardware on the very first buffer
+		 * descriptor of the transmitted frame.
+		 */
+		if (!(ctrl & MACB_BIT(TX_USED)))
+			break;
+
+		/* Process all buffers of the current transmitted frame */
+		for (;; tail++) {
+			tx_skb = macb_tx_skb(queue, tail);
+			skb = tx_skb->skb;
+
+			/* First, update TX stats if needed */
+			if (skb) {
+				if (unlikely(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) &&
+				    !ptp_one_step_sync(skb))
+					gem_ptp_do_txstamp(bp, skb, desc);
+
+				netdev_vdbg(bp->netdev, "skb %u (data %p) TX complete\n",
+					    macb_tx_ring_wrap(ctx, tail),
+					    skb->data);
+				bp->netdev->stats.tx_packets++;
+				queue->stats.tx_packets++;
+				bp->netdev->stats.tx_bytes += skb->len - tx_skb->fcs_len;
+				queue->stats.tx_bytes += skb->len - tx_skb->fcs_len;
+				packets++;
+				bytes += skb->len;
+			}
+
+			/* Now we can safely release resources */
+			macb_tx_unmap(&bp->info, tx_skb, budget);
+
+			/* skb is set only for the last buffer of the frame.
+			 * WARNING: at this point skb has been freed by
+			 * macb_tx_unmap().
+			 */
+			if (skb)
+				break;
+		}
+	}
+
+	netdev_tx_completed_queue(netdev_get_tx_queue(bp->netdev, q),
+				  packets, bytes);
+
+	txq->tail = tail;
+	if (__netif_subqueue_stopped(bp->netdev, q) &&
+	    CIRC_CNT(txq->head, txq->tail,
+		     bp->ctx->tx_ring_size) <= MACB_TX_WAKEUP_THRESH(bp))
+		netif_wake_subqueue(bp->netdev, q);
+	spin_unlock_irqrestore(&queue->tx_ptr_lock, flags);
+
+	if (packets)
+		macb_tx_lpi_schedule(bp);
+
+	return packets;
+}
+
 /* Use juggling algorithm to left rotate tx ring and tx skb array */
 static void gem_shuffle_tx_one_ring(struct macb_queue *queue)
 {
@@ -1287,25 +1419,6 @@ static int macb_halt_tx(struct macb *bp)
 					bp, TSR);
 }
 
-static void macb_tx_unmap(const struct macb_info *info,
-			  struct macb_tx_skb *tx_skb, int budget)
-{
-	if (tx_skb->mapping) {
-		if (tx_skb->mapped_as_page)
-			dma_unmap_page(&info->pdev->dev, tx_skb->mapping,
-				       tx_skb->size, DMA_TO_DEVICE);
-		else
-			dma_unmap_single(&info->pdev->dev, tx_skb->mapping,
-					 tx_skb->size, DMA_TO_DEVICE);
-		tx_skb->mapping = 0;
-	}
-
-	if (tx_skb->skb) {
-		dev_consume_skb_any(tx_skb->skb);
-		tx_skb->skb = NULL;
-	}
-}
-
 static void macb_set_addr(const struct macb_info *info,
 			  struct macb_dma_desc *desc, dma_addr_t addr)
 {
@@ -1476,119 +1589,6 @@ static void macb_tx_error_task(struct work_struct *work)
 		netdev_err(bp->netdev, "BUG: TX buffers exhausted mid-frame\n");
 }
 
-static bool ptp_one_step_sync(struct sk_buff *skb)
-{
-	struct ptp_header *hdr;
-	unsigned int ptp_class;
-	u8 msgtype;
-
-	/* No need to parse packet if PTP TS is not involved */
-	if (likely(!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP)))
-		goto not_oss;
-
-	/* Identify and return whether PTP one step sync is being processed */
-	ptp_class = ptp_classify_raw(skb);
-	if (ptp_class == PTP_CLASS_NONE)
-		goto not_oss;
-
-	hdr = ptp_parse_header(skb, ptp_class);
-	if (!hdr)
-		goto not_oss;
-
-	if (hdr->flag_field[0] & PTP_FLAG_TWOSTEP)
-		goto not_oss;
-
-	msgtype = ptp_get_msgtype(hdr, ptp_class);
-	if (msgtype == PTP_MSGTYPE_SYNC)
-		return true;
-
-not_oss:
-	return false;
-}
-
-static int macb_tx_complete(struct macb_queue *queue, int budget)
-{
-	struct macb *bp = queue->bp;
-	struct macb_txq *txq = macb_txq(queue);
-	unsigned int q = queue - bp->queues;
-	struct macb_context *ctx = bp->ctx;
-	unsigned long flags;
-	unsigned int tail;
-	unsigned int head;
-	int packets = 0;
-	u32 bytes = 0;
-
-	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
-	head = txq->head;
-	for (tail = txq->tail; tail != head && packets < budget; tail++) {
-		struct macb_tx_skb	*tx_skb;
-		struct sk_buff		*skb;
-		struct macb_dma_desc	*desc;
-		u32			ctrl;
-
-		desc = macb_tx_desc(ctx, q, tail);
-
-		/* Make hw descriptor updates visible to CPU */
-		rmb();
-
-		ctrl = desc->ctrl;
-
-		/* TX_USED bit is only set by hardware on the very first buffer
-		 * descriptor of the transmitted frame.
-		 */
-		if (!(ctrl & MACB_BIT(TX_USED)))
-			break;
-
-		/* Process all buffers of the current transmitted frame */
-		for (;; tail++) {
-			tx_skb = macb_tx_skb(queue, tail);
-			skb = tx_skb->skb;
-
-			/* First, update TX stats if needed */
-			if (skb) {
-				if (unlikely(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) &&
-				    !ptp_one_step_sync(skb))
-					gem_ptp_do_txstamp(bp, skb, desc);
-
-				netdev_vdbg(bp->netdev, "skb %u (data %p) TX complete\n",
-					    macb_tx_ring_wrap(ctx, tail),
-					    skb->data);
-				bp->netdev->stats.tx_packets++;
-				queue->stats.tx_packets++;
-				bp->netdev->stats.tx_bytes += skb->len - tx_skb->fcs_len;
-				queue->stats.tx_bytes += skb->len - tx_skb->fcs_len;
-				packets++;
-				bytes += skb->len;
-			}
-
-			/* Now we can safely release resources */
-			macb_tx_unmap(&bp->info, tx_skb, budget);
-
-			/* skb is set only for the last buffer of the frame.
-			 * WARNING: at this point skb has been freed by
-			 * macb_tx_unmap().
-			 */
-			if (skb)
-				break;
-		}
-	}
-
-	netdev_tx_completed_queue(netdev_get_tx_queue(bp->netdev, q),
-				  packets, bytes);
-
-	txq->tail = tail;
-	if (__netif_subqueue_stopped(bp->netdev, q) &&
-	    CIRC_CNT(txq->head, txq->tail,
-		     bp->ctx->tx_ring_size) <= MACB_TX_WAKEUP_THRESH(bp))
-		netif_wake_subqueue(bp->netdev, q);
-	spin_unlock_irqrestore(&queue->tx_ptr_lock, flags);
-
-	if (packets)
-		macb_tx_lpi_schedule(bp);
-
-	return packets;
-}
-
 static int gem_rx_refill(struct macb_context *ctx, unsigned int q)
 {
 	struct device *dev = &ctx->info->pdev->dev;

-- 
2.56.1

