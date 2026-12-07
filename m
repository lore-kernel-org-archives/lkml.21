Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612539;
	b=muKZE5x+lEDJwozOF9aj1Ws7/baGbxWkc9YYvRp1DWpATFS1mtw5vU1IsV5bpnBVylgD
	 erAtGGzcC38cR+UOnjw/ZnUcap0YlTRAOR1pqP7lqBeu2E6UEeXw14cJaEHi5XDA+S0YN
	 FHirWVwy9ufkfXnaAr165vXpNtALtEUvNNybtllr/5WuvCfpJZMfoUz8MlBG3+lNMgByn
	 7R89lv1p1YU226FbIYVU2DuVMefG/znYs3f1gHfcnYakGica34k+tQ0ly6LOFYiGJr9hU
	 NHT5DptRrOJ1hZGF3X22Oo8QEOivQlD7k0X/L4WSAmW7CAFXppb25kMwwVUPuMzT1zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=;
	b=qdm2tMetABbAxjhzOLkTqZdTqWftokGG9IXAEDw7CUIk3TEti57k4k2QvDWuR1UU2sD8
	 ZPFnpE+A/SV8Y6cvrBZ/TJanA25YUtnM+18VvsCFXH2EE/2EG3Rxs1ec8vYLyCbg8XlFK
	 UiS1z67DJCTNIhRCFuAKYk70iN1H5DXgRtgDlkcr57fLuk5HMpieJFKHoWM8gamb8YSUL
	 dVDHlG24ALwDon8RMIznptfi/kN5DQTqAjoddmGGnnhHUTjrt3GvtBmtFJ3SNTpG4ahar
	 Ra0wC2BW4oFQpFzqVmlVcAkU5yyP+7c546LDITK/uUmklSksB7kgxARMtNfDL7OU05w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FJrVhp4v;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FFF606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FFF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=FJrVhp4v
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c530a7692bcso202610066b.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612537; x=1797217337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=;
        b=FJrVhp4vtoXWYD4OGOuct5j1lNH+9XRStd5/11CW6Vd+EnosgOgD5iLfhmdNNFFlzr
         6+W1Qm3rXi74ttWejcUv8kHGw3OgWI58oPfYh5yozu8XDKY+JV53Z4bM6UYicwyk2OBn
         go6/DpeRkSpyg6SAdNaAxaXJMV4AGA5fSpZ2xARVyBNKzxXxyLmGz87+ezW6wIii7RUT
         qhWQg1YGRysJenmB4/guegzVa4aaClZpdqDoOaA4mD7xarv/PzZwlCnxM8BB4Oqn4twn
         XDxYTwLZaT1sBdz7O+fhd+WlitZUEV2+0adlLY35NGUacbDw0kP53xzEmLS/0fAi0brB
         zVng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612537; x=1797217337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0T6M+sj+nj2qXHK+lRT8zjUp2Dye3WE9tsHVr4o3t0=;
        b=Q5u2pJrNJ0YWynO8E1PwzRaA7wZZgUX+qWhWa7ad+kMtlmfdvobIBh1UT4ccf5i+B4
         GeT9m9KwDndXDQMlfzYaEI33myKOA4aY7oIMHynLniIrGTNmxOStewoZ5WPZluyMKLSi
         xeKx+dZ1v9Ca7Bk1JyEhJLrb3Ardks+g2B8a2JgIOlW5N0EDEtUjIeeSOybpTzIs49ev
         Qz6PyaR5C/S7LCda8BMYZXx72kn5Cwe0b2Ivc+sIKKFIRUAkth/p5AbHUKzo1Z4uwooa
         uEaLkW5yZFDXDd+XGvZpep1PtCpM/6YF8CUxQoWtEDrMh0lVdmFuKwbR6xSdAlAh+/LS
         dSfQ==
X-Forwarded-Encrypted: i=1; AL+hErHKsDQa0DNZZuxwZEH+9l/2fX2BlZdvNeNCbTdujt5rtRFHoLIokuGCBM52A1zlUshrkrFes7P4wkxXKIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hHg408J2KXCgqpF1ghXn10XRQK+T93DkT50lM0cFP7p/n//h+
	Eue8ZNCwOyYFmjVkaCfVFNi9OtsncyXruu3YultvqvYzW1UZe3+OUa+BXunzP3ufzA==
X-Gm-Gg: AZFdTZdumSk9bZQPnvx8rJ6jhFAz1XLGyAlSY3rJX/jfTv4ueCXpUHFkyWbpJlcU1VE
	7JW8o5dq8zNhlDtAXzHbsEVKsou/L0dsar4CosntuhTpvpJSzPfabwmPfRK+Uq4Efp5mx4KxWVL
	E88NIOG9LT16V74Fo8+pwLwcVRU5gmCqIUmFcoGMxZZ+C4Ujdh7om10EE5ddPt77K7OOf/JK7xM
	VR3oSgDTqMOdTO1miqRpmWFxAourZCjp1v8xhea7lA0aGmwToJnlMsXd4kvfPsvjC7/zi0jJBDa
	eDqxIaH0vDuJdg/Vh1hVI/VO+QUpWHPxcvSYqPAVEX/Csl6N5z1WzDnyTvqA3K40j4p72vKmsXu
	g4XhNT8IcN8+yLW+Yp7DPmH1sURKvpMNo7W1s5w/NZbAg98JW+SXUQIuL4v18SH74kXLZuXGOYi
	qIEbUxnK1jDYyePSvplIeHC7q0FzpxLBugoETSF2x4VO0f6N4Il6hnkVk/KUBZwOV84eoTbz56q
	o8AZBGq3BL/U3D/gohbg/3V4b1E5nY8ZHK6uQlnI6paqKrqIZIOnqlZSjHMSLSKX22zKlrHgJ9j
	13cvIHXXTc+1RTQqjKiDFxYZdBXkiPcyuIoKoFAx4Lil9t/mgd/27ss3IlVaEARhmcxBQ0gFrDH
	0V1HmZBlwfjfi/Vy6u0EVAh2CVC7fxJbVt8Samgj66wcMn3hvoOFuOJjGgYz8iLqnHdY72+3TPo
	JWIWG6RSYFsL2juUPTqoyvbSTxBHybHGIRiFe+eMoq7WNMIU+MMAHdZq4KElZBoJC8VV+fowP96
	YY+5PcO3Jiwo8tjoNQOmvNqYE43FVXVAQlf/TxnffLXhwQniU1JDTsc5EMwo8BwC0xuJ3UeMLqZ
	l7fhwUyjedQ=
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id a640c23a62f3a-c5261a3b3d3mr478210666b.7.1796612537206;
        Sun, 06 Dec 2026 19:02:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:16 -0800 (PST)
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
Subject: [PATCH ath-next v3 1/9] wifi: ath11k: batch TX completion frees and peer lookups
Date: Mon,  7 Dec 2026 04:02:05 +0100
Message-ID: <20261207030213.849855-2-julius@bairaktaris.de>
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

The TX completion handler takes base_lock and searches the peer list for
every frame, although consecutive completions mostly belong to one peer,
and it frees each buffer on its own. Carry the peer's station and TX rate
across one completion run and look them up again only when the peer ID
changes. Collect the completed buffers on the status free list and free
them with napi_consume_skb() at the end of the run.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: no change.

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

