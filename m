Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028499;
	b=jVqq/T1msz7CqVJLLfkaBWg2vqkuAjgRlp3o0jJeEX8Ota77BKjPHBBTEXA3GA6gPTKz
	 DR8GOFDYZmeF//fqDNMmLxWHnQRI49Sh4YkPxg0Kv4ioDhMaPJgow2n9XmTqgrN3S3i6U
	 iG1k8F/KqKKp4UHIaVl8+shxFgu3l4+zLj/SOEaz+AeJwfzXhZ925r4HVWlZfSVZaWddu
	 XfAVlvDGm/ZmRzOsnrv6z269RcpIkqpr0VxkuYC0u0MrQ9I6N9ecZUR8XUmxSvOgo+Gc5
	 XIkbpXK4XOtS26aylL/KPJt/jy3YM5gWgKeL3oBsz8zfmg7eHan+Ntr/xIR8hbHMh+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
	b=tS5QHBHFHGJRrtbcjSYXMQq85tcwhs5o0QQgXT6E905weJo0lXDWJarJwnMej74Dv0dw
	 TnS0MhIiWcBKBj9oFHpzLcS9S1mHZaHemtU/9yxFKCMMrGPbbyjZQDOKQmlKu/KDSU6WE
	 anCl/kAgkfTaeh3Qs1kNxmy4CGfoUivtf4dmczThRmMbqv50d/2uaUkmT8rBeQxmLKZat
	 RHPl6WLJTIkU7evfgIbTOC/xw3KOEmWqfiYdPBLZebtVnjv8GlMEiP3kVyAFZza+ge0BK
	 b/aVGrd2hijVb+8W6ddW7maXimAfg1/hLkH6+3ysqvPKs06JVcwWHSfTBmUVMcaJMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=glqTUMz5;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A2460A262A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A2460A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=glqTUMz5
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566b9e2899so292171466b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028497; x=1798633297; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=glqTUMz5xpEK8MEwFp4G9Xv8d7dqOw1nqnVEUWDUX9wzZmfoTeFQh+IXIp3kr0L3CW
         bqNbrQS11rTh1Yfr3lQAKBqcozLLBjGUP9FFx4aD0iDERZOvNspuTeMvz7WoyxOmSGug
         OKJDVJYlNqGCq9H93PWqraGpJoIVbB8ZQGB4tKkmgpctIAxDiSG/b0t1iBidOX0NvAJc
         Umx6WZNNNHWammXjUI937XrD2cHZQfuVIRd3JtADAZt1muYA6Id6GWTD5T5+xY0GJXZ5
         tcD44kZa+Z+aQ2pgYMwYLuI/RDcicPcRTRH5nkjV9OhBHf5eiXB7uh/UG9d+y99NiUg0
         Anyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028497; x=1798633297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbAFObf9iNnGf0Gk1moETwK4Oz9jHUFsrGt+kRNOFVw=;
        b=tqG6OElf25ZnVwJEZ8WCtFJF/76MjXiMB2zVyZBfjHrfd0XQWSNWXgztGNZo4Ci1tK
         kDmqCxRpc+he42SVF5igdOnU2fkC0zu79cLbMccCUxPEQkUX/Mb94Ep5LMnDhJod9DEc
         v9nnX2SLJhR9JoAi72Giuqg6pxGDfDvzhxILfkPXvasEL0ybPSXU52nS6uILRfIgdqfz
         WmzPQnUJgrp8PRABY7Ql9JoLUX/rza34MR/NyxeTdMuFo3uF/FAzRmo6xOgOp9EzDaaa
         NR4Ao6y3jxMM0P08JQOKmD6mNvOO4hCf/HMWv6TwCnIVxa/2Xz74uPu0XgBKdQqOSiXk
         +9uA==
