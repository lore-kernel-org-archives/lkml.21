Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398857;
	b=upeevuEXBPm7+jJYIr/lczp5khO1xuNCMJfuPyiITMH85D7442Tn2VWBkOhEiTO89suy
	 prhkfSzcj4bUxa5DH2bpm7cc+wG8NOHiV6sE25qr8FGeHcRaWYL72chOGauHF15FhpE7H
	 UXZoLcEYh4/DNWZUB5KwsNK+xFiwJR7SlaOS3S7ptUrlu/cgfagWfgjtoIk+GHVv/4tVa
	 sSufHA4l8yqh7x68WxNaKpm6HSEHm5lwXrjhODcFykUhJlbKwpcPXYMMUd9MK8G/0rv9t
	 Z3o7gr9xpLopbYOOR/Vc5jAZM0/qwK0PSdrol7JoBTpB+J0BKlU2pVedh8xhJsIbusA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398857;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=;
	b=Kcf04qDPKEj/PhV1yyoFqjKKqNY8HPUslawcixcr4XbWHzEE1zDUnz/Dr69xNAzhrgf9
	 L1RH/Dka4FukZ5PSk8E9nAqP/oftAMgwqr0LiFWa2x6Pn/zbNmcwLPX80pqXQ9NNeTNT4
	 Z1gGqQdzzXZ6TOQqX9GTOS8kzBNhQTJExng47auwoz3XPAi+qtL0IQzSj9th5nmJSSrQs
	 CyTE4R/lbI3OZjoBECHZ1aMXHIt+SaoL8aI2sgu7UD9aFcHiPvdqcCNHzodWMBXaaowSY
	 ykHCLeaSnYKoHdyurnOwMGzRyPqFRSE/pI2nfnDMkVphSINDoRn+jpejLitJxsntE4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="dfj/eAEb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJ2IKi8n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB23A606A69B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB23A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dfj/eAEb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WJ2IKi8n
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG243N1733526
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=o50dK42G3wx
	wAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=; b=dfj/eAEbb772uDZICzwezCHdZ+0
	IzVeSf8m3B43gibgxgU936fdNfw8TVEDMp0qPWFqbv5KFSUi29X5KI6WHi84yb02
	euoQwRhlYH8CO/oqZJgAnmTc6b//Dw4pHg5eQQQaidw94eEkC88CzE7Di82ryV3q
	CauJr6aPTGNYTRHzo/HcpIvu3aa7vA57YEiNk9jlJy0H3XNzayocZKhJ5dX3l8Jc
	nsji+3Dzh/Gk16XycEWWANjVAzbF5sT1I90mKp3AyTTjPEaLWIE/JV0Px7SZGBuI
	UA2vHogqwoMWR/dc31rFYp2tqenjIKVQPy72XJPp7H75Y0F8dZLRrSA4ryQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjgnk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:35 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f52adc9895so1412135ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398855; x=1798003655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=;
        b=WJ2IKi8n0TMwevBjcy4ZsVO1A/IoCEzv95tPkmqONSsbwgx12fTVDkQk8lzAswxEpu
         eIZu1uZ9PrAuR08+25sScVjDmayywt1qSN2UGTCifZhNWg6RSb5L4E27oeA2YsST5aIu
         YYLY++IMfBgYfpY/pRe1+JKhpdUVu3gsFWBTP0Uxp1odelRSgfcQ/myjH43xBXVS8bpj
         3NPw3kMJsNgZ9xAMTCI+OUeLRAEiU1u5MwZ+8xHvhZUY4Pjpe5jk19j/S4qpwKsF32DS
         +yNMJ+MZk2IoXdzGvHBxskvjbbupx0m7umMz8RM1YKeyLQlg0XITjmF9w5x9lfd43+GS
         k8Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398855; x=1798003655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o50dK42G3wxwAsvA5ZeY5JkZbHMBallv1DlnX1kHY4A=;
        b=ecwurwATv1w23NX5r738APRa2jWAXPeZFdBhitQ1M1k6AE4eOtVj5Q+FKG8KwbpoNi
         pWCh7fCz5cBuxTBkC+UU64TPDElWtUsZKMeo94jhB+tlJc5HJg24grHFGZ4VLrVhhDoq
         EWkOHsDZyP4aOsGG9K/ZlI9s0vGfduQjU8mgOZ2UEFLdDg3jn88zjxtHuFm+CZmvcilu
         ZY6UU9+wZDk04ndfXFBuZizOMHp7HeKotsc4b0JJ/NnsEvwh3eno3S7CXpKEcc4Cy4p4
         JfnzTUWkx6lJXt7gKmhLjS73hQaSly1PSXKd4B2evhV+dm9f4pTkNeXrdXVFtiTNGvEN
         +5TA==
