Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612553;
	b=0iIncVL1Qxl+5XHYt95XJqE/SeJdbaPRZBtilW1qlpQAGgcI7c0G1k3kIqPZZojNm0y6
	 m8ptl1gk/K7jq/YMF0sx2BWz0TyXQmPI+kAqpAUskYHdnEjYy7/HsfziZN21kU52ej3NT
	 qn9nBviwOtjrXWdPvD/czDOQUyQP4qehKAWAc+ThM8FfQy80Z3uBxsiF4YaW3RhGVDV0U
	 BNkgWKzApWE55Lq5M5ryIVV83QuwR5BuXkvZiYHrarM1T3QuRkac8cqabOiVv91bZJu2g
	 o8FK98seefwhECxlQLT0cdEl7QfaFBb6autyz4D/pe+GIwv+NYTPV98oNrumXZ/Xe/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JS1iaHnfufg8gcAZ6YLiIQ939mtOKQSC+2pm+mgPp8Y=;
	b=DD7sVmXzYcf3f7cX+QlTlKoPaJgZvsTzjlDKIVy/dbYv/yd5fIeTU00NO8uuNQG3UTcW
	 K39m2rf7swsScPxxTcGLhScFITNAHtCD/uSPmpB4c1wjYywcs4BGCe89J+f6vIx6dprx2
	 3lSiY6fVFZ17coGTduUG5S4GHnLRHc+lCnLpsGhVbEJBKWflXQmzTMUojORdfpJxMZISo
	 OTrgIiSTzEB5gBlWM4EK3RiLqwgpHfWmBvcuQwMJSsyJolqC2l20bK+A7+gVoMXUY/1VM
	 aHDPo+uyCG5aolG+Xh5BOF0gGkQrhbI1VhpRwBfPH9OSWtybUWhmez6d9hAe1pm/mXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NMxGX0CC;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19469606A6BD
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19469606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NMxGX0CC
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so448766166b.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612551; x=1797217351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JS1iaHnfufg8gcAZ6YLiIQ939mtOKQSC+2pm+mgPp8Y=;
        b=NMxGX0CCFTTtzs7PI59l+wjLExXF/gkxKWVITdXsA4obvvLeUBB60VGSUShLS5/1aE
         KDL9f7ZPhfVSu3x2QR2Ht/ZeGGqMKP56JwJPPU38IXL2AxHoGxXGAUHGsJQXbgIonfL4
         YYvkAYaYWGQiRKfHaO/ZXJJpXEjBx+KCpTXLWDZjPt7+UJGGgJLnWmBo+mUAko8UQUwR
         Gy95HAOWztr0UiXLT/eDY2rHVYXFzSfFU2pl0AdJ3VMKxGnxt3Ko3zmIJdcY2CCUBOPp
         PILQF4IBzkZuCTuMkt4XVaIScVyLNhAbjQPcjFWg267yjbQ1TEwsBw5Bz8uahVkw60dC
         +WGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612551; x=1797217351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JS1iaHnfufg8gcAZ6YLiIQ939mtOKQSC+2pm+mgPp8Y=;
        b=pUz6kW0QuJtZTeMskyvxJYeqQkBQGASybTp1cGuPOGiSExxDDY9nFkqi+6luybDATT
         LvJkMvdo0zJOkxNOHtXNj7lkYm2od0TTiRsHj6S7AUgWCLFEyTTY2Pzt+/oiPZs8MInB
         cktQewfAK6e6DYkFFo/X9gjAcO0yTMiyq0NmDGV3Bl+bdx3E/5Y3LSpIQCfoSBeDqO4v
         oY13dRfR6UjAlZxDUQ4r5TV9V4XbS7DH6nNy+2jG2PI3aEP6YCM76l/F59tp7IfXRIEz
         yAwekuWZDPUqa7CLQ7detUMSwNlYmVVWrCOkFREASNwz5gpd062L3ffz8MgShA4xw2y8
         8qCg==
