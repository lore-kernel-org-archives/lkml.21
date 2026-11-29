Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912251;
	b=PWnSrNVPBui4hAxBmV7bf7B820nK+Yc1JboAHeCfG2ImLZGtwgBs6IRZNLPmTLTSAmfN
	 scDx9QEWlD1WZ08K5btb4EHfcd7UMU9QCG65RW4dX6ojaWUI6zA+YVaEHJMO1K265cmM+
	 /8beud7ie+QtEZ898VK+teB1iHxFoiDURrwAYIEYh5k/jmA4wf3RzUdeQqGBYu5fK1jX7
	 ufQH7k7AB3CKbEVvT0M+qBQdVgenO1cmXvvsSxP69Kdg3xuZw5l75X4Pu4Z4O+0eMRmAW
	 kqxUujV6EgnTmKVCf9VIgx4sfH5h7c/gs2HqoMP/B6dbVbvAGCoSgflEQ5a4CCmgQew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KeC3pCffJNBuduAi0QyZ8PlNdvOBanBPlmuc7S+cJ8w=;
	b=fVmlA9Av6aPWJcNySnfLB9gzpJUhmGMaqX9/BssdHu+35WZx7sS0NKGjOr52DMp8+AXX
	 scjRzK0I349EVJ+twsGs5w3a1I0F08XYYhzPwJblyDglJ9esUswrYmMba043DAjONg51y
	 CC7aZdAc+LRWF4bk4g1QA2fMKb77nm1laaaIKcyAoFepSATcZ+N0UjA3ZIONvFplnbqm3
	 sXi2ckht+6AKPUzcNOgduqCVcgF1uXq1cBVnC76Fx+DThSnTmEnrS0+0rWqpfkSOhfzGc
	 5/kEYx05u0Pf6nnTvuPWOjE+cPcuDzrj8mXC2tjB/Z4ervtt50q/Nvi53vFOMStBXvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbRccA0D;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EEA606A680
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EEA606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=SbRccA0D
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7481252a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912249; x=1796517049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KeC3pCffJNBuduAi0QyZ8PlNdvOBanBPlmuc7S+cJ8w=;
        b=SbRccA0DNoq9vp8yQldgvxSWszPaN2r5pZFeZ1M+/01BBkzDmuQelaz9kUMXBI/qAK
         h2m6G6O0ROBfwj5iTn7RLLCU2vo5lh/7ONU98JvRK0jfZcVBAUW0NUpKK7U84lQW3Z82
         XYVG7gjUWxv4UVSoGE8FjY5z29ZZQmyWt2b9PmeSRyXm66E11lRKHRGNlD3ua6TBAryp
         PFPNzcrOsKOwyx43Ed6H4XTJiBIQDF8zWXN20sULQVWHKJ/k74OzMb6A3HqQxcPckTz1
         DinWHEPDb62P6Mbt0W3UdVrQX5bJ+A6DDrLna8tWyW07azRqH4hXEA/TGroQnegnNQ8G
         mzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912249; x=1796517049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KeC3pCffJNBuduAi0QyZ8PlNdvOBanBPlmuc7S+cJ8w=;
        b=idXiYIzAWc4TNiBvc3mMgEWD/f/Lxh5y57Ai3mH1ODKI4AXQe2p+ZSjX95xzpxXXar
         Car8Co8IFwlB3VoHOfTVtl2qEHZjRQD2eMxfXm78UIDgyjFqVfbc2BRdEdtYDfz28lay
         nwsoKXlkxq0H5fDMIVmYN99krHZ/NXiZ94ZR09nysJfPyFv2asyyW7rdXGqn/npC8TUH
         5mMKbP/Zw2Y4lfwglW9yEWMWN+tdapXsV/SBTr8IyOcX16tWe199GVE24Zi9shXDAcSD
         V4OZKp7avNgmCLKecHTe20SGmwfNkB0ufwDE5kZ1kvgkTFx4HeIEeqIodgn2AiEQeXra
         Ryuw==
X-Forwarded-Encrypted: i=1; AL+hErGSh4J7zWn7HRVK1mbbyCN8D2dGNB30EL2NNlxYLpAykzNwwlYQYLQbMIcUgkdZL21/zdIl7L/unCTA/CI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QRQ6T03+gKLgsd2NgJkqyD8w3zaV21ZWjeNshSnCYf7fjhfMK
	H1J5NdeHE/W+s7uRx9boSZeqmNq9hef5M2vdOQtpZKfD0gO/NTVix+QGhXFAbkBsgg==
X-Gm-Gg: AZFdTZcNvOaefFdq2kBFCcFw1kc1RX5LZVAFJ8UMzRTq/zYXW9a8MlVm9ARAB+V8FNV
	I/gMpbIZDbaQRrSDNR5eq10eTTCAPGVM+kqy1y8Ubi6OIKo5Rnj1vK+IK72h2+z3B81v57zIPxo
	9aeKfYVKn/OT3VVmwTF4X6KcE/5Q9tqecBaBBOnVpKxZOCv++3w5xGNatEPTbzPVdcCzWojRzDQ
	Y/7wmOR9wwJ7WDnJh+B51nywKD4McmbJfLHmytvr+GWqG1n2BmVvEoQQmLjO82aCpEC2l92vOLT
	3adwCYN8SHaPpLr0IY5etAEmg3WZUiGOoUPP6Cd9nfokcf4f1ETHdF3C9/DiYOru4QSFw5D67X0
	pTUWGLjQSE5BDPnXjIU3Pgbe7zegyMhAjXH0rzKWsjdJoVPFBq0yZ22tC2Q/71VFljGrjqDkP0q
	EhvmKYu+pv2OLzltunZJkys6Tqm6vliv6iR13E1QKQno78/yw4mIwKZq9zYwxBSrbczohagocRT
	Ha7zKRz3UA2Eprl56i37GCMQb8xrXv6la8HpjCekT63EH9zPtyctDIPtHBpodlMF/ZNnj3F2pOk
	5agieY8zTxt4RkuUNnRBiuqbZ3dzONk2hD28RnCdcJ7vPD0JHSvyC/XFBmB1i+m1bR9SEJze6zC
	h6nF7BKj6fcEetRLXO3PsFtfqKN8yZMje+wEBqG3ODo7OIA2gpa00z4Zm2qDDuFM1i02MRgd5R+
	krtQ91Zl2pkFgxwY4g2Wm1ea0PI+iA4S7o0mvPDSriq9tMlqwQYG1U2ZxQMjYf31gr36/SvRTqf
	WQZzm/frOsVrNWH22BBaGeDkgBSmjXkTdvNkKvH71NKv9dFdo2QzjksgOEQcFRN5jsIC73+NAgp
	vpsq6i5rqN12N0NiEx1hmiAEvBeTW/pdChc=
X-Received: by 2002:aa7:c148:0:b0:6b7:8444:a44e with SMTP id 4fb4d7f45d1cf-6ba37cc0b7cmr14264372a12.4.1795912249258;
        Sat, 28 Nov 2026 16:30:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:48 -0800 (PST)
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
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 8/9] wifi: ath11k: give an extension descriptor the number of its buffer id
Date: Sun, 29 Nov 2026 01:30:34 +0100
Message-ID: <20261129003035.214349-9-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129003035.214349-1-julius@bairaktaris.de>
References: <20261129003035.214349-1-julius@bairaktaris.de>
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

