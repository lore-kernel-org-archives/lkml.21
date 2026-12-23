Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994880;
	b=kWPlarP5X+Qj5trq2tppExZ+08+m3DCE8MGKsZ36E3ni1wgGMWAl9oVVnKjONeQ9PzUs
	 imf3DYG7lh2Io/MOxxvzK59EvEZ7jQnyFS+OcznwjHdZVBd/ySlQrw50c78XvFNklZJ1x
	 UnmPmbccUalb9fLUnRpdV87r51n2NCKj1bvrOmASf1+WCpANTiWjKGqiKEGTGbkEXPBZO
	 9jrhlCTRm1NM3mQyMH5B657RDKy+LNBRnslbp1OiqOsibUiFU7/2xxO4a7mHrKLIIsKXI
	 GbvdplifVyi91fbSOX6irqK8L/CBqbYEG6HVTepzUHD5ipX4mPhgvbg4gPy9tLWC/dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
	b=qko3lRV1/JJE/hTC9+rCx5ZYwCTeXrlDTD2wmfMSbx25VaxrpdnRd0YX4RDk6q4YOIKa
	 BVSlnvDqJwWnE1+oWRSQTv7H1Soj4yRfkJ6i2GB8Z7HvbB83ZZCgLp+YhqVDB2AQRcrHo
	 maUh6pk5Ue3yxqtinjTpf6KIQaYk8cKTcip0jBodZLkRqxtKDvT38IDTE+NxSghITl2Dj
	 Cy6a88v7QfjJrh/VM3/blx7LImDVqF0qFUsJzN24tvgkRhor+0WlCnJFKkY7xZciSd94D
	 GCOVMF2zLv//EYDvZ6MDe2kgTUYAhmDeNrMIyNvIdPia1PVc52JSjYIRK1oig6kgh+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="ZnJ9/LxP";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C5460A383C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C5460A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ZnJ9/LxP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c530a7692bcso173661366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994878; x=1798599678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=ZnJ9/LxPx/4KiU00ucCtGjrzX8Lo9vkdumLslLycsFDIDVE41uwnTP/aDUWRM6QT3v
         PVL2jagTR2xrTX4aFoBVu/S1DPvNyPI8UkzAY3SZ1JeIv3aEeZakjFGDYcR68o4Vkpq+
         OkdIveX8L6gLzVllt+o4hG+hpzBG4nZqQghUqEpgazV2sAXDKIE1yKeFTIGAMPtnIIKN
         tjqp+qMyVKd86qsbd8iAobgzaXLO6osWAs5cW6VxsO02D4Ohtwea+tGgDbQZvzntYK9b
         tDYvM7Fgpd8CNiq/CYV1CmEDqaGDOTUQ6FEudrWyE1u+PVaGf+hNEY/NFMQ5KZ5LgdNw
         Njmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994878; x=1798599678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjTsN2Jzns+nbbjIBVbMarfmUIQGYI/8aEvFnKfOsQI=;
        b=Cp01oRGHhiOCc3hZYisrQHPf3OlBakTvMWhug7lNSGMNp02UrA2f+v5AeSBmCDm364
         4S7mCDAEIDwpA5T0aKe3d2ye2rFDCMhg0T2dFA5vDBmktXEEKPEWwUnzlcC5MsIlpF75
         hB7OkHvpnTwAliqLXNjm9vhjzZpL2s6IzYBn5hToMcgNRVL9h+0GJ4n1o68yI9jrndeu
         OMUk++kqj4O9p6AyX7CO2sXFeX92NIq0XZsymZSl0u3Qr2lfdXgKqJ0TbvdTP52X5f/l
         ywo09oUy+WVrTtlgNC8STzFpBAUVQs8qnP1LnUbFDUkBIreX3nq/tWwygFGwx75vaXpY
         avAg==
X-Forwarded-Encrypted: i=1; AL+hErHQt+ZHPXt4dfExLA59JcjVxUycax7eVsUl8AsvgK0SSsVpu6lvbHOW9UU6Lj9F4bzuSUOmrAd9L/psT5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0LqKC7sSIdf5sOWtRgsrwjo3AETliaw6DACt13/Zk64nAKzN7
	apB+AQBvwY9/88vhBdOke+ZgKh/oPIK+kpSWiLdgnkeYvqKFswuA1MNWXBCur3Banw==
