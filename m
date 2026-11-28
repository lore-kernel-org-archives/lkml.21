Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909243;
	b=tZIgpwOTrlj5pg3bDRRuSsdESk8Yn5aSV7KITcMsV4yGOzrMIfx5pW1W/UsQ5UpUKuOS
	 /ui6Ah+pKusxHurP/rrOyDjlp/FsCKCKl8jfHeUo8rfGSpnCUTnLCMeJH7mJf0wNlcfJx
	 xnbW7yN4f9k6UaO85g4VPaEfvGmCIA8lbfstgh/XNdoIrp9II0EV3ZWKRENqV8n1FGFiu
	 Zht4eOTe3z3xVYcm5/EgvTC6+fe8NHVJ7Gc/+MPn8vRvdGiyjqZ9IfOpq+F0wj0xOUNc3
	 uPCQZ4kAuatIoRBmUaIsRBIAWbUXQZhCX+DJAfdwg33Td4FrrWfOH7SmrCF82SPSO1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=;
	b=11q8ZEhHpCNnSZXJdBLEihv365afHFbW9eesO+zV8sefVd/xJEayaKDn6zgL1aZYX2vG
	 8tCMjFVh7hQMCgXNOxPR9a8VHHTaVn+eGEh/hmCoUwCsn5+yLhOt/m3XpggoxZsmOhiiI
	 cewOdQuNh21oh14LVvQOTFbZ72zfY9jiq8pl6nQyZ0Fdu5FHVtxBFrZv+6QekZEO/ASVH
	 VMS1LN7Wwf6RMrcP6eVTJ+hHSllpxzmTMsgT3OqkJrjh+BUPt6p11YRM2NCZCKnSXbEne
	 eiN70x26sYKF9/gS+J9GNA0ZIsJ+KOL2Rd4EPM6KVuVgg9KEZPyNXcyil49OE14RUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XkRB9Frh;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16295606A69E
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16295606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XkRB9Frh
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so13952179a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909241; x=1796514041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=;
        b=XkRB9FrhGwz4k3MbKJQ+wpP9fihLc/EV4YGKMi3PtE5oWckAJaIUFaf+G/L7CkAFLl
         QQU4Q5NicSj2iujc3P8+Zm/GgEVLkxLC4n28n6xZfKkSkVr+14rIgFN0JjVYkO+5q9Vy
         DL3ga3jSGXZjuYOjenKt0B/3OMLr+iEimDF74fgOZLGpWcE3ndGS3LrYgVuhOZVFqfJ7
         FB1egizy+q7LfOHe+oYwFTNYOQCzPvzIKLzzAoWfh3Y390+FdSCLtWuUC2SXNRhMOMcI
         vc784TA/PWXsemTM1as9nkanFAnWUubaQ4LHpC/EnJwZDolr7CPqyeruqoiiRxYox1bs
         PsOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909241; x=1796514041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHrhLYVVVzSdzjn/EHynyR072Ur9UYQhAQAFbdcbGBk=;
        b=OERmUgEMirixehhLOe/fF1BDfNwE0fa6+8zbVEPC+D07ecT5Zz3NAVqSBbKpa7fiDk
         SHBdazg/e8fVYHLCcb/pfutEoXCW5UIXfN5fjb0dBXMnOtpfNQIav68vh0EXAkP2UP7g
         C4fPEwLxRTR4+2/LN3i5NdIpGVeWScElfV1OoRX4mWtPfP5OEnjDW0MZ0kUankTxdanR
         o9v/5IYa5UAmyUNrnulvmQaGMzkDAhglBzg38+m9A50EjZww7+dQIh1jn0GXanLiiYGk
         R/YvYVy5dbTCLvGzLeRalW6df3qErh5xqwYrKw7yZphJpog2zjUkFwf/5mvhLo6VPEEt
         KmTA==
