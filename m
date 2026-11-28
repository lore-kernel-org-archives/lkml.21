Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909240;
	b=HH9QQPHmPEH7wXYWpPzsZnKTK/4StXOSnJmLrx82AHXnufK2qPwV94bun5XOmVgGjUP4
	 iOjXvre7z7LHZT3OkyAyxigySq8KZvLCL0aBTxFuLWakKZptih49oivgePeKUavRZgzCp
	 zfQgw1kLIJo8QGPtRcygeqE8crvLkTD9uIc5pc6OWQKjtjkFhLUOgjBgwqus77417jNIE
	 XvO2NcN/Fjd2cCezl2dWWtCB1uf9b+T3paZeaOEbO6YFanEKHEGW7AMN4ieQZzs4ud4T0
	 8c7jk4AnuBXRKJF3/60oaW8Il7K5tECbcZjQNkIma6jZS1ASwCLCnD+FlpIkoYcLMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
	b=tiPkjWkcwCXA+JgVW3/Qvs8RdsvV+TLNgylsHe76vURv4udAuaC6LhK5RB0YGgqq3VOd
	 JVjbhh0tTpuDD+YlPu8J4fvwHzj+Hl41jmEpPImE13piukvx6MJ7E2Mx5bSQOax4Viccg
	 AnNQemcEWOVIteGukdhuDB98SvE2VmX9Gcy3RZkHpc2ALQxZMm6no3ZiQ6gkL+TFnXgf+
	 F7tF6JpjGae9WStgLDk+S9ax1Wg14gP/aPv9uiK940E3vAxBBwJazcPml8K28NmF0wLU5
	 ZAC8XraTkFWvS25wnlhgmj2OIaP1vOqI1K2DEIkPU+Xu+goBdn4eRzKWIY3/7/E8OBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uL+M5Pne;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5547A606A330
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5547A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uL+M5Pne
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1157490966b.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909239; x=1796514039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=uL+M5PnebmMIKRtSAN7roUDPX0vCyPfjxMkdZuhIQd/Q+rsrmxUqWj+FJhSJBJTUDt
         bmEUwBrinFwtnY4726qD265qkrpTsg6CNefJHt4GDWzqxJr56bTMUwEapwgbLtkjcmkc
         U+aGbRSosmDCX+qMMTnqyJv0do7jo/ioe7OqUDq8kp9iHx1rgclDZIvt2+mN6b9MAkRy
         AA4cnJlj/+E7QjFvQJKHFwj5fOptImeRH8BS7UaVm8KSkK44SEldOGNVqS3KTRhLE+dO
         tkHDnAwOsVJgtrQSiZgL7sz9Ueuyd8CiHf0OuNsUjJKXM4eoi8VyRi+jvwIiZCppFMno
         tZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909239; x=1796514039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UAbMaEXNTLGpLVQVcTictztrAzXVKPGlqdCvyDozsJs=;
        b=FsEuE87GyMOer/IkCkwXyUAOpKVzwweQ1BxtDX/dv3r7kkR9FU7mr189GTmb5F5SBD
         Z8JwgcdsJFSxQyMdyg7B1tvxYFSrfa4iiCsDd/MzJG2/7cL0uSnZQr1q1indXoDWFPhM
         2a096DBf7a6LWy87zCsj2Ip3L5HRMygL4c0SbwIyYr92oSeWQCH4i3T1BGXE+W37msc7
         tb/vstqfMn/PduA57lyDwtmX3checuzDJbrCRXDg6Y8574PS7r4uD2RMCMJF+CTv6mSc
         Gpwrdzk4A//h2K3IRbkeuMukk9lm2iWUR5KrHSpJi+toenKgkXH/z50xzsdBWkTsPekL
         b+7Q==
X-Forwarded-Encrypted: i=1; AL+hErGBYg/sFw1m+28zBKZLLpFgFUG8LMx7mhqtgprtinam8jzZy0STkewoPbb51ajPOXuaVeyAerzrY5n10JQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TyG5ahMqrcTmI8cOB0HEXBLFLgIZHZxFTOh5ePaLiavqeQm1X
	E8KwrjZ68HSJ1mcPpTc4omHBIsZt9K0OpWWuNj1ttBYuYJyeiUBMKPTPR6l6YeRhWA==
X-Gm-Gg: AZFdTZdUlZZlBCamtkt1TDlD6LTY/s7Kht5PvUm/ys04QdTaPSzc7EIM2swzTiV3Arm
	K+kCxuJxAXxL/TGIQ5LyJm95iMdbZP4wKemgQS8Jfd2I0rVfiHsOLNAYCQdi7p/p0CK56keOdjb
	ydpwfTTyEooHd2D++GlrX70xY2WDgalJDpvKDZvboXPKJzEY3VTALnUcXZ5yzJPV0yeBLO9YBT2
	wpFWhUpprwcc7sqZ+UDuPrrvjMP+wx5bP1dUpAuKKsi7jGHxq/3UwwEPRsTORo3e6vdfGBPa2cY
	DRYZCQQP/HK6H/yfBHHLMrWm3L/VTo1mhGgzWCD92MhwZxWqAI9BuBr5UXS6rc1fB6TxtuW2imz
	zs1noi+35/0ED1flJmIaZX50pQuUFccbgK5HFD0eiTI4bpb9xqq50Algqf1HEqxfl1LOwepOFEs
	3UOPrX+GQNCafXtKUJeZjJW05wCz9Ctu+TyKLNzbGjO044VDvWjMfq9J2HmbpRXPTCLfxPyrqM8
	Dx7zP8TNAU7yLVKidZWLFk9RVC/2lB7jSQ7xqaoa3TNsMT8iU1kP21JP3ADVQNESS9f12JL+MCm
	jj/LTdtbQnxcudABxEwwXGShyAjFIY9Ah5RxVBcP9GeCo6eKiYB/vt4Hdz2k2k4lKWks9nbgY6/
	O4X1zI8U5fVx5G18Pz1KQluWI22AL5BeWYIUHFJxGE5v9aH8XkfZxP32UOI7mZh6t+PtY2yQNbG
	0CjvtLzUT+fbdxH8vTuIu15VjQgSIyVpzjiPLbOtaDUF3OJ9tM69N42SYz26rK+vqaSMfpRz/47
	2gvqO0wOsAheo+4QbrRq7kcIia/W73pH8U3WBMJRQmR8BmPH5HYTUHnt7mbjxvlxEJzvpXjLJSp
	VrJ+oiXUGiJqDA==