X-Gm-Gg: AZFdTZd/4Mv6ssRQz5jOfVgNqXVc2/Qz/4MUVvAPFGTZZV+R7CYx1czbiZJDBi/8okv
	OQsK+1TQUp1LhDvzdEgpycVTR+AcHxyAJyvL1ls1sgNPrt/ns6xc3m+uJCbgvONKuYysQ6vM7aL
	KlAXaZoOq42dabBZgEhkK/3xswQeWqpaE0LOJywruIQQEO0YAnkXF3jZJDHoyuhUhuPv1CqIrkZ
	vOXG0tY8QhxzKToVJayD3pN08/UyYX85F7FqUNB+jdDiL5KlfR58mS9j2LmzAGAEQ15DgpcEFTn
	SqPUrPpni7gjnK/sWj1gs962mMv5xMdyb3yv7dSRdxuJPHAoUT3z9Ekqhxy/nvbLOBsx9ylZqip
	AIlqpjVBDh2nnNBncbW5/N1xNqSKJVx86ofn8HzfN67MtjuDBBGHBKxaMB+y7mOo99RRzsQgaZu
	VTp05ZU7pr4yFRDIfey09aLkDbJD4beCN+QGsByISUJt1wgI39Ovg4yoTlE4aQuejc/Ob4w41PG
	kK+FbFD43TPj9p6D9TO0yW7Tsj/8x9wiFSYZBvv3Ts43nbF2w93835hvZJ45MuBwy5wYj9Y093B
	hMPvc5e/kKJmT7gBu6JhhyVSscQ7mv4CWQHWe+GueYe21QW1f44lyGQiMnYbR6aVnL6lBecCejP
	f8JAR3oo5Do/n537PA6I2dvPXk9ul8+5LjIPmnNi8+ExDRZK3bx/4nfZ9BK/a0cElEYP7XYEtd1
	oIXMUxSJjHUwJWAcxCesi2Uo0oO4qyio/ccwf/hC4XkkNVUl4E55TWRrrmHWDI9q+l5vR4W4JEk
	ik9xKhI4DFPctK9MR+QvfVehaMcQY+IhVHbZVf2wBSLRlJ16btB+MWHH75Z/WEGvf5qDGabF2u0
	Jqa14K+LPBCVDpbB+BlS4Xr8gSd9WXdWhA==
X-Received: by 2002:a17:907:9410:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c59ea941641mr290735566b.38.1797994878421;
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:18 -0800 (PST)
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
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 12/15] wifi: ath11k: fix the DMA direction of a reinjected RX buffer
Date: Wed, 23 Dec 2026 04:00:46 +0100
Message-ID: <66bccf201d1d1d98ad18719868f60848dfe96513.1797994596.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797994596.git.julius@bairaktaris.de>
References: <cover.1797994596.git.julius@bairaktaris.de>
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

A defragmented MPDU is mapped DMA_TO_DEVICE when it is handed back to the
REO, and unmapped DMA_FROM_DEVICE like any other RX buffer. The DMA API
requires the same direction for both, and CONFIG_DMA_API_DEBUG reports the
unmap.

The host writes the buffer before the REO reads it, and reads it again
afterwards. Map and unmap it DMA_BIDIRECTIONAL; is_frag marks it.

Lorenzo Bianconi posted the same fix for ath12k (Link below).

Fixes: 86a03dad0f5a ("ath11k: Change DMA_FROM_DEVICE to DMA_TO_DEVICE when map reinjected packets")
Link: https://lore.kernel.org/all/20261115-ath12k-fix-dma-mapping-for-reinject-packets-v4-1-27efef2890f8@oss.qualcomm.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 46 ++++++++++---------------
 1 file changed, 18 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 7188aad8d958b..426ba22c6de93 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -433,6 +433,15 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	return req_entries - num_remain;
 }
 
+/* is_frag: mapped by ath11k_dp_rx_h_defrag_reo_reinject() */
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
@@ -445,8 +454,7 @@ static int ath11k_dp_rxdma_buf_ring_free(struct ath11k *ar,
 		/* TODO: Understand where internal driver does this dma_unmap
 		 * of rxdma_buffer.
 		 */
-		dma_unmap_single(ar->ab->dev, ATH11K_SKB_RXCB(skb)->paddr,
-				 skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ar->ab, skb);
 		dev_kfree_skb_any(skb);
 	}
 
