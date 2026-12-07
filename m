Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612541;
	b=ha6Gx4jv8+eRvQDT/ghSxed0vOo9q1C2JElI194/P2FI0Z3iZtmdH2z2KSSU6MYV674K
	 w2wkrU/MdMyQi+VCYOqG8z/O2wt8HIozPct7+tIwktAHlhQKAeOshWwQ3regW4eAcUKKt
	 Pro4L8+Y3EWLkjeKL+ktbL40r1E6wcmyoKd3QIFThaXuncN5ASSe0XNzavlAJIFeaKFY8
	 Nrpy0zyrJA5LsWI1FTX7PKkO+Gh9iyrpalULfttHbV26G/KdaZDWf6juAhnY1PlVBOB4g
	 GrGlc8qruYB5rm7TB9TlnY7hcDfcHcUTbTQr3b7EUn61EeBUU2QOUdB3QZCIW8SQauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bTsPzpmNAfgP4wjyjLzVTmu6JDBa7y0GVHJ+CIBmZKw=;
	b=hVZcVhXDLVYM9XrJpoyszctjpC2UrJ1nSDYvEcMOV4EA+el1fR+KcePRka0Y0e9SFPRi
	 sixz3bqSWxrDWtho/y9tYMHTJa2K4Qu1bML7Ehjnr1cTwDDiDHTASan/NrkQvkXqzey7o
	 KQyNvnozlc2aOXH9Ij7R45t6o6Ypv7ZRhZkxltMfUhEtig1uKAj0+qqRMXMl5y8Qnmx6L
	 UW1UGfpJFtBbRN11pTm0T9aMl9iCQoIBepG4fIWrWwmkSAvo0FEuVtS7cBshTeNC6Df2F
	 aULM5x/sRbVh3BbxGcNxZezPSKoQPrjd/+LfzhiCuhOB8wYsMe6LPRlgeh+j+YW1s6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OIWslQ4y;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A64606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A64606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OIWslQ4y
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c54f99933e8so184591266b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612539; x=1797217339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bTsPzpmNAfgP4wjyjLzVTmu6JDBa7y0GVHJ+CIBmZKw=;
        b=OIWslQ4yL0TmNFjgVtmDAjTEktZMKlkBMYDWm+1faCddMqkEuEjM1OMbYITZWvhRv8
         Pkl4juozZij6oaemWkp24QD/8uU8ctZRBGawQS4iuMXoxe75taN13HydzB5h1nJQKnAj
         S5l2uSICm29YIhGpHC3UsQZ3tS2vVLpZMkVt3bJ/MGEgKGr/C4FMMbGnLoZ8ke68LsxR
         Hx3t5whvsH3VWo/mJPesLv7RCwr5kHqjexm16yK79QXTMXwwTnlxwTcKRpiB5+b7YvOO
         JARStVyJHYh6prxI8m8EZY8Pudrl0Ffz6W7/QgbiY6PLyAjuzjr+memVb+HG5JtmZl3I
         nxkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612539; x=1797217339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bTsPzpmNAfgP4wjyjLzVTmu6JDBa7y0GVHJ+CIBmZKw=;
        b=xJWItN2Gt0d+Iv6t3DjsN53r0Noh9CZl9SSCdO/L6XvdTvo3FMC/RTHMAmfU09Zp86
         J+LV9NXfGWMzXhCWchhkqrITt4IQT1Bgm/tNmiZkqPqKX+8w29AMQ/pBQOrzIoMGW5S0
         DNBtp5ZPVoPnZ7mu3vrtDCioSnpGruv81RN08US7lHqvxMiY080GJBcD6o2yxzaK8cen
         4LwksjVbXRanizoAiG4Ezv+60oA/FdxA8sj9iuzvGFKCwpLY9Sz/01EUsxiYvdg/1lUJ
         qCkD4vZmLhz9WvYckN9ZQqZQ0mj+1tq5vsseiDUMfl26xse6Am0UhKHnd41RiOwjHm7c
         zwbw==
