Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561518;
	b=T+b7hUi79jWBIGNQ5HBOhXN06YvoIeyzZ7YJX8D8GjmmHzNsDYru4jC0B+ugm6kcqHWO
	 pKQ94OaJ9yEJffDiHhR+h8QbV7ENczSAZRqqTcSt+AuLitsJOwbyAEHADXy8OVjYWQAh1
	 +nc3SX0jmHMO62bmfPPlnJAcEzliaAva6V+ZvhfjZa5lAvhDf0Cex81GgGTmYZYC+woyi
	 HBFCCobbKuazg008YQJ7cMZ05437HPUQB8xisbzOfm8+V6Vcd2Lyw5TNNFwo4GqcvhC7Z
	 NAuVnfhYzEaHoW8OvTFGnx3xR6FhZcoOU/K5GExE8jK8nQXRj6VGgvQ01/Ef1fQCDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561518;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xLmDKGtcZezan/ef6dKFxDEhfkg+n9/SsUHOTu1qE+8=;
	b=szDflT7hveuVkH81aiO1FjqtouZCexgPgnsjFomuyCW3/1PotIjc/ONqZ/1LAG310/vH
	 meyc4h20nx/7msxwahoR1hSq6sGd6DDWZt4S2a6No+Qyj+mzxTXV1kfjFkoA4mWNA8h6f
	 c4tWhVbGMEDLhH/zax1JQ9OE/5jrj8ySwbU/rZVimV/PCNE4SKuRowWu6SjRVRGKLuYS+
	 Up0jMINf0gF7blLY+ZBzDKOfZBDIowkZCyebD3NA5aWdzZ4lADfR37J0GiRE/dr6oXOTv
	 7ch1GyIb2Y9D6fXz2/Rbaarmn6ze1wTIdOeqqB5FdkUkY0IooKXlx43RifIJcHkTG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpWRneDU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BB2606A682;
	Fri, 18 Dec 2026 02:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpWRneDU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7318A1F000D9;
	Fri, 18 Dec 2026 02:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561518;
	bh=xLmDKGtcZezan/ef6dKFxDEhfkg+n9/SsUHOTu1qE+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OpWRneDUI7uOYUFBEdvhejVQNsdkR7cevmIclgMNhhC0vLVPS/nq54Vt46VgpivaR
	 +5iT3nW0cA/P75n6O6kE/1Fg5ny+HGJJ7hA8WKP9E7rN95+cSNJ5eQhZ9E+KyQNxnD
	 P4KHMmd0oi3nz2HqG3Wycembsb/VptrGBs4FKzjTlx+fu2hdXSB5YCajK600Y0MggL
	 SmkU1HJwdWMRot0NIjsTQJatiYk/uwQ/6nj82i7Fv/JhjLqhPozW0le9KwCdYF4fhf
	 6VrI+mXpbV7fhbjtuXwagob6WTtS6NKCdSjSx3m14sI4k5xDPOuLjsVJ4t90EH3QlD
	 FbMVi9nkKfeaA==
Subject:
 Re: [PATCH net 2/5] octeontx2-pf: fix teardown of pending XDP TX completions
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sumang@marvell.com
Date: Fri, 18 Dec 2026 02:38:37 +0000
Message-ID: <179756151704.3147.6299953777922124834@kernel.org>
In-Reply-To: <20261214233809.55946-3-nshettyj@marvell.com>
References: <20261214233809.55946-3-nshettyj@marvell.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch adds an xsk_tx_completed(sq->xsk_pool, xsk_frames)
  call to otx2_cleanup_tx_cqes()…
- [Medium] The patch fixes XDP send queue cleanup only for completions
  that are already in the CQ when otx2_nix_cq_op_status() samples it.
- [Low] The commit message misstates what the old code did and leaves out
  the most serious secondary effects.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch now
  relies on it.

--

octeontx2-pf: fix teardown of pending XDP TX completions

This patch makes otx2_cleanup_tx_cqes() handle CQ_XDP completion queues
with otx2_xdp_snd_pkt_handler(), the same per-completion handler that
NAPI uses, instead of treating sg->skb as an sk_buff. AF_XDP completions
are reported to the pool with xsk_tx_completed(). XDP_TX and
XDP_REDIRECT frames are returned with xdp_return_frame().

> A completion still pending at stop time therefore frees an xdp_frame
> with dev_kfree_skb_any(), and AF_XDP frames and the DMA mapping of
> redirected frames are not released.

[Severity: Low]

Is the part about the DMA mapping accurate? otx2_xdp_sqe_add_sg() sets
up a single segment for both XDP_TX and XDP_REDIRECT:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:otx2_xdp_sqe_add_sg() {
    ...
	sq->sg[sq->head].num_segs = 1;
	sq->sg[sq->head].flags = flags;
	sq->sg[sq->head].skb = (u64)xdpf;
    ...
}

That means the old skb path in otx2_cleanup_tx_cqes() did call
otx2_dma_unmap_skb_frags() on dma_addr[0], so redirected frames were
unmapped. The direction came from xfrm_offload() run on an xdp_frame
cast to an sk_buff.

The DMA problem in the old code looks like the reverse. For XDP_TX,
dma_addr[0] is the IOVA of an RX buffer owned by the RX pool, and the
old path unmapped it.

The old path also passed the bogus skb->len and packet count to
netdev_tx_completed_queue() on a regular TX queue (qidx - xdp_queues)
that never queued those bytes. That can corrupt BQL state and hit the
BUG_ON() in dql_completed().

The code change fixes these problems. Could the commit message describe
them in place of the redirect DMA leak?

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> index 90af9b9044aa0..144b7022937dd 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c

