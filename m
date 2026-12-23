Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032397;
	b=K2tSsZzuUrUT998KHtTPbUCNh+0YDwv3WZSSuj6mwi3UALPR/vRAIX+C2s9GH9t35Gjw
	 BW+G89qGyd9MQ4+ujSP26kqW4HDlyPY8oGQZdQsgBT63jfsMzHimwG1xQFFRbX7sH9KWB
	 FHHwexO+lAueXb9CtmqZy67BdwvtQppZWen5a5xpo3mx6EOc0nr5MM3p3KZqZTjBZfjlM
	 sb+mduE+qK16AyPZk384Hcac/Uk+ffZvedzdeXtj8xwRwevA4cZZCqCrTk+9rfYZXw1rw
	 VBQtofB0U+Yg9AYqVauA3yJDPfs3zjM8y1985KPd0g/yxnhXMqWbxYX1ITnTgASS5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
	b=MXbb8aGLKjNpgGU2FWtNc1Z7zERfqJK84UNK11iThYawVrJmwZ0Sus/7h3w2OlE+OAIS
	 UaHScg7h032kqMT7HLW7v1Lp6W9Dg7dWmf7bXWYXDreu+OPLF1zEh6Q/0+ZHNPtV7f0cn
	 8kWO5ioMpHMMUFh7M34XVwXOHSnkT3KFrVU/52AvO77ncW71oGD2Ug0/bieQh0nlcRDdu
	 r9G2CNYBa1AHsA+OOBE5wY42srp4moGO+/P1JwmwLm538hzxUQLNIF1POXfFLbvnWDOkG
	 bUgLbElf7qnF1eWPmPCDamBUW6Q27uxWTrK/UFsPdyC2RhukBjWpixT5arnIQBnZEvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bUkN8HBn;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D92606A681
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D92606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=bUkN8HBn
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5235be7be9so235209566b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032396; x=1798637196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=bUkN8HBnMTIxTytJslcb9K3/vBC5VVzH1LdfLQ9K2cyvUXX+wOQ9icXxcGfSXl2H8X
         GKy081ZKsuPiGbVpViPeig8eit+bduxzLwPfMqYTATv4JeM2wShqtdNQlIvu23inkR7y
         ci7FDaPIHw/Jj6lQDLwbySrUModbvs6+2FMUtdjVk5OQjJ9dRh72U20t48QZKKLOMkuw
         jUqp9Xrf2vbu2eSzKpXyD+ToDfWHS7jLv02FGrzLpiFpJTzqMpH8BRJF4hj0P9p7gxNH
         bAoCv78ElYzivdya4hCUT/E/GlO4wDGeOd+/BDIn+TukCCPAd61BlawRI8KO50LrNqGV
         yxBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032396; x=1798637196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VYtvi0JRomgOGOCqymsA/q/UP6GickazPw/1g9jN/zI=;
        b=QbxIpNeAuWvpmrxF9iWVkw11GDiCt3RvDU0gnc383Sn7yicaPf1enk+ae534mHaYeE
         Y8RLxxWgFp1E2bdmI2OjaaxKp7L19p8YBl6peJLLNVXOlNrgIioLHfe0oBOZ4bC+NWFk
         BVx0LoAsA5DeXIYRn9VpmOEy3olIowS27kGl3KX4pzwmdM90+6tpCoUBQKGgr8cVB2gx
         1mVJjvN9pAFQHxnxGklVNMXc/aCH8kupw6aOoRRgqax949jadZVsu1HQU8+EdwifgY6B
         8Wk5+BmYCCwwjkKk/5L81pfIVAyS9pLZXoxo/6nbOfvUu4gXi7M1uU27mqd/TOMlIiH8
         /MuA==
X-Forwarded-Encrypted: i=1; AL+hErHJF2+r7tDNucSUY/HnRfOtTvdAKOpNu3xl/Ks2q1dhS0RFUwx9u1r3FI5wNUY06Jq6zWBaGRtrFA44jn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJc+reIsbY1h5KtugDyZBpGaveUrdHdfDA8QCYnmOx87y3a0vQ
	LT+DC8pNlRvlxg8yZGum1KHlXbbhQHm8Klj2PluirFiM4+WLIOhyrWvXLd+jX6/vBg==
