Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594774;
	b=zbFaRlkBObg468FJWQFe9JiNcqfyq47DcfNgLXPdwI93jJQow4lKS6mDphe55ITQSXRY
	 nO8ccx9QrYAV7cnVQT4jeq4gleTT5Vq6IUkeS/6E+3iCkj++YLQq4akmZF5HyAGZdztnp
	 86xJINQHZ2jfk9ZzCtCKyVqHk9Yb+6RZ0kbAZN1hYWjbdauRSNQErQ+5VPiFlkz2iL1Wb
	 DFhxMJf2rBmpXzqYCcFgs4/cuEaizrQMbSt0m/Ijj9/CcZcHREzyK/AHhOI+ouiYpRH5P
	 dHtWqpI5clP/sYYNSA08TkotGAgN9AHgY3cjXA7EBhtXf8Q8UhWGsPX/A+ZOUAft5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
	b=o4xOKf4c1dMPUpT8tFx5tEyCb4WklbFYYLIRnOgXa3WUQ9ZLAOaWymiFgmNYeJIxJyhK
	 ksC3m9aj2aejs0H4MAJvZRrKx5IVH4nNtgl2Jxpe3d7nxJ4LQ6pReRfnnLv3lNR5qe07d
	 t2l7HPLR9TSR9PEepRK/slo6q6xVYBbR8rMRcL2rJTGInHqxN/I3jw1ANaJeoQv+o0TFe
	 qUIiFFn+MY2d0Webw/tZ/8A2iEMU5zmlh0q0FKh8QoE7MIgCOwlSGg+k49eEwsC/QVa5W
	 j59neRN6Y5R5BOQcOer5TJlWSx+7KhZYojjZrRPLKzHNwpWmF32q3CT3FVRqrtY/kWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ELHAe2FB;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44343606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44343606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ELHAe2FB
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c530a7692bcso269005866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797594773; x=1798199573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=ELHAe2FBnHWVtIh7km7JXSno0fTUmrT/qoZuEo7LLvd97jnZaAKaI1jAaNDmqzKwk2
         LKdCLYfXifZunEl9ovBAa4yuB+E+T/rZLD5jiH/qwH7IoGk+oXl1oxDz1Oy9H1J2EkDM
         XQjkdpfW7dKHuSLoSOfBN7uwgwJAJv9AYNu/sfFJmw46E7PZ+xn1VB3V87VHVjErBAY+
         Z1atQIDIgmdZscgHSPpWu9i29O9avlOytdmN4irs2FZfU4umt/aobp3oRk90RV+LW3uM
         YIPhbXAhKCGZXA20PCF/+zyJQ7yanw+pizn72F6hWz+gyarthJzl44i+grxQ1nFeasul
         fI5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594773; x=1798199573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K0b/Hp+267lZUqwY0btpuZVBIz71pA7go4ZgIDwM7kw=;
        b=nTHDJ5BdECkoncKCTXUuJG/zZLDkZjYVHPqiLoGTbne++y05Yp0qpLAgmoHbkeA4gS
         7V0GhRgXwrjHy3EQ9UUW5pOCgs+bJRsJzOFBxyruKelaM4EfDyDpbQLKv8dsIp/bcckI
         PobAovZSOcYtwTt7pcwPxRfGG7dVo5814CKd/le4QoDBLphUGpBhrJ5IEp7e3wTfnZxS
         Fxotcw2Nb/c4jdm1ZsKQ7jLFmBQPDJdn2w8wIcgVEOvEJq1xKRmGxuazr2VhAYvhkgCe
         VRU+aQKVfMVoCeCU6dU3HuFvEFrCmTxMGIi1Atjro4XjOe5fRrF3pfHjLQdi23Rlxdbh
         K+1w==
X-Forwarded-Encrypted: i=1; AL+hErHL/SiVLOUuqW7nveVCx013ca3WqYx/hzkmuNnhtNhDh7kq7v/J4MRTLhMNhL9QWrj1HR0nVdGvHVWA5YQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/2qztMl3/t1Q56L+M7czR9MAZHmCAU4PQvv3acGdjcIGgydnh
	k1UkchOBuZp5nF0iOW+nYPNuYNK8lqtgIpcvlUqsvTvBetrFYYUuuTezNejYhZI3tw==