[ ... ]

> @@ -1348,6 +1349,14 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
>  
>  		if (!cqe)
>  			continue;
> +
> +		if (cq->cq_type == CQ_XDP) {
> +			otx2_xdp_snd_pkt_handler(pfvf, sq, cqe, &xsk_frames);
> +			sq->cons_head++;
> +			sq->cons_head &= (sq->sqe_cnt - 1);
> +			continue;
> +		}
> +

[Severity: Medium]

This handles XDP completions that are already in the CQ when
otx2_nix_cq_op_status() samples it. What happens to XDP SQEs that never
get a CQE?

Commit 3423ca23e08b ("octeontx2-pf: Free pending and dropped SQEs")
notes that on interface down, pending SQEs can be dropped or drained
during the SMQ flush, and no CQE is posted for them. otx2_sqb_flush()
sleeps once with usleep_range(50, 60) and does not wait for the queue
to empty.

The fallback for that case only walks the regular send queues:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c:otx2_free_pending_sqe() {
    ...
	for (sq_idx = 0; sq_idx < pfvf->hw.tx_queues; sq_idx++) {
    ...
}

The XDP SQs at tx_queues .. tx_queues + xdp_queues - 1 are never
visited. Suppose XDP_TX, XDP_REDIRECT or AF_XDP TX traffic is in flight
at ifdown. Before otx2_free_sq_res() frees sq->sg:

- the xdp_frame in sg->skb is never returned
- the DMA mapping of a redirected frame is never unmapped
- AF_XDP descriptors are never completed

The commit message says the patch fixes exactly these outcomes. Should
otx2_free_pending_sqe() also cover the XDP send queues?

[Severity: High]

This issue predates this patch, but the new code depends on it. Can
NAPI run on this CQ while otx2_cleanup_tx_cqes() is draining it?

otx2_stop() only synchronizes NAPI before it frees the hardware
resources, and it disables NAPI afterwards:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_pf.c:otx2_stop() {
    ...
		cq_poll = &qset->napi[qidx];
		napi_synchronize(&cq_poll->napi);
    ...
	otx2_free_hw_resources(pf);
	otx2_free_cints(pf, pf->hw.cint_cnt);
	otx2_disable_napi(pf);
    ...
}

otx2_xsk_wakeup() checks OTX2_FLAG_INTF_DOWN with a lockless read and
then re-arms the interrupt:

drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c:otx2_xsk_wakeup() {
	if (pf->flags & OTX2_FLAG_INTF_DOWN)
		return -ENETDOWN;
    ...
	if (!napi_if_scheduled_mark_missed(&cq_poll->napi)) {
		otx2_write64(pf, NIX_LF_CINTX_ENA_W1S(cq_poll->cint_idx), BIT_ULL(0));
		otx2_write64(pf, NIX_LF_CINTX_INT_W1S(cq_poll->cint_idx), BIT_ULL(0));
	}
    ...
}

The flag check can pass before otx2_stop() sets INTF_DOWN. If the
register writes then land after otx2_stop() has done CINTX_ENA_W1C,
synchronize_irq() and napi_synchronize(), the interrupt fires again.
otx2_cq_intr_handler() has no INTF_DOWN check, so it calls
napi_schedule_irqoff() on a NAPI instance that is still enabled.

Busy polling has a similar window. __xsk_sendmsg() and sock_poll() call
sk_busy_loop(), and __napi_busy_loop() only refuses a NAPI instance that
is disabled or already scheduled. IFF_UP stays set until ndo_stop
returns.

In both cases otx2_tx_napi_handler() and otx2_cleanup_tx_cqes() update
cq->cq_head, cq->pend_cqe, sq->cons_head and sq->sg[] without any lock.

With this patch, could both sides call xdp_return_frame() on the same
sg->skb? Could one side call xdp_return_frame(NULL) after the other has
cleared it? Both sides could also submit to pool->cq, which expects a
single producer.

Before this patch the cleanup side ran dev_kfree_skb_any() on the same
object. The regular TX and RX CQs have the same race.

>  		sg = &sq->sg[cqe->comp.sqe_id];
>  		skb = (struct sk_buff *)sg->skb;
>  		if (skb) {
> @@ -1365,6 +1374,10 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
>  		txq = netdev_get_tx_queue(pfvf->netdev, qidx);
>  		netdev_tx_completed_queue(txq, tx_pkts, tx_bytes);
>  	}
> +
> +	if (xsk_frames)
> +		xsk_tx_completed(sq->xsk_pool, xsk_frames);

[Severity: High]

Can sq->xsk_pool be NULL here? otx2_xdp_snd_pkt_handler() counts AF_XDP
completions based on sg->flags alone:

	if (sg->flags & OTX2_AF_XDP_FRAME) {
		(*xsk_frames)++;
		return;
	}

otx2_xsk_pool_disable() clears the pool while the interface stays up. It
does not drain the XDP SQ/CQ and does not clear sg->flags:

	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
	sq->xsk_pool = NULL;

Here is the sequence:

1. An AF_XDP zero-copy socket is unbound while some of its TX
   completions have not been polled yet.
2. The interface goes down.
3. otx2_free_hw_resources()->otx2_cleanup_tx_cqes() calls
   xsk_tx_completed(NULL, n).
4. xsk_tx_completed() dereferences the pool and oopses.

The NAPI path in otx2_tx_napi_handler() guards the equivalent call:

	if (sq->xsk_pool)
		otx2_zc_submit_pkts(pfvf, sq->xsk_pool, &xsk_frames, qidx, budget);

Should this check be if (xsk_frames && sq->xsk_pool)?

> +
>  	/* Free CQEs to HW */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
