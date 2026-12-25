Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173435;
	b=xn90kEgN2O3+s68iA0FCC/csn9qA2BiL+7OJpifQs5E8xNUsKMVa7QRMdeCNMygrVzYv
	 nsNJK9/0B3YuSeKCJwcSMoFclYP17NKPQsa5EVx740ahVtcLAkyXF9h9b45e5mqjOHSf5
	 Y6zlrfP6nhpLi8bPS5SqO6W4Ut/vOVMrRFSJK/ge/H/BhNqzDjqOC2SzzWNqN9l7hqxv2
	 jZUaoFIvKQiLae6jBZf43b7c4gIHkjrWZcLDG3FoLOe5XveqdMHy/f2LByN1pLAtFC2bn
	 6qXmGmu8igZSw17lmiPTiugkM9ak72tDEVUxHgs49wgBKdCN1411qvwA/jSax4uFLHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173435;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=;
	b=Pve1JbrNxT91CZA2ixqXvr4EEY7Xg+DiR75AVS9dmbn0lVo6Ovpx9JkWm0H/MRVLtFkF
	 hjUMBiVcCiKA9OauftEwQ0hOermgPuxwm+Jr7AbQfC5+b+GGwp2dJ7p6V5K7WXYO7csVy
	 uLRZUlSJoe/ZQE0g3Jaubv8E08/Wope+Q407POXr1tUvO4+/F6CDgiZcu1nkVWlPwrHNp
	 CAsUG1Bw+x+pGF8PNp9G73Fln6qboVaxaw9shGNE7MRb9yZz4VEgjcD9kgRf8TEyi7Eb3
	 +ZG7iF0oX4XEUn2Q+yElW6l6bXxcTva7Qf8MtF5rsF8jZF2EWrlJovj7akw2xtcxpXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHjAUrfy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqjPSLg7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B649F606A334
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B649F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bHjAUrfy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqjPSLg7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41vG93656174
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bNY2fp7RY4M
	enei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=; b=bHjAUrfyoV7hl7c9oKPURmtDv8s
	rsFLiE+bcNpihYTXI0c6GZ80GCQ3spv34/Ul4zTf4bBqhdA5PdzsWiW9+FES/C/S
	VpPBsONmsRSHlXB87MO8HLdEQa95ECTE0ybTHAOka/dMMzcV1bcpdo7S9MeUZ3pS
	gIoOAxXxhTuJoAzgScXOzz0e/yMmtF4/H+SuSKOKST9X2VVGwSaGV1ZjU3C1LtH5
	jt8c+Y1b2iikQ2vuwEPOPdlXOV5I3EAutqkfs8eovyAf7ydLGUUIDIMjz33P+QMl
	jI2xMe+SMZ8ZCEhOcQLBj6Wfdf1pex42et2WkCgv9w7XHamI3o0O2AqbO2Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js86b96f8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:37:13 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso2033069a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 20:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173433; x=1798778233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=;
        b=UqjPSLg7dQLEm+oJOaCZFH6aQXsz4wcda8ej1VRpcm8NAoLa31s0nWdiM+ryVBobaX
         RWeRO64l+66ggxPZgzq7toO1PD+pNa/zMhWZ+VPSQBBU03sjcFtcUkAt8tXByfc19wEB
         5nqx7DjSE0KlVVBKTqVvu9nORJ9ZpDX3KC7cFOFCDh2+LiCa6V+apS1tWNmuG2vEKGB8
         HByeWqjiDK9hg/YTpjBeEmreJ4DHtvztEFmi0Ev+rQgmW9HPyzuUcytelt41hc4Ah+te
         Lb49ta4c4WsT8X76OX2lszqEvCLu1z3wFT9XJiKM1UsUnMcC4llm9LoQPTyvA2vRmu8/
         zHCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173433; x=1798778233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNY2fp7RY4Menei0UqUXLlExPnHaZ6x5kv1mAB0O7mc=;
        b=lHF9pkeSQ2QnWLBMop1IHThKYF/I8Y798BKWSXaGAub5DcxAk86CoYkvwJXmrgNM1m
         CdZBAAoW/DUo3LTwPTP96AMRoUWH292+K7KS/sroXuWKl6V3sXdYHmADMeJzyMIDqRsC
         Ik/4AqmYIcu/wjtkbISYyhuK1EMcBMZRjAr3QJPz92T3tumKR+kUwu2t+H3+AWsAzK19
         /qwEJys0kHbE24G8wR6xZvQzKTEV+1h0tUIakMVPA+pIvhm8jyAMHJDOMhVhZ75zc2sd
         PeeLu6XMX579WhkCBqeCtolkau7H/doOplXdzEzRZSf6aolrF8B3+q/x4kZRouf3aKIV
         n/pw==
