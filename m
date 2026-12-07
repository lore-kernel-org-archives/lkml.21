Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628478;
	b=Gf4T3pv6TE4RbwODLOu0rxwJdOoIBvN/QICFgaJSiXKl930CPmSXn/v8A7gft68yeWy2
	 dU+0DQl25grlQFnzc93VGvV5jQ5Fk+A8XXFzqK8Gb73l5YM6l1z1Cyvu0Lnvro+3v5zji
	 QSFQdxHABbVrCkSOiRfmUwbRp+al8gc7MNq7bP7LQneMtFv7NH6JkhP7+Z/0bmrzIJJwg
	 1kIJRImCF7OlPVKMqaOreKih4g2Y+42/k9TKOo8jcv2qwbH85IR50x3LN2Pa198qjbNQ1
	 k4h2cw8xZED0OgXQcXVTuTWddV+vH8shxleDtJBK8H4Bva3Y43jmcd6GOhl84euyYWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
	b=405jw1PCWPnikxRh6vAw5YohR7mdOncxfs1/ysTh14peXY90FVlRtyFdUtTJVKyDs2R/
	 AVFQh515+TEJ2s48ry9yz/3YIhPL9NkzkNgqBZRYkzfLArB5/UnLzFSMzWAJ8V8nWs835
	 +MKZrKVQ/0JQJZPyN/HyS/9dxkqCsXLu/p6udOfCBxgbnzKqG7DdSc54eHZueDkY6SSgI
	 nLqOCKbp26snt+KrhBK2VNTs2ZPzcGKPYI+eN79Hm8xhannZhtq49k649mRk+Aq7Md5mP
	 VsX3b9kZwwi67M2TJBG3nR287eSo4HdD3VnwGxPPFWZk0bsuu9ArqELCtAnw9QmgAmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qjzL4KQ9;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C27606A334
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C27606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qjzL4KQ9
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c55435ba668so181007066b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628476; x=1797233276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=qjzL4KQ9lda//ylrrOMmB1qdCaSJEayWgi97YuNw77zh+xvWpRiF8NFs68mqCv0exc
         KfV09V4z4QE1XAh2SWggwHNF8WmwEmVvdcxvToBzNa3Iroqb4HoritE43lKQcf7FTcai
         NHv+AK9HrHa107CGo9FKP55QkhjON5QdB20BiaK38Y8fc9Yq+1em2x96a6UrpkAePOCK
         hUHYH76UgF2VxP5LrLR7gmpbVkhP95Cd9RsFp+D48hafTujN6ixQ1tYwzbWvDG0oV4ly
         yqlBLbkyGuElOOOcNY84EfjPcmk7LFylGGzRoItusRap+vfsVHJ1m9MIlHQAmB63daIY
         ugBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628476; x=1797233276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0j2W39ZdpvRfrca9Xpicl2XhUV1sv8QgGqv/fi2w1E=;
        b=T6jiEdZ4wdZVzixjlc2eieSjG9K/WwXGm6uPtY6ezkX7PfuPgWktn28qcdxqrLkRtT
         vsX3ocgVo4b0s33d0AqpVDyQFmakKfbO1JlhnSvdU2N3lmoAXcKx+mhcMREC7zBNYZNT
         7s40rucTyHq55lg5FyPlUVt64Dkcm3B+zFaWKyiq61ml4858Bz6JKnMjahfWjIp/6EaS
         G2T8e2wpNzhFY4y699dHpwihD/mq955HTc2rJ/gdexa5vXabaU8w2KOqPcGBKajgmEVJ
         nQergLC6akvCyx0cXV88351EmKxCogtu/JCoia5zyaLx+NJf8nIAI5L2jk7jIns8kbB4
         KqPA==
X-Forwarded-Encrypted: i=1; AL+hErFE3bMn0Y333TwavDtS953koPxdsYQ8fpro6wI+L2qMfKuu18i+mQ+NtChh5aHiKvV547RDHIazk9ZVg8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7eYMSuDqeP1hCJ6sDMUrm8dl6PaB2fsLU+dZhfK3iEL3CLq++
	LqKOy+faf00tYaVrQuzwRpWMAgRczac8usHeEzLc+EDCvUuMcXypGbcuOEPP8ZnFvA==
