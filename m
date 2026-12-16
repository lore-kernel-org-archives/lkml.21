Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398853;
	b=UXqF4GDXp/65rg7+xjHwlz0B1ajZT3oAuURlpjIbm+S/A4tnpXDRQJo/OAqPi7VPtvFj
	 XPPbZ5dSxlR1aNj6dlyr3pl2s7FzcrL1Ohep8ugFL/Ns649SmoVF/h1K+eRGFqt7NS/Pw
	 19rR0YhxKa2xl4x5Z7dLZ4DpJ+N60+pIMdnKXjPGmn0rRsq7FD42jGGbHlCrU+XdDNOQt
	 H+7L1rOAb96eN2ApQNHpDfBuyNhZxJo+6EfTa0Pa0oeBPFF6SAPQ3VoC3cNQ9HwZijHgn
	 uqhXvpgs1cs9ydytwUrnyVnVz05nCz/Z2HZu2TiuKNlZNhZV9Lb2S4/sixK5WaRjROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
	b=5Dnvt5RxjVh8u8fQ37D/Dm6VkF0otxHih1LinGjhvWiPHII+cUeswPGEyh2RAaVrEXyK
	 Labt2VQgjSjQ39jNjj5vN9f+ZXgPe0UsaPExBh2PeVaaUxEF4WsgnMv+Xo1ZatkJoZzr2
	 a/mixRJBqFsfOB2sJJDDoDwqaizIxa/6roGh86NYuliryoZWOx1Dw0aa4XYzQNK7CBgTI
	 505tcdbfTPebzY641l1MBhtANgHDh+IXj0/527GhCLAcjskkg3OZITztpbKkMWLtTjJsQ
	 Jetchs66gACiy5C/nhyTtMeA72OuVxfF6W6mkpSrBidxC+pJlHN3uEo44mi5siqAenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPWUwS2p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pun6uDAq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6037606A687
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6037606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LPWUwS2p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pun6uDAq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bKC11744674
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=LPWUwS2p96vmxok664NiAyhQrA3
	PTOJua6dtpW1DJiGwje8/0soezOaslFzMpge3TZB5vKYRl+jO5a3hlaN601T6aPM
	9Y8Bj6hpqWrmUAI1GpndyySvgM8PSaewD5STdEVRFqDrANGjyu1O+9W6P9Kl0E5X
	0cBjS7QTTQIYEoDZVi3ZBYL18PdBjdebtCERS471PbcXHR40mrE6hqi7SD8uVqkE
	1cvwcVPZ6Vlem7sCW3WMnO15TDX3OQ/MvKK0jtaD3T2kvmbnpGht7FMVQ78HUc48
	PFYEk1pwWGGhHpA0HebGDp2qUv8Zipa9e3h1b2QN7An24qojYoNo0UhW7pg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0xe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:31 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso1671830a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398851; x=1798003651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=Pun6uDAqbbd7I8FzNYVGSablhBeuM7jU6VQz+Cni+/JrkdUAd4+CXvr9hu0PnyDKAo
         KHdn7S5NCPhrLr71hkNK/530e04pZFeXy9tub+bxEsBBXbLXASabuMHwNjrh/pIImegJ
         mrLHggRnwdXua5g2WR4izCWBxDaZquW98wYlcU00l/nlJDDek/PCIP0Xcdz0ahw/dwSl
         EgiwJdynUcz/+6fxbiJPKQskcU7qqPLY/7DQzGX10nuIZivMCDWytki7/MidRRrikAqj
         VID/qCPV3T1kZRpqeVlUi+O1Hk5ZWhz7jEXWhDOyGLrEsIQWD4txWeOl57Y+EbiSBCkW
         onJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398851; x=1798003651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=2VS/AkTznwx3UV3H1uxbNFiwdBTpSe5llZrt0HOUZKtB/zr0ntDQQlHoI+ogQLz4kp
         sDviEP2+7aAtE39VTSEwC+M2BiWgRZy4Sq7+RdMVTBoInVCfG9t4mg46lAkvhO8rEd3q
         5LHrTy4CqR35f2XiPOlUMOw+8UHmBq1VyLNzclj3tcQfXD/LiaQCMsRkw8CsuwZZfh4t
         QkCsW1nlZgcnHr9u2zjmvpBRxDvHBs4T74bc0khrtdLMWvtAH0zENvWAOwMi3KYLzXsI
         1ybv1zZhKFeIunt5KL/C+kyWD9GpleZskZYRHH9W8yX3IZ70GHlDfUzqpXS/fCoInZGU
         Qqqw==
