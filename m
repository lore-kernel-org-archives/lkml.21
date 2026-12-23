Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028492;
	b=e5cB6Pf6J6L2J2bbplcTXNpCiBqh7MEsPBw/qhAOTPXXEiArvkaeaPbLHuPS5/zofq2X
	 XZa+KusmnNjur55HqlHNfpI8AtmT0vBJ8tgtj83sodjoO0Q8ZbxUJ2qvA5XlUxwkJTYUK
	 xfg4gth8L/wgYjXu4iJQddOtl7etS/mw/wviRZCcVHZ1EfjN/m0zHFeVn2cNv6X91XZsI
	 OC60pkVgotgZ9FBbs5kDRfYUM0V8EV91/w4Q1nloyT8orcZQ3KrizgAKIxFr/cB9+3Yz7
	 mGqHrhgHDhYxbvWXy+8YFPEaN65K8OCScMAQpq4oSU9IEHSQ5oKBiipBt1SFKxqkI7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
	b=5PBP62aQ0TpVRpgEMomM0wLfkAGHgG4CxoSpbYAcjsNIrW3ERoEHqrz+sYjC5VeilgVW
	 7Gzgovdmzu3wq0WnS/+LzsoW/nA4KcNBsAcjbkNb0gdcfnQcP/QCpaMfx8xZzwQqs9NVs
	 qDWZuiM3HVfHcs3rZnM4r5kps7TS9Ir2AFiOrH0gQbajuBCivCUnN7d6B16KqpDtNil5L
	 wL4hgEh7NIYYwDxRwO5flDyzFjR8J25dNrcqPrKbjE7HBTnhgYFiXRDGvvZAKa/GzQ5NL
	 q1G+poiFmj7enEmLOTQPk/EOAdNeo5FhZxngX9IuGi00YFLPvpdqC9mrxPvNyM2qewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HEsdvgVw;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3174960A2600
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3174960A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HEsdvgVw
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c559e9bf774so239516366b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028490; x=1798633290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=HEsdvgVwdPtY6Y9cWjdzWS5s32tRCkS0xaLz+HVntde8VLVGP8SV74CzIpmrJnSs2Q
         ZmEuAjUXPUDQr25NDDiNR6H1gjm8M5Yqfmb5NwuB+MtNFunyNwkV1NIgn8JZH0FRLC8D
         1pcUXnpqIBJswdBVAp9R+lvOC7970BaVyaiUvpMYnlJ/wFmqoqHUJuB5x7Zr1v8wDvf8
         q5gJ5YefOn9PHJ5mQVGYLbRb/QVhSZaOJQ3lx+SdMBTZLTaPxTyWkjXMnzt/DSYLYMtR
         p502lJpyBWkhLupQwGSEW+AR3/25N+Hw6EonsclUYHoOwShtdlSXX6YY1d02LC49PsA6
         O/Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028490; x=1798633290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CxFM+BlQHH88t6seQSvU+n3DirNodHcJnXAWkczJwIE=;
        b=CojaeZYbXSr6IwsKjLk7uMO6Rs1Rl2Wrjmcp1Y74nJlpdlt9XMU9Jb0rmj4luEl+qy
         LhckqFudGs0sx/8T8+4JccazRv0g+h8YsHRqGSStM0tbQ0jNYjQb6ZBwA80iKlUkpDMG
         jtrilVWzCNO48w3/Che0lCmt3kWAzSbgH2NIz2qXSaeRi3y4Ud08RTxc3AdKWPGhsNyo
         Yh34vzYX/0XapiG1JzBd/pwVfzAFtOWft31WkHWR+W//oxTzdzm5y8kufbZaC/RB5+Eh
         do/kgqAbk7GsAILtAlfR+PUzHNGuue3Uw8xk5Om4sgDC1zXNQeTqrfXpoAPWU5wc+MZb
         3SIg==
X-Forwarded-Encrypted: i=1; AL+hErE7LnW8ItIfdri68I5i14y/jh8eYU6n25cheM0jd+gvDcxrSP59ZU6A8JSmLNxh13huqVJ/XMLZDBeNbKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2RCkvKQ/w5DCD8GQXOxfbBuUXBgPgDMDyiWX4vMv7EE19PJ1k
	CSGaxd8F3iFQLHYPt3yNwVWgbZhWzY/iiCElQlMWKeRkNGPZzSa5wXYvdelq+zjHYnPFgWDDwAX
	jOGfe2yRb
