Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912237;
	b=GdE8a7DZOg3pCGmJ8beTpjnP8nxB+csBM0/iubaAQ1YWKczojdbH3E8R9Xf69tvPBKyC
	 AJVGz6y8/KzqxY7Ep24GkJnldRl2xlISkDt7Tz+0OCs9U+DqANwx5xXC+mDO2khMqIhJ4
	 oDiV6BwsWeUcFrZS0c3bt2qHECqxKJnlLPs5qq06vCNErtJGFb7qIZWQ6eXxaOJlnC1LI
	 KBGiv4OCgVEBvzzVmqTAcGg54FGV18ByNDWirjgnjVNQ1bMuh27pHwpRgwvaOs1bmdaTl
	 vz+56pVSMMB/LA8E/s/hJPxhItsYE9MKkCkzcYgwBvBcnFVj5/cFnjSXS4m4L0JLbYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=;
	b=jy8pJdqtvkbTTgu2Ad19FBN71VfijDuqHgn66zN5FwtHIQmKF+YJctMDLN7JnzYHUV5h
	 W7Sy/v4GVu4aGxCLO8m5si7CM+4ltS1FG6v0sXZ6VPY5WJZxCgwT3JpKLKviGy4hU0yKH
	 yiGHoxiS6e3Jgt9PwWraZpI5U9+dAbjKPczlc0ixa6GgH5G9J65l8RLHq9YQRjjBOZ8oo
	 +hQuXrraVymFvceYV984VvI9A4gKWKClh8UBc8sNzoFhpjpd1DwaDGpkbwzNzIdMt5m40
	 usEZhfmUPK8emiAjcTuxD8+w56TQu2sZoyKodLJhOqm/6qAhgBaBROD/hXxs6n5VHjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ALazWKBm;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B86D606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B86D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ALazWKBm
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso13306009a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912235; x=1796517035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=;
        b=ALazWKBm1//qY1Uz5lNwj5l0Ngi2FgNctnpgOZHCzRMK3Hyw8LEpCw7/7LD/wwbUtg
         ccyo6MjMHzldyAa7GAU7zIxl0So4WhNFU7tP1UERkQ18LluWOlXX0BK9aAZJr0e5MIdn
         dPrXXIIFQmjDr7Q6Lrk4nKrR1geuroNA14Iq8THzqefrjwxORlAercvjGdgdNyeXyw8V
         eMu8Xk7if1++6RF8ej3m8cQl+WynpzgUQxPG8CwPo483ewI79EOpH+YCw1m4SosjJyD4
         Nw20dgJpKX1oowPDZ6vS022Ay2mdEWFpHT7Vj2UPNhrhbgOJvBo3pxZF1xvZvph7ALQC
         RHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912235; x=1796517035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVlVfFNxTvDZ+0QibCp0LkpqO4ThEV9nqAQ8wlHUquc=;
        b=vKXUNA+VLNuNFH2kc9gmPy+Dc/pdVM13p1G28xlYnKDL9YAqtOZRAH6HTMKgVhL/A3
         rRhUOu+FPjMb6lPqDI9DvCLgl7h8qi9kAETGGCuw63ACa7jJk4OxIGFDKhnhUeTqHg51
         EfGmBLOMua3J9huspFWOPANP7dnQpPe1DZqUT9HosejIsMtFC0MV5hS4zpMdyiAtveDp
         gnjDAMWmefYIRMwEH0LM158yoFvrL0mG8P4ZSxIm9mPm5VCwBMTw0eZx+pBEgSm4jrlK
         j50pJ0VGB8TeYyJiOXT/P/EfVqSzj1EtScBMRS08Ht7EO4ivxfwVPKjS8aCyfch8oqYa
         kPtA==
