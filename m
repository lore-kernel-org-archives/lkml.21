Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009437;
	b=qOyOe6OBxoCiUkivUd7+/XxNNLPKj3wvWCaUifsvkgMiZm3tvg8sZ6dgFM27x9E6tUqo
	 LB2xcxHJLKA4PQqCTkwQOge7IBRVhGtj5CdJ1vn55qB4WMh/emmJ2lYs4ZBmLm6eFzPhi
	 Ge9H9HKfpIyaE3S30dwRNYUuRa2Xki6JUm9jh4aIm5VNCm4vJjPcRrUGTOClVtPw0oNg7
	 EhCIoPIQ6su1VjsbwDwsr0tRYxjKnFgz9cv/XDQvFBCVVJpeKv6Gw/OmQ0815j5YenARQ
	 PFjA5BeI7TFK5C3ZnoG7dejPc++52Us1KzSyoDZjAKqSPkJ0phFdS/xNiTAqzOIc7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
	b=BPHbjh9EoxpIwwCyzJksLieieyGdI1FrEBazH4mf4tcWdrvIPa+6bhHc6Nz+W7kLU2Xp
	 uVNr11Qr30ZmDeFsmavwQmdOx1ub7gvm1by7wPn/RwOMrdtnl9L5nDiCFZB4YGaGVLuCA
	 GgBbQUdiBBxNTpl3yT0xJhwvA/2YKPf4tXylopCNJSaH4bE+bprlrE9EZ/PxoFE4J5ijn
	 t7uxTsbgg61q9+qWj1rG0CHA3SPcafxhUUlnkDB7+CjD/knAicWfncjen0IKEax3jUIFT
	 BpeXPhMPtqJKvwRrp2OH+8AGS3SwjnzePhN1E816X8iue0cCvuKEoaNJDlo9hCK9oZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cyl8/4fr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhmhnyta;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3EE606A6A8
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F3EE606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cyl8/4fr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bhmhnyta
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41IBf298456
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZiGjkaFmJSa
	byqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=; b=cyl8/4frnMUrWOVplS+I2aMTFj3
	6CCI1CSxE9DopxpQcihiA5Hhrki6fEg2SXLkNHpMKZNONeCSnNZW/xthxEM+NGmH
	ATHOyGGgQzgGXD6+z24r/3Dx8IF1bpEJe+5MGW1RkHaRQXicufMXD2KvrFunsBji
	plxrvm7mVmT2eTxkRrMeKWOr1oSzSnVtsxG6u7WbzWDZVJDCEHgAUEn5yHl2kV75
	BJjmntfeeIdbG6kVqd28S2pFLyX6XRceCkiwnxe+ZI1eaUFWCgAtaqPBkh7a8PP8
	RIb4KwDpFs2RnbRyd+de3s+ygQerEGA01Uttj0UiLmXr5hXg1wCzjdVsT9g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30bpwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:54 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f78875d311so6589995ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009434; x=1798614234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=bhmhnytaW2gW1fCvjV0USmT+UNMbvcq8y3yVFP6W9ks5elCcBne9EawnTtYaoMCQJb
         3gyK9DgES3sh9azaEO1+ySySuDZfbRnbLhOp4eSvoqNBK8WCVKVBpDFDIUPdYqXKqilA
         ExHHiaj0RVcjM6v8IUV0R6bnvkPW8Rq2K3OzUp+vtbUcLjMLPMX7cZtq6UcMECBQDNfS
         IziTgN6FcGYsKLwsPTnbblSoJSFvyN2UqnylnbrGIs27hKeIpsBq+7K0FoSBWew3gtv/
         Fyxlby6rHS3kZPypVIeW85KfAziI4siWE0VS/Xx4ZQ9vqqjLy62aPqXAGb66kapV4c3y
         TEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009434; x=1798614234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiGjkaFmJSabyqpv6uNNrmyQO4GtJTLCqeHkyf0amrI=;
        b=U34p8OWIRB+lQ7Pwqm/lzCH6SiKxx5ENY5KaLEpWHu79zcY62mKGDX+J1VyzekSW+Y
         FLZwyAcOP5uzmoFLsd63LjyJQH7BrRwEUbnts9/KRtlc6+ZB49M+3aif861rhothTDiT
         bzPZpFdYVb6x0/wkhQya7GkzsoartIcUkSowUXVXHZ2hN8OV3EPjsi0lrbIETPhvh6Il
         D1OkuhbJWaz4vm7K/i0+4Gifsc2lS3WZNCYdP8Qr0s5NO5iP+oiwwOENakGSWF56sNl0
         BBiOawdAUYPHSEAJEoAahY5WSolc/zfbnfYjzGGs+b7Rr8RQfClJvvOr83Odl0dIXzzK
         tWXQ==
