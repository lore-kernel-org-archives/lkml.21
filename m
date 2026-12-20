Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797755918;
	b=A59JeGj9dPggwSdicB3W3SDtEnDxEVYB6Xlfxz2nQBZ3SxbAcE/zVV0LSkCFLHQONzP4
	 B8I8+uqb4QAwUSdzSCDE8/lDaiuLym+HXKn/j+ps9VfBCZwJDLIztZqE8EW+KS6a6zvVg
	 52EH8I8m5H5O6HYgXoEAAX9OTk2vFbaCroOL78GD4yiImmKzOXfl94YrMkOO3JtzDSqNG
	 SQj0uPYtJ3/4afG/BF+MAvgT7hEGV0XEm3/Zo4ypE5s8ftrFI2uE/+DZDF/2MeerLD+jW
	 ho4TxCxm54vXXP1HZkF+KCN9YrIfErH8HKSFvRFx9Rqf45pLNzBvSt+RKfq767VPkVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797755918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3MdMjL8/4zfXjxoEOTKpnrljZLAf78qkzvL4dlX0kO4=;
	b=SMUYnYB9JB/y4quQ5++JBV1xYjDuxojTcEgGZDQpPxVrQudi4mAOU2x/SCPDp96jKWxd
	 L1cS3XkPdHwrem/TsCoDje+CocSshdrofRy35OqjogfJ+OYRi8hGlEKouL5qblGM8y6oN
	 231a8zdN7nMsdNri4YYrToO04bZLZHH5xCl46Yh4Zv38hRfJ1tVz3/ee8X2e4PbfQ1Oeq
	 z9BbCcLIyV0j9WOIVo2B4K0hbw/KNagBCjxmaULgKricfbZSBAgG8y9h5JOOqevr3Xfdn
	 7jMzoCC5zAIMSI63rYtBo8rQnJdDUenEXbL+/mWB0qb44a9BrRUkTUdrnuHZWqn+lig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fyvCjJaQ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B6C60A380E
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97B6C60A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=fyvCjJaQ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so24231265ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 00:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797755917; x=1798360717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3MdMjL8/4zfXjxoEOTKpnrljZLAf78qkzvL4dlX0kO4=;
        b=fyvCjJaQlxdfKS7+uplkI8rbVAJlj02g7SSIYiH62a7Ptv5Ye/Sw1I2DwGjSLUIccK
         zaz5OJJKlKM1NJl7gQw068ttpGG0v1UQGDNr8VfoFue4GOMDfQHon6T6RKLGQeRtxpZx
         f73ImEMoGjM+P2CnSpdA5ow83mQ03BDhH//ueyzMx+ripfNLNLZjq4Q5ku+PSa54W/bc
         4dbTVZkW8gpeY+3Xu3Ndh9RncAAJOEh4//o2Abk6EpP++i7xgnA0mViZm3ga+jrGrz+4
         hBKV2bmwbGURsBCkWGAgEn39InK7gVhKme7fuwvmplz3TrH4qlM0WM0PTcHhmVglXB97
         xMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797755917; x=1798360717;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3MdMjL8/4zfXjxoEOTKpnrljZLAf78qkzvL4dlX0kO4=;
        b=fP5YSV5bSNeN+reNwntmUCDI1m5OmLrrDciK2r6fHW2/TzwWRzuAZ9OUZebd8foCuw
         vIrbRnRHmopYkVXPTsrN4fUQu21PHdAxP75WB4trL4b7VTS/blViyvM+/M5h20i5zW46
         tx0bvyh/hVgxzvNfbSZ2Xfgxlre9h3FxeXYQVA92q56Cpy3vVQf9O16s5xYhLiSnM0Uf
         yqKJLHFDOuQW/geg601VgYnW3ViKM1vlVauOUts0UPytTccij4i+KN960+0B0SOQ6XMj
         vg5fq18/2JSd/lgr+5NhoM32woZ42CBZW4aq3ui1mxcrV382rxaEVX8szO3ZUpkXpI5+
         LHwQ==
