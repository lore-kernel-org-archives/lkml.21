Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573167;
	b=HGuwPMrmhGV7iSuBYUW/ulYTwkN6Dc1q8wC9zsLngV2noAAg1M0FOA8R604dRx8boLx0
	 eCpI8Jf9nPeb+Wi3fc7gYRafta0OHcw6ADDNUBaCHvPp4iXIpJW5azWzDzfQg+Ts4StUN
	 AuOYYenot9mwi2m6RUfzhVn1eXricXsUqt1feSYghv3nN+7yME0TFmLrQ/V72z2b+VbKH
	 QzZGUG8Fs+9vg81IIGOj0d8X1cJeH0Mmy0LxqAbDLh/vj8MsAHiGWqa0cw+wMhWEr5PzM
	 PJyZotA8Y6PknY5guxF3Jork3FumQaipXd6M0CPHCBVcqATEeqXzlSzqnXLtP/4jkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573167;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=u6BqjIKDz+JNFFbPNrk798DM/JgPbLtdD9SsAPL+ZRs=;
	b=oTF2haa0l7Zc3YHH7BQ1MWnGKgWhGWGoVoAFqzFoRQF3s3TkCZ40orD3g3gRuYXZ88hl
	 CCtOSw1252TLxuEzwSl66kE/rLCLqDqVRT19NVibjzsO8bm2wQDkC5OQNQ/toCF/2z60+
	 CItOcI/kTbS2yM6bs30yxtBDKy1kzeIZqEyXgFcK5KLAl4YTr9FY41qxMDTvDhzv8aDBC
	 PoIES+XLYtAMhdL+CPV38ZZ7jLgLKqcQcKJQ1XbQsC1+omXNegMrs8TZg6xLkA/X8jHRq
	 JpVjXB0YdEWwLZOaMLAcGy0NaFq/FobzpmVagcYhdaDIRhdu31gUsU3QP6TjtgNHwHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eifTCap5;
	arc=none smtp.remote-ip=209.85.128.225