X-Forwarded-Encrypted: i=1; AL+hErGilGa2Xnjjd+4MYKLLUo6hoQvwNUPiYOOwMFoQGxirs7tjumlBELzGZXGSkQH5qUbZ3bravIpNP5tYEvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECIolxrGYfFF0RY/btv6L5t6edlEyKLBBVmV+kWMpybk0oSark
	usyd961aESmhlso4Mja4glPfJsBPa/+Kd77dIjnHRu0PMqE6UBJtTGVLWqSarIbCCFr7plh6Mh3
	hWoK5R2K/dbprNKe2pUMGZnE623AbVFO3Bn43UmyO71FFmkOeuJ0L1MzO3OE0kafkplo=
X-Gm-Gg: AZFdTZce3613KHGB+rQF1AFupP8X04QdzOCZ1mlzwRVlCE7WVzWwV53uQ02B16Alhon
	PPPEIexXW74lFIV66fV86YGn74cCPnJTFadwIfrfHk4s9Sacct7IBnOdV+sQSEZQBHBx+/szYhU
	5hcVULwHpvYvoo4PMQrULyAnMMr+JxFZBNavHHbUWnKQt13IMe/cHv0avkdLnc4IkhTaie9W3Gl
	9aYCWtT93MAUfobRqFwH1HwBr5kv2Ih0wzaBu7A8jTqA5v0k2bDoXOfDvIlXEwq8vQooljWNM18
	p/bGzjT04d4xLxmDQOshIWll4MCj2YiOPSM0OjStNNvIZL+MqkHWvFA5f8IDx/+5fWfSqWFYMx4
	NDNMxiuYHoOPh+zpkNpNsXGmUKRf+mPgcO2zmCUiGvZkpLNPlr6nX1roUeWKa4bt1TqD2FJ5hoB
	hvkWXXEFInZNwFUv+XXnfXtXwCWEwUo8x8jKaIpyWKF/r+rs8=
X-Received: by 2002:a17:90b:41:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b94c736a08mr803351a91.7.1797398854993;
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b94c736a08mr803326a91.7.1797398854289;
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:34 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] wifi: ath11k: drop CAC RX traffic only on the CAC channel
Date: Wed, 16 Dec 2026 13:27:16 +0800
Message-Id: <20261216052718.796129-6-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-GUID: SkQZ8ehM3E5VRz_u85skx0F8DZ5o39bl
X-Proofpoint-ORIG-GUID: SkQZ8ehM3E5VRz_u85skx0F8DZ5o39bl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX2G2s4lkdt4Rt
 qTHwhxxSFfJIjm3AI6EmdtTrkTzTktp3f4VghvxPAjIwVSubVHYknIqTqwgguecosWYh3hhrYdM
 rOPyJTpa00ttwCMeLI7bL45ExkojdpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX1vHpgZP+p+vM
 G0Nnv4QDpGQJaMVW9wzFq/aU3dwS4WES67yWZquDTL6B4PhEbtABoEu7axY0Hd17Jd+6BVZ9nEg
 4WnRB4JqMnoL4Yb3gmlZmejEVodNRkgPxcxMnryagvgkEzs4gLUmaila3P6FHpbya6z25gwwfkK
 w2YpahQLKrAs/fpbahPsZlLbsDHG1rWkhqVTDWuUYADQzuAjJpepMCgUL1vVcoQOkv5Ei2ZZSRB
 cdJGINldlS4ExE+6b/RyOXYTxxGY4tNTEBDATDjEoz1Ga5swOL74S7I7rrTt4YFgNKg2qowdBFF
 GN+aWPHxbo9OK1r3uY1aUnSLh+71sQ5PYcGh8yBG/Ykv2owAXcdRoPN1rj9AtacB0jRMj5018mR
 HjfZmFLyfE3iAK/htTocZZ+HrwsK63KWlavJMmNXvGdDNM+qb+RhB8U2186RprTcBYOeFCcvsgi
 DuPWgcOO3NkRG/bVm1Q==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b222147 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Ex_f67EiARgg8PTyjsUA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

