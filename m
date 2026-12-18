Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561517;
	b=rOTwkERgSqOLR92LlMNTpa9Dy7BrWjgZpfBWTFsGWdYuQdQdLjNbDAw/VdgmjEegc4gP
	 aN/QcckOiujaET0G1mHTij+UUIEaAfveYen3Mvo7fYhjHHAjaLgo80+vhoA+yCIGHjmNd
	 7QmroMI3WrFV9+dL0aOelu05lMYTqQmSdaQbt2zh28btWQ4NWYQ7BWhx3NdtZzpd4kQB3
	 SuotI1phVnPIrQ+W9IUA6SuqHMt4mT23e7oInuRW3EtW+KeoMm17o0EOb6mpocLMT5JFv
	 wRLvtozp6T8A4FfLmU++gwCI+qP3NT+IZOmvVIfEaFlfgHKXELxFG3tcOLAKt8mYf9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561517;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UWBGBKi3jpPsuQwDXDsPm2+oca5Qod1rgBEDUX1EBZc=;
	b=jAv/AvbllIn1REdU0KQtQpDPps5RIAWmXdq7J+eTQ/QOla//pWlOit/ECeVB+Xaq5zXn
	 nRd8xNQijUM5TjfhoZfmzPdyzRnwuFv33iifcrDGtqtOHT54bHNTf2PkgSdfj5nFXp6vC
	 l4WxeWJf4a7kq19MFhu8MBbIduqWWrn9oc1RcDmlvSdO2u/p8XvLCmGbN1afRdUDMRWxh
	 CBc7Z1ods6/ZYeDL4nLaTHxG6z+tqH8/hftGAG2AqRhUUK5t91zamVQ8sCt+jiJdW4Reo
	 J9Vt5iibd//Wdb/3uRVg6gElvDWYdNSSta/gOkZ0+3wCfntgLYZ67nfSi4jGXnYgx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PNpU/HN8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4576D606A32E;
	Fri, 18 Dec 2026 02:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNpU/HN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8F4C1F000D9;
	Fri, 18 Dec 2026 02:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561516;
	bh=UWBGBKi3jpPsuQwDXDsPm2+oca5Qod1rgBEDUX1EBZc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PNpU/HN8tDb2m+XBXVTzoLPlsLFaU54Cz8lyRmXlleAwrggufetA1hnPmIiMxeTiQ
	 BRU9Ao/x6UDUHPQZEN3p2z/3DnkRdAFASzLK0rL9LkAGY23Z33u1QqgrApQVaKZkir
	 pDVoU5wGKHAJ6KDlEITnH3pjp7WGFoNpHcUCko73VFBlGR1JqFwaUUWyP2kqKbCzDm
	 bHM3BzV+PwY+d6B97JPMi9ZllZ2pmoRBhLxYDC5d8dzyso+36GaHOuq+SOTeXsrTsa
	 6bHPcgNSni/eG1UAr6r/jwrKt2Ako0g3GYtJvIJ6fj3JIPKb9SVCVqZX+wKNMkTXxv
	 iVFPNRbKuPUiA==
Subject: Re: [PATCH net 1/5] octeontx2-pf: fix XSK buffer pool attach for XDP
 send queues
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sumang@marvell.com
Date: Fri, 18 Dec 2026 02:38:35 +0000
Message-ID: <179756151551.3147.3709258438365789406@kernel.org>
In-Reply-To: <20261214233809.55946-2-nshettyj@marvell.com>
References: <20261214233809.55946-2-nshettyj@marvell.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not describe the fix's main user-visible
  effect, and it understates the impact of the bug being fixed.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  otx2_xsk_pool_disable()…
- [High] This problem wasn't introduced by this patch, but
  otx2_xsk_pool_disable() clears the XDP SQ's pool pointer with a plain…

--

octeontx2-pf: fix XSK buffer pool attach for XDP send queues

This patch changes otx2_sq_init() so the AF_XDP buffer pool is attached
only to send queues in the XDP range, [tx_queues, tx_queues + xdp_queues).
The zero-copy bitmap is now indexed relative to the first XDP send queue,
instead of using qidx - xdp_queues for any qidx > xdp_queues.

> otx2_sq_init() attaches the AF_XDP buffer pool to every send queue with
> qidx > xdp_queues, and uses qidx - xdp_queues as the zero-copy bitmap
> index. Send queues are laid out as the regular TX queues, then the XDP
> queues, then the QoS queues, so regular TX and QoS send queues match as
> well. They look up the bitmap with an index that is not theirs and can
> pick up the pool of an unrelated RX queue.

[Severity: Low]
Does this description leave out the main user-visible effect of the fix?

In the default setup rx_queues == tx_queues == N, and otx2_xdp_setup()
sets xdp_queues = rx_queues = N. The XDP send queue for RX queue 0 is
SQ N, and the old check is false for qidx == N:

    if (qidx > pfvf->hw.xdp_queues)

So SQ N never got its XSK pool. If that is right, AF_XDP zero-copy TX on
queue 0 never worked: otx2_xsk_wakeup(0) schedules napi[0],
otx2_tx_napi_handler() runs on sq[N], and sq->xsk_pool is NULL there.

In the same default setup, regular TX SQs never match qidx > N. QoS SQs
do match, but they get bitmap index N+k. Bits in af_xdp_zc_qidx are only
set below min(rx, tx), so no pool is attached to them. The mismatch the
message describes only shows up when tx_queues != rx_queues, or when
xdp_queues == 0 with a ZC socket bound.