X-Forwarded-Encrypted: i=1; AL+hErFE8KGlMgtFN6BC54nZiGJ9XS/HrA7LUpb4E0P84F1RZkzMSizFnaV7/iCD2hjYXaAtAr1yUBRnlQpncVE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kQq5ZoUORGJaeLqxM8CSEZnPpBSEConYxXRV+W2Qc4cPL8E90
	7S7sbK02eDg+aZIQc8v8o2PrmIHxqq7ZMadUkQgrHbWJkv1ultfOo5A/vlNB6/mzWA==
X-Gm-Gg: AZFdTZfVFbIcOlUDAcFJ3AwhqXjY5HwNINQjIodqtVo6PHIQuRu7HjqrZ9wHt6fGMW9
	/COi/eXMHWeXqPPCNj6scXo3RxY6EGWcsfIEIhp/fEB54rxf4xyfS/0md4M7/G3KnjVGqohY9ES
	6k0WdoBtA0jCXmMQs/OJ+DdYlMVooiULtQLJsLiB4xMNP/BfK95Hpd1W9gIaSiTZn8n7naqUoVJ
	W7pRyAMlqCaEQDAyYmr0ULdSD9VO1OGnvGKaS023P+LA4yvoZIpMpjKRho2bCnADaNj+rTfN8Qa
	6NhM1OSpxCWNi3tV7nPS+SRfIGREwjh35NeUX8djpa/rpKdqxwafTp9hwwvwZKJOFUeibd6borp
	WymS3o+XfuwdtEYBkJ4bVn8/irMY0IOwbv+4JAzNUhBa0I7b13RCgBeG67D1ugxT6YgFGQVj7Cs
	WK3IPuQU76ZNqrvNMjHx5MMQBOFHHxEOomQdS2nN3sWymq5vi1iIePDCpwE6tkZy2viGEEuS8Vk
	dwJy97e4OUgh0vbmKRLJ/FdrD6q+84fv1jalBq4eb0bWuKXEdgidvZvK2hlR3bU+DVPst1iQ27k
	CTxQIqAHHWW3OlDVmnyNU0goOQL2mZCoxoqdcEUgQJcTd7fuj30PFMh+HsqSwVDfExkw4X90Vdz
	ddyjoDmZPuQ0XRfb6OJweRQEZAgVulaHBG5ocJT4q4McnZnOUqHff9GbBA50AYNPb7Y/OkhF3MZ
	BZkoz9IhGq4cVxc1eX5xsj1CN20G61+jwhXx34BdrM1nNEyUDgQ7Acdbf6kPMXvB2S45rfjigtb
	jBR6So+ndHAGC/tDx5AVAk9u8/8AR3Wl6Witvh44mOwAHiY5JQ+1rjPirIVhSzs7qFfFSN9cbxP
	tV3P0Qpv1w+Lfr16KFtb16Fot138UbYR
X-Received: by 2002:a17:907:3e26:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c52624d20c8mr583542366b.18.1796612550599;
        Sun, 06 Dec 2026 19:02:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:29 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 8/9] wifi: ath11k: give an extension descriptor the number of its buffer id
Date: Mon,  7 Dec 2026 04:02:12 +0100
Message-ID: <20261207030213.849855-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207030213.849855-1-julius@bairaktaris.de>
References: <20261207030213.849855-1-julius@bairaktaris.de>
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

A TSO segment takes a buffer id from the id stack and an MSDU extension
descriptor from a second stack, and a table indexed by id records which
descriptor the id took. Its completion reads that table, then the payload
map of the descriptor, a 36 byte entry that crosses into a second cache
line for half of the descriptors. All of these were written when the batch
was queued and are cold when its completions come: in a profile of bridged
downlink at 900 Mbit/s (IPQ8074, one run), the instruction after the load
of the segment length from the map in ath11k_dp_tx_buf_put_id() takes
1.05 % of all samples, the instructions around the load of the payload
addresses 0.42 % and the comparison of the table entry 0.19 %.

