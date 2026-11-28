Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909257;
	b=USvsbtaXHPQjBPILS0GcZqC4TkRcCqjxlXQHMq+kX7JhK5e70NudjVxfhS+0r9ZxCgTW
	 CID54+NvAutgh2uoySWSsYI4mJuo2k8DQg2FIQHuQFbhoGXQa2DaAJkWGnHY4dOPTw5+Y
	 S6EOyDOCb2TLQ+WtrA+mJ3GV6OfCp+uduLjjl/WMV8EMRMcg0O3WRwPlcLpNRKStHd2CM
	 ZGnlnp5BXMPEwyq2M4CzwmtfOeFReF5LBcXimc3mfJGdfnGtsF7pAPN4mzfd+UFF3MyW5
	 I9VOsy3Ttz8ve60S73R/Q5bpxl6duO72shNJrhLnLErVj/ANgq5sZd++0tTRUE5ddxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
	b=vElsRh674TLIXRbG1XM0O5guUUbgYrxBjGqC1MYgcnoGELakqNPDsnxwxETplgoZGrJs
	 5D9PkUaEB0LAzVxdopHUHNwaD635nn/9EREXWcc+UklmsVo/mmByByrGrzeAy/y2l83LN
	 Y7QHoGHrZ4z/HRL+eR/jsyK1Dvvn2kW2XPhx+//SSpt93cYhu/z+e40ouCHqobMLYFhCY
	 4WTrq2nCfTuKEKkhTO9GUViPg+meD7M49RqN61TjfpHY8iIY63/BwbUKIfWq84/GMgCkq
	 hMMynHcLEyp6KH+9kuVQKFbN4G7DPTaFCh+g6tlAetffy8cboKfQd7c7URcY9OjWIag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zYBr5SLI;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CCC60A3826
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CCC60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zYBr5SLI
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a1623d0so1097236066b.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909255; x=1796514055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=zYBr5SLIVGF3OSJ7iTUMYV/lliSpvO8xYVAsP9ZxVsWtrjN/B4aScWfHypU4J554aU
         cVxImMO38gMSZq2AzR/szItxIKupbm1rcSBKPlJWuIDuF4dF5KndSGhCBn9nysQf3di8
         p4g0ZY0tX+4qcnt5Y8s4MKJgacSPuhKTWUbLgvvW2iX6VTLa4ELmIOfG5NPuJQU2pJa8
         RMi17fn5z09TCw1SbT+HZBj1uaPWqpr6WMDbCS151EYssduOaLei44tyKh2laLDE/Onn
         hDlD4gD2R26hGZnVJ+oh3ZZ9dr9bhPznmKiuebxUe7/cNnjOf/3a59e26UmzEQHHZNIc
         3U7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909255; x=1796514055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjC4d1/qDNBSvyg4yc65MamyDetJj9lIpDkByu84m6g=;
        b=cmPj1cvkBg4L5z9drfkttoTQ4ZVNTehqBpauLsFXrvbcUqSgKsegDn13Zbnt+q0188
         MJWPTeWTDgQl9rSQMcNDIliaF41RCZ1Y3XzLVCdOWX9wYkbg5VdQlt5UQ6S0CfQcuy3V
         9GT4g/2yyQzlBy1SO3epaG+oHBwQLqm42SdcL9TOisx+M/ypYha+AqZVd8TSSqnotc7K
         76Dtkdb02xKrNKSLVVWhQsYaHiT/nreR+o3io+NjYitDJ8ft8mVLKL6H0R+dOU4Pa2Qj
         /IMkXTRgUH3VPvJhpa4eTzGrTz2jxjvmHAxC4PSkBjSITV6LcxIQvPlRoiIoOeYBeevz
         pWhg==
X-Forwarded-Encrypted: i=1; AL+hErFfI3BMNPlnxE/MUIiUUo36x+1Wg0rMHaHHi4wo347P7noVj5WN3rFh7Gy4ArHQxpkV5p2wVKWY4q5RC3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ptWcvxlPUbZkrwqEKRzITkU0PtbOsC/A8mLtaKhm3SzMzKO4e
	o1uhI2Xn8WE7rkupOaxh/Xc07y1APPur1E68Q7qvrVodvFLpXdQhZPF2tppWlazzGQ==
X-Gm-Gg: AZFdTZe9/xNP7CyW0skcmwLYCuYE2Mmk1zPvECK54L30gfX5BqeBSHuSfRka8SvRYho
	mHJOn9CUBYPjdhHmcQo7JElEUZyIlefTzVy7BnFV+6l3FNks0+SRuoJdQwuj5L5caLAbHKhaIko
	pohEPIN8PiJuMgyfYyqJpx9qoUv59xw1YSAbeUyL8j294wh7g30+WzXjOwuw+jtDUKp65OffzBL
	7mdz0ZiasKnLUXid2ryOf8rAPXtDqNGh8RG3+61kamGNEvVPzmTboqDMc0OENIEt2FXQYfWAC2M
	98eO2aHnb82aKwcLkE/IWdcyGNeCpp1SowUpjgD0hYc9A5dWHPxWMkRtgpJ3gpvF6qOYel+7f9e
	TyPNHpM6MgqFgCBsRlGlyWeDsxdUETE3qjL90Azwy3svVCnWyilguGI1alibaqdE6a0DJTqY3ZW
	lDWf6Kuoyzd78cDshx3F7dZ/l9jZzPJ1k2ERC19xrlbH2mknoco102L0bzXccCxV75Xc0cWfPmz
	9uev4fxWN4VMMBhYxKVPdGgRqljlw9mx9/N0/wrweZ/VAOA5P9jFAAmmos3f3VvTAuDwZLB5wfv
	ox5Yx6whrzo+6BMs4LGxpfg4xTsu4Kel3SQjBR6Y9UxrfcXIhMjqJoUmkxyhF1EQp0i356THYnQ
	PKCf4lWvc+VWlHq0TElWX/8TFc0K9xs9Ts9jBMiD3DRionmImR07WSDzVFzhn7E2C68Mkw2nHbJ
	OIsL1fyZUVZpSyDoOmwnbAHJkK0Nv3xMEFAp+IFI/tbua2P53/rNpKdvNj3Pn3BMUoyT8TMRiTq
	Cx9p36xymz8JR5jGvUoORVEFi40M316dHT9X7S0wfxD7fJFRT6fvsiTwl50buimRC7p4AVzhM7T
	XxjiboY+SrPhaw==
