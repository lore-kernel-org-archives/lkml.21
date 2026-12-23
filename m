Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035438;
	b=siYn1agtdG8c5zNRnVoXMGltvEFQpozyZ2fUARb2Rg245O0PvjxfR2OlxtBOslpnzHZH
	 hEXQlPVDDPY3O/SaOKN3R81wf6FYjqJUGEA8IkVWe7w1k9WuAcZPwC9ruJZVF1d2pEVy4
	 wXZkwfMNiQexoF1Xbk5rN/7bqUbnc4S6DePgN/X5dIS9fV2PnyD108gRLZSj/z0baxfYf
	 nHSlMol1Q5R9UNP3ndhtRGSDm9aNUmqVnpien/VJFyOTyEzo0HrwipQRMaaS5gcw7g12T
	 mX3iEQOPMPZe7sfWlyAkr0x+T2H2RdvRdjMSXhPN8YRI6enioSDp2ocP9bjc5gP9OdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=xv/+NwIdT9OI/nM2apNgP/gCQqSllgXxvRHxo6t+iFY=;
	b=LLfXyw3roH39mgkJqU/WjgNJAIFNgsSentLRUd01IwbX4VskIQFbb1De5Cm+XMIjvaz9
	 sMs9DLuBtbpbIexLnNxF3IpSaTugT9rF5ujqVYHj/0c8GXcPKdQnql7vfjZCOinHSmDip
	 BBVDrWb83+LFs2lFepemY9L7ycZUhuigLkh2FHoZGy/p6AhxeTa1q9mfG8AtP/lH4NWSC
	 mFNNAgndQH1Zj60uJAbLwXdcgxu4CCylsw2bmTL5tbESi41UYMEl8z5ajPzBbvd2zd6Xa
	 phhcoY98dnvprdrTUzEgfn9nL7by+qjtntpS3w5CdJ55y33sOQlDpYAaY/8SixeCA8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=KjPaWGSd;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F570606A33A;
	Wed, 23 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F570606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=KjPaWGSd
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCZFag1977841;
	Wed, 23 Dec 2026 06:17:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=x
	v/+NwIdT9OI/nM2apNgP/gCQqSllgXxvRHxo6t+iFY=; b=KjPaWGSd8eUlcQ6uY
	pLnRknWKRBXJZhRo6BBbCoxqME7vkI8q84SyJl0ZR8ncvCFN6uLOwSSUQ4a+mZka
	LdEP4VPmdL5uTIIiLEt8TprEb0eywfTc2y8cc0uM4S9htzaaF0DziXgEx9BSa6/a
	QXjpQJx2tY7eq2PUgYfRA2BFPmM/6z6oPLwylu/DJrzY0dBiedbmoj4go3OoTIwx
	zLYrG52LdRgBjYUnncRFW28qpJ0UuGdaxLKTbeOAKPy+0Rp08/ZHu91kezxbPa7Y
	Su1NOOtaL6c1q7KDJ3QrTzDENEDAYcFaIR2kuzthl6OohQa6CB+4XAY+SeHQCCAi
	UrI0w==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqnqkcwbh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:17:10 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 23 Dec 2026 06:17:10 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 23 Dec 2026 06:17:10 -0800
Received: from hyd11181.caveonetworks.com (unknown [10.29.36.134])
	by maili.marvell.com (Postfix) with ESMTP id EC5E33F7075;
	Wed, 23 Dec 2026 06:17:05 -0800 (PST)
