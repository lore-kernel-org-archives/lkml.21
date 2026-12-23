Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028494;
	b=zJtmRAq2NxZPB0TrqzIik4RFosm3iTnsiG17t5fXSITxVM/tisVwbqgKB1MSNwvMcBrI
	 3a6wyIU5EV+X62GM5LcTYhzwRsCa5RHS6sfACuq0jXmFdsofyBeV4Pne7HWYqECbjZFFJ
	 BV+aEiKFGcuAT67MmEIy4qDnDPQSLdpBnwr4+lBW++dp+SCVfYwI9bkFZ4YeMyKZB5z1n
	 z4EcXHi/nLyIHS2MuMI7CrOsHyuNMGszsMnlzDGfdx3m2xfgaXyqiiuTa518SCTHfu5wM
	 LHrXqc5l8hf0QBc4QBl/8ikFE7T7SF47O1jlQOPMgz/EogNdesNmUkoXHrPWTW5WF7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=;
	b=5YqrkPJ75rbDFliZbxSEt0Ci2L87/iRTDwjERBAo+EXhuKJ8jmLndj/5Z+r65e3Vink+
	 wqIUsVicvMux8cB7Q8He6PWO/D/Xngb1tQToAtTdBUm09RMap8Qry6rFluVuoLjDnlrzm
	 /WQNxeRe/iVAD/e4ncEbQwGpDdPgO6VX7Fvwcm6tyIRvQIu1aoQRX1/I9+T51639hpf9X
	 raFy+AExcAuyTzqgfx4swJHVu0fP+W2NxljzYQBgeNFYWLer2ukoRnC1QVxmU4odK2XHA
	 07AUAd5WKNQyU9J6Jcflcu9I3m5UFOpmJNRTMUXhX3dOdvAiK2S782NLMuPa7ZzjCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BNCWs209;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DA660A382C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57DA660A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BNCWs209
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c59b602888cso283348466b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028493; x=1798633293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=;
        b=BNCWs209Y95V1UaaHLSd0uI1aJZqexUws53Q2X5ypC0x23uPpE58q8ucR97kVvBUOU
         W1MYn4Hff+zVqhyhAApFF8iqL1/Ctc0/rFNFkqRkDC2DXsNaeHI97u66lKip/KJZRvOf
         IcwjY5voqqiC7/xJs3/y2lmaRik6vwGbUFkJtvIoHCAL7i6Zw1kkc3zYCQ4f0zZ8h2D/
         zDeyXrVKCWccr5sgM28qksZbXsKKFwuk4SDCTVCeZcPLqvmbQwWNdIDkNL19PyVno2kY
         3Kby0tsJbdNKYIM6y7FFTdqvPtkPMULLZu+3x4R8YR52Y0qOXUpQ0m2KZmsa4r3BXcfZ
         DQmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028493; x=1798633293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU7XlUPONYSVhJpJDWLk0d0+pasLgEbIJ4Sid47+dww=;
        b=oVv0CPKKo1WwNEjtGJR7ymq8KGlWnbqdnHgoziIdRO38DiwI6sFMyDD661RgRkWTfJ
         jroACO0UDdBIzmOmFeIqn84PVq74WNGghAYxWtFOQc4yAa8L6J7XfGSrh2SBpkv3J19f
         jhmp1B0nT0d0dDT9q0toGdxZCTLtH+iNLIlx+55fgqS9cLuJgFgW0t289A0rBfXM9z2D
         AiYLYxtHFymTxiU629OLhvnwF7gnFpAm1OQWsLF5kJFVeD2R8HBV0A1bxcUrUgvWRbBi
         Tv0juTCCP0qtR8dqZGHDpX4nAEzTRLXAQ8ppTgks+pJq4MZbAHf0F1UI0GZ7zlYugIbI
         /sJA==
X-Forwarded-Encrypted: i=1; AL+hErGvRMhKRCijTHSDW6Uw9J1G3iLrNj+CYas2WpWi4H/l8G7s9vWDJR9y7XRz0QKDOY0oieAKbdH0N4Hrq+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNL8zKMeSRQc3WeDsKyHKtzOk3v+aw8FOuV1lcGsK7lkt16kOa
	eEpWoipZWgzYkcHUVYnwDPlGNp9T2yF31paEU0T1YL8v0WY/FDskxmHqabEQjQg0MA==