ath11k currently drops all RX traffic while CAC is running, blocking
the concurrent non-DFS AP.

For devices with support_dual_stations enabled, restrict suppression
to the active CAC frequency. Preserve conservative drops when frequency
cannot be resolved and retain the existing all-RX CAC drop on devices
without this capability.

Use a common descriptor-frequency decision for the normal REO, RX-error
and WBM paths. Drop unknown-frequency frames before RX processing rather
than using the radio-wide fallback channel to identify concurrent traffic.

Filter management frames using the final RX status frequency after band
resolution. For 2.4 GHz and 5 GHz this is derived from the channel
number, so filtering does not require firmware to populate chan_freq
outside the 6 GHz band.

Allow TX-power queries for non-CAC vifs on devices with
support_dual_stations enabled, while blocking queries for the vif
performing CAC. Preserve the radio-wide guard on devices without this
capability. The firmware power measurement remains pdev-wide.

Discard remaining buffers when dropping a multi-buffer MSDU. Share the
normal REO continuation-chain cleanup with coalescing allocation failures,
where the caller retains ownership of the first buffer. In the
WBM NULL-queue error path, reuse the scatter cleanup based on MSDU length
and error source/code rather than the continuation flags available in
the normal REO path. Keep fragment and single-buffer handling unchanged.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.c  |  17 +++
 drivers/net/wireless/ath/ath11k/core.h  |   1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 134 ++++++++++++++++++------
 drivers/net/wireless/ath/ath11k/mac.c   |   9 +-
 drivers/net/wireless/ath/ath11k/wmi.c   |  12 ++-
 5 files changed, 136 insertions(+), 37 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f4..4400a429015f 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -24,6 +24,23 @@ EXPORT_SYMBOL(ath11k_debug_mask);
 module_param_named(debug_mask, ath11k_debug_mask, uint, 0644);
 MODULE_PARM_DESC(debug_mask, "Debugging mask");
 
