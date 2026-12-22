Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835963;
	b=LR0hy60gMI8WpdIyIBA1vLbvA+D6pMkUXLw9ytuRNAbRKsIxjhxsj6imDcYuU13FmpHy
	 k0wXeI8EXqe1Kcm8rP36txoRSvs8Cz6fQVvR1srVxMXHxFnO4IcNVM/ynKDgSfmai4emj
	 RwPXpiThg3AO/d7GA9w6+BC5xozmnAnaOjB9Q/3+Ae8epbuq7rOl/xXZA+WFB4pKtqWOq
	 ENu/fC2DLNtKPzFDug/Q1arI3pYy9WlcIN83PosR6UTAGXlS06Vh90co5sxGb+3CEX3Xo
	 izKO9/Z6z7h2VQInWeddMrTPOI+nbEmWFbheVaIhFGoeGY/PkwsUp9sbRBp4q+Cnnaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=Lskye8S9Ytihv03hQiYtSiSMH1+nmzcuW+nw6oUwrSY=;
	b=a7WeeZrKsEWfbj0vgGf5pQ+qcVXPF8Mla8ponSNuQMRwhhjRIgp35O7/8GfB3kx9rXZP
	 FR7L2z8DLQYK63WWbxwUdnbIDIrfyfA89rweYTPajENYz1A/0mqJBZHF7uWTbI24p9DUA
	 AARFnt923fsNW9EycnTWz+UjS0Gt4DKGEHYzqz80XroL5HkTfoL+r2QQ9kwIGJj9hzolb
	 toXOxTBNeIK/BKOYKIvMSG5jRbE3EVmknjyzgzH5j1hl4+ARmLbjnpKxYFmlGxfyUJT6Q
	 LpxQMQtsbKwamgd6LHWbdD6ypY5WM1HjBIIyetwq52bIJShnmZSVa7iXrF8RAiJFKlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bu722Xuh;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3A0606A336;
	Mon, 21 Dec 2026 06:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3A0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=bu722Xuh
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4caUT4035337;
	Sun, 20 Dec 2026 22:52:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=L
	skye8S9Ytihv03hQiYtSiSMH1+nmzcuW+nw6oUwrSY=; b=bu722XuhvC1vP6qhc
	S9xO4Fv6PS1iXy+27GXyhs9JPigdhBMPNk+SdgzRf443Y3Ef0Gb+TNvJ2AOBGEKp
	hRRSkT9sXxLbUY5L1TexnL8lxcWsx3X87EdUoJmQZEDsW0q/XURKQqzG/kTPN6HT
	CVbzLUknDelEwpKym7dBDLOaL7T1Sz+nIWYTdW7tONVZU1HHdYrxX8jPIUvGTSFH
	xIMkJAag8TuX3BjVPFIXmQ4oaMipLZ3tCfKWBMeirdlZs1ml7Wp6WVfmCj9XtWhH
	ajPuCJ8f9McUA6ClesIwiQhppTmYEv+v6WaSwZbnZNwtw8UoXA3qAlB9VVkLJTPb
	LzunA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jpbja9uh5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 22:52:14 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 20 Dec 2026 22:52:14 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 20 Dec 2026 22:52:14 -0800
