Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909248;
	b=HUBtZysofCdmVDoJ57wqZ8BxLXBchXQK+kF68033SJHa2B6h9/d22DA0WHBGIrTRLfsg
	 NKDfHMJ1qQK6ZcIoXaCwJG1XDMw4yERAvN/h9NRa/bX9RW5eCTQV4Zml0xH0HPycDfVdd
	 yS1ttfBhFw1bcahEaLA4DzKY/iRWyvFVGTvxxaPr3dJQ9WN9JkXfBXPdNQptHnj0dt2px
	 GEltM1LfOMHd8ezYcVHD5dmn1FNyeJz4R4F9RAGGLEvefvlDw8GSvOLMp4pVhKS/lbkem
	 CriQ8vQNmkgYc3nfYkvv4AYTN5i1ceZqyAv3CRGCShGEaSZl0nkMj9PTfnsvt7w48NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
	b=j6lmRuyiDQBRLsTd/ibh0zacILKHowPHClqMb3CE0cGa07ocjtiV4O7KtOca6lAAZtWu
	 QNVmTWBzOHrVc+owLyXA9oI5J3S1yrhVxUS67lNjHYJbt5O00kEIavoJZcyVgXYSZjhOi
	 hlCfFoVvbT25RC1TgvvuCdN/jJ3/WrBIjFprxdE0SmfZ1Pp8zDJwNiuH4nns6GDtUDem8
	 l1LPpfk2Ggmx9vSOkUHX2lZq5ApoWczb7UR+tALrWnSVoq1fN0Pi878ry79F6nK/7V71O
	 Rh0YnYpjVI2pWs41U3/dtbtP4rN0jZq4X8qK2EPzNpaMoo9O7+PC0crw5i4APbnV8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XD+HtNnr;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC38606A686
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC38606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XD+HtNnr
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso625415266b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909246; x=1796514046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=XD+HtNnryzqDLea65HTG2nUNJwE+ruJcWJM1B33k2bGd10iT2mx22kMLfdly+RYuaB
         1uSRnZ5ggIIlJDoWja9ldbYlIH0wZvSupXccysjHOPx+MqwdE1yis2wHEguYL+60l1oD
         pF1f3JI2PWaDi5LsGCCWHEQMghS0ysgHkyhJ5URYW+hpN6LR1v6uEy2gpvLVIQlY3xY5
         PhRrhTVMjbMLgRiLYRAPZZs7jsjldMTp1HxoK33bzW/A9L9aUQ8e+9PhNvlQKouNwvBQ
         ekpLF9uftBDpBh++yf+h0jwJK6pIql2qX5cvQlfdUrlom2MtwwXYN0ZYATQiV6ZPf9se
         MO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909246; x=1796514046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zrDwZ/1jnCdNaJ1gt1CHy3b3bDYQonhOuBsPNEVtMrY=;
        b=uPVlYGnIJK5yLbTemUE2FfPzSU2AqGZuobjCcfT9J0eMSqg6gUfdp/5dYCO/LpCy3c
         BSOj5d/aRqY1trf9oco7fN783uPSBDgtUyihsUyeiBTuzPNCtzRacRCGpKU4FALcK6f1
         FYvzhNIL4u2g8+Re4QxDW04Lz6WPNmHIvpbOS4KyPzQFAdLdVx/R7TKxa5TFURitpF1u
         zTah4+ZHIaDiuX7VRsoViA6c1DleyOSWa74WtvvbGNMviLvMkUuLGW/eYvGigYON3w50
         bHBdgT+noQBRI9eRGXCO/nwcCSwfKt61tMmk23ky7RBOa5omXWomrpn9Ooaz7dCqRBb5
         gSEQ==
X-Forwarded-Encrypted: i=1; AL+hErFt5opMveiqY3MqU58rNe3vNZvspuYyoS8dT3htwxkdv50y9YqXxlPTk0B9X+AwYaoQz6qCeF3Do3MFReQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rQC1Lqf/L+x/5Wnei71goSOUmIVibryays/4w3C8w419eLQhh
	uc+9njS5oPcvfWnM9h6U3GquYIJIx1nnqCWiJrLwVpZ3lKkGRSOt6+6xXxXXY2rWpg==
X-Gm-Gg: AZFdTZdsk+ZyBpNbh4gkp+wwAqa8uP9NqWGCGp59XSBeYrLadFk7I/benTNjH1sAXdx
	lzR43kNhQdzLqN5DKK9N9gyXx0YlVt6nuMteWmS6fbs/BwJtZbIh9WyruamtSKidmdUjnwGVGgY
	KlIRCRyFQhSNlfML51eSkkiZxHUup0Y/3XgxxQHMZ22zIL9aJx24tMHilv5+Wfza0EibovWegeY
	g7ybPP4LgLLN8W3acfORdHIqygb97kNpNJ1/hCeYJFMGxZSNmvJI2bzr+n3GFN87Wz9uCh1qT57
	oerhM1vjI/9mYY374M1bSXmnS41+6jFB+oW9lduCb3UQRsujzcfU2JEMFsA7L8n0JcgGiPkT5SX
	aU2gMWq/b/6Ilf4rbT3dyHnKRv2YK5YXSDSQA67W12EgaMHv3I7W+KPM7kRiZ9xJ9ZxVhQrWphy
	qvQgsbk2yy8tHComASgFW4hDD+apLC56bW4hS5b/kZ4OAQCeOVDlRj1JjE+WsJzIRP+VHl40diN
	+9mo8p3dHhWwtoXk7cxXkr3snkVTSIjlKUBGKzABlKE9WLExlQcOUOiiZm5HoQhoUsM2oIR7Dgh
	THnyvB51qf4GFQ/PXnaBayi49wlb39DkG0OrTfHI46CkUwzGzfvtQ49K50ilxRMh2+Ki+yImxLQ
	spHhF8PUrx3AER8jV2EQLYrPBlGvuhO1rdOHafGWHAfWINtKA/f6Ay6r3ShiMvbHp5Y/Ocm0ohs
	tBxbw9v4oVNdIYUd2NLkUFmdhabUeuJoITNFLLSLStVTa0PH8MTvvMxEgH2iCeDQUWdvxpkKZ5N
	ZI/nmgMWw71G7ID2xe1yutosFVACTEPQs5rQuBrDcwmaCqKYZkK0NOoOc2LoOZpukMy7Xjpl4pd
	bXMBTKm6a+YwrQ==