X-Gm-Gg: AZFdTZdN2817C6SuriBq9Ls0frjnhN/5DJE6d9T/+7o9J2FKnYU5Z1pcbb4wUzzYMHR
	/rJa7OCrFHOQ+zzxKJW2CPWvOaXc6cKviIT1opCgcXWn9sSWdhPrXN0UySak8goT4CebnbwI2Gn
	lruI1HN/K+lZ79qjesSrBksm3mt2Ld38i7xnNGm3sr7i1la07pI+Z5RHEuLJM/J3MtNttuU9l8Q
	CmI1Jx0pYU2ayiCfs+07PSFBqovW565kkEbPuXP5+OpJ+eZnNWMKwqg3RQYQGvgVuw3NhNSo9U8
	pwdgoL3qnPBKz9xAsR4hLeDe2r+KGfsWJggl0IxLMANN3mtQNQcH21wNRDkxuiFk3g4tAkMsa3B
	/V5tnp0lQRNFzClReeECsBTS19ew4jrojalEsgudoNzdzJHqQK8ANbA+O2nTZXmo97W6DYljXV8
	RmXAjBRu0t1wKe0FKK4pkVW1Of3EwKHjIHORzRlB3VP0bPCC3zavJTtYBH2qZJscu9/iQgLD4LN
	YXGk+i1UsKWCypFNwscAw96q4AQKmHXY55Mu8boUiqNMJPTPskyf9IIWWeJHfWmL0Zxknz5T5Ag
	AfYiYJ1kv5TmT7Kk2Oh/5n577gBDD5G1ucio7F/fMmCnIArNa8Z2EZx7FALVMqHxvxtgRaz/YBy
	vtzVJkCLlx40njP2X4anBqUsBz08qbAjEjHA3i2wAqMKYiHIOvGmWCknMmo+a1JG/iS8M/NG1zd
	+DFT5eVxv0UEsSRy72YeyNcZlkrrjf3QFiuegQtjZRznqR9GDZduUiMPk69p9HyN/fDNQpI87U9
	bPLOn7vV5yw+fyxJ2Rvr4hHebSFPPROIdfDt8HuZkNaQk7RUCiw6kPg6Tc5/4peY9oTMopuLM0n
	7ELhauZ+xPz1sYzP5qA9VDwb3m5geFDACZZJh2xGyiM=
X-Received: by 2002:a17:907:858f:b0:c54:cfb7:892d with SMTP id a640c23a62f3a-c54cfb78bafmr324081266b.32.1796628475782;
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 01/10] wifi: ath11k: use page_pool for the RX refill ring
Date: Mon,  7 Dec 2026 08:27:42 +0100
Message-ID: <20261207072751.1536114-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The RX refill ring takes every buffer from dev_alloc_skb(), maps it with
dma_map_single() and unmaps it again when the frame is reaped, so each
received frame costs one allocation from the per-CPU page-frag cache and
one map and unmap. Buffers of the ring also share that cache with
unrelated allocations, so one long-lived skb pins a whole high-order
page.

Give the refill ring of each radio its own page_pool. The pool keeps the
DMA mapping of its pages, the reap paths sync the buffer for the CPU
instead of unmapping it, and a freed skb returns its page to the pool.
Each order-1 page carries three 128-byte aligned buffers, about the
memory the page-frag allocation took for the same three. The pool holds
as many pages as the ring has entries. The monitor rings keep
dev_alloc_skb().

A defragmented frame that is reinjected into the refill ring is synced
for the device when it comes from the pool, and mapped as before
otherwise.

Mark Ruvald Pedersen's RFC proposed private page-frag caches for these
rings.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/linux-wireless/20260719215817.2468580-1-wabsie@gmail.com/
Link: https://lore.kernel.org/linux-wireless/20261008-ath12k-pp-v1-0-68f888cd7eec@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the RX fixes v4, whose 10/14 adds ath11k_dp_rx_unmap_buf()
and maps a reinjected defragmented frame DMA_BIDIRECTIONAL; the page pool
branch now sits in that helper, and a reinjected frame not from the pool
keeps that direction.

 drivers/net/wireless/ath/ath11k/Kconfig |   1 +
 drivers/net/wireless/ath/ath11k/dp.h    |   4 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 163 ++++++++++++++++++------
 3 files changed, 131 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/Kconfig b/drivers/net/wireless/ath/ath11k/Kconfig
index 99f625b82fe1d..5c949e8566492 100644
--- a/drivers/net/wireless/ath/ath11k/Kconfig
+++ b/drivers/net/wireless/ath/ath11k/Kconfig
@@ -3,6 +3,7 @@ config ATH11K
 	tristate "Qualcomm 802.11ax chipset support"
 	depends on MAC80211 && HAS_DMA
 	select QCOM_QMI_HELPERS