+bool ath11k_core_is_cac_freq(struct ath11k *ar, u32 freq)
+{
+	u32 cac_center_freq1;
+	u32 cac_freq;
+
+	if (!freq || !test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+		return false;
+
+	cac_freq = READ_ONCE(ar->cac_freq);
+	cac_center_freq1 = READ_ONCE(ar->cac_center_freq1);
+
+	if (freq == cac_freq)
+		return true;
+
+	return cac_center_freq1 && freq == cac_center_freq1;
+}
+
 static unsigned int ath11k_crypto_mode;
 module_param_named(crypto_mode, ath11k_crypto_mode, uint, 0644);
 MODULE_PARM_DESC(crypto_mode, "crypto mode: 0-hardware, 1-software");
diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 1c394de8b365..770064dae718 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -1296,6 +1296,7 @@ int ath11k_core_suspend(struct ath11k_base *ab);
 int ath11k_core_suspend_late(struct ath11k_base *ab);
 void ath11k_core_pre_reconfigure_recovery(struct ath11k_base *ab);
 bool ath11k_core_coldboot_cal_support(struct ath11k_base *ab);
+bool ath11k_core_is_cac_freq(struct ath11k *ar, u32 freq);
 
 const struct firmware *ath11k_core_firmware_request(struct ath11k_base *ab,
 						    const char *filename);
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 707db7c73be2..85fcd1fb7724 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -1553,6 +1553,41 @@ static bool ath11k_dp_rx_parse_pkt_freq(u32 rx_metadata,
 	return false;
 }
 
+static u32 ath11k_dp_rx_get_pkt_freq(u32 rx_metadata)
+{
+	enum nl80211_band band;
+	u32 freq;
+
+	if (!ath11k_dp_rx_parse_pkt_freq(rx_metadata, &band, &freq))
+		return 0;
+
+	return freq;
+}
+
+static u32 ath11k_dp_rx_h_pkt_freq(struct ath11k_base *ab,
+				   struct hal_rx_desc *desc)
+{
+	u32 rx_metadata;
+
+	rx_metadata = ath11k_dp_rx_h_msdu_start_freq(ab, desc);
+	return ath11k_dp_rx_get_pkt_freq(rx_metadata);
+}
+
+static bool ath11k_dp_rx_cac_drop(struct ath11k *ar,
+				  struct hal_rx_desc *desc)
+{
+	u32 freq;
+
+	if (likely(!test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)))
+		return false;
+
+	if (!ar->ab->hw_params.support_dual_stations)
+		return true;
+
+	freq = ath11k_dp_rx_h_pkt_freq(ar->ab, desc);
+	return !freq || ath11k_core_is_cac_freq(ar, freq);
+}
+
 static
 struct htt_ppdu_stats_info *ath11k_dp_htt_get_ppdu_desc(struct ath11k *ar,
 							u32 ppdu_id)
@@ -1786,6 +1821,24 @@ void ath11k_dp_htt_htc_t2h_msg_handler(struct ath11k_base *ab,
 	dev_kfree_skb_any(skb);
 }
 
+static void ath11k_dp_rx_drop_msdu_chain(struct sk_buff_head *msdu_list,
+					 struct sk_buff *msdu)
+{
+	struct ath11k_skb_rxcb *rxcb;
+	bool is_continuation;
+
+	while (msdu) {
+		rxcb = ATH11K_SKB_RXCB(msdu);
+		is_continuation = rxcb->is_continuation;
+
+		dev_kfree_skb_any(msdu);
+		if (!is_continuation)
+			return;
+
+		msdu = __skb_dequeue(msdu_list);
+	}
+}
+
 static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 				      struct sk_buff_head *msdu_list,
 				      struct sk_buff *first, struct sk_buff *last,