X-Received: by 2002:a17:907:5020:b0:c2a:b1cc:158d with SMTP id a640c23a62f3a-c513a89f470mr1514743866b.32.1795909245714;
        Sat, 28 Nov 2026 15:40:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:44 -0800 (PST)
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
Subject: [PATCH ath-next v7 05/10] wifi: ath11k: report tx airtime and enable airtime fairness
Date: Sun, 29 Nov 2026 00:40:34 +0100
Message-ID: <20261128234039.2255455-6-julius@bairaktaris.de>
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

mac80211 charges the airtime deficit only through
ieee80211_sta_register_airtime(), which ath11k never calls, so with
NL80211_EXT_FEATURE_AIRTIME_FAIRNESS alone every station stays in
credit. Register fes_duration_us from the PPDU stats, which ath11k
already adds to arsta->tx_duration, and set the bit. The TID comes from
the ack/BA status TLV, sent only for a PPDU that drew a response, then
from the completion or rate TLV, then BE. fes_duration_us is the
duration of the whole PPDU, from the common TLV that all its users
share, so each user of a downlink OFDMA or MU-MIMO PPDU is charged the
duration divided by num_users, in arsta->tx_duration as well. mac80211
takes only local->active_txq_lock[ac] inside the call, which runs under
ar->data_lock and ab->base_lock.

'iw station set <mac> airtime_weight' fails with -EOPNOTSUPP before this
patch and succeeds after it.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: charge each user of a downlink OFDMA or MU-MIMO PPDU the PPDU
duration divided by num_users; reported by Christopher Griffin

 drivers/net/wireless/ath/ath11k/dp_rx.c | 23 ++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/mac.c   |  2 ++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..777c56e416aed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1382,6 +1382,7 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 	u16 rate = 0, succ_pkts = 0;
 	u32 tx_duration = 0;
 	u8 tid = HTT_PPDU_STATS_NON_QOS_TID;
+	u8 airtime_tid;
 	bool is_ampdu = false;
 
 	if (!(usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_RATE)))
@@ -1400,8 +1401,12 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 				usr_stats->ack_ba.info);
 	}
 
+	/* fes_duration_us is in the common TLV, one value for the whole PPDU
+	 * that every user's stats repeat; a user holds its share of it.
+	 */
 	if (common->fes_duration_us)
-		tx_duration = common->fes_duration_us;
+		tx_duration = common->fes_duration_us /
+			      max_t(u8, common->num_users, 1);
 
 	user_rate = &usr_stats->rate;
 	flags = HTT_USR_RATE_PREAMBLE(user_rate->rate_flags);
@@ -1490,6 +1495,22 @@ ath11k_update_per_peer_tx_stats(struct ath11k *ar,
 
 	arsta->txrate.bw = ath11k_mac_bw_to_mac80211_bw(bw);
 	arsta->tx_duration += tx_duration;
+
+	/* The ack/BA status TLV names the TID only for a PPDU that drew a
+	 * response; fall back to the completion and rate TLVs, then to BE.
+	 */
+	airtime_tid = tid;
+	if (airtime_tid >= IEEE80211_NUM_TIDS &&
+	    usr_stats->tlv_flags & BIT(HTT_PPDU_STATS_TAG_USR_COMPLTN_COMMON))
+		airtime_tid = usr_stats->cmpltn_cmn.tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = user_rate->tid_num;
+	if (airtime_tid >= IEEE80211_NUM_TIDS)
+		airtime_tid = 0;
+
+	if (tx_duration)
+		ieee80211_sta_register_airtime(sta, airtime_tid, tx_duration, 0);
+
 	memcpy(&arsta->last_txrate, &arsta->txrate, sizeof(struct rate_info));
 
 	/* PPDU stats reported for mgmt packet doesn't have valid tx bytes.
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index bf39005fb0ae4..244e2a5b27b1d 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10656,6 +10656,8 @@ static int __ath11k_mac_register(struct ath11k *ar)
 
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_CQM_RSSI_LIST);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_AQL);
+	wiphy_ext_feature_set(ar->hw->wiphy,
+			      NL80211_EXT_FEATURE_AIRTIME_FAIRNESS);
 	wiphy_ext_feature_set(ar->hw->wiphy, NL80211_EXT_FEATURE_STA_TX_PWR);
 	if (test_bit(WMI_TLV_SERVICE_BSS_COLOR_OFFLOAD,
 		     ar->ab->wmi_ab.svc_map)) {
-- 
2.53.0