X-Gm-Gg: AZFdTZfy/2+7lQgFBBnBrOvNBHW1xthy0wT/S9V0KlLaqHKDVaMrBJbooFWSGQ0eK9r
	2zgvagC9EBxriqaDrE5P04rv4gS07XZmLdiKMsJdv3Bq0oEmKtY7xU3IR/whGNB5AAte1IsLOKv
	qIfpnAv5aVyLlGlZnOcLlyHwYyZ0TcR6DSxgSZ08NcIblv1nvUe4f7H4yEaM0dxKXnLZ8q+Ng5s
	+m36M+QFevU4wQNFAoxr0Zi7Mt9rT/0bAzOIxWX/WW2vUwC5njiRwVDUucQFyMuDo+R7ydfyAMg
	L7NlxCEtccUwQXCQ8UiuhCNkcmTStrCxozSvoJkffina6InlJ/6WroVHhc/x6Y8LXuC71Yo4n8C
	VtvPzRvRk33C615D0NbFRBlYftJLG7rPZtePVarDpbCyenIYd1c67UP8W4H2RP8fPuTFHM8IiH5
	MqZbt4LUOHkXA188pRAFwgrbGPXNABIXbXMseE9O4nEpJ89SphvY3fDjIggybz84JtxMuccYlRb
	1KQ3HYlzLFbZ5NKrgPoT9g/jD7RKVc8yXnXUTOKo0vTJh4OeVbmjCw+1bjJuVll7G0BCCu2o3d9
	OIyb0421mxVNXFopQDvIJw6W4K+xXArKse56ZArDVKfrvv64HnqGIciMONE1Pm+ylAZ5OvQxjmL
	4lMvoVMNTLMT2Gz35iVUMUGUwI7zuYLMOKGo+IXL7SytFfiquhhBLvVnP11Ei+YZ5z07dmCcg5w
	u2uMrUdexu0TfQMbHrOAmgIxSMl1VqvY3HDDGnHEg3gMbUF7fUDWFu7BCzD8TCCOvFOWWTw+HmM
	kpqDTltU4O95JaHpZ7pF+GEUr5l63LCGmllJOOLiPp14Wg8uvWWC8//P/0gohJt9fWxgV14PGc4
	b5erTIVqw0BH73hWJbVxFM6MbEhQjPWHXBD6V5xFW+am6W62eHplzjq3
X-Received: by 2002:a17:907:60d0:b0:c55:678c:5cf0 with SMTP id a640c23a62f3a-c56a36dec65mr345147766b.13.1797594772638;
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm9857366b.37.2026.12.18.03.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:52:52 -0800 (PST)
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
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>
Subject: [PATCH ath-next 1/8] wifi: ath11k: take the radio of a TX completion from the frame
Date: Fri, 18 Dec 2026 12:52:44 +0100
Message-ID: <20261218115251.1475297-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115251.1475297-1-julius@bairaktaris.de>
References: <20261218115251.1475297-1-julius@bairaktaris.de>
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

The software cookie of a TX descriptor carries the pdev index of its
radio in DP_TX_DESC_ID_MAC_ID, a 2-bit field.
ath11k_dp_tx_completion_handler() reads it back from the WBM release
entry the device writes and uses it unchecked as an index into
ab->pdevs[], which has MAX_RADIOS (3) entries: for a release by the TQM
directly, and for a release by the firmware through
ath11k_dp_tx_free_txbuf(). A MAC id of 3 reads past ab->pdevs[] and
takes what follows as the radio; a MAC id for which no radio exists
gives a NULL radio. Either is dereferenced.

The frame names its radio itself: ath11k_dp_tx() stores it in the
frame's control block before it queues the frame, and
ath11k_dp_tx_htt_tx_complete_buf() already takes it from there. Take it
from there on the other two paths too, and stop reading the MAC id on
the completion path.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index cac970c92806a..5b357a7f1d1f5 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -284,8 +284,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -303,11 +302,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -388,8 +387,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -419,7 +418,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -695,7 +694,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -732,14 +730,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		desc_id = FIELD_GET(BUFFER_ADDR_INFO1_SW_COOKIE,
 				    tx_status->buf_addr_info.info1);
-		mac_id = FIELD_GET(DP_TX_DESC_ID_MAC_ID, desc_id);
 		msdu_id = FIELD_GET(DP_TX_DESC_ID_MSDU_ID, desc_id);
 
 		if (unlikely(ts.buf_rel_source == HAL_WBM_REL_SRC_MODULE_FW)) {
 			ath11k_dp_tx_process_htt_tx_complete(ab,
 							     (void *)tx_status,
-							     mac_id, msdu_id,
-							     tx_ring);
+							     msdu_id, tx_ring);
 			continue;
 		}
 
@@ -754,7 +750,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0

