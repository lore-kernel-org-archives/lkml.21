Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561523;
	b=rfauudJ+lc4FcTu5AXj7JNeH7tPPJMpABVx0i4UFl1hZsCoolpXvHVgf1igBZQSdqSEI
	 kWYgV6WcC45l6ffYcEQbiGXxL94XPUnHtegA1gNUk7yFXRVeiGlkwZqa+0Qt+om6TrnJh
	 5J+bwB9czsW1HtoOvm4R/BDfhR3evaBZ9EcDQ78fha6zJny1A1njWZvgszg68SU899L4g
	 yeDXbncERVCgFISMmp07YdZPXLVLt30sQDvkUZI/B7/4GnmJj3YBXyCXaUv/ehWJPkDHW
	 v9n6eto8+/TLDAYwfcVuGzaKPGxfujBywktv4+8i36EgMsOIFuMi4lU/4X81odZvdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561523;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qh6vf+8/9sn2kjdZ5NFg5CaqEKYHW5uOlkyfOFuy82A=;
	b=0W62t9Rw11HgjU6TxGNsZW0uNih8QCwkK/RNbuJ9oBv1DkJIASrvGd3/G0HXyQYIL3EI
	 gP9TemYMHHc+ldH8/KjtOugrxPPEjPTx9bZG8Kdkmy/yZxIk+/U8g2vVGi8w09XFGHMK8
	 SR8HUmbwuEdO48XLitJNhOVJWAhVyBY1MEd03rpQ0nxKT6wS0uaTOOCFFcZ2bK8osuIQH
	 2mqMcxA5YH6S6xb/HfVAvysXpnQ4V1a/oUozyTi2owowxUXZKTVTCcFWWJJgTsPcIinXr
	 LokoMh1whbhOjXDRshFR1vs7l3RMMNphst/8fJqUHTypSYjMyUmqkOp96jo5A1tp26g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h484XAFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1800D606A331;
	Fri, 18 Dec 2026 02:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h484XAFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECBFC1F000DC;
	Fri, 18 Dec 2026 02:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561522;
	bh=qh6vf+8/9sn2kjdZ5NFg5CaqEKYHW5uOlkyfOFuy82A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h484XAFMAK5DNvWs/0Vz+Yz2G1kcTdeiWnWqIHJDY92oUKjX7dP/0pIP1gwPjQ7UK
	 MbPziD1BijXRTM3Wzd778rGmKyek4ELIy2muGoMa0+pqgUvqQbPcWNBJiCZiAwUV2j
	 j5GorNC4Yq8lTdwT5Iw9cOHlYBrpVKBQ0dwgfhmVd5YTPr9I4B1qsc2tpAqDBGouko
	 4FZ75ATeMNwOVamUm5C2VVMxypQycexML7JRwR/xsBpugkFdT3L1fUMj6i5O/GTb4g
	 tb8ZlmAWUGF5I4bXftLK3/0jPL4SrccthgyhNE+hPD/69cxIJDM7HcyDkQmvbMzEG8
	 mDUihCL50mVBw==
Subject: Re: [PATCH net 5/5] octeontx2-pf: unregister the RX queue XDP info
 only if it is registered
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sumang@marvell.com
Date: Fri, 18 Dec 2026 02:38:41 +0000
Message-ID: <179756152155.3147.4539129488504550619@kernel.org>
In-Reply-To: <20261214233809.55946-6-nshettyj@marvell.com>
References: <20261214233809.55946-6-nshettyj@marvell.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch keeps the root cause its own commit message names and
  only hides the second-unregister symptom.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but it sits in
  the exact sequence the patch addresses: XSK pool disable on a live…

--

octeontx2-pf: unregister the RX queue XDP info only if it is registered

This commit makes otx2_cleanup_rx_cqes() call xdp_rxq_info_unreg() only
when the rxq is still registered. The goal is to avoid the "Missing
register, driver bug" WARN when the interface is stopped after an XSK pool
enable or disable. It also drops the separate
xdp_rxq_info_unreg_mem_model() call and removes the unused xsk_zc_en field.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> index 144b7022937dd..b6b94578f9480 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> @@ -1293,12 +1293,8 @@ void otx2_cleanup_rx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq, int q
>  	pool_id = otx2_get_pool_idx(pfvf, AURA_NIX_RQ, qidx);
>  	pool = &pfvf->qset.pool[pool_id];
>  
> -	if (pfvf->xdp_prog) {
> -		if (pool->page_pool)
> -			xdp_rxq_info_unreg_mem_model(&cq->xdp_rxq);
> -
> +	if (xdp_rxq_info_is_reg(&cq->xdp_rxq))
>  		xdp_rxq_info_unreg(&cq->xdp_rxq);
> -	}

