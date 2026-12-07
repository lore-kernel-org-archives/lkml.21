Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628491;
	b=iP2SNtxkUgk1bDEPLg80FK/m+EypT1mxHubzChMUfNuS1UXeF12tMPCbWhK4AVq1QcBC
	 r1Vdhu6JXlHMJmJBhVPcgkw4VSjsNqy5KfRglkBDh3Di7pCDS1To4R1qQjJeGNFhfmrZS
	 cCUIhI0bMM02xOVsL+163dD2hSqJ8tk1nKJHw5Ana0BAZePge9SAJ7XdCfKtr2LeQbkrO
	 BWTHlS/6VMe1W+wqypjHwhiRF4/OWY8JRIWnBZ+Vg7e+Qfr9ovexX7JsMLg/Dq13LSXte
	 ThqSzvocGz1JIWfwNtcV0w6bllqKKv99utjsJzDiuo0iRzXvCpXCVaVINL27eHlJR8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
	b=BAJafHZlrH5LXS7N2wtbTQkqCwtFtLc5W7+zqZdNkQ3WO0YiwWicuz1b3apYpugp0Q+A
	 H7CnVdSCzBJsJuOXbYpS5FZkLOaSibHbsGLmnCvmblrxUn2rHBU9xZrkucRgxzlcZvdlK
	 J7d7Zhvpf/7bloy4WEo6ZKDHUZJtbYcgRRsXiyo45lBXjIbTBEnueXTJUedpCHKHNwLl9
	 Qwd4VyPyUlQY+c9WtyLD5SBSB56yRvJbfLNkKAiZon8ojizB4GdsQBbXAj5eAgQ7y/r7E
	 95g2Yp5TOcliW+lEVwYbpsXvrVBdGFkg4hZBpGm9p1q1mWCofUAhs/WjMT1NVysaBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zQKFEL5q;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF5B606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF5B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zQKFEL5q
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c50aaad19fbso357446766b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628490; x=1797233290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=zQKFEL5qqS8lP7+QEXQVlo/GM3BxSPcVgqOI/onYt47r0OpcG1oy/TLzjPFREun7Ol
         uJJYlecDySgdvKhtxu8tfFfNbj4lWlNxF911GUmaDRCL16qxnppmRnEEWNeJkgMgRLmB
         r2baVipqKE4zGPnNa/1ClPWRHAvM6XmBMS6JdJEf9lNmLfP5IL806qh5BvrQpTuxG6Cc
         bvHSNzcsxy8z5xdztOPBONb+thAqnHxwKZLL73oxPd0FoNo0lzuWbb2+n/kANeZaCx9D
         L+d2ShjJ6gvP9JqucjKAHfN3mW8pKTjtXXJPTBXzV1EVs1PhEwykosTF4LDfXxu/9ufC
         bO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628490; x=1797233290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99dTw/L15lNDwH/moPlPXyUZjEQrctPkNhf38Mmf91s=;
        b=mW89tjqO9wrhjawACTp2rRwJzg7r/Z22Dh06/QD1FsFajTKzeJy5YUQTTsk7fQd1Bo
         jGVeQ/hfWzwFJXTH1Fd3U5/3P7rib+4pizWgcrTP7eAULFeM8PIbbNfcB49KA7uiAdTf
         4s0sA/r/NL9uVy2jyACuonLyj4cCTM5FYXZF2bZfVzmMdETpHdR0FSccNs6EB8Ww4DrJ
         biw8ihA1t42vNmAVZmesqQGaH9vukHlwL52a4fV+6nmgnKdWu7vC4JZAwhi6V1AeNj7x
         dX819AIASA7Hnn4HYbZhM2A9+jV/ZH9p27F8OnhWuy9+FToPF2R85a3WEa+GeIpR6lOa
         h03Q==
