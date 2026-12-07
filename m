Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628479;
	b=Csx9FMEYIKQTV/wMVpIaj/T/VjyAP25mL5suxcQFVj+rA0YQeau+IkBMEponHVEv8VmM
	 ZxIB9FAP8UNwKuE0ucZnuwJipkcUoFPMvFdmGF62PqRfiLhMaidLeS6r9rLo8GdS0haLK
	 5enR87VK4/XFkeeg+BNdAMM6YWBXIfayh+J6/8XHTSehOQe7Jmv9AwfhJHuX1hYPG8Cff
	 v+FI48W1jg6ntmAnQmKz4Xz2ygZrR1Hq2Nv1HCHC1LSiauPZu0VgdmwvWe58Q4lPB1KPO
	 n3lOsArWZu6Lo67XWiOzeptGq7aeKFRi1DvAYaOkAtvmObOFiTesbsg+2rxDJLq2ryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=;
	b=15bUhGeKPj8np9m4ww+HT4xBNdgKfwHm6iqTfZ61PLqVeerItV7APHl3zXwu0HqG9EOj
	 2Rmy/iUf2Y6u6/mW41PNTUD5g15+EmSW6VuY9QO7iRNR4AtmGa8cKjnPErVe4WaIKzH27
	 xoDYGl0Q1QyfX99nPiPFhqW7w60nQyvVlhGFLvSfaZMChQ5ej8MtU0sMjzYcFjMCZUBaN
	 E6JGN7ZTOejCylehW/dviYVkjI92bQSiQF2fFYpH+kPKyXkbUTJJi0gwXtDJ30U3MvLq5
	 O1bqzv53KTA5g5AQNnUwqwfGk8JmVmqy92tH/5MUIhXFuXLnkMi+/ZCNSqGFX1+7AmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="yiN/TwcN";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6740C606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6740C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yiN/TwcN
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5545be03dcso157396266b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628478; x=1797233278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=;
        b=yiN/TwcNC2o0SEc59UDA+NCL4F0LpAVlkERyJhOwdK9qs5953+I7kba+f7ck9oVV9y
         oSHDOlKso8Kr0pIvFajUxn0D/aR4yGevOw/igPDEY1gmsv2wX4pbp+Owo+tXE1L8Grzj
         CfZ4WZQkcr4y6YKlCiawck8HZP+wIA4cWBT3MNi7LJpXW6bSpepSdCwn+2tGprnxgZs5
         hUdian8ASr0ymCisuBbhOH4c/LJH9V6cg79vwIjL8hButNmo4Qg5wcbyvBv8zudjq0mY
         Q3Mj+owDqQnkkrQHGlTWmWWu0IhtKpFBsnrMdkW2uNZt47TSezokQquQXO6boS+WLfK/
         7yrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628478; x=1797233278;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=32Kq38h8NQiKRNcU2Oobug3JNhDlYIxWatAplXPU1Iw=;
        b=cKNOn1DOD7CZ14R2wOts5xDxkdzPBuFDTCR7LJgj6iqg2ClKsrPnCeKf6dBaH2UyU6
         FgDADjI3jL/84Ys7UEbjpbqWPboEcbD9yTykk8WwwTcpakhCAkRcP1QVoXCwxdutpk2k
         eXBlsSqNzDOKfAQnyUFnEAVy3OrIiJ3U6bvWbAHBAT05US7mFY37tID2gtyaLrTRnuV+
         8KQOFSLIQIa4E5JzhRe76Chm8hWMHqEwVxyjz2Erw4YKfK47czY0u3EE3oZdy8aetXeW
         J3jkTjsvihg2SAIGS8TFsPKzdnseqAUSWUV5tPICLjVgOdvWRgpmFkLGt2JywyvITMCN
         blAQ==
X-Forwarded-Encrypted: i=1; AL+hErE/wBqXF/Nvftyuqfnukd7EfSW3RFW/qBYTHxo+I7CBhqJQ5PCu6x48PWnrKsuokK0F75wvW2rTLLVPUR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z7/LyGn/78mhnhPqY1lKhv0gRQbeAdwwJpa5BkWI2Wwl3LE9W
	myOqehh9FJGpls5956HUUFBOcqC/f2nOQwiPYiKGzsVGzo7/8l0KQDqHPfP8v4+XNw==
