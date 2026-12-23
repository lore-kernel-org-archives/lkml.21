Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032399;
	b=3X7y+5bMMYAgqg5GO6OsbJItuLecHYKGQWofvZ9nJSr1jCjWuAhE396Yy6AX0WaOyLS9
	 9Om7rf9CVItJUGjMpdG0YE4N4KIpa1zojggu3zfvrFSlTL/otPS1X7yApsuelZgX/KDii
	 oIIjbuPSrrMhT2dmE4qqdEVCofnLzqEivdrPjZMFF/pXCWmijP6gDjBQA3Uag1OEu/M7A
	 sOh7BC1NoT47Hpwswz02bpJ2mHTAbvV4D3uY25hvzHCEtGl+BdCL8E+b6Yz1XIAiQXh/b
	 8Zoe6Q9IaavSUo6guxhgcufxI8O9csBm2mj0EssRzhVV5SYCCSJB227Dzgu8GSRrb8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
	b=RpAR9fCu01jr8gzuwzWrBq7fUdZDtZcPcLDuEIgRDSJhopkicD+lc328v73p4X/QIXjJ
	 ZwYeYLcL24wFdAWUzrjKF+uu4Kz3a6u4wik3AGVRA/lzgTNgm0v1aw71gvOScghoLeulq
	 8ZC0AojRSdS3HolfvmZs3dj9hiLjkrRzSzan7/y5uUEUGRvoW1IjdhEaEn+Q06qrqp1ow
	 QeLn7CcbxiNUIGmUcA3TSgit8TQy3sNIgJa7xu9pNmgqP1dss/3ZGrQLUy8WkKfzFGzKW
	 9HT1B1nCtL1/vTueDFukPEzsskwkjCdDfoEBZVW/HYO6LgOTgDHOgRtsp/p087Jip/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HCT0b6lO;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A49606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A49606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=HCT0b6lO
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55ca0025c1so302925166b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032398; x=1798637198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=HCT0b6lOzBrxorjQa5AHgvI1pwa1tp26PwARZeiLwQPIWuQiigU4cE2Uk74KINL6Ka
         6AIp2ni+9jLfaF7dYrc0r+jZA9ArHZpRyyuJAMFkFcCRzVifw+SEch/2OUHnqkJYmWnQ
         jGReaeSuWbrkW12kNEL7fszCMwvj9sAB72K0qVK2Z+4gf8Hqy6h4SHTzuZr7ZsnB7c2l
         XCkiut9XZlos8x/frY9uGicadGLDRvljGXbhxEZLtHFzWO4HOHJBg34mX0kjOH12SbFw
         uaxTq42Qg8yz4QM2jb29+jXCqq8mQUh8xaDF/XFsjgvND7Iz2dzL/3il0ti40ju12fMp
         pnMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032398; x=1798637198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Svefk009SGY8fPOh63Yvj67MNcms3i55uPu5kWlFvB0=;
        b=emHPCZNToGq9XsJN6GNUOiDU/gjNBqdvw2xzg4Z+2LWByMH+NKGqRfDX3roWRc1/H/
         WzMpanrfR+5NpFgmhGlX0/hg9BHwi06esU+9HiV78gWXJvWpjydUaeCpq91LBVz9ecnk
         wDLuowYXXsM7HhrduPBxtuvxmcWye3jVX+hbkDK5/dqrbKcAzL7Xeb7qtD8par9yNMzx
         XOL8AOnSKOqKfzvH5miBY8dvUyzkFfP81bRC7yku95qkjas21y3wNRRiWST7f/wFAiop
         ZZ8TrKPW5FZrcwbC3puAjm/jC78h3vHA0e4tQnyPe/biFUt072c9SCIWtR9QRkuTQcHq
         9faQ==
X-Forwarded-Encrypted: i=1; AL+hErGgzt7+/HR2VUgPQBVI6rLMUXNMKHb41axTwVWotKLCf7SGqMiOvDlHHqswpn/Euva8D3I0yFZFYc+BgFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKdEe9S10TkOzH9rhoQL0hk7Rddrg0KU6FzqwMM/9DPoM+jUC8
	vVrImEi+DMaddlLowFHVQ/RW+C7RLEFIwDnsn4hb7s2n4Ub/CBdLCX1XQcpDrgOilQ==