X-Forwarded-Encrypted: i=1; AL+hErFpn0oKU3wQoSBcMmIo67bWbhTpRz7yhh3LWM2lbQBATZDitpHCIat04CxCxmmBt7WtE+Pv+j25pcT0Z3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVHDEsN6I/oKzE+cx3R4j941VX4XuPd0DfiqNFJdjZHG0qLz3i
	EvR4RPkp2yPTmv9obH4y+avcxYDwDMubSH8A4+rhr7e7TDpmmhcXDAJLqIznwAk2Hjo=
X-Gm-Gg: AZFdTZdF+hXh6TUsETXPgcGjgSU77Ub8MrHHFYovD8HpAT4HQ/rhpIseMh5BZNMi+hd
	NME4CIOhAbVkMCjT9QlpMwY9FMlhzFADnztmo+JtfAuUgSUIY+fsVOuw/hv2zUl4MFjxUtUODuB
	AsR7wHCDZiVi6yBBWmegLVtO8C9Pijyh8wRV5/+a6DlvQJbbXZpfNAyXkOcpAjhTVv4l3deeLuD
	iaCvfbdInxuPP3uIPXmPPMvUK2pyNhv8Rd/sVVRF4KKBB/l7T0WkOYMhlwgRv208wJMGMRI2Yif
	iPpNj/MJT1qHjUE91I8LY7pXit3KWSZ05rAjmtj6HEAcvrFxSA1tXSqHAKCtNw/qIeDGKPVyKz/
	ctVOj/FTZ90U4H2YkymKry+l2mhAxYt+nwCC/I0VqY62C729sPjVmIe9N5h+2665L7Ha6NMnIUb
	OGAPKye5oKOSBH42AB3C0BX2zCB5XuHcBVxTBGJEKzT4PvdILeQe03Z453if40Zzq9g/bdCRPz+
	opgFZ7Ur9+nkMb6X6O2JLcuKE2zsF3EZ0LqUXMZg4/3+y/aFVLuM+G7eZcyxU+yrp822Z+wJcqX
	JG6DKN7QTcQlexDtZaK4rp1dMzxh70ccrrqx5s7ZdqkcH1IobSmVkQnIVieWvtiReKamLR0URmx
	nbyYhX6ge2DxLSCSFAaQrfRVQmiGDmA2ZyQjs
X-Received: by 2002:a17:903:181:b0:2f5:3e3f:1e8d with SMTP id d9443c01a7336-2f58d218015mr34680815ad.57.1797755917125;
        Sun, 20 Dec 2026 00:38:37 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59f117a32sm15724895ad.33.2026.12.20.00.38.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:38:36 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "William A. Kennington III" <william@wkennington.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH net-next 6/7] net: ftgmac100: Convert RX path to page_pool and napi_build_skb()
Date: Sun, 20 Dec 2026 08:38:31 +0000
Message-ID: <20261220083900.1-7-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <20261220083900.1-1-william@wkennington.com>
References: <20261220083900.1-1-william@wkennington.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert the ftgmac100 RX ring from per-packet __netdev_alloc_skb_ip_align()
+ dma_map_single()/dma_unmap_single() churn to page_pool fragment
allocation with napi_build_skb() and skb_mark_for_recycle():
- Select PAGE_POOL in Kconfig and create a DMA-mapped page_pool bound to
  priv->napi in ftgmac100_alloc_rings() (ordering netif_napi_add() before
  page_pool_create(), and disabling direct recycling or destroying the
  page pool on open error paths before netif_napi_del()).
- Allocate RX buffers via page_pool_alloc() (splitting 4 KiB pages into
  fragments with accurate truesize when two fragments fit per page, and
  falling back cleanly to whole pages when rx_frag_size > PAGE_SIZE / 2),
  sync only the received length for CPU, and build SKBs via
  napi_build_skb() with recycling.
- Reuse RX descriptors in-place without reallocation on error/drop paths
  and guard against hardware VDBC > RX_BUF_SIZE.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/net/ethernet/faraday/Kconfig     |   1 +
 drivers/net/ethernet/faraday/ftgmac100.c | 183 ++++++++++++++---------
 2 files changed, 113 insertions(+), 71 deletions(-)

