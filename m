Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028500;
	b=Uk7puW40zovv7KjxH01lmX0xSngvlqgzwpWls0Ny9+4SnyISOEsWn2RvDtxompbzdJUs
	 YUGyskDYsIPwN2Fx1/vh2uhdC4x3ihxtVp4nBSxXLKmH4rKX7twB57IIiz0CUsviOmUdt
	 9q2SZ7YfOXx9GVa6d35ymu7HHLmOT5lI6QxLLogcKjr8kaCiguRSy7WLhO02owFPv+9ue
	 q1KxaJYngu7MSoCToP/Eo1Yjwadi+bCdvw6YId/mVjcfgA4TWE+wM/qonwfJsk2rdB+AP
	 uqLC5SVFQZNUR+3ggu+KVDktGeHFlpgXCDueiPBaIMkMvX5P/H80Qo3ojmW1X1Fox0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
	b=eiI+WNyqr9qcaiaZ/jt+ks3jAPUlc6FrK5GuePwvFk/XEXbNAGot9tAJbe5r9YceQmgR
	 v+yTQKcQ3OQsw5x1DApm38gyeX6ksusk/JMA3DSSVPNB4f8rRKLjBmlMmWqqZ2h73fkmw
	 Levb08zj7QIFx1tqltRTrQmEcAxwu50D2yFEtfAiR+Dx5Jl01njvtHnSievrVlUifIVoh
	 Fb0jA8KFGSOWBiSh6JNu3EDDH7MFJdGfbitCBB2jDj1n1lNewA5kWDZRosVmhyjdexpWO
	 dP1/nm6qOHkfpwhPZfYEzxicx7xoBsZq2cWA+3QD/XoSAqaJB7oF7waKk01uF4WzK6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PvUNNWQK;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191F960A5BFC
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 191F960A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=PvUNNWQK
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566cf8359cso297042366b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028496; x=1798633296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=PvUNNWQK70eXlBcMYanQrVpB/jfQKU9GV1orpqrkq7H2cLgxlGtcxlqpdi1nEcpm14
         3lH7lZu+2N2dZ803D6XNhkvc0G24hbg+cs/QqcX2eIJdiLI40axrgNFvLvMr3d3axbwe
         TjXECAldmcBaLr4tpFjOCs/OgiIFcEB3MR9h7DgKvxVUAVdA9Ipsvs3cPyry8ID8uICl
         sSt69yASI2F1XyIpMcEguehBJNC9hr+nXD9h6tPBQcG4BOvLOQDMNecH3oG0eKxO29hr
         DC3MfrisT7u4I7Em7dx9Ck1cgAMJdlwrWuwX1G4VfcBpa+OQomqDc8YIBXpROq/V3rTy
         DuiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028496; x=1798633296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7Zvw5enmBUBr4HUwDFXhxNzJGNLLG0k4GTJ0QZkkA8=;
        b=WUImU6wbhkNxi7XF6T4wj1DZEJCkuUc59U2X0d3v/INbpO4v4L2f05YXUe52kGcYi3
         mI1djD+1btA7qiVyG3kwDbRSigNaRqhvnCTR9GXwsAssX15WcWNWqkmy7PGk/n5Rc1rA
         zj6YQnTLVIxZU7kzyduzRxus3q2vQ930IqfZw6yxaVrqnnxyPhD67D2vc+nW4t9GwUeQ
         c6bsDaoLR0aOpqZiblTTEAF1M8XsJ6AKz/IzfprMeElLHcNcMsaIAGFGk6XvFzv5cXFN
         C5yOaRYvNMUUfnOM0WG9rcmVpMTAy+FDbf+RCLjyN94jyGb4RnVdKGR55jWVQ3EUjEO9
         WsZA==
X-Forwarded-Encrypted: i=1; AL+hErEvRjELlwyOtvzRHfEfUFb4ErwoMyEiG2ez2KDlEmNBTvHfRGvra9eG45MWnnH2gwj7f1KJWJgJGuOf0xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKSJbkC2cQRin1XO8HgbNnnMyAGZSXW+H5tQvjmP8FjHCpnUQt
	IDHRuYP451W4i8pFvhDQGCceVGZTeFpqQOgIC4tyZkUxYJ7kgIugpnUtb1KbBGV37w==