Received: from mail-yw1-f225.google.com (mail-yw1-f225.google.com [209.85.128.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6FB606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6FB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=eifTCap5
Received: by mail-yw1-f225.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so14743507b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573164; x=1798177964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u6BqjIKDz+JNFFbPNrk798DM/JgPbLtdD9SsAPL+ZRs=;
        b=vp2uMk8dhGDrkxbwzRMa8bX+uhCm3DXQk65Nftbr/4cTVbqUTqkkJFnz6rLAICvrQw
         l6JK3wXU8hazElJwiN3EVUq/v4U9xqvO3qfCRX69glIXiKA0DRCFYTun489aOPMBaHcn
         HHccL0234UK5SMiDDVO4szNXE2WGwLKZqqAkyZkPr1lVinlibkYuS7YtZr3Myr1qY6L6
         a3OuFLetFADnp3XxJaUBJSpuGTuNXSN+Q0zcfnqLLQ8tcV33Dzu1PzPJ6da6PB9kjaZ0
         FG7wvq7lW2llq+yF7NsTY1rJjDuOclLme1XZtAUXkKLU7Y8jGXGijQfSup0Yx/Kxa4Mv
         0BOQ==
X-Forwarded-Encrypted: i=1; AL+hErEmJ2J8OhY+cJO3H8hEC8I09J5jbm4ZkLOsRBjRm4S/pBmCsQuF3IC/9If7cjubBuuAj7VL9D/gvNdSjvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSwKN2DTI0P/WE3/iyI83mDzwkwasS9ICFnRVfTyGQnpmf8LZ7
	ipjK0TQp4ikvOQanvZw6yaZKpfJSSFNZuMpR5hnmx5rbR0XQkUOd36jRyohZ4FiHEXW8pDgNOVr
	kWCQ+KK/97/5iAAvlkCwXqKDL/BI8jLUNTrLs05Ir82AnVLW/NOICEimDoG/tQ6e96CM/GDzwb9
	OLrVhVqHO2H0xWF2frfd4f5eb1PMLPHCFqyk8K6GB013YfGidN71An47ClHT0Tm8+Da0+RWfYkZ
	7ixFOaP1HFjLmaLxg==
X-Gm-Gg: AZFdTZc+96/LXZ8x/4Q1XGSs4cuaDCjLP2d7jszjRcLWT3pm6deNAi8KbXEeWa2gL+8
	KTP4tMWQyepHsIK+95HIq/MdhWLCPLD2X5hA1EQpgVjA4bW7S9ZYM7Kbpi7npTt0MqvWQmsrfh2
	XMCFAo2dULHNgKM0q1y4PSPAOqttKi00gVHk0yjc4A19MF3lQ/E55Bv39FFmvmMpDz+wNahkkD7
	IW4akphWyHCcZMEV+hJSrGMFxuxC+FwpZjEuDEgkyFTUFledMCvsBq/PmsVyp5yi5AGOgwS/ujx
	dva0WYKC4tVCsXWhnYCclVY+4PVhb4Glo+LhUeJeFkNqzXekoXf2OE4S06Oze9WcGBIbX27/+U1
	XTu5TB4ywSWYwew9hTDRVrYpyVR/agGsvbC6+Nl+fgxtdE4x/c6+b5XKXRZsEfmF7s+lYIz0R+e
	yCnsWaatsjtPPNlT919sN9kCMO4QyjSmPgcKkl6fZYmo78
X-Received: by 2002:a05:690e:474f:b0:67b:eaef:6955 with SMTP id 956f58d0204a3-680bd5ff005mr1209439d50.136.1797573164356;
        Thu, 17 Dec 2026 21:52:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-680abc9f99asm170997d50.16.2026.12.17.21.52.43
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:52:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so28646645ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797573163; x=1798177963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6BqjIKDz+JNFFbPNrk798DM/JgPbLtdD9SsAPL+ZRs=;
        b=eifTCap5KX2bDljgOdBwC5S9O3506tx4ULX5Q9YtIqnFocXwtaGHs/h5qcdG9+52WC
         Mc5P27BAt5lqOuVmKB6CTW3gaK54Y73rZ+bwRhpmjHUBbgmhsncIBCFRbwrDSptL43KC
         +TGWwaqSRl+Su8KDKZPvEIV4SemAcQl8/I0zc=
X-Forwarded-Encrypted: i=1; AL+hErFBNCYI/r7/wu4jxXxNldHS1O3YginIbRkDOiauTkochSf9WP32+VrtP3DFTsUg0Y0eja6+wO9G2GwKQu0=@vger.kernel.org
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr29601955ad.6.1797573162428;
        Thu, 17 Dec 2026 21:52:42 -0800 (PST)
X-Received: by 2002:a17:902:e747:b0:2f5:5c5d:c21c with SMTP id d9443c01a7336-2f55c5dc369mr29601735ad.6.1797573161759;
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
Received: from H5-S1 ([192.19.203.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc439bsm90780925ad.57.2026.12.17.21.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:41 -0800 (PST)
From: Vikas Gupta <vikas.gupta@broadcom.com>
To: davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	andrew+netdev@lunn.ch,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bhargava.marreddy@broadcom.com,
	rahul-rg.gupta@broadcom.com,
	vsrama-krishna.nemani@broadcom.com,
	rajashekar.hudumula@broadcom.com,
	dharmender.garg@broadcom.com,
	ajit.khaparde@broadcom.com,
	Vikas Gupta <vikas.gupta@broadcom.com>
Subject: [PATCH net-next v2 1/8] bnge: rename bnge_napi to bnge_nq_info and bnapi to bnq
Date: Fri, 18 Dec 2026 11:22:18 +0530
Message-ID: <20261218055227.1230321-2-vikas.gupta@broadcom.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
References: <20261218055227.1230321-1-vikas.gupta@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

struct bnge_napi holds an NQ together with the rings that it serves.
NQ0 keeps its instance while the interface is down and no NAPI polls
it, so the name describes the structure wrongly.

Rename the structure to struct bnge_nq_info, the bnapi variables,
fields and labels to bnq, and the bnapi array in struct bnge_net to
bnq_array. Rename the helpers for its tx_ring[] array to match:
bnge_for_each_nq_tx(), BNGE_MAX_TXR_PER_NQ and tx_nq_idx.
Only names change. There is no functional change.

Signed-off-by: Vikas Gupta <vikas.gupta@broadcom.com>
Reviewed-by: Dharmender Garg <dharmender.garg@broadcom.com>
---
 .../net/ethernet/broadcom/bnge/bnge_ethtool.c |   6 +-
 .../ethernet/broadcom/bnge/bnge_hwrm_lib.c    |  14 +-
 .../net/ethernet/broadcom/bnge/bnge_netdev.c  | 285 +++++++++---------
 .../net/ethernet/broadcom/bnge/bnge_netdev.h  |  32 +-
 .../net/ethernet/broadcom/bnge/bnge_rmem.c    |   6 +-
 .../net/ethernet/broadcom/bnge/bnge_txrx.c    | 118 ++++----
 .../net/ethernet/broadcom/bnge/bnge_txrx.h    |   2 +-
 7 files changed, 239 insertions(+), 224 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
index d011d7bd41f1..64853c651e74 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_ethtool.c
@@ -352,19 +352,19 @@ static void bnge_get_ethtool_stats(struct net_device *dev,
 	u32 tpa_stats;
 	u32 i, j = 0;
 
-	if (!bn->bnapi) {
+	if (!bn->bnq_array) {
 		j += bnge_get_num_ring_stats(bd);
 		goto skip_ring_stats;
 	}
 
 	tpa_stats = bnge_get_num_tpa_ring_stats(bd);
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 		u64 *sw_stats;
 		int k;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		sw_stats = nqr->stats.sw_stats;
 
 		if (is_rx_ring(bd, i)) {
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
index f9276837e0b7..8526f2b5195a 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c
@@ -1423,8 +1423,11 @@ void bnge_hwrm_stat_ctx_free(struct bnge_net *bn)
 
 	bnge_hwrm_req_hold(bd, req);
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
-		struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+		struct bnge_nq_ring_info *nqr;
+		struct bnge_nq_info *bnq;
+
+		bnq = bn->bnq_array[i];
+		nqr = &bnq->nq_ring;
 
 		if (nqr->hw_stats_ctx_id != INVALID_STATS_CTX_ID) {
 			req->stat_ctx_id = cpu_to_le32(nqr->hw_stats_ctx_id);
@@ -1452,8 +1455,11 @@ int bnge_hwrm_stat_ctx_alloc(struct bnge_net *bn)
 
 	resp = bnge_hwrm_req_hold(bd, req);
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
-		struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+		struct bnge_nq_ring_info *nqr;
+		struct bnge_nq_info *bnq;
+
+		bnq = bn->bnq_array[i];
+		nqr = &bnq->nq_ring;
 
 		req->stats_dma_addr = cpu_to_le64(nqr->stats.hw_stats_map);
 
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
index 54ea9aa5b0d3..8548f2e616a3 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.c
@@ -89,12 +89,15 @@ static void bnge_free_ring_stats(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnapi)
+	if (!bn->bnq_array)
 		return;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
-		struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+		struct bnge_nq_ring_info *nqr;
+		struct bnge_nq_info *bnq;
+
+		bnq = bn->bnq_array[i];
+		nqr = &bnq->nq_ring;
 
 		bnge_free_stats_mem(bn, &nqr->stats);
 	}
@@ -118,7 +121,7 @@ void bnge_copy_hw_masks(u64 *mask_arr, __le64 *hw_mask_arr, int count)
 
 static void bnge_init_stats(struct bnge_net *bn)
 {
-	struct bnge_napi *bnapi = bn->bnapi[0];
+	struct bnge_nq_info *bnq = bn->bnq_array[0];
 	struct bnge_nq_ring_info *nqr;
 	struct bnge_stats_mem *stats;
 	struct bnge_dev *bd = bn->bd;
@@ -127,7 +130,7 @@ static void bnge_init_stats(struct bnge_net *bn)
 	u64 *rx_masks, *tx_masks;
 	u8 flags;
 
-	nqr = &bnapi->nq_ring;
+	nqr = &bnq->nq_ring;
 	stats = &nqr->stats;
 	rc = bnge_hwrm_func_qstat_ext(bd, stats);
 	if (rc) {
@@ -210,8 +213,11 @@ static int bnge_alloc_ring_stats(struct bnge_net *bn)
 	size = bd->hw_ring_stats_size;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
-		struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+		struct bnge_nq_ring_info *nqr;
+		struct bnge_nq_info *bnq;
+
+		bnq = bn->bnq_array[i];
+		nqr = &bnq->nq_ring;
 
 		nqr->stats.len = size;
 		rc = bnge_alloc_stats_mem(bn, &nqr->stats, !i);
@@ -360,15 +366,15 @@ static void bnge_accumulate_all_stats(struct bnge_dev *bd)
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 		struct bnge_stats_mem *stats;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		stats = &nqr->stats;
 
 		if (!ring0_stats)
-			ring0_stats = &bn->bnapi[0]->nq_ring.stats;
+			ring0_stats = &bn->bnq_array[0]->nq_ring.stats;
 
 		__bnge_accumulate_stats(stats->hw_stats, stats->sw_stats,
 					ring0_stats->hw_masks,
@@ -516,18 +522,18 @@ static int bnge_alloc_cp_desc_arr(struct bnge_cp_ring_info *cpr, int n)
 	return -ENOMEM;
 }
 
-static void bnge_free_nq(struct bnge_net *bn, struct bnge_napi *bnapi)
+static void bnge_free_nq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 
 	bnge_free_ring(bn->bd, &nqr->ring_struct.ring_mem);
 	bnge_free_nq_desc_arr(nqr);
 }
 
-static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_napi *bnapi,
+static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_nq_info *bnq,
 			 u16 aux_msix)
 {
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	struct bnge_ring_mem_info *rmem;
 	struct bnge_ring_struct *ring;
 	int rc;
@@ -539,7 +545,7 @@ static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_napi *bnapi,
 	if (rc)
 		return rc;
 
-	nqr->bnapi = bnapi;
+	nqr->bnq = bnq;
 	rmem->nr_pages = bn->cp_nr_pages;
 	rmem->page_size = HW_CMPD_RING_SIZE;
 	rmem->pg_arr = (void **)nqr->desc_ring;
@@ -553,7 +559,7 @@ static int bnge_alloc_nq(struct bnge_net *bn, struct bnge_napi *bnapi,
 	}
 
 	ring->fw_ring_id = INVALID_HW_RING_ID_32BIT;
-	ring->map_idx = bnge_nq_irq_idx(aux_msix, bnapi->index);
+	ring->map_idx = bnge_nq_irq_idx(aux_msix, bnq->index);
 	return 0;
 }
 
@@ -563,7 +569,7 @@ static void bnge_free_nqs(struct bnge_net *bn)
 	int i;
 
 	bnge_for_each_open_nq(i, bd)
-		bnge_free_nq(bn, bn->bnapi[i]);
+		bnge_free_nq(bn, bn->bnq_array[i]);
 }
 
 static int bnge_alloc_nqs(struct bnge_net *bn)
@@ -577,7 +583,7 @@ static int bnge_alloc_nqs(struct bnge_net *bn)
 	 */
 	aux_msix = bnge_aux_get_msix(bd);
 	bnge_for_each_open_nq(i, bd) {
-		rc = bnge_alloc_nq(bn, bn->bnapi[i], aux_msix);
+		rc = bnge_alloc_nq(bn, bn->bnq_array[i], aux_msix);
 		if (rc)
 			goto err_free_nqs;
 	}
@@ -585,7 +591,7 @@ static int bnge_alloc_nqs(struct bnge_net *bn)
 
 err_free_nqs:
 	while (--i >= BNGE_FIRST_OPEN_NQ)
-		bnge_free_nq(bn, bn->bnapi[i]);
+		bnge_free_nq(bn, bn->bnq_array[i]);
 	return rc;
 }
 
@@ -595,7 +601,7 @@ static void bnge_free_cp_rings(struct bnge_net *bn)
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr = &bn->bnapi[i]->nq_ring;
+		struct bnge_nq_ring_info *nqr = &bn->bnq_array[i]->nq_ring;
 		int j;
 
 		if (!nqr->cp_ring_arr)
@@ -649,13 +655,13 @@ static int bnge_alloc_cp_rings(struct bnge_net *bn)
 
 	for (i = 0, j = 0; i < bd->nq_nr_rings; i++) {
 		bool sh = !!(bd->flags & BNGE_EN_SHARED_CHNL);
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 		struct bnge_cp_ring_info *cpr;
 		int cp_count = 0, k;
 		int rx = 0, tx = 0;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 
 		if (i < bd->rx_nr_rings) {
 			cp_count++;
@@ -682,7 +688,7 @@ static int bnge_alloc_cp_rings(struct bnge_net *bn)
 			if (rc)
 				goto err_free_cp_rings;
 
-			cpr->bnapi = bnapi;
+			cpr->bnq = bnq;
 			cpr->cp_idx = k;
 			if (!k && rx) {
 				bn->rx_ring[i].rx_cpr = cpr;
@@ -956,7 +962,7 @@ static int bnge_alloc_rx_page_pool(struct bnge_net *bn,
 	pp.max_len = PAGE_SIZE;
 	pp.flags = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV |
 		   PP_FLAG_ALLOW_UNREADABLE_NETMEM;
-	pp.queue_idx = rxr->bnapi->index;
+	pp.queue_idx = rxr->bnq->index;
 
 	pool = page_pool_create(&pp);
 	if (IS_ERR(pool))
@@ -984,8 +990,8 @@ static int bnge_alloc_rx_page_pool(struct bnge_net *bn,
 
 static void bnge_enable_rx_page_pool(struct bnge_rx_ring_info *rxr)
 {
-	page_pool_enable_direct_recycling(rxr->head_pool, &rxr->bnapi->napi);
-	page_pool_enable_direct_recycling(rxr->page_pool, &rxr->bnapi->napi);
+	page_pool_enable_direct_recycling(rxr->head_pool, &rxr->bnq->napi);
+	page_pool_enable_direct_recycling(rxr->page_pool, &rxr->bnq->napi);
 }
 
 static int bnge_alloc_rx_agg_bmap(struct bnge_net *bn,
@@ -1087,7 +1093,7 @@ static int bnge_alloc_tx_rings(struct bnge_net *bn)
 		if (rc)
 			goto err_free_tx_rings;
 
-		ring->grp_idx = txr->bnapi->index;
+		ring->grp_idx = txr->bnq->index;
 		qidx = bd->tc_to_qidx[j];
 		ring->queue_id = bd->q_info[qidx].queue_id;
 		if (BNGE_RING_TO_TC_OFF(bd, i) == (bd->tx_nr_rings_per_tc - 1))
@@ -1248,8 +1254,8 @@ static void bnge_free_core(struct bnge_net *bn)
 	kfree(bn->rx_ring);
 	bn->rx_ring = NULL;
 	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnapi);
-	bn->bnapi = NULL;
+	kfree(bn->bnq_array);
+	bn->bnq_array = NULL;
 }
 
 static int bnge_alloc_core(struct bnge_net *bn)
@@ -1257,30 +1263,30 @@ static int bnge_alloc_core(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i, j, size, arr_size;
 	int rc = -ENOMEM;
-	void *bnapi;
+	void *bnq;
 
-	arr_size = L1_CACHE_ALIGN(sizeof(struct bnge_napi *) *
+	arr_size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info *) *
 			bd->nq_nr_rings);
-	size = L1_CACHE_ALIGN(sizeof(struct bnge_napi));
-	bnapi = kzalloc(arr_size +
-			size * (bd->nq_nr_rings - BNGE_FIRST_OPEN_NQ),
-			GFP_KERNEL);
-	if (!bnapi)
+	size = L1_CACHE_ALIGN(sizeof(struct bnge_nq_info));
+	bnq = kzalloc(arr_size +
+		      size * (bd->nq_nr_rings - BNGE_FIRST_OPEN_NQ),
+		      GFP_KERNEL);
+	if (!bnq)
 		return rc;
 
-	bn->bnapi = bnapi;
-	bnapi += arr_size;
-	bn->bnapi[0] = bn->nq0;
+	bn->bnq_array = bnq;
+	bnq += arr_size;
+	bn->bnq_array[0] = bn->nq0;
 	bnge_for_each_open_nq(i, bd) {
-		bn->bnapi[i] = bnapi;
-		bn->bnapi[i]->index = i;
-		bn->bnapi[i]->bn = bn;
-		bnapi += size;
+		bn->bnq_array[i] = bnq;
+		bn->bnq_array[i]->index = i;
+		bn->bnq_array[i]->bn = bn;
+		bnq += size;
 	}
 
 	bn->rx_ring = kzalloc_objs(struct bnge_rx_ring_info, bd->rx_nr_rings);
 	if (!bn->rx_ring)
-		goto err_free_bnapi;
+		goto err_free_bnq;
 
 	for (i = 0; i < bd->rx_nr_rings; i++) {
 		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
@@ -1289,8 +1295,8 @@ static int bnge_alloc_core(struct bnge_net *bn)
 			BNGE_RMEM_RING_PTE_FLAG;
 		rxr->rx_agg_ring_struct.ring_mem.flags =
 			BNGE_RMEM_RING_PTE_FLAG;
-		rxr->bnapi = bn->bnapi[i];
-		bn->bnapi[i]->rx_ring = &bn->rx_ring[i];
+		rxr->bnq = bn->bnq_array[i];
+		bn->bnq_array[i]->rx_ring = &bn->rx_ring[i];
 	}
 
 	bn->tx_ring = kzalloc_objs(struct bnge_tx_ring_info, bd->tx_nr_rings);
@@ -1309,19 +1315,19 @@ static int bnge_alloc_core(struct bnge_net *bn)
 
 	for (i = 0; i < bd->tx_nr_rings; i++) {
 		struct bnge_tx_ring_info *txr = &bn->tx_ring[i];
-		struct bnge_napi *bnapi2;
+		struct bnge_nq_info *bnq2;
 		int k;
 
 		txr->tx_ring_struct.ring_mem.flags = BNGE_RMEM_RING_PTE_FLAG;
 		bn->tx_ring_map[i] = i;
 		k = j + BNGE_RING_TO_TC_OFF(bd, i);
 
-		bnapi2 = bn->bnapi[k];
+		bnq2 = bn->bnq_array[k];
 		txr->txq_index = i;
-		txr->tx_napi_idx =
+		txr->tx_nq_idx =
 			BNGE_RING_TO_TC(bd, txr->txq_index);
-		bnapi2->tx_ring[txr->tx_napi_idx] = txr;
-		txr->bnapi = bnapi2;
+		bnq2->tx_ring[txr->tx_nq_idx] = txr;
+		txr->bnq = bnq2;
 	}
 
 	rc = bnge_alloc_ring_stats(bn);
@@ -1388,10 +1394,10 @@ static int bnge_alloc_core(struct bnge_net *bn)
 err_free_rx_ring:
 	kfree(bn->rx_ring);
 	bn->rx_ring = NULL;
-err_free_bnapi:
+err_free_bnq:
 	bnge_nq0_clear_rings(bn);
-	kfree(bn->bnapi);
-	bn->bnapi = NULL;
+	kfree(bn->bnq_array);
+	bn->bnq_array = NULL;
 	return rc;
 }
 
@@ -1426,10 +1432,10 @@ static void bnge_db_cq(struct bnge_net *bn, struct bnge_db_info *db, u32 idx)
 
 static int bnge_cp_num_to_irq_num(struct bnge_net *bn, int n)
 {
-	struct bnge_napi *bnapi = bn->bnapi[n];
+	struct bnge_nq_info *bnq = bn->bnq_array[n];
 	struct bnge_nq_ring_info *nqr;
 
-	nqr = &bnapi->nq_ring;
+	nqr = &bnq->nq_ring;
 
 	return nqr->ring_struct.map_idx;
 }
@@ -1440,7 +1446,7 @@ static void bnge_init_cp_rings(struct bnge_net *bn)
 	int i, j;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr = &bn->bnapi[i]->nq_ring;
+		struct bnge_nq_ring_info *nqr = &bn->bnq_array[i]->nq_ring;
 
 		for (j = 0; j < nqr->cp_ring_count; j++) {
 			struct bnge_cp_ring_info *cpr = &nqr->cp_ring_arr[j];
@@ -1729,7 +1735,7 @@ static void bnge_init_one_rx_ring_pair(struct bnge_net *bn, int ring_nr)
 	bnge_init_one_rx_ring_rxbd(bn, rxr);
 
 	netif_queue_set_napi(bn->netdev, ring_nr, NETDEV_QUEUE_TYPE_RX,
-			     &rxr->bnapi->napi);
+			     &rxr->bnq->napi);
 
 	bnge_init_one_agg_ring_rxbd(bn, rxr);
 }
@@ -1776,7 +1782,7 @@ static void bnge_init_tx_rings(struct bnge_net *bn)
 		ring->fw_ring_id = INVALID_HW_RING_ID_32BIT;
 
 		netif_queue_set_napi(bn->netdev, i, NETDEV_QUEUE_TYPE_TX,
-				     &txr->bnapi->napi);
+				     &txr->bnq->napi);
 	}
 }
 
@@ -1872,9 +1878,9 @@ static int bnge_hwrm_cp_ring_alloc(struct bnge_net *bn,
 				   struct bnge_cp_ring_info *cpr)
 {
 	const u32 type = HWRM_RING_ALLOC_CMPL;
-	struct bnge_napi *bnapi = cpr->bnapi;
+	struct bnge_nq_info *bnq = cpr->bnq;
 	struct bnge_ring_struct *ring;
-	u32 map_idx = bnapi->index;
+	u32 map_idx = bnq->index;
 	int rc;
 
 	ring = &cpr->ring_struct;
@@ -1933,9 +1939,9 @@ static int bnge_hwrm_rx_ring_alloc(struct bnge_net *bn,
 				   struct bnge_rx_ring_info *rxr)
 {
 	struct bnge_ring_struct *ring = &rxr->rx_ring_struct;
-	struct bnge_napi *bnapi = rxr->bnapi;
+	struct bnge_nq_info *bnq = rxr->bnq;
 	u32 type = HWRM_RING_ALLOC_RX;
-	u32 map_idx = bnapi->index;
+	u32 map_idx = bnq->index;
 	int rc;
 
 	rc = hwrm_ring_alloc_send_msg(bn, ring, type, map_idx);
@@ -1948,9 +1954,9 @@ static int bnge_hwrm_rx_ring_alloc(struct bnge_net *bn,
 	return 0;
 }
 
-static int bnge_hwrm_nq_alloc(struct bnge_net *bn, struct bnge_napi *bnapi)
+static int bnge_hwrm_nq_alloc(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	u32 type = HWRM_RING_ALLOC_NQ;
 	struct bnge_ring_struct *ring;
 	unsigned int vector;
@@ -1974,9 +1980,9 @@ static int bnge_hwrm_nq_alloc(struct bnge_net *bn, struct bnge_napi *bnapi)
 	return 0;
 }
 
-static void bnge_hwrm_nq_free(struct bnge_net *bn, struct bnge_napi *bnapi)
+static void bnge_hwrm_nq_free(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
-	struct bnge_ring_struct *ring = &bnapi->nq_ring.ring_struct;
+	struct bnge_ring_struct *ring = &bnq->nq_ring.ring_struct;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID_32BIT)
 		return;
@@ -1994,13 +2000,13 @@ static int bnge_hwrm_ring_alloc(struct bnge_net *bn)
 
 	agg_rings = !!(bnge_is_agg_reqd(bd));
 	bnge_for_each_open_nq(i, bd) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 
-		rc = bnge_hwrm_nq_alloc(bn, bnapi);
+		rc = bnge_hwrm_nq_alloc(bn, bnq);
 		if (rc)
 			goto err_out;
 		bn->grp_info[i].nq_fw_ring_id =
-			(u16)bnapi->nq_ring.ring_struct.fw_ring_id;
+			(u16)bnq->nq_ring.ring_struct.fw_ring_id;
 	}
 
 	for (i = 0; i < bd->tx_nr_rings; i++) {
@@ -2018,7 +2024,7 @@ static int bnge_hwrm_ring_alloc(struct bnge_net *bn)
 		struct bnge_rx_ring_info *rxr = &bn->rx_ring[i];
 		struct bnge_cp_ring_info *cpr;
 		struct bnge_ring_struct *ring;
-		struct bnge_napi *bnapi;
+		struct bnge_nq_info *bnq;
 		u32 map_idx, type;
 
 		rc = bnge_hwrm_rx_ring_alloc(bn, rxr);
@@ -2029,9 +2035,9 @@ static int bnge_hwrm_ring_alloc(struct bnge_net *bn)
 			bnge_db_write(bn->bd, &rxr->rx_db, rxr->rx_prod);
 
 		cpr = rxr->rx_cpr;
-		bnapi = rxr->bnapi;
+		bnq = rxr->bnq;
 		type = HWRM_RING_ALLOC_CMPL;
-		map_idx = bnapi->index;
+		map_idx = bnq->index;
 
 		ring = &cpr->ring_struct;
 		ring->handle = BNGE_SET_NQ_HDL(cpr);
@@ -2259,15 +2265,15 @@ static void bnge_disable_int(struct bnge_net *bn)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnapi)
+	if (!bn->bnq_array)
 		return;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 		struct bnge_ring_struct *ring;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		ring = &nqr->ring_struct;
 
 		if (ring->fw_ring_id != INVALID_HW_RING_ID_32BIT)
@@ -2294,10 +2300,10 @@ static void bnge_enable_int(struct bnge_net *bn)
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		bnge_db_nq_arm(bn, &nqr->nq_db, nqr->nq_raw_cons);
 	}
 }
@@ -2311,9 +2317,9 @@ static void bnge_disable_napi(struct bnge_net *bn)
 		return;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 
-		napi_disable_locked(&bnapi->napi);
+		napi_disable_locked(&bnq->napi);
 	}
 
 	synchronize_net();
@@ -2326,12 +2332,12 @@ static void bnge_enable_napi(struct bnge_net *bn)
 
 	clear_bit(BNGE_STATE_NAPI_DISABLED, &bn->state);
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 
-		bnapi->in_reset = false;
-		bnapi->tx_fault = 0;
+		bnq->in_reset = false;
+		bnq->tx_fault = 0;
 
-		napi_enable_locked(&bnapi->napi);
+		napi_enable_locked(&bnq->napi);
 	}
 }
 