X-Gm-Gg: AZFdTZdGHKkPgNjSFAMemrVmvkYIp9AdtL/64sb9jY4chW5zAF3L26U9WWiDfON8H7a
	syEj9JvdAbZAqQ9073kyLbV9LgZQrjJ4qIjHmJvrA2sk0yZgd/kvDjKJLxJHauprSSKwWnAfGXO
	YEkxfRn/0J/Mpg2wUYPrV51hEsrJe6MoZO12WUPd9M0nSuunM2IBqdoEEoAAnFdm8gTLK1HLi6o
	lSXEzl2tfz+pveiOhT1VeqWLeUSEbFV97lKVfHLDrHOgwVjsnFcNaOdQxSN771Bq/KHsA5uJCNe
	qjxtMRR8CTfVQ6aIyCXupRXfdYNXUpgIbik2SCuzaVvZMWyD8WMytg4bO6j9I+NSkYLgfdLdee8
	nud640xZy0vV68/RQWTkRGo2qHqJxy/jtFq4rjiWerK09oCV+UGAhoCEaCm2hVb6m6DzNtGBIvM
	1rfnnAJlLzNI3JgDRB6zS0IqUvhRqKUA1WONjv+SOf9Pi6GxYu0nEe9P9Y4gTOvxVkjzXla7ko2
	5FGuoWpcoVinPXKR+PjtnozkpP9UMXO+eb1SGXgN8ffQMzz+6fWMLz0xyIcUpjzTxjkf2HRhBq+
	oep9vRK+Nmd0qZdlM0fzMAsGo+Kxlz17iG1cIYPYHMTnUEQAW9quC+CKRdnFPHXwWDvq8DW6kfJ
	0u+OBBbfw3sKTbhcLaHW0LmJeVeQdk1WVWzR+zw4zuTTtE49nCAewTYH0y2LmZ8daiqcnJ0Sv4n
	QljomEu/LNKFJh5xkSj+RDjoDXHJlqkl6qdVvvH/Q2vlDgQKaZkVlfGUL0f2jAR3mRpLIka89kR
	eCngOi3pyDoy3nsTmp3gNhyGiVMbb1ax43GezzT2tXOQxV3eODiDl7BEmD3D36aPw+W5f5sD1Ko
	hCWzS6Zjtza7BUXnj6eSd1Y7PaHDX6hNQw==
X-Received: by 2002:a17:907:b420:b0:c55:46b8:c9d1 with SMTP id a640c23a62f3a-c59ea802039mr372821466b.10.1798032395828;
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:35 -0800 (PST)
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
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 01/14] wifi: ath11k: set up a TX frame before a completion can find it
Date: Wed, 23 Dec 2026 14:26:20 +0100
Message-ID: <6e0a020dca94a9db0077c6a127f5a14e302bf923.1798032364.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798032364.git.julius@bairaktaris.de>
References: <cover.1798032364.git.julius@bairaktaris.de>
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

ath11k_dp_tx() puts a frame into the TX IDR first and encapsulates it,
maps it and fills its control block afterwards. Until then a completion
that names the new msdu_id finds a frame without a DMA address and a
radio in its control block, and frees it while ath11k_dp_tx() is still
working on it. No firmware is known to complete a frame that was not
queued to it.

When a TCL ring is full, the function also starts over for the next ring
and encapsulates the frame a second time: a protected frame in raw mode
grows by a second MIC, and a native Wi-Fi QoS frame, whose QoS control
field the first pass removed, is taken for a non-QoS frame and loses its
TID.

Set the frame up once, before it enters the IDR, and repeat only the
ring selection for the next ring.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Fixes: d687275b268b ("ath11k: Add dynamic tcl ring selection logic with retry mechanism")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 82 ++++++++++++-------------
 1 file changed, 40 insertions(+), 42 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..057230da71f61 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -110,36 +110,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	ring_selector = ab->hw_params.hw_ops->get_ring_selector(skb);
 
