Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994883;
	b=wgVYQEByTAlKjI5Wf8SZqrhsNiX6EboNuwrdAoNL1mCAHm6+flVWjFjsoYyDknWeZGd4
	 dmbxyAIdY+Jk+I53Z6qT61p+GB11nVsCt593OKTZDSsEKUQjrKro5CohcGoDn6IzzCvs7
	 4lKyMTU2L397/SyfSacxEqBBs0kFW/2raAJ9eRXIGqABKIGxQuOGwFGVNXfjmXGAXVkHQ
	 kkKmDiIOTPNN0ipQUUtnxcty4PJlY2Y0M6o5ididwOVgevuQqV45JvCvxOPaA7lpYb/3Y
	 ONajHUVmIehXc4Ty7Wq8YhJjsvLyri5H2cVNAB39T46ajk79+PCpMdezZhxKHX0Uoqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
	b=UyBzsKmT5IkFSsw6SPq8EnSFsx9w/Pbt84Wl++0VP9z/zamAmeznxS2tJhBXXkjPkEhL
	 Ww/s2fh6Qhh3oKrH2cXmgjFX74gRNs11oINnqGWmYZKC7+wuT6uYrN0ijiJP5DM6cwQRe
	 J4D8WlMen+nODHUfRUOinZl78y766RftfCtoe8P1gs68KOELrJxdI2Isv+0YVdkD2tvNX
	 ClEJhQEy5o99QKIoz3MGKtyFlagvMc8TtAFd+hxxdKSH9r9kVTiYAQrL4/HDtJwjQQ/nL
	 5WkDEOU81D+sqEZh8eLNvCIv9NxzRQPaOczaAZ6PE4DuOjxr28TcZ23GANmf489mfuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G1wSv1EI;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9CC60A5BCB
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9CC60A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G1wSv1EI
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so222142566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994881; x=1798599681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=G1wSv1EIsBF36k2qvoAUEyhDq78J9hqNbPPcaCNYMCYSn2TqKJ/DE/1FfhJKFL33wH
         D/3LiaP9UWBkeiD6oV4/ltbH8bkMoWAiBcIsWcW74BE6Sjja3TyFkk1QJ0gxj2HUDzgT
         ok3Np5MSNpzGqQZOapD7WDMykLwNp9KH8j+VsgbJfbYYinSynaC7yHv5MZvhC0gAajVZ
         pZTp7sWX2YGoebY6I6oFubMGoClPCojnG7cOGsRbR+sZ9akaZ9+zfLSUhIdbluRwvsoH
         mocI4kXhUIqpIpS8YSyV6S2m6GhYb/6kWR3XDlJa8qfLKPea649A8yuj4PLzaXQsbbWS
         VdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994881; x=1798599681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMHJjpy193zsgHMS9rUk8QZq1G6UJYjuxBsKwuGgg4g=;
        b=fKsx40Vc3ABojl+aaKpBRjEV/BFaQ1Ga8fz8IU4irIBl8bSyoMQmUchCf4tjBOQk9W
         WtIH9kL5vvDw/+8Y0KJXFMxq3lyj4lDzqWzrHseykXMd14bML7A3wz008CPh8C2l7LgC
         XGfWOWIebqV4L8QN1WliZU0MBcUBtz1MPGrf3eG5EpAFwBHzEUSY8AwycMFsiIZSP4zZ
         V5Muynf9BYQOzui94Rf2NLuqmpOqNKHrEZ00V1f49VpPrVFFJO9UCjeB0wfKN5+v02Hh
         8mrTk8Q1EEuGrzH9R1wfN19sGcP+qcyaikG3pMTNeQniSz9siN/LT8wlDNT2blaajmV2
         puVg==
X-Forwarded-Encrypted: i=1; AL+hErHiHruZRKdGvCM4wfUBt+L1J+vCSuEP/DwNgcffhhf4Bta9fW//FAcV776LOY4Hy9edOF9rkjZuJP8aQeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLl9afBqEEL4CHna2IZgn7XVuoWCwcjeymJP2z0YM67/peWRC3
	uHVtQSC5tcIptq4r0VU8j7wqLajRdN0BxwixMeHp+hIH62kEOqFiLGkDCLN6jwePgQ==