X-Received: by 2002:a17:906:d10c:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c513a5ea8a7mr1866364166b.10.1795909238683;
        Sat, 28 Nov 2026 15:40:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 01/10] wifi: ath11k: free tx skbs through ieee80211_free_txskb()
Date: Sun, 29 Nov 2026 00:40:30 +0100
Message-ID: <20261128234039.2255455-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128234039.2255455-1-julius@bairaktaris.de>
References: <20261128234039.2255455-1-julius@bairaktaris.de>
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

ath11k_dp_tx_free_txbuf(), reached for the HTT REINJ and INSPECT
statuses, frees the frame with dev_kfree_skb_any(), unlike every other
tx completion path in dp_tx.c, and so does ath11k_dp_free() for the
frames in flight when firmware recovery tears the rings down. This leaks
the tx status clone and idr entry mac80211 keeps for a frame whose
socket asked for status, as commit 29d15589f084 ("wifi: ath11k: Cleanup
mac80211 references on failure during tx_complete") fixed on three
sibling paths. With NL80211_EXT_FEATURE_AQL, set later in this series,
it also keeps the frame's airtime charge, which ieee80211_restart_hw()
does not reset, and a station whose charge reaches its limit is no
longer dequeued in that access category. ieee80211_free_txskb() returns
the charge of an 802.11 frame to the station it finds from the header;
the next patch passes the station of an encap offloaded frame.

Free the REINJ and INSPECT frame with ieee80211_free_txskb(), and return
the frames in flight to mac80211 in ath11k_core_reconfigure_on_crash()
before ath11k_dp_free(), which also runs at teardown after the radios
are freed. Neither HTT status occurred on the hardware below, and the
recovery path was not exercised; both changes are by inspection.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: commit message: the next patch returns the charge of an encap frame
v6: return the frames in flight to mac80211 on firmware recovery

 drivers/net/wireless/ath/ath11k/core.c  |  1 +
 drivers/net/wireless/ath/ath11k/dp_tx.c | 39 ++++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.h |  1 +
 3 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireless/ath/ath11k/core.c
index 766ae27306f43..34cfdedea6adb 100644
--- a/drivers/net/wireless/ath/ath11k/core.c
+++ b/drivers/net/wireless/ath/ath11k/core.c
@@ -2341,6 +2341,7 @@ static int ath11k_core_reconfigure_on_crash(struct ath11k_base *ab)
 	ath11k_dp_pdev_reo_cleanup(ab);
 	mutex_unlock(&ab->core_lock);
 
+	ath11k_dp_tx_free_pending(ab);
 	ath11k_dp_free(ab);
 	ath11k_hal_srng_clear(ab);
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 083aca8ff355b..0e3b4e836001f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -305,13 +305,50 @@ static void ath11k_dp_tx_free_txbuf(struct ath11k_base *ab, u8 mac_id,
 	skb_cb = ATH11K_SKB_CB(msdu);
 
 	dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len, DMA_TO_DEVICE);
-	dev_kfree_skb_any(msdu);
 
 	ar = ab->pdevs[mac_id].ar;
+	ieee80211_free_txskb(ar->hw, msdu);
+
 	if (atomic_dec_and_test(&ar->dp.num_tx_pending))
 		wake_up(&ar->dp.tx_empty_waitq);
 }
 
+/**
+ * ath11k_dp_tx_free_pending() - return the frames a crashed firmware holds
+ * @ab: device being recovered
+ *
+ * The radios outlive the firmware restart, and mac80211 keeps the tx status
+ * and the airtime charge of each frame until the driver returns it.
+ */
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab)
+{
+	struct ath11k_skb_cb *skb_cb;
+	struct sk_buff_head pending;
+	struct dp_tx_ring *tx_ring;
+	struct sk_buff *msdu;
+	int i, msdu_id;
+
+	__skb_queue_head_init(&pending);
+
+	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
+		tx_ring = &ab->dp.tx_ring[i];
+
+		spin_lock_bh(&tx_ring->tx_idr_lock);
+		idr_for_each_entry(&tx_ring->txbuf_idr, msdu, msdu_id) {
+			idr_remove(&tx_ring->txbuf_idr, msdu_id);
+			__skb_queue_tail(&pending, msdu);
+		}
+		spin_unlock_bh(&tx_ring->tx_idr_lock);
+	}
+
+	while ((msdu = __skb_dequeue(&pending))) {
+		skb_cb = ATH11K_SKB_CB(msdu);
+		dma_unmap_single(ab->dev, skb_cb->paddr, msdu->len,
+				 DMA_TO_DEVICE);
+		ieee80211_free_txskb(skb_cb->ar->hw, msdu);
+	}
+}
+
 static void
 ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 				 struct dp_tx_ring *tx_ring,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 9303b5ba6e012..9a26de411e83a 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,6 +22,7 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
 			      enum hal_reo_cmd_type type,
 			      struct ath11k_hal_reo_cmd *cmd,
-- 
2.53.0