@@ -2408,7 +2414,7 @@ static void bnge_hwrm_rx_ring_free(struct bnge_net *bn,
 				   bool close_path)
 {
 	struct bnge_ring_struct *ring = &rxr->rx_ring_struct;
-	u32 grp_idx = rxr->bnapi->index;
+	u32 grp_idx = rxr->bnq->index;
 	u32 cmpl_ring_id;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID_32BIT)
@@ -2428,7 +2434,7 @@ static void bnge_hwrm_rx_agg_ring_free(struct bnge_net *bn,
 				       bool close_path)
 {
 	struct bnge_ring_struct *ring = &rxr->rx_agg_ring_struct;
-	u32 grp_idx = rxr->bnapi->index;
+	u32 grp_idx = rxr->bnq->index;
 	u32 cmpl_ring_id;
 
 	if (ring->fw_ring_id == INVALID_HW_RING_ID_32BIT)
@@ -2478,7 +2484,7 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	struct bnge_dev *bd = bn->bd;
 	int i;
 
-	if (!bn->bnapi)
+	if (!bn->bnq_array)
 		return;
 
 	for (i = 0; i < bd->tx_nr_rings; i++)
@@ -2500,7 +2506,7 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	bnge_disable_int_sync(bn);
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_nq_ring_info *nqr = &bn->bnapi[i]->nq_ring;
+		struct bnge_nq_ring_info *nqr = &bn->bnq_array[i]->nq_ring;
 		int j;
 
 		for (j = 0; j < nqr->cp_ring_count && nqr->cp_ring_arr; j++)
@@ -2508,7 +2514,7 @@ static void bnge_hwrm_ring_free(struct bnge_net *bn, bool close_path)
 	}
 
 	bnge_for_each_open_nq(i, bd) {
-		bnge_hwrm_nq_free(bn, bn->bnapi[i]);
+		bnge_hwrm_nq_free(bn, bn->bnq_array[i]);
 		bn->grp_info[i].nq_fw_ring_id = INVALID_HW_RING_ID;
 	}
 }
