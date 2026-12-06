Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575471;
	b=1eJqtkUFRs9Afex2FYCh0+hSlSeFsJx+NNKxvfzKCgzfRzgPlhdPKNkj4BAh3k1FZ8yu
	 np+TgUZRtISMdDeEWHbZPWn9l8kpENwhLjuHPYL/o26anUJxwPUBXzyCfJ+e2OZl77bEK
	 +bR1ITt3IkdBisJyOOKM7XkZOueVfDf0Y1Lx+Ag0ROi2tbYQNv70bdQANcqRW6Xdz6MK/
	 7GIIXlx0cicLLO96pASmVowRSgJ5eqaBBMW8+CaLtie+JoYdly1r9Q6qzfY5ZrOHYkVQ2
	 YXfoESKyh+whlfHXFj+SwaTubYY+uJs80BsdGNbfpAWl79mmFisPsznARJ0j551cSUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
	b=DVZjadJylznhKLZWO3AHvYGGGcCtniOWsEnwjqANFY9gCPez/hsxthn/NOvw4U1mhBoE
	 BucttPhBTCwB4MzmqFGv3ljVMeV7xmylW8ySFEebEtW9VxEI6SfVYLZexiC+97RuTvJGX
	 Ir7IOjj/OZXiN6hweAqzGzbDZGFowjhllnxybufELYzI91X7ytA4r3iYKQ9ItfhQYfugy
	 5fqM/i/3XffI9p2BDgPMIORAUaz6WFTWE02LunGAe5qU0Vn/IbdvbXgjGFzFi1euUBKkE
	 0OKMOsmexEBHzLK/To0OB9Cw4ZmtocP/79L6vWYyfHAtdHOfy89sGvlBbmsyNRVb9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=twRxFjvp;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA04C606A68C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA04C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=twRxFjvp
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3347681a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575469; x=1797180269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=twRxFjvp/fQ4F/Sel7MUBnt+pWCfYVe1457SFUfwwr7NUX9v+0E69Wjhr8it8fnLf0
         VT74BlS0lhAEXNpglehM4X2v3CmGYjp7ztfHtAg7n13twNDIdWFFuq3oj+HdX37b299J
         wAUoJ8kibNmvYflKHKbxfoW/s53h4wYo1qjg+3tfMVwzctn0k3Guf8Ch/wmrWIcOfYNi
         S5vahgTzXG/XUSG8cU2DlI/C7TKPzVXSQ9+YMw3o6+Lu9Uz7TNE0EwEbxq/R02ImffAX
         AUHjao1dhznYQwW5pK5E822bTQj4xMPE+7ROySthRVzrjVP2irFxMtyEZOEaodfayYOT
         SLWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575469; x=1797180269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVI+E4lVvzH0xPK1nGkKBrD6HT0i5I2VokmnzzKBYKc=;
        b=fCb94JJDTItVYWvIbw0CLcsbYzTTw+OdBgLQfTaE++rbyEhHnRdSD4dTVLvzGoUOXG
         jQM4kLUt8JODFbV21cQn2vmATSrwbzkRz3tTfKDBGaQpZvEm8UzMUY5gX7xwu6HJrr4U
         n8OU7JpTzNZwK3QVmFQEkcN+TgEb1n7yglrHSF/w6+HJnCG8Mrt0HvQbdN1nsms9OHTj
         twBNbZc7NAXbmOe9ep5obheALd/CjC/jtwLydbCBa7KUAvBt97+uK3TtfdcuYuYzB/uo
         pEZ9rMeZEgRDIuP5qg18C8qSIxVi5/eO7+eOv/gd+rlV7ln7LafbmmCzEQD1kKQUMOb0
         hamg==
X-Forwarded-Encrypted: i=1; AL+hErHf///vRecKrYoOw7FidPqESZoMHlLjzA05YpDn3yScat0Czr9p+8n3YAo58Bb5F1sf90xDlmh+TgyzpAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSyCMrtbj7GNAVyLUf98ohQx8zDNNi/3EEJtrkWu6vzEW/79R+
	4mFxyIp7gAKu0Sn8LOVDa4rmkKxIkaQcT/bZL1RI7inIbAgdLmNyPsc0eUBuMcaa5Zr79xjmVR6
	IBiKyTa1e
