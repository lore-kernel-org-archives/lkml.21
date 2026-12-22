Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878434;
	b=tMTfnyw/qcZSHLbkzZqoVubVwBF39dAqGEUhtJ0J3wyt0RI5kr6NFa4dx7K0sxrjmlSc
	 CMVxQEr02FC41P0agi+elFe51ebyVdxgWLN+kIimBADmpxvFDqT3VRqXY9QlAfa7PcZ6v
	 K56umZYmDl+89ikRgDBUX6DekwT2qnl+JE98nsSGZYL4PoMpJaCjFiGmAN/78rVoMnch/
	 ZFCrZtO+Ep2TIvHMMrzZtb3pgZ+RW0QH72lXx7DcxgaV5tIoP2YDqWlvjYIXvVCXATb8c
	 QvKx4Q5z2ui7cYCeIdqu64no/m5LB+F1IPZRUQNORXBu4X2eMRIoeLYFXgUIFfzZK5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878434;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=HDvbsxxHKLK/OMmjxVRPa3dXtEojhxyZmumKYb6o0w4=;
	b=bmg6gCgGzp68m6XcWvp2zoM86ZdGM6P+qBklNqefsNiWCA7QLWbuOgL79HQaSj83hFIH
	 1Y1b6qxUNyG1sOxgBPdfiRsOzNHhIvprIPi5a2BRPOGojCSow52ebkBUHkHNZm+GrMH9J
	 78HEAhpxqif90HYjeg8C3CQWtxNhNMOWDOuAc0cbW1aWLOOVUYMe+GMfd15YpCv4ZV3u9
	 MPm3mlO8aX8xmQmmH5amFAN+v1n1AJTdRosUyPoMqSyN0HkRyvErLBA1w+MN1EEQcbAgB
	 yEG4S+Bnh2XcE3ZjAOrY4NTyJrqevbEOxpFjF/1qRnNMfRXA6wJ+Ioa4kIYaLhwIA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=fB218QwJ;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD8160726F0;
	Mon, 21 Dec 2026 18:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD8160726F0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=fB218QwJ
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLGEXNx1632340;
	Mon, 21 Dec 2026 10:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=H
	DvbsxxHKLK/OMmjxVRPa3dXtEojhxyZmumKYb6o0w4=; b=fB218QwJpHOug8SrT
	57uiXbF0TRF19KjTeQ57Yj5K+gUWe2HPEuC6Co01X8oGEgRclKeuNTZ+9qaRWtez
	QwhrH64yVso3zq9GLJk4fXIKowW0wnSFutLRD6QhtNcoqdSMIFbaZ2eZU/kA0Luz
	KQhIlRZEqljl2gRdLdC+NYN4H3zDcM1F74RfA7Itilz6V6nR00c/YL7UmsUKwzbF
	puAsCfepAhKG/H5XtWx1VE7j7Xjmxn0wkplZAERqxmdTTBEalzyNdj0yp7cjfnIW
	PXgwHHLptlI+ML2FRw17AZz1NYVIuqioFYW8og22WoHdfd8r+rcdOsk7wdpEZpLx
	nMAWQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jq0bsstwa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 10:39:59 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Mon, 21 Dec 2026 10:39:56 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Mon, 21 Dec 2026 10:39:56 -0800
