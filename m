Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618503;
	b=EAocLuZRDtYq0ae9cwrP4KdTx1wM6ROQ2DCuD2qzT0F8vSSv5TgS73vKrCE2oka/sofg
	 67n74zq0MKDIvoj3KdAVoVDVAwwgA/FuMLCWErUH/6uunvIaQOjqhzil61DTZAaC+BG3j
	 x1QUrnLNFZyjvPU420T/bwDUIvV7DmieSw9/ia417GjySDEqoiv/N6B30G3ggRb+hKR27
	 G6WZ2h+HPJfXn66VgokcRoDDn4beo/FYkjF+NqigRy9Hr1mV0ytiPPylqT5z+OyzZWx42
	 F7VDAA8qMdpJJdHaOnl5baKHNAQHJEAmJQer6UKUiVJAG76g6/6xOKVnjmqZoNgZeXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=I34Wob7mdbYVXmx8yD5gPVlhoy8zildvX0enAkoev0Y=;
	b=sTEnd9KpauVewFXSkUXjPDr+Y3NQyzbOlwgj85vDNH9rhatxs5mSo3uNZscLIKByJLdF
	 vqLclhFCYZFM9uEf1MAMY1jPF9wWTtKVmVlCtEFVaAtFW2TKJtmlw38L3wlaRs0UZFgmp
	 sulJmvfusqacl+6LQzPWHYNjtXQ+oPtHdzdv9KxRVqQRZIzDdAUg4vDkzPKJC4nKV2Ol7
	 jWCdRwpAVvdpvd4SEIGE3ruUo/nFMk/cwUjUt6JSh2Ua5rj/UBa7hwbFsImaiqJcw/gt/
	 kK76QfjDq01Jxpr/pAwexWer+tj4ft2cLIHmM7EJKhezHwN4EtsBoqAj5cwwIeTM3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="E/iz6STc";
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE129606A31F;
	Wed, 30 Dec 2026 08:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE129606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=E/iz6STc
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a1Qm3063517;
	Wed, 30 Dec 2026 00:14:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=I
	34Wob7mdbYVXmx8yD5gPVlhoy8zildvX0enAkoev0Y=; b=E/iz6STcDCFKGhGGz
	Tsg2icRq+Fw3d4ncGrcVJFW0jTRJYfTo+dE+Ko64LBn40iAH7raqhPV1oiVDYdQY
	RYvFVOVB0+b4KcZVw9ITmDSpMoO/F3OqKhMVtc0HUUTeAT/SrUev1Z5vboIgSY61
	VKyL/8KF0EaZw40c3DpchvCv8nIIBSE4xZktGLQlrNDd23Kt40AeStU6PRBd61VO
	ovv/IMHyBRhdREaUrJuDcqOE5FeHm7KfTPKQV7CKB2qDp3gSYh+HKuUfmigcDbbg
	txgF9YfNJTLJlFJ4ZkBwan7quAr0qxxnotwP0zSMrTkU7TdAakb3VMknQwdCo8Z3
	+CrsA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jv9nway2v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 30 Dec 2026 00:14:30 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 30 Dec 2026 00:14:29 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 30 Dec 2026 00:14:22 -0800