X-Forwarded-Encrypted: i=1; AL+hErHZPLAm6qTF7+CborYbI/s1d3TlGft3ZCBse0U648BTVufW6vYNAwUh7l55KjuwgYG1o71Ilqokyte8cHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb5hMQ22oTyOOhbpyAHFli03cA33PBWmfOCxJhuxHQgYbXpzAH
	jc5Qln+xygWdRRUcYZ04swx5MhtbjD8LAhkkF/hVV78aVmgPxTX7L3EvdTB1Xi5B01MXXGwgFLt
	CMVlhMi/cysdrypgaavIFASGQCiZWXir8UKLyQljDupr4gvlJMcE/iJX3bq+1nzRZRFk=
X-Gm-Gg: AZFdTZfrp/Sk0J5HZKlotWlJ7PTo1vmxbhs7DGdPfvVY5lhTX8yAnOyx0qGCh27kBSr
	ci2Mk+5iNiDg7ryJyHyIzZicBSaQ5rs8BzZMVBAxoKK/N1+WjF0wkZsCwN+ClXFENHaVgFEWAuP
	jPx/nFdgl4z8darcLluCIIPjCEj2p/Kq6WovI1ltPSzCwVlP3+00B3IWoBxP2YECamUmHbGNB5Q
	pXwSItp/HA4Kxge3VhlGbjz9SCeR76PBg99ELAx2VhT4IZ0bxotIPHzHthzw3JxLiA7bNLEl5Hu
	BtE4WcSIg5MoVd9xwUbalFaEkorz2ROVeeYXbYgBXKa+LScJeVG4uyjN3eSLfm0RXcoN1y0wWqi
	rdq+BOJhkwdIa1buOXguNSKH2SgMHxGmjwcst8Efg2PXZn1DNbI8UoAYaO/swBGR4eHvMoWSg+x
	sqiMENr7KZH6rBxzxOAQkq+lg3hY8GOR3pL+hjoNXrPa2S3I8=
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126850637.35.1797398850364;
        Tue, 15 Dec 2026 21:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:7fa5:b0:3e2:86b6:9be8 with SMTP id adf61e73a8af0-4285fb9420amr1126830637.35.1797398849778;
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:29 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 16 Dec 2026 13:27:14 +0800
Message-Id: <20261216052718.796129-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b222143 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: pRjGyV8Oy2z0do52rlf85KaayynWNw5m
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX0IznRXRmG/Tb
 Jv+Oy9cE+/UlmOJfMz/b+14TxkxVhMipObtYAzz7U7SpoeYieAIIpEec6qmH76s2FakHW1YXDuo
 j23xx2W5+oEdfx8FjhOf382FKbT6WSjswHmoCHKJImuKv3YLpWpE++H0ohk4bWaWeKxFqz+O/eF
 L0Jj66cTMGChunuxTa1Nfuwfo7V8uuEBAUF0jqc41dpC2HdCzw78YAGDDe1Zn6AAznOKTkDEpzE
 DFNsPuCwNI7pNEGEey9UpAlP+hPKKQUA36QXFDCEr8UHUBR1n8GbHDhKbrOjCvlEbil3bxal41v
 YvzJ/qPqKEgKcN48iwAkQcIgpjTBqTkxDdR0S11WwAvvWw3boL6Gy1rSKKKztdZ9/Sfiex0aV8P
 55s/Mg7l04r8kOJBAMLjv6oQWXLpyjG0e/hZr48zCH/1jIdiyEpW9SUxnR4lDKhPyPTi0tf7dDP
 FVuhPTU8E4zk53suFiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfXxOUli34MfmE3
 yhuDO9Iek4JnxCZftQe43cTYLhvvaGl4vSf/0U3UN4QbXWh3ywVrzEXGyNiCY/qNj7cGJEg1sFW
 FcqZQX5eLJQKWIh8tqbVuPxmI1uXy+0=
X-Proofpoint-ORIG-GUID: pRjGyV8Oy2z0do52rlf85KaayynWNw5m
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

Factor the descriptor frequency parsing out of ath11k_dp_rx_h_ppdu()
into ath11k_dp_rx_parse_pkt_freq() to separate band and frequency
interpretation from PPDU status handling.

Name the 2.4 GHz and 5 GHz channel bounds and use them consistently in
data and management RX band resolution.