+	select PAGE_POOL
 	help
 	  This module adds support for Qualcomm Technologies 802.11ax family of
 	  chipsets.
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..357185e45ae66 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -72,6 +72,7 @@ struct dp_srng {
 
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
+	struct page_pool *page_pool;
 	struct idr bufs_idr;
 	/* Protects bufs_idr */
 	spinlock_t idr_lock;
@@ -229,6 +230,9 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+#define DP_RX_PP_ORDER		1
+#define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
+				      DP_RX_BUFFER_ALIGN_SIZE)
 
 #define DP_RXDMA_BUF_COOKIE_BUF_ID	GENMASK(17, 0)
 #define DP_RXDMA_BUF_COOKIE_PDEV_ID	GENMASK(20, 18)
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cdc7754a65f95..2ee062188294f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -8,6 +8,7 @@
 #include <linux/ieee80211.h>
 #include <linux/kernel.h>
 #include <linux/skbuff.h>
+#include <net/page_pool/helpers.h>
 #include "core.h"
 #include "debug.h"
 #include "debugfs_htt_stats.h"
@@ -340,6 +341,43 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+static bool ath11k_dp_rx_buf_is_pp(struct sk_buff *skb)
+{
+	return skb->pp_recycle && skb->head_frag;
+}
+
+static dma_addr_t ath11k_dp_rx_pp_dma_addr(struct sk_buff *skb)
+{
+	struct page *page = virt_to_head_page(skb->data);
+
+	return page_pool_get_dma_addr(page) +
+	       (skb->data - (u8 *)page_address(page));
+}
+
+static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
+{
+	struct sk_buff *skb;
+	unsigned int offset;
+	struct page *page;
+	void *va;
+
+	page = page_pool_dev_alloc_frag(rx_ring->page_pool, &offset,
+					DP_RX_PP_FRAG_SIZE);
+	if (!page)
+		return NULL;
+
+	va = page_address(page) + offset;
+	skb = build_skb(va, DP_RX_PP_FRAG_SIZE);
+	if (!skb) {
+		page_pool_put_full_page(rx_ring->page_pool, page, false);
+		return NULL;
+	}
+
+	skb_mark_for_recycle(skb);
+
+	return skb;
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
@@ -371,23 +409,32 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-				    DP_RX_BUFFER_ALIGN_SIZE);
-		if (!skb)
-			break;
+		if (rx_ring->page_pool) {
+			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+			if (!skb)
+				break;
 
-		if (!IS_ALIGNED((unsigned long)skb->data,
-				DP_RX_BUFFER_ALIGN_SIZE)) {
-			skb_pull(skb,
-				 PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
-				 skb->data);
-		}
+			paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		} else {
+			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
+					    DP_RX_BUFFER_ALIGN_SIZE);
+			if (!skb)
+				break;
 
-		paddr = dma_map_single(ab->dev, skb->data,
-				       skb->len + skb_tailroom(skb),
-				       DMA_FROM_DEVICE);
-		if (dma_mapping_error(ab->dev, paddr))
-			goto fail_free_skb;
+			if (!IS_ALIGNED((unsigned long)skb->data,
+					DP_RX_BUFFER_ALIGN_SIZE)) {
+				skb_pull(skb,
+					 PTR_ALIGN(skb->data,
+						   DP_RX_BUFFER_ALIGN_SIZE) -
+					 skb->data);
+			}
+
+			paddr = dma_map_single(ab->dev, skb->data,
+					       skb->len + skb_tailroom(skb),
+					       DMA_FROM_DEVICE);
+			if (dma_mapping_error(ab->dev, paddr))
+				goto fail_free_skb;
+		}
 
 		spin_lock_bh(&rx_ring->idr_lock);
 		buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 1,
@@ -421,8 +468,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 fail_dma_unmap:
-	dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-			 DMA_FROM_DEVICE);
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
 fail_free_skb:
 	dev_kfree_skb_any(skb);
 
@@ -433,16 +481,24 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
-/* A defragmented MPDU is reinjected in the buffer of its first fragment,
- * which the host writes and the hardware reads, and is reaped like any
- * other RX buffer. Unmap it in the direction it was mapped.
+/*
+ * A page pool buffer stays mapped, the CPU only gets it back. Any other
+ * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
+ * reinjected in the buffer of its first fragment, which the host writes and
+ * the hardware reads, and is reaped like any other RX buffer.
  */
 static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+	unsigned int len = skb->len + skb_tailroom(skb);
 