Received: from nitinsj-apex-workbox (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 5C5143F7070;
	Sun, 20 Dec 2026 22:52:09 -0800 (PST)
Date: Tue, 22 Dec 2026 06:20:57 +0530
From: Nitin Shetty J <nshettyj@marvell.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <sgoutham@marvell.com>, <gakula@marvell.com>, <rkannoth@marvell.com>,
        <sbhatta@marvell.com>, <bbhushan2@marvell.com>,
        <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <ast@kernel.org>,
        <daniel@iogearbox.net>, <hawk@kernel.org>, <john.fastabend@gmail.com>,
        <sdf@fomichev.me>, <sumang@marvell.com>
Subject: Re: [PATCH net 1/5] octeontx2-pf: fix XSK buffer pool attach for XDP
 send queues
Message-ID: <aynJcehJD82GSKNx@nitinsj-apex-workbox>
References: <20261214233809.55946-2-nshettyj@marvell.com>
 <179756151551.3147.3709258438365789406@kernel.org>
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
In-Reply-To: <179756151551.3147.3709258438365789406@kernel.org>
X-Proofpoint-ORIG-GUID: WUQDCNKPNKeWEq49awNjK0zMVZx0xKvZ
X-Proofpoint-GUID: WUQDCNKPNKeWEq49awNjK0zMVZx0xKvZ
X-Authority-Analysis: v=2.4 cv=OqbaWC/t c=1 sm=1 tr=0 ts=6b28cc9f cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=qit2iCtTFQkLgVSMPQTB:22 a=VwQbUJbxAAAA:8
 a=9R54UkLUAAAA:8 a=M5GUcnROAAAA:8 a=gJvaEwQYDpNj7PETQjQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=YTcpBFlVQWkNscrzJ_Dz:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXw13hhCAITPKD
 yljpWsZmyoYToLXtwT7DFaPfY8sQrtqwQkNigcHqTc9ZyRGIfAu+logjGqDJP/2Txt89GI1/izT
 KEMDb6ujuJteJT0NgInuz8xBX33GMr0e8v2Z688/Zzuxq17LzsaBfeXZKIx5VkE6/mxwkAZKAwr
 bnAC1HEl6iwgtwsNncaSrOy97A7P3SEpEKX4i4LFWPLhGH/a/lhHe9/8fLHyuU2Bqmn24O492R7
 1ofDnHbo9pu6WrQtZgB98ER3zg0P7A7d9xLGai5ECBNZNdMtnxSgUIprMa7vnsDQJTk7YezR3DK
 zHR399wPctak2fmk9Sp6yIIcyq1Z58RBzAcsk1Y/BUg9qrDjSkmwmlP3MLCjEdcUAYiysBXR2V2
 cEyaUP3N4/tFfplc1SwXtRm4JBdjo+nA8THOoD0ExsjEQRHHybwSUFXcMo9NnXNV0gXJH2orlfH
 PG0+gfuLQ+0aNS9SByA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX9kBBYuB02EQt
 S3ERtyks/xut6S40+HBHnKmiJHmvl7531BgSJAzxL4O6WkWs8z+Qsvs28s3tDwA8G63tOW7z0cx
 ZWpfwKlo1YJ02DoFj/xdsTydSo5sers=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01

On 2026-12-18 at 08:08:35, netdev-bot+sashiko@kernel.org (netdev-bot+sashiko@kernel.org) wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] The commit message does not describe the fix's main user-visible
>   effect, and it understates the impact of the bug being fixed.
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   otx2_xsk_pool_disable()…
> - [High] This problem wasn't introduced by this patch, but
>   otx2_xsk_pool_disable() clears the XDP SQ's pool pointer with a plain…
> 
> --
> 
> octeontx2-pf: fix XSK buffer pool attach for XDP send queues
> 
> This patch changes otx2_sq_init() so the AF_XDP buffer pool is attached
> only to send queues in the XDP range, [tx_queues, tx_queues + xdp_queues).
> The zero-copy bitmap is now indexed relative to the first XDP send queue,
> instead of using qidx - xdp_queues for any qidx > xdp_queues.
> 
> > otx2_sq_init() attaches the AF_XDP buffer pool to every send queue with
> > qidx > xdp_queues, and uses qidx - xdp_queues as the zero-copy bitmap
> > index. Send queues are laid out as the regular TX queues, then the XDP
> > queues, then the QoS queues, so regular TX and QoS send queues match as
> > well. They look up the bitmap with an index that is not theirs and can
> > pick up the pool of an unrelated RX queue.
> 
> [Severity: Low]
> Does this description leave out the main user-visible effect of the fix?
> 
> In the default setup rx_queues == tx_queues == N, and otx2_xdp_setup()
> sets xdp_queues = rx_queues = N. The XDP send queue for RX queue 0 is
> SQ N, and the old check is false for qidx == N:
> 
>     if (qidx > pfvf->hw.xdp_queues)
> 
> So SQ N never got its XSK pool. If that is right, AF_XDP zero-copy TX on
> queue 0 never worked: otx2_xsk_wakeup(0) schedules napi[0],
> otx2_tx_napi_handler() runs on sq[N], and sq->xsk_pool is NULL there.
> 
> In the same default setup, regular TX SQs never match qidx > N. QoS SQs
> do match, but they get bitmap index N+k. Bits in af_xdp_zc_qidx are only
> set below min(rx, tx), so no pool is attached to them. The mismatch the
> message describes only shows up when tx_queues != rx_queues, or when
> xdp_queues == 0 with a ZC socket bound.
> 
> The message also doesn't mention that a wrongly attached SQ is never
> cleared. Take rx=2 and tx=4. SQ 3 is a regular TX queue and got pool 1,
> but otx2_xsk_pool_disable() only clears sq[1 + 4]. SQ 3 keeps a dangling
> sq->xsk_pool after the pool is freed. otx2_tx_napi_handler() then passes
> that pointer to otx2_zc_submit_pkts() for CQ_TX queues.
> 
> Could the commit message describe the > vs >= off-by-one and its effect
> on queue 0? Could it also mention the stale sq->xsk_pool use-after-free
> that this patch closes?
> 
Sure. will update the commit message in next v2.

> > diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > index 6bc42e7a35472..fa0413b08f695 100644
> > --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> > @@ -1029,9 +1029,9 @@ int otx2_sq_init(struct otx2_nic *pfvf, u16 qidx, u16 sqb_aura)
> >  
> >  	sq->stats.bytes = 0;
> >  	sq->stats.pkts = 0;
> > -	/* Attach XSK_BUFF_POOL to XDP queue */
> > -	if (qidx > pfvf->hw.xdp_queues)
> > -		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.xdp_queues));
> > +	if (qidx >= pfvf->hw.tx_queues &&
> > +	    qidx < pfvf->hw.tx_queues + pfvf->hw.xdp_queues)
> > +		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.tx_queues));
> 
> [Severity: High]
> This isn't a bug introduced by this patch, but the attach side now has a
> range check and the detach side still doesn't. In
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c:
> 
> otx2_xsk_pool_disable() {
>     ...
> 	pool = xsk_get_pool_from_qid(netdev, qidx);
> 	if (!pool)
> 		return -EINVAL;
> 
> 	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
> 	sq->xsk_pool = NULL;
>     ...
> }
> 
> There is no OTX2_FLAG_INTF_DOWN check and no qidx < xdp_queues check.
> 
> Can this oops when the interface is down? otx2_stop() calls
> otx2_free_queue_mem(), which does:
> 
> 	kfree(qset->sq);
> 	qset->sq = NULL;
> 
> When the socket is closed later, the xsk core still calls into the
> driver:
> 
> xp_release_deferred()
>   xp_clear_dev()
>     __xp_clear_dev()
>       xp_disable_drv_zc()
>         ndo_bpf(XDP_SETUP_XSK_POOL, pool = NULL)
>           otx2_xsk_pool_setup()
>             otx2_xsk_pool_disable()
> 
> xp_disable_drv_zc() runs before xsk_clear_pool_at_qid(), so
> xsk_get_pool_from_qid() still returns the pool and the !pool check
> passes. The store then goes through a pointer computed from NULL.
> 
> Driver unbind with a bound XSK looks like it takes the same path. The
> xsk_notifier NETDEV_UNREGISTER handler calls xp_clear_dev() after the
> device is closed. Unlike otx2_clean_up_rq() and otx2_xsk_wakeup(), this
> function never checks OTX2_FLAG_INTF_DOWN.
> 
> What about xdp_queues == 0? That happens if the XDP program is removed
> before the socket is closed, or if the ZC socket is bound without a
> program. The sq array then has tx_queues + tc_tx_queues entries, and
> tc_tx_queues is capped at OTX2_QOS_MAX_LEAF_NODES (16). Take a system
> with more than 16 CPUs, so tx_queues > 16, and qidx >= 16. Wouldn't
> sq[qidx + tx_queues] be past the end of the kzalloc'd array, making the
> NULL store an out-of-bounds heap write?
> 
> Should otx2_xsk_pool_disable() apply the same XDP SQ range check that
> otx2_sq_init() now uses? Should it also skip the sq access when the
> interface is down?
> 
> This code is still unchanged at the end of the series, in "octeontx2-pf:
> unregister the RX queue XDP info only if it is registered".
> 
This is a pre-existing problem in otx2_xsk_pool_disable().
It is fixed in net-next by "octeontx2-pf: allow XDP prog and XSK pool
setup in any order". this patch is under review.
https://lore.kernel.org/lkml/179753151575.3147.18048799019302233800@kernel.org

> [Severity: High]
> This is also a pre-existing issue, but now that the attach index matches
> the detach index, this XDP SQ is the one that actually gets the pool. It
> is also the queue exposed to this race.
> 
> While the interface is up, otx2_xsk_pool_disable() clears the pointer
> with a plain store and then releases the pool's DMA mappings:
> 
> 	sq->xsk_pool = NULL;
> 	otx2_clean_up_rq(pf, qidx);
> 	clear_bit(qidx, pf->af_xdp_zc_qidx);
> 	xsk_pool_dma_unmap(pool, DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING);
> 
> There is no napi_disable(), napi_synchronize() or synchronize_net(). The
> SQ is not drained either. Once ndo_bpf returns, xp_release_deferred()
> destroys fq/cq, drops the umem and frees the pool right away.
> 
> Meanwhile otx2_tx_napi_handler() can run on another CPU. It reads the
> pointer without READ_ONCE:
> 
> 	if (sq->xsk_pool)
> 		otx2_zc_submit_pkts(pfvf, sq->xsk_pool, &xsk_frames, qidx, budget);
> 
> Suppose a NAPI poll loaded the pointer before the store. Can it still be
> inside otx2_zc_submit_pkts()->otx2_zc_napi_handler() when the pool is
> unmapped and freed? In that window it can touch pool->tx_descs and call
> xsk_tx_peek_release_desc_batch() or xsk_buff_raw_get_dma(). It could
> also push DMA addresses from an unmapped pool to the hardware.
> 
> ZC TX SQEs already queued in the hardware SQ point at UMEM DMA addresses.
> These don't appear to be drained before xsk_pool_dma_unmap() either.
> 
> Other XSK drivers, such as ice and i40e, quiesce NAPI and the rings in
> their queue-pair disable path before the pool goes away. Would a similar
> quiesce step be needed here?
> 
> This code is still unchanged at the end of the series.
> 
> >  
> >  	chan_offset = qidx % pfvf->hw.tx_chan_cnt;
> >  	err = pfvf->hw_ops->sq_aq_init(pfvf, qidx, chan_offset, sqb_aura);
> 
this is pre-existing issue. It is fixed in net-next by
"octeontx2-pf: allow XDP prog and XSK pool setup in any order".
this patch is under review.
https://lore.kernel.org/lkml/179753151575.3147.18048799019302233800@kernel.org

> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