X-Forwarded-Encrypted: i=1; AL+hErHUEuC8b7BOTmBdFy9yA21G/GoKYlW//2fOcDZu2lv9ld5oDLC/JXwc/U69U9MZMyjGUfc7CMmhx/UoM+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdPgO2/Q62c/dbmJfe/qaaPiEr79BnJ/xtfhPOqeMkyH6oaw0I
	/jKzjBtlmoB0lLWU/YLievsVLWulBxRlUi+1fMKFBCYhstsKKY14CnWT7BOch9pt+Q==
X-Gm-Gg: AZFdTZft2zO2QTU/ybqQ4L2xOaDtHgHgIyJn+v5CW/HfSIEJXwxrHz/wGq8pMTEpILL
	im4SY1uNcVyViHa6kN6iapbz+HL0NY2OVG1X38Ajhwx9wDdcYgckZ8QGR5fNzhXLp7caFgCEwL0
	C0HdBcP6sb0QeuaUYXLzhLSTbSa1UqbUeZbowaje1UztsET4u4ib9edjUyaN2D8W9M2ex3MT5K+
	lXsA3GN9XLzkIBS1ymYlpHm/V9rsddbK3XKpzn0/Y+26X5W9tN5JakZh+Lu80P/A+o4dGIuK987
	oWWRkaD+KFjatsVv8BDF3UAdHUIUQXxrY1CFO9h8ADSEuutOtpN/s/4eOBhqvM9bJD8WJcGVF+Q
	hW3Bup0VDdRCqA7XOuVmQdOM8GZwwb+1n7oD7w63cqB7mwTOcrmpEMAGnsJVxP2eWtfO9nHEhke
	uH3NO0AHw2EvXPWJDWFLrRU2+amsLwPkdSQkIC2M6IZ3klhA5xpLQgBF9GSIoJK75RBl6JYao8E
	c31OCJPsLT3Efdn8Beg5lynl8SInfMlxcLsdoQMmmw7Y+FNuI6Nf3wW5oehsRubP0K5Qt0sXBmn
	9Tw9ZnoJPn8pZpcjofLCYorsTYQ/ml55DlPZb3kU3BerzAJRj67Jzm1hVBKT9ExGJSNiIhCyIb7
	JsMOAVXzXJLevmVMxtMJc+Z7f84Il0q9GEC3J4PULnclEyy6vMzl12MDw5cq8QKbgaZuUGCJBLO
	IuAS13eS65vlHPHnDR4sy0MehVvMYzGxRe2rwLcNipgEGHb2gm9rb+B3Xopl0kDAu86+75WQ9MA
	LvIXqKLaosTOLmm1+h0J/gjA/xj8DR9s1D1KzQ9cUJkToURdarkf3CPH1DNoDBFsE3XGV7D+5k8
	NmlSNoE2+Uu9qJbRYLfD8dmlo82qksfMKrr54ubeCSpzLuqLZy5RjmqUBMJ/NaiG
X-Received: by 2002:a17:907:841:b0:c4c:f85f:aa2b with SMTP id a640c23a62f3a-c52624b80bfmr546467666b.24.1796628489827;
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 09/10] wifi: ath11k: hand the CPU only the part of a REO buffer the device wrote
Date: Mon,  7 Dec 2026 08:27:50 +0100
Message-ID: <20261207072751.1536114-10-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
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

The REO reap takes each page pool buffer back from the device with a
dma_sync_single_for_cpu() over the whole buffer, 2048 bytes, while the
device wrote the descriptor, the L3 padding and the MSDU, whose length
the REO entry carries. A TCP acknowledgment, which is what a station
sends back on downlink, takes 453 bytes of it on IPQ8074 (384 of
descriptor, at most 3 of padding, 66 of frame): on a non-coherent system
the invalidation walks 32 cache lines where 8 hold what the device wrote.