X-Forwarded-Encrypted: i=1; AL+hErFYBpgASnLbvRx+GT3xI7GXJ5o+YwnKjbJRB10NQW5XZnYQX2Lvcn1866YE1MAYKZoz9cPT2O3gUKsIG8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrzEqzq786kxZi0VHHlp0rW1YmhOJYwr1fTGU4AWe8G6WtBnAq
	Sqa4kFPKmBj414BHvqhCSIyQXGUdRlp67OFxLlkyvWmKGriNroxUoXfnBmybVyF00+85WW50778
	rcdxpiTqbi9OTmCDcdtXHbQkumCv6i20jCNsvdnQsUPh7sIIpRuwVmKe7x2MWwEdM+is=
X-Gm-Gg: AZFdTZeFezrNAzfZWn8tXjpnAsyr0htT7spgqUysqB9qOfKKXRshMy7l6qdSzGs5mSb
	tlGlTEz/vKhOmPXw+OIm1B74vazhaSxf3rqjRn3GRHlz/Yc1Q9+cvM7Gbujp91f11aBlW5h8INO
	SJwT1hZ6L9okaDGttunkh74UjRX/7HGpLlOgKanJujD8wqpb47KiUFxZ2e6TQFekVWaBM4K1t4a
	YDw3+1DO0UWyyWAXlXWW1FjiHHvmQF2iC5RG6vetM5/gwqnrtuGbpIPydDf8OrIlerErVYQ+CAv
	T4BbWuDD3yziH4Nm5a0XnilKkA9qoWXpl785dLote01PR0IQI8oC1MSDcbZc9S53FoCkVroo05j
	iAr6X3XsFDcZjr1j/qPQnvYhRDP7iaHUPdZPTTxAUyPoiTT0V+NXdoGBkz4ARExSvh837Amjo0w
	S3a1l4jHuPqmLggFrVO6YpO/+V4BbhLdKQ9AhJHwq9B0j9nV0=
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44569235ad.53.1798009433384;
        Tue, 22 Dec 2026 23:03:53 -0800 (PST)
X-Received: by 2002:a17:903:9cc:b0:2f4:f8ec:3501 with SMTP id d9443c01a7336-2f772372536mr44568945ad.53.1798009432837;
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:52 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/7] wifi: ath11k: track CAC per-vif and scope radar event by chanctx
Date: Wed, 23 Dec 2026 15:03:36 +0800
Message-Id: <20261223070339.2177493-5-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 2RAsQvCR1sbF4kzqyT6BzjuJc_kfG8W3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXyHiee+9X0cGY
 dufl4fbj1bqTJLbeIgHZF4yunAZ98UdJ3qzXHHvBMWPXBNa0RspnKK6jebcTQSA5H9SmZhoYQ4X
 sHxxs42LftoiJFwfwWg5G+m9lbewJvk=