X-Forwarded-Encrypted: i=1; AL+hErFbozlnlLcC4vmsw6XheD+WapYY1igp/csItfkkrWsJwu3U5y3XSNyN/cpfmo0x1NH88A/gxEhtG8shfWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pVmCTKDvJqcOBrNiV6t1/3rhkvInvbaUrIw1RdPfTdI/E2IdR
	NMtlG9Z3OxEdAz9eeMfmv48fdf7fu7ZWfkj/zBubhq33Xu6kDRU0xWSPiyJ7KFG8WA==
X-Gm-Gg: AZFdTZcWx2R2IG5TLCF6x18PmNq1rLmeoFUo4ezQrZlV0R1J5AhamgK5cGjV5TJEHtx
	KB2Eg3+//5T0TJWExxNz7tQ07lmcB9kHYOrT33aFQtS32bY0+FpM7Tv32QWGW0lCLbhUQQreOh7
	aJMLRkfQ9Ovhw+ZeH+nlfQ7y2KQe6tEsJ47ca4hZgNC+cuTQlwS3pFqA0OM5GNreH49N6ZwsR+P
	YWFWzfxk5/0Q+zRARiCQlkq0OXzkxhdV/fYX6d9vGDmQM0RelWkeAqtoLgU6BgmsN19yCYYf2Rq
	S5fjfpiXV2t0B02H8khmSQPCIFhzFr8y/mPuMaoI5nY0QalbP0/OSGevtpBkgeNeww+sXQ3lvcW
	Yiv7G3e5KKUpI+UkLNk/+r6cyNl7sPdPW3xEJrc1b0sLYGcGqDPyAQpzXE3zJndj1ja+lFrq9fJ
	XuPD1+DVZwU0t3NFWMja4v/+EaAxXHJOf6MhYy5d4h37Fv9WEnU1QAHJ8t7kw8Vg0UMNmRh2aFH
	O+NZNK/a7qa86tV8BR/nhZDYfRXWddQIzggyXnYgo8XTQkE2q6/SWp5UJ/AT7YwnupqXKdHJYhr
	65O86R2mPwmhBOynAhVSs6XkwJEOiLYYPr8GD0he/QPDZXU2blK7ZTJt4g2LClZKeDXZgYB+Nq9
	M41ZodYHGxAxMefQWyF7oCD/fL9YhKb1VleJfisVHsKmIydIIVK3OhkusGVrNCnMHoFoLfXGa7F
	+lGb0LIe6gaCcUQ3Inqh5N4YqSbVlevSuNgEgdZ7kOCygAWnpWfT1Olci4KqrG1Slc+c11HDYib
	usnHJqUoy8gIgbhFPVuoEXxGcsWD84RjzhbsKDv+wVvT51da2ZGNfJNr4QID3cP9caQ3rOL+hbR
	fC3H/ABilAG6
X-Received: by 2002:a05:6402:234d:b0:6ba:9132:8200 with SMTP id 4fb4d7f45d1cf-6baeb4ec3a7mr12484014a12.29.1795912235524;
        Sat, 28 Nov 2026 16:30:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:34 -0800 (PST)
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
Subject: [PATCH ath-next v2 1/9] wifi: ath11k: batch TX completion frees and peer lookups
Date: Sun, 29 Nov 2026 01:30:27 +0100
Message-ID: <20261129003035.214349-2-julius@bairaktaris.de>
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

The TX completion handler takes base_lock and searches the peer list for
every frame, although consecutive completions mostly belong to one peer,
and it frees each buffer on its own. Carry the peer's station and TX rate
across one completion run and look them up again only when the peer ID
changes. Collect the completed buffers on the status free list and free
them with napi_consume_skb() at the end of the run.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased onto airtime queue limits v7, whose patch 2 returns a frame
whose peer is not found through ath11k_dp_tx_drop(); that call stays, now
after the cached lookup.

 drivers/net/wireless/ath/ath11k/dp_tx.c | 49 ++++++++++++++++++-------
 1 file changed, 35 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index fc3e3cb8f8b29..96e6b9eb5b2d4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -701,9 +701,21 @@ void ath11k_dp_tx_update_txcompl(struct ath11k *ar, struct hal_tx_status *ts)
 	spin_unlock_bh(&ab->base_lock);
 }
 