@@ -2709,10 +2715,13 @@ static void bnge_nq0_seed_cpu_rmap(struct bnge_net *bn)
 }
 #endif
 
-static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
+static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
-	int map_idx = bnapi->nq_ring.ring_struct.map_idx;
-	struct bnge_irq *irq = &bn->bd->irq_tbl[map_idx];
+	struct bnge_irq *irq;
+	int map_idx;
+
+	map_idx = bnq->nq_ring.ring_struct.map_idx;
+	irq = &bn->bd->irq_tbl[map_idx];
 
 	if (irq->requested) {
 		/* Drop the affinity notifier before freeing the IRQ and the
@@ -2724,27 +2733,27 @@ static void bnge_nq_free_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
 			free_cpumask_var(irq->cpu_mask);
 			irq->have_cpumask = 0;
 		}
-		free_irq(irq->vector, bnapi);
+		free_irq(irq->vector, bnq);
 	}
 
 	irq->requested = 0;
 }
 
-static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
+static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_nq_info *bnq)
 {
-	int map_idx = bnapi->nq_ring.ring_struct.map_idx;
+	int map_idx = bnq->nq_ring.ring_struct.map_idx;
 	struct bnge_dev *bd = bn->bd;
 	struct bnge_irq *irq;
 	int rc;
 
 	irq = &bd->irq_tbl[map_idx];
 
-	rc = request_irq(irq->vector, irq->handler, 0, irq->name, bnapi);
+	rc = request_irq(irq->vector, irq->handler, 0, irq->name, bnq);
 	if (rc)
 		return rc;
 
 	irq->requested = 1;
-	irq->ring_nr = bnapi->index;
+	irq->ring_nr = bnq->index;
 
 	/* The affinity notifier keeps the aRFS rmap entry of this ring
 	 * current. It does not use cpu_mask, so install it independent of
@@ -2752,14 +2761,14 @@ static int bnge_nq_request_irq(struct bnge_net *bn, struct bnge_napi *bnapi)
 	 * when it has no rx_ring yet, and its notifier must exist from then
 	 * on.
 	 */
-	if (bnapi->rx_ring || bnapi == bn->nq0)
+	if (bnq->rx_ring || bnq == bn->nq0)
 		bnge_register_irq_notifier(bn, irq);
 
 	if (zalloc_cpumask_var(&irq->cpu_mask, GFP_KERNEL)) {
 		int numa_node = dev_to_node(&bd->pdev->dev);
 
 		irq->have_cpumask = 1;
-		cpumask_set_cpu(cpumask_local_spread(bnapi->index, numa_node),
+		cpumask_set_cpu(cpumask_local_spread(bnq->index, numa_node),
 				irq->cpu_mask);
 		if (irq_set_affinity_and_hint(irq->vector, irq->cpu_mask))
 			bnge_warn(bd, "Set affinity failed, IRQ = %d\n",
@@ -2781,7 +2790,7 @@ static void bnge_free_irq(struct bnge_net *bn)
 	 * persistent and is serialised against the free via rmap_lock instead.
 	 */
 	bnge_for_each_open_nq(i, bd)
-		bnge_nq_free_irq(bn, bn->bnapi[i]);
+		bnge_nq_free_irq(bn, bn->bnq_array[i]);
 
 	bnge_free_cpu_rmap(bn);
 }
@@ -2805,7 +2814,7 @@ static int bnge_request_irq(struct bnge_net *bn)
 	bnge_nq0_seed_cpu_rmap(bn);
 
 	bnge_for_each_open_nq(i, bd) {
-		rc = bnge_nq_request_irq(bn, bn->bnapi[i]);
+		rc = bnge_nq_request_irq(bn, bn->bnq_array[i]);
 		if (rc)
 			goto err_free_irq;
 	}
@@ -2924,17 +2933,17 @@ static int bnge_init_chip(struct bnge_net *bn)
 static void bnge_init_napi(struct bnge_net *bn)
 {
 	struct bnge_dev *bd = bn->bd;
-	struct bnge_napi *bnapi;
+	struct bnge_nq_info *bnq;
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
 		int map_idx;
 
-		bnapi = bn->bnapi[i];
-		map_idx = bnapi->nq_ring.ring_struct.map_idx;
-		netif_napi_add_config_locked(bn->netdev, &bnapi->napi,
-					     bnge_napi_poll, bnapi->index);
-		netif_napi_set_irq_locked(&bnapi->napi,
+		bnq = bn->bnq_array[i];
+		map_idx = bnq->nq_ring.ring_struct.map_idx;
+		netif_napi_add_config_locked(bn->netdev, &bnq->napi,
+					     bnge_napi_poll, bnq->index);
+		netif_napi_set_irq_locked(&bnq->napi,
 					  bd->irq_tbl[map_idx].vector);
 	}
 }
@@ -2950,9 +2959,9 @@ static void bnge_del_napi(struct bnge_net *bn)
 		netif_queue_set_napi(bn->netdev, i, NETDEV_QUEUE_TYPE_TX, NULL);
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 
-		__netif_napi_del_locked(&bnapi->napi);
+		__netif_napi_del_locked(&bnq->napi);
 	}
 
 	/* Wait for RCU grace period after removing NAPI instances */
@@ -2963,39 +2972,39 @@ static int bnge_nq0_init(struct bnge_net *bn)
 {
 	struct bnge_nq_ring_info *nqr;
 	struct bnge_dev *bd = bn->bd;
-	struct bnge_napi *bnapi;
+	struct bnge_nq_info *bnq;
 	struct bnge_irq *irq;
 	int rc;
 
 	/* NQ0 helpers hard-code NQ index 0 */
 	BUILD_BUG_ON(BNGE_FIRST_OPEN_NQ != 1);
 
-	bnapi = kzalloc_obj(*bnapi);
-	if (!bnapi)
+	bnq = kzalloc_obj(*bnq);
+	if (!bnq)
 		return -ENOMEM;
 
-	bnapi->bn = bn;
-	bnapi->index = 0;
-	bn->nq0 = bnapi;
-	nqr = &bnapi->nq_ring;
+	bnq->bn = bn;
+	bnq->index = 0;
+	bn->nq0 = bnq;
+	nqr = &bnq->nq_ring;
 
 	/* NQ0 always sits at irq_tbl[0], independent of the aux vector count.
 	 * Its ring size is fixed here; a later change to bn->cp_* must
 	 * re-create NQ0.
 	 */
-	rc = bnge_alloc_nq(bn, bnapi, 0);
+	rc = bnge_alloc_nq(bn, bnq, 0);
 	if (rc)
-		goto err_free_bnapi;
+		goto err_free_bnq;
 
 	irq = &bd->irq_tbl[nqr->ring_struct.map_idx];
 	irq->handler = bnge_nq0_msix;
 	snprintf(irq->name, sizeof(irq->name), "%s-nq0", pci_name(bd->pdev));
 
-	rc = bnge_nq_request_irq(bn, bnapi);
+	rc = bnge_nq_request_irq(bn, bnq);
 	if (rc)
 		goto err_free_nq;
 
-	rc = bnge_hwrm_nq_alloc(bn, bnapi);
+	rc = bnge_hwrm_nq_alloc(bn, bnq);
 	if (rc)
 		goto err_free_irq;
 
@@ -3015,13 +3024,13 @@ static int bnge_nq0_init(struct bnge_net *bn)
 	return 0;
 
 err_free_hwrm:
-	bnge_hwrm_nq_free(bn, bnapi);
+	bnge_hwrm_nq_free(bn, bnq);
 err_free_irq:
-	bnge_nq_free_irq(bn, bnapi);
+	bnge_nq_free_irq(bn, bnq);
 err_free_nq:
-	bnge_free_nq(bn, bnapi);
-err_free_bnapi:
-	kfree(bnapi);
+	bnge_free_nq(bn, bnq);
+err_free_bnq:
+	kfree(bnq);
 	bn->nq0 = NULL;
 	return rc;
 }
@@ -3034,13 +3043,13 @@ static void bnge_nq0_quiesce(struct bnge_net *bn)
 
 static void bnge_nq0_uninit(struct bnge_net *bn)
 {
-	struct bnge_napi *bnapi = bn->nq0;
+	struct bnge_nq_info *bnq = bn->nq0;
 
 	bnge_nq0_quiesce(bn);
 
-	bnge_hwrm_nq_free(bn, bnapi);
-	bnge_free_nq(bn, bnapi);
-	kfree(bnapi);
+	bnge_hwrm_nq_free(bn, bnq);
+	bnge_free_nq(bn, bnq);
+	kfree(bnq);
 	bn->nq0 = NULL;
 }
 
@@ -3281,7 +3290,7 @@ static void bnge_get_ring_stats64(struct bnge_dev *bd,
 	int i;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		u64 tx_bytes, tx_packets, tx_dropped;
 		u64 multicast, rx_missed_errors;
 		struct bnge_nq_ring_info *nqr;
@@ -3289,7 +3298,7 @@ static void bnge_get_ring_stats64(struct bnge_dev *bd,
 		unsigned int start;
 		u64 *sw;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		sw = nqr->stats.sw_stats;
 
 		do {
@@ -3403,11 +3412,11 @@ static void bnge_save_ring_stats(struct bnge_net *bn)
 	int i;
 
 	for (i = 0; i < bn->bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_nq_ring_info *nqr;
 		u64 *sw;
 
-		nqr = &bnapi->nq_ring;
+		nqr = &bnq->nq_ring;
 		sw = nqr->stats.sw_stats;
 
 		rx_save->packets += BNGE_GET_RING_STATS64(sw, rx_ucast_pkts);
@@ -3525,10 +3534,10 @@ static void bnge_get_queue_stats_rx(struct net_device *dev, int i,
 	struct bnge_nq_ring_info *nqr;
 	u64 *sw;
 
-	if (!bn->bnapi)
+	if (!bn->bnq_array)
 		return;
 
-	nqr = &bn->bnapi[i]->nq_ring;
+	nqr = &bn->bnq_array[i]->nq_ring;
 	sw = nqr->stats.sw_stats;
 
 	stats->packets = 0;
@@ -3550,14 +3559,14 @@ static void bnge_get_queue_stats_tx(struct net_device *dev, int i,
 				    struct netdev_queue_stats_tx *stats)
 {
 	struct bnge_net *bn = netdev_priv(dev);
-	struct bnge_napi *bnapi;
+	struct bnge_nq_info *bnq;
 	u64 *sw;
 
 	if (!bn->tx_ring)
 		return;
 
-	bnapi = bn->tx_ring[bn->tx_ring_map[i]].bnapi;
-	sw = bnapi->nq_ring.stats.sw_stats;
+	bnq = bn->tx_ring[bn->tx_ring_map[i]].bnq;
+	sw = bnq->nq_ring.stats.sw_stats;
 
 	stats->packets = 0;
 	stats->packets += BNGE_GET_RING_STATS64(sw, tx_ucast_pkts);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
index acd9c5045106..13be4ea57555 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_netdev.h
@@ -323,9 +323,9 @@ struct bnge_net {
 	u32			hash_seed;
 	u64			toeplitz_prefix;
 
-	/* Lives from probe to remove. bnapi[0] points to it. */
-	struct bnge_napi		*nq0;
-	struct bnge_napi		**bnapi;
+	/* Lives from probe to remove. bnq_array[0] points to it. */
+	struct bnge_nq_info		*nq0;
+	struct bnge_nq_info		**bnq_array;
 
 	struct bnge_rx_ring_info	*rx_ring;
 	struct bnge_tx_ring_info	*tx_ring;
@@ -333,7 +333,7 @@ struct bnge_net {
 	u16				*tx_ring_map;
 	enum dma_data_direction		rx_dir;
 
-	/* grp_info indexed by napi/nq index */
+	/* grp_info indexed by NQ index */
 	struct bnge_ring_grp_info	*grp_info;
 	struct bnge_vnic_info		*vnic_info;
 	int				nr_vnics;
@@ -453,12 +453,12 @@ void bnge_set_ring_params(struct bnge_dev *bd);
 #define BNGE_MAX_RX_JUM_DESC_CNT	(RX_DESC_CNT * MAX_RX_AGG_PAGES - 1)
 #define BNGE_MAX_TX_DESC_CNT		(TX_DESC_CNT * MAX_TX_PAGES - 1)
 
-#define BNGE_MAX_TXR_PER_NAPI	8
+#define BNGE_MAX_TXR_PER_NQ	8
 
-#define bnge_for_each_napi_tx(iter, bnapi, txr)		\
-	for (iter = 0, txr = (bnapi)->tx_ring[0]; txr;	\
-	     txr = (iter < BNGE_MAX_TXR_PER_NAPI - 1) ?	\
-	     (bnapi)->tx_ring[++iter] : NULL)
+#define bnge_for_each_nq_tx(iter, bnq, txr)		\
+	for (iter = 0, txr = (bnq)->tx_ring[0]; txr;	\
+	     txr = (iter < BNGE_MAX_TXR_PER_NQ - 1) ?	\
+	     (bnq)->tx_ring[++iter] : NULL)
 
 #define DB_EPOCH(db, idx)	(((idx) & (db)->db_epoch_mask) <<	\
 				 ((db)->db_epoch_shift))
@@ -499,7 +499,7 @@ struct nqe_cn {
 				 NQ_CN_TOGGLE_SFT)
 
 struct bnge_cp_ring_info {
-	struct bnge_napi	*bnapi;
+	struct bnge_nq_info	*bnq;
 	dma_addr_t		*desc_mapping;
 	struct tx_cmp		**desc_ring;
 	struct bnge_ring_struct	ring_struct;
@@ -514,7 +514,7 @@ struct bnge_cp_ring_info {
 };
 
 struct bnge_nq_ring_info {
-	struct bnge_napi	*bnapi;
+	struct bnge_nq_info	*bnq;
 	dma_addr_t		*desc_mapping;
 	struct nqe_cn		**desc_ring;
 	struct bnge_ring_struct	ring_struct;
@@ -530,7 +530,7 @@ struct bnge_nq_ring_info {
 };
 
 struct bnge_rx_ring_info {
-	struct bnge_napi	*bnapi;
+	struct bnge_nq_info	*bnq;
 	struct bnge_cp_ring_info	*rx_cpr;
 	u16			rx_prod;
 	u16			rx_agg_prod;
@@ -562,13 +562,13 @@ struct bnge_rx_ring_info {
 };
 
 struct bnge_tx_ring_info {
-	struct bnge_napi	*bnapi;
+	struct bnge_nq_info	*bnq;
 	struct bnge_cp_ring_info	*tx_cpr;
 	u16			tx_prod;
 	u16			tx_cons;
 	u16			tx_hw_cons;
 	u16			txq_index;
-	u8			tx_napi_idx;
+	u8			tx_nq_idx;
 	u8			kick_pending;
 	struct bnge_db_info	tx_db;
 
@@ -583,14 +583,14 @@ struct bnge_tx_ring_info {
 	struct bnge_ring_struct	tx_ring_struct;
 };
 
-struct bnge_napi {
+struct bnge_nq_info {
 	struct napi_struct		napi;
 	struct bnge_net			*bn;
 	int				index;
 
 	struct bnge_nq_ring_info	nq_ring;
 	struct bnge_rx_ring_info	*rx_ring;
-	struct bnge_tx_ring_info	*tx_ring[BNGE_MAX_TXR_PER_NAPI];
+	struct bnge_tx_ring_info	*tx_ring[BNGE_MAX_TXR_PER_NQ];
 	u8				events;
 #define BNGE_RX_EVENT			1
 #define BNGE_AGG_EVENT			2
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
index bbae84b4157e..67d8f73621d8 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_rmem.c
@@ -429,13 +429,13 @@ void bnge_init_ring_struct(struct bnge_net *bn)
 	int i, j;
 
 	for (i = 0; i < bd->nq_nr_rings; i++) {
-		struct bnge_napi *bnapi = bn->bnapi[i];
+		struct bnge_nq_info *bnq = bn->bnq_array[i];
 		struct bnge_ring_mem_info *rmem;
 		struct bnge_rx_ring_info *rxr;
 		struct bnge_tx_ring_info *txr;
 		struct bnge_ring_struct *ring;
 
-		rxr = bnapi->rx_ring;
+		rxr = bnq->rx_ring;
 		if (!rxr)
 			goto skip_rx;
 
@@ -458,7 +458,7 @@ void bnge_init_ring_struct(struct bnge_net *bn)
 		rmem->vmem = (void **)&rxr->rx_agg_buf_ring;
 
 skip_rx:
-		bnge_for_each_napi_tx(j, bnapi, txr) {
+		bnge_for_each_nq_tx(j, bnq, txr) {
 			ring = &txr->tx_ring_struct;
 			rmem = &ring->ring_mem;
 			rmem->nr_pages = bn->tx_nr_pages;
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
index 183b071641ba..ca4b488a27f7 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.c
@@ -31,17 +31,17 @@
 
 irqreturn_t bnge_msix(int irq, void *dev_instance)
 {
-	struct bnge_napi *bnapi = dev_instance;
+	struct bnge_nq_info *bnq = dev_instance;
 	struct bnge_nq_ring_info *nqr;
 	struct bnge_net *bn;
 	u32 cons;
 
-	bn = bnapi->bn;
-	nqr = &bnapi->nq_ring;
+	bn = bnq->bn;
+	nqr = &bnq->nq_ring;
 	cons = RING_CMP(bn, nqr->nq_raw_cons);
 
 	prefetch(&nqr->desc_ring[CP_RING(cons)][CP_IDX(cons)]);
-	napi_schedule(&bnapi->napi);
+	napi_schedule(&bnq->napi);
 	return IRQ_HANDLED;
 }
 
@@ -50,8 +50,8 @@ irqreturn_t bnge_msix(int irq, void *dev_instance)
  */
 irqreturn_t bnge_nq0_msix(int irq, void *dev_instance)
 {
-	struct bnge_napi *bnapi = dev_instance;
-	struct bnge_net *bn = bnapi->bn;
+	struct bnge_nq_info *bnq = dev_instance;
+	struct bnge_net *bn = bnq->bn;
 
 	if (test_bit(BNGE_STATE_NQ0_NAPI, &bn->state))
 		return bnge_msix(irq, dev_instance);
@@ -84,13 +84,13 @@ static struct rx_agg_cmp *bnge_get_agg(struct bnge_net *bn,
 static void bnge_reuse_rx_agg_bufs(struct bnge_cp_ring_info *cpr, u16 idx,
 				   u16 start, u32 agg_bufs, bool tpa)
 {
-	struct bnge_napi *bnapi = cpr->bnapi;
-	struct bnge_net *bn = bnapi->bn;
+	struct bnge_nq_info *bnq = cpr->bnq;
+	struct bnge_net *bn = bnq->bn;
 	struct bnge_rx_ring_info *rxr;
 	u16 prod, sw_prod;
 	u32 i;
 
-	rxr = bnapi->rx_ring;
+	rxr = bnq->rx_ring;
 	sw_prod = rxr->rx_sw_agg_prod;
 	prod = rxr->rx_agg_prod;
 
@@ -182,13 +182,13 @@ static u32 __bnge_rx_agg_netmems(struct bnge_net *bn,
 				 u16 idx, u32 agg_bufs, bool tpa,
 				 struct sk_buff *skb)
 {
-	struct bnge_napi *bnapi = cpr->bnapi;
+	struct bnge_nq_info *bnq = cpr->bnq;
 	struct skb_shared_info *shinfo;
 	struct bnge_rx_ring_info *rxr;
 	u32 i, total_frag_len = 0;
 	u16 prod;
 
-	rxr = bnapi->rx_ring;
+	rxr = bnq->rx_ring;
 	prod = rxr->rx_agg_prod;
 	shinfo = skb_shinfo(skb);
 
@@ -266,8 +266,8 @@ static struct sk_buff *bnge_rx_agg_netmems_skb(struct bnge_net *bn,
 static void bnge_sched_reset_rxr(struct bnge_net *bn,
 				 struct bnge_rx_ring_info *rxr)
 {
-	if (!rxr->bnapi->in_reset) {
-		rxr->bnapi->in_reset = true;
+	if (!rxr->bnq->in_reset) {
+		rxr->bnq->in_reset = true;
 
 		/* TODO: Initiate reset task */
 	}
@@ -278,16 +278,16 @@ static void bnge_sched_reset_txr(struct bnge_net *bn,
 				 struct bnge_tx_ring_info *txr,
 				 u16 curr)
 {
-	struct bnge_napi *bnapi = txr->bnapi;
+	struct bnge_nq_info *bnq = txr->bnq;
 
-	if (bnapi->tx_fault)
+	if (bnq->tx_fault)
 		return;
 
 	netdev_err(bn->netdev, "Invalid Tx completion (ring:%d tx_hw_cons:%u cons:%u prod:%u curr:%u)",
 		   txr->txq_index, txr->tx_hw_cons,
 		   txr->tx_cons, txr->tx_prod, curr);
 	WARN_ON_ONCE(1);
-	bnapi->tx_fault = 1;
+	bnq->tx_fault = 1;
 	/* TODO: Initiate reset task */
 }
 
@@ -365,7 +365,7 @@ static void bnge_tpa_start(struct bnge_net *bn, struct bnge_rx_ring_info *rxr,
 	agg_id = bnge_tpa_alloc_agg_idx(rxr, agg_id);
 	if (unlikely(agg_id == INVALID_HW_RING_ID)) {
 		netdev_warn(bn->netdev, "Unable to allocate agg ID for ring %d, agg 0x%lx\n",
-			    rxr->bnapi->index, TPA_START_AGG_ID(tpa_start));
+			    rxr->bnq->index, TPA_START_AGG_ID(tpa_start));
 		bnge_sched_reset_rxr(bn, rxr);
 		return;
 	}
@@ -450,7 +450,7 @@ static void bnge_tpa_agg(struct bnge_net *bn, struct bnge_rx_ring_info *rxr,
 	if (unlikely(tpa_info->agg_count >= MAX_SKB_FRAGS)) {
 		netdev_warn(bn->netdev,
 			    "TPA completion count %d exceeds limit for ring %d\n",
-			    tpa_info->agg_count, rxr->bnapi->index);
+			    tpa_info->agg_count, rxr->bnq->index);
 
 		bnge_sched_reset_rxr(bn, rxr);
 		return;
@@ -462,7 +462,7 @@ static void bnge_tpa_agg(struct bnge_net *bn, struct bnge_rx_ring_info *rxr,
 void bnge_reuse_rx_data(struct bnge_rx_ring_info *rxr, u16 cons, void *data)
 {
 	struct bnge_sw_rx_bd *cons_rx_buf, *prod_rx_buf;
-	struct bnge_net *bn = rxr->bnapi->bn;
+	struct bnge_net *bn = rxr->bnq->bn;
 	struct rx_bd *cons_bd, *prod_bd;
 	u16 prod = rxr->rx_prod;
 
@@ -480,22 +480,22 @@ void bnge_reuse_rx_data(struct bnge_rx_ring_info *rxr, u16 cons, void *data)
 	prod_bd->rx_bd_haddr = cons_bd->rx_bd_haddr;
 }
 
-static void bnge_deliver_skb(struct bnge_net *bn, struct bnge_napi *bnapi,
+static void bnge_deliver_skb(struct bnge_net *bn, struct bnge_nq_info *bnq,
 			     struct sk_buff *skb)
 {
 	skb_mark_for_recycle(skb);
-	skb_record_rx_queue(skb, bnapi->index);
-	napi_gro_receive(&bnapi->napi, skb);
+	skb_record_rx_queue(skb, bnq->index);
+	napi_gro_receive(&bnq->napi, skb);
 }
 
-static struct sk_buff *bnge_copy_skb(struct bnge_napi *bnapi, u8 *data,
+static struct sk_buff *bnge_copy_skb(struct bnge_nq_info *bnq, u8 *data,
 				     unsigned int len, dma_addr_t mapping)
 {
-	struct bnge_net *bn = bnapi->bn;
+	struct bnge_net *bn = bnq->bn;
 	struct bnge_dev *bd = bn->bd;
 	struct sk_buff *skb;
 
-	skb = napi_alloc_skb(&bnapi->napi, len);
+	skb = napi_alloc_skb(&bnq->napi, len);
 	if (!skb)
 		return NULL;
 
@@ -597,7 +597,7 @@ static struct sk_buff *bnge_tpa_end(struct bnge_net *bn,
 				    struct rx_tpa_end_cmp_ext *tpa_end1,
 				    u8 *event)
 {
-	struct bnge_napi *bnapi = cpr->bnapi;
+	struct bnge_nq_info *bnq = cpr->bnq;
 	struct net_device *dev = bn->netdev;
 	struct bnge_tpa_info *tpa_info;
 	struct bnge_rx_ring_info *rxr;
@@ -608,7 +608,7 @@ static struct sk_buff *bnge_tpa_end(struct bnge_net *bn,
 	unsigned int len;
 	void *data;
 
-	if (unlikely(bnapi->in_reset)) {
+	if (unlikely(bnq->in_reset)) {
 		int rc = bnge_discard_rx(bn, cpr, raw_cons, tpa_end);
 
 		if (rc < 0)
@@ -616,7 +616,7 @@ static struct sk_buff *bnge_tpa_end(struct bnge_net *bn,
 		return NULL;
 	}
 
-	rxr = bnapi->rx_ring;
+	rxr = bnq->rx_ring;
 	agg_id = TPA_END_AGG_ID(tpa_end);
 	agg_id = bnge_lookup_agg_idx(rxr, agg_id);
 	agg_bufs = TPA_END_AGG_BUFS(tpa_end1);
@@ -645,7 +645,7 @@ static struct sk_buff *bnge_tpa_end(struct bnge_net *bn,
 	}
 
 	if (len <= bn->rx_copybreak) {
-		skb = bnge_copy_skb(bnapi, data_ptr, len, mapping);
+		skb = bnge_copy_skb(bnq, data_ptr, len, mapping);
 		if (!skb) {
 			bnge_abort_tpa(cpr, idx, agg_bufs);
 			return NULL;
@@ -821,7 +821,7 @@ static struct sk_buff *bnge_rx_skb(struct bnge_net *bn,
 static int bnge_rx_pkt(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 		       u32 *raw_cons, u8 *event)
 {
-	struct bnge_napi *bnapi = cpr->bnapi;
+	struct bnge_nq_info *bnq = cpr->bnq;
 	struct net_device *dev = bn->netdev;
 	struct bnge_rx_ring_info *rxr;
 	u32 tmp_raw_cons, flags, misc;
@@ -837,7 +837,7 @@ static int bnge_rx_pkt(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 	void *data;
 	int rc = 0;
 
-	rxr = bnapi->rx_ring;
+	rxr = bnq->rx_ring;
 
 	tmp_raw_cons = *raw_cons;
 	cp_cons = RING_CMP(bn, tmp_raw_cons);
@@ -883,7 +883,7 @@ static int bnge_rx_pkt(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 
 		rc = -ENOMEM;
 		if (likely(skb)) {
-			bnge_deliver_skb(bn, bnapi, skb);
+			bnge_deliver_skb(bn, bnq, skb);
 			rc = 1;
 		}
 		*event |= BNGE_RX_EVENT;
@@ -935,7 +935,7 @@ static int bnge_rx_pkt(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 	dma_addr = rx_buf->mapping;
 
 	if (len <= bn->rx_copybreak) {
-		skb = bnge_copy_skb(bnapi, data_ptr, len, dma_addr);
+		skb = bnge_copy_skb(bnq, data_ptr, len, dma_addr);
 		bnge_reuse_rx_data(rxr, cons, data);
 	} else {
 		skb = bnge_rx_skb(bn, rxr, cons, data, data_ptr, dma_addr, len);
@@ -988,7 +988,7 @@ static int bnge_rx_pkt(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 		}
 	}
 
-	bnge_deliver_skb(bn, bnapi, skb);
+	bnge_deliver_skb(bn, bnq, skb);
 	rc = 1;
 
 next_rx:
@@ -1110,36 +1110,36 @@ static void __bnge_tx_int(struct bnge_net *bn, struct bnge_tx_ring_info *txr,
 				    BNGE_DEV_STATE_CLOSING));
 }
 
-static void bnge_tx_int(struct bnge_net *bn, struct bnge_napi *bnapi,
+static void bnge_tx_int(struct bnge_net *bn, struct bnge_nq_info *bnq,
 			int budget)
 {
 	struct bnge_tx_ring_info *txr;
 	int i;
 
-	bnge_for_each_napi_tx(i, bnapi, txr) {
+	bnge_for_each_nq_tx(i, bnq, txr) {
 		if (txr->tx_hw_cons != SW_TX_RING(bn, txr->tx_cons))
 			__bnge_tx_int(bn, txr, budget);
 	}
 
-	bnapi->events &= ~BNGE_TX_CMP_EVENT;
+	bnq->events &= ~BNGE_TX_CMP_EVENT;
 }
 
-static void __bnge_poll_work_done(struct bnge_net *bn, struct bnge_napi *bnapi,
+static void __bnge_poll_work_done(struct bnge_net *bn, struct bnge_nq_info *bnq,
 				  int budget)
 {
-	struct bnge_rx_ring_info *rxr = bnapi->rx_ring;
+	struct bnge_rx_ring_info *rxr = bnq->rx_ring;
 
-	if ((bnapi->events & BNGE_TX_CMP_EVENT) && !bnapi->tx_fault)
-		bnge_tx_int(bn, bnapi, budget);
+	if ((bnq->events & BNGE_TX_CMP_EVENT) && !bnq->tx_fault)
+		bnge_tx_int(bn, bnq, budget);
 
-	if ((bnapi->events & BNGE_RX_EVENT)) {
+	if ((bnq->events & BNGE_RX_EVENT)) {
 		bnge_db_write(bn->bd, &rxr->rx_db, rxr->rx_prod);
-		bnapi->events &= ~BNGE_RX_EVENT;
+		bnq->events &= ~BNGE_RX_EVENT;
 	}
 
-	if (bnapi->events & BNGE_AGG_EVENT) {
+	if (bnq->events & BNGE_AGG_EVENT) {
 		bnge_db_write(bn->bd, &rxr->rx_agg_db, rxr->rx_agg_prod);
-		bnapi->events &= ~BNGE_AGG_EVENT;
+		bnq->events &= ~BNGE_AGG_EVENT;
 	}
 }
 
@@ -1210,7 +1210,7 @@ static int bnge_hwrm_handler(struct bnge_net *bn, struct tx_cmp *txcmp)
 static int __bnge_poll_work(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 			    int budget)
 {
-	struct bnge_napi *bnapi = cpr->bnapi;
+	struct bnge_nq_info *bnq = cpr->bnq;
 	u32 raw_cons = cpr->cp_raw_cons;
 	struct tx_cmp *txcmp;
 	int rx_pkts = 0;
@@ -1240,7 +1240,7 @@ static int __bnge_poll_work(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 			struct bnge_tx_ring_info *txr;
 			u16 tx_freed;
 
-			txr = bnapi->tx_ring[TX_OPAQUE_RING(opaque)];
+			txr = bnq->tx_ring[TX_OPAQUE_RING(opaque)];
 			event |= BNGE_TX_CMP_EVENT;
 			if (cmp_type == CMP_TYPE_TX_L2_COAL_CMP)
 				txr->tx_hw_cons = TX_CMP_SQ_CONS_IDX(txcmp);
@@ -1288,14 +1288,14 @@ static int __bnge_poll_work(struct bnge_net *bn, struct bnge_cp_ring_info *cpr,
 	}
 
 	cpr->cp_raw_cons = raw_cons;
-	bnapi->events |= event;
+	bnq->events |= event;
 	return rx_pkts;
 }
 
-static void __bnge_poll_cqs_done(struct bnge_net *bn, struct bnge_napi *bnapi,
+static void __bnge_poll_cqs_done(struct bnge_net *bn, struct bnge_nq_info *bnq,
 				 u64 dbr_type, int budget)
 {
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	int i;
 
 	for (i = 0; i < nqr->cp_ring_count; i++) {
@@ -1317,13 +1317,13 @@ static void __bnge_poll_cqs_done(struct bnge_net *bn, struct bnge_napi *bnapi,
 			cpr->had_work_done = 0;
 		}
 	}
-	__bnge_poll_work_done(bn, bnapi, budget);
+	__bnge_poll_work_done(bn, bnq, budget);
 }
 
-static int __bnge_poll_cqs(struct bnge_net *bn, struct bnge_napi *bnapi,
+static int __bnge_poll_cqs(struct bnge_net *bn, struct bnge_nq_info *bnq,
 			   int budget)
 {
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	int i, work_done = 0;
 
 	for (i = 0; i < nqr->cp_ring_count; i++) {
@@ -1340,10 +1340,10 @@ static int __bnge_poll_cqs(struct bnge_net *bn, struct bnge_napi *bnapi,
 
 int bnge_napi_poll(struct napi_struct *napi, int budget)
 {
-	struct bnge_napi *bnapi = container_of(napi, struct bnge_napi, napi);
-	struct bnge_nq_ring_info *nqr = &bnapi->nq_ring;
+	struct bnge_nq_info *bnq = container_of(napi, struct bnge_nq_info, napi);
+	struct bnge_nq_ring_info *nqr = &bnq->nq_ring;
 	u32 raw_cons = nqr->nq_raw_cons;
-	struct bnge_net *bn = bnapi->bn;
+	struct bnge_net *bn = bnq->bn;
 	struct bnge_dev *bd = bn->bd;
 	struct nqe_cn *nqcmp;
 	int work_done = 0;
@@ -1351,7 +1351,7 @@ int bnge_napi_poll(struct napi_struct *napi, int budget)
 
 	if (nqr->has_more_work) {
 		nqr->has_more_work = 0;
-		work_done = __bnge_poll_cqs(bn, bnapi, budget);
+		work_done = __bnge_poll_cqs(bn, bnq, budget);
 	}
 
 	while (1) {
@@ -1364,7 +1364,7 @@ int bnge_napi_poll(struct napi_struct *napi, int budget)
 			if (nqr->has_more_work)
 				break;
 
-			__bnge_poll_cqs_done(bn, bnapi, DBR_TYPE_CQ_ARMALL,
+			__bnge_poll_cqs_done(bn, bnq, DBR_TYPE_CQ_ARMALL,
 					     budget);
 			nqr->nq_raw_cons = raw_cons;
 			if (napi_complete_done(napi, work_done))
@@ -1402,7 +1402,7 @@ int bnge_napi_poll(struct napi_struct *napi, int budget)
 		raw_cons = NEXT_RAW_CMP(raw_cons);
 	}
 
-	__bnge_poll_cqs_done(bn, bnapi, DBR_TYPE_CQ, budget);
+	__bnge_poll_cqs_done(bn, bnq, DBR_TYPE_CQ, budget);
 	if (raw_cons != nqr->nq_raw_cons) {
 		nqr->nq_raw_cons = raw_cons;
 		BNGE_DB_NQ(bd, &nqr->nq_db, raw_cons);
diff --git a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
index 3db6809499ba..a99063bad8d8 100644
--- a/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
+++ b/drivers/net/ethernet/broadcom/bnge/bnge_txrx.h
@@ -42,7 +42,7 @@ static inline void bnge_db_write_relaxed(struct bnge_net *bn,
 #define TX_OPAQUE_RING_SHIFT	24
 
 #define SET_TX_OPAQUE(bn, txr, idx, bds)				\
-	(((txr)->tx_napi_idx << TX_OPAQUE_RING_SHIFT) |			\
+	(((txr)->tx_nq_idx << TX_OPAQUE_RING_SHIFT) |			\
 	 ((bds) << TX_OPAQUE_BDS_SHIFT) | ((idx) & (bn)->tx_ring_mask))
 
 #define TX_OPAQUE_IDX(opq)	((opq) & TX_OPAQUE_IDX_MASK)
-- 
2.52.0