Take back the descriptor, the largest padding of the two padding fields
and the MSDU length of the entry. The buffers of an MSDU that spans
several, the one with the continuation bit and the ones after it on the
ring, are taken whole as before; whether the last entry reaped had the
bit is kept per ring, so a chain split between two polls is still seen.
The length taken is recorded in the frame's control block, and
ath11k_dp_rx_process_msdu() takes back the rest, up to the length the
descriptor gives, before it reads the frame, should that be longer than
the entry's: the CPU never reads a byte of the buffer it has not
invalidated after the device wrote it. A line past what was taken back
is not read and may hold a stale copy; the page pool syncs the whole
page for the device before the device gets it again, and the reap of its
next frame invalidates what that frame covers.

A buffer of its own, without a page pool, is unmapped whole as before.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: rebased on the ath11k_dp_rx_unmap_buf() of the RX fixes v4 10/14, so
a buffer not from the pool is unmapped in the direction it was mapped.

 drivers/net/wireless/ath/ath11k/core.h  |  2 +
 drivers/net/wireless/ath/ath11k/dp.h    |  4 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 72 ++++++++++++++++++++++---
 3 files changed, 70 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.h b/drivers/net/wireless/ath/ath11k/core.h
index 4eb40e674c14d..6b05b2e4d9268 100644
--- a/drivers/net/wireless/ath/ath11k/core.h
+++ b/drivers/net/wireless/ath/ath11k/core.h
@@ -142,6 +142,8 @@ struct ath11k_skb_rxcb {
 	u8 tid;
 	u16 peer_id;
 	u16 seq_no;
+	/* the bytes of the buffer from its start that the CPU took back */
+	u16 sync_len;
 	struct ieee80211_sta *sta;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/dp.h b/drivers/net/wireless/ath/ath11k/dp.h
index 5e973c337cb2f..861cf65c5218a 100644
--- a/drivers/net/wireless/ath/ath11k/dp.h
+++ b/drivers/net/wireless/ath/ath11k/dp.h
@@ -234,6 +234,8 @@ struct ath11k_pdev_dp {
 #define DP_RX_BUFFER_SIZE	2048
 #define	DP_RX_BUFFER_SIZE_LITE  1024
 #define DP_RX_BUFFER_ALIGN_SIZE	128
+/* The most L3 header padding the msdu_end TLV of any chip gives */
+#define DP_RX_L3_PAD_MAX	3
 #define DP_RX_PP_ORDER		1
 #define DP_RX_PP_FRAG_SIZE	ALIGN(SKB_HEAD_ALIGN(DP_RX_BUFFER_SIZE), \
 				      DP_RX_BUFFER_ALIGN_SIZE)
@@ -279,6 +281,8 @@ struct ath11k_dp {
 	struct dp_srng reo_cmd_ring;
 	struct dp_srng reo_status_ring;
 	struct dp_srng reo_dst_ring[DP_REO_DST_RING_MAX];
+	/* the last entry reaped from the ring had the continuation bit */
+	bool reo_dst_cont[DP_REO_DST_RING_MAX];
 	struct dp_tx_ring tx_ring[DP_TCL_NUM_RING_MAX];
 	struct hal_wbm_idle_scatter_list scatter_list[DP_IDLE_SCATTER_BUFS_MAX];
 	struct list_head reo_cmd_list;
diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index cc34161007e46..b00c902819227 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -546,23 +546,60 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 }
 
 /*
- * A page pool buffer stays mapped, the CPU only gets it back. Any other
- * buffer is unmapped in the direction it was mapped: a defragmented MPDU is
- * reinjected in the buffer of its first fragment, which the host writes and
- * the hardware reads, and is reaped like any other RX buffer.
+ * Hands a receive buffer back to the CPU. Of a page pool buffer, which stays
+ * mapped, the first @want bytes, or all of it for a @want of 0 or past its
+ * end, and records how much in sync_len. Any other buffer is unmapped whole,
+ * in the direction it was mapped: a defragmented MPDU is reinjected in the
+ * buffer of its first fragment, which the host writes and the hardware
+ * reads, and is reaped like any other RX buffer.
  */
-static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+static void ath11k_dp_rx_unmap_buf_len(struct ath11k_base *ab,
+				       struct sk_buff *skb, unsigned int want)
 {
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
 	unsigned int len = skb->len + skb_tailroom(skb);
 
-	if (ath11k_dp_rx_buf_is_pp(skb))
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO2_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+	BUILD_BUG_ON(FIELD_MAX(RX_MSDU_END_INFO4_L3_HDR_PADDING) >
+		     DP_RX_L3_PAD_MAX);
+
+	if (ath11k_dp_rx_buf_is_pp(skb)) {
+		if (want && want < len)
+			len = want;
 		dma_sync_single_for_cpu(ab->dev, rxcb->paddr, len,
 					DMA_BIDIRECTIONAL);
-	else
+	} else {
 		dma_unmap_single(ab->dev, rxcb->paddr, len,
 				 rxcb->is_frag ? DMA_BIDIRECTIONAL :
 						 DMA_FROM_DEVICE);
+	}
+	rxcb->sync_len = len;
+}
+
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	ath11k_dp_rx_unmap_buf_len(ab, skb, 0);
+}
+
+/*
+ * Takes back from the device the bytes of @msdu past those it took at the
+ * reap, up to @need, for a frame whose descriptor says it is longer than
+ * its REO entry did.
+ */
+static void ath11k_dp_rx_sync_more(struct ath11k_base *ab, struct sk_buff *msdu,
+				   unsigned int need)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
+	unsigned int len = msdu->len + skb_tailroom(msdu);
+
+	need = min(need, len);
+	if (likely(need <= rxcb->sync_len))
+		return;
+
+	dma_sync_single_for_cpu(ab->dev, rxcb->paddr + rxcb->sync_len,
+				need - rxcb->sync_len, DMA_BIDIRECTIONAL);
+	rxcb->sync_len = need;
 }
 
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
@@ -2953,6 +2990,8 @@ static int ath11k_dp_rx_process_msdu(struct ath11k *ar,
 					sizeof(struct hal_rx_desc));
 			goto free_out;
 		}