X-Gm-Gg: AZFdTZcbMwG3vVE3K6KXl9eucEnhX/+kDzTlZn/zO7Wg0LTCEj/TCa9ZO06b5ZR+RaM
	KSZui6INC/DZOa9QycpnaLNqeSBF6GSgWzunPNJ//lkabdlIH+o7BnXA2pBr7/eZW+eSPGB9s4K
	9Cwt2cRqfzdPHOCnAALvcaKc7Jj0j4DzItgJuNyYNtXM6gnWCz33N2eBttRDHj74/3eC7l1w6oV
	QwOGkNq/uFpOkwNyrPYcIzlkZCk7Pyrvv+jmHUQ6Vvt1DliEN0gMFcz+Sag40qI3rWTil/dmKm8
	JMm8tqHpUMejM+cZHo5mR1G/lmHch/z6D3rxr+esdmwSAKz+jZ5eG2Z4zBPjFT0yqDwHGrcz1nv
	tOi/9mHwKEuyj5/JkzEqfYAhsX7Gii4R9ARlmfZO9v6RhuXXxalkw15ni0mexzlkxpZrtvASGA6
	phqIB2FeljD927fisE8BqtPpC4Mlsf/bkFOY3PfX/eLVj6GdIo81ZzEYrZiVU/VaNRQGuO8jtgK
	jo6X89Yfjpm/vgskUzMin2RPbj+IrqTv7TsjXLpI5oXiv3/e7uQubUU2pIYqeIHe3XbVh1obu07
	7fHqq/yOmE1EuLUW2DM+kfqneGiYvUrwMpZXtNZHx6e587abQ/HhsMm18MxXi+HcbpAR4RIr2G+
	qiWOY06A555/N9GuQxKNMrjN2bFKq5t1P4TaXXTf+mgjiYhv9G0F6y+WpdOuKxJ+LxKe6sEdaSi
	aBO7smtnBL39PCerk4TLI0ZUKPxK1592hOicwjL/ChPqNPO5kWyumDXCTIH6u/EW6hEt3Rj3Jz8
	Y0MK0SGmZ7A//lUKGCeMBpOidYcM85bKj33nS1RXv+Hnz2gBLFkORxpngOXVmPsO9UX7uvjPwRS
	DnnzHvxVPeqCMUsSDGh1OPU0Wh5wQuCTag==
X-Received: by 2002:a17:906:99c2:b0:c56:9055:25c9 with SMTP id a640c23a62f3a-c59ea826159mr356580666b.33.1798028492584;
        Wed, 23 Dec 2026 04:21:32 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:32 -0800 (PST)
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
Subject: [PATCH ath-next 05/11] wifi: ath11k: set the filter of the status ring for all its users together
Date: Wed, 23 Dec 2026 13:21:20 +0100
Message-ID: <7d3be1682aec5485c7a543f43befde238870d31d.1798009677.git.julius@bairaktaris.de>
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

The monitor status ring serves the signal strength of the stations, the
extended RX statistics, the packet log and a monitor interface. Each of
them sends the firmware a filter with only what it needs itself, and the
last one wins:

- Writing pktlog_filter while a monitor runs takes the frames of other
  networks from it.
- When a monitor stops, the packet log loses the TLVs that the default
  filter does not have, such as the start of a PPDU.
- Turning ext_rx_stats on while the packet log runs in full mode takes
  the MSDU TLVs from it, and turning it off takes the PPDU TLVs too.
- Turning ext_rx_stats on while a monitor runs has no effect once the
  monitor stops, because the filter to go back to is not updated.
- ext_rx_stats configures only the first ring of QCA6390 and WCN6855,
  which have two.

