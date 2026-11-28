Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909253;
	b=imgSllek7D5AMKlxJuhTyd6Ezs8paOfhOzbA3EeHZCwYx7ku6xMumXUDI8ywT4q9mIN4
	 7XGuvsK4QzKWTi9+Xm+e2ZWy76ApxwfsxhJ1Mw77HbnSqxckI5rzUEb1YYq8VLVpkiLJs
	 7bLuq8caANlqYT7yBhylzx2q/ogYtMzirLfzENVNnyvdCGG0tdCUpe0RfH5SgslLZ0lgy
	 DjK27ENiGH75vxxFrkO7JhpwiL0hkb6ppcjY53BRCo7FrAQCy2oubtKfORNDDkamqLuYF
	 PL0OAot1XZVvGqtbdysn+bU0pv47sxqPQ8rllzZijaWI96lQeLsyWBmluypf5Ca63JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
	b=15NCtIOG9zAEHoM47usI8GtBIhjMkElwOSHYo7iU8Oh6OpacxpGFunAu3aHhkZM+TZou
	 /XZz2mCrrWOIvwDJIm1iD8rnDXcRG0qc3xIu3YRFkDex5I/GOhIRCqimws4WuZiuVFNpX
	 pidArb9Z/Puc++kl2Gs00JYCrTtCk3JnpMOWyJ4ewmMKbGwlNQe4N9jyW37BuHYVH7Ql7
	 RhDkzUxWnUAsadHpYWBbBONUwkOD964AjZDt/upU0s38bJNkfjrDEcyfE2QuhV68skd+t
	 ABqbR3rqERtST16+tubpCC/yvq4h8UCgmxYaADnBLtzc+AaSmSf7Tyrg8i0ldU67ShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bfNkoxU2;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83EE60A380D
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C83EE60A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bfNkoxU2
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51c294cef6so292655666b.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909251; x=1796514051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=bfNkoxU2ertQPbXtY0yAILYnN3+hawI5k8JGgUs1/ZUstZtiKri/y9UKZVftHTkfkQ
         cnrR1EP9frZZQk8uakQnSomlVG7x8oZlAbzYKZrfGTPZI7YEjs6l0soE39dIpkk3gqfl
         nuiU0dABmvADzuNBB+OXfesEYYqx+kR/gJB+jW5eSXoohP293jeQpGfmcgX+dIFhm8y8
         9cGYjBlTDKiSlKxStJc76lzaKxg2LM+rG32I0ornCFI1oWDGaioM651McQApDipgN2mI
         rm8z2jPyx4z7Z+zEREZ21LPFufhyQAWph7AUSZ0gb3S2hfsvYKzvIBGRevFVPa8Cd9HC
         rIwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909251; x=1796514051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Humg8MgWV/wgesbACFO9z5q2t1E3Txfr5xaF3eypwC4=;
        b=q2yof8MKohbUmFG2aZQK2rCnOVuNccGUCN85WOnXtRR692NxsAd8caEvB0iyWhbYsD
         JTGFRzDn9XDhHiEmBfRt0CetATA3qLgMxRIdr2opw5lCLlWdaIYC6YwBK1aXMOZAMPp9
         MiZMBnHIGVlgwfsVdQE0ogxB6lTy8cZE9DqjTjsHn8cfC5NNemc4pLBsg3A9r1TmuYhJ
         h8rqe2UXDnh76vr+MWmop27//TXDsrzvbXHK1X76a69PxvwGr4ACcrkRdZsSOQMX9GIR
         Cu1ejWhPHVPKu1rcXi/Q+0EsSN3Y7WT4FgAohmzj385radQIHePmYAm7odaL6wr/9TNZ
         5BiA==
X-Forwarded-Encrypted: i=1; AL+hErHILz+Grt6Zwfp+of/ZaLUKQxwao9ZqYLczHwpuND6UgSKGwmJXCpodawd2eX1vzuVnJR8yhN5KR7zw51Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ep9hkffkCp1tGOe1B8/aDawhWekAiX+zqEhURmJMF+fYeDzxc
	MPP8DwSs/D3S/CU36XDjPlgxfeU25eGNI62/yrjhQpe+nNq7LUYqWGFoK5GsOmX5Jsu2ekpyhwK
	T6+ZeLx97