X-Forwarded-Encrypted: i=1; AL+hErEabGaCKvvgv4RELcWLNrf0VSL4BXzyejxDwc7aVF8UbJtnUKMUxqkvV7lq8PGk9QOttiMT/BsXge0oGAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/75OpYdSO7ffTUcK2v3gTABgX7ccpbHK3sy6ipQP7aOsen9Jez
	ccqm4C/6UgGpbsUPU1sgWb+raHfIU+6e0wbPagWooSdW/JeOGLwoQe5A4jjr2ZK0eQ==
X-Gm-Gg: AZFdTZcTncGsqTdwGGvRvvP6p1PvmdHzK96SiLfl4tEQnJsrB6oRpY4LX1BY4Zc/w/O
	7sn6flLKeu7HF7XUEMHNQJCxewOYniJW78tcDObg0KhIsm2u2Rm2nKmcmmibpP1Zl3js6qqVhCc
	+yOoPvE986g5x5802Xxrab7Xr5Fvh4vCAiwB35VbSPw8x+pc6jdAvfcA3f+ANynHdIXo9w0OBW0
	edURsy6lknlV0r7PZFxwE9m2rRT8OPc8H5Scj5EbRd2Mey4h0rt68WkeQQjlCyd2xPfdLBwcjH/
	qThmKoZyezs2PWviFk6DTq577ehTYTjorURScbTLuPAeK4xwBNWC2sbF54jlV0+2SdRxLJGUAj7
	vWChXVBnJYBk8+MdW+hy5pvauuDWCpV9z8TXyjaCdWNHwX8NDMy5QjmI+XsSEBIz0FY5AUxu2MP
	8J0p1mSoa/bnD+8O7DnkdovnLqpWEPPaYo213yMQzf+cgEhrrE1E6VUKm4cW8+OkNuAkKvFKnSL
	xC8GEsNXtXTwGe53t3GJrhSPa8UIr9Up5SRB01vEhUWzdNRvGJKMuwTqCYnF6CielWhKRbjddeO
	trxpDKL3PRGo8nG+xE1axz4fWzKN106mCEyvUSlW3X9atC3dhSijekRxuf+R0/YJR/NMlCH2JS1
	nzrE5XmNK/E9g5wLMHYMCr44iIw9C4a4g0naIGGzaiyLCuSyFFmTjzHPhoSLoZ3VOw5HXkSz0dE
	QxJQhD4haSxq84mcCZxeyaqt09jU0TrqIoho0xdsrNtkQAFSE3xaLzHYJ64aWU3W1reKvBv4DSd
	rACfBZuYfHbHejq5hvTZAEVCKhLyCiyHpGxOQQXrGtNe2ecElyJgL/hU/vinC6koYF2wXaxLuAH
	xpc9oXMK67gGIj1Qva3w9ae+ukPmhMDX
X-Received: by 2002:a17:907:2d0e:b0:c55:5ddb:d245 with SMTP id a640c23a62f3a-c555ddbd540mr105234066b.39.1796612539457;
        Sun, 06 Dec 2026 19:02:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:18 -0800 (PST)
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
Subject: [PATCH ath-next v3 2/9] wifi: ath11k: fill the TCL ring once per dequeue run
Date: Mon,  7 Dec 2026 04:02:06 +0100
Message-ID: <20261207030213.849855-3-julius@bairaktaris.de>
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

Each frame a TXQ hands over took the TCL ring lock twice, read the
hardware tail pointer three times and wrote the head pointer once. Take
the ring once for the whole dequeue run instead: read the free count at
the start, queue the frames on that ring and write the head pointer after
the last one. ath11k_dp_tx() takes the ring the caller holds and does not
fall back to another ring while it is held.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

v2: no change.

 drivers/net/wireless/ath/ath11k/dp_tx.c | 37 ++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h |  2 +-
 drivers/net/wireless/ath/ath11k/mac.c   | 68 ++++++++++++++++---------
 3 files changed, 72 insertions(+), 35 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 96e6b9eb5b2d4..9e753a0f0f35b 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -108,8 +108,13 @@ bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring)
 	return atomic_read(&tx_ring->num_txbuf) < DP_TX_IDR_SIZE - 1;
 }
 