+/*
+ * State carried across one completion run: consecutive frames mostly belong
+ * to one peer, and the statuses hand their buffers back to be freed in bulk.
+ */
+struct ath11k_dp_tx_compl {
+	struct list_head free;
+	struct ieee80211_sta *sta;
+	struct rate_info rate;
+	u16 peer_id;
+};
+
 static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 				       struct sk_buff *msdu,
-				       struct hal_tx_status *ts)
+				       struct hal_tx_status *ts,
+				       struct ath11k_dp_tx_compl *c)
 {
 	struct ieee80211_tx_status status = {};
 	struct ieee80211_rate_status status_rate = {};
@@ -711,8 +723,6 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	struct ieee80211_tx_info *info;
 	struct ath11k_skb_cb *skb_cb;
 	struct ath11k_peer *peer;
-	struct ath11k_sta *arsta;
-	struct rate_info rate;
 	struct ieee80211_vif *vif;
 	u8 sta_addr[ETH_ALEN];
 	u8 flags;
@@ -787,31 +797,35 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 		ath11k_dp_tx_cache_peer_stats(ar, msdu, ts);
 	}
 
-	spin_lock_bh(&ab->base_lock);
-	peer = ath11k_peer_find_by_id(ab, ts->peer_id);
-	if (!peer || !peer->sta) {
+	if (!c->sta || c->peer_id != ts->peer_id) {
+		spin_lock_bh(&ab->base_lock);
+		peer = ath11k_peer_find_by_id(ab, ts->peer_id);
+		c->sta = peer ? peer->sta : NULL;
+		c->peer_id = ts->peer_id;
+		if (c->sta)
+			c->rate = ath11k_sta_to_arsta(c->sta)->last_txrate;
+		spin_unlock_bh(&ab->base_lock);
+	}
+
+	if (!c->sta) {
 		ath11k_dbg(ab, ATH11K_DBG_DATA,
 			   "dp_tx: failed to find the peer with peer_id %d\n",
 			    ts->peer_id);
-		spin_unlock_bh(&ab->base_lock);
 		ath11k_dp_tx_drop(ar, ath11k_dp_tx_find_sta(vif, flags, sta_addr),
 				  msdu);
 		return;
 	}
-	arsta = ath11k_sta_to_arsta(peer->sta);
-	status.sta = peer->sta;
+	status.sta = c->sta;
 	status.skb = msdu;
 	status.info = info;
-	rate = arsta->last_txrate;
+	status.free_list = &c->free;
 
-	status_rate.rate_idx = rate;
+	status_rate.rate_idx = c->rate;
 	status_rate.try_count = 1;
 
 	status.rates = &status_rate;
 	status.n_rates = 1;
 
-	spin_unlock_bh(&ab->base_lock);
-
 	ieee80211_tx_status_ext(ar->hw, &status);
 }
 
@@ -856,6 +870,8 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 	struct sk_buff *msdu;
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
+	struct ath11k_dp_tx_compl c = { .free = LIST_HEAD_INIT(c.free) };
+	struct sk_buff *tmp;
 	unsigned long push = 0;
 	int done = 0;
 	u32 *desc;
@@ -929,7 +945,12 @@ int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
 
-		ath11k_dp_tx_complete_msdu(ar, msdu, &ts);
+		ath11k_dp_tx_complete_msdu(ar, msdu, &ts, &c);
+	}
+
+	list_for_each_entry_safe(msdu, tmp, &c.free, list) {
+		skb_list_del_init(msdu);
+		napi_consume_skb(msdu, budget);
 	}
 
 	/* A completion returns the airtime the frame was charged, which is
-- 
2.53.0