X-Gm-Gg: AZFdTZcYOie2B/Mw11+QtUMT91fjpcjoge4a55BLunbbMtQZy491HLWAz1YaUsZTn8h
	H++xZvvDxYTMfbuvqmLnPjdB/fDDgxF0V1WVc8ZziEg9uARRa3bNIP0Rg62fshkOPqoWK19N9y+
	Or8ea810DydM9tuLYlxdbxM94xxYidmKqBZhqxPEJMNzvm0ibkt9hh7gWaiBTBmmby0SaR+CXh4
	nTDRVhoDEK9vsIcqfNGmf3A2CnJ+Ei9U7A+1M956jBUy4XvoyZW3Ty5fCLI+mX3Y6xxpxPEvaIn
	gn8CnXw4gOX31C4XRpEfGuI+415i6oCIflNfgm4YTfoL6cL0BYrioseqkPX/cG24ykqKkadu2HE
	kJGObIijPFEfzR5WIxYzs/I6EjaZORogXzyXjs/zBdfwxfH86LYJvaQ73A3N4D9BES+DuN7YRnU
	5ARFarTRCQ+1m5CHT5nP0tKrn0ZW0PXi2VErLDYEH9sUP+DjJYC3FGbL0mvOt1huhOMUwdDYQkM
	IwjFpYBJOkLo41TtpRS1jIGXyZ4OX5wxnjUd13fWrEdcRT7v2WYpLdxyRD/AFXfjgq26bD/k3Tj
	KLOsjDdNZ9vYv7qKS4MbqJrFaramvnuJYiuNTwp7bK9qvEi7hRH5ZIEGGe782JLgqypO3v5cYaD
	Hk+lWSBx67wV5JbH3PRt0U0yd1HNrvKW28/4EuQ9rnsn65HYod4S1NHXrs2oTUWJv3T9XzQnvjX
	1FuNd8sEGTmu6O1KuEjrvaJki0AqsauxJ33VklG5Nn5rFghmrFu2kzn4O1kOQyDgR8fYfn4dstF
	jbEabHvX4ZNzGOMEK7Q1B6XHapAi/jIn4mpCA158p4EXQocT4yb5xLP3xXnBrbJ9sR/+vi9tbXG
	SVdFuB8t2z71uTDTyWPGne95bQMvlMe6nqPHcdhzzLM=
X-Received: by 2002:a05:6402:1f02:b0:6ba:9025:53c2 with SMTP id 4fb4d7f45d1cf-6bcc192e4admr4528544a12.20.1796575469359;
        Sun, 06 Dec 2026 08:44:29 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:28 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 10/14] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Sun,  6 Dec 2026 17:44:08 +0100
Message-ID: <20261206164412.2654357-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206164412.2654357-1-julius@bairaktaris.de>
References: <20261206164412.2654357-1-julius@bairaktaris.de>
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

ath11k_dp_rx_h_defrag_reo_reinject() maps the defragmented MPDU with
DMA_TO_DEVICE and hands it to the REO in the RX buffer IDR of the refill
ring. When the REO returns it, the reap and teardown paths unmap it with
DMA_FROM_DEVICE like any other RX buffer. The DMA API requires the unmap
direction to match the map direction, and with CONFIG_DMA_API_DEBUG the
unmap is reported.

The host writes the buffer before the REO reads it and reads it back
afterwards, so map it DMA_BIDIRECTIONAL, and unmap every buffer of the
refill ring through one helper that picks DMA_BIDIRECTIONAL for a buffer
with is_frag set, which ath11k_dp_rx_h_defrag() sets on the reinjected
buffer, and DMA_FROM_DEVICE otherwise.

This is the fix Lorenzo Bianconi posted for ath12k, "wifi: ath12k: fix
DMA direction for re-injected Rx buffers" (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 49 +++++++++++--------------
 1 file changed, 21 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index dd1197f849f98..066665af6535a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,18 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* A defragmented MPDU is reinjected in the buffer of its first fragment,
+ * which the host writes and the hardware reads, and is reaped like any
+ * other RX buffer. Unmap it in the direction it was mapped.
+ */
+static void ath11k_dp_rx_unmap_buf(struct ath11k_base *ab, struct sk_buff *skb)
+{
+	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(skb);
+
+	dma_unmap_single(ab->dev, rxcb->paddr, skb->len + skb_tailroom(skb),
+			 rxcb->is_frag ? DMA_BIDIRECTIONAL : DMA_FROM_DEVICE);
+}
+
 static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 					 struct dp_rxdma_ring *rx_ring)
 {
@@ -445,8 +457,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2832,9 +2843,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3572,7 +3581,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3638,7 +3647,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3859,7 +3868,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3877,10 +3885,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4324,9 +4329,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4394,7 +4397,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4449,10 +4451,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4923,10 +4922,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
 			}
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
@@ -5555,10 +5551,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
 			rxcb = ATH11K_SKB_RXCB(msdu);
 			if (!rxcb->unmapped) {
-				dma_unmap_single(ar->ab->dev, rxcb->paddr,
-						 msdu->len +
-						 skb_tailroom(msdu),
-						 DMA_FROM_DEVICE);
+				ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 				rxcb->unmapped = 1;
 			}
 			if (drop_mpdu) {
-- 
2.53.0