@@ -1832,15 +1885,7 @@ static int ath11k_dp_rx_msdu_coalesce(struct ath11k *ar,
 	space_extra = msdu_len - (buf_first_len + skb_tailroom(first));
 	if (space_extra > 0 &&
 	    (pskb_expand_head(first, 0, space_extra, GFP_ATOMIC) < 0)) {
-		/* Free up all buffers of the MSDU */
-		while ((skb = __skb_dequeue(msdu_list)) != NULL) {
-			rxcb = ATH11K_SKB_RXCB(skb);
-			if (!rxcb->is_continuation) {
-				dev_kfree_skb_any(skb);
-				break;
-			}
-			dev_kfree_skb_any(skb);
-		}
+		ath11k_dp_rx_drop_msdu_chain(msdu_list, __skb_dequeue(msdu_list));
 		return -ENOMEM;
 	}
 
@@ -2656,12 +2701,13 @@ static void ath11k_dp_rx_process_received_packets(struct ath11k_base *ab,
 	}
 
 	ar = ab->pdevs[mac_id].ar;
-	if (unlikely(test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))) {
-		__skb_queue_purge(msdu_list);
-		return;
-	}
 
 	while ((msdu = __skb_dequeue(msdu_list))) {
+		if (unlikely(ath11k_dp_rx_cac_drop(ar, (void *)msdu->data))) {
+			ath11k_dp_rx_drop_msdu_chain(msdu_list, msdu);
+			continue;
+		}
+
 		ret = ath11k_dp_rx_process_msdu(ar, msdu, msdu_list, &rx_status);
 		if (unlikely(ret)) {
 			ath11k_dbg(ab, ATH11K_DBG_DATA,
@@ -3794,12 +3840,12 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 		goto exit;
 	}
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
+	rx_desc = (struct hal_rx_desc *)msdu->data;
+	if (unlikely(ath11k_dp_rx_cac_drop(ar, rx_desc))) {
 		dev_kfree_skb_any(msdu);
 		goto exit;
 	}
 
-	rx_desc = (struct hal_rx_desc *)msdu->data;
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, rx_desc);
 	if ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE) {
 		hdr_status = ath11k_dp_rx_h_80211_hdr(ar->ab, rx_desc);
@@ -3938,16 +3984,26 @@ int ath11k_dp_process_rx_err(struct ath11k_base *ab, struct napi_struct *napi,
 	return tot_n_bufs_reaped;
 }
 
-static void ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
-					     int msdu_len,
+static bool ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
+					     struct sk_buff *msdu,
 					     struct sk_buff_head *msdu_list)
 {
+	struct hal_rx_desc *desc = (struct hal_rx_desc *)msdu->data;
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	u32 hal_rx_desc_sz = ar->ab->hw_params.hal_desc_sz;
 	struct sk_buff *skb, *tmp;
-	struct ath11k_skb_rxcb *rxcb;
+	u16 msdu_len;
 	int n_buffs;
 
-	n_buffs = DIV_ROUND_UP(msdu_len,
-			       (DP_RX_BUFFER_SIZE - ar->ab->hw_params.hal_desc_sz));
+	if (rxcb->is_frag)
+		return false;
+
+	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, desc);
+	if (msdu_len + hal_rx_desc_sz <= DP_RX_BUFFER_SIZE)
+		return false;
+
+	msdu_len -= DP_RX_BUFFER_SIZE - hal_rx_desc_sz;
+	n_buffs = DIV_ROUND_UP(msdu_len, DP_RX_BUFFER_SIZE - hal_rx_desc_sz);
 
 	skb_queue_walk_safe(msdu_list, skb, tmp) {
 		rxcb = ATH11K_SKB_RXCB(skb);
@@ -3960,6 +4016,21 @@ static void ath11k_dp_rx_null_q_desc_sg_drop(struct ath11k *ar,
 			n_buffs--;
 		}
 	}
+
+	return true;
+}
+
+static void ath11k_dp_rx_wbm_cac_drop(struct ath11k *ar,
+				      struct sk_buff *msdu,
+				      struct sk_buff_head *msdu_list)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+
+	if (rxcb->err_rel_src == HAL_WBM_REL_SRC_MODULE_REO &&
+	    rxcb->err_code == HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO)
+		ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu, msdu_list);
+
+	dev_kfree_skb_any(msdu);
 }
 
 static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
@@ -3975,12 +4046,8 @@ static int ath11k_dp_rx_h_null_q_desc(struct ath11k *ar, struct sk_buff *msdu,
 
 	msdu_len = ath11k_dp_rx_h_msdu_start_msdu_len(ar->ab, desc);
 
-	if (!rxcb->is_frag && ((msdu_len + hal_rx_desc_sz) > DP_RX_BUFFER_SIZE)) {
-		/* First buffer will be freed by the caller, so deduct it's length */
-		msdu_len = msdu_len - (DP_RX_BUFFER_SIZE - hal_rx_desc_sz);
-		ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu_len, msdu_list);
+	if (ath11k_dp_rx_null_q_desc_sg_drop(ar, msdu, msdu_list))
 		return -EINVAL;
-	}
 
 	rx_attention = ath11k_dp_rx_get_attention(ar->ab, desc);
 	if (!ath11k_dp_rx_h_attn_msdu_done(rx_attention)) {
@@ -4164,6 +4231,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 	struct hal_srng *srng;
 	struct sk_buff *msdu;
 	struct sk_buff_head msdu_list[MAX_RADIOS];
+	struct sk_buff_head *msdus;
 	struct ath11k_skb_rxcb *rxcb;
 	u32 *rx_desc;
 	int buf_id, mac_id;
@@ -4258,14 +4326,18 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		}
 
 		ar = ab->pdevs[i].ar;