-	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
-			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+	if (ath11k_dp_rx_buf_is_pp(skb))
+		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
+					DMA_BIDIRECTIONAL);
+	else
+		dma_unmap_single(ab->dev, rxcb->paddr, len,
+				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
+						 DMA_FROM_DEVICE);
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -464,6 +520,11 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	idr_destroy(&rx_ring->bufs_idr);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
+	if (rx_ring->page_pool) {
+		page_pool_destroy(rx_ring->page_pool);
+		rx_ring->page_pool = NULL;
+	}
+
 	return 0;
 }
 
@@ -497,6 +558,25 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	num_entries = rx_ring->refill_buf_ring.size /
 		ath11k_hal_srng_get_entrysize(ar->ab, ringtype);
 
+	if (ringtype == HAL_RXDMA_BUF) {
+		struct page_pool_params pp_params = {
+			.order = DP_RX_PP_ORDER,
+			.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
+			.pool_size = num_entries,
+			.nid = NUMA_NO_NODE,
+			.dev = ar->ab->dev,
+			.dma_dir = DMA_BIDIRECTIONAL,
+			.max_len = PAGE_SIZE << DP_RX_PP_ORDER,
+		};
+		struct page_pool *pp;
+
+		pp = page_pool_create(&pp_params);
+		if (IS_ERR(pp))
+			return PTR_ERR(pp);
+
+		rx_ring->page_pool = pp;
+	}
+
 	rx_ring->bufs_max = num_entries;
 	ath11k_dp_rxbufs_replenish(ar->ab, dp->mac_id, rx_ring, num_entries,
 				   ar->ab->hw_params.hal_params->rx_buf_rbm);
@@ -508,9 +588,11 @@ static int ath11k_dp_rxdma_pdev_buf_setup(struct ath11k *ar)
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
-	int i;
+	int i, ret;
 
-	ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	ret = ath11k_dp_rxdma_ring_buf_setup(ar, rx_ring, HAL_RXDMA_BUF);
+	if (ret)
+		return ret;
 
 	if (ar->ab->hw_params.rxdma1_enable) {
 		rx_ring = &dp->rxdma_mon_buf_ring;
@@ -3288,9 +3370,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				idr_remove(&rx_ring->bufs_idr, buf_id);
 				spin_unlock_bh(&rx_ring->idr_lock);
 
-				dma_unmap_single(ab->dev, rxcb->paddr,
-						 skb->len + skb_tailroom(skb),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ab, skb);
 
 				dev_kfree_skb_any(skb);
 				pmon->buf_state = DP_MON_STATUS_REPLINISH;
@@ -3306,9 +3386,7 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 					pmon->buf_state = DP_MON_STATUS_MATCH;
 			}
 
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 
 			__skb_queue_tail(skb_list, skb);
 		} else {
@@ -3598,11 +3676,20 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	/* change msdu len in hal rx desc */
 	ath11k_dp_rxdesc_set_msdu_len(ab, rx_desc, defrag_skb->len - hal_rx_desc_sz);
 
-	paddr = dma_map_single(ab->dev, defrag_skb->data,
-			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_BIDIRECTIONAL);
-	if (dma_mapping_error(ab->dev, paddr))
-		return -ENOMEM;
+	if (ath11k_dp_rx_buf_is_pp(defrag_skb)) {
+		paddr = ath11k_dp_rx_pp_dma_addr(defrag_skb);
+		dma_sync_single_for_device(ab->dev, paddr,
+					   defrag_skb->len +
+					   skb_tailroom(defrag_skb),
+					   DMA_BIDIRECTIONAL);
+	} else {
+		paddr = dma_map_single(ab->dev, defrag_skb->data,
+				       defrag_skb->len +
+				       skb_tailroom(defrag_skb),
+				       DMA_BIDIRECTIONAL);
+		if (dma_mapping_error(ab->dev, paddr))
+			return -ENOMEM;
+	}
 
 	spin_lock_bh(&rx_refill_ring->idr_lock);
 	buf_id = idr_alloc(&rx_refill_ring->bufs_idr, defrag_skb, 0,
@@ -3665,8 +3752,10 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	idr_remove(&rx_refill_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
-	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_BIDIRECTIONAL);
+	if (!ath11k_dp_rx_buf_is_pp(defrag_skb))
+		dma_unmap_single(ab->dev, paddr,
+				 defrag_skb->len + skb_tailroom(defrag_skb),
+				 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
-- 
2.53.0