Received: from nitinsj-apex-workbox (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id B10803F7083;
	Wed, 30 Dec 2026 00:14:17 -0800 (PST)
Date: Thu, 31 Dec 2026 07:42:53 +0530
From: Nitin Shetty J <nshettyj@marvell.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <sgoutham@marvell.com>, <gakula@marvell.com>, <rkannoth@marvell.com>,
        <sbhatta@marvell.com>, <bbhushan2@marvell.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <ast@kernel.org>,
        <daniel@iogearbox.net>, <hawk@kernel.org>, <john.fastabend@gmail.com>,
        <sdf@fomichev.me>, <sumang@marvell.com>
Subject: Re: [PATCH net 3/5] octeontx2-pf: do not free consumed XSK buffers
 twice
Message-ID: <azW6JRh7Jl63Ziza@nitinsj-apex-workbox>
References: <20261214233809.55946-4-nshettyj@marvell.com>
 <179756151855.3147.18426988990656778053@kernel.org>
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
In-Reply-To: <179756151855.3147.18426988990656778053@kernel.org>
X-Authority-Analysis: v=2.4 cv=FNKOVOos c=1 sm=1 tr=0 ts=6b34bd66 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=9R54UkLUAAAA:8
 a=M5GUcnROAAAA:8 a=VwQbUJbxAAAA:8 a=NvE3JGBS5G1c2cvM0IUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: 9fduIgDy6iNTs6WakCa5WC5aCCEwefva
X-Proofpoint-GUID: 9fduIgDy6iNTs6WakCa5WC5aCCEwefva
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfX1+brfVnR1feX
 vBLLMrVMv8JPoNhFetyvLcK5nSPAehcJ4/aPSSgLJtaBNBy7tYnb1Rem9wn0uI4PeWUnB9hQf5+
 M2QiJv0creKzkqzLKH2JtAv7XEqTuCFUv6ytl8u7TdYLnhuFnVy0oT+oB6DkdpdX2aWhCB9oeJQ
 9Ej7Ygo4Y0Xe7Kaf+3CnVd1Tcy6pOskbwEzLGIzwHt2t7RIjHzV3BD9ZeMyvBPTeDcWKRt5uEYB
 MsnIoI5J4mdSHNADK85VtEMh8yo0TIv5KyisEU3ZeSNOxPpGh5LKQN4kRWPfUJ2d2c7PvZRgEdF
 fff+w6uiuZbmlyrnRg43FXnu5vQP1maavpwTUYgdAJHXQ5qMX/BgMlCRvfR/14v6LuoKnkg77EK
 QXGCYDDV4TBDjQfBAipaLdwi89cuaS+xnA61UX0IX54wFYgkcbC/XCEpK8J2xO54zKM9lCmdXTP
 CKLO15EhvVMRSLW6FxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzMCBTYWx0ZWRfX8CvvFqn6ALXV
 C3bcSHezETp05cp7FUKnM+a05RI2un9+ZtXQ9auSswUxihySDzInRmvyUxAlDV6jdENoqZylwev
 SvOggEwNLr10V1l4gSwtkMGO7C4EBnE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01

On 2026-12-18 at 08:08:38, netdev-bot+sashiko@kernel.org (netdev-bot+sashiko@kernel.org) wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 (2) · High: 1 (3) · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The new teardown loop in otx2_free_aura_ptr() runs to
>   pool->xdp_top and writes pool->xdp[idx] = NULL…
> 
> Pre-existing issues:
> - [Critical] If the XSK pool is disabled while the interface is up, the
>   driver keeps pointers into the freed pool, and the patched teardown…
> - [Critical] In zero-copy mode, otx2_xdp_rcv_pkt_handler() pops xsk_buff,
>   runs the XDP program on it, and jumps to handle_xdp_verdict…
> - [High] On a zero-copy RQ, otx2_xdp_rcv_pkt_handler() picks the receive
>   buffer by its position on the software stack…
> - [High] NULL pointer dereference in otx2_free_aura_ptr() on the
>   otx2_init_hw_resources() error path.
> - [High] Nothing stops NAPI while otx2_free_aura_ptr() reads and resets
>   pool->xdp_top and pool->xdp[].
> 
> --
> 
> octeontx2-pf: do not free consumed XSK buffers twice
> 
> This commit changes the XSK buffer teardown loop in otx2_free_aura_ptr().
> It now frees only the pool->xdp[] slots below xdp_top instead of all
> xdp_cnt slots, clears each freed slot, and resets xdp_top afterwards. The
> goal is to avoid freeing buffers the RX handler already consumed.
> 
> > The RX buffers of a zero-copy RQ are tracked in pool->xdp[], used as a
> > stack. The RX handler pops a slot with --xdp_top without clearing it and
> > then frees the buffer or hands it to the socket.
> 
> [Severity: Critical]
> This is a pre-existing issue, but is this description accurate for every
> verdict in otx2_xdp_rcv_pkt_handler()?
> 
> In zero-copy mode the handler pops xsk_buff and jumps straight to the
> verdict switch. That skips xdp_init_buff() and xdp_prepare_buff() on the
> local struct xdp_buff xdp:
> 
> 	if (pool->xsk_pool) {
> 		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
> 		...
> 		act = bpf_prog_run_xdp(prog, xsk_buff);
> 		goto handle_xdp_verdict;
> 	}
> 
> The verdict code then uses the uninitialized local:
> 
> 	case XDP_PASS:
> 		*metasize = xdp.data - xdp.data_meta;
> 		break;
> 	case XDP_TX:
> 		...
> 		xdpf = xdp_convert_buff_to_frame(&xdp);
> 
> For XDP_TX, xdp_convert_buff_to_frame() reads xdp->rxq and writes a
> struct xdp_frame at xdp->data_hard_start. Both are uninitialized stack
> values, and this happens in NAPI context.
> 
> For XDP_PASS, a garbage metasize is later passed to skb_metadata_set().
> The UMEM frame is attached to an skb, and xsk_buff is never freed or
> delivered.
> 
> For a failed XDP_REDIRECT, the handler returns false without calling
> xsk_buff_free().
> 
> Before this patch, the xdp_cnt teardown loop at least reclaimed these
> popped but dropped buffers. With the new idx < xdp_top bound, are they now
> leaked for good? This doesn't look to be addressed later in the series
> either.
> 
Since XDP_PASS and XDP_TX are pre-existing issues, I will fix them in
a separate patch. The XDP_REDIRECT leak is caused by this patch,
so I will fix it in v2.

> [Severity: High]
> This isn't a bug introduced by this patch, but does the stack order match
> the buffers the hardware actually used?
> 
> otx2_xdp_rcv_pkt_handler() picks the buffer by its position on the stack
> and never looks at cqe->sg.seg_addr:
> 
> 	xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
> 
> At the end of each NAPI poll, otx2_napi_handler() refills by pushing onto
> the same stack top:
> 
> 	if (rx_cq && rx_cq->pool_ptrs)
> 		filled_cnt = pfvf->hw_ops->refill_pool_ptrs(pfvf, rx_cq);
> 
> Meanwhile otx2_rx_napi_handler() can stop at the budget or at the
> pend_cqe snapshot, with CQEs still pending for older buffers.
> 
> For example, CQE1 for b9 pops xdp[9] = b9. Refill pushes c0 into xdp[9]
> and frees c0 to the aura. In the next poll, CQE2 pops xdp[9] = c0, even
> though the NIX wrote its packet into b8 before c0 was in the aura.
> 
> c0 holds no packet data, but it is given to the BPF program and the socket
> (or freed) while it is still posted in the NPA aura. b8 stays on the stack
> as if the hardware still owned it.
> 
> Can the NIX then DMA into c0 while user space owns it? If so,
> xdp[0..xdp_top) does not reflect which frames the hardware owns, and the
> new teardown loop relies on exactly that. This dates back to the original
> zero-copy RX support and doesn't look to be fixed later in the series.
> 
yes, this isn't introduced by this patch; it dates back to the original
zero-copy RX support, so I'll fix it in separate patch.
The teardown loop doesn't depend on the stack order: it frees each
remaining xsk_buff below xdp_top exactly once, whereas the old xdp_cnt
loop also freed the already-consumed ones a second time.

> > diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > index fa0413b08f695..a8d4848595369 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > @@ -1332,12 +1332,14 @@ void otx2_free_aura_ptr(struct otx2_nic *pfvf, int type)
> >  			iova = otx2_aura_allocptr(pfvf, pool_id);
> >  		}
> >  
> > -		for (idx = 0 ; idx < pool->xdp_cnt; idx++) {
> > +		for (idx = 0; idx < pool->xdp_top; idx++) {
> 
> [Severity: High]
> Can xdp_top end up larger than xdp_cnt here?
> 
> otx2_pool_aq_init() allocates pool->xdp[] with exactly xdp_cnt entries.
> The push in otx2_xsk_pool_alloc_buf() has no bound check:
> 
> 	pool->xdp[pool->xdp_top++] = xdp;
> 
> After the initial fill, xdp_top already equals xdp_cnt, so any extra push
> moves it past the end of the array.
> 
> The RX path seems to allow extra pushes in at least two ways.
> 
> First, when a zero-copy redirect fails in otx2_xdp_rcv_pkt_handler() (for
> example with -ENOBUFS because the AF_XDP RX ring is full), one slot is
> popped but cq->pool_ptrs is incremented twice:
> 
> 	case XDP_REDIRECT:
> 		cq->pool_ptrs++;
> 		if (xsk_buff) {
> 			err = xdp_do_redirect(pfvf->netdev, xsk_buff, prog);
> 			...
> 			return false;
> 		}
> 
> otx2_rcv_pkt_handler() then falls through to the skb path:
> 
> 			if (otx2_skb_add_frag(pfvf, skb, *seg_addr,
> 					      seg_size[seg], parse, cq->cq_idx))
> 				cq->pool_ptrs++;
> 
> Second, when the RQ has an xsk_pool but pfvf->xdp_prog is NULL (for
> example after the XDP program is detached while the socket stays bound),
> otx2_xdp_rcv_pkt_handler() is skipped entirely. Nothing is popped, but
> every refill still pushes.
> 
> The old loop was bounded by the array size. With the new bound, wouldn't
> this loop read past the end of the devm-allocated pool->xdp[], pass those
> values to xsk_buff_free(), and then write NULL into adjacent heap memory
> through the new assignment below?
> 
> Would it make sense to clamp the bound to min(pool->xdp_top,
> pool->xdp_cnt), and also fix the push accounting in the RX path?
> 
The failed-redirect case will be fixed in v2: the buffer is freed and the
handler returns true, so the skb path isn't entered and pool_ptrs is
counted once. With the push accounting correct, every popped slot has
exactly one refill push, so xdp_top stays within xdp_cnt in normal
operation and I don't think a clamp is needed in this patch.
for the detached-program case, there is separate patch in net-next branch
which is under review which would fix.
"handle XDP prog attach and XSK pool enable/disable in any order"

> [Severity: High]
> This is a pre-existing issue, but can pfvf->qset.pool be NULL when this
> loop runs from the otx2_init_hw_resources() error path?
> 
> If otx2_sq_aura_pool_init() fails at its fail label, it calls
> otx2_aura_pool_free():
> 
> fail:
> 	otx2_mbox_reset(&pfvf->mbox.mbox, 0);
> 	otx2_aura_pool_free(pfvf);
> 	return err;
> 
> which ends with:
> 
> 	devm_kfree(pfvf->dev, pfvf->qset.pool);
> 	pfvf->qset.pool = NULL;
> 
> otx2_init_hw_resources() then jumps to:
> 
> err_free_rq_ptrs:
> 	otx2_free_aura_ptr(pf, AURA_NIX_RQ);
> 
> otx2_free_aura_ptr() computes pool = &pfvf->qset.pool[pool_id] from the
> NULL base without a check.
> 
> The RQ auras are still filled at that point, so otx2_free_bufs()
> dereferences pool->page_pool. Even with an empty aura, this loop reads
> pool->xdp_top through the NULL pointer.
> 
> The fail label is reached during otx2_open() when otx2_aura_init(),
> otx2_pool_init() or otx2_sync_mbox_msg() fails.
> 
> >  			if (!pool->xdp[idx])
> >  				continue;
> >  
> >  			xsk_buff_free(pool->xdp[idx]);
> 
this is pre-existing issue. so I'll fix it separately.

> [Severity: Critical]
> This is a pre-existing issue, but can pool->xdp[] still point into a freed
> xsk_buff_pool here if the socket was closed while the interface was up?
> 
> On socket release the XSK core runs
> xp_release_deferred()->xp_clear_dev()->ndo_bpf(XDP_SETUP_XSK_POOL, NULL).
> That reaches otx2_xsk_pool_disable()->otx2_clean_up_rq().
> 
> otx2_clean_up_rq() drains the CQEs and the aura through otx2_free_bufs(),
> which does nothing for XSK pools:
> 
> 	} else if (pool->xsk_pool) {
> 		/* Note: No way of identifying xdp_buff */
> 
> It never calls xsk_buff_free() on pool->xdp[0..xdp_top). It also leaves
> pool->xdp[], pool->xdp_top and pool->xsk_pool unchanged.
> 
> The core then calls xp_destroy(), which frees the memory the xdp_buff
> pointers live in:
> 
> 	kvfree(pool->tx_descs);
> 	kvfree(pool->heads);
> 	kvfree(pool);
> 
> The next otx2_stop() (an ifdown, or an XDP attach or detach through
> otx2_xdp_setup()) goes through
> otx2_free_hw_resources()->otx2_free_aura_ptr() and reaches this loop.
> Wouldn't xsk_buff_free() then do list_add() and free_list_cnt++ on the
> freed heads array and pool?
> 
> NAPI could also use the stale pool->xsk_pool between the disable and the
> stop, through xsk_buff_alloc() in refill or through
> xsk_set_rx_need_wakeup().
> 
> The later patches in this series (RQ buffer sizing, xdp_rxq_info
> unregister) don't appear to change this path.
> 
> > +			pool->xdp[idx] = NULL;
> >  		}
> > +		pool->xdp_top = 0;
> 
the old xdp_cnt loop also freed the same stale pointers. The pool
disable path no longer leaves pool->xdp[] behind in
"octeontx2-pf: handle XDP prog attach and XSK pool enable/disable in any order"
(sent for net-next), which stops the interface and frees the buffers via
otx2_free_aura_ptr() while the XSK pool is still alive, instead of calling
otx2_clean_up_rq(). The reset of xdp_top/pool->xdp[] in this patch is needed for that.

> [Severity: High]
> This is a pre-existing issue, but what keeps NAPI from touching xdp[] and
> xdp_top while this loop and this reset run?
> 
> otx2_stop() only synchronizes NAPI before it cancels the refill work.
> napi_disable() comes after the resources are freed:
> 
> 		napi_synchronize(&cq_poll->napi);
> 	...
> 	for (wrk = 0; wrk < pf->qset.cq_cnt; wrk++)
> 		cancel_delayed_work_sync(&pf->refill_wrk[wrk].pool_refill_work);
> 	...
> 	otx2_free_hw_resources(pf);
> 	otx2_free_cints(pf, pf->hw.cint_cnt);
> 	otx2_disable_napi(pf);
> 
> otx2_napi_handler() arms the refill work when a refill fails, which is
> common in zero-copy mode when the fill ring is empty. If it was armed
> before OTX2_FLAG_INTF_DOWN was set, it can fire between napi_synchronize()
> and the cancel. otx2_pool_refill_task() then schedules NAPI
> unconditionally:
> 
> 	local_bh_disable();
> 	napi_schedule(wrk->napi);
> 	local_bh_enable();
> 
> cancel_delayed_work_sync() waits only for the work function, not for the
> poll it scheduled.
> 
> With threaded NAPI, couldn't that poll pop pool->xdp[--xdp_top] or push
> pool->xdp[xdp_top++] while this loop and the plain pool->xdp_top = 0 store
> run? A buffer could then be handed to the socket and also freed here.
> 
> >  	}
> >  }
> >
> 
this is pre-existing issue.  I'll fix it separately.

> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