X-Received: by 2002:a17:907:a88f:b0:c46:d493:501a with SMTP id a640c23a62f3a-c513a8410d9mr2481146966b.22.1795909255000;
        Sat, 28 Nov 2026 15:40:55 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:53 -0800 (PST)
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
Subject: [PATCH ath-next v7 10/10] wifi: ath11k: budget the tx completion handler
Date: Sun, 29 Nov 2026 00:40:39 +0100
Message-ID: <20261128234039.2255455-11-julius@bairaktaris.de>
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

ath11k_dp_tx_completion_handler() reaps the whole release ring, and
ath11k_dp_service_srng() charges none of it against the NAPI budget,
unlike the receive handlers. Since the handler now ends in a scheduling
round, a full ring gets one round for all of it. Reap at most the budget
per poll and return the count, so a round runs once per budget of
completions; NAPI polls again at once for the rest.

BE aql_txq_limit 500/1000 us, three interleaved runs per arm: both arms
reach 94.4 to 94.8 Mbit/s, and the sender retransmits 4, 6 and 8
segments with this patch against 8, 644 and 296 without.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7: no change

 drivers/net/wireless/ath/ath11k/dp.c    | 10 ++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.c | 11 +++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h |  3 ++-
 3 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp.c b/drivers/net/wireless/ath/ath11k/dp.c
index 615384a4bb75e..833feb981cfc0 100644
--- a/drivers/net/wireless/ath/ath11k/dp.c
+++ b/drivers/net/wireless/ath/ath11k/dp.c
@@ -783,8 +783,14 @@ int ath11k_dp_service_srng(struct ath11k_base *ab,
 
 	for (i = 0; i < ab->hw_params.hal_params->num_tx_rings; i++) {
 		if (BIT(ab->hw_params.hal_params->tcl2wbm_rbm_map[i].wbm_ring_num) &
-		    ab->hw_params.ring_mask->tx[grp_id])
-			ath11k_dp_tx_completion_handler(ab, i);
+		    ab->hw_params.ring_mask->tx[grp_id]) {
+			work_done =
+				ath11k_dp_tx_completion_handler(ab, i, budget);
+			budget -= work_done;
+			tot_work_done += work_done;
+			if (budget <= 0)
+				goto done;
+		}
 	}
 
 	if (ab->hw_params.ring_mask->rx_err[grp_id]) {
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index e193aea6cf6f1..fc3e3cb8f8b29 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -846,7 +846,8 @@ static inline void ath11k_dp_tx_status_parse(struct ath11k_base *ab,
 		ts->rate_stats = 0;
 }
 
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget)
 {
 	struct ath11k *ar;
 	struct ath11k_dp *dp = &ab->dp;
@@ -856,6 +857,7 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	struct hal_tx_status ts = {};
 	struct dp_tx_ring *tx_ring = &dp->tx_ring[ring_id];
 	unsigned long push = 0;
+	int done = 0;
 	u32 *desc;
 	u32 msdu_id;
 	u8 mac_id, i;
@@ -884,10 +886,13 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 
 	spin_unlock_bh(&status_ring->lock);
 
-	while (ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) != tx_ring->tx_status_head) {
+	while (done < budget &&
+	       ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail) !=
+	       tx_ring->tx_status_head) {
 		struct hal_wbm_release_ring *tx_status;
 		u32 desc_id;
 
+		done++;
 		tx_ring->tx_status_tail =
 			ATH11K_TX_COMPL_NEXT(tx_ring->tx_status_tail);
 		tx_status = &tx_ring->tx_status[tx_ring->tx_status_tail];
@@ -945,6 +950,8 @@ void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id)
 	for_each_set_bit(i, &push, ab->num_radios * IEEE80211_NUM_ACS)
 		ath11k_mac_tx_push_pending(ab->pdevs[i / IEEE80211_NUM_ACS].ar,
 					   i % IEEE80211_NUM_ACS);
+
+	return done;
 }
 
 int ath11k_dp_tx_send_reo_cmd(struct ath11k_base *ab, struct dp_rx_tid *rx_tid,
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 54c6f7363dcec..9d2cb2a2a1e16 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -22,7 +22,8 @@ int ath11k_dp_tx_htt_h2t_ver_req_msg(struct ath11k_base *ab);
 int ath11k_dp_tx(struct ath11k *ar, struct ath11k_vif *arvif,
 		 struct ath11k_sta *arsta, struct sk_buff *skb);
 bool ath11k_dp_tx_idr_has_room(struct dp_tx_ring *tx_ring);
-void ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id);
+int ath11k_dp_tx_completion_handler(struct ath11k_base *ab, int ring_id,
+				    int budget);
 void ath11k_dp_tx_free_pending(struct ath11k_base *ab);
 void ath11k_dp_tx_drop(struct ath11k *ar, struct ieee80211_sta *sta,
 		       struct sk_buff *msdu);
-- 
2.53.0