X-Gm-Gg: AZFdTZcyEYQXS1/O53OJAdDi/vQZqqlr81wMUqhExySVB7eK0xf5MZUpCSQ+xAyi+J7
	4q99Vd+g3CvHFjn6B6RiZa1vwo09n/X4A+q2/tuhQSShV8oHJA7rBxA37JgiQYN6SOAUj1PriNv
	bOgHJq5AE3Rg7VNoEh7IeDGAMCymgRn0iJoSIgME4hPMaQ0Kc+m38aUYF+idQPXX9YYYuEFCUM8
	NbYBBr6LCtmWAqZQmyQ05Ve9dSlt2Eflw0b7X5pr2gKRTxljuMVsWJcmKSbVvHb14lpdLnJy0N1
	bbg357xeHnMOAAeVb1pxN4sJ/k5ugJGxcCCHeoVgHLg5JgtsjbglcAT+M6p8ce8bMd5G+uc8psK
	T8lbRdywubWVNVlW+b549AWHY7Lw96xPe/JAy2XgTB7rMPTs/GU7TtNNTafDicKNeflc1WGJCLg
	b6ZV5lzzE25ZPvY94fjO4ZYajgEF8J2DTconrmK9JDUoZWmfJAhGuw115oQqJwu9qmbJVE/efJV
	5NlrHBe5J/XF3b8249Dt42Zja63PUyPUgcBL8tCUtP92O0/GmU1QnoYJ5VTCB76BElRKEWayP13
	c7vtxPRCi2LdCRc6MMRPrYFhz1SbQLdyr1T//ZsMyYN/gbchJlTqX6FscG3mU1FQqfoQriiC70A
	o9qdzeBINWmjZ9KtdmxRK9W/hSimAH10nSngqrWoDgt5AGrq3r9zfxkCeZ3LVfONY912DFTdG2O
	MDnaAwHTKzf8mina71ZrZQR5IDTFkQwN5ROG8uB6izfqQ0Jo7f3mTh7oHYC2VBPLcAL7aldvv+f
	W4jBlaLFCW7YqusP2zQWx0fOHv2ABTjW3STQbM8vAXVQHbeGxQ4FlO/ZgMyEsr1TOS8rtCum7i9
	1sW+QI/b/udg+mY4x/FITHAMd18TS/JDBlBst3saOYA=
X-Received: by 2002:a17:907:9348:b0:c46:cf73:bdf9 with SMTP id a640c23a62f3a-c526220a2f7mr586901466b.21.1796628477862;
        Sun, 06 Dec 2026 23:27:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:57 -0800 (PST)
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
Subject: [PATCH ath-next v2 02/10] wifi: ath11k: replace the RX buffer IDR with a table
Date: Mon,  7 Dec 2026 08:27:43 +0100
Message-ID: <20261207072751.1536114-3-julius@bairaktaris.de>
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

Every RX buffer gets an id from its ring's IDR when it is posted and
gives it back when it is reaped, so each received frame costs an
idr_alloc() and an idr_remove(), each a radix tree walk with node
allocation and freeing under the ring lock.

The ids a ring hands out are bounded by its size, so keep them in a table
indexed by id, with a stack of the free ones. Posting a buffer pops an id
and reaping it pushes the id back, both in constant time under the same
lock, and a lookup is an array index.

The table holds twice the ring size: a ring never has more buffers posted
than entries, plus the defragmented frames reinjected into the refill
ring. Id 0 stays unused, because the refill path treats it as invalid.
An id outside the table, or one the table does not hold, finds no buffer,
as an id unknown to the IDR did.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased, no change.

 drivers/net/wireless/ath/ath11k/dp.c    |   9 +-
 drivers/net/wireless/ath/ath11k/dp.h    |  10 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c | 214 ++++++++++++++++--------
 3 files changed, 155 insertions(+), 78 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index be65d73b904b6..e29a49df2a424 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -897,16 +897,13 @@ void ath11k_dp_pdev_pre_alloc(struct ath11k_base *ab)
 		ar = ab->pdevs[i].ar;
 		dp = &ar->dp;
 		dp->mac_id = i;