X-Proofpoint-GUID: 2RAsQvCR1sbF4kzqyT6BzjuJc_kfG8W3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX1kHULLWHKL2r
 OwuyXacvk2boGTJ/zZOXSQqH3KUVL9u2RZRaMxLzajRXqQBJ1ABsGVl3Bn3FXRp6wWDNjXYBkyG
 U5JySKcauvf6/xGXG/8cwDpatQ902hOULrwcA3hG/lOde7utnVI08QSwHuWjdzEJcaarqozu8SY
 X/q+dlI5qawu0lGcit6ykcdRtF0N8cfdvMPoQmchytGfhQoWm8y7sCCeOyOcqTqedLuOhcaLMhH
 SXcBh3P9Ho7VXUUSYHJ+FcONg2X0Y0KAlq5AKl3R169skT3akOY+Qjl/bjA5P0NI4jjWn3bGOHy
 lJybS5dE9gE9U+SRec/g6iWld/bSP5Z5wCBl3odza7vjGjlI8aavefkeIfJngjPkg0VT0mGXxxE
 0hKg7OHSCNKw5ijb+uui1IMh0PLjjLy35IU0tafgp8nxvb3sqAPoH686fZnS05spmZt8Pu4vsag
 RnmiDkLtpH0maAOwqiw==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b725a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=n_33hBtnXxt0KsiDOsMA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

When a DFS AP runs CAC, ath11k suppresses RX traffic across the entire
radio. This blocks a concurrent non-DFS AP on another channel. Stopping
an unrelated interface can also clear CAC suppression before the check
completes. Radar notifications are likewise sent to all channel
contexts, disrupting APs on unaffected channels.

Associate CAC state with the AP performing it and retain its operating
channel. Starting or stopping another interface must not alter that
state. Keep CAC ownership tied to the AP's start and stop lifetime,
including failed stop attempts. This provides the channel information
needed to suppress RX traffic on the CAC channel without blocking the
concurrent AP.

Deliver radar notifications to the interfaces using the radar-enabled
channel context. Keep the global notification as a fallback when no such
context exists.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/core.h |  4 +++
 drivers/net/wireless/ath/ath11k/mac.c  | 50 +++++++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 +++++++++++++--
 3 files changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 145b8905cfa9..1c394de8b365 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -395,9 +395,11 @@ struct ath11k_vif {
 
 	bool is_started;
 	bool is_up;
+	bool cac_running;
 	bool ftm_responder;
 	bool spectral_enabled;
 	bool ps;
+	struct cfg80211_chan_def ap_chandef;
 	u32 aid;
 	u8 bssid[ETH_ALEN];
 	struct cfg80211_bitrate_mask bitrate_mask;
@@ -691,6 +693,8 @@ struct ath11k {
 	} mac;
 
 	unsigned long dev_flags;
+	u32 cac_freq;
+	u32 cac_center_freq1;
 	unsigned int filter_flags;
 	unsigned long monitor_flags;
 	u32 min_tx_power;
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 1a237adaa37d..cdd0b4a1d931 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6758,6 +6758,33 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	return ret;
 }
 