Compute the filter in one place from what is in use, and send that every
time.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: 67a9d399fcb0 ("ath11k: enable RX PPDU stats in monitor co-exist mode")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/core.h    |   1 -
 drivers/net/wireless/ath/ath11k/debugfs.c | 117 ++++------------------
 drivers/net/wireless/ath/ath11k/debugfs.h |  18 ++--
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 108 +++++++++++++-------
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |  33 +-----
 6 files changed, 100 insertions(+), 178 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index a0d725923ef24..e280470dcb126 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -638,7 +638,6 @@ struct ath11k_debug {
 	u32 pktlog_mode;
 	u32 pktlog_peer_valid;
 	u8 pktlog_peer_addr[ETH_ALEN];
-	u32 rx_filter;
 	u32 mem_offset;
 	u32 module_id_bitmap[MAX_MODULE_ID_BITMAP_WORDS];
 	struct ath11k_debug_dbr *dbr_debug[WMI_DIRECT_BUF_MAX];
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.c b/drivers/net/wireless/ath/ath11k/debugfs.c
index 70922612d3fb9..78259c0913d60 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.c
+++ b/drivers/net/wireless/ath/ath11k/debugfs.c
@@ -495,10 +495,7 @@ static ssize_t ath11k_write_extd_rx_stats(struct file *file,
 					  size_t count, loff_t *ppos)
 {
 	struct ath11k *ar = file->private_data;
-	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	u32 enable, rx_filter = 0, ring_id;
-	int i;
+	u32 enable;
 	int ret;
 
 	if (kstrtouint_from_user(ubuf, count, 0, &enable))
@@ -521,45 +518,15 @@ static ssize_t ath11k_write_extd_rx_stats(struct file *file,
 		goto exit;
 	}
 
-	if (test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags)) {
-		ar->debug.extd_rx_stats = enable;
-		ret = count;
-		goto exit;
-	}
-
-	if (enable) {
-		rx_filter =  HTT_RX_FILTER_TLV_FLAGS_MPDU_START;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_START;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS_EXT;
-		rx_filter |= HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE;
-
-		tlv_filter.rx_filter = rx_filter;
-		tlv_filter.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 = HTT_RX_FP_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 = HTT_RX_FP_CTRL_FILTER_FLASG3 |
-			HTT_RX_FP_DATA_FILTER_FLASG3;
-	} else {
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-	}
-
-	ar->debug.rx_filter = tlv_filter.rx_filter;
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RX_BUFFER_SIZE, &tlv_filter);
+	ar->debug.extd_rx_stats = enable;
 
-		if (ret) {
-			ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
-			goto exit;
-		}
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
+	if (ret) {
+		ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
+		ar->debug.extd_rx_stats = !enable;
+		goto exit;
 	}
 
-	ar->debug.extd_rx_stats = enable;
 	ret = count;
 exit:
 	mutex_unlock(&ar->conf_mutex);