-		idr_init(&dp->rx_refill_buf_ring.bufs_idr);
-		spin_lock_init(&dp->rx_refill_buf_ring.idr_lock);
+		spin_lock_init(&dp->rx_refill_buf_ring.bufs_lock);
 		atomic_set(&dp->num_tx_pending, 0);
 		init_waitqueue_head(&dp->tx_empty_waitq);
 		for (j = 0; j < ab->hw_params.num_rxdma_per_pdev; j++) {
-			idr_init(&dp->rx_mon_status_refill_ring[j].bufs_idr);
-			spin_lock_init(&dp->rx_mon_status_refill_ring[j].idr_lock);
+			spin_lock_init(&dp->rx_mon_status_refill_ring[j].bufs_lock);
 		}
-		idr_init(&dp->rxdma_mon_buf_ring.bufs_idr);
-		spin_lock_init(&dp->rxdma_mon_buf_ring.idr_lock);
+		spin_lock_init(&dp->rxdma_mon_buf_ring.bufs_lock);
 	}
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 357185e45ae66..e6e05eb256923 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -73,9 +73,13 @@ struct dp_srng {
 struct dp_rxdma_ring {
 	struct dp_srng refill_buf_ring;
 	struct page_pool *page_pool;
-	struct idr bufs_idr;
-	/* Protects bufs_idr */
-	spinlock_t idr_lock;
+	/* Buffers by the id their descriptor carries, and the ids not in use */
+	struct sk_buff **bufs;
+	u32 *free_ids;
+	u32 num_free;
+	u32 num_ids;
+	/* Protects bufs and free_ids */
+	spinlock_t bufs_lock;
 	int bufs_max;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 2ee062188294f..cf564502f7d32 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -341,6 +341,68 @@ static int ath11k_dp_purge_mon_ring(struct ath11k_base *ab)
 	return -ETIMEDOUT;
 }
 
+/*
+ * The ids a ring hands out, as a table indexed by id with a stack of the
+ * free ones: the descriptor cookie names the buffer directly. Id 0 is never
+ * handed out, because the refill path treats it as invalid. Callers of the
+ * id helpers hold bufs_lock.
+ */
+static int ath11k_dp_rx_bufs_init(struct dp_rxdma_ring *rx_ring)
+{
+	u32 num = rx_ring->bufs_max * 2 + 1;
+	u32 id;
+
+	rx_ring->bufs = kvcalloc(num, sizeof(*rx_ring->bufs), GFP_KERNEL);
+	rx_ring->free_ids = kvcalloc(num, sizeof(*rx_ring->free_ids),
+				     GFP_KERNEL);
+	if (!rx_ring->bufs || !rx_ring->free_ids) {
+		kvfree(rx_ring->bufs);
+		kvfree(rx_ring->free_ids);
+		rx_ring->bufs = NULL;
+		rx_ring->free_ids = NULL;
+		return -ENOMEM;
+	}
+
+	rx_ring->num_ids = num;
+	rx_ring->num_free = 0;
+	for (id = num; id-- > 1;)
+		rx_ring->free_ids[rx_ring->num_free++] = id;
+
+	return 0;
+}
+
+static int ath11k_dp_rx_buf_get_id(struct dp_rxdma_ring *rx_ring,
+				   struct sk_buff *skb)
+{
+	u32 id;
+
+	if (unlikely(!rx_ring->num_free))
+		return -ENOSPC;
+
+	id = rx_ring->free_ids[--rx_ring->num_free];
+	rx_ring->bufs[id] = skb;
+
+	return id;
+}
+
+static struct sk_buff *ath11k_dp_rx_buf_lookup(struct dp_rxdma_ring *rx_ring,
+					       u32 id)
+{
+	if (unlikely(id >= rx_ring->num_ids))
+		return NULL;
+
+	return rx_ring->bufs[id];
+}
+
+static void ath11k_dp_rx_buf_put_id(struct dp_rxdma_ring *rx_ring, u32 id)
+{
+	if (unlikely(id >= rx_ring->num_ids || !rx_ring->bufs[id]))
+		return;
+
+	rx_ring->bufs[id] = NULL;
+	rx_ring->free_ids[rx_ring->num_free++] = id;
+}
+
 static bool ath11k_dp_rx_buf_is_pp(struct sk_buff *skb)
 {
 	return skb->pp_recycle && skb->head_frag;
@@ -436,10 +498,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 				goto fail_free_skb;
 		}
 
-		spin_lock_bh(&rx_ring->idr_lock);
-		buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 1,
-				   (rx_ring->bufs_max * 3) + 1, GFP_ATOMIC);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 		if (buf_id <= 0)
 			goto fail_dma_unmap;
 