+static void ath11k_mac_recalc_cac_state(struct ath11k *ar)
+{
+	const struct cfg80211_chan_def *cac_chandef;
+	struct ath11k_vif *arvif;
+	u32 cac_center_freq1 = 0;
+	u32 cac_freq = 0;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	list_for_each_entry(arvif, &ar->arvifs, list) {
+		if (!arvif->cac_running)
+			continue;
+
+		cac_chandef = &arvif->ap_chandef;
+		cac_freq = cac_chandef->chan->center_freq;
+		cac_center_freq1 = cac_chandef->center_freq1;
+		break;
+	}
+
+	WRITE_ONCE(ar->cac_freq, cac_freq);
+	WRITE_ONCE(ar->cac_center_freq1, cac_center_freq1);
+	if (cac_freq)
+		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	else
+		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+}
+
 static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 {
 	struct ath11k *ar = hw->priv;
@@ -6773,7 +6800,6 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
 
-	clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
 	ar->state = ATH11K_STATE_OFF;
 	mutex_unlock(&ar->conf_mutex);
 
@@ -7664,6 +7690,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	if (!restart)
 		ar->num_started_vdevs++;
 
+	if (arvif->vdev_type == WMI_VDEV_TYPE_AP)
+		arvif->ap_chandef = *chandef;
+	else
+		memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
+
 	ath11k_dbg(ab, ATH11K_DBG_MAC,  "vdev %pM started, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
 
@@ -7673,9 +7704,11 @@ ath11k_mac_vdev_start_restart(struct ath11k_vif *arvif,
 	 * during CAC.
 	 */
 	/* TODO Set the flag for other interface types as required */
-	if (arvif->vdev_type == WMI_VDEV_TYPE_AP && ctx->radar_enabled &&
-	    cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef)) {
-		set_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+	arvif->cac_running = arvif->vdev_type == WMI_VDEV_TYPE_AP &&
+			     ctx->radar_enabled &&
+			     cfg80211_chandef_dfs_usable(ar->hw->wiphy, chandef);
+	ath11k_mac_recalc_cac_state(ar);
+	if (arvif->cac_running) {
 		dfs_cac_time = cfg80211_chandef_dfs_cac_time(ar->hw->wiphy,
 							     chandef);
 		ath11k_dbg(ab, ATH11K_DBG_MAC,
@@ -7720,15 +7753,16 @@ static int ath11k_mac_vdev_stop(struct ath11k_vif *arvif)
 	ar->num_started_vdevs--;
 	ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "vdev %pM stopped, vdev_id %d\n",
 		   arvif->vif->addr, arvif->vdev_id);
+	memset(&arvif->ap_chandef, 0, sizeof(arvif->ap_chandef));
 
-	if (test_bit(ATH11K_CAC_RUNNING, &ar->dev_flags)) {
-		clear_bit(ATH11K_CAC_RUNNING, &ar->dev_flags);
+err:
+	if (arvif->cac_running) {
+		arvif->cac_running = false;
+		ath11k_mac_recalc_cac_state(ar);
 		ath11k_dbg(ar->ab, ATH11K_DBG_MAC, "CAC Stopped for vdev %d\n",
 			   arvif->vdev_id);
 	}
 
-	return 0;
-err:
 	return ret;
 }
 
diff --git a/drivers/net/wireless/ath/ath11k/wmi.c b/drivers/net/wireless/ath/ath11k/wmi.c
index 38c91b92ad6b..3c423bbaa574 100644
--- a/drivers/net/wireless/ath/ath11k/wmi.c
+++ b/drivers/net/wireless/ath/ath11k/wmi.c
@@ -8449,9 +8449,21 @@ ath11k_wmi_pdev_csa_switch_count_status_event(struct ath11k_base *ab,
 	kfree(tb);
 }
 
+static void
+ath11k_wmi_radar_chanctx_iter(struct ieee80211_hw *hw,
+			      struct ieee80211_chanctx_conf *conf,
+			      void *data)
+{
+	struct ieee80211_chanctx_conf **radar_conf = data;
+
+	if (conf->radar_enabled && !*radar_conf)
+		*radar_conf = conf;
+}
+
 static void
 ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff *skb)
 {
+	struct ieee80211_chanctx_conf *radar_conf = NULL;
 	const void **tb;
 	const struct wmi_pdev_radar_ev *ev;
 	struct ath11k *ar;
@@ -8491,10 +8503,20 @@ ath11k_wmi_pdev_dfs_radar_detected_event(struct ath11k_base *ab, struct sk_buff
 	ath11k_dbg(ar->ab, ATH11K_DBG_REG, "DFS Radar Detected in pdev %d\n",
 		   ev->pdev_id);
 
-	if (ar->dfs_block_radar_events)
+	if (ar->dfs_block_radar_events) {
 		ath11k_info(ab, "DFS Radar detected, but ignored as requested\n");
-	else
-		ieee80211_radar_detected(ar->hw, NULL);
+		goto exit;
+	}
+
+	ieee80211_iter_chan_contexts_atomic(ar->hw,
+					    ath11k_wmi_radar_chanctx_iter,
+					    &radar_conf);
+	if (!radar_conf)
+		ath11k_warn(ab,
+			    "radar event freq %u has no radar-enabled chanctx, falling back to global radar notification\n",
+			    ev->chan_freq);
+
+	ieee80211_radar_detected(ar->hw, radar_conf);
 
 exit:
 	rcu_read_unlock();
-- 
2.25.1