From: Nishok A <na@marvell.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <bbhushan2@marvell.com>
CC: Subbaraya Sundeep <sbhatta@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Nishok A <na@marvell.com>
Subject: [net-next PATCH v7 4/4] octeontx2-pf: cn20k: Use unified Halo context
Date: Wed, 23 Dec 2026 19:46:01 +0530
Message-ID: <20261223141607.2146054-5-na@marvell.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223141607.2146054-1-na@marvell.com>
References: <20261223141607.2146054-1-na@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-GUID: 4JYUJYXUeH8_MdvKbwGwR7VW0KKWvaPY
X-Authority-Analysis: v=2.4 cv=A5v5rKWG c=1 sm=1 tr=0 ts=6b2bd7e6 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=hXvXmNwKgmQ0TVgLk48A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: 4JYUJYXUeH8_MdvKbwGwR7VW0KKWvaPY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX8YfkjzHjL7/K
 y6HAgsqdb5Y8j7ZL35vOpwiTALnhec6frHQqPVO7iSiD8ECKDvIIvS8wUbfkF6rnPvlLWWZr9Tw
 L47UUT30vG45F2popVv1PbjO8rWOpiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX3y+9QpmWZo45
 wv+Q31bvoS+vcFO1TQxjlAutiEs0cBKugURFXKLb8yDTsX0rcT+c5WU9DLyGWAjyUfu3ckX0x1i
 wEWN+BXneVb6vDJw51JBDQTrTCiDwyu8Yrv/ZD+e3D6Q/rObsIEn2Mm9sccPJWasO2XdR9d1pGG
 L/yuqaVOfbEltbP4Pj1aAe15hAqgaTwZ7hluBFtT3UVoDOG5/NQ9t/9zNMw4tbtSu50HOZwA53C
 RB/d9yu5HN8NZ71WJQ6ewk4m4bWRr7zfZkKbSQyKG558wHpAxMZ8ckBjoWcyYgRZG9ARVZXTDnw
 ZWHYt63PYOLueIvCRwQswj9XS0LQERAZ7lQ8DLeMZkyLYanyelh7hnTfA6L5zKDrnYyihx5YDNm
 rV+EIg0ruHTvXjcoG//YFPhmyEBj5VLn1Ic8WnxjYfnOp2vOq4Di+R/zurOWOz2j5a9smoOGvs4
 S0Y5o7qKJbRVHRQuJZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01

From: Subbaraya Sundeep <sbhatta@marvell.com>

Use unified Halo context present in CN20K hardware for
octeontx2 netdevs instead of aura and pool contexts.

Since a Halo has a single level and no aura level, the aura level
NIX reads for it is always 0 and the aura pass/drop check in the RQ
would drop every packet. Disable the aura check in the RQ context
(pass = drop = 0) and check the Halo level as the pool level instead.

Note that with this halo context in place RQ backpressure
is not being configured and the same will be supported
later.

Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Nishok A <na@marvell.com>
---
 .../ethernet/marvell/octeontx2/nic/cn20k.c    | 157 ++++++------------
 .../marvell/octeontx2/nic/otx2_common.c       |  12 ++
 .../marvell/octeontx2/nic/otx2_dcbnl.c        |   6 +
 .../ethernet/marvell/octeontx2/nic/otx2_pf.c  |   6 +
 .../ethernet/marvell/octeontx2/nic/otx2_xsk.c |  18 ++
 .../ethernet/marvell/octeontx2/nic/qos_sq.c   |  20 +++
 6 files changed, 117 insertions(+), 102 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/cn20k.c b/drivers/net/ethernet/marvell/octeontx2/nic/cn20k.c
index 6698e0ee3f15..fbfb09f3cb16 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/cn20k.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/cn20k.c
@@ -239,8 +239,6 @@ int cn20k_register_pfvf_mbox_intr(struct otx2_nic *pf, int numvfs)
 	return 0;
 }
 
