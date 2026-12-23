Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009434;
	b=CzwV1mmAtzMLnCbTQCbp9ZgXon4An0Tf/MlxRdLt4JFRydrdtj8gQWXK4vuig66bhgIz
	 XyJUxJImIAe5npbjNjNrcHg92V2F2BFW3FNplyMYijKYaJTg7Rb0ZNQWKJMh674R36C8b
	 ir2QxP01FAPvM4Qnh+l9Jv0VLWMadzV/1U+9srEr5dV9FBvj8aBcoRq1D0yUSzXNFHvb2
	 3WM9rsXS4xcuqxnXCf9QtvpVhE0Ea9W+1aLuRFDjTLkhfUG9N8RZp1s087W+L9/kQ71xm
	 UeGolnPOEetvTCk482dqpgteB+G+spomJkrwPZEg+HvoB7SG9kH5rLO2Ci2oCTdlvEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
	b=n/MKgrqWhSnyuuJJqeu2QTtH62BZs8El/tUpfLBgtpAHztdgbCQ4fUI30/P6mql+6i9C
	 kDz6y6lgxlbv2c+jKFaw+81dihdhHoimn3+7N32uB7MfnQdSBOD2tAuvRxUFdgkXw+Lhr
	 Dxqv1SBPfuRwD0NOOxB+58GfM0c4zowsZk9YuNgU/BF3JwDhH3LSfc0cct67s+C65s/7e
	 jFPvNngD2/0K3HlsTCvnrwmb1EBy3TTpa2OWYin4wuEwGsHdDRXgreOpT/9uAW/gOEYEb
	 KzNS3lf7ecX4hXr8wdrK12mX2IAj0iDBp7WhvT00XWYNKC7Zj/1Jhb+clTOzjbxcBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRmmTGPW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gPg+jLFz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23FC606A699
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A23FC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRmmTGPW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gPg+jLFz
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41H1T2288362
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=JvvtDomAhsu
	rHOc0a8Flkg83MsZgVlsi/CknwT9r18s=; b=nRmmTGPWiUD8+kOFAkFiJWjID37
	rTfiiCNV4eeXsPo2Zb42PHK87ErY77J7gA+iUjmwjh8550e1nz6yT9bmEcqMMu1t
	9YbMslVicHIjmxKob2YD7RWBl6kTb/EvhwCrYkJ4izqOYLBOwDVO7UlgOM4abm7y
	hSAPQH5osr3ZsY2zk8jbsg9oKi8/0LHtoaURxh4mD+f23J/Lg7eITjZHWsx9sTlZ
	jV5ROPMl6PphkiZbgP2H8M23X3XrnaHRtDq5wB4QdztT9QXi7YZYdldzlkkJmcpF
	4HHsYJO6U6aQJYpieZ9pSAAWP8b0La8FG08yvTz0lml2xm9zA2ccrDy9jKg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5rnt2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f79fd09dcdso66335ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009431; x=1798614231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=gPg+jLFzd8kMvDstdaUs53DCsNXP/d0rEjIDbB8IpPv7YWge2aJ05trk5dZQWfq4qQ
         k7DaiDwngw16cnvNiiQ3ep8+GK3aCta6hafQIJLNdLTPn80gForParydUe1ImERtSXBV
         /Pe2z9ZjVdQDWBHyD+8bzYhL+Dzl1HpWm960U3afRjzyGkETwQKipJzfG7fToMJC4G8d
         DR7QRqZ/ix6rEVJl4KVrrJSDuRpdwrbk+VCU+K3BenUWJ1yC+/jlM+i/gyMV0G96Z1qI
         rr4wJrFGGCEVc9w/3iwJE9NeCVcuPeyEixitSPR/Q8AtOTRZWJ8ZmPrIhMPu1kteLIkS
         iEyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009431; x=1798614231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JvvtDomAhsurHOc0a8Flkg83MsZgVlsi/CknwT9r18s=;
        b=luNaKxLhKN6EPKiFqCOJWLd9czZDMN4ZVB0NWAnppp/crcTt6ozMDMFnxA5ofjsp17
         2jSI31C804nsD06wlDtd80m1z4vFybKc/xxheu4EMXlAP0kDyHXFvggu1ahzHkCV9SQi
         D0soHMi+MpEgUgM9PQhmZdasPWDryEQB/CnSO0UK6rzakxq4OC8wQln2xn5TwthQDspj
         LTQe1Bj3gUk34dVh4uo9gA7XM5f9QN9cnRVlLf7P/LcJsa9AI4kcRTg9j0vLq0mKsLa9
         wXQnSH4WNByq+PUc+n/br2Pbhgmxqda/ousgf3J+U/0atyStpGX/XspJmNzmmi7rBT6I
         VJdQ==