X-Forwarded-Encrypted: i=1; AL+hErGpIHRbd9nT+nbepgD4qOvSd1I/LQ0L3qajlJzsfWkdTvhR8YzeNtQOKukaJ8V3jMpaiVo96ijA3KkNYS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp/4IbHBXgwHDas3rQMBhQaHDKRETRUmu/WyPNw8dL6kyuZDty
	DYwitPP2/UcG8VeFCpGN3ALPSi1wTOksVUkrFGgBvN1977JA3otTr3mQa0qEowkx2JpWCizzYoH
	A/BTCNAvl4YmJlEfAPhcUyUgk661o00cgBl06ZVlCga5GVU50BYSCXqcxVDqcJxQgnQY=
X-Gm-Gg: AZFdTZcT3OOFSk4EK6TdLDcUFvbLsS/mcv2nkWTJFHkLWq28bcjpQTDBDCsgNHXJtnb
	XWWUljIGuaiY+zRtgouzmvyL8gWFJywH2y4ncBO5U/cZCAeKiAyLwHtwGiyarBED9KrUE33xBgr
	Gi3nIk0Zn8WUm8VGWzLjbbKq5mB72hg7wGxFG4rBoqFk4+5G1tjzMJK+fvUwB1+5ScD+zdTZJTB
	eKmkTJBHW6PUMP6bXQgSNN3lF5+WfB2bPkRnaHgv6x6ItYUh4rJkykFDlbWmQCYK2My7DeQSJ8J
	rzGY0XaKDszjV8WYZfgnzxWwTHy+L1m6Tdfy6iMDFg4mwf70m/6Fg04VLVKHd3M5n/L+xw4ZnV7
	0p5CXbroKSBsZU8Pb/Tkw8E+3ShH3nA0dz9dp71SfvOyMeDTHLejtVNXua5mXOqgZmJ6tdvgY5k
	oE3UcMdDFZrmod3y5XDymP7WWctZMyXiCuTjZuKkNAfA==
X-Received: by 2002:a05:6a21:9191:b0:42d:5e45:b2b0 with SMTP id adf61e73a8af0-430dd035c24mr11627013637.19.1798173433074;
        Thu, 24 Dec 2026 20:37:13 -0800 (PST)
X-Received: by 2002:a05:6a21:9191:b0:42d:5e45:b2b0 with SMTP id adf61e73a8af0-430dd035c24mr11626983637.19.1798173432542;
        Thu, 24 Dec 2026 20:37:12 -0800 (PST)
Received: from Z2-SFF-G9-MQ.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce457d9a571sm4382275a12.24.2026.12.24.20.37.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:37:12 -0800 (PST)
From: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
To: jjohnson@kernel.org
Cc: ath12k@lists.infradead.org, linux-wireless@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
Subject: [PATCH ath-next v4 1/7] wifi: ath12k: add WMI response handling for MLO link set active command
Date: Fri, 25 Dec 2026 12:36:58 +0800
Message-Id: <20261225043704.3915154-2-miaoqing.pan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
References: <20261225043704.3915154-1-miaoqing.pan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX0udEpfy1BcpQ
 pHbfMrrGW3+Mtaj5m4zkxeVpdNeyF/WPE7s+khMtKWa1oQD8OkW6q8xrgPGy/FVdVLPZvG03AAd
 5pse+T/kySR4mPsS6w1iXCALX4rl8kc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX6LPdkpA2VAVZ
 /i8sD5FwWzNVYJHJDRc5kaSqUkUl2Yel0BzV5VNnK3mho2f0d5mke7/kexJ5/g9XNcfr0EhIx+9
 n/1EOFR9du9N7NdwEGKCnmSadTAOpVCwWujOFqrjCZxN85BjYCxuo7+E72yHISHoehI6JOaVV3w
 +sq6vKoznRsOOou11KmBKIRzFCzTJ2/T1tOtZDoCjgEz/LCWC8DGQliKDRPP2T/+b/wLx3Y9GC3
 eO6aFRDLdElPX2P5oStS4vQPpOTNyKUHJfk0utlsFFBIHyJFAAsy2F9cuLbAEcqnDcA0Hc9Zuz/
 KYZk61NfBO5qCzQA0cOpT4RAtGyGR9cDA8JGQRWD3XuVjuNwVHuEvtIBPcN1MxoIuiJ/H+snYxs
 ooCpw5adT7TH0ub8gndEyf2fOW6KqD4pa8DhIjs13jepEBAELtgGSrjqB9mJjOEfFlRnXqhbn3S
 ipIErLPs2UrLIgZdESg==
X-Proofpoint-ORIG-GUID: rSrs6-0Y5Us82-RSMI8dVN37t18RQPk-
X-Authority-Analysis: v=2.4 cv=Cr8q4X4D c=1 sm=1 tr=0 ts=6b2df2f9 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=se8-P38KO_-aJsBOcBAA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: rSrs6-0Y5Us82-RSMI8dVN37t18RQPk-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 clxscore=1015 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

WMI_MLO_LINK_SET_ACTIVE_CMDID allows the driver to tell firmware which
MLO links should be active or inactive. Add parsing and logging of the
corresponding firmware response event. Delivery of the response to the
sender is added in a subsequent patch.

Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00277-QCACOLSWPL_V1_TO_SILICONZ-1
Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3