X-Gm-Gg: AZFdTZfMJApxv3Y91iRE+jrZ/p/B+UTF2nbycuap1qasaEPwpqbs9SY0jwwepTRpZHF
	JwNimRe/Cl2TKDJR6rJCeYVdhrcG4Bvwbf94LNCr5VXmOWAyRBG0srb1U9kZoA5eEL+PHj0eio0
	nrHminCYDFmVbjsFsg0yqMDsNajiIgUub8/B06rT6N2L4J9A8LH6wGMRLXb3rLzExzVgw1blvjs
	Wl/1nlWjBXhTUBhjV/eQqysKScN1+HhU1oZct6AQQqjJ0n9+ZCRp1McHTkAgkpHFJ8s5Sn+2PWu
	u8q4fbh1v+6dkjo7P3BRTS7WqL6m9yy9p6Js6utpWg81J9UqjvoeFTc81+PsnBiXvHgI9qvHSSs
	yHkTL+epPyEJTLnnMdaWFjB9FxmSH6vgC0pjaaCIsoT2EAP3lUnDQ91G01rKYagHqvhlpjPKsQu
	HWKjqvW8GFgpXuhS7HmlzNY3V2LT6BZoIr162Az0uElIhlQEtTlyH/2aJSNCuFPwroHRpPnHei6
	YmzuQ5O82bfvlAvM+JhlTKyhybyBUxM2sWcgLSmaGBv2l2BG91qnrYrZuNBFlzKWxLe2zomdyn8
	Tcu0bcl3u7mk3pkqN6GlEEryOt++o5LLcLqf00Zbe2t9m5sy7q/Xcl57LsP6mKfVZ4JlXhPIJVA
	6bxLZJG2NGTs/jesR7h3N4DVni1dA1Ad6VpteHI7CDicT65nEMDjZ6rmqVzZ7bWcowtjM7CeJo3
	3b1EeFjfrbJgx7I+x14Ltl58jCQtKf984fHP3rAJVRcV9iRxjO8Y2zHSg5aHcf0BIvPzSxa/hg7
	xfbhTudxR3Z110gpgohVCAJY3CVzVpay47CVcjYJs6YipvWrztFMV2XD8Bf4qcmXlr6PR8YhcQ9
	UaDFrIUetUxV8t7A5pD2rRhIono2Xsj3aQ==
X-Received: by 2002:a17:906:7311:b0:c59:8939:43d9 with SMTP id a640c23a62f3a-c59ea82d961mr385677166b.41.1798028490560;
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:30 -0800 (PST)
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
Subject: [PATCH ath-next 03/11] wifi: ath11k: restore the filter of the data ring after monitor mode
Date: Wed, 23 Dec 2026 13:21:18 +0100
Message-ID: <1863cca0c22af93efa7686af7e897e0744cf5efd.1798009677.git.julius@bairaktaris.de>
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

Chips without a separate monitor ring, such as QCA6390 and WCN6855,
receive a monitor's frames through the ring for data. When a monitor
starts, ath11k opens the filter of this ring for all frames of all
networks. Nothing closes it again when the monitor stops, so a station
goes on with the filter of the monitor until the firmware is restarted.

Send the filter for data then: unicast, multicast and null data frames
for this device and block ack requests, as ath12k sets it for WCN7850.

Fixes: 701e48a43e15 ("ath11k: add packet log support for QCA6390")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp.h    |  9 +++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 84f66839f0c6d..aced5ad0f4dd2 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -975,6 +975,15 @@ enum htt_rx_data_pkt_filter_tlv_flasg3 {
 		HTT_RX_FILTER_TLV_FLAGS_PER_MSDU_HEADER | \
 		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
 
+#define HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING \
+		(HTT_RX_FILTER_TLV_FLAGS_MPDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_START | \
+		HTT_RX_FILTER_TLV_FLAGS_RX_PACKET | \
+		HTT_RX_FILTER_TLV_FLAGS_MSDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_MPDU_END | \
+		HTT_RX_FILTER_TLV_FLAGS_PACKET_HEADER | \
+		HTT_RX_FILTER_TLV_FLAGS_ATTENTION)
+
 struct htt_rx_ring_selection_cfg_cmd {
 	u32 info0;
 	u32 info1;
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index d0015ace5db21..f0fbef4e335bd 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -1225,8 +1225,15 @@ int ath11k_dp_tx_htt_monitor_mode_ring_config(struct ath11k *ar, bool reset)
 						       HAL_RXDMA_MONITOR_BUF,
 						       DP_RXDMA_REFILL_RING_SIZE,
 						       &tlv_filter);
-	} else if (!reset) {
-		/* set in monitor mode only */
+	} else {
+		if (reset) {
+			/* Back to what a station or an AP receives */
+			tlv_filter.rx_filter = HTT_RX_FILTER_TLV_FLAGS_DATA_BUF_RING;
+			tlv_filter.pkt_filter_flags2 =
+				HTT_RX_FP_CTRL_PKT_FILTER_TLV_FLAGS2_BAR;
+			tlv_filter.pkt_filter_flags3 = HTT_RX_FP_DATA_FILTER_FLASG3;
+		}
+
 		for (i = 0; i < ab->hw_params.num_rxdma_per_pdev; i++) {
 			ring_id = dp->rx_mac_buf_ring[i].ring_id;
 			ret = ath11k_dp_tx_htt_rx_filter_setup(ar->ab, ring_id,
-- 
2.53.0