X-Gm-Gg: AZFdTZfyxc/ZUvuj/VzEoGLuOe1TdQcfUEdFo1KGC8YjF9gKhj8LLPNIa8CNnmEXdFU
	UpfzRCSryNjXPd7gq0HSGQOxWfT4PsKr4nk2glrcgDV+JwCg7hVnzPZB47gEZhTfGM2gtj6YWVM
	rvkx8JzJYblqSErBc1LnCh+5rDeS9MG0Cery4M8fYCHMSBfjRA+FBZE+u1I+vHWqzWU99vtmFEs
	ZEOZQDuP7KO1I130Ocd4XJDA1xednE31Sc3cdEjklGVu6MBD9mXYebjC4Qs8qhUy/4ssqzTH42+
	Q7T4p4nF0XT9CrDejeA3lWCftt5DqDy9mAsrHzjjrOUeRqif8X1wcyawOM3hAcoYBeB7sZVJAml
	qKQ2bwux7yxqu0Vy1aQwDTym/dvCNEEntcrhHf0SJWrkH22RNOyt+0/Lnq85ZTvmIzv040M/Qr/
	E/GLZxyj7aLkrxucdcn6bXKfxPWTDUZfB4SeIrvyqxT9mnMpnTH3lMpvq/hnYilEK5r5rNsTHk3
	3UZK/xDqzRi0sIzC3EamvLs9S7anGyqztJ2s8SYBBijtBgHuB8pcmKzA1/5b3g1TkBjFLRhEJVN
	HRn91WpNsvjHEvUZkvpUNKB0jQzdLXW+a+tl6wr5lYIZDMJfgWepVmqVBJjIvKjW5fIVic08kJD
	mucgrsTek6VCv8M9MUWv0jWnXMXT5rMqK+J/7OeqZ4XKYtMX8ReibAk1zPdGdC5CQ9Er5F91K+I
	yZBOT96yQv52k9BZSpcg7c4WPhshqFnkauyR6bcgNq50xEgKbLuwlP71GlYPq5lcpwqjluMsYQB
	ZLTkBqN3jgWCMXYBHBrXH83pvwW8FSmbZI4miFqimyAIJmfaFmiWGi0Bk7PLZC6JlyZ7dvUquLw
	j3ODo8k3FNuDWxQauk+jx/TIypDYI1QY7v36TK1923wbm+UfsCkSbVQ=
X-Received: by 2002:a17:907:3d0d:b0:c55:8b99:e616 with SMTP id a640c23a62f3a-c59ea80f10cmr359039466b.37.1798028496369;
        Wed, 23 Dec 2026 04:21:36 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:35 -0800 (PST)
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
Subject: [PATCH ath-next 09/11] wifi: ath11k: give a monitor only the frames it asked for
Date: Wed, 23 Dec 2026 13:21:24 +0100
Message-ID: <b13ade29e60ad35e73d83ece8201fd3cb1ea2bf7.1798009677.git.julius@bairaktaris.de>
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
networks, for example with "iw dev mon0 set monitor none". ath11k takes
note of the flags and does nothing with them. The hardware copies every
frame on the channel to memory, the CPU processes it, and the user gets
it. On a busy channel most of that is acknowledgments and the traffic
of the neighbours.

The filter of the monitor rings has separate bits for frames that are
sent to this device and for all others, by frame type. Set those of the
others from the flags, and set them again when the flags change.

Frames for this device stay enabled in the hardware. The signal
strength of a station that only receives comes from its block acks.
Drop control frames later instead when no monitor wants them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c |  6 +++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 64 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 drivers/net/wireless/ath/ath11k/mac.c   | 12 ++++-
 4 files changed, 65 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343a55..4211b6272fadf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -5091,6 +5091,7 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct sk_buff *mon_skb, *skb_next, *header;
 	struct ieee80211_rx_status *rxs = &dp->rx_status;
