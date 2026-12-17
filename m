Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531517;
	b=xJPRvOH/vUUZCfe5nYnStrt3FLsxiwEuRVqKgIzQWY5Nc2C9ZMKPXiRf1co2OVZ4RCg+
	 N0Ey2Kb5b0ruD0wwxWJBDUWez79po7bTG9b59RtQvtSi4mBNzXq85BAWJDOA3oukhArYc
	 O11miVfMrz3Sna2heFPPjB1XYFXIt3gO/MdNlIt2fKsVFd5OvtWO/8ZSiSS4pnBtdGyYY
	 shnG3P1zF+nk2ZDI4pMYwJ2moPTV3qKPNBEQeWhXI4UCLICyORa25I8p/QUteVO+UCOw3
	 QYwLfRdBRYNmGj/TaXSvzlMxHsQRobrxScRU6oVUo0yiCFuDgdDrsnZJba3GAGzTeTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531517;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OSxUQbfZsHqn33nzMhrrEgBH2b22jE9wICVah6NhsWc=;
	b=BbAwblltjF/trK72yhx92JmYW6NyiqMmGTq/cPIA5Rr/aSfg32GIbGjBi9XR1Lr1ELUr
	 HpBcsfXq/KvcK3hB7PzbnvOXx8uA0Ao08Cxd2e/kGB8k1BkG1j9Bgik1z66GBWE/7IzF2
	 7xhvJHxeYKLtj3zDO2UfqY5uVC4BJyiL6HMXCEKl6mIBc1DaadRe5rdCmdx3lHVSs/iVn
	 JNRymRMud4rnnBIE0o9uyyPxXgS77uKnlhQa9WAZLusCVtOsDIbK6deT3GnLsEAUUvWdF
	 tglpc7LwgO75yO8hPTFjhs9VT4Kn6eSUgiIUh0h4X/98wJmz98KxZl1s6yfWCoU1LgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkasEbdP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CE9606A31D;
	Thu, 17 Dec 2026 18:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkasEbdP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 331501F000D9;
	Thu, 17 Dec 2026 18:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531517;
	bh=OSxUQbfZsHqn33nzMhrrEgBH2b22jE9wICVah6NhsWc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DkasEbdPRn6lqyYfnDU3yeXpW4ikXhW4N3m++PcEr5WXYDMxXEM5U3VunaGNYXorV
	 dnQ5Idx/BwS6YHYYBLRSv0kuArRAIfdiQ2WmbKzFAFjwXFoxSV/URvp07tjz0anwyT
	 MoM+e+9xNFQof5i+jhbyTU0c5LDAmRtRJLqNvuJ3gjdTRopraYPwm0T7Z3E0sRNYfO
	 9eerkxy1uKry9BtPyka9gTvTF+U8D6w9zqnWwbsZvQvDv/lSzND8UpexPeBDF8gEGt
	 t0d+O0+vg/rERIwpCzLuscWeBIHJ8O7gZGQs8uGJnFNCGrQ6c92IyKP4qOk1b2t2yc
	 EqKUj7m+sBudw==
Subject: Re: [PATCH net-next 2/2] octeontx2-pf: handle XDP prog attach and XSK
 pool enable/disable in any order
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me
Date: Thu, 17 Dec 2026 18:18:35 +0000
Message-ID: <179753151575.3147.18048799019302233800@kernel.org>
In-Reply-To: <20261215001650.323570-3-nshettyj@marvell.com>
References: <20261215001650.323570-3-nshettyj@marvell.com>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] Every bind or unbind of an XSK pool while an XDP program is
  loaded now runs a full otx2_stop(), which tears down every live zero-…
- [High] The patch leans on otx2_stop()/otx2_open() to "set up ... XDP
  send queues again for the new pool type".
- [Medium] In otx2_xsk_pool_enable() (otx2_xsk.c:51-63), when the
  interface is up and an XDP program is loaded, the code calls…
- [Medium] Now that every XSK bind and unbind runs a full otx2_stop(),
  otx2_xsk_wakeup() races with interface teardown for every other live…
- [Low] Several pool-related errors in the octeontx2 driver came in with
  commit efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support").