diff --git a/drivers/net/ethernet/faraday/Kconfig b/drivers/net/ethernet/faraday/Kconfig
index c8d72bd8e20e9..d915c2766f6d6 100644
--- a/drivers/net/ethernet/faraday/Kconfig
+++ b/drivers/net/ethernet/faraday/Kconfig
@@ -30,6 +30,7 @@ config FTGMAC100
 	tristate "Faraday FTGMAC100 Gigabit Ethernet support"
 	depends on ARM || COMPILE_TEST
 	depends on !64BIT || BROKEN
+	select PAGE_POOL
 	select PHYLINK
 	select MDIO_ASPEED if MACH_ASPEED_G6
 	select CRC32
diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
index d65225b04dc96..35ca544d17f5b 100644
--- a/drivers/net/ethernet/faraday/ftgmac100.c
+++ b/drivers/net/ethernet/faraday/ftgmac100.c
@@ -28,6 +28,7 @@
 #include <linux/of_net.h>
 #include <net/ip.h>
 #include <net/ncsi.h>
+#include <net/page_pool/helpers.h>
 
 #include "ftgmac100.h"
 
@@ -60,6 +61,7 @@ struct ftgmac100_match_data {
 
 #define MAX_PKT_SIZE		1536
 #define RX_BUF_SIZE		MAX_PKT_SIZE	/* must be smaller than 0x3fff */
+#define FTGMAC100_RX_HEADROOM	(NET_SKB_PAD + NET_IP_ALIGN)
 
 /* Min number of tx ring entries before stopping queue */
 #define TX_THRESHOLD		(MAX_SKB_FRAGS + 1)
@@ -78,7 +80,13 @@ struct ftgmac100 {
 	unsigned int rx_q_entries;
 	struct ftgmac100_rxdes *rxdes;
 	dma_addr_t rxdes_dma;
-	struct sk_buff **rx_skbs;
+	struct page_pool *page_pool;
+	struct ftgmac100_rx_buf {
+		struct page *page;
+		unsigned int offset;
+		unsigned int truesize;
+	} *rx_bufs;
+	unsigned int rx_frag_size;
 	unsigned int rx_pointer;
 	u32 rxdes0_edorr_mask;
 
@@ -480,31 +488,29 @@ static int ftgmac100_alloc_rx_buf(struct ftgmac100 *priv, unsigned int entry,
 				  struct ftgmac100_rxdes *rxdes, gfp_t gfp)
 {
 	struct net_device *netdev = priv->netdev;
-	struct sk_buff *skb;
+	unsigned int truesize = priv->rx_frag_size;
+	unsigned int offset = 0;
+	struct page *page;
 	dma_addr_t map;
 	int err = 0;
 
-	skb = __netdev_alloc_skb_ip_align(netdev, RX_BUF_SIZE, gfp);
-	if (unlikely(!skb)) {
+	page = page_pool_alloc(priv->page_pool, &offset, &truesize, gfp);
+	if (unlikely(!page)) {
 		if (net_ratelimit())
-			netdev_warn(netdev, "failed to allocate rx skb\n");
+			netdev_warn(netdev, "failed to allocate rx buffer\n");
 		err = -ENOMEM;
 		map = priv->rx_scratch_dma;
 	} else {
-		map = dma_map_single(priv->dev, skb->data, RX_BUF_SIZE,
-				     DMA_FROM_DEVICE);
-		if (unlikely(dma_mapping_error(priv->dev, map))) {
-			if (net_ratelimit())
-				netdev_err(netdev, "failed to map rx page\n");
-			dev_kfree_skb_any(skb);
-			map = priv->rx_scratch_dma;
-			skb = NULL;
-			err = -ENOMEM;
-		}
+		map = page_pool_get_dma_addr(page) + offset +
+		      FTGMAC100_RX_HEADROOM;
+		dma_sync_single_for_device(priv->dev, map, RX_BUF_SIZE,
+					   DMA_FROM_DEVICE);
 	}
 
-	/* Store skb */
-	priv->rx_skbs[entry] = skb;
+	/* Store page fragment */
+	priv->rx_bufs[entry].page = page;
+	priv->rx_bufs[entry].offset = offset;
+	priv->rx_bufs[entry].truesize = truesize;
 
 	/* Store DMA address into RX desc */
 	rxdes->rxdes3 = cpu_to_le32(map);
@@ -547,8 +553,10 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 {
 	struct net_device *netdev = priv->netdev;
 	struct ftgmac100_rxdes *rxdes;
+	struct ftgmac100_rx_buf *buf;
 	struct sk_buff *skb;
-	unsigned int pointer, size;
+	struct page *page;
+	unsigned int pointer, size, offset;
 	u32 status, csum_vlan;
 	dma_addr_t map;
 
@@ -566,6 +574,19 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 	/* Order subsequent reads with the test for the ready bit */
 	dma_rmb();
 
+	/* If the slot had no buffer (failed to allocate earlier), try to
+	 * replenish it now and drop whatever landed in rx_scratch.
+	 */
+	buf = &priv->rx_bufs[pointer];
+	page = buf->page;
+	if (unlikely(!page)) {
+		ftgmac100_alloc_rx_buf(priv, pointer, rxdes,
+				       GFP_ATOMIC | __GFP_NOWARN);
+		priv->rx_pointer = ftgmac100_next_rx_pointer(priv, pointer);
+		netdev->stats.rx_dropped++;
+		return true;
+	}
+
 	/* We don't cope with fragmented RX packets */
 	if (unlikely(!(status & FTGMAC100_RXDES0_FRS) ||
 		     !(status & FTGMAC100_RXDES0_LRS)))
@@ -594,14 +615,22 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 		}
 	}
 
-	/* If the packet had no skb (failed to allocate earlier)
-	 * then try to allocate one and skip
-	 */
-	skb = priv->rx_skbs[pointer];
-	if (!unlikely(skb)) {
-		ftgmac100_alloc_rx_buf(priv, pointer, rxdes, GFP_ATOMIC);
+	if (unlikely(size > RX_BUF_SIZE))
+		goto drop;
+
+	offset = buf->offset;
+	map = page_pool_get_dma_addr(page) + offset + FTGMAC100_RX_HEADROOM;
+	dma_sync_single_for_cpu(priv->dev, map, size, DMA_FROM_DEVICE);
+
+	skb = napi_build_skb(page_address(page) + offset, buf->truesize);
+	if (unlikely(!skb)) {
+		dma_sync_single_for_device(priv->dev, map, size,
+					   DMA_FROM_DEVICE);
 		goto drop;
 	}
+	skb_mark_for_recycle(skb);
+	skb_reserve(skb, FTGMAC100_RX_HEADROOM);
+	skb_put(skb, size);
 
 	if (unlikely(status & FTGMAC100_RXDES0_MULTICAST))
 		netdev->stats.multicast++;
@@ -623,30 +652,13 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 	}
 
-	/* Transfer received size to skb */
-	skb_put(skb, size);
-
 	/* Extract vlan tag */
 	if (priv->rx_vlan && (csum_vlan & FTGMAC100_RXDES1_VLANTAG_AVAIL))
 		__vlan_hwaccel_put_tag(skb, htons(ETH_P_8021Q),
 				       csum_vlan & 0xffff);
 
-	/* Tear down DMA mapping, do necessary cache management */
-	map = le32_to_cpu(rxdes->rxdes3);
-
-#if defined(CONFIG_ARM) && !defined(CONFIG_ARM_DMA_USE_IOMMU)
-	/* When we don't have an iommu, we can save cycles by not
-	 * invalidating the cache for the part of the packet that
-	 * wasn't received.
-	 */
-	dma_unmap_single(priv->dev, map, size, DMA_FROM_DEVICE);
-#else
-	dma_unmap_single(priv->dev, map, RX_BUF_SIZE, DMA_FROM_DEVICE);
-#endif
-
-
-	/* Resplenish rx ring */
-	ftgmac100_alloc_rx_buf(priv, pointer, rxdes, GFP_ATOMIC);
+	/* Replenish rx ring */
+	ftgmac100_alloc_rx_buf(priv, pointer, rxdes, GFP_ATOMIC | __GFP_NOWARN);
 	priv->rx_pointer = ftgmac100_next_rx_pointer(priv, pointer);
 
 	skb->protocol = eth_type_trans(skb, netdev);
@@ -664,7 +676,8 @@ static bool ftgmac100_rx_packet(struct ftgmac100 *priv, int *processed)
 	return true;
 
 drop:
-	/* Clean rxdes0 (which resets own bit) */
+	/* Reuse the existing buffer in-place by clearing OWN */
+	dma_wmb();
 	rxdes->rxdes0 = cpu_to_le32(status & priv->rxdes0_edorr_mask);
 	priv->rx_pointer = ftgmac100_next_rx_pointer(priv, pointer);
 	netdev->stats.rx_dropped++;
@@ -1008,16 +1021,13 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 
 	/* Free all RX buffers */
 	for (i = 0; i < priv->rx_q_entries; i++) {
-		struct ftgmac100_rxdes *rxdes = &priv->rxdes[i];
-		struct sk_buff *skb = priv->rx_skbs[i];
-		dma_addr_t map = le32_to_cpu(rxdes->rxdes3);
+		struct page *page = priv->rx_bufs[i].page;
 
-		if (!skb)
+		if (!page)
 			continue;
 
-		priv->rx_skbs[i] = NULL;
-		dma_unmap_single(priv->dev, map, RX_BUF_SIZE, DMA_FROM_DEVICE);
-		dev_kfree_skb_any(skb);
+		priv->rx_bufs[i].page = NULL;
+		page_pool_put_full_page(priv->page_pool, page, false);
 	}
 
 	/* Free all TX buffers in ring order so multi-fragment SKBs are
@@ -1042,9 +1052,15 @@ static void ftgmac100_free_buffers(struct ftgmac100 *priv)
 
 static void ftgmac100_free_rings(struct ftgmac100 *priv)
 {
-	/* Free skb arrays */
-	kfree(priv->rx_skbs);
+	/* Destroy page pool (teardown disables direct recycling before NAPI del) */
+	page_pool_destroy(priv->page_pool);
+	priv->page_pool = NULL;
+
+	/* Free buffer arrays */
+	kfree(priv->rx_bufs);
+	priv->rx_bufs = NULL;
 	kfree(priv->tx_skbs);
+	priv->tx_skbs = NULL;
 
 	/* Free descriptors */
 	if (priv->rxdes)
@@ -1063,19 +1079,42 @@ static void ftgmac100_free_rings(struct ftgmac100 *priv)
 	if (priv->rx_scratch)
 		dma_free_coherent(priv->dev, RX_BUF_SIZE,
 				  priv->rx_scratch, priv->rx_scratch_dma);
+	priv->rx_scratch = NULL;
 }
 
 static int ftgmac100_alloc_rings(struct ftgmac100 *priv)
 {
-	/* Allocate skb arrays */
-	priv->rx_skbs = kcalloc(MAX_RX_QUEUE_ENTRIES, sizeof(void *),
+	struct page_pool_params pp_params = {
+		.flags = PP_FLAG_DMA_MAP,
+		.order = 0,
+		.pool_size = MAX_RX_QUEUE_ENTRIES,
+		.nid = dev_to_node(priv->dev),
+		.dev = priv->dev,
+		.napi = &priv->napi,
+		.netdev = priv->netdev,
+		.dma_dir = DMA_FROM_DEVICE,
+	};
+	int err = -ENOMEM;
+
+	priv->rx_frag_size = SKB_DATA_ALIGN(FTGMAC100_RX_HEADROOM + RX_BUF_SIZE) +
+			     SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
+
+	priv->page_pool = page_pool_create(&pp_params);
+	if (IS_ERR(priv->page_pool)) {
+		err = PTR_ERR(priv->page_pool);
+		priv->page_pool = NULL;
+		return err;
+	}
+
+	/* Allocate buffer arrays */
+	priv->rx_bufs = kcalloc(MAX_RX_QUEUE_ENTRIES, sizeof(*priv->rx_bufs),
 				GFP_KERNEL);
-	if (!priv->rx_skbs)
-		return -ENOMEM;
+	if (!priv->rx_bufs)
+		goto err_destroy_pp;
 	priv->tx_skbs = kcalloc(MAX_TX_QUEUE_ENTRIES, sizeof(void *),
 				GFP_KERNEL);
 	if (!priv->tx_skbs)
-		goto err_free_rx_skbs;
+		goto err_free_rx_bufs;
 
 	/* Allocate descriptors */
 	priv->rxdes = dma_alloc_coherent(priv->dev,
@@ -1114,10 +1153,13 @@ static int ftgmac100_alloc_rings(struct ftgmac100 *priv)
 err_free_tx_skbs:
 	kfree(priv->tx_skbs);
 	priv->tx_skbs = NULL;
-err_free_rx_skbs:
-	kfree(priv->rx_skbs);
-	priv->rx_skbs = NULL;
-	return -ENOMEM;
+err_free_rx_bufs:
+	kfree(priv->rx_bufs);
+	priv->rx_bufs = NULL;
+err_destroy_pp:
+	page_pool_destroy(priv->page_pool);
+	priv->page_pool = NULL;
+	return err;
 }
 
 static void ftgmac100_init_rings(struct ftgmac100 *priv)
@@ -1794,6 +1836,7 @@ static void ftgmac100_teardown(struct ftgmac100 *priv)
 	free_irq(netdev->irq, netdev);
 	if (!priv->hw_quiesced)
 		napi_disable(&priv->napi);
+	page_pool_disable_direct_recycling(priv->page_pool);
 	netif_napi_del(&priv->napi);
 	netif_tx_disable(netdev);
 	priv->need_mac_restart = false;
@@ -1839,12 +1882,14 @@ static int ftgmac100_open(struct net_device *netdev)
 	priv->resetting = true;
 	netif_addr_unlock_bh(netdev);
 
+	/* Initialize NAPI before creating the page pool */
+	netif_napi_add(netdev, &priv->napi, ftgmac100_poll);
+
 	/* Allocate ring buffers */
 	err = ftgmac100_alloc_rings(priv);
 	if (err) {
 		netdev_err(netdev, "Failed to allocate descriptors\n");
-		mutex_unlock(&priv->reset_lock);
-		goto err_phy;
+		goto err_rings;
 	}
 
 	/* When using NC-SI we force 100Mbit/s full duplex on RMII.
@@ -1870,14 +1915,11 @@ static int ftgmac100_open(struct net_device *netdev)
 	priv->reset_retries = 0;
 	atomic_set(&priv->reset_pending, 0);
 
-	/* Initialize NAPI */
-	netif_napi_add(netdev, &priv->napi, ftgmac100_poll);
-
 	/* Grab our interrupt */
 	err = request_irq(netdev->irq, ftgmac100_interrupt, 0, netdev->name, netdev);
 	if (err) {
 		netdev_err(netdev, "failed to request irq %d\n", netdev->irq);
-		goto err_irq;
+		goto err_hw;
 	}
 
 	/* Start things up */
@@ -1911,12 +1953,11 @@ static int ftgmac100_open(struct net_device *netdev)
 err_alloc:
 	free_irq(netdev->irq, netdev);
 	ftgmac100_free_buffers(priv);
-err_irq:
-	netif_napi_del(&priv->napi);
 err_hw:
 	ftgmac100_free_rings(priv);
+err_rings:
+	netif_napi_del(&priv->napi);
 	mutex_unlock(&priv->reset_lock);
-err_phy:
 	if (priv->phylink)
 		phylink_disconnect_phy(priv->phylink);
 	return err;
-- 
2.98.0.rc2.307.g244b56dba8-goog