+	struct ieee80211_hdr *hdr;
 	bool fcs_err = false;
 
 	mon_skb = ath11k_dp_rx_mon_merg_msdus(ar, mac_id, head_msdu,
@@ -5099,6 +5100,11 @@ static int ath11k_dp_rx_mon_deliver(struct ath11k *ar, u32 mac_id,
 	if (!mon_skb)
 		goto mon_deliver_fail;
 
+	hdr = (struct ieee80211_hdr *)mon_skb->data;
+	if (ieee80211_is_ctl(hdr->frame_control) &&
+	    !(READ_ONCE(ar->filter_flags) & FIF_CONTROL))
+		goto mon_deliver_fail;
+
 	header = mon_skb;
 
 	rxs->flag = 0;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index c82168c9597bf..13e4c117db680 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1184,18 +1184,38 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 	return 0;
 }
 
-static void ath11k_dp_tx_monitor_pkt_filter(struct htt_rx_ring_tlv_filter *filter)
+static void ath11k_dp_tx_monitor_pkt_filter(struct ath11k *ar,
+					    struct htt_rx_ring_tlv_filter *filter)
 {
-	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
-	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
-				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
-	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+	/* The statistics of the stations need all frames sent to this device.
+	 * Those that no monitor asked for are dropped on delivery.
+	 */
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2;
 	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
-				    HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
-				    HTT_RX_MON_MO_DATA_FILTER_FLASG3;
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
 }
 
 /* The status ring serves the statistics of the stations, the packet log and
@@ -1231,7 +1251,7 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 				HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
 
 		if (monitor)
-			ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+			ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
@@ -1254,25 +1274,35 @@ int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
 
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 {
-	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	int ret = 0, ring_id = 0, i;
+	int ret;
 
 	if (ab->hw_params.full_monitor_mode) {
-		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab,
-							 dp->mac_id, !reset);
+		ret = ath11k_dp_tx_htt_rx_full_mon_setup(ab, ar->dp.mac_id,
+							 !reset);
 		if (ret < 0) {
 			ath11k_err(ab, "failed to setup full monitor %d\n", ret);
 			return ret;
 		}
 	}
 
+	return ath11k_dp_tx_htt_monitor_filter_config(ar, reset);
+}
+
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset)
+{
+	struct ath11k_pdev_dp *dp = &ar->dp;
+	struct ath11k_base *ab = ar->ab;
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	int ret = 0, ring_id = 0, i;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
 	ring_id = dp->rxdma_mon_buf_ring.refill_buf_ring.ring_id;
 
 	if (!reset) {
 		tlv_filter.rx_filter = HTT_RX_MON_FILTER_TLV_FLAGS_MON_BUF_RING;
-		ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+		ath11k_dp_tx_monitor_pkt_filter(ar, &tlv_filter);
 	}
 
 	if (ab->hw_params.rxdma1_enable) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 8f0732472e3a5..332f2451da288 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -34,6 +34,7 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
 				   u64 cookie);
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset);
+int ath11k_dp_tx_htt_monitor_filter_config(struct ath11k *ar, bool reset);
 int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable);
 
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 77d4c62dc10b1..22d17114d4c7e 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -7420,11 +7420,21 @@ static void ath11k_mac_op_configure_filter(struct ieee80211_hw *hw,
 					   u64 multicast)
 {
 	struct ath11k *ar = hw->priv;
+	bool changed;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 
 	*total_flags &= SUPPORTED_FILTERS;
-	ar->filter_flags = *total_flags;
+	changed = ar->filter_flags != *total_flags;
+	WRITE_ONCE(ar->filter_flags, *total_flags);
+
+	if (changed && test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
+		ret = ath11k_dp_tx_htt_monitor_filter_config(ar, false);
+		if (ret)
+			ath11k_warn(ar->ab, "failed to set monitor filter: %d\n",
+				    ret);
+	}
 
 	mutex_unlock(&ar->conf_mutex);
 }
-- 
2.53.0