When descriptor metadata is unavailable, set the RX status frequency
directly from ar->rx_channel. The previous fallback converted the
channel number only outside the 6 GHz band and left its frequency at
zero for a 6 GHz fallback channel. Preserve an unknown frequency when
neither descriptor metadata nor a fallback channel is available.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Fixes: 9d6ae1f5cf73 ("ath11k: fix packet drops due to incorrect 6 GHz freq value in rx status")
Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h  |  3 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 56 +++++++++++++++++--------
 drivers/net/wireless/ath/ath11k/wmi.c   |  6 ++-
 3 files changed, 45 insertions(+), 20 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef2..145b8905cfa9 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -589,6 +589,9 @@ struct ath11k_sta {
 #define ATH11K_MIN_6G_FREQ 5925
 #define ATH11K_MAX_6G_FREQ 7115
 #define ATH11K_NUM_CHANS 102
+#define ATH11K_MIN_2G_CHAN 1
+#define ATH11K_MAX_2G_CHAN 14
+#define ATH11K_MIN_5G_CHAN 36
 #define ATH11K_MAX_5G_CHAN 177
 
 enum ath11k_state {
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a5..707db7c73be2 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1522,6 +1522,37 @@ static void ath11k_htt_update_ppdu_stats(struct ath11k *ar,
 		ath11k_update_per_peer_tx_stats(ar, ppdu_stats, user);
 }
 
+static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
+					enum nl80211_band *band,
+					u32 *freq)
+{
+	u32 center_freq = rx_metadata >> 16;
+	u8 channel_num = rx_metadata;
+
+	if (center_freq >= ATH11K_MIN_6G_FREQ &&
+	    center_freq <= ATH11K_MAX_6G_FREQ) {
+		*band = NL80211_BAND_6GHZ;
+		*freq = center_freq;
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_2G_CHAN &&
+	    channel_num <= ATH11K_MAX_2G_CHAN) {
+		*band = NL80211_BAND_2GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	if (channel_num >= ATH11K_MIN_5G_CHAN &&
+	    channel_num <= ATH11K_MAX_5G_CHAN) {
+		*band = NL80211_BAND_5GHZ;
+		*freq = ieee80211_channel_to_frequency(channel_num, *band);
+		return true;
+	}
+
+	return false;
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -2385,9 +2416,10 @@ static void ath11k_dp_rx_h_rate(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 				struct ieee80211_rx_status *rx_status)
 {
-	u8 channel_num;
-	u32 center_freq, meta_data;
 	struct ieee80211_channel *channel;
+	enum nl80211_band band;
+	u32 meta_data;
+	u32 freq;
 
 	rx_status->freq = 0;
 	rx_status->rate_idx = 0;
@@ -2398,34 +2430,22 @@ static void ath11k_dp_rx_h_ppdu(struct ath11k *ar, struct hal_rx_desc *rx_desc,
 	rx_status->flag |= RX_FLAG_NO_SIGNAL_VAL;
 
 	meta_data = ath11k_dp_rx_h_msdu_start_freq(ar->ab, rx_desc);
-	channel_num = meta_data;
-	center_freq = meta_data >> 16;
 
-	if (center_freq >= ATH11K_MIN_6G_FREQ &&
-	    center_freq <= ATH11K_MAX_6G_FREQ) {
-		rx_status->band = NL80211_BAND_6GHZ;
-		rx_status->freq = center_freq;
-	} else if (channel_num >= 1 && channel_num <= 14) {
-		rx_status->band = NL80211_BAND_2GHZ;
-	} else if (channel_num >= 36 && channel_num <= 177) {
-		rx_status->band = NL80211_BAND_5GHZ;
+	if (ath11k_dp_rx_parse_pkt_freq(meta_data, &band, &freq)) {
+		rx_status->band = band;
+		rx_status->freq = freq;
 	} else {
 		spin_lock_bh(&ar->data_lock);
 		channel = ar->rx_channel;
 		if (channel) {
 			rx_status->band = channel->band;
-			channel_num =
-				ieee80211_frequency_to_channel(channel->center_freq);
+			rx_status->freq = channel->center_freq;
 		}
 		spin_unlock_bh(&ar->data_lock);
 		ath11k_dbg_dump(ar->ab, ATH11K_DBG_DATA, NULL, "rx_desc: ",
 				rx_desc, sizeof(struct hal_rx_desc));
 	}
 
-	if (rx_status->band != NL80211_BAND_6GHZ)
-		rx_status->freq = ieee80211_channel_to_frequency(channel_num,
-								 rx_status->band);
-
 	ath11k_dp_rx_h_rate(ar, rx_desc, rx_status);
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 82f85df481cb..38c91b92ad6b 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7672,9 +7672,11 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 	    rx_ev.chan_freq <= ATH11K_MAX_6G_FREQ) {
 		status->band = NL80211_BAND_6GHZ;
 		status->freq = rx_ev.chan_freq;
-	} else if (rx_ev.channel >= 1 && rx_ev.channel <= 14) {
+	} else if (rx_ev.channel >= ATH11K_MIN_2G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_2G_CHAN) {
 		status->band = NL80211_BAND_2GHZ;
-	} else if (rx_ev.channel >= 36 && rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
+	} else if (rx_ev.channel >= ATH11K_MIN_5G_CHAN &&
+		   rx_ev.channel <= ATH11K_MAX_5G_CHAN) {
 		status->band = NL80211_BAND_5GHZ;
 	} else {
 		/* Shouldn't happen unless list of advertised channels to
-- 
2.25.1