+		msdus = &msdu_list[i];
 
-		if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-			__skb_queue_purge(&msdu_list[i]);
-			continue;
-		}
+		while ((msdu = __skb_dequeue(msdus)) != NULL) {
+			rxcb = ATH11K_SKB_RXCB(msdu);
 
-		while ((msdu = __skb_dequeue(&msdu_list[i])) != NULL)
-			ath11k_dp_rx_wbm_err(ar, napi, msdu, &msdu_list[i]);
+			if (unlikely(ath11k_dp_rx_cac_drop(ar, rxcb->rx_desc))) {
+				ath11k_dp_rx_wbm_cac_drop(ar, msdu, msdus);
+				continue;
+			}
+
+			ath11k_dp_rx_wbm_err(ar, napi, msdu, msdus);
+		}
 	}
 	rcu_read_unlock();
 done:
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index cdd0b4a1d931..2546112c7961 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -4132,6 +4132,7 @@ static int ath11k_mac_handle_get_txpower(struct ath11k *ar,
 					 struct ieee80211_vif *vif,
 					 int *dbm)
 {
+	struct ath11k_vif *arvif = ath11k_vif_to_arvif(vif);
 	struct ath11k_base *ab = ar->ab;
 	struct ath11k_fw_stats_pdev *pdev;
 	int ret;
@@ -4144,10 +4145,12 @@ static int ath11k_mac_handle_get_txpower(struct ath11k *ar,
 	 */
 	lockdep_assert_held(&ar->conf_mutex);
 
-	/* Firmware doesn't provide Tx power during CAC hence no need to fetch
-	 * the stats.
+	/*
+	 * Avoid firmware power queries for vifs in CAC. Keep the radio-wide
+	 * guard on hardware without dual-channel support.
 	 */
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags))
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags) &&
+	    (!ab->hw_params.support_dual_stations || arvif->cac_running))
 		return -EAGAIN;
 
 	ret = ath11k_mac_get_fw_stats(ar, ar->pdev->pdev_id, 0,
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 3c423bbaa574..958050a17c8a 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -7658,9 +7658,8 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 		goto exit;
 	}
 
-	if ((test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) ||
-	    (rx_ev.status & (WMI_RX_STATUS_ERR_DECRYPT |
-	    WMI_RX_STATUS_ERR_KEY_CACHE_MISS | WMI_RX_STATUS_ERR_CRC))) {
+	if (rx_ev.status & (WMI_RX_STATUS_ERR_DECRYPT |
+	    WMI_RX_STATUS_ERR_KEY_CACHE_MISS | WMI_RX_STATUS_ERR_CRC)) {
 		dev_kfree_skb(skb);
 		goto exit;
 	}
@@ -7698,6 +7697,13 @@ static void ath11k_mgmt_rx_event(struct ath11k_base *ab, struct sk_buff *skb)
 		status->freq = ieee80211_channel_to_frequency(rx_ev.channel,
 							      status->band);
 
+	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags) &&
+	    (!ab->hw_params.support_dual_stations ||
+	     !status->freq || ath11k_core_is_cac_freq(ar, status->freq))) {
+		dev_kfree_skb(skb);
+		goto exit;
+	}
+
 	status->signal = rx_ev.snr + ATH11K_DEFAULT_NOISE_FLOOR;
 	status->rate_idx = ath11k_mac_bitrate_to_idx(sband, rx_ev.rate / 100);
 
-- 
2.25.1