X-Gm-Gg: AZFdTZcH44fChwPuLqirVOyBLT9pn9bLufwk8Mi8U4jA1MRjAfDmQ/sZXvg8BlE4mRd
	ZnIXgOG/t+ACSfOI6M6c18D0Z5unrJTKSBp4pLCTG6bBCcXJssIK5dcHmjAiSHc3JK4fBTiK5g5
	XkQ3Kqx5jqf+P+9J8Ufz71Vge+PqVhZnvPSFKpiMzX7sDk1c4BNrrclxUhGYktguIPZ5CRtvNhd
	DbCZLrW3j5x/mme1Q9xeKwgF3Eo0w+u3nsCw9APj8URt/v+1giUmbNZadl6SGIsfiLOOUUYiHv2
	Jfy061BWrDjGdmHN8foPaGdDiSIj0ajVSgjJSyDdB1OD6B+Hc0+nrvHzFADJETMYmxvtaf8wmcC
	KAuABoirV98fpLCvRCWm8DZdx66EU12y3zcGMnN0cyLqwv59UOBStJldutpqobVlU0gC46j6y3o
	b1mOQhex9lqejM/xhfAu9zukeiXKzc8eoht4u0l6LfPBub8ELHr3R8vrp+Rl09DefhbQfZueHQT
	jti5TDgD8goCak8xI288++NLhvl6gLgA6uayUlwNOyPKbfrju2k7AJ9txVxFfmSUwmVIob2AUQH
	wpMfbfd5bBMZUetnP25W0tqm6aSnqSQU2Vlqai9Rf7ewiL79VsCNq3fouilMo8pBFzK1fI+zmNY
	kkxIsjLE5p9zkAa/qRHODTC7PQ+uWaYK0xd+V6q4qQCnfGBmu+GAlE+Kir3aYubiUVk4pr6qvqW
	B9GYsm2o14Pq7TguRKJaVf8pY/gF8i3wpOnEKN4M8X4IEsVYbhXxPF7oxgWcP8ToxEHXYoqeI1M
	cC3WgC3m2IntRJiABjZBthGaqH0nfZ72/HwDknZ46qcpWIVS3xqxlK2zbDxyhQf4pbb2Mq3QluM
	jPCxFhcP3yuvEfp3K4ft9H1pZ7gIPaCyaA==
X-Received: by 2002:a17:907:3da3:b0:c52:750d:881c with SMTP id a640c23a62f3a-c59ea945d0dmr260371566b.42.1797994881362;
        Tue, 22 Dec 2026 19:01:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:01:20 -0800 (PST)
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
Subject: [PATCH ath-next v5 13/15] wifi: ath11k: check the RX error codes before counting them
Date: Wed, 23 Dec 2026 04:00:47 +0100
Message-ID: <22c1a2b966d24ad2ed896b75aafd09162b568802.1797994596.git.julius@bairaktaris.de>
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

The error codes in the REO and RXDMA descriptors are 5-bit fields, but
soc_stats.reo_error[] has 15 entries and soc_stats.rxdma_error[] 14. A code
above the last one the driver knows increments a counter behind the array.

Count only the codes the arrays have room for. What happens to the frame
does not change.

Fixes: d5c65159f289 ("ath11k: driver for Qualcomm IEEE 802.11ax devices")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c  | 9 ++++++---
 drivers/net/wireless/ath/ath11k/hal_rx.c | 3 ++-
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 426ba22c6de93..0dd7fa0d11cf4 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -4155,7 +4155,8 @@ static bool ath11k_dp_rx_h_reo_err(struct ath11k *ar, struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop = false;
 
-	ar->ab->soc_stats.reo_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ar->ab->soc_stats.reo_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_DEST_RING_ERROR_CODE_DESC_ADDR_ZERO:
@@ -4226,7 +4227,8 @@ static bool ath11k_dp_rx_h_rxdma_err(struct ath11k *ar,  struct sk_buff *msdu,
 	struct ath11k_skb_rxcb *rxcb = ATH11K_SKB_RXCB(msdu);
 	bool drop;
 
-	ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
+	if (likely(rxcb->err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+		ar->ab->soc_stats.rxdma_error[rxcb->err_code]++;
 
 	switch (rxcb->err_code) {
 	case HAL_REO_ENTR_RING_RXDMA_ECODE_TKIP_MIC_ERR:
@@ -4435,7 +4437,8 @@ int ath11k_dp_process_rxdma_err(struct ath11k_base *ab, int mac_id, int budget)
 		rxdma_err_code =
 			FIELD_GET(HAL_REO_ENTR_RING_INFO1_RXDMA_ERROR_CODE,
 				  entr_ring->info1);
-		ab->soc_stats.rxdma_error[rxdma_err_code]++;
+		if (likely(rxdma_err_code < HAL_REO_ENTR_RING_RXDMA_ECODE_MAX))
+			ab->soc_stats.rxdma_error[rxdma_err_code]++;
 
 		link_desc_va = link_desc_banks[desc_bank].vaddr +
 			       (paddr - link_desc_banks[desc_bank].paddr);
diff --git a/drivers/net/wireless/ath/ath11k/hal_rx.c b/drivers/net/wireless/ath/ath11k/hal_rx.c
index 75f7b8d8a0d79..e60a0d73a4d72 100644
--- a/drivers/net/wireless/ath/ath11k/hal_rx.c
+++ b/drivers/net/wireless/ath/ath11k/hal_rx.c
@@ -328,7 +328,8 @@ int ath11k_hal_desc_reo_parse_err(struct ath11k_base *ab, u32 *rx_desc,
 				desc->info0);
 	err_code = FIELD_GET(HAL_REO_DEST_RING_INFO0_ERROR_CODE,
 			     desc->info0);
-	ab->soc_stats.reo_error[err_code]++;
+	if (likely(err_code < HAL_REO_DEST_RING_ERROR_CODE_MAX))
+		ab->soc_stats.reo_error[err_code]++;
 
 	if (push_reason != HAL_REO_DEST_RING_PUSH_REASON_ERR_DETECTED &&
 	    push_reason != HAL_REO_DEST_RING_PUSH_REASON_ROUTING_INSTRUCTION) {
-- 
2.53.0