-tcl_ring_sel:
-	tcl_ring_retry = false;
-
-	ti.ring_id = ring_selector % num_tx_rings;
-	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
-
-	ring_map |= BIT(ti.ring_id);
-
-	tx_ring = &dp->tx_ring[ti.ring_id];
-
-	spin_lock_bh(&tx_ring->tx_idr_lock);
-	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
-			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
-	spin_unlock_bh(&tx_ring->tx_idr_lock);
-
-	if (unlikely(ret < 0)) {
-		if (ring_map == (BIT(num_tx_rings) - 1) ||
-		    !ab->hw_params.tcl_ring_retry) {
-			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-			return -ENOSPC;
-		}
-
-		/* Check if the next ring is available */
-		ring_selector++;
-		goto tcl_ring_sel;
-	}
-
-	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
-		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
-		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
 	ti.encap_type = ath11k_dp_tx_get_encap_type(arvif, skb);
 
 	if (ieee80211_has_a4(hdr->frame_control) &&
@@ -193,10 +163,8 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		ath11k_dp_tx_encap_nwifi(skb);
 		break;
 	case HAL_TCL_ENCAP_TYPE_RAW:
-		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags)) {
-			ret = -EINVAL;
-			goto fail_remove_idr;
-		}
+		if (!test_bit(ATH11K_FLAG_RAW_MODE, &ab->dev_flags))
+			return -EINVAL;
 		break;
 	case HAL_TCL_ENCAP_TYPE_ETHERNET:
 		/* no need to encap */
@@ -204,17 +172,15 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	case HAL_TCL_ENCAP_TYPE_802_3:
 	default:
 		/* TODO: Take care of other encap modes as well */
-		ret = -EINVAL;
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
-		goto fail_remove_idr;
+		return -EINVAL;
 	}
 
 	ti.paddr = dma_map_single(ab->dev, skb->data, skb->len, DMA_TO_DEVICE);
 	if (unlikely(dma_mapping_error(ab->dev, ti.paddr))) {
 		atomic_inc(&ab->soc_stats.tx_err.misc_fail);
 		ath11k_warn(ab, "failed to DMA map data Tx buffer\n");
-		ret = -ENOMEM;
-		goto fail_remove_idr;
+		return -ENOMEM;
 	}
 
 	ti.data_len = skb->len;
@@ -222,6 +188,38 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	skb_cb->vif = arvif->vif;
 	skb_cb->ar = ar;
 
+tcl_ring_sel:
+	tcl_ring_retry = false;
+
+	ti.ring_id = ring_selector % num_tx_rings;
+	ti.rbm_id = ab->hw_params.hal_params->tcl2wbm_rbm_map[ti.ring_id].rbm_id;
+
+	ring_map |= BIT(ti.ring_id);
+
+	tx_ring = &dp->tx_ring[ti.ring_id];
+
+	spin_lock_bh(&tx_ring->tx_idr_lock);
+	ret = idr_alloc(&tx_ring->txbuf_idr, skb, 0,
+			DP_TX_IDR_SIZE - 1, GFP_ATOMIC);
+	spin_unlock_bh(&tx_ring->tx_idr_lock);
+
+	if (unlikely(ret < 0)) {
+		if (ring_map == (BIT(num_tx_rings) - 1) ||
+		    !ab->hw_params.tcl_ring_retry) {
+			atomic_inc(&ab->soc_stats.tx_err.misc_fail);
+			ret = -ENOSPC;
+			goto fail_unmap_dma;
+		}
+
+		/* Check if the next ring is available */
+		ring_selector++;
+		goto tcl_ring_sel;
+	}
+
+	ti.desc_id = FIELD_PREP(DP_TX_DESC_ID_MAC_ID, ar->pdev_idx) |
+		     FIELD_PREP(DP_TX_DESC_ID_MSDU_ID, ret) |
+		     FIELD_PREP(DP_TX_DESC_ID_POOL_ID, pool_id);
+
 	hal_ring_id = tx_ring->tcl_data_ring.ring_id;
 	tcl_ring = &ab->hal.srng_list[hal_ring_id];
 
@@ -250,7 +248,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 			ring_selector++;
 		}
 
-		goto fail_unmap_dma;
+		goto fail_remove_idr;
 	}
 
 	ath11k_hal_tx_cmd_desc_setup(ab, hal_tcl_desc +
@@ -269,9 +267,6 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 
 	return 0;
 
-fail_unmap_dma:
-	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
-
 fail_remove_idr:
 	spin_lock_bh(&tx_ring->tx_idr_lock);
 	idr_remove(&tx_ring->txbuf_idr,
@@ -281,6 +276,9 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	if (tcl_ring_retry)
 		goto tcl_ring_sel;
 
+fail_unmap_dma:
+	dma_unmap_single(ab->dev, ti.paddr, ti.data_len, DMA_TO_DEVICE);
+
 	return ret;
 }
 
-- 
2.53.0