- [Low] When the XSK fill ring cannot supply every RQ buffer,
  otx2_rq_aura_pool_init() (otx2_common.c:1659-1665) stores the…

--

octeontx2-pf: handle XDP prog attach and XSK pool enable/disable in any order

This commit allows an XDP program to be attached and an AF_XDP pool to be
bound or unbound in any order. Zero-copy is active only when both are
present. If the interface is up and a program is loaded, pool enable and
disable now run a full otx2_stop()/otx2_open(). RQ setup now tolerates a
short fill ring, and NAPI is kicked at the end of otx2_open().

> Add support for attaching an XDP program and enabling or disabling an
> AF_XDP pool in any order. A queue runs in zero-copy mode only when an
> AF_XDP pool is bound to it and an XDP program is loaded.

[Severity: Low]
This isn't a bug, but is this new support, or a fix for problems that
came in with commit efabce290151 ("octeontx2-pf: AF_XDP zero copy receive
support")?

The code being removed has these failures:

- Binding a pool with the interface up and a program loaded went through
  otx2_clean_up_rq()->otx2_xsk_ctx_disable(). That wrote ena=0 to the RQ,
  aura and pool contexts and nothing turned them back on, so the queue
  stayed dead.

- otx2_xsk_pool_disable() disabled the RQ and then put it back into RSS
  with otx2_set_rss_table(), so flows were steered to a disabled RQ.

- otx2_xsk_pool_disable() always did sq = &pf->qset.sq[...];
  sq->xsk_pool = NULL. qset->sq is NULL after otx2_stop(), so closing an
  AF_XDP socket after ifdown could oops via
  xp_release_deferred()->xp_disable_drv_zc()->ndo_bpf.

- An unfilled fill ring made otx2_open() fail with -ENOMEM, and
  otx2_xdp_setup() ignored that error.

Would it make sense to add a Fixes: tag and describe these failures in the
commit message, so stable picks this up?

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> index 7e8f7519830fb..5c205373da692 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c

[ ... ]

> @@ -1652,11 +1653,16 @@ int otx2_rq_aura_pool_init(struct otx2_nic *pfvf)
>  		for (ptr = 0; ptr < num_ptrs; ptr++) {
>  			err = otx2_alloc_rbuf(pfvf, pool, &bufptr, pool_id, ptr);
>  			if (err) {
> -				if (pool->xsk_pool) {
> -					while (ptr)
> -						xsk_buff_free(pool->xdp[--ptr]);
> -				}
> -				return -ENOMEM;
> +				if (!pool->xsk_pool)
> +					return -ENOMEM;
> +
> +				refill = min_t(u32, num_ptrs - ptr, U16_MAX);
> +				if (refill < num_ptrs - ptr)
> +					netdev_warn(pfvf->netdev,
> +						    "RQ %d: %d buffers missing, refilling at most %u\n",
> +						    pool_id, num_ptrs - ptr, refill);
> +				pfvf->qset.cq[pool_id].pool_ptrs = refill;
> +				break;

[Severity: Low]
cq->pool_ptrs is a u16, so refill is clamped to U16_MAX. ethtool -G
accepts RX rings of 64K and larger (rx_max_pending allows up to 1M), so
the shortfall can be more than 65535.

Does anything ever post the part above the clamp? NAPI refill in
otx2_refill_pool_ptrs()/cn10k_refill_pool_ptrs() posts only pool_ptrs
buffers, and after that it only replaces consumed ones. The aura was set
up with count = limit = num_ptrs.

As far as I can tell, the remainder stays unposted for the life of the RQ.
That doesn't match "let NAPI refill the rest" in the commit message.

The practical impact is small. XSK with rqe_cnt >= 64K already has
problems from the u16 xdp_cnt and xdp_top fields in struct otx2_pool.

>  			}
>  
>  			pfvf->hw_ops->aura_freeptr(pfvf, pool_id,

[ ... ]

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
> index ba10480523229..04e7f4a20aadc 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c

[ ... ]

> @@ -130,30 +47,50 @@ int otx2_xsk_pool_enable(struct otx2_nic *pf, struct xsk_buff_pool *pool, u16 qi
>  		return err;
>  
>  	set_bit(qidx, pf->af_xdp_zc_qidx);
> -	otx2_clean_up_rq(pf, qidx);
> -	/* Reconfigure RSS table as 'qidx' cannot be part of RSS now */
> -	otx2_set_rss_table(pf, DEFAULT_RSS_CONTEXT_GROUP, NULL);
> -	/* Kick start the NAPI context so that receiving will start */
> -	return otx2_xsk_wakeup(pf->netdev, qidx, XDP_WAKEUP_RX);
> +
> +	if (!(pf->flags & OTX2_FLAG_INTF_DOWN) && pf->xdp_prog) {
> +		otx2_stop(pf->netdev);
> +		err = otx2_open(pf->netdev);

[Severity: Critical]
This tears down every RQ, including other queues whose AF_XDP sockets are
still open. Can the teardown return an XSK buffer to the pool while
userspace still owns it?

otx2_stop()->otx2_free_hw_resources()->otx2_free_aura_ptr() frees every
non-NULL slot up to xdp_cnt:

otx2_free_aura_ptr() {
    ...
		for (idx = 0 ; idx < pool->xdp_cnt; idx++) {
			if (!pool->xdp[idx])
				continue;

			xsk_buff_free(pool->xdp[idx]);
		}
    ...
}

The RX path takes buffers without clearing the slot:

otx2_xdp_rcv_pkt_handler() {
    ...
	if (pool->xsk_pool) {
		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
    ...
}

Sometimes the refill deficit is non-zero, for example when the fill ring
lags, which this patch now allows on purpose. Then the slots between
xdp_top and xdp_cnt still point to buffers already handed off: redirected
to the user RX ring, dropped, or queued for XDP_TX. The extra
xsk_buff_free() puts these buffers back on pool->free_list.

The next otx2_open()->otx2_rq_aura_pool_init()->xsk_buff_alloc() takes from
free_list first and posts that chunk to the NIC. Could the hardware then
DMA into a frame the application is still reading? In unaligned mode,
could duplicates also be pushed into free_heads[] past heads_cnt?

otx2_free_aura_ptr() already behaved this way before this patch. However,
a bind or unbind on one queue never used to tear down other queues. Now
every bind, and every socket close through xp_release_deferred(), reaches
this code for all live zero-copy queues.

> +		if (err) {
> +			netdev_err(pf->netdev,
> +				   "Failed to reopen interface after binding XSK pool on queue %u: %d, interface is down\n",
> +				   qidx, err);
> +			clear_bit(qidx, pf->af_xdp_zc_qidx);
> +			xsk_pool_dma_unmap(pool, DMA_ATTR_SKIP_CPU_SYNC |
> +					   DMA_ATTR_WEAK_ORDERING);
> +			return err;
> +		}

[Severity: Medium]
Suppose otx2_open() fails here, for example on an allocation, mbox or
request_irq failure. All hardware resources are freed and
OTX2_FLAG_INTF_DOWN stays set, but netif_running() is still true. Should
this path try to reopen the interface in its previous non-zero-copy
configuration?

The failure also looks hidden from userspace. In xp_assign_dev():

err_unreg_pool:
	if (!force_zc)
		err = 0; /* fallback to copy mode */

So a bind without XDP_ZEROCOPY succeeds in copy mode. Meanwhile every queue
on the port, including normal stack traffic, stays down until someone
cycles the link by hand.

otx2_xsk_pool_disable() and otx2_xdp_setup() use the same stop/open
pattern. Both return 0 and leave the interface down if the reopen fails.
The commit message only mentions a short carrier drop.

> +	}
> +
> +	return 0;
>  }
>  
>  int otx2_xsk_pool_disable(struct otx2_nic *pf, u16 qidx)
>  {
> -	struct net_device *netdev = pf->netdev;
> -	struct xsk_buff_pool *pool;
> -	struct otx2_snd_queue *sq;
> +	struct xsk_buff_pool *xsk_pool;
> +	int err;
>  
> -	pool = xsk_get_pool_from_qid(netdev, qidx);
> -	if (!pool)
> +	xsk_pool = xsk_get_pool_from_qid(pf->netdev, qidx);
> +	if (!xsk_pool)
>  		return -EINVAL;
>  
> -	sq = &pf->qset.sq[qidx + pf->hw.tx_queues];
> -	sq->xsk_pool = NULL;
> -	otx2_clean_up_rq(pf, qidx);

[Severity: High]
With this removed, only otx2_open()->otx2_sq_init() sets up the XDP SQ
xsk_pool. Does otx2_sq_init() attach the pool to the right SQ?

otx2_sq_init() {
    ...
	/* Attach XSK_BUFF_POOL to XDP queue */
	if (qidx > pfvf->hw.xdp_queues)
		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.xdp_queues));
    ...
}

Here xdp_queues equals rx_queues. The datapath, however, puts the XDP SQ
for RX queue q at sq[tx_queues + q]:

otx2_xdp_rcv_pkt_handler() {
    ...
	case XDP_TX:
		qidx += pfvf->hw.tx_queues;
    ...
}

otx2_tx_napi_handler() {
    ...
	qidx = cq->cq_idx - pfvf->hw.rx_queues;
	sq = &pfvf->qset.sq[qidx];
    ...
}

In the default case tx_queues == rx_queues == N, so queue 0's XDP SQ is
sq[N]. N > N is false, so that SQ never gets an xsk_pool. Would zero-copy
TX on queue 0 then never send anything?

With tx_queues != rx_queues (for example ethtool -L rx 4 tx 8), sq[5..7]
are regular stack TX SQs, yet they would get the pools for queues 1..3.
The real XDP SQs, sq[8..11], would look up pools for queues 4..7, which
don't exist.

otx2_tx_napi_handler() would then push AF_XDP descriptors onto a stack SQ
via otx2_xsk_sq_append_pkt(). Nothing serialises that against
ndo_start_xmit on the same SQ. Can that corrupt the SQ ring?

The condition was already there before this patch. However, the commit
message says stop/open "sets up the pools, auras, RQs and XDP send queues
again for the new pool type", and that is now the only setup path.

[ ... ]

> @@ -178,6 +115,9 @@ int otx2_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
>  	if (queue_id >= pf->hw.rx_queues || queue_id >= pf->hw.tx_queues)
>  		return -EINVAL;
>  
> +	if (!otx2_xsk_zc_active(pf, queue_id))
> +		return -EINVAL;
> +
>  	cq_poll = &qset->napi[queue_id];
>  	if (!cq_poll)
>  		return -EINVAL;

[Severity: Medium]
Every bind and unbind now runs otx2_stop(). Can otx2_xsk_wakeup(), called
from another live socket, race with that teardown?

xsk_sendmsg(), xsk_recvmsg() and xsk_poll() call ndo_xsk_wakeup() under
rcu_read_lock() only. The OTX2_FLAG_INTF_DOWN and otx2_xsk_zc_active()
checks take no lock, and they are followed by:

	if (!napi_if_scheduled_mark_missed(&cq_poll->napi)) {
		otx2_write64(pf, NIX_LF_CINTX_ENA_W1S(cq_poll->cint_idx), BIT_ULL(0));
		otx2_write64(pf, NIX_LF_CINTX_INT_W1S(cq_poll->cint_idx), BIT_ULL(0));
	}

A caller could pass the INTF_DOWN check and then be delayed, for example
by preemption inside its RCU section. If it resumes after otx2_stop() has
done NIX_LF_CINTX_ENA_W1C, synchronize_irq() and napi_synchronize() for
each CINT, it can re-enable and raise the interrupt.

At that point the IRQ is still requested and NAPI is still enabled.
otx2_cq_intr_handler() calls napi_schedule_irqoff() without checking
INTF_DOWN.

Could otx2_napi_handler() then run alongside otx2_free_hw_resources()?
That function cleans CQEs, frees the CQE rings in otx2_free_cq_res() and
frees qset.pool in otx2_aura_pool_free().

The kfree of qset->napi itself looks safe, because netif_napi_del() calls
synchronize_net() first. The same window also existed for ifdown and XDP
program changes. With this patch, though, every bind and every deferred
socket release can trigger it.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215001650.323570-1-nshettyj%40marvell.com