X-Gm-Gg: AZFdTZfB6tiHNwuzb3g83voWFAs37Pq+2jgMy/NTf4dJXuhntCNalrYUpbb7xkLupp7
	DZETvF7GVAhaf2BXeU/EnSUiG9Mefpx8uVzFl4Adz+OSMtTYD8C9jm4f/qVhOSGa1kI8rNvgitB
	7xUP7b49Y+hXUxFvGGAmS3D/wkGrZ3uePw0m939ZHRiMMODP09tVEqTP9pG8Jk4cWoFu1XEVwLT
	evSeIGVN3szkS9HBhoPWssaH0qy6Q1pr4V3Ez0ImDyUMvo2W6/Bdte57YZW8+wOVQR7MfWvGUF3
	jchFXoMvXIn2w6GTyWMVZJZauxGg8XHK8+i+acYG9WmF2Fglt80ypCE6jKC/Yo+SN0zeduNe9qU
	h26gUZu6n+OvwWit+SIpTmZg1feUQb6timxQkUKPxYuc504pf1amwLEMb25NWGejqDU9nDD+F/7
	DqLAnnjzmhSRK0WaAZ6s1dU5RDNaIiPy984XVOD+GlOKrG5biTZf05kY/Cmgzn+qTIHgpuVUfup
	S6YJMchYe9c1goat5b+QzyCL+kxovUgNEM2jDntTXcnqPA8a706ryMTR9AFkG1UZONb2ynFqZ4D
	R+3b84ioKgtLTEZqO+3kToNxuf+K6iqWsWJjZnWMCJGD3G2OBphrXc2kt4HesX4FlrBooh8rBmN
	Dui7WglD0MirRb6aAInyeatcmiy85m/xQgJegjyWyZFXKAcX7WmOh8hr5ig35ss+GB/M7H690u6
	iqRsjOaGVs1XxzB6qP+mcyCCB3AYQ0S/ifMj3QNXXNFjryh34PKbBEHj9UfOq4k3D5wEYPt7N/5
	Gu/I+28l3BnXJSNMPAppdTupQcM8vxs9zdBcaVS3Waaavf/MwN6dki+7K2gX/AU/cBJDWMcpp3l
	Ss9BZHo6BzmxNg==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2153000266b.9.1795909251149;
        Sat, 28 Nov 2026 15:40:51 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:50 -0800 (PST)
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
Subject: [PATCH ath-next v7 08/10] wifi: ath11k: charge received airtime to the station deficit
Date: Sun, 29 Nov 2026 00:40:37 +0100
Message-ID: <20261128234039.2255455-9-julius@bairaktaris.de>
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

mac80211 charges received airtime to the same deficit, as AIRTIME_USE_RX
is set by default, but ath11k reports none. Register each received
PPDU's duration, which ath11k already adds to rx_duration, once against
the PPDU's first TID, or BE when it names none. The TID comes from the
PPDU end user stats TLV, which is added to the default monitor status
filter. The call runs under ab->base_lock, as on the transmit side:
ath11k_mac_op_sta_state() drops the station from its peer under that
lock, and mac80211 frees it after that without an RCU grace period.

A station uploading with DSCP CS5 moved its VI deficit in 3 of 3 runs;
uploads marked BE left it unchanged in 3 of 3.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change
v6: register rx airtime under ab->base_lock

 drivers/net/wireless/ath/ath11k/dp_rx.c | 11 +++++++++++
 drivers/net/wireless/ath/ath11k/mac.c   |  1 +
 2 files changed, 12 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 777c56e416aed..1e4080caaa80d 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5280,6 +5280,7 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 	struct ath11k_peer *peer;
 	struct ath11k_sta *arsta;
 	int num_buffs_reaped = 0;
+	u8 tid;
 	u32 rx_buf_sz;
 	u16 log_type;
 	struct ath11k_mon_data *pmon = (struct ath11k_mon_data *)&ar->dp.mon_data;
@@ -5347,6 +5348,16 @@ int ath11k_dp_rx_process_mon_status(struct ath11k_base *ab, int mac_id,
 		arsta = ath11k_sta_to_arsta(peer->sta);
 		ath11k_dp_rx_update_peer_stats(arsta, ppdu_info);
 
+		/* Charged once per PPDU with the measured duration, as on
+		 * the transmit side, to the first TID of the PPDU; BE when
+		 * it names none. mac80211 frees the station without a grace
+		 * period after the peer drops it under base_lock.
+		 */
+		tid = ppdu_info->tid < IEEE80211_NUM_TIDS ? ppdu_info->tid : 0;
+		if (ppdu_info->rx_duration)
+			ieee80211_sta_register_airtime(peer->sta, tid, 0,
+						       ppdu_info->rx_duration);
+
 		if (ath11k_debugfs_is_pktlog_peer_valid(ar, peer->addr))
 			trace_ath11k_htt_rxdesc(ar, skb->data, log_type, rx_buf_sz);
 
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 5312f0d8faf34..461f06336bea7 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -229,6 +229,7 @@ ath11k_phymodes[NUM_NL80211_BANDS][ATH11K_CHAN_WIDTH_NUM] = {
 const struct htt_rx_ring_tlv_filter ath11k_mac_mon_status_filter_default = {
 	.rx_filter = HTT_RX_FILTER_TLV_FLAGS_MPDU_START |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END |
+		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS |
 		     HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE,
 	.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0,
 	.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1,
-- 
2.53.0