X-Forwarded-Encrypted: i=1; AL+hErECr8WX0AuqX9PWneseon+B9Vxju2oKEus+6IN+9PP9Ig4ofDriZFet+o5AYqjMinVdwFEmb0vOoaV3Xeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1Q293XM4MVzaRM7TzZV4KXYIi3WNPBXATUM22QFwd4qRNe/MA
	wV4LTnAnKNBI++oPMFoCdtqEm2YxqEjJKq/XwHQHyQwrKXCnFMcoSPhgjB27PE2m2g==
X-Gm-Gg: AZFdTZdOC8U9+AsfnqaAtZVjL6MAX984M0B1y6mUtE0DMUiymLOutCMwTuDhpPFkOPV
	rn/MhSQs0c+khZcNFb4qGPYKaKyfB6ls7utOK1mIzKwz+H5+QUEhQ14Ik/JXebRaDdcmIALYXq9
	h9Bw7ftq5SNmw4G9LbOhrTYdU4mvpLWoIvaxVOEMwPl2zodhWFPW3gPgzWshYW4L026eRnBqvLQ
	7mtU+ZE/O5yGvJlvd3a3AO8ZM6vsqE+n2VMMd8d85jSlGQaY1/la0ss9/tSHm9CkJII3P5eREvu
	C34s8IVfBhC9bbLfAHN+HPnKKCtl2KX7ABEg4anS2NuCt7sYnqTR5vtaoK5sEzW8FoaIUjH0ypz
	3JKoAiYdb8VW1/UghI5AmkS8smMTuEPsyJbDMCwhagQkhJoHH23ICukuAQtErBTQA9dSuIU/dWt
	rKMK6uwWDwcP6Ie9gHtIj6bP39+si1dUzaPpKYxoYASugyTLxUyH/0XyVVKeCOCl6TVx/2UbfF/
	ih8BCbzbiwLTFLlonTADKobUFYY0wimGRSmX5iSFRd69Nn+P2R7QmjetoK/27hOvb7KQyd7qMGe
	6OmlaqWUrJc9Sw5Es+mcxh0+uoIH9eqhNPJ48oY4269/1fdptM1KcSwV/CVj0dDgEWLBh9QSWg6
	RE/laVE794JlPxAIOebEjE5yzXPTxq1aNTzQ5Y7AZUgOa/A43igWSON9aCZD845/Z2NOf+uUWMA
	7+1fb1nP46H4ljjgk87Zl8ap5pS6gK/o5PyN40nBbbxuoGMvwJRekvfXUzaGmkxcsimnX9+Tvom
	5VgoAOIGNFmHdiZIkl2nBeaIaF5mAStdMd6GmJqX9K9Is0H7q2MwYYtT8AkTFDKE4d0Aexbj6wC
	W97uDydp5gmrCOgxaCkiY8OVVGwvHd9Pyc0=
X-Received: by 2002:a05:6402:2812:b0:6ba:9d0c:cc6a with SMTP id 4fb4d7f45d1cf-6ba9d0cce2amr14872645a12.30.1795909241010;
        Sat, 28 Nov 2026 15:40:41 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:39 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 02/10] wifi: ath11k: report a dropped frame with its station
Date: Sun, 29 Nov 2026 00:40:31 +0100
Message-ID: <20261128234039.2255455-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

mac80211 charges a frame's airtime to its station when
ieee80211_tx_dequeue() hands the frame over. It returns the charge on tx
status to the station the driver passes, and in ieee80211_free_txskb()
to the station it finds from the 802.11 header. An encap offloaded
frame starts with its 802.3 header, so each ath11k path that frees one
leaves the charge with its station: the HTT REINJ and INSPECT statuses,
the frames in flight at firmware recovery, a completion whose peer is
not found or that carries no peer id, a completion for a radio that is
no longer active, and a frame ath11k_dp_tx() refuses. Once a station's
leaked charge in an access category reaches its high limit,
ieee80211_txq_airtime_check() stops that queue until the station
reassociates.