@@ -949,11 +916,10 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 {
 	struct ath11k *ar = file->private_data;
 	struct ath11k_base *ab = ar->ab;
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	u32 rx_filter = 0, ring_id, filter, mode;
+	u32 filter, mode, old_mode;
 	u8 buf[128] = {};
-	int i, ret, rx_buf_sz = 0;
 	ssize_t rc;
+	int ret;
 
 	mutex_lock(&ar->conf_mutex);
 	if (ar->state != ATH11K_STATE_ON) {
@@ -990,48 +956,14 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	/* Clear rx filter set for monitor mode and rx status */
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id, ar->dp.mac_id,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       rx_buf_sz, &tlv_filter);
-		if (ret) {
-			ath11k_warn(ar->ab, "failed to set rx filter for monitor status ring\n");
-			goto out;
-		}
-	}
-#define HTT_RX_FILTER_TLV_LITE_MODE \
-			(HTT_RX_FILTER_TLV_FLAGS_PPDU_START | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_USER_STATS_EXT | \
-			HTT_RX_FILTER_TLV_FLAGS_PPDU_END_STATUS_DONE | \
-			HTT_RX_FILTER_TLV_FLAGS_MPDU_START)
-
-	if (mode == ATH11K_PKTLOG_MODE_FULL) {
-		rx_filter = HTT_RX_FILTER_TLV_LITE_MODE |
-			    HTT_RX_FILTER_TLV_FLAGS_MSDU_START |
-			    HTT_RX_FILTER_TLV_FLAGS_MSDU_END |
-			    HTT_RX_FILTER_TLV_FLAGS_MPDU_END |
-			    HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER |
-			    HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
-		rx_buf_sz = DP_RX_BUFFER_SIZE;
-	} else if (mode == ATH11K_PKTLOG_MODE_LITE) {
+	if (mode == ATH11K_PKTLOG_MODE_LITE) {
 		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
 							  HTT_PPDU_STATS_TAG_PKTLOG);
 		if (ret) {
 			ath11k_err(ar->ab, "failed to enable pktlog lite: %d\n", ret);
 			goto out;
 		}
-
-		rx_filter = HTT_RX_FILTER_TLV_LITE_MODE;
-		rx_buf_sz = DP_RX_BUFFER_SIZE_LITE;
-	} else {
-		rx_buf_sz = DP_RX_BUFFER_SIZE;
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-		rx_filter = tlv_filter.rx_filter;
-
+	} else if (mode != ATH11K_PKTLOG_MODE_FULL) {
 		ret = ath11k_dp_tx_htt_h2t_ppdu_stats_req(ar,
 							  HTT_PPDU_STATS_TAG_DEFAULT);
 		if (ret) {
@@ -1041,33 +973,20 @@ static ssize_t ath11k_write_pktlog_filter(struct file *file,
 		}
 	}
 
-	tlv_filter.rx_filter = rx_filter;
-	if (rx_filter) {
-		tlv_filter.pkt_filter_flags0 = HTT_RX_FP_MGMT_FILTER_FLAGS0;
-		tlv_filter.pkt_filter_flags1 = HTT_RX_FP_MGMT_FILTER_FLAGS1;
-		tlv_filter.pkt_filter_flags2 = HTT_RX_FP_CTRL_FILTER_FLASG2;
-		tlv_filter.pkt_filter_flags3 = HTT_RX_FP_CTRL_FILTER_FLASG3 |
-					       HTT_RX_FP_DATA_FILTER_FLASG3;
-	}
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id,
-						       ar->dp.mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       rx_buf_sz, &tlv_filter);
+	old_mode = ar->debug.pktlog_mode;
+	ar->debug.pktlog_mode = mode;
 
-		if (ret) {
-			ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
-			goto out;
-		}
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
+	if (ret) {
+		ath11k_warn(ab, "failed to set rx filter for monitor status ring\n");
+		ar->debug.pktlog_mode = old_mode;
+		goto out;
 	}
 
 	ath11k_info(ab, "pktlog mode %s\n",
 		    ((mode == ATH11K_PKTLOG_MODE_FULL) ? "full" : "lite"));
 
 	ar->debug.pktlog_filter = filter;
-	ar->debug.pktlog_mode = mode;
 	ret = count;
 
 out:
diff --git a/drivers/net/wireless/ath/ath11k/debugfs.h b/drivers/net/wireless/ath/ath11k/debugfs.h
index 859071938a655..117022bf624e9 100644
--- a/drivers/net/wireless/ath/ath11k/debugfs.h
+++ b/drivers/net/wireless/ath/ath11k/debugfs.h
@@ -279,6 +279,11 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return (ar->debug.pktlog_mode == ATH11K_PKTLOG_MODE_LITE);
 }
 
+static inline bool ath11k_debugfs_is_pktlog_full_mode_enabled(struct ath11k *ar)
+{
+	return (ar->debug.pktlog_mode == ATH11K_PKTLOG_MODE_FULL);
+}
+
 static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return (!ar->debug.pktlog_peer_valid && ar->debug.pktlog_mode);
@@ -300,11 +305,6 @@ static inline int ath11k_debugfs_is_extd_rx_stats_enabled(struct ath11k *ar)
 	return ar->debug.extd_rx_stats;
 }
 
-static inline int ath11k_debugfs_rx_filter(struct ath11k *ar)
-{
-	return ar->debug.rx_filter;
-}
-
 void ath11k_debugfs_op_vif_add(struct ieee80211_hw *hw,
 			       struct ieee80211_vif *vif);
 void ath11k_debugfs_add_dbring_entry(struct ath11k *ar,
@@ -364,19 +364,19 @@ static inline bool ath11k_debugfs_is_pktlog_lite_mode_enabled(struct ath11k *ar)
 	return false;
 }
 
