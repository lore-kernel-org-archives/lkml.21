Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229136;
	b=F+/2oR6IWnhovqFNglSEhcawedp7mnOvc4DqlkJbjygtbRzTqtYvfDeBFYCgwE/aSKPG
	 W/znD5Uk5AjGc61Aq5HhgwePsmZ++MEzU58SfmaBq8m9+gRCUofZdv8wcljbuS21c4JO9
	 1IM6h42Pt9NQ+PqG9qyh/InXkPzIMVOD9jucbJPB0s15zaiRMxaP84aUXrmkBm4CE/0m2
	 HfX9VmxV6NTqorG7XQIrg4VQ3eM3rx2jin6ldDmJEkkOlUIM4XqWVzfmfIFf3c5zO9czr
	 /kQfkNp5obcMCWlmvn6ivi1Q5v3JphxrfCMLmginIM1LP1NBcvVnRh0G9C8vshq4g8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=jcYVArLM9RB8lVnjujPtHgB9G6yls2dMN/5YBXoi++A=;
	b=CkPZnpfAoy5oexgXQiGeSFkbJgha/zBBktbPGocwgqWyoa24wHYKA3dxaLil2T/Ea633
	 I4KU3DxKgSQyC02CjGiA+c6thCgbIpKvnAxmNl/dyxm1857sdxNAC1r6bBEfRo5TUXat7
	 VMiSQgiM2eUVpNw6fTSTxtsGhCpKKK9LEl7kpQRZi5qbv4acS44cO2TtoRBOgpAw60+sG
	 AhFPkj3CcWLcxtRf9o0RkYMcE/5m8cEyLh6vYj8oXH9To0HHtJ3OqNGsVSSjYz1u/qmZi
	 rZzAO6B5HTl4hUrMvUqdkPi9UgfP8IoBjyuWMQJD92+dExotC1CqcMMi8ZlJssoQzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=j+w7mJ44;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60D8606A327;
	Mon, 14 Dec 2026 06:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=j+w7mJ44
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3djSB2031246;
	Sun, 13 Dec 2026 22:18:23 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=j
	cYVArLM9RB8lVnjujPtHgB9G6yls2dMN/5YBXoi++A=; b=j+w7mJ44D0xA7RfT8
	CvRA9HGGBUiRxO+ORM6y92KMS1ZoORZRVHKjyYDjaq1cgei5N3GfviWvaQBfljQF
	kT433HgCLVXyg5TT4GsH5/EL/4nxxmoSC2mnlHP3tDWOvYvHethmywb4r6fSxeNX
	9Q/fgkbVbfwmA1KSMC4FsBdHsIlSvX24JngR93f8LZxCscmVklMDeDyO68SgtgAQ
	DdcUl09aC0HlW8NEf6zZKCyiKdyaDQdscYuSu8s/uZboR5SjZR5DyrKrI5oUaRtf
	f51q1DSLPeJ+WFRf2uxxpwiyin6klb1GFbwVQrmUPmThAanEcEoX1FrlLuoXSzaF
	MtkaA==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jh6nmbycr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:18:23 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 22:18:21 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 22:18:21 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id B9D233F7055;
	Sun, 13 Dec 2026 22:18:16 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Nitin Shetty J <nshettyj@marvell.com>,
        Sunil Goutham
	<sgoutham@marvell.com>,
        Geetha sowjanya <gakula@marvell.com>,
        "Ratheesh
 Kannoth" <rkannoth@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan <bbhushan2@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        "Alexei
 Starovoitov" <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        "Jesper Dangaard Brouer" <hawk@kernel.org>,
        John Fastabend
	<john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net-next 2/2] octeontx2-pf: handle XDP prog attach and XSK pool enable/disable in any order
Date: Tue, 15 Dec 2026 05:46:49 +0530
Message-ID: <20261215001650.323570-3-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215001650.323570-1-nshettyj@marvell.com>
References: <20261215001650.323570-1-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXzdZtbOZG7rZ/
 20BadrXyr5tkYlHSjoaucn0JuX4SpUKRPK10ZFaDYoqFFEc9zkabOR0Mw7zDtwy5ZCcroYfMQdA
 G5f7fUTkhEzKomCFvN8V46TanHgPz3k=
