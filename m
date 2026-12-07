Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612546;
	b=B4dUteApa5Zz2s2TGeI398/O2CuG7ElaO5tV2BMhzwaDOObDeEEGR6/RMfqUyTlxx3AQ
	 LOK3rHG7/pUysx5T1+eElKe2z/wl7qr1g7emgSxGPwU39j8bM5nfI3ruy+XxAw7W0XoBu
	 4oD2swJXwUtImqa79Xfa7cQmbMwxayfEWqIaIYLigpqllPvx0yR8Drmj42lBhXycBbyjW
	 Tag5aS/L4jBw6k+wCfjEiRYBM74T+CabtQeXJ4RvDCpULHrqoVSI3w6SgdGGuFOCjThVl
	 YJoJpmUMvJUbcXmH6cVJGTqRSCrFUVE6zvXAQMBrA7sxVvDLjfYO+4rHQI00Zo3mh0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vOG9/SO2xXy+HN7Cy1lmejCW9qbj1vr/MkYUzImwoRo=;
	b=n5FiCVXe+5K1s2ulAwfMgeiAe1wZ9C+R7eCSV/5A3S7juNhRNdTt9jzPvIRA77dkknWs
	 EYp34io2p3a3lHwCGzN0+RFy5XELBCPi7aI5TTTXEhvYR8C69thRkHT0h0s9maJj1Muvt
	 bzoql6QKhneBUYRulpxlV6pTa8IhgCp4GFPPcy/7kvL8kTuFVwBS06S7t6wPoCAOsQGZo
	 6fdjZnHo2Z8BPuat4VdwWYF/fiXccVunE8BPA8moakpjl3eDCd66eXSFwfYjq1rh7dldf
	 Mmq2fJIeHI7XUqPTTCrUUVf3FM3EqMNI/mO0vToeqfMLfXJ2JWvbCeEKQWnOwMY2MAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yfY6+HW9;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1934606A692
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1934606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yfY6+HW9
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4d28f75d62so435390966b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612544; x=1797217344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vOG9/SO2xXy+HN7Cy1lmejCW9qbj1vr/MkYUzImwoRo=;
        b=yfY6+HW91VmVA3r+VIKodmf6tRaHzVgFTGQx8McMkv9orop34cTmxAkUCYpaoQ9crw
         Tfnboo0roG97DvAxz2inJkfH6kmgL4WMLFmIFKSMbr7W/qujX5k0rCsATq4omN3eC3We
         qFSAWB4uPDkwyGFDUXq004aosHZPW+EipxJeW/t6Yp748M8uw5g9idfDnYT7f0mFjzRC
         Ri3LzctK4litGicdc3lV2PH0Ya6NAAMt14UZWQsfzwcDRvc2jBaoFibi2RaWgLqQSRYO
         kmLHKYqLte7Jl7uCigqRNYNGqWYEMlYtImTagR7+YdqqCd0oq1f2ZstOzWw7XtMpBLUl
         nRfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612544; x=1797217344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vOG9/SO2xXy+HN7Cy1lmejCW9qbj1vr/MkYUzImwoRo=;
        b=j6M2tJLssclB4+O2m/Uz2bAvtpXYf28vENLEmW05XCEcCvsT0ybR8pO5Qfs+UVVB4n
         KdVvJ6AUZj8WvLKE018fA2Gvejdfuj8VDoirWycLoUckXpYYwy0iIEsfHgRKfeFw7A/V
         AqG2X8R7lBfUvi6kssQ+az8t7uLIv1nPmWmLXkyseL60b5A58NjesLSwfOwWDDjdhlP5
         oUY7R9IEL2Z8ZB7gEiwJaKIE/ml57CvVdTeYI6fcd3SgL85Hvb/DPK79M7QOCETRqU6S
         R4+2vmnoh1GtRu4ipHGp0PDcDBDcMF/qpZuF2y8F7Crnwv/Zzu/+co0GoAGnKEbSY9zI
         Hixw==