-#define RQ_BP_LVL_AURA   (255 - ((85 * 256) / 100)) /* BP when 85% is full */
-
 static int cn20k_tc_get_entry_index(struct otx2_flow_config *flow_cfg,
 				    struct otx2_tc_flow *node)
 {
@@ -507,90 +505,14 @@ int cn20k_tc_alloc_entry(struct otx2_nic *nic,
 	return 0;
 }
 
-static int cn20k_aura_aq_init(struct otx2_nic *pfvf, int aura_id,
-			      int pool_id, int numptrs)
-{
-	struct npa_cn20k_aq_enq_req *aq;
-	struct otx2_pool *pool;
-	u8 bpid_idx;
-	int err;
-
-	pool = &pfvf->qset.pool[pool_id];
-
-	/* Allocate memory for HW to update Aura count.
-	 * Alloc one cache line, so that it fits all FC_STYPE modes.
-	 */
-	if (!pool->fc_addr) {
-		err = qmem_alloc(pfvf->dev, &pool->fc_addr, 1, OTX2_ALIGN);
-		if (err)
-			return err;
-	}
-
-	/* Initialize this aura's context via AF */
-	aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
-	if (!aq) {
-		/* Shared mbox memory buffer is full, flush it and retry */
-		err = otx2_sync_mbox_msg(&pfvf->mbox);
-		if (err)
-			return err;
-		aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
-		if (!aq)
-			return -ENOMEM;
-	}
-
-	aq->aura_id = aura_id;
-
-	/* Will be filled by AF with correct pool context address */
-	aq->aura.pool_addr = pool_id;
-	aq->aura.pool_caching = 1;
-	aq->aura.shift = ilog2(numptrs) - 8;
-	aq->aura.count = numptrs;
-	aq->aura.limit = numptrs;
-	aq->aura.avg_level = 255;
-	aq->aura.ena = 1;
-	aq->aura.fc_ena = 1;
-	aq->aura.fc_addr = pool->fc_addr->iova;
-	aq->aura.fc_hyst_bits = 0; /* Store count on all updates */
-
-	/* Enable backpressure for RQ aura */
-	if (aura_id < pfvf->hw.rqpool_cnt && !is_otx2_lbkvf(pfvf->pdev)) {
-		aq->aura.bp_ena = 0;
-		/* If NIX1 LF is attached then specify NIX1_RX.
-		 *
-		 * Below NPA_AURA_S[BP_ENA] is set according to the
-		 * NPA_BPINTF_E enumeration given as:
-		 * 0x0 + a*0x1 where 'a' is 0 for NIX0_RX and 1 for NIX1_RX so
-		 * NIX0_RX is 0x0 + 0*0x1 = 0
-		 * NIX1_RX is 0x0 + 1*0x1 = 1
-		 * But in HRM it is given that
-		 * "NPA_AURA_S[BP_ENA](w1[33:32]) - Enable aura backpressure to
-		 * NIX-RX based on [BP] level. One bit per NIX-RX; index
-		 * enumerated by NPA_BPINTF_E."
-		 */
-		if (pfvf->nix_blkaddr == BLKADDR_NIX1)
-			aq->aura.bp_ena = 1;
-
-		bpid_idx = otx2_get_bpid_idx(pfvf, aura_id);
-		aq->aura.bpid = pfvf->bpid[bpid_idx];
-
-		/* Set backpressure level for RQ's Aura */
-		aq->aura.bp = RQ_BP_LVL_AURA;
-	}
-
-	/* Fill AQ info */
-	aq->ctype = NPA_AQ_CTYPE_AURA;
-	aq->op = NPA_AQ_INSTOP_INIT;
-
-	return 0;
-}
-
-static int cn20k_pool_aq_init(struct otx2_nic *pfvf, u16 pool_id,
+static int cn20k_halo_aq_init(struct otx2_nic *pfvf, u16 pool_id,
 			      int stack_pages, int numptrs, int buf_size,
 			      int type)
 {
 	struct page_pool_params pp_params = { 0 };
 	struct npa_cn20k_aq_enq_req *aq;
 	struct otx2_pool *pool;
+	struct page_pool *pp;
 	int err, sz;
 
 	pool = &pfvf->qset.pool[pool_id];
@@ -600,38 +522,51 @@ static int cn20k_pool_aq_init(struct otx2_nic *pfvf, u16 pool_id,
 	if (err)
 		return err;
 
+	/* Allocate memory for HW to update Aura count.
+	 * Alloc one cache line, so that it fits all FC_STYPE modes.
+	 */
+	if (!pool->fc_addr) {
+		err = qmem_alloc(pfvf->dev, &pool->fc_addr, 1, OTX2_ALIGN);
+		if (err)
+			goto free_stack;
+	}
+
 	pool->rbsize = buf_size;
 
-	/* Initialize this pool's context via AF */
+	/* Initialize this Halo's context via AF */
 	aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
 	if (!aq) {
 		/* Shared mbox memory buffer is full, flush it and retry */
 		err = otx2_sync_mbox_msg(&pfvf->mbox);
-		if (err) {
-			qmem_free(pfvf->dev, pool->stack);
-			pool->stack = NULL;
-			return err;
-		}
+		if (err)
+			goto free_stack;
 		aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
 		if (!aq) {
-			qmem_free(pfvf->dev, pool->stack);
-			pool->stack = NULL;
-			return -ENOMEM;
+			err = -ENOMEM;
+			goto free_stack;
 		}
 	}
 
 	aq->aura_id = pool_id;
-	aq->pool.stack_base = pool->stack->iova;
-	aq->pool.stack_caching = 1;
-	aq->pool.ena = 1;
-	aq->pool.buf_size = buf_size / 128;
-	aq->pool.stack_max_pages = stack_pages;
-	aq->pool.shift = ilog2(numptrs) - 8;
-	aq->pool.ptr_start = 0;
-	aq->pool.ptr_end = ~0ULL;
+
+	aq->halo.stack_base = pool->stack->iova;
+	aq->halo.stack_caching = 1;
+	aq->halo.ena = 1;
+	aq->halo.buf_size = buf_size / 128;
+	aq->halo.stack_max_pages = stack_pages;
+	aq->halo.shift = ilog2(numptrs) - 8;
+	aq->halo.ptr_start = 0;
+	aq->halo.ptr_end = ~0ULL;
+
+	aq->halo.avg_level = 255;
+	aq->halo.fc_ena = 1;
+	aq->halo.fc_addr = pool->fc_addr->iova;
+	aq->halo.fc_hyst_bits = 0; /* Store count on all updates */
+
+	aq->halo.unified_ctx = 1;
 
 	/* Fill AQ info */
-	aq->ctype = NPA_AQ_CTYPE_POOL;
+	aq->ctype = NPA_AQ_CTYPE_HALO;
 	aq->op = NPA_AQ_INSTOP_INIT;
 
 	if (type != AURA_NIX_RQ) {
@@ -647,12 +582,30 @@ static int cn20k_pool_aq_init(struct otx2_nic *pfvf, u16 pool_id,
 	pp_params.dev = pfvf->dev;
 	pp_params.dma_dir = DMA_FROM_DEVICE;
 	pp_params.netdev = pfvf->netdev;
-	pool->page_pool = page_pool_create(&pp_params);
-	if (IS_ERR(pool->page_pool)) {
+
+	pp = page_pool_create(&pp_params);
+	if (IS_ERR(pp)) {
 		netdev_err(pfvf->netdev, "Creation of page pool failed\n");
-		return PTR_ERR(pool->page_pool);
+		pool->page_pool = NULL;
+		return PTR_ERR(pp);
 	}
 
+	pool->page_pool = pp;
+
+	return 0;
+
+free_stack:
+	qmem_free(pfvf->dev, pool->stack);
+	pool->stack = NULL;
+	return err;
+}
+
+/* There is no separate aura context on CN20K, the Halo set up by
+ * cn20k_halo_aq_init() is the unified aura and pool context.
+ */
+static int cn20k_aura_aq_init(struct otx2_nic *pfvf, int aura_id,
+			      int pool_id, int numptrs)
+{
 	return 0;
 }
 
@@ -699,7 +652,7 @@ static struct dev_hw_ops cn20k_hw_ops = {
 	.aura_freeptr = cn10k_aura_freeptr,
 	.refill_pool_ptrs = cn10k_refill_pool_ptrs,
 	.aura_aq_init = cn20k_aura_aq_init,
-	.pool_aq_init = cn20k_pool_aq_init,
+	.pool_aq_init = cn20k_halo_aq_init,
 };
 
 void cn20k_init(struct otx2_nic *pfvf)
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index 6bc42e7a3547..cf9a7b55e5d3 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -909,6 +909,18 @@ int otx2_rq_init(struct otx2_nic *pfvf, u16 qidx, u16 lpb_aura)
 	aq->rq.xqe_drop = RQ_DROP_LVL_CQ(pfvf->hw.rq_skid, qset->rqe_cnt);
 	aq->rq.lpb_aura_pass = RQ_PASS_LVL_AURA;
 	aq->rq.lpb_aura_drop = RQ_DROP_LVL_AURA;
+	/* On CN20K the LPBs come from a Halo, which has a single level and
+	 * no aura level: the aura level NIX reads for it is always 0, so the
+	 * aura pass/drop check always fails and RED drops every packet.
+	 * Disable the aura check (pass = drop = 0) and check the Halo's
+	 * level as the pool level instead.
+	 */
+	if (is_cn20k(pfvf->pdev)) {
+		aq->rq.lpb_pool_pass = RQ_PASS_LVL_AURA;
+		aq->rq.lpb_pool_drop = RQ_DROP_LVL_AURA;
+		aq->rq.lpb_aura_pass = 0;
+		aq->rq.lpb_aura_drop = 0;
+	}
 
 	/* Fill AQ info */
 	aq->qidx = qidx;
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_dcbnl.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_dcbnl.c
index e3d54009180d..8e683d0caeec 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_dcbnl.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_dcbnl.c
@@ -366,6 +366,12 @@ void otx2_update_bpid_in_rqctx(struct otx2_nic *pfvf, int vlan_prio, int qidx,
 
 	otx2_sync_mbox_msg(&pfvf->mbox);
 
+	/* RQs use a unified Halo context on CN20K, there is no Aura context
+	 * to update and the Aura layout must not be written to a Halo.
+	 */
+	if (is_cn20k(pfvf->pdev))
+		goto out;
+
 	npa_aq = otx2_mbox_alloc_msg_npa_aq_enq(&pfvf->mbox);
 	if (!npa_aq) {
 		err = -ENOMEM;
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index e1c0ebc6d2ed..fe24c4e891eb 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -1768,6 +1768,9 @@ int otx2_init_hw_resources(struct otx2_nic *pf)
 	otx2_free_aura_ptr(pf, AURA_NIX_RQ);
 	otx2_ctx_disable(mbox, NPA_AQ_CTYPE_POOL, true);
 	otx2_ctx_disable(mbox, NPA_AQ_CTYPE_AURA, true);
+	/* RQ/SQ pools use the unified Halo context on CN20K */
+	if (is_cn20k(pf->pdev))
+		otx2_ctx_disable(mbox, NPA_AQ_CTYPE_HALO, true);
 	otx2_aura_pool_free(pf);
 err_free_nix_lf:
 	mutex_lock(&mbox->lock);
@@ -1858,6 +1861,9 @@ void otx2_free_hw_resources(struct otx2_nic *pf)
 	/* Disable NPA Pool and Aura hw context */
 	otx2_ctx_disable(mbox, NPA_AQ_CTYPE_POOL, true);
 	otx2_ctx_disable(mbox, NPA_AQ_CTYPE_AURA, true);
+	/* RQ/SQ pools use the unified Halo context on CN20K */
+	if (is_cn20k(pf->pdev))
+		otx2_ctx_disable(mbox, NPA_AQ_CTYPE_HALO, true);
 	otx2_aura_pool_free(pf);
 
 	mutex_lock(&mbox->lock);
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
index 0e8a6a6486c4..7bf7af167523 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
@@ -36,6 +36,7 @@ int otx2_xsk_pool_alloc_buf(struct otx2_nic *pfvf, struct otx2_pool *pool,
 static int otx2_xsk_ctx_disable(struct otx2_nic *pfvf, u16 qidx, int aura_id)
 {
 	struct nix_cn10k_aq_enq_req *cn10k_rq_aq;
+	struct npa_cn20k_aq_enq_req *halo_aq;
 	struct npa_aq_enq_req *aura_aq;
 	struct npa_aq_enq_req *pool_aq;
 	struct nix_aq_enq_req *rq_aq;
@@ -60,6 +61,23 @@ static int otx2_xsk_ctx_disable(struct otx2_nic *pfvf, u16 qidx, int aura_id)
 		rq_aq->op = NIX_AQ_INSTOP_WRITE;
 	}
 
+	/* On CN20K the RQ's NPA context is a unified Halo, so disable it
+	 * with a Halo WRITE instead of aura and pool requests.
+	 */
+	if (is_cn20k(pfvf->pdev)) {
+		halo_aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
+		if (!halo_aq)
+			goto fail;
+
+		halo_aq->aura_id = aura_id;
+		halo_aq->halo.ena = 0;
+		halo_aq->halo_mask.ena = 1;
+		halo_aq->ctype = NPA_AQ_CTYPE_HALO;
+		halo_aq->op = NPA_AQ_INSTOP_WRITE;
+
+		return otx2_sync_mbox_msg(&pfvf->mbox);
+	}
+
 	aura_aq = otx2_mbox_alloc_msg_npa_aq_enq(&pfvf->mbox);
 	if (!aura_aq)
 		goto fail;
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/qos_sq.c b/drivers/net/ethernet/marvell/octeontx2/nic/qos_sq.c
index 683efce519af..c745ec4c2b5c 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/qos_sq.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/qos_sq.c
@@ -166,6 +166,7 @@ static void otx2_qos_sqb_flush(struct otx2_nic *pfvf, int qidx)
 static int otx2_qos_ctx_disable(struct otx2_nic *pfvf, u16 qidx, int aura_id)
 {
 	struct nix_cn10k_aq_enq_req *cn10k_sq_aq;
+	struct npa_cn20k_aq_enq_req *halo_aq;
 	struct npa_aq_enq_req *aura_aq;
 	struct npa_aq_enq_req *pool_aq;
 	struct nix_aq_enq_req *sq_aq;
@@ -190,6 +191,25 @@ static int otx2_qos_ctx_disable(struct otx2_nic *pfvf, u16 qidx, int aura_id)
 		sq_aq->op = NIX_AQ_INSTOP_WRITE;
 	}
 
+	/* On CN20K the SQ's NPA context is a unified Halo, so disable it
+	 * with a Halo WRITE instead of aura and pool requests.
+	 */
+	if (is_cn20k(pfvf->pdev)) {
+		halo_aq = otx2_mbox_alloc_msg_npa_cn20k_aq_enq(&pfvf->mbox);
+		if (!halo_aq) {
+			otx2_mbox_reset(&pfvf->mbox.mbox, 0);
+			return -ENOMEM;
+		}
+
+		halo_aq->aura_id = aura_id;
+		halo_aq->halo.ena = 0;
+		halo_aq->halo_mask.ena = 1;
+		halo_aq->ctype = NPA_AQ_CTYPE_HALO;
+		halo_aq->op = NPA_AQ_INSTOP_WRITE;
+
+		return otx2_sync_mbox_msg(&pfvf->mbox);
+	}
+
 	aura_aq = otx2_mbox_alloc_msg_npa_aq_enq(&pfvf->mbox);
 	if (!aura_aq) {
 		otx2_mbox_reset(&pfvf->mbox.mbox, 0);
-- 
2.43.0