Keep the address of the frame's station in the skb control block, and
hand such an encap frame back with ieee80211_tx_status_ext() with its
station and without status info, so mac80211 returns the charge without
updating station statistics, then free it as dropped, as
ieee80211_free_txskb() does. A frame ath11k_dp_tx() refuses goes back
with the station mac80211 passed. Other dropped frames find their
station by its address with ieee80211_find_sta(), which does not depend
on the firmware peer table; the reset recovery frees the peers before
the frames in flight are returned. A socket that asked for an encap
frame's status now gets one, with the ack state ath11k set, where it got
none. An 802.11 frame is still freed with ieee80211_free_txskb().

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Link: https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: new; replaces the mac80211 patch
https://lore.kernel.org/all/20261122150541.3117507-1-julius@bairaktaris.de/
which Felix Fietkau asked to be solved in the driver:
https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp_tx.c | 93 +++++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h |  2 +
 drivers/net/wireless/ath/ath11k/mac.c   |  7 +-
 4 files changed, 96 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..7fa93df81a41d 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -113,6 +113,7 @@ static inline enum wme_ac ath11k_tid_to_ac(u32 tid)
 enum ath11k_skb_flags {
 	ATH11K_SKB_HW_80211_ENCAP = BIT(0),
 	ATH11K_SKB_CIPHER_SET = BIT(1),
+	ATH11K_SKB_STA = BIT(2),
 };
 
 struct ath11k_skb_cb {
@@ -122,6 +123,7 @@ struct ath11k_skb_cb {
 	u32 cipher;
 	struct ath11k *ar;
 	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
 } __packed;
 
 struct ath11k_skb_rxcb {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 0e3b4e836001f..25a91681a2192 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -284,6 +284,66 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
+/**
+ * ath11k_dp_tx_drop() - return a frame without status info
+ * @ar: radio the frame was queued on
+ * @sta: station mac80211 queued the frame to, or NULL
+ * @msdu: the frame, already unmapped
+ *
+ * For a frame that was not transmitted, a completion whose peer is not
+ * found, or one for a radio that is no longer active. mac80211 charged the
+ * frame's airtime to its station when it handed the frame over. It finds
+ * the station of a dropped 802.11 frame from the header; an encap offloaded
+ * frame starts with its 802.3 header, so it goes back with the station.
+ * Without status info, mac80211 updates no station statistics for it and
+ * reports the ack state in the frame's flags to a socket that asked for its
+ * status. The frame is freed as dropped.
+ */
+void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
+		       struct sk_buff *msdu)
+{
+	LIST_HEAD(free_list);
+	struct ieee80211_tx_status status = {
+		.sta = sta,
+		.skb = msdu,
+		.free_list = &free_list,
+	};
+
+	if (!(IEEE80211_SKB_CB(msdu)->flags & IEEE80211_TX_CTL_HW_80211_ENCAP)) {
+		ieee80211_free_txskb(ar->hw, msdu);
+		return;
+	}
+
+	ieee80211_tx_status_ext(ar->hw, &status);
+	skb_list_del_init(msdu);
+	dev_kfree_skb_any(msdu);
+}
+
+/*
+ * Find the station mac80211 queued a frame to by the address
+ * ath11k_mac_tx() kept; a station removed since is not found. The caller
+ * has had BH disabled or held the RCU read lock since before the frame left
+ * the idr, so the vif is still valid or ath11k_mac_vif_unref() cleared it,
+ * and a station found stays valid until the frame is reported.
+ */
+static struct ieee80211_sta *ath11k_dp_tx_find_sta(struct ieee80211_vif *vif,
+						   u8 flags, const u8 *addr)
+{
+	if (!vif || !(flags & ATH11K_SKB_STA))
+		return NULL;
+
+	return ieee80211_find_sta(vif, addr);
+}
+
+static void ath11k_dp_tx_drop_queued(struct ath11k *ar, struct sk_buff *msdu)
+{
+	struct ath11k_skb_cb *skb_cb = ATH11K_SKB_CB(msdu);
+
+	ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(skb_cb->vif, skb_cb->flags,
+						    skb_cb->sta_addr),
+			  msdu);
+}
+
 static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 				    int msdu_id,
 				    struct dp_tx_ring *tx_ring)