The message also doesn't mention that a wrongly attached SQ is never
cleared. Take rx=2 and tx=4. SQ 3 is a regular TX queue and got pool 1,
but otx2_xsk_pool_disable() only clears sq[1 + 4]. SQ 3 keeps a dangling
sq->xsk_pool after the pool is freed. otx2_tx_napi_handler() then passes
that pointer to otx2_zc_submit_pkts() for CQ_TX queues.

Could the commit message describe the > vs >= off-by-one and its effect
on queue 0? Could it also mention the stale sq->xsk_pool use-after-free
that this patch closes?

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> index 6bc42e7a35472..fa0413b08f695 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> @@ -1029,9 +1029,9 @@ int otx2_sq_init(struct otx2_nic *pfvf, u16 qidx, u16 sqb_aura)
>  
>  	sq->stats.bytes = 0;
>  	sq->stats.pkts = 0;
> -	/* Attach XSK_BUFF_POOL to XDP queue */
> -	if (qidx > pfvf->hw.xdp_queues)
> -		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.xdp_queues));
> +	if (qidx >= pfvf->hw.tx_queues &&
> +	    qidx < pfvf->hw.tx_queues + pfvf->hw.xdp_queues)
> +		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.tx_queues));

[Severity: High]
This isn't a bug introduced by this patch, but the attach side now has a
range check and the detach side still doesn't. In
drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c:

otx2_xsk_pool_disable() {
    ...
	pool = xsk_get_pool_from_qid(netdev, qidx);
	if (!pool)
		return -EINVAL;

	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
	sq->xsk_pool = NULL;
    ...
}

There is no OTX2_FLAG_INTF_DOWN check and no qidx < xdp_queues check.

Can this oops when the interface is down? otx2_stop() calls
otx2_free_queue_mem(), which does:

	kfree(qset->sq);
	qset->sq = NULL;

When the socket is closed later, the xsk core still calls into the
driver:

xp_release_deferred()
  xp_clear_dev()
    __xp_clear_dev()
      xp_disable_drv_zc()
        ndo_bpf(XDP_SETUP_XSK_POOL, pool = NULL)
          otx2_xsk_pool_setup()
            otx2_xsk_pool_disable()

xp_disable_drv_zc() runs before xsk_clear_pool_at_qid(), so
xsk_get_pool_from_qid() still returns the pool and the !pool check
passes. The store then goes through a pointer computed from NULL.

Driver unbind with a bound XSK looks like it takes the same path. The
xsk_notifier NETDEV_UNREGISTER handler calls xp_clear_dev() after the
device is closed. Unlike otx2_clean_up_rq() and otx2_xsk_wakeup(), this
function never checks OTX2_FLAG_INTF_DOWN.

What about xdp_queues == 0? That happens if the XDP program is removed
before the socket is closed, or if the ZC socket is bound without a
program. The sq array then has tx_queues + tc_tx_queues entries, and
tc_tx_queues is capped at OTX2_QOS_MAX_LEAF_NODES (16). Take a system
with more than 16 CPUs, so tx_queues > 16, and qidx >= 16. Wouldn't
sq[qidx + tx_queues] be past the end of the kzalloc'd array, making the
NULL store an out-of-bounds heap write?

Should otx2_xsk_pool_disable() apply the same XDP SQ range check that
otx2_sq_init() now uses? Should it also skip the sq access when the
interface is down?

This code is still unchanged at the end of the series, in "octeontx2-pf:
unregister the RX queue XDP info only if it is registered".

[Severity: High]
This is also a pre-existing issue, but now that the attach index matches
the detach index, this XDP SQ is the one that actually gets the pool. It
is also the queue exposed to this race.

While the interface is up, otx2_xsk_pool_disable() clears the pointer
with a plain store and then releases the pool's DMA mappings:

	sq->xsk_pool = NULL;
	otx2_clean_up_rq(pf, qidx);
	clear_bit(qidx, pf->af_xdp_zc_qidx);
	xsk_pool_dma_unmap(pool, DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_WEAK_ORDERING);

There is no napi_disable(), napi_synchronize() or synchronize_net(). The
SQ is not drained either. Once ndo_bpf returns, xp_release_deferred()
destroys fq/cq, drops the umem and frees the pool right away.

Meanwhile otx2_tx_napi_handler() can run on another CPU. It reads the
pointer without READ_ONCE:

	if (sq->xsk_pool)
		otx2_zc_submit_pkts(pfvf, sq->xsk_pool, &xsk_frames, qidx, budget);

Suppose a NAPI poll loaded the pointer before the store. Can it still be
inside otx2_zc_submit_pkts()->otx2_zc_napi_handler() when the pool is
unmapped and freed? In that window it can touch pool->tx_descs and call
xsk_tx_peek_release_desc_batch() or xsk_buff_raw_get_dma(). It could
also push DMA addresses from an unmapped pool to the hardware.

ZC TX SQEs already queued in the hardware SQ point at UMEM DMA addresses.
These don't appear to be drained before xsk_pool_dma_unmap() either.

Other XSK drivers, such as ice and i40e, quiesce NAPI and the rings in
their queue-pair disable path before the pool goes away. Would a similar
quiesce step be needed here?

This code is still unchanged at the end of the series.

>  
>  	chan_offset = qidx % pfvf->hw.tx_chan_cnt;
>  	err = pfvf->hw_ops->sq_aq_init(pfvf, qidx, chan_offset, sqb_aura);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