@@ -464,9 +525,9 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_idr_remove:
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 fail_dma_unmap:
 	if (!rx_ring->page_pool)
 		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
@@ -507,9 +568,13 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 	struct sk_buff *skb;
 	int buf_id;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_for_each_entry(&rx_ring->bufs_idr, skb, buf_id) {
-		idr_remove(&rx_ring->bufs_idr, buf_id);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	for (buf_id = 0; buf_id < rx_ring->num_ids; buf_id++) {
+		skb = rx_ring->bufs[buf_id];
+		if (!skb)
+			continue;
+
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
@@ -517,8 +582,13 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		dev_kfree_skb_any(skb);
 	}
 
-	idr_destroy(&rx_ring->bufs_idr);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	kvfree(rx_ring->bufs);
+	kvfree(rx_ring->free_ids);
+	rx_ring->bufs = NULL;
+	rx_ring->free_ids = NULL;
+	rx_ring->num_ids = 0;
+	rx_ring->num_free = 0;
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	if (rx_ring->page_pool) {
 		page_pool_destroy(rx_ring->page_pool);
@@ -578,6 +648,14 @@ static int ath11k_dp_rxdma_ring_buf_setup(struct ath11k *ar,
 	}
 
 	rx_ring->bufs_max = num_entries;
+	if (ath11k_dp_rx_bufs_init(rx_ring)) {
+		if (rx_ring->page_pool) {
+			page_pool_destroy(rx_ring->page_pool);
+			rx_ring->page_pool = NULL;
+		}
+		return -ENOMEM;
+	}
+
 	ath11k_dp_rxbufs_replenish(ar->ab, dp->mac_id, rx_ring, num_entries,
 				   ar->ab->hw_params.hal_params->rx_buf_rbm);
 	return 0;
@@ -2928,17 +3006,17 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
-		spin_lock_bh(&rx_ring->idr_lock);
-		msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (unlikely(!msdu)) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d\n",
 				    buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			continue;
 		}
 
-		idr_remove(&rx_ring->bufs_idr, buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
@@ -3116,10 +3194,9 @@ static struct sk_buff *ath11k_dp_rx_alloc_mon_status_buf(struct ath11k_base *ab,
 	if (unlikely(dma_mapping_error(ab->dev, paddr)))
 		goto fail_free_skb;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	*buf_id = idr_alloc(&rx_ring->bufs_idr, skb, 0,
-			    rx_ring->bufs_max, GFP_ATOMIC);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	*buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 	if (*buf_id < 0)
 		goto fail_dma_unmap;
 
@@ -3188,9 +3265,9 @@ int ath11k_dp_rx_mon_status_bufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 
 fail_desc_get:
-	spin_lock_bh(&rx_ring->idr_lock);
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 	dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
 			 DMA_FROM_DEVICE);
 	dev_kfree_skb_any(skb);
@@ -3258,9 +3335,9 @@ ath11k_dp_rx_mon_buf_done(struct ath11k_base *ab, struct hal_srng *srng,
 
 	buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	skb = idr_find(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	if (!skb)
 		return DP_MON_STATUS_NO_DMA;
@@ -3322,9 +3399,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 		if (paddr) {
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID, cookie);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			skb = idr_find(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			if (!skb) {
 				ath11k_warn(ab, "rx monitor status with invalid buf_id %d\n",
@@ -3366,9 +3443,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				if (reap_status == DP_MON_STATUS_NO_DMA)
 					continue;
 
-				spin_lock_bh(&rx_ring->idr_lock);
-				idr_remove(&rx_ring->bufs_idr, buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_lock_bh(&rx_ring->bufs_lock);
+				ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 
 				ath11k_dp_rx_unmap_buf(ab, skb);
 
@@ -3377,9 +3454,9 @@ static int ath11k_dp_rx_reap_mon_status_ring(struct ath11k_base *ab, int mac_id,
 				goto move_next;
 			}
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			if (ab->hw_params.full_monitor_mode) {
 				ath11k_dp_rx_mon_update_status_buf_state(pmon, tlv);
 				if (paddr == pmon->mon_status_paddr)
@@ -3691,10 +3768,9 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 			return -ENOMEM;
 	}
 
-	spin_lock_bh(&rx_refill_ring->idr_lock);
-	buf_id = idr_alloc(&rx_refill_ring->bufs_idr, defrag_skb, 0,
-			   rx_refill_ring->bufs_max * 3, GFP_ATOMIC);
-	spin_unlock_bh(&rx_refill_ring->idr_lock);
+	spin_lock_bh(&rx_refill_ring->bufs_lock);
+	buf_id = ath11k_dp_rx_buf_get_id(rx_refill_ring, defrag_skb);
+	spin_unlock_bh(&rx_refill_ring->bufs_lock);
 	if (buf_id < 0) {
 		ret = -ENOMEM;
 		goto err_unmap_dma;
@@ -3748,9 +3824,9 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	return 0;
 
 err_free_idr:
-	spin_lock_bh(&rx_refill_ring->idr_lock);
-	idr_remove(&rx_refill_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_refill_ring->idr_lock);
+	spin_lock_bh(&rx_refill_ring->bufs_lock);
+	ath11k_dp_rx_buf_put_id(rx_refill_ring, buf_id);
+	spin_unlock_bh(&rx_refill_ring->bufs_lock);
 err_unmap_dma:
 	if (!ath11k_dp_rx_buf_is_pp(defrag_skb))
 		dma_unmap_single(ab->dev, paddr,
@@ -3981,17 +4057,17 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	u16 msdu_len;
 	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 
-	spin_lock_bh(&rx_ring->idr_lock);
-	msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+	spin_lock_bh(&rx_ring->bufs_lock);
+	msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 	if (!msdu) {
 		ath11k_warn(ar->ab, "rx err buf with invalid buf_id %d\n",
 			    buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 		return -EINVAL;
 	}
 
-	idr_remove(&rx_ring->bufs_idr, buf_id);
-	spin_unlock_bh(&rx_ring->idr_lock);
+	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+	spin_unlock_bh(&rx_ring->bufs_lock);
 
 	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
@@ -4427,17 +4503,17 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		ar = ab->pdevs[mac_id].ar;
 		rx_ring = &ar->dp.rx_refill_buf_ring;
 
-		spin_lock_bh(&rx_ring->idr_lock);
-		msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+		spin_lock_bh(&rx_ring->bufs_lock);
+		msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 		if (!msdu) {
 			ath11k_warn(ab, "frame rx with invalid buf_id %d pdev %d\n",
 				    buf_id, mac_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			continue;
 		}
 
-		idr_remove(&rx_ring->bufs_idr, buf_id);
-		spin_unlock_bh(&rx_ring->idr_lock);
+		ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+		spin_unlock_bh(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
 		ath11k_dp_rx_unmap_buf(ab, msdu);
@@ -4551,17 +4627,17 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_cookies[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			skb = idr_find(&rx_ring->bufs_idr, buf_id);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			skb = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 			if (!skb) {
 				ath11k_warn(ab, "rxdma error with invalid buf_id %d\n",
 					    buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 				continue;
 			}
 
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
@@ -5024,9 +5100,9 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_list.sw_cookie[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			msdu = idr_find(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 			if (!msdu) {
 				ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 					   "msdu_pop: invalid buf_id %d\n", buf_id);
@@ -5093,9 +5169,9 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 next_msdu:
 			pmon->mon_last_buf_cookie = msdu_list.sw_cookie[i];
 			rx_bufs_used++;
-			spin_lock_bh(&rx_ring->idr_lock);
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 		}
 
 		ath11k_hal_rx_buf_addr_info_set(rx_link_buf_info, paddr, sw_cookie, rbm);
@@ -5649,17 +5725,17 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 			buf_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_BUF_ID,
 					   msdu_list.sw_cookie[i]);
 
-			spin_lock_bh(&rx_ring->idr_lock);
-			msdu = idr_find(&rx_ring->bufs_idr, buf_id);
+			spin_lock_bh(&rx_ring->bufs_lock);
+			msdu = ath11k_dp_rx_buf_lookup(rx_ring, buf_id);
 			if (!msdu) {
 				ath11k_dbg(ar->ab, ATH11K_DBG_DATA,
 					   "full mon msdu_pop: invalid buf_id %d\n",
 					    buf_id);
-				spin_unlock_bh(&rx_ring->idr_lock);
+				spin_unlock_bh(&rx_ring->bufs_lock);
 				goto next_msdu;
 			}
-			idr_remove(&rx_ring->bufs_idr, buf_id);
-			spin_unlock_bh(&rx_ring->idr_lock);
+			ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
+			spin_unlock_bh(&rx_ring->bufs_lock);
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-- 
2.53.0