+/*
+ * A caller that passes @held_ring holds that TCL ring's lock with an access
+ * open, and ends the access itself once it has queued its last frame; the frame
+ * goes on that ring or not at all.
+ */
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
-		 struct ath11k_sta *arsta, struct sk_buff *skb)
+		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring)
 {
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_dp *dp = &ab->dp;
@@ -137,7 +142,10 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	pool_id = skb_get_queue_mapping(skb) & (ATH11K_HW_MAX_QUEUES - 1);
 
-	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb_get_queue_mapping(skb));
+	if (held_ring >= 0)
+		ring_selector = held_ring;
+	else
+		ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb_get_queue_mapping(skb));
 
 tcl_ring_sel:
 	tcl_ring_retry = false;
@@ -157,7 +165,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	spin_unlock_bh(&tx_ring->tx_idr_lock);
 
 	if (unlikely(ret < 0)) {
-		if (ring_map == (BIT(num_tx_rings) - 1) ||
+		if (held_ring >= 0 || ring_map == (BIT(num_tx_rings) - 1) ||
 		    !ab->hw_params.tcl_ring_retry) {
 			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 			return -ENOSPC;
@@ -256,11 +264,17 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &ab->hal.srng_list[hal_ring_id];
 
-	spin_lock_bh(&tcl_ring->lock);
-
-	ath11k_hal_srng_access_begin(ab, tcl_ring);
+	if (held_ring < 0) {
+		spin_lock_bh(&tcl_ring->lock);
+		ath11k_hal_srng_access_begin(ab, tcl_ring);
+	}
 
 	hal_tcl_desc = (void *)ath11k_hal_srng_src_get_next_entry(ab, tcl_ring);
+	if (unlikely(!hal_tcl_desc && held_ring >= 0)) {
+		ab->soc_stats.tx_err.desc_na[ti.ring_id]++;
+		ret = -ENOSPC;
+		goto fail_unmap_dma;
+	}
 	if (unlikely(!hal_tcl_desc)) {
 		/* NOTE: It is highly unlikely we'll be running out of tcl_ring
 		 * desc because the desc is directly enqueued onto hw queue.
@@ -287,11 +301,12 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
 					 sizeof(struct hal_tlv_hdr), &ti);
 
-	ath11k_hal_srng_access_end(ab, tcl_ring);
-
-	ath11k_dp_shadow_start_timer(ab, tcl_ring, &dp->tx_ring_timer[ti.ring_id]);
-
-	spin_unlock_bh(&tcl_ring->lock);
+	if (held_ring < 0) {
+		ath11k_hal_srng_access_end(ab, tcl_ring);
+		ath11k_dp_shadow_start_timer(ab, tcl_ring,
+					     &dp->tx_ring_timer[ti.ring_id]);
+		spin_unlock_bh(&tcl_ring->lock);
+	}
 
 	ath11k_dbg_dump(ab, ATH11K_DBG_DP_TX, NULL, "dp tx msdu: ",
 			skb->data, skb->len);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9d2cb2a2a1e16..35ec4e45af36d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -20,7 +20,7 @@ struct ath11k_dp_htt_wbm_tx_status {
 void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts);
 int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
-		 struct ath11k_sta *arsta, struct sk_buff *skb);
+		 struct ath11k_sta *arsta, struct sk_buff *skb, int held_ring);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
 int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 				    int budget);
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index e82efca9ac8d7..a908d6afaecc1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6521,7 +6521,7 @@ static int ath11k_mac_mgmt_tx(struct ath11k *ar, struct sk_buff *skb,
 
 static int ath11k_mac_tx(struct ieee80211_hw *hw,
 			 struct ieee80211_tx_control *control,
-			 struct sk_buff *skb)
+			 struct sk_buff *skb, int held_ring)
 {
 	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(skb);
 	struct ath11k *ar = hw->priv;
@@ -6562,7 +6562,7 @@ static int ath11k_mac_tx(struct ieee80211_hw *hw,
 		skb_cb->flags |= ATH11K_SKB_STA;
 	}
 
-	ret = ath11k_dp_tx(ar, arvif, arsta, skb);
+	ret = ath11k_dp_tx(ar, arvif, arsta, skb, held_ring);
 	if (unlikely(ret)) {
 		ath11k_warn(ar->ab, "failed to transmit frame %d\n", ret);
 		ath11k_dp_tx_drop(ar, control->sta, skb);
@@ -6575,7 +6575,7 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 			     struct ieee80211_tx_control *control,
 			     struct sk_buff *skb)
 {
-	ath11k_mac_tx(hw, control, skb);
+	ath11k_mac_tx(hw, control, skb, -1);
 }
 
 void ath11k_mac_drain_tx(struct ath11k *ar)
@@ -10121,7 +10121,7 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 	struct hal_srng *tcl_ring;
 	struct sk_buff *skb;
 	u32 ring_selector;
-	int num_free;
+	int num_free, avail;
 	int ret;
 	u8 ring_id;
 
@@ -10135,38 +10135,60 @@ static int ath11k_mac_tx_push_txq(struct ath11k *ar, struct ieee80211_txq *txq)
 	 * TCL ring or MSDU idr ends the whole round before a frame is taken
 	 * from the queue, and so does a frame the hardware refuses anyway,
 	 * as long as a frame in flight will restart it.
+	 *
+	 * The run holds the TCL ring for its whole length: the free count is
+	 * read once and the head pointer written once, after the last frame,
+	 * rather than per frame. The head pointer is a device register, which
+	 * is not written while the firmware restarts or when no frame was
+	 * added.
 	 */
-	while (1) {
+again:
+	if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags)))
+		return -ESHUTDOWN;
+
+	spin_lock_bh(&tx_ring->wake_tx_lock);
+	spin_lock_bh(&tcl_ring->lock);
+	ath11k_hal_srng_access_begin(ar->ab, tcl_ring);
+	num_free = ath11k_hal_srng_src_num_free(ar->ab, tcl_ring, false);
+	avail = num_free;
+
+	ret = 0;
+	while (num_free) {
 		if (unlikely(test_bit(ATH11K_FLAG_CRASH_FLUSH,
 				      &ar->ab->dev_flags)))
 			break;
 
-		spin_lock_bh(&tx_ring->wake_tx_lock);
-
-		spin_lock_bh(&tcl_ring->lock);
-		num_free = ath11k_hal_srng_src_num_free(ar->ab, tcl_ring, true);
-		spin_unlock_bh(&tcl_ring->lock);
-
-		if (num_free == 0 || !ath11k_dp_tx_idr_has_room(tx_ring)) {
-			spin_unlock_bh(&tx_ring->wake_tx_lock);
-			if (ath11k_mac_mark_txq_starved(ar, txq->ac))
-				return -ENOSPC;
-			continue;
+		if (!ath11k_dp_tx_idr_has_room(tx_ring)) {
+			ret = -ENOSPC;
+			break;
 		}
 
 		skb = ieee80211_tx_dequeue(hw, txq);
-		if (!skb) {
-			spin_unlock_bh(&tx_ring->wake_tx_lock);
+		if (!skb)
 			break;
-		}
 
-		ret = ath11k_mac_tx(hw, &control, skb);
+		ret = ath11k_mac_tx(hw, &control, skb, ring_id);
+		if (unlikely(ret == -ENOSPC || ret == -ENOMEM))
+			break;
+		ret = 0;
+		num_free--;
+	}
 
-		spin_unlock_bh(&tx_ring->wake_tx_lock);
+	if (num_free != avail &&
+	    likely(!test_bit(ATH11K_FLAG_CRASH_FLUSH, &ar->ab->dev_flags))) {
+		ath11k_hal_srng_access_end(ar->ab, tcl_ring);
+		ath11k_dp_shadow_start_timer(ar->ab, tcl_ring,
+					     &ar->ab->dp.tx_ring_timer[ring_id]);
+	}
+	spin_unlock_bh(&tcl_ring->lock);
+	spin_unlock_bh(&tx_ring->wake_tx_lock);
 
-		if (unlikely(ret == -ENOSPC || ret == -ENOMEM) &&
-		    ath11k_mac_mark_txq_starved(ar, txq->ac))
+	if (!num_free)
+		ret = -ENOSPC;
+	if (unlikely(ret == -ENOSPC || ret == -ENOMEM)) {
+		if (ath11k_mac_mark_txq_starved(ar, txq->ac))
 			return ret;
+		goto again;
 	}
 
 	return 0;
-- 
2.53.0