X-Forwarded-Encrypted: i=1; AL+hErFXlq6bbm17JFK2hYSrwW2IQxC8QmSpza7bc5k9eQb5GsUIBWSDFDb5HKJF0MOx8d7GD3I6pKLX9sh64ns=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tLuvJGnwkeo2+ShdotLi7sq1eh1LsOUAQB26NxozDVqnzTDbC
	RfERGE9/HySX5AJePypyXoteVwOCAzaURXo9hgXfveH77hATwoCU+pDndkQM0+z9IqNnwWftTiN
	N5zk5Oz1N
X-Gm-Gg: AZFdTZdYN8N3Su71C7EPfyeZqe99ZujLoMANyWUAPz4tW9ye77TNb/gaz+XdfXtyZXV
	KFuQOF6J9mqX5vG/jvQ4UGwbmO4r4t6nCkdThX1LigWrbc4aC++LM1ze8F6By7zJc83rZcSUE4B
	HAKa3FnzvLJftzecyShAOawAtTF26MQSP4tN/HgXDIh5mN9imZjFuHVNETPLJ+DKwlM9osPripV
	TnZ5i9ZhEGIcoA19/FELJPviBkCLLVpigexS4dQxRi7fDieDMPBeyl7SfOPt8ljRr5hB9KYJLA1
	PSZJISpWKPtAZ5buFEewU2Q76Rt03LnUy0/5ghxuYnOmu2/17qLtfrCkCBw9w/bXvAl69CCDN3n
	5JYPazjikhiZnHXneDwVjujsZ5b+qKatVGmnD0XrHUInySzoFkvocMVi9mhzirAv5YzPKTOuW2u
	jPfwnnmvAr2TcGrIyqTfChWmleU2kMPgZhk7Tb8ZfB+/8f5xDfAv5U5zlXQYcDfuhTamffLIeKu
	tV2rSPtf02an+MGFXLWqssIQjFtWBmC52TXWuBervtlF1WWEI2bp7yCsQCuH8OsbfTwFDp1TJ1Y
	BzjGKVFqaCzPL3stcTEkvYCnwgen27I2BTO/YKaVy8Nf9LEqtCeAuJfDQu8YtFs0WXEHsGu5bvf
	elinWtaNSWAqsRoFub07b25vta3XHGe/BYbXxmn3xXh1AzVPEotnIDZVyP92fhLe5u2cOFGcr65
	eLaH7inLiM2+8RPSslY/TVRVS3qZd0EBENkYox5Eo3DbyaDbAS1H4uYy45S48wo1xoy94HoPwNc
	Hve4lOaqH0yKsr5aYluKd+S1RK+nRGfZXURoLGSL0bxGoZmhO/1oJUi2aG5CAjXPAu+Z4uQedff
	kAG3DsRbZh0=
X-Received: by 2002:a17:907:d1e:b0:c29:5d41:dfe8 with SMTP id a640c23a62f3a-c52624ceab2mr566916566b.43.1796612544113;
        Sun, 06 Dec 2026 19:02:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:22 -0800 (PST)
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
Subject: [PATCH ath-next v3 4/9] wifi: ath11k: replace the TX buffer IDR with a table
Date: Mon,  7 Dec 2026 04:02:08 +0100
Message-ID: <20261207030213.849855-5-julius@bairaktaris.de>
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

Every transmitted frame took a buffer id from an IDR when it was queued
and gave it back on completion. Keep the ids of each TCL ring in a table
indexed by id with a stack of the free ones, so both steps take constant
time. The id range stays the one the IDR handed out. The recovery path
that returns the frames a crashed firmware holds walks the table as
well. ath11k_dp_tx_idr_has_room() now reads the count of free ids, and
the num_txbuf counter it read until now goes away.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: commit message: the paragraph that followed Tested-on moved above it.

 drivers/net/wireless/ath/ath11k/dp.c    |  30 ++++---
 drivers/net/wireless/ath/ath11k/dp.h    |  11 ++-
 drivers/net/wireless/ath/ath11k/dp_tx.c | 104 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/dp_tx.h |   2 +
 drivers/net/wireless/ath/ath11k/mac.c   |  20 +++--
 5 files changed, 115 insertions(+), 52 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 833feb981cfc0..e7eab9857f291 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -1015,17 +1015,21 @@ void ath11k_dp_vdev_tx_attach(struct ath11k *ar, struct ath11k_vif *arvif)
 	ath11k_dp_update_vdev_search(arvif);
 }
 