-static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
+static inline bool ath11k_debugfs_is_pktlog_full_mode_enabled(struct ath11k *ar)
 {
 	return false;
 }
 
-static inline bool ath11k_debugfs_is_pktlog_peer_valid(struct ath11k *ar, u8 *addr)
+static inline bool ath11k_debugfs_is_pktlog_rx_stats_enabled(struct ath11k *ar)
 {
 	return false;
 }
 
-static inline int ath11k_debugfs_rx_filter(struct ath11k *ar)
+static inline bool ath11k_debugfs_is_pktlog_peer_valid(struct ath11k *ar, u8 *addr)
 {
-	return 0;
+	return false;
 }
 
 static inline void
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index f0fbef4e335bd..c82168c9597bf 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1184,6 +1184,74 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 	return 0;
 }
 
+static void ath11k_dp_tx_monitor_pkt_filter(struct htt_rx_ring_tlv_filter *filter)
+{
+	filter->pkt_filter_flags0 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS0 |
+				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS0;
+	filter->pkt_filter_flags1 = HTT_RX_MON_FP_MGMT_FILTER_FLAGS1 |
+				    HTT_RX_MON_MO_MGMT_FILTER_FLAGS1;
+	filter->pkt_filter_flags2 = HTT_RX_MON_FP_CTRL_FILTER_FLASG2 |
+				    HTT_RX_MON_MO_CTRL_FILTER_FLASG2;
+	filter->pkt_filter_flags3 = HTT_RX_MON_FP_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_MO_CTRL_FILTER_FLASG3 |
+				    HTT_RX_MON_FP_DATA_FILTER_FLASG3 |
+				    HTT_RX_MON_MO_DATA_FILTER_FLASG3;
+}
+
+/* The status ring serves the statistics of the stations, the packet log and
+ * a monitor. Ask for what those in use need together.
+ */
+int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable)
+{
+	bool monitor = test_bit(ATH11K_FLAG_MONITOR_STARTED, &ar->monitor_flags);
+	bool lite = ath11k_debugfs_is_pktlog_lite_mode_enabled(ar);
+	bool full = ath11k_debugfs_is_pktlog_full_mode_enabled(ar);
+	struct htt_rx_ring_tlv_filter tlv_filter = {};
+	struct ath11k_pdev_dp *dp = &ar->dp;
+	struct ath11k_base *ab = ar->ab;
+	u32 ring_id;
+	int i, ret;
+
+	lockdep_assert_held(&ar->conf_mutex);
+
+	if (enable) {
+		tlv_filter = ath11k_mac_mon_status_filter_default;
+
+		if (monitor || lite || full ||
+		    ath11k_debugfs_is_extd_rx_stats_enabled(ar))
+			tlv_filter.rx_filter |=
+				HTT_RX_MON_FILTER_TLV_FLAGS_MON_STATUS_RING;
+
+		if (full)
+			tlv_filter.rx_filter |=
+				HTT_RX_FILTER_TLV_FLAGS_MSDU_START |
+				HTT_RX_FILTER_TLV_FLAGS_MSDU_END |
+				HTT_RX_FILTER_TLV_FLAGS_MPDU_END |
+				HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER |
+				HTT_RX_FILTER_TLV_FLAGS_ATTENTION;
+
+		if (monitor)
+			ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
+	}
+
+	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
+		ring_id = dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
+		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id, dp->mac_id + i,
+						       HAL_RXDMA_MONITOR_STATUS,
+						       lite ? DP_RX_BUFFER_SIZE_LITE :
+							      DP_RX_BUFFER_SIZE,
+						       &tlv_filter);
+		if (ret)
+			return ret;
+	}
+
+	if (enable && !ab->hw_params.rxdma1_enable)
+		mod_timer(&ab->mon_reap_timer, jiffies +
+			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
+
+	return 0;
+}
+
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 {
 	struct ath11k_pdev_dp *dp = &ar->dp;
@@ -1204,20 +1272,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 
 	if (!reset) {
 		tlv_filter.rx_filter = HTT_RX_MON_FILTER_TLV_FLAGS_MON_BUF_RING;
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
+		ath11k_dp_tx_monitor_pkt_filter(&tlv_filter);
 	}
 
 	if (ab->hw_params.rxdma1_enable) {
@@ -1247,30 +1302,7 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 	if (ret)
 		return ret;
 
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = dp->rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		if (!reset) {
-			tlv_filter.rx_filter =
-					HTT_RX_MON_FILTER_TLV_FLAGS_MON_STATUS_RING;
-		} else {
-			tlv_filter = ath11k_mac_mon_status_filter_default;
-
-			if (ath11k_debugfs_is_extd_rx_stats_enabled(ar))
-				tlv_filter.rx_filter = ath11k_debugfs_rx_filter(ar);
-		}
-
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ab, ring_id,
-						       dp->mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RXDMA_REFILL_RING_SIZE,
-						       &tlv_filter);
-	}
-
-	if (!ar->ab->hw_params.rxdma1_enable)
-		mod_timer(&ar->ab->mon_reap_timer, jiffies +
-			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
-
-	return ret;
+	return ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 }
 
 int ath11k_dp_tx_htt_rx_full_mon_setup(struct ath11k_base *ab, int mac_id,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..8f0732472e3a5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -34,6 +34,7 @@ ath11k_dp_tx_htt_h2t_ext_stats_req(struct ath11k *ar, u8 type,
 				   struct htt_ext_stats_cfg_params *cfg_params,
 				   u64 cookie);
 int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset);