X-Forwarded-Encrypted: i=1; AL+hErGsH6d91tWAxorwfQYC2+GLba5RqAVVc6z+b2MULml7QEtoes14KHUxBi1LWh+5lmBuUf9/ApQPjR5tmTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSLOf13tJXp9D+lmySKcMyvY+KBS/BpFC72PLmRrvO/UdXhTxO
	+2PsvgCVGsv2OVmLS35icLp0baF3+oIi5jhFn0C47Nj3Uj8oiqcvKUGkTvn5KsAfMIFM4YTbkxc
	FcemDh4jJMhSccnBxEvbncZaRjHrK/B1n3Z+kzoez/zzOVH//Sr0WpJDRzkKBQfUU/T0=
X-Gm-Gg: AZFdTZfdSFdviIRMEz2ChTHjWZe0r0QU6CNERMwycbeWnqxTOQuodtrYHYa52PYbv8H
	CPNECKHYt091El/Clkrghy3SstIlIIFY3EGiO2XHDLm2XiCaERgNJp3HLZI0Yq75MAkGhaKSXOD
	CSw67Uk/RNTRaDgt4rEwKO1NfcU9vF3K4kNxIPlaOYXmyQ9bwQjnTNC32GqBCRfL82kE+qz4lJF
	wSQU6wcNBsZQ6owZ80xeAs/5MUFL9/AK1dfGLYfqPcwNg/il1aWFFkOL9r5atEL39U3x2cRoivA
	5QqvU1MxkXau/eG2d+zjzsVbhG4pCW1WqmQMSrMi13aTV2ge1Jc/yECb+xXYFaY5psqjif9cJqW
	CYN54HiGb7rmgGdrfBJK5x640INZvYuVS8SVy/X6U1HPG7Ke3XhGtqE4HOC4yQI+mM9E5JnRq39
	JRcCBhAFXDF+aeZt9zGZeVmACrVjXPOMG3FSgySMWZDsoBjrE=
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022625ad.3.1798009431171;
        Tue, 22 Dec 2026 23:03:51 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr41022315ad.3.1798009430550;
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:50 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/7] wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
Date: Wed, 23 Dec 2026 15:03:35 +0800
Message-Id: <20261223070339.2177493-4-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXzO0UuaJObKfB
 KClzmu5f/pMLDK7VvRMKqIrc83MFE+emKR8ovppBsnNWyJjqlaTnT7p7L+Fukwtpbg9H2gzhLAg
 bFf3Uc2/DTC/iHAS4JDFQvah9gBYtcl16+D289/8XBtKCFDDRBeof0h9LAmsu/OXPD2BHYNKx8s
 c8af0xMUjh1yL7JYq2kYiCOMvOK+Je6f9ogxHrs5HPBoPYUECMj/oEDToVBSM+HQt4eJiRpNC2Q
 p8LaFG6peYlqYmjWd7i7G2q2/UqQEikb9OG7KhzrYzXXOkGNu0w8PAKcqL8GMKlLK62lwWumvPP
 +mr6mtC6uCG1m49HBKLMw23dwG4djp1C/RO079OOu8CNqpD2gr4t7ys2W0NirDJyMMZ1LLpjuYx
 7PDDu8k7JQPgcoP9gPShkXx2VH+NeFhMGuvon0/16K3rzvUCCm1IDpROw2dpjYXZv8jKl3PK99b
 Z5moNpROs8fxCUhg5EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX7AQ/spRRlYa3
 PTtmWJxKJUCl5CDumSxrhRq5+uS88IUgyCfkp8XqZQyQI7NUhWfT+TvNDrxoVJc0om5xc/otzyE
 bICQIs5fiobCJ5UOv92odUEB9ga7KD8=
X-Proofpoint-GUID: bfCqHPlkTuspPhW0UEEEo8Oy-0_mnAsG
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b7258 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=cZSO7cj5C3EPjGK9pdQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: bfCqHPlkTuspPhW0UEEEo8Oy-0_mnAsG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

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