X-Forwarded-Encrypted: i=1; AL+hErGwwtihHS1H/W3VJ0c0kxavFvMKglOqayJz2Woo4UDzCsq+Z7KJKLbvweyRGxNI115OKY3Bi9gjujj1Kdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxvHTJURCpu2+rY6xSA4jlL1QtE3/b+TcX+KVQ2OORPPBaVFx
	dHmDjUhIZ4qewoMgtI5OC6/v7zCiOie5tXh1XdZoc6B9Fghmd8jgyDQ+5KrLB+Sl6Q==
X-Gm-Gg: AZFdTZd9ZuMjyY+y7BKvGWYD7B0iyDAljt8IxUCnBuIBUDsFEuyoa+H37Wlu/Yqc5vF
	i1nfiHBJ2rRnZIkIDXqCfCSOwJppGHg23o+PLtyUihYznpwTF61zf2fpOQufrHKs7+63tuxrXBp
	GazRBVv+94h9yvrbgW54hLjlLmQzVAAsTainGUTnD77V1CLOlnBKtYr4+NSuVAu8fx85zNWcCUY
	eTbfbIn2wQE7mtGkZTJ6N4DhyWPS+ScSIu5DWlC/gsy+ZTFbPCyz++wkg5G5NRIQM5AoaaH7Hbi
	yi8SiGA7sq1o/U/3SAwvRPOA7Qmz1xeWse9R4/bjfX9yVFSzr/GeqE+WVsrqJ7VwqZ4gOeTOVYe
	gsJG4lW1Q83pp06Jus/v6kEmMCRtoAy2+USQYRxSnsZzNecAg/uXKqsYBhbVXZ2t8DWTXsNRQEw
	TsRerYSqfcMHmzbu0CwQPrcgp56siE0aYHurHbAj9G1FJ+BQfn6JwE6pEFoJYXXZDd+b52QGsFr
	OVFlY9hTbdYDc8DnwmBja1dXZgerF0+6ZgLj0FP1dekcbzd8w7knQeTUtbnWiT0nqNWLu2bjVg5
	SJ4b7YxRW/ij7ToOW3+ThUjxpEvC6OKMTptzvyYGtwT2n3lvUWTYaENB/hkvY08hoe/qI0uMkJY
	BKF0KkcNl4KR2OUbYGqAwzyTp1wcurt3CVhD6ynyqR0Z8bYe5TAcXGXIPyxATxkWPdFQzHjYSDn
	eU4pYS5L11Kq8vnyDOcZjAr6Sm1YV3EsX4IW/Y4XJl+2JOW6BTzuIKXFf3KdWoPgqaNNpieXfAe
	dHAs3SH2dHRei7kRkBakpm0ooyStZViZj/DPcfgjm7MiEVeuIk7MuY6KEi7pOhu6rYpRGymVCR6
	q6dEFkIuDoybGtFT3gNTQQsHzvdpZ+Dq1A==
X-Received: by 2002:a17:907:6591:b0:c59:dc8a:c7ba with SMTP id a640c23a62f3a-c59ea94961fmr407140566b.42.1798028497388;
        Wed, 23 Dec 2026 04:21:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 10/11] wifi: ath12k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:25 +0100
Message-ID: <af559873d80ac0f0c7088c647103ce6018224190.1798009677.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798009677.git.julius@bairaktaris.de>
References: <cover.1798009677.git.julius@bairaktaris.de>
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

A monitor interface can leave out control frames and the frames of other
networks, for example with "iw dev mon0 set monitor none". ath12k stores
the flags for the first radio and does nothing with them, so every frame
on the channel goes to memory and to the user.

The filter of the monitor ring has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags on every radio, and set them again when the flags
change.

Frames for this device stay enabled in the hardware, because the
statistics of the stations come from them. Drop control frames later
instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath12k/dp_htt.c      | 49 +++++++++++++------
 drivers/net/wireless/ath/ath12k/mac.c         | 19 +++++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |  7 +++
 3 files changed, 58 insertions(+), 17 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/dp_htt.c b/drivers/net/wireless/ath/ath12k/dp_htt.c
