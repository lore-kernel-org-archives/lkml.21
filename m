Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912239;
	b=rLgELDhpj7Zp9W/98y2bYgsgLzwWs7enXOwibj3gHZQPHfok92vZwqxpfMxDVW2ljAAH
	 mgWDFaP9Xau3ZzoPx5w5Oa3tn7JkN5952Xlvz86u23gVwSRthAltWr2Js64+YtEBircDG
	 fKc24boCNhUhVTCYMY+lj/XtNPG0AVWVp8nsWdtDyXCRP5AZ1IQx/tFeaJXz61SE8WoTK
	 wG/aWEUdcg/HQjCN3t9X2Q4HrWQbEfs9FFBrJmt57af6rNPAksUqFfmQ0POCAYHyqpsZr
	 cDvqlBFwkmmZehyEYT5af/p9FT4Vp+a/DUgZVD5cmVrIxdH/o+kA3QCdhekmlid34bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HM4+IdgylCcjlLdGiTGqDppmFXVttAXAsiFgmT8NYy4=;
	b=HAj6G07iTPx6msOtF4WOUT+FGJWeqaK86NdW2mRigbk0mBReHceFk96gOjlOuDjzDs2B
	 N2CXL3q9+v4bEIbfip6s8RLymMpHHrhbzuaYefARTRdFB3G8ls3imT/uNGB/7I0oTKV0+
	 JL+8LjDle9U/SRSJmOlVPm2qaR8/d96HfMqRa2Qe38SAXK453+X5iY+89PyTEu6O0LS67
	 VxoemkpJRDA//VMJBqAwvQQ7axGtNODKdmNJ+gr+7Sw8hZ/JcgOlmwwyPrZwVlHNm4rbp
	 Z0/3ZvHZRhy2uJv2e+Osvb+WHQ85FLtWPFP0bbd5qxUJFz82m3isdEkeD2ffEP9cqPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F5c9m3qd;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DA41606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DA41606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=F5c9m3qd
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7481111a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912238; x=1796517038; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HM4+IdgylCcjlLdGiTGqDppmFXVttAXAsiFgmT8NYy4=;
        b=F5c9m3qdhKDVWB6tEWcxLyb3cz5lJgxRRBxCEBIpv2LNVNmDIUqfJBPmRdm2U0sRa0
         jJDJGM0yt81rxIoWds8vsw7qmF17QBntfNDtl21fqOuoO5v78hToYlQgQ7kBnlO3R4G1
         hkciRnoyxO1kAGART1tm9dcOz2S4+yuFSzCTeoTf/SRxlfZWKq3A942q8SRGrvnAfonz
         9+QvYyMqBTxb5PdWLoh3SF79qQd/xfa6R8a2fmrKzl970h2cIc5lwGUBt6daUPBPEVi/
         iKVSDTdmiOCj2rW0CSjYaJaqwDS7Vp7woLQat5X0ssV8IyEuGUfALvKWeClih+HyPUJ9
         uscQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912238; x=1796517038;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HM4+IdgylCcjlLdGiTGqDppmFXVttAXAsiFgmT8NYy4=;
        b=DsQN9FsdnOQnDwjKJ3q6BBtLFx2/giEwiDZiHZ3oHOHGFSYQm9iQvSjXsxx7pKBM4v
         bpbN6SS7Vna6QgRtTyfPgw1QNuBcQklR5f5uYs/QZ1t4obUawwEESOE2DqZyLgyZQonv
         TndcF9yHWUlJzth4qS9jPTUlxjlpYn9jVY/YuoMsAADtKL+iwHgaN0VVH7yRvuZWBonc
         vG8gzvYvxDQ/9vMDtx3R6xETyaoLrWoDMF9NWYk7P5/P0l0iaIcZJUa39DwiQZfJoB7f
         I92auPcho/2GudYsXaHriK0IrkSonPrBjbcubSqtxZOPFIwBwMpNnzRQ5mG755xmWBMa
         G0RQ==
X-Forwarded-Encrypted: i=1; AL+hErG9YV658dNQv73Frg7uiZ96cmPWftYfRI4xKEuI6s19HSG0YvPQZHjFTv6/Woya9aXxnAdzZunbuhxbta4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jnArn28gpqvXDfe7GhNAuNQ7QsIAChTCWFCo6Ghc6NpePrT7c
	rAAcduQM+ndP29nkixixSpOP/PoJnYdyl7SxEkFyjKoKmNSU5Jaq8kXmIsWT7xzVhw==
X-Gm-Gg: AZFdTZcbtb5SdJReWotbe97IJf17Wr4zpm2BpUJW1zwHoTtxRLqju7VvsVe+BXlu6q8
	vutWA15vK3XGaCgUfFQ+4PFJhnMhy2ikzvTXD0Csaco4jQVB0Gk/jX7VORfheGPPaudbfQbgqa2
	RW2g0e2/7octBpMufKph094BUTvg2wEWIPbnpzCUKo2rNtymBvczB0sCz0v9fa49mu7Rf6HyXyJ
	xfkDWBaovKy1I2Kek4+8HtuNdvt/tOmXw9JXNouDGkWk63A891Vjv4dUmmJdKinmd0UK+11AbaU
	BAH6nEDPHPKxKXVyzroNkm3cZcYATfEEaHgUPJUnY26XiHibqD6QlruHdIEsYZVV/XzK5k+GmQ9
	GDXJxzy25+nbV8l/wJNY8nJDcgsog310UUIZEqNfSPxZPGsTAMUgHcRiZcABRI0z6iv8k28sbsY
	qxGw+oqvI63jmEFM5qHaWo/l/5YqqNz3drbJURtr7IrCaaAhmEqV6NZqzLha5yLly2mGSDzgDUk
	USKoGjvbD95+wzGaZqelulNF19sb9Z7MdejwtzusOx+8jveSyc6/JRWfRy8JouWBkXLXCD2r7z2
	Oc4eJvckVkhLAPofyTcduMW4YBhBTXDKzxqBnJQy40wOQg/+15a1dCeJcLihBwdMTSJVTsSxzsH
	yYWcBoL8wWtSeXuPnpV/fzcDx3z9byh+xtaXEeRfZike8DTiiIx6obSizMYwAGsx9ucVjA9xXNC
	5mqGWB4j+SDZynerfUTo4plTqvOAoJ4fuMStwDWTAaKtwkTWpODOs/XdKUabmdcJKO9h4qk8CVi
	DV9ZEyG1hzbuOjNs+25sWoiMUCSXOHrOh8Rj4sRb3qQcxrmR/mubmKurv7zBN/ZgrjDuDqdWZFR
	pebWl19mPrsr
X-Received: by 2002:a05:6402:2812:b0:6ba:9d0c:cc6a with SMTP id 4fb4d7f45d1cf-6ba9d0cce2amr14916035a12.30.1795912237763;
        Sat, 28 Nov 2026 16:30:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:36 -0800 (PST)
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
Subject: [PATCH ath-next v2 2/9] wifi: ath11k: fill the TCL ring once per dequeue run
Date: Sun, 29 Nov 2026 01:30:28 +0100
Message-ID: <20261129003035.214349-3-julius@bairaktaris.de>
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

Each frame a TXQ hands over took the TCL ring lock twice, read the
hardware tail pointer three times and wrote the head pointer once. Take
the ring once for the whole dequeue run instead: read the free count at
the start, queue the frames on that ring and write the head pointer after
the last one. ath11k_dp_tx() takes the ring the caller holds and does not
fall back to another ring while it is held.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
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