Received: from nitinsj-apex-workbox (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 172335C68EC;
	Mon, 21 Dec 2026 10:39:49 -0800 (PST)
Date: Tue, 22 Dec 2026 18:08:38 +0530
From: Nitin Shetty J <nshettyj@marvell.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <sgoutham@marvell.com>, <gakula@marvell.com>, <rkannoth@marvell.com>,
        <sbhatta@marvell.com>, <bbhushan2@marvell.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <ast@kernel.org>,
        <daniel@iogearbox.net>, <hawk@kernel.org>, <john.fastabend@gmail.com>,
        <sdf@fomichev.me>, <sumang@marvell.com>
Subject: Re: [PATCH net 2/5] octeontx2-pf: fix teardown of pending XDP TX
 completions
Message-ID: <aypvTlJ3PrHcw2Ex@nitinsj-apex-workbox>
References: <20261214233809.55946-3-nshettyj@marvell.com>
 <179756151704.3147.6299953777922124834@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179756151704.3147.6299953777922124834@kernel.org>
X-Proofpoint-GUID: 2m9d5MDglayTpyzXPRbx7f5lPAO3R1-F
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfXwCxAXAeFwovX
 8MdhMkKsZMi5+PRcXwPQOnV7QJK13QJnwDHb7XEHF+L78uh20cHewuKj/TQfmb5yXhLrzOBdosE
 gVUYaPsBoa4Sn6iINjDej+uMC2cuwCQ=
X-Authority-Analysis: v=2.4 cv=crwOAF4i c=1 sm=1 tr=0 ts=6b29727f cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=9R54UkLUAAAA:8
 a=M5GUcnROAAAA:8 a=VwQbUJbxAAAA:8 a=ThUBRuGXOZMhevzEcUIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX9RG9uC32PUnn
 xVcTY/wJR3mZlXI48CmdchlROvLhqf+ACkRqt/fRxxewCjiDB7sFOD3MNiD7XLnmsX79eY67MgG
 dbM/ytUOFgwxBfFGMvOzTHJWOcMZYqgA+ZgXavajRCgnI5HeF5gH7203/ekNG9KBtMmifYuw//K
 XEU/PRghkM2+D94PDqGXt8RrPBq1yP2EJCy71yAvlYpWReaerS7aSvm4u4zwdQsJ5m8+4x1ACyS
 voiuhvTPmHYF8IL5sPyWrsCwADLsH06W21xDQNODAClGQLa5406JGTGGFnW42E48l5D/lZS33kr
 gLKwmuG2Krw6f8D5bhBNFrK9yMemnvacdeZi+WiT2UhkSX7/HK7qQCML5js8Mjw6QkGuEPXKDId
 4gtt+cmrB1rClTZn7tsNiT68duo69sLfASEYo6VH5Jq/2ha/AD6va7Zwqq0SsDSbu7xXr2Q99TS
 N2rIjHYzP91qOPQNdpQ==
X-Proofpoint-ORIG-GUID: 2m9d5MDglayTpyzXPRbx7f5lPAO3R1-F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01

On 2026-12-18 at 08:08:37, netdev-bot+sashiko@kernel.org (netdev-bot+sashiko@kernel.org) wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] This patch adds an xsk_tx_completed(sq->xsk_pool, xsk_frames)
>   call to otx2_cleanup_tx_cqes()…
> - [Medium] The patch fixes XDP send queue cleanup only for completions
>   that are already in the CQ when otx2_nix_cq_op_status() samples it.
> - [Low] The commit message misstates what the old code did and leaves out
>   the most serious secondary effects.
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch now
>   relies on it.
> 
> --
> 
> octeontx2-pf: fix teardown of pending XDP TX completions
> 
> This patch makes otx2_cleanup_tx_cqes() handle CQ_XDP completion queues
> with otx2_xdp_snd_pkt_handler(), the same per-completion handler that
> NAPI uses, instead of treating sg->skb as an sk_buff. AF_XDP completions
> are reported to the pool with xsk_tx_completed(). XDP_TX and
> XDP_REDIRECT frames are returned with xdp_return_frame().
> 
> > A completion still pending at stop time therefore frees an xdp_frame
> > with dev_kfree_skb_any(), and AF_XDP frames and the DMA mapping of
> > redirected frames are not released.
> 
> [Severity: Low]
> 
> Is the part about the DMA mapping accurate? otx2_xdp_sqe_add_sg() sets
> up a single segment for both XDP_TX and XDP_REDIRECT:
> 
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:otx2_xdp_sqe_add_sg() {
>     ...
> 	sq->sg[sq->head].num_segs = 1;
> 	sq->sg[sq->head].flags = flags;
> 	sq->sg[sq->head].skb = (u64)xdpf;
>     ...
> }
> 
> That means the old skb path in otx2_cleanup_tx_cqes() did call
> otx2_dma_unmap_skb_frags() on dma_addr[0], so redirected frames were
> unmapped. The direction came from xfrm_offload() run on an xdp_frame
> cast to an sk_buff.
> 
> The DMA problem in the old code looks like the reverse. For XDP_TX,
> dma_addr[0] is the IOVA of an RX buffer owned by the RX pool, and the
> old path unmapped it.
> 
> The old path also passed the bogus skb->len and packet count to
> netdev_tx_completed_queue() on a regular TX queue (qidx - xdp_queues)
> that never queued those bytes. That can corrupt BQL state and hit the
> BUG_ON() in dql_completed().
> 
> The code change fixes these problems. Could the commit message describe
> them in place of the redirect DMA leak?
> 
Sure. will update in v2.

> > diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > index 90af9b9044aa0..144b7022937dd 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> 
> [ ... ]
> 
> > @@ -1348,6 +1349,14 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
> >  
> >  		if (!cqe)
> >  			continue;
> > +
> > +		if (cq->cq_type == CQ_XDP) {
> > +			otx2_xdp_snd_pkt_handler(pfvf, sq, cqe, &xsk_frames);
> > +			sq->cons_head++;
> > +			sq->cons_head &= (sq->sqe_cnt - 1);
> > +			continue;
> > +		}
> > +
> 
> [Severity: Medium]
> 
> This handles XDP completions that are already in the CQ when
> otx2_nix_cq_op_status() samples it. What happens to XDP SQEs that never
> get a CQE?
> 
> Commit 3423ca23e08b ("octeontx2-pf: Free pending and dropped SQEs")
> notes that on interface down, pending SQEs can be dropped or drained
> during the SMQ flush, and no CQE is posted for them. otx2_sqb_flush()
> sleeps once with usleep_range(50, 60) and does not wait for the queue
> to empty.
> 
> The fallback for that case only walks the regular send queues:
> 
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:otx2_free_pending_sqe() {
>     ...
> 	for (sq_idx = 0; sq_idx < pfvf->hw.tx_queues; sq_idx++) {
>     ...
> }
> 
> The XDP SQs at tx_queues .. tx_queues + xdp_queues - 1 are never
> visited. Suppose XDP_TX, XDP_REDIRECT or AF_XDP TX traffic is in flight
> at ifdown. Before otx2_free_sq_res() frees sq->sg:
> 
> - the xdp_frame in sg->skb is never returned
> - the DMA mapping of a redirected frame is never unmapped
> - AF_XDP descriptors are never completed
> 
> The commit message says the patch fixes exactly these outcomes. Should
> otx2_free_pending_sqe() also cover the XDP send queues?
> 
sure. will fix in v2.

> [Severity: High]
> 
> This issue predates this patch, but the new code depends on it. Can
> NAPI run on this CQ while otx2_cleanup_tx_cqes() is draining it?
> 
> otx2_stop() only synchronizes NAPI before it frees the hardware
> resources, and it disables NAPI afterwards:
> 
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:otx2_stop() {
>     ...
> 		cq_poll = &qset->napi[qidx];
> 		napi_synchronize(&cq_poll->napi);
>     ...
> 	otx2_free_hw_resources(pf);
> 	otx2_free_cints(pf, pf->hw.cint_cnt);
> 	otx2_disable_napi(pf);
>     ...
> }
> 
> otx2_xsk_wakeup() checks OTX2_FLAG_INTF_DOWN with a lockless read and
> then re-arms the interrupt:
> 
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c:otx2_xsk_wakeup() {
> 	if (pf->flags & OTX2_FLAG_INTF_DOWN)
> 		return -ENETDOWN;
>     ...
> 	if (!napi_if_scheduled_mark_missed(&cq_poll->napi)) {
> 		otx2_write64(pf, NIX_LF_CINTX_ENA_W1S(cq_poll->cint_idx), BIT_ULL(0));
> 		otx2_write64(pf, NIX_LF_CINTX_INT_W1S(cq_poll->cint_idx), BIT_ULL(0));
> 	}
>     ...
> }
> 
> The flag check can pass before otx2_stop() sets INTF_DOWN. If the
> register writes then land after otx2_stop() has done CINTX_ENA_W1C,
> synchronize_irq() and napi_synchronize(), the interrupt fires again.
> otx2_cq_intr_handler() has no INTF_DOWN check, so it calls
> napi_schedule_irqoff() on a NAPI instance that is still enabled.
> 
> Busy polling has a similar window. __xsk_sendmsg() and sock_poll() call
> sk_busy_loop(), and __napi_busy_loop() only refuses a NAPI instance that
> is disabled or already scheduled. IFF_UP stays set until ndo_stop
> returns.
> 
> In both cases otx2_tx_napi_handler() and otx2_cleanup_tx_cqes() update
> cq->cq_head, cq->pend_cqe, sq->cons_head and sq->sg[] without any lock.
> 
> With this patch, could both sides call xdp_return_frame() on the same
> sg->skb? Could one side call xdp_return_frame(NULL) after the other has
> cleared it? Both sides could also submit to pool->cq, which expects a
> single producer.
> 
> Before this patch the cleanup side ran dev_kfree_skb_any() on the same
> object. The regular TX and RX CQs have the same race.
> 
> >  		sg = &sq->sg[cqe->comp.sqe_id];
> >  		skb = (struct sk_buff *)sg->skb;
> >  		if (skb) {
> > @@ -1365,6 +1374,10 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
> >  		txq = netdev_get_tx_queue(pfvf->netdev, qidx);
> >  		netdev_tx_completed_queue(txq, tx_pkts, tx_bytes);
> >  	}
> > +
> > +	if (xsk_frames)
> > +		xsk_tx_completed(sq->xsk_pool, xsk_frames);
> 
yes. this affects the RX, regular TX and XDP CQs, so I will fix it in a
separate patch.

> [Severity: High]
> 
> Can sq->xsk_pool be NULL here? otx2_xdp_snd_pkt_handler() counts AF_XDP
> completions based on sg->flags alone:
> 
> 	if (sg->flags & OTX2_AF_XDP_FRAME) {
> 		(*xsk_frames)++;
> 		return;
> 	}
> 
> otx2_xsk_pool_disable() clears the pool while the interface stays up. It
> does not drain the XDP SQ/CQ and does not clear sg->flags:
> 
> 	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
> 	sq->xsk_pool = NULL;
> 
> Here is the sequence:
> 
> 1. An AF_XDP zero-copy socket is unbound while some of its TX
>    completions have not been polled yet.
> 2. The interface goes down.
> 3. otx2_free_hw_resources()->otx2_cleanup_tx_cqes() calls
>    xsk_tx_completed(NULL, n).
> 4. xsk_tx_completed() dereferences the pool and oopses.
> 
> The NAPI path in otx2_tx_napi_handler() guards the equivalent call:
> 
> 	if (sq->xsk_pool)
> 		otx2_zc_submit_pkts(pfvf, sq->xsk_pool, &xsk_frames, qidx, budget);
> 
> Should this check be if (xsk_frames && sq->xsk_pool)?
> 
> > +
> >  	/* Free CQEs to HW */
> 
> [ ... ]
> 
sure. will fix it in v2.
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