+int ath11k_dp_tx_htt_mon_status_ring_config(struct ath11k *ar, bool enable);
 
 int ath11k_dp_tx_htt_rx_filter_setup(struct ath11k_base *ab, u32 ring_id,
 				     int mac_id, enum hal_ring_type ring_type,
diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 7ce85b0198824..e9b4d58cfffd1 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -6570,35 +6570,6 @@ void ath11k_mac_drain_tx(struct ath11k *ar)
 	ath11k_mgmt_over_wmi_tx_purge(ar);
 }
 
-static int ath11k_mac_config_mon_status_default(struct ath11k *ar, bool enable)
-{
-	struct htt_rx_ring_tlv_filter tlv_filter = {};
-	struct ath11k_base *ab = ar->ab;
-	int i, ret = 0;
-	u32 ring_id;
-
-	if (enable) {
-		tlv_filter = ath11k_mac_mon_status_filter_default;
-		if (ath11k_debugfs_rx_filter(ar))
-			tlv_filter.rx_filter = ath11k_debugfs_rx_filter(ar);
-	}
-
-	for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
-		ring_id = ar->dp.rx_mon_status_refill_ring[i].refill_buf_ring.ring_id;
-		ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-						       ar->dp.mac_id + i,
-						       HAL_RXDMA_MONITOR_STATUS,
-						       DP_RX_BUFFER_SIZE,
-						       &tlv_filter);
-	}
-
-	if (enable && !ar->ab->hw_params.rxdma1_enable)
-		mod_timer(&ar->ab->mon_reap_timer, jiffies +
-			  msecs_to_jiffies(ATH11K_MON_TIMER_INTERVAL));
-
-	return ret;
-}
-
 static void ath11k_mac_wait_reconfigure(struct ath11k_base *ab)
 {
 	int recovery_start_count;
@@ -6720,7 +6691,7 @@ static int ath11k_mac_op_start(struct ieee80211_hw *hw)
 	/* Configure monitor status ring with default rx_filter to get rx status
 	 * such as rssi, rx_duration.
 	 */
-	ret = ath11k_mac_config_mon_status_default(ar, true);
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, true);
 	if (ret) {
 		ath11k_err(ab, "failed to configure monitor status ring with default rx_filter: (%d)\n",
 			   ret);
@@ -6764,7 +6735,7 @@ static void ath11k_mac_op_stop(struct ieee80211_hw *hw, bool suspend)
 	ath11k_mac_drain_tx(ar);
 
 	mutex_lock(&ar->conf_mutex);
-	ret = ath11k_mac_config_mon_status_default(ar, false);
+	ret = ath11k_dp_tx_htt_mon_status_ring_config(ar, false);
 	if (ret)
 		ath11k_err(ar->ab, "failed to clear rx_filter for monitor status ring: (%d)\n",
 			   ret);
-- 
2.53.0