index acccc929a8697..894bc06b17c3f 100644
--- a/drivers/net/wireless/ath/ath12k/dp_htt.c
+++ b/drivers/net/wireless/ath/ath12k/dp_htt.c
@@ -1206,6 +1206,40 @@ int ath12k_dp_tx_htt_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 	return 0;
 }
 
+static void ath12k_dp_tx_monitor_pkt_filter(struct ath12k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
+{
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
+	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_BCN_PRBRESP_PROMISC)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_BEACON |
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_RESP;
+
+	if (ar->filter_flags & FIF_PROBE_REQ)
+		filter->pkt_filter_flags0 |=
+			HTT_RX_MO_MGMT_PKT_FILTER_TLV_FLAGS0_PROBE_REQ;
+
+	if (!(ar->filter_flags & FIF_OTHER_BSS))
+		return;
+
+	filter->pkt_filter_flags0 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 |= HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags3 |= HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+
+	if (ar->filter_flags & FIF_CONTROL) {
+		filter->pkt_filter_flags2 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+		filter->pkt_filter_flags3 |= HTT_RX_MON_MO_CTRL_FILTER_FLASG3;
+	}
+}
+
 int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 {
 	struct ath12k_base *ab = ar->ab;
@@ -1232,20 +1266,7 @@ int ath12k_dp_tx_htt_rx_monitor_mode_ring_config(struct ath12k *ar, bool reset)
 		tlv_filter.enable_rx_tlv_offset = true;
 		tlv_filter.rx_tlv_offset = HTT_RX_RING_PKT_TLV_OFFSET;
 
-		tlv_filter.pkt_filter_flags0 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 =
-					HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-					HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 =
-					HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-					HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-					HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+		ath12k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	} else {
 		tlv_filter = ath12k_mac_mon_status_filter_default;
 
diff --git a/drivers/net/wireless/ath/ath12k/mac.c b/drivers/net/wireless/ath/ath12k/mac.c
index 92f54e5078dc0..6686298bf7c6b 100644
--- a/drivers/net/wireless/ath/ath12k/mac.c
+++ b/drivers/net/wireless/ath/ath12k/mac.c
@@ -11288,13 +11288,26 @@ void ath12k_mac_op_configure_filter(struct ieee80211_hw *hw,
 {
 	struct ath12k_hw *ah = ath12k_hw_to_ah(hw);
 	struct ath12k *ar;
+	int i, ret;
 
 	lockdep_assert_wiphy(hw->wiphy);
 
-	ar = ath12k_ah_to_ar(ah, 0);
-
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+
+	for_each_ar(ah, ar, i) {
+		if (ar->filter_flags == *total_flags)
+			continue;
+
+		WRITE_ONCE(ar->filter_flags, *total_flags);
+
+		if (!ar->monitor_started)
+			continue;
+
+		ret = ath12k_dp_tx_htt_monitor_mode_ring_config(ar, false);
+		if (ret)
+			ath12k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 }
 EXPORT_SYMBOL(ath12k_mac_op_configure_filter);
 
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
index 1c4fa29626a13..bde0eaf3a5d77 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_mon.c
@@ -2479,13 +2479,20 @@ ath12k_wifi7_dp_mon_rx_deliver(struct ath12k_pdev_dp *dp_pdev,
 			       struct hal_rx_mon_ppdu_info *ppduinfo,
 			       struct napi_struct *napi)
 {
+	struct ath12k *ar = ath12k_pdev_dp_to_ar(dp_pdev);
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp_pdev->rx_status;
+	struct ieee80211_hdr *hdr;
 
 	mon_skb = ath12k_dp_mon_rx_merg_msdus(dp_pdev, mon_mpdu, ppduinfo, rxs);
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 	rxs->flag = 0;
 
-- 
2.53.0