Reserve the ids below DP_TX_EXT_DESC_NUM for the extension descriptors,
id n for descriptor n, handed out from the descriptor stack, and the others
for frames sent from one buffer. The id then names its descriptor: the
table goes, together with its write at queue time and its read and reset
at completion. End the payload pieces of a map at the first of length 0,
which no mapped piece has, instead of a count, so the map is 32 bytes and,
aligned to that, never crosses a cache line. Frames sent from one buffer
keep 30719 ids, where they shared 32767 with the segments before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/dp.h    | 21 +++---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 95 ++++++++++++-------------
 2 files changed, 60 insertions(+), 56 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 1bdf2f564dac8..e47949ed7c4a4 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -88,15 +88,18 @@ struct dp_rxdma_ring {
  * or more.
  */
 #define ATH11K_DP_TX_TSO_MAX_SEGS	64
-#define ATH11K_DP_TX_NO_EXT		0xffff
 
+/*
+ * The payload mappings of an extension descriptor, which end at the first
+ * piece of length 0 or after the last one, and the frame the descriptor
+ * makes, headers included. 32 bytes, so that the map of a completion is one
+ * cache line.
+ */
 struct ath11k_dp_tx_ext_map {
 	u32 dma[HAL_TX_MSDU_EXT_NUM_BUFS - 1];
 	u16 len[HAL_TX_MSDU_EXT_NUM_BUFS - 1];
-	/* the frame this descriptor makes, headers included */
 	u16 seg_len;
-	u8 num;
-};
+} __aligned(32);
 
 /* What a buffer id held when it was released */
 struct ath11k_dp_tx_seg {
@@ -116,16 +119,18 @@ struct dp_tx_ring {
 	u32 num_free;
 	/*
 	 * MSDU extension descriptors for TSO segments, placed by
-	 * ath11k_dp_tx_ext_off(), the payload mappings of each, the
-	 * descriptor each buffer id uses, and the ones not in use
+	 * ath11k_dp_tx_ext_off(), and the payload mappings of each. The
+	 * buffer ids below ext_ids are those of the extension descriptor of
+	 * the same number and are handed out from ext_free, the others from
+	 * free_ids.
 	 */
 	struct hal_tx_msdu_ext *ext;
 	dma_addr_t ext_paddr;
 	struct ath11k_dp_tx_ext_map *ext_map;
-	u16 *ext_slot;
 	u16 *ext_free;
 	u32 ext_num_free;
-	/* Protects bufs, free_ids, ext_slot and ext_free */
+	u32 ext_ids;
+	/* Protects bufs, free_ids and ext_free */
 	spinlock_t tx_idr_lock;
 	/* Serializes wake_tx_queue operations for this ring */
 	spinlock_t wake_tx_lock;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 9f11c41ab3898..614ca9389299e 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -114,8 +114,10 @@ static size_t ath11k_dp_tx_ext_off(unsigned int slot)
 
 /*
  * The ids a ring hands out, as a table indexed by id with a stack of the free
- * ones: the completion's cookie names the buffer directly. Callers of the id
- * helpers hold tx_idr_lock.
+ * ones: the completion's cookie names the buffer directly. The ids below
+ * ext_ids are those of the extension descriptors and have a stack of their
+ * own, so that a completion finds the descriptor of its id without a table.
+ * Callers of the id helpers hold tx_idr_lock.
  */
 int ath11k_dp_tx_bufs_init(struct ath11k_base *ab, struct dp_tx_ring *tx_ring)
 {
@@ -125,9 +127,9 @@ int ath11k_dp_tx_bufs_init(struct ath11k_base *ab, struct dp_tx_ring *tx_ring)
 				 GFP_KERNEL);
 	tx_ring->free_ids = kvcalloc(DP_TX_IDR_SIZE - 1,
 				     sizeof(*tx_ring->free_ids), GFP_KERNEL);
-	tx_ring->ext_slot = kvmalloc_array(DP_TX_IDR_SIZE - 1,
-					   sizeof(*tx_ring->ext_slot),
-					   GFP_KERNEL);
+	BUILD_BUG_ON(sizeof(struct ath11k_dp_tx_ext_map) != 32);
+	BUILD_BUG_ON(DP_TX_EXT_DESC_NUM + 1 >= DP_TX_IDR_SIZE);
+
 	if (ab->hw_params.tx_tso) {
 		tx_ring->ext = dma_alloc_coherent(ab->dev, ATH11K_DP_TX_EXT_SIZE,
 						  &tx_ring->ext_paddr,
@@ -139,24 +141,22 @@ int ath11k_dp_tx_bufs_init(struct ath11k_base *ab, struct dp_tx_ring *tx_ring)
 					     sizeof(*tx_ring->ext_free),
 					     GFP_KERNEL);
 	}
-	if (!tx_ring->bufs || !tx_ring->free_ids || !tx_ring->ext_slot ||
+	if (!tx_ring->bufs || !tx_ring->free_ids ||
 	    (ab->hw_params.tx_tso &&
 	     (!tx_ring->ext || !tx_ring->ext_map || !tx_ring->ext_free))) {
 		ath11k_dp_tx_bufs_free(ab, tx_ring);
 		return -ENOMEM;
 	}
 
-	memset(tx_ring->ext_slot, 0xff,
-	       (DP_TX_IDR_SIZE - 1) * sizeof(*tx_ring->ext_slot));
+	tx_ring->ext_ids = tx_ring->ext_free ? DP_TX_EXT_DESC_NUM : 0;
 
 	tx_ring->num_free = 0;
-	for (id = DP_TX_IDR_SIZE - 1; id--;)
+	for (id = DP_TX_IDR_SIZE - 1; id-- > tx_ring->ext_ids;)
 		tx_ring->free_ids[tx_ring->num_free++] = id;
 
 	tx_ring->ext_num_free = 0;
-	if (tx_ring->ext_free)
-		for (id = DP_TX_EXT_DESC_NUM; id--;)
-			tx_ring->ext_free[tx_ring->ext_num_free++] = id;
+	for (id = tx_ring->ext_ids; id--;)
+		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
 	return 0;
 }
@@ -165,7 +165,6 @@ void ath11k_dp_tx_bufs_free(struct ath11k_base *ab, struct dp_tx_ring *tx_ring)
 {
 	kvfree(tx_ring->bufs);
 	kvfree(tx_ring->free_ids);
-	kvfree(tx_ring->ext_slot);
 	if (tx_ring->ext)
 		dma_free_coherent(ab->dev, ATH11K_DP_TX_EXT_SIZE,
 				  tx_ring->ext, tx_ring->ext_paddr);
@@ -173,12 +172,12 @@ void ath11k_dp_tx_bufs_free(struct ath11k_base *ab, struct dp_tx_ring *tx_ring)
 	kvfree(tx_ring->ext_free);
 	tx_ring->bufs = NULL;
 	tx_ring->free_ids = NULL;
-	tx_ring->ext_slot = NULL;
 	tx_ring->ext = NULL;
 	tx_ring->ext_map = NULL;
 	tx_ring->ext_free = NULL;
 	tx_ring->num_free = 0;
 	tx_ring->ext_num_free = 0;
+	tx_ring->ext_ids = 0;
 }
 
 static int ath11k_dp_tx_buf_get_id(struct dp_tx_ring *tx_ring,
@@ -198,10 +197,11 @@ static int ath11k_dp_tx_buf_get_id(struct dp_tx_ring *tx_ring,
 static void ath11k_dp_tx_tso_unmap(struct device *dev,
 				   struct ath11k_dp_tx_ext_map *map)
 {
-	while (map->num--)
-		dma_unmap_page(dev, map->dma[map->num], map->len[map->num],
-			       DMA_TO_DEVICE);
-	map->num = 0;
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(map->len) && map->len[i]; i++)
+		dma_unmap_page(dev, map->dma[i], map->len[i], DMA_TO_DEVICE);
+	map->len[0] = 0;
 }
 
 /*
@@ -215,8 +215,8 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 					bool *more,
 					struct ath11k_dp_tx_seg *seg)
 {
+	struct ath11k_dp_tx_ext_map *map;
 	struct sk_buff *skb;
-	u16 slot;
 
 	*more = false;
 	if (seg) {
@@ -232,18 +232,18 @@ struct sk_buff *ath11k_dp_tx_buf_put_id(struct ath11k_base *ab,
 		return NULL;
 
 	tx_ring->bufs[id] = NULL;
-	tx_ring->free_ids[tx_ring->num_free++] = id;
 
 	if (seg)
 		seg->skb = skb;
 
-	slot = tx_ring->ext_slot[id];
-	if (unlikely(slot != ATH11K_DP_TX_NO_EXT)) {
+	if (id >= tx_ring->ext_ids) {
+		tx_ring->free_ids[tx_ring->num_free++] = id;
+	} else {
+		map = &tx_ring->ext_map[id];
 		if (seg)
-			seg->len = tx_ring->ext_map[slot].seg_len;
-		ath11k_dp_tx_tso_unmap(ab->dev, &tx_ring->ext_map[slot]);
-		tx_ring->ext_free[tx_ring->ext_num_free++] = slot;
-		tx_ring->ext_slot[id] = ATH11K_DP_TX_NO_EXT;
+			seg->len = map->seg_len;
+		ath11k_dp_tx_tso_unmap(ab->dev, map);
+		tx_ring->ext_free[tx_ring->ext_num_free++] = id;
 
 		if (!skb_unref(skb)) {
 			*more = true;
@@ -570,10 +570,11 @@ static int ath11k_dp_tx_tso_map(struct device *dev, struct sk_buff *skb,
 				unsigned int len)
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
-	unsigned int avail, take;
+	unsigned int avail, take, num = 0;
 	dma_addr_t dma;
 
-	map->num = 0;
+	/* every piece mapped has a length, so the first 0 ends them */
+	memset(map->len, 0, sizeof(map->len));
 	while (len) {
 		if (!*piece)
 			avail = skb_headlen(skb) - *off;
@@ -586,7 +587,7 @@ static int ath11k_dp_tx_tso_map(struct device *dev, struct sk_buff *skb,
 			*off = 0;
 			continue;
 		}
-		if (map->num == HAL_TX_MSDU_EXT_NUM_BUFS - 1)
+		if (num == ARRAY_SIZE(map->len))
 			return -E2BIG;
 
 		take = min(avail, len);
@@ -601,11 +602,11 @@ static int ath11k_dp_tx_tso_map(struct device *dev, struct sk_buff *skb,
 		if (dma_mapping_error(dev, dma))
 			return -ENOMEM;
 
-		map->dma[map->num] = dma;
-		map->len[map->num] = take;
-		map->num++;
-		ext->buf[map->num].addr_lo = lower_32_bits(dma);
-		ext->buf[map->num].info =
+		map->dma[num] = dma;
+		map->len[num] = take;
+		num++;
+		ext->buf[num].addr_lo = lower_32_bits(dma);
+		ext->buf[num].info =
 			FIELD_PREP(HAL_TX_MSDU_EXT_BUF_INFO_ADDR_HI,
 				   upper_32_bits(dma)) |
 			FIELD_PREP(HAL_TX_MSDU_EXT_BUF_INFO_LEN, take);
@@ -721,7 +722,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	struct hal_tx_info ti = {};
 	struct dp_tx_ring *tx_ring;
 	struct hal_srng *tcl_ring;
-	u16 ids[ATH11K_DP_TX_TSO_MAX_SEGS], slots[ATH11K_DP_TX_TSO_MAX_SEGS];
+	u16 ids[ATH11K_DP_TX_TSO_MAX_SEGS];
 	u32 seq = 0, flags = 0, ip_id = 0;
 	dma_addr_t hdr_dma;
 	struct tcphdr *th;
@@ -793,15 +794,15 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	tcl_ring = &ab->hal.srng_list[tx_ring->tcl_data_ring.ring_id];
 
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	if (tx_ring->num_free < n || tx_ring->ext_num_free < n) {
+	if (tx_ring->ext_num_free < n) {
 		spin_unlock_bh(&tx_ring->tx_idr_lock);
 		return -EAGAIN;
 	}
+	/* the id of a segment is the number of its extension descriptor */
 	for (i = 0; i < n; i++) {
-		slots[i] = tx_ring->ext_free[--tx_ring->ext_num_free];
-		ids[i] = ath11k_dp_tx_buf_get_id(tx_ring, skb);
-		tx_ring->ext_slot[ids[i]] = slots[i];
-		tx_ring->ext_map[slots[i]].num = 0;
+		ids[i] = tx_ring->ext_free[--tx_ring->ext_num_free];
+		tx_ring->bufs[ids[i]] = skb;
+		tx_ring->ext_map[ids[i]].len[0] = 0;
 	}
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
@@ -828,8 +829,8 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 	left = skb->len - off;
 	for (i = 0; i < n; i++) {
 		struct hal_tx_msdu_ext *ext = (void *)tx_ring->ext +
-					      ath11k_dp_tx_ext_off(slots[i]);
-		struct ath11k_dp_tx_ext_map *map = &tx_ring->ext_map[slots[i]];
+					      ath11k_dp_tx_ext_off(ids[i]);
+		struct ath11k_dp_tx_ext_map *map = &tx_ring->ext_map[ids[i]];
 		unsigned int len = tso ? min(left, mss) : left;
 		u32 seg_flags = flags;
 
@@ -924,7 +925,7 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 			     FIELD_PREP(DP_TX_DESC_ID_POOL_ID,
 					skb_get_queue_mapping(skb) &
 					(ATH11K_HW_MAX_QUEUES - 1));
-		ti.paddr = tx_ring->ext_paddr + ath11k_dp_tx_ext_off(slots[i]);
+		ti.paddr = tx_ring->ext_paddr + ath11k_dp_tx_ext_off(ids[i]);
 		/* the command follows the TLV header of the ring entry */
 		desc = ath11k_hal_srng_src_get_next_entry(ab, tcl_ring);
 		ath11k_hal_tx_cmd_desc_setup(ab, desc + sizeof(struct hal_tlv_hdr),
@@ -953,18 +954,16 @@ static int ath11k_dp_tx_ext(struct ath11k *ar, struct ath11k_vif *arvif,
 
 fail_unmap:
 	for (j = 0; j < i; j++)
-		ath11k_dp_tx_tso_unmap(ab->dev, &tx_ring->ext_map[slots[j]]);
+		ath11k_dp_tx_tso_unmap(ab->dev, &tx_ring->ext_map[ids[j]]);
 	dma_unmap_single(ab->dev, hdr_dma, skb_headlen(skb), DMA_TO_DEVICE);
 fail_put:
 	if (pad)
 		ath11k_dp_tx_ext_unpad(skb, hdr_len, pad);
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	for (j = n; j--;) {
-		/* no reference was taken yet: release the id and slot only */
+		/* no reference was taken yet: release the id only */
 		tx_ring->bufs[ids[j]] = NULL;
-		tx_ring->free_ids[tx_ring->num_free++] = ids[j];
-		tx_ring->ext_slot[ids[j]] = ATH11K_DP_TX_NO_EXT;
-		tx_ring->ext_free[tx_ring->ext_num_free++] = slots[j];
+		tx_ring->ext_free[tx_ring->ext_num_free++] = ids[j];
 	}
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
-- 
2.53.0