Signed-off-by: Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath12k/wmi.c | 36 +++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath12k/wmi.h |  6 +++++
 2 files changed, 42 insertions(+)

diff --git a/drivers/net/wireless/ath/ath12k/wmi.c b/drivers/net/wireless/ath/ath12k/wmi.c
index d082d043837f..655102c78450 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.c
+++ b/drivers/net/wireless/ath/ath12k/wmi.c
@@ -227,6 +227,8 @@ static const struct ath12k_wmi_tlv_policy ath12k_wmi_tlv_policies[] = {
 		.min_len = sizeof(struct wmi_obss_color_collision_event) },
 	[WMI_TAG_PDEV_CSA_SWITCH_COUNT_STATUS_EVENT] = {
 		.min_len = sizeof(struct ath12k_wmi_pdev_csa_event) },
+	[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT] = {
+		.min_len = sizeof(struct wmi_mlo_link_set_active_resp_event) },
 };
 
 __le32 ath12k_wmi_tlv_hdr(u32 cmd, u32 len)
@@ -10053,6 +10055,37 @@ static void ath12k_wmi_gtk_offload_status_event(struct ath12k_base *ab,
 	rcu_read_unlock();
 }
 
+static void ath12k_wmi_event_mlo_link_set_active(struct ath12k_base *ab,
+						 struct sk_buff *skb)
+{
+	const struct wmi_mlo_link_set_active_resp_event *ev;
+	u32 status, use_ieee;
+	const void **tb;
+	int ret;
+
+	tb = ath12k_wmi_tlv_parse(ab, skb);
+	if (IS_ERR(tb)) {
+		ret = PTR_ERR(tb);
+		ath12k_warn(ab, "failed to parse mlo link set active resp: %d\n", ret);
+		return;
+	}
+
+	ev = tb[WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT];
+	if (!ev) {
+		ath12k_warn(ab, "mlo link set active resp event tag not found\n");
+		return;
+	}
+
+	status = le32_to_cpu(ev->status);
+	use_ieee = le32_to_cpu(ev->use_ieee_link_id_bitmap);
+
+	ath12k_dbg(ab, ATH12K_DBG_WMI,
+		   "mlo link set active resp status %u use_ieee 0x%x\n",
+		   status, use_ieee);
+
+	/* Response delivery to waiters will be wired up in a subsequent patch */
+}
+
 static void ath12k_wmi_event_mlo_setup_complete(struct ath12k_base *ab,
 						struct sk_buff *skb)
 {
@@ -10901,6 +10934,9 @@ static void ath12k_wmi_op_rx(struct ath12k_base *ab, struct sk_buff *skb)
 	case WMI_GTK_OFFLOAD_STATUS_EVENTID:
 		ath12k_wmi_gtk_offload_status_event(ab, skb);
 		break;
+	case WMI_MLO_LINK_SET_ACTIVE_RESP_EVENTID:
+		ath12k_wmi_event_mlo_link_set_active(ab, skb);
+		break;
 	case WMI_MLO_SETUP_COMPLETE_EVENTID:
 		ath12k_wmi_event_mlo_setup_complete(ab, skb);
 		break;
diff --git a/drivers/net/wireless/ath/ath12k/wmi.h b/drivers/net/wireless/ath/ath12k/wmi.h
index d629db97baf2..a1dd8b2f023b 100644
--- a/drivers/net/wireless/ath/ath12k/wmi.h
+++ b/drivers/net/wireless/ath/ath12k/wmi.h
@@ -2020,6 +2020,7 @@ enum wmi_tlv_tag {
 	WMI_TAG_VDEV_SET_TPC_POWER_CMD = 0x3B5,
 	WMI_TAG_VDEV_CH_POWER_INFO,
 	WMI_TAG_MLO_LINK_SET_ACTIVE_CMD = 0x3BE,
+	WMI_TAG_MLO_LINK_SET_ACTIVE_RESP_EVENT,
 	WMI_TAG_EHT_RATE_SET = 0x3C4,
 	WMI_TAG_DCS_INCUMBENT_SIGNAL_INTERFERENCE_TYPE = 0x3C5,
 	WMI_TAG_MLO_TX_SEND_PARAMS,
@@ -6610,6 +6611,11 @@ struct wmi_mlo_link_set_active_arg {
 	struct wmi_ml_disallow_mode_bmap_arg disallow_bmap[WMI_ML_MAX_DISALLOW_BMAP_COMB];
 };
 
+struct wmi_mlo_link_set_active_resp_event {
+	__le32 status;
+	__le32 use_ieee_link_id_bitmap;
+} __packed;
+
 #define ATH12K_MAX_20MHZ_SEGMENTS	16
 #define ATH12K_MAX_NUM_ANTENNA		8
 #define ATH12K_MAX_NUM_NF_HW_DBM	32
-- 
2.34.1