[Severity: High]
The commit message says the cause is the unregister on a live queue from
otx2_xsk_pool_enable() and otx2_xsk_pool_disable(). Does this guard fix
that cause, or does it only hide the WARN from the second unregister?

On a running interface the XSK path still gets here:

otx2_xsk_pool_setup()
  otx2_xsk_pool_enable() / otx2_xsk_pool_disable()
    otx2_clean_up_rq()
      otx2_cleanup_rx_cqes()
        xdp_rxq_info_unreg()

xdp_rxq_info_unreg() sets xdp_rxq->dev to NULL. It also resets the mem
model to type 0 (MEM_TYPE_PAGE_SHARED).

When this happens, NAPI is still enabled, the CQ interrupt is still armed
and the RQ context is still enabled. The RQ is only disabled afterwards,
by otx2_xsk_ctx_disable() in otx2_clean_up_rq(). Then
otx2_xsk_pool_enable() kicks NAPI again:

	set_bit(qidx, pf->af_xdp_zc_qidx);
	otx2_clean_up_rq(pf, qidx);
	...
	return otx2_xsk_wakeup(pf->netdev, qidx, XDP_WAKEUP_RX);

The rxq is only registered again in otx2_cq_init(), which runs only from
otx2_open(). That means otx2_xdp_rcv_pkt_handler() can keep running on
this queue with an unregistered rxq:

	xdp_init_buff(&xdp, pfvf->rbsize, &cq->xdp_rxq);

Can an XDP program that reads ctx->ingress_ifindex oops here?
xdp_convert_ctx_access() turns that read into rxq->dev->ifindex with no
NULL check.

XDP_TX and XDP_REDIRECT frames would also carry the reset PAGE_SHARED mem
type. Would page_pool pages then be returned through the wrong free path?

Nothing serializes this function against otx2_rx_napi_handler(): there is
no napi_disable() and no shared lock. Both update cq->cq_head and
cq->pend_cqe through otx2_nix_cq_op_status(), and the drain loop here does
not mark CQEs as consumed.

Can the same CQE be handled twice? One context could free it here through
otx2_free_bufs() while NAPI passes it to the stack or to XDP, and both
would then write NIX_LF_CQ_OP_DOOR.

For comparison, otx2_free_hw_resources() disables the RQs before it
dequeues CQEs:

	/* Disable RQs */
	otx2_ctx_disable(mbox, NIX_AQ_CTYPE_RQ, false);

	/*Dequeue all CQEs */
	for (qidx = 0; qidx < qset->cq_cnt; qidx++) {

The live-queue teardown itself comes from efabce290151. Instead of making
the later unregister conditional, could the XSK path skip the rxq
unregister entirely? Another option would be to quiesce NAPI and the RQ
first, then register the rxq again afterwards.

[Severity: Critical]
This is a pre-existing issue, not one added by this patch. It sits in the
same sequence the patch addresses: XSK pool disable on a live queue,
followed by interface stop. Before this patch the stop path hit the WARN
first; now it goes straight to this problem.

If the interface was opened with an XSK pool on qidx, otx2_pool_aq_init()
sets pool->xsk_pool, and refills store xsk xdp_buffs in pool->xdp[].

otx2_xsk_pool_disable() only clears sq->xsk_pool and calls
otx2_clean_up_rq(). The aura drain there does nothing for xsk buffers:

otx2_free_bufs() {
	...
	} else if (pool->xsk_pool) {
		/* Note: No way of identifying xdp_buff */
	} else {
	...
}

So pool->xsk_pool and pool->xdp[] still point into the AF_XDP buffer
pool. As soon as ndo_bpf returns, xp_release_deferred() calls
xdp_put_umem() and xp_destroy(), which kvfree pool->heads and the pool.

A later otx2_stop() (ifdown, or XDP detach through otx2_xdp_setup())
then reaches this:

otx2_free_hw_resources()
  otx2_free_aura_ptr(pf, AURA_NIX_RQ)

		for (idx = 0; idx < pool->xdp_top; idx++) {
			if (!pool->xdp[idx])
				continue;

			xsk_buff_free(pool->xdp[idx]);
			pool->xdp[idx] = NULL;
		}

Does xsk_buff_free() here read xskb->pool from the freed heads memory and
write into the freed pool's free_heads[] array?

A refill between the pool disable and the stop has a similar problem.
__otx2_alloc_rbuf() still sees pool->xsk_pool:

	if (pool->xsk_pool)
		return otx2_xsk_pool_alloc_buf(pfvf, pool, dma, idx);

Should otx2_xsk_pool_disable() free the pool->xdp[] buffers and clear
qset.pool[qidx].xsk_pool before it returns?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