X-Gm-Gg: AZFdTZe8Cyw9TKcL8V2jhQuE38ytOgqfZfDhHozAaAqWipv/cR5I6gPABynYIGozgzP
	5CYKbIRDp9JAo0y9eVhLnlv6GEflSWqMB9CRw2W8qtrc+Cf125OWmcjbUHz5DmSDQw+DRhdfliL
	VzvsPmkq81hD60K7nDMGcCH9osCyaJv5XyCKetgXdl46jwgUv8r/hfmqv+GGo9vVyEy5EyeZsdF
	QqSfhYegyBpAV/nbcFbN8CJoKwLM0+zseCC+bqcCi8CjcRWt1Upnb8Xxg2RlRUpNIyQDAze+/A3
	yvyvZOCdgt49LExDw8YN54+AePT0hGwMTaDH8U3IOnPjXqHjHrtqkidA0OUj6LCkwA3l30jFrLF
	5nTSsNm3SOMqFUOMWI1iFxcbiitZbjnUs8Bl3gezOY+xORZtvRBiI5hLQ+sBtLw6gCtFSpBphh8
	enZ9B6fbFHjMh53NJldy7gG3meRSswmyxoLif9gRkMgFLhAvtlTMf3mio1IZ8Ds0NxymO+D4o5w
	lrcBxdH3UdQ9/CdyIOHWHWTtOqBo6hQRiloW152qyzrclJHp53An/t3f1OAy3Fu2jhcLh7V0fFn
	rh8c5wL9SALjvB6qnDRN9dSFP4Zz5Kz5jKAxr4R11TesYUxWKfs8QPYj2rqUYvDoJJnbf9ofLXS
	qfE2RRnu7YRyb+3gw04ZGH3yQV9kvCVsAmhfe+a0lbq2iU7f05oFtefH8QO7NomfKpmPcyILUYe
	R8ZGV8C9tKb9lJqIMSdaD0hvibCx4ajvKbkxBbG36Qh8YJLQV/L92R3wbzNoIoxtfnSi8B6a2CP
	4yF4/u36WiIcltyhBO7J2T9VEWyc+mkfcLWVm7meISypT1y0WcTB6kNxQC3M4h0Qf7e6nzJmuxU
	H68sL12BTHDyg52sJEZc2AAy5hNnd/jICA==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr374500666b.43.1798032397724;
        Wed, 23 Dec 2026 05:26:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:36 -0800 (PST)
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
Subject: [PATCH ath-next v2 02/14] wifi: ath11k: take the radio of a TX completion from the frame
Date: Wed, 23 Dec 2026 14:26:21 +0100
Message-ID: <0297be9a65baed002f2b58220e9a5501267af7da.1798032364.git.julius@bairaktaris.de>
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
index 057230da71f61..5d21d57015916 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -282,8 +282,7 @@ int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 	return ret;
 }
 
-static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
-				    int msdu_id,
+static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, int msdu_id,
 				    struct dp_tx_ring *tx_ring)
 {
 	struct ath11k *ar;
@@ -301,11 +300,11 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	}
 
 	skb_cb = ATH11K_SKB_CB(msdu);
+	ar = skb_cb->ar;
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
 	dev_kfree_skb_any(msdu);
 
-	ar = ab->pdevs[mac_id].ar;
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
@@ -386,8 +385,8 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 
 static void
 ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
-				     void *desc, u8 mac_id,
-				     u32 msdu_id, struct dp_tx_ring *tx_ring)
+				     void *desc, u32 msdu_id,
+				     struct dp_tx_ring *tx_ring)
 {
 	struct htt_tx_wbm_completion *status_desc;
 	struct ath11k_dp_htt_wbm_tx_status ts = {};
@@ -417,7 +416,7 @@ ath11k_dp_tx_process_htt_tx_complete(struct ath11k_base *ab,
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_REINJ:
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_INSPECT:
-		ath11k_dp_tx_free_txbuf(ab, mac_id, msdu_id, tx_ring);
+		ath11k_dp_tx_free_txbuf(ab, msdu_id, tx_ring);
 		break;
 	case HAL_WBM_REL_HTT_TX_COMP_STATUS_MEC_NOTIFY:
 		/* This event is to be handled only when the driver decides to
@@ -693,7 +692,6 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	u32 *desc;
 	u32 msdu_id;
-	u8 mac_id;
 
 	spin_lock_bh(&status_ring->lock);
 
@@ -730,14 +728,12 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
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
 
@@ -752,7 +748,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 		spin_unlock(&tx_ring->tx_idr_lock);
 
-		ar = ab->pdevs[mac_id].ar;
+		ar = ATH11K_SKB_CB(msdu)->ar;
 
 		if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 			wake_up(&ar->dp.tx_empty_waitq);
-- 
2.53.0