+		ath11k_dp_rx_sync_more(ab, msdu, hal_rx_desc_sz + l3_pad_bytes +
+				       msdu_len);
 		skb_put(msdu, hal_rx_desc_sz + l3_pad_bytes + msdu_len);
 		skb_pull(msdu, hal_rx_desc_sz + l3_pad_bytes);
 	} else {
@@ -3110,6 +3149,8 @@ static void ath11k_dp_rx_prefetch_frame(struct ath11k_base *ab,
 int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 			 struct napi_struct *napi, int budget)
 {
+	unsigned int want;
+	u32 info0;
 	struct ath11k_dp *dp = &ab->dp;
 	struct dp_rxdma_ring *rx_ring;
 	int num_buffs_reaped[MAX_RADIOS] = {};
@@ -3150,6 +3191,21 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 				   cookie);
 		mac_id = FIELD_GET(DP_RXDMA_BUF_COOKIE_PDEV_ID, cookie);
 
+		/*
+		 * The device wrote the descriptor, the padding and the MSDU
+		 * of the length the entry gives. A buffer of an MSDU that
+		 * spans several, which follows one with the continuation bit
+		 * or has it, is taken whole.
+		 */
+		info0 = desc->rx_msdu_info.info0;
+		want = ab->hw_params.hal_desc_sz + DP_RX_L3_PAD_MAX +
+		       FIELD_GET(RX_MSDU_DESC_INFO0_MSDU_LENGTH, info0);
+		if (dp->reo_dst_cont[ring_id] ||
+		    (info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION))
+			want = 0;
+		dp->reo_dst_cont[ring_id] =
+			!!(info0 & RX_MSDU_DESC_INFO0_MSDU_CONTINUATION);
+
 		if (unlikely(buf_id == 0))
 			continue;
 
@@ -3175,7 +3231,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock(&rx_ring->bufs_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		ath11k_dp_rx_unmap_buf(ab, msdu);
+		ath11k_dp_rx_unmap_buf_len(ab, msdu, want);
 		if (cached)
 			ath11k_dp_rx_prefetch_frame(ab, msdu);
 
-- 
2.53.0