-static int ath11k_dp_tx_pending_cleanup(int buf_id, void *skb, void *ctx)
+static void ath11k_dp_tx_pending_cleanup(struct ath11k_base *ab,
+					 struct dp_tx_ring *tx_ring)
 {
-	struct ath11k_base *ab = ctx;
-	struct sk_buff *msdu = skb;
+	struct sk_buff *msdu;
+	u32 id;
 
-	dma_unmap_single(ab->dev, ATH11K_SKB_CB(msdu)->paddr, msdu->len,
-			 DMA_TO_DEVICE);
-
-	dev_kfree_skb_any(msdu);
+	for (id = 0; tx_ring->bufs && id < DP_TX_IDR_SIZE - 1; id++) {
+		msdu = tx_ring->bufs[id];
+		if (!msdu)
+			continue;
 
-	return 0;
+		dma_unmap_single(ab->dev, ATH11K_SKB_CB(msdu)->paddr,
+				 msdu->len, DMA_TO_DEVICE);
+		dev_kfree_skb_any(msdu);
+	}
 }
 
 void ath11k_dp_free(struct ath11k_base *ab)
@@ -1042,9 +1046,8 @@ void ath11k_dp_free(struct ath11k_base *ab)
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		spin_lock_bh(&dp->tx_ring[i].tx_idr_lock);
-		idr_for_each(&dp->tx_ring[i].txbuf_idr,
-			     ath11k_dp_tx_pending_cleanup, ab);
-		idr_destroy(&dp->tx_ring[i].txbuf_idr);
+		ath11k_dp_tx_pending_cleanup(ab, &dp->tx_ring[i]);
+		ath11k_dp_tx_bufs_free(&dp->tx_ring[i]);
 		spin_unlock_bh(&dp->tx_ring[i].tx_idr_lock);
 		kfree(dp->tx_ring[i].tx_status);
 		dp->tx_ring[i].tx_status = NULL;
@@ -1093,8 +1096,9 @@ int ath11k_dp_alloc(struct ath11k_base *ab)
 	size = sizeof(struct hal_wbm_release_ring) * DP_TX_COMP_RING_SIZE;
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
-		idr_init(&dp->tx_ring[i].txbuf_idr);
-		atomic_set(&dp->tx_ring[i].num_txbuf, 0);
+		ret = ath11k_dp_tx_bufs_init(&dp->tx_ring[i]);
+		if (ret)
+			goto fail_cmn_srng_cleanup;
 		spin_lock_init(&dp->tx_ring[i].tx_idr_lock);
 		spin_lock_init(&dp->tx_ring[i].wake_tx_lock);
 		dp->tx_ring[i].tcl_data_ring_id = i;
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index bf7439e8b37d0..f3dcba777a34d 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -84,13 +84,12 @@ struct dp_tx_ring {
 	u8 tcl_data_ring_id;
 	struct dp_srng tcl_data_ring;
 	struct dp_srng tcl_comp_ring;
-	struct idr txbuf_idr;
-	/* Protects txbuf_idr; num_txbuf changes with it and is read without */
+	/* Buffers by the id their descriptor carries, and the ids not in use */
+	struct sk_buff **bufs;
+	u32 *free_ids;
+	u32 num_free;
+	/* Protects bufs and free_ids */
 	spinlock_t tx_idr_lock;
-	/* MSDU ids in use, one per frame between ath11k_dp_tx() and its
-	 * completion
-	 */
-	atomic_t num_txbuf;
 	/* Serializes wake_tx_queue operations for this ring */
 	spinlock_t wake_tx_lock;
 	struct hal_wbm_release_ring *tx_status;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 9e753a0f0f35b..c30c65929e312 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -79,33 +79,88 @@ enum hal_encrypt_type ath11k_dp_tx_get_encrypt_type(u32 cipher)
 	}
 }
 