@@ -2839,9 +2847,7 @@ int ath11k_dp_process_rx(struct ath11k_base *ab, int ring_id,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 
@@ -3579,7 +3585,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 
 	paddr = dma_map_single(ab->dev, defrag_skb->data,
 			       defrag_skb->len + skb_tailroom(defrag_skb),
-			       DMA_TO_DEVICE);
+			       DMA_BIDIRECTIONAL);
 	if (dma_mapping_error(ab->dev, paddr))
 		return -ENOMEM;
 
@@ -3645,7 +3651,7 @@ static int ath11k_dp_rx_h_defrag_reo_reinject(struct ath11k *ar, struct dp_rx_ti
 	spin_unlock_bh(&rx_refill_ring->idr_lock);
 err_unmap_dma:
 	dma_unmap_single(ab->dev, paddr, defrag_skb->len + skb_tailroom(defrag_skb),
-			 DMA_TO_DEVICE);
+			 DMA_BIDIRECTIONAL);
 	return ret;
 }
 
@@ -3866,7 +3872,6 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	struct ath11k_pdev_dp *dp = &ar->dp;
 	struct dp_rxdma_ring *rx_ring = &dp->rx_refill_buf_ring;
 	struct sk_buff *msdu;
-	struct ath11k_skb_rxcb *rxcb;
 	struct hal_rx_desc *rx_desc;
 	u8 *hdr_status;
 	u16 msdu_len;
@@ -3887,10 +3892,7 @@ ath11k_dp_process_rx_err_buf(struct ath11k *ar, u32 *ring_desc, int buf_id, bool
 	idr_remove(&rx_ring->bufs_idr, buf_id);
 	spin_unlock_bh(&rx_ring->idr_lock);
 
-	rxcb = ATH11K_SKB_RXCB(msdu);
-	dma_unmap_single(ar->ab->dev, rxcb->paddr,
-			 msdu->len + skb_tailroom(msdu),
-			 DMA_FROM_DEVICE);
+	ath11k_dp_rx_unmap_buf(ar->ab, msdu);
 
 	if (drop) {
 		dev_kfree_skb_any(msdu);
@@ -4334,9 +4336,7 @@ int ath11k_dp_rx_process_wbm_err(struct ath11k_base *ab,
 		spin_unlock_bh(&rx_ring->idr_lock);
 
 		rxcb = ATH11K_SKB_RXCB(msdu);
-		dma_unmap_single(ab->dev, rxcb->paddr,
-				 msdu->len + skb_tailroom(msdu),
-				 DMA_FROM_DEVICE);
+		ath11k_dp_rx_unmap_buf(ab, msdu);
 
 		num_buffs_reaped[mac_id]++;
 		total_num_buffs_reaped++;
@@ -4404,7 +4404,6 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 	u32 msdu_cookies[HAL_NUM_RX_MSDUS_PER_LINK_DESC];
 	enum hal_rx_buf_return_buf_manager rbm;
 	enum hal_reo_entr_rxdma_ecode rxdma_err_code;
-	struct ath11k_skb_rxcb *rxcb;
 	struct sk_buff *skb;
 	struct hal_reo_entrance_ring *entr_ring;
 	void *desc;
@@ -4459,10 +4458,7 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 			idr_remove(&rx_ring->bufs_idr, buf_id);
 			spin_unlock_bh(&rx_ring->idr_lock);
 
-			rxcb = ATH11K_SKB_RXCB(skb);
-			dma_unmap_single(ab->dev, rxcb->paddr,
-					 skb->len + skb_tailroom(skb),
-					 DMA_FROM_DEVICE);
+			ath11k_dp_rx_unmap_buf(ab, skb);
 			dev_kfree_skb_any(skb);
 
 			num_buf_freed++;
@@ -4933,10 +4929,7 @@ u32 ath11k_dp_rx_mon_mpdu_pop(struct ath11k *ar, int mac_id,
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
@@ -5565,10 +5558,7 @@ ath11k_dp_rx_full_mon_mpdu_pop(struct ath11k *ar,
 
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