X-Authority-Analysis: v=2.4 cv=IfcSymqa c=1 sm=1 tr=0 ts=6b1f8a2f cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=tpdBDx1RVIwKulNnAv8A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX1nKe0CP4YgTm
 Qs9d7iR7WRAxYI1oJ6/aLPF8A5pKoEjD/QtR8gnpJ1dpNaroWxXdALxSNUDIog1WRCcqrw4Polq
 /GNfLDbhCMj5sfKiqoEq0SmEhM03rUaZYH0abPwSR+cwQY4WrIq/u5hpgSkYY/6Fksx5kKQtdb3
 WPT4i/XwkL4x6lbDhZzUC3zKGA9BV6yeUrRamTW/0usnHK9/XFfQCiAbX2IMWk2zBQAOdN+5ZmN
 NtZzzWRB04pedjtV8hQIVGyKhWtE826b6NZCx2IZZsYEkV1BY4PcW3URc9Vjfa9X4ftghIxpxHv
 p5TtafDdPVmc6ymLDTN1COsHKnApGBlkFG/bcElr2MfTJKoene+y41N6NPbgMP48a7uELK1bEYS
 5tnIvwzH1X98uM0CsY67KEzyT/4aQvj66/VD/ixm7/vqxIGZ++SP9lmzW4QXyRQ1T6BUNKEuZRs
 9LcKoR+Sub44r988Mdg==
X-Proofpoint-GUID: sR1RRV-r9JEIHLaIm1Wd0VHuy_JO3D0P
X-Proofpoint-ORIG-GUID: sR1RRV-r9JEIHLaIm1Wd0VHuy_JO3D0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

Add support for attaching an XDP program and enabling or disabling an
AF_XDP pool in any order. A queue runs in zero-copy mode only when an
AF_XDP pool is bound to it and an XDP program is loaded.

When the interface is up and a program is loaded, stop and reopen the
interface on pool enable and disable. This sets up the pools, auras, RQs
and XDP send queues again for the new pool type. Since the whole
interface is restarted, carrier drops and traffic stops on all queues
for a short time. Otherwise only update the zero-copy state and the DMA
mapping.

The fill ring may be populated after the bind, so if not enough buffers
are available while setting up the RQ, post what is available and let
NAPI refill the rest instead of failing the open. Since NAPI only runs
on an interrupt, kick it at the end of otx2_open() for the zero-copy
queues that still need buffers.

While a pool is bound but no XDP program is loaded, zero-copy is not
active on the queue. Return -EINVAL from ndo_xsk_wakeup() in that state
instead of kicking NAPI, which cannot make progress without an XDP send
queue.

Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 .../marvell/octeontx2/nic/otx2_common.c       |  16 +-
 .../marvell/octeontx2/nic/otx2_common.h       |   2 +-
 .../marvell/octeontx2/nic/otx2_ethtool.c      |   2 +-
 .../ethernet/marvell/octeontx2/nic/otx2_pf.c  |  14 +-
 .../ethernet/marvell/octeontx2/nic/otx2_xsk.c | 138 +++++-------------
 5 files changed, 64 insertions(+), 108 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index 4286fe275b57..3e928f70a11c 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -1631,6 +1631,7 @@ int otx2_rq_aura_pool_init(struct otx2_nic *pfvf)
 	struct otx2_pool *pool;
 	int err, ptr, num_ptrs;
 	dma_addr_t bufptr;
+	u32 refill;
 
 	num_ptrs = pfvf->qset.rqe_cnt;
 