@@ -307,7 +367,7 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	ar = ab->pdevs[mac_id].ar;
-	ieee80211_free_txskb(ar->hw, msdu);
+	ath11k_dp_tx_drop_queued(ar, msdu);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
@@ -330,6 +390,8 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 
 	__skb_queue_head_init(&pending);
 
+	rcu_read_lock();
+
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		tx_ring = &ab->dp.tx_ring[i];
 
@@ -345,8 +407,10 @@ void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
 		skb_cb = ATH11K_SKB_CB(msdu);
 		dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len,
 				 DMA_TO_DEVICE);
-		ieee80211_free_txskb(skb_cb->ar->hw, msdu);
+		ath11k_dp_tx_drop_queued(skb_cb->ar, msdu);
 	}
+
+	rcu_read_unlock();
 }
 
 static void
@@ -360,6 +424,9 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	struct ath11k_skb_cb *skb_cb;
 	struct ath11k *ar;
 	struct ath11k_peer *peer;
+	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
+	u8 flags;
 
 	spin_lock(&tx_ring->tx_idr_lock);
 	msdu = idr_remove(&tx_ring->txbuf_idr, ts->msdu_id);
@@ -375,13 +442,17 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	info = IEEE80211_SKB_CB(msdu);
 
 	ar = skb_cb->ar;
+	/* info->status below overwrites skb_cb */
+	vif = skb_cb->vif;
+	flags = skb_cb->flags;
+	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
 
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
-	if (!skb_cb->vif) {
+	if (!vif) {
 		ieee80211_free_txskb(ar->hw, msdu);
 		return;
 	}
@@ -411,7 +482,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
 		spin_unlock_bh(&ab->base_lock);
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
+				  msdu);
 		return;
 	}
 	spin_unlock_bh(&ab->base_lock);
@@ -597,6 +669,9 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	struct ath11k_peer *peer;
 	struct ath11k_sta *arsta;
 	struct rate_info rate;
+	struct ieee80211_vif *vif;
+	u8 sta_addr[ETH_ALEN];
+	u8 flags;
 
 	if (WARN_ON_ONCE(ts->buf_rel_source != HAL_WBM_REL_SRC_MODULE_TQM)) {
 		/* Must not happen */
@@ -608,7 +683,7 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 
 	if (unlikely(!rcu_access_pointer(ab->pdevs_active[ar->pdev_idx]))) {
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop_queued(ar, msdu);
 		return;
 	}
 
@@ -617,6 +692,11 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 		return;
 	}
 
+	/* info->status below overwrites skb_cb */
+	vif = skb_cb->vif;
+	flags = skb_cb->flags;
+	memcpy(sta_addr, skb_cb->sta_addr, ETH_ALEN);
+
 	info = IEEE80211_SKB_CB(msdu);
 	memset(&info->status, 0, sizeof(info->status));
 
@@ -670,7 +750,8 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
 		spin_unlock_bh(&ab->base_lock);
-		ieee80211_free_txskb(ar->hw, msdu);
+		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
+				  msdu);
 		return;
 	}
 	arsta = ath11k_sta_to_arsta(peer->sta);
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9a26de411e83a..977cb48de7c0a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -23,6 +23,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
+void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
+		       struct sk_buff *msdu);
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      enum hal_reo_cmd_type type,
 			      struct ath11k_hal_reo_cmd *cmd,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index d6e07b98b65aa..ec92c825f809c 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6555,13 +6555,16 @@ static void ath11k_mac_op_tx(struct ieee80211_hw *hw,
 		return;
 	}
 
-	if (control->sta)
+	if (control->sta) {
 		arsta = ath11k_sta_to_arsta(control->sta);
+		memcpy(skb_cb->sta_addr, control->sta->addr, ETH_ALEN);
+		skb_cb->flags |= ATH11K_SKB_STA;
+	}
 
 	ret = ath11k_dp_tx(ar, arvif, arsta, skb);
 	if (unlikely(ret)) {
 		ath11k_warn(ar->ab, "failed to transmit frame %d\n", ret);
-		ieee80211_free_txskb(ar->hw, skb);
+		ath11k_dp_tx_drop(ar, control->sta, skb);
 	}
 }
 
-- 
2.53.0