-/* The caller holds tx_ring->tx_idr_lock. */
-static struct sk_buff *ath11k_dp_tx_idr_remove(struct dp_tx_ring *tx_ring,
-					       int msdu_id)
+/*
+ * The ids a ring hands out, as a table indexed by id with a stack of the free
+ * ones: the completion's cookie names the buffer directly. Callers of the id
+ * helpers hold tx_idr_lock.
+ */
+int ath11k_dp_tx_bufs_init(struct dp_tx_ring *tx_ring)
 {
-	struct sk_buff *msdu;
+	u32 id;
+
+	tx_ring->bufs = kvcalloc(DP_TX_IDR_SIZE - 1, sizeof(*tx_ring->bufs),
+				 GFP_KERNEL);
+	tx_ring->free_ids = kvcalloc(DP_TX_IDR_SIZE - 1,
+				     sizeof(*tx_ring->free_ids), GFP_KERNEL);
+	if (!tx_ring->bufs || !tx_ring->free_ids) {
+		ath11k_dp_tx_bufs_free(tx_ring);
+		return -ENOMEM;
+	}
+
+	tx_ring->num_free = 0;
+	for (id = DP_TX_IDR_SIZE - 1; id--;)
+		tx_ring->free_ids[tx_ring->num_free++] = id;
+
+	return 0;
+}
+
+void ath11k_dp_tx_bufs_free(struct dp_tx_ring *tx_ring)
+{
+	kvfree(tx_ring->bufs);
+	kvfree(tx_ring->free_ids);
+	tx_ring->bufs = NULL;
+	tx_ring->free_ids = NULL;
+	tx_ring->num_free = 0;
+}
+
+static int ath11k_dp_tx_buf_get_id(struct dp_tx_ring *tx_ring,
+				   struct sk_buff *skb)
+{
+	u32 id;
+
+	if (unlikely(!tx_ring->num_free))
+		return -ENOSPC;
+
+	id = tx_ring->free_ids[--tx_ring->num_free];
+	tx_ring->bufs[id] = skb;
+
+	return id;
+}
+
+static struct sk_buff *ath11k_dp_tx_buf_put_id(struct dp_tx_ring *tx_ring,
+					       u32 id)
+{
+	struct sk_buff *skb;
+
+	if (unlikely(id >= DP_TX_IDR_SIZE - 1))
+		return NULL;
+
+	skb = tx_ring->bufs[id];
+	if (unlikely(!skb))
+		return NULL;
 
-	msdu = idr_remove(&tx_ring->txbuf_idr, msdu_id);
-	if (msdu)
-		atomic_dec(&tx_ring->num_txbuf);
+	tx_ring->bufs[id] = NULL;
+	tx_ring->free_ids[tx_ring->num_free++] = id;
 
-	return msdu;
+	return skb;
 }
 
 /**
  * ath11k_dp_tx_idr_has_room() - tell whether ath11k_dp_tx() can take a frame
  * @tx_ring: the ring the frame would go to first
  *
- * ath11k_dp_tx() allocates the frame's MSDU id from the ring's idr, which
- * holds DP_TX_IDR_SIZE - 1 ids and frees one when the frame completes. A
- * caller that takes a frame from mac80211 only to have it refused for a full
- * idr loses the frame, so it checks first.
+ * ath11k_dp_tx() takes the frame's MSDU id from the ring's free ids, of which
+ * there are DP_TX_IDR_SIZE - 1, and the frame's completion returns it. A caller
+ * that takes a frame from mac80211 only to have it refused for want of an id
+ * loses the frame, so it checks first. The count is read without tx_idr_lock:
+ * an id taken in between costs that one frame, as before the check.
  *
- * Return: true if the idr has an id free.
+ * Return: true if an id is free.
  */
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring)
 {
-	return atomic_read(&tx_ring->num_txbuf) < DP_TX_IDR_SIZE - 1;
+	/* Read without tx_idr_lock: a stale count costs at most one frame. */
+	return data_race(tx_ring->num_free) != 0;
 }
 
 /*
@@ -158,10 +213,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	tx_ring = &dp->tx_ring[ti.ring_id];
 
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	if (likely(ret >= 0))
-		atomic_inc(&tx_ring->num_txbuf);
+	ret = ath11k_dp_tx_buf_get_id(tx_ring, skb);
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
@@ -320,7 +372,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ath11k_dp_tx_idr_remove(tx_ring,
+	ath11k_dp_tx_buf_put_id(tx_ring,
 				FIELD_GET(DP_TX_DESC_ID_MSDU_ID, ti.desc_id));
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
@@ -400,7 +452,7 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	struct ath11k_skb_cb *skb_cb;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
+	msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -445,9 +497,11 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 		tx_ring = &ab->dp.tx_ring[i];
 
 		spin_lock_bh(&tx_ring->tx_idr_lock);
-		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
-			ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
-			__skb_queue_tail(&pending, msdu);
+		for (msdu_id = 0; tx_ring->bufs && msdu_id < DP_TX_IDR_SIZE - 1;
+		     msdu_id++) {
+			msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
+			if (msdu)
+				__skb_queue_tail(&pending, msdu);
 		}
 		spin_unlock_bh(&tx_ring->tx_idr_lock);
 	}
@@ -479,7 +533,7 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	u8 flags;
 
 	spin_lock(&tx_ring->tx_idr_lock);
-	msdu = ath11k_dp_tx_idr_remove(tx_ring, ts->msdu_id);
+	msdu = ath11k_dp_tx_buf_put_id(tx_ring, ts->msdu_id);
 	spin_unlock(&tx_ring->tx_idr_lock);
 
 	if (unlikely(!msdu)) {
@@ -943,7 +997,7 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 		}
 
 		spin_lock(&tx_ring->tx_idr_lock);
-		msdu = ath11k_dp_tx_idr_remove(tx_ring, msdu_id);
+		msdu = ath11k_dp_tx_buf_put_id(tx_ring, msdu_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "tx completion for unknown msdu_id %d\n",
 				    msdu_id);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 35ec4e45af36d..252e0222e7076 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,8 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
+int ath11k_dp_tx_bufs_init(struct dp_tx_ring *tx_ring);
+void ath11k_dp_tx_bufs_free(struct dp_tx_ring *tx_ring);
 int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 				    int budget);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index cfbd80edeee42..93d9cb9d7038b 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7364,15 +7364,20 @@ static int ath11k_mac_op_add_interface(struct ieee80211_hw *hw,
 	return ret;
 }
 
-static int ath11k_mac_vif_unref(int buf_id, void *skb, void *ctx)
+static void ath11k_mac_vif_unref(struct dp_tx_ring *tx_ring,
+				 struct ieee80211_vif *vif)
 {
-	struct ieee80211_vif *vif = ctx;
-	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
+	struct ath11k_skb_cb *skb_cb;
+	u32 id;
 
-	if (skb_cb->vif == vif)
-		skb_cb->vif = NULL;
+	for (id = 0; id < DP_TX_IDR_SIZE - 1; id++) {
+		if (!tx_ring->bufs[id])
+			continue;
 
-	return 0;
+		skb_cb = ATH11K_SKB_CB(tx_ring->bufs[id]);
+		if (skb_cb->vif == vif)
+			skb_cb->vif = NULL;
+	}
 }
 
 static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
@@ -7437,8 +7442,7 @@ static void ath11k_mac_op_remove_interface(struct ieee80211_hw *hw,
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		spin_lock_bh(&ab->dp.tx_ring[i].tx_idr_lock);
-		idr_for_each(&ab->dp.tx_ring[i].txbuf_idr,
-			     ath11k_mac_vif_unref, vif);
+		ath11k_mac_vif_unref(&ab->dp.tx_ring[i], vif);
 		spin_unlock_bh(&ab->dp.tx_ring[i].tx_idr_lock);
 	}
 
-- 
2.53.0