@@ -1663,11 +1664,16 @@ int otx2_rq_aura_pool_init(struct otx2_nic *pfvf)
 		for (ptr = 0; ptr < num_ptrs; ptr++) {
 			err = otx2_alloc_rbuf(pfvf, pool, &bufptr, pool_id, ptr);
 			if (err) {
-				if (pool->xsk_pool) {
-					while (ptr)
-						xsk_buff_free(pool->xdp[--ptr]);
-				}
-				return -ENOMEM;
+				if (!pool->xsk_pool)
+					return -ENOMEM;
+
+				refill = min_t(u32, num_ptrs - ptr, U16_MAX);
+				if (refill < num_ptrs - ptr)
+					netdev_warn(pfvf->netdev,
+						    "RQ %d: %d buffers missing, refilling at most %u\n",
+						    pool_id, num_ptrs - ptr, refill);
+				pfvf->qset.cq[pool_id].pool_ptrs = refill;
+				break;
 			}
 
 			pfvf->hw_ops->aura_freeptr(pfvf, pool_id,
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
index 2a7add07d7e2..01dce0a52e11 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
@@ -595,7 +595,7 @@ struct otx2_nic {
 
 static inline bool otx2_xsk_zc_active(struct otx2_nic *pfvf, u32 qidx)
 {
-	return pfvf->af_xdp_zc_qidx &&
+	return pfvf->xdp_prog && pfvf->af_xdp_zc_qidx &&
 	       test_bit(qidx, pfvf->af_xdp_zc_qidx);
 }
 
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
index 71295c6ab1bc..be0a1878168a 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
@@ -938,7 +938,7 @@ static int otx2_get_rxfh(struct net_device *dev,
 	}
 
 	for (idx = 0; idx < rss->rss_size; idx++) {
-		/* Ignore if the rx queue is AF_XDP zero copy enabled */
+		/* Ignore if AF_XDP zero copy is active on the queue */
 		if (otx2_xsk_zc_active(pfvf, rss->ind_tbl[idx]))
 			continue;
 		indir[idx] = rss->ind_tbl[idx];
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
index cb602a4adcfb..43899d628a06 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c
@@ -2178,6 +2178,11 @@ int otx2_open(struct net_device *netdev)
 
 	otx2_do_set_rx_mode(pf);
 
+	for (qidx = 0; qidx < pf->hw.rx_queues; qidx++) {
+		if (otx2_xsk_zc_active(pf, qidx) && qset->cq[qidx].pool_ptrs)
+			otx2_xsk_wakeup(netdev, qidx, XDP_WAKEUP_RX);
+	}
+
 	return 0;
 
 err_disable_rxtx:
@@ -2921,6 +2926,7 @@ static int otx2_xdp_setup(struct otx2_nic *pf, struct bpf_prog *prog)
 	struct net_device *dev = pf->netdev;
 	bool if_up = netif_running(pf->netdev);
 	struct bpf_prog *old_prog;
+	int err;
 
 	if (prog && dev->mtu > MAX_XDP_MTU) {
 		netdev_warn(dev, "Jumbo frames not yet supported with XDP\n");
@@ -2949,8 +2955,12 @@ static int otx2_xdp_setup(struct otx2_nic *pf, struct bpf_prog *prog)
 		xdp_features_clear_redirect_target(dev);
 	}
 
-	if (if_up)
-		otx2_open(pf->netdev);
+	if (if_up) {
+		err = otx2_open(pf->netdev);
+		if (err)
+			netdev_err(dev, "Failed to reopen interface after XDP program change: %d, interface is down\n",
+				   err);
+	}
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
index ba1048052322..04e7f4a20aad 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
@@ -33,89 +33,6 @@ int otx2_xsk_pool_alloc_buf(struct otx2_nic *pfvf, struct otx2_pool *pool,
 	return 0;
 }
 
-static int otx2_xsk_ctx_disable(struct otx2_nic *pfvf, u16 qidx, int aura_id)
-{
-	struct nix_cn10k_aq_enq_req *cn10k_rq_aq;
-	struct npa_aq_enq_req *aura_aq;
-	struct npa_aq_enq_req *pool_aq;
-	struct nix_aq_enq_req *rq_aq;
-
-	if (test_bit(CN10K_LMTST, &pfvf->hw.cap_flag)) {
-		cn10k_rq_aq = otx2_mbox_alloc_msg_nix_cn10k_aq_enq(&pfvf->mbox);
-		if (!cn10k_rq_aq)
-			return -ENOMEM;
-		cn10k_rq_aq->qidx = qidx;
-		cn10k_rq_aq->rq.ena = 0;
-		cn10k_rq_aq->rq_mask.ena = 1;
-		cn10k_rq_aq->ctype = NIX_AQ_CTYPE_RQ;
-		cn10k_rq_aq->op = NIX_AQ_INSTOP_WRITE;
-	} else {
-		rq_aq = otx2_mbox_alloc_msg_nix_aq_enq(&pfvf->mbox);
-		if (!rq_aq)
-			return -ENOMEM;
-		rq_aq->qidx = qidx;
-		rq_aq->sq.ena = 0;
-		rq_aq->sq_mask.ena = 1;
-		rq_aq->ctype = NIX_AQ_CTYPE_RQ;
-		rq_aq->op = NIX_AQ_INSTOP_WRITE;
-	}
-
-	aura_aq = otx2_mbox_alloc_msg_npa_aq_enq(&pfvf->mbox);
-	if (!aura_aq)
-		goto fail;
-
-	aura_aq->aura_id = aura_id;
-	aura_aq->aura.ena = 0;
-	aura_aq->aura_mask.ena = 1;
-	aura_aq->ctype = NPA_AQ_CTYPE_AURA;
-	aura_aq->op = NPA_AQ_INSTOP_WRITE;
-
-	pool_aq = otx2_mbox_alloc_msg_npa_aq_enq(&pfvf->mbox);
-	if (!pool_aq)
-		goto fail;
-
-	pool_aq->aura_id = aura_id;
-	pool_aq->pool.ena = 0;
-	pool_aq->pool_mask.ena = 1;
-
-	pool_aq->ctype = NPA_AQ_CTYPE_POOL;
-	pool_aq->op = NPA_AQ_INSTOP_WRITE;
-
-	return otx2_sync_mbox_msg(&pfvf->mbox);
-
-fail:
-	otx2_mbox_reset(&pfvf->mbox.mbox, 0);
-	return -ENOMEM;
-}
-
-static void otx2_clean_up_rq(struct otx2_nic *pfvf, int qidx)
-{
-	struct otx2_qset *qset = &pfvf->qset;
-	struct otx2_cq_queue *cq;
-	struct otx2_pool *pool;
-	u64 iova;
-
-	/* If the DOWN flag is set SQs are already freed */
-	if (pfvf->flags & OTX2_FLAG_INTF_DOWN)
-		return;
-
-	cq = &qset->cq[qidx];
-	if (cq)
-		otx2_cleanup_rx_cqes(pfvf, cq, qidx);
-
-	pool = &pfvf->qset.pool[qidx];
-	iova = otx2_aura_allocptr(pfvf, qidx);
-	while (iova) {
-		iova -= OTX2_HEAD_ROOM;
-		otx2_free_bufs(pfvf, pool, iova, pfvf->rbsize);
-		iova = otx2_aura_allocptr(pfvf, qidx);
-	}
-
-	mutex_lock(&pfvf->mbox.lock);
-	otx2_xsk_ctx_disable(pfvf, qidx, qidx);
-	mutex_unlock(&pfvf->mbox.lock);
-}
-
 int otx2_xsk_pool_enable(struct otx2_nic *pf, struct xsk_buff_pool *pool, u16 qidx)
 {
 	u16 rx_queues = pf->hw.rx_queues;
@@ -130,30 +47,50 @@ int otx2_xsk_pool_enable(struct otx2_nic *pf, struct xsk_buff_pool *pool, u16 qi
 		return err;
 
 	set_bit(qidx, pf->af_xdp_zc_qidx);
-	otx2_clean_up_rq(pf, qidx);
-	/* Reconfigure RSS table as 'qidx' cannot be part of RSS now */
-	otx2_set_rss_table(pf, DEFAULT_RSS_CONTEXT_GROUP, NULL);
-	/* Kick start the NAPI context so that receiving will start */
-	return otx2_xsk_wakeup(pf->netdev, qidx, XDP_WAKEUP_RX);
+
+	if (!(pf->flags & OTX2_FLAG_INTF_DOWN) && pf->xdp_prog) {
+		otx2_stop(pf->netdev);
+		err = otx2_open(pf->netdev);
+		if (err) {
+			netdev_err(pf->netdev,
+				   "Failed to reopen interface after binding XSK pool on queue %u: %d, interface is down\n",
+				   qidx, err);
+			clear_bit(qidx, pf->af_xdp_zc_qidx);
+			xsk_pool_dma_unmap(pool, DMA_ATTR_SKIP_CPU_SYNC |
+					   DMA_ATTR_WEAK_ORDERING);
+			return err;
+		}
+	}
+
+	return 0;
 }
 
 int otx2_xsk_pool_disable(struct otx2_nic *pf, u16 qidx)
 {
-	struct net_device *netdev = pf->netdev;
-	struct xsk_buff_pool *pool;
-	struct otx2_snd_queue *sq;
+	struct xsk_buff_pool *xsk_pool;
+	int err;
 
-	pool = xsk_get_pool_from_qid(netdev, qidx);
-	if (!pool)
+	xsk_pool = xsk_get_pool_from_qid(pf->netdev, qidx);
+	if (!xsk_pool)
 		return -EINVAL;
 
-	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
-	sq->xsk_pool = NULL;
-	otx2_clean_up_rq(pf, qidx);
+	if ((pf->flags & OTX2_FLAG_INTF_DOWN) || !pf->xdp_prog) {
+		clear_bit(qidx, pf->af_xdp_zc_qidx);
+		xsk_pool_dma_unmap(xsk_pool,
+				   DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING);
+		return 0;
+	}
+
+	otx2_stop(pf->netdev);
 	clear_bit(qidx, pf->af_xdp_zc_qidx);
-	xsk_pool_dma_unmap(pool, DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING);
-	/* Reconfigure RSS table as 'qidx' now need to be part of RSS now */
-	otx2_set_rss_table(pf, DEFAULT_RSS_CONTEXT_GROUP, NULL);
+	xsk_pool_dma_unmap(xsk_pool,
+			   DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING);
+
+	err = otx2_open(pf->netdev);
+	if (err)
+		netdev_err(pf->netdev,
+			   "Failed to reopen interface after unbinding XSK pool on queue %u: %d, interface is down\n",
+			   qidx, err);
 
 	return 0;
 }
@@ -178,6 +115,9 @@ int otx2_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 	if (queue_id >= pf->hw.rx_queues || queue_id >= pf->hw.tx_queues)
 		return -EINVAL;
 
+	if (!otx2_xsk_zc_active(pf, queue_id))
+		return -EINVAL;
+
 	cq_poll = &qset->napi[queue_id];
 	if (!cq_poll)
 		return -EINVAL;
-- 
2.53.0

