Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561520;
	b=30C+OuuGiG/p43yXnin13sSjMcJkliA7sTRJ7RN+7Jsnin9S7BStIWn3olsLx1KAg5Pw
	 3vuAosNnAW3QnKZK+/IUHiBmcCDD66EYJEsHHpUBYvIffRY+bHB/TZvze4rR8EqyDk7tC
	 JwVhaF6x/7pucmQWRyilKDDckiGWwPllnzL520/76qMxUYRflb3wm2UaOVRp3ad87kUac
	 u5yEHtzpt9WN072pP4CES9/W+aOFBFvQRbbyn99q74PYNuYM5ajyBTWavBPry1bQLSIkI
	 Uj7UeN0/9iS296Wmxz3n6/tTrgFD4w7a6DEljULj7MG/Tjc3wu0PiPnIzl3SQdoxXLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561520;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BYOGmiqzC1y+Q7V5DSatqMNGnR0IGhiI+dDPEASfwnw=;
	b=yuw+Z72HM4nRwkyhbqROBkzP+MgVmSzf41etxH/Ki9qOmV7Ef5aiOSO8PEplvhUWIJXE
	 Sl7JyCFHDrgi4tJvnlA9L8Hut1y51iYPt9duYJPyg8ObgUJ7ywch9primdq7Wx4W1o7Dn
	 fakD1s1d5yksmjorWVIgxz8K5JJiE5nty5yzXwRDFQ9fMuQSexj7xE5NPZE3DNKoKXfjF
	 cOVrSYYUO8SE60eGT3ELssYfvGhb3kDLJa9qZPzDWgp2Z0o8CKI4TfcmSKtoTQV3uedU4
	 tI2gANWPURlUSci/awvQztFiDeuRtHCVWnZXFgjUFEEw3P7AHC6Tx/bHLx+v1Zfrsdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ8Amuxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB3606A696;
	Fri, 18 Dec 2026 02:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJ8Amuxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED45A1F000D9;
	Fri, 18 Dec 2026 02:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561519;
	bh=BYOGmiqzC1y+Q7V5DSatqMNGnR0IGhiI+dDPEASfwnw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GJ8AmuxdP7Gkfp0PudxsQ5LVCcDdNjhtYlVMQeUkxlayL3ZQ0Lrjmx5NTpIw9W0It
	 V9ZYZ9vcuEuzYzkGoAzU9x3svPfSp0Qt4KLyljAUZKUBPbh5rXXQqGN4VLRSLTqqBv
	 8itPM8hEkXLXTCEFWqI9z79K9Oi6tZ3RY1S+JseX5at/fcA7tec0YlWhrJcwuNoMCF
	 B5RD0rYMxEGLiTSH3hcvbLC4g0N1hCElsHbZSxViUs8A9y7vX3TPSjR7j2f3+ewIeG
	 GIWKJEvq+gfVwh4R2VrKtsMpUrN8ypUyp9JyNbYtngRaeB3AdXJPIHF/pJsEJ1cBOo
	 gfKaj7ELNGF8g==
Subject:
 Re: [PATCH net 3/5] octeontx2-pf: do not free consumed XSK buffers twice
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, sgoutham@marvell.com,
 gakula@marvell.com, rkannoth@marvell.com, sbhatta@marvell.com,
 bbhushan2@marvell.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 sdf@fomichev.me, sumang@marvell.com
Date: Fri, 18 Dec 2026 02:38:38 +0000
Message-ID: <179756151855.3147.18426988990656778053@kernel.org>
In-Reply-To: <20261214233809.55946-4-nshettyj@marvell.com>
References: <20261214233809.55946-4-nshettyj@marvell.com>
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

Critical: 0 (2) · High: 1 (3) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new teardown loop in otx2_free_aura_ptr() runs to
  pool->xdp_top and writes pool->xdp[idx] = NULL…

Pre-existing issues:
- [Critical] If the XSK pool is disabled while the interface is up, the
  driver keeps pointers into the freed pool, and the patched teardown…
- [Critical] In zero-copy mode, otx2_xdp_rcv_pkt_handler() pops xsk_buff,
  runs the XDP program on it, and jumps to handle_xdp_verdict…
- [High] On a zero-copy RQ, otx2_xdp_rcv_pkt_handler() picks the receive
  buffer by its position on the software stack…
- [High] NULL pointer dereference in otx2_free_aura_ptr() on the
  otx2_init_hw_resources() error path.
- [High] Nothing stops NAPI while otx2_free_aura_ptr() reads and resets
  pool->xdp_top and pool->xdp[].

--

octeontx2-pf: do not free consumed XSK buffers twice

This commit changes the XSK buffer teardown loop in otx2_free_aura_ptr().
It now frees only the pool->xdp[] slots below xdp_top instead of all
xdp_cnt slots, clears each freed slot, and resets xdp_top afterwards. The
goal is to avoid freeing buffers the RX handler already consumed.

> The RX buffers of a zero-copy RQ are tracked in pool->xdp[], used as a
> stack. The RX handler pops a slot with --xdp_top without clearing it and
> then frees the buffer or hands it to the socket.

[Severity: Critical]
This is a pre-existing issue, but is this description accurate for every
verdict in otx2_xdp_rcv_pkt_handler()?

In zero-copy mode the handler pops xsk_buff and jumps straight to the
verdict switch. That skips xdp_init_buff() and xdp_prepare_buff() on the
local struct xdp_buff xdp:

	if (pool->xsk_pool) {
		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
		...
		act = bpf_prog_run_xdp(prog, xsk_buff);
		goto handle_xdp_verdict;
	}

The verdict code then uses the uninitialized local:

	case XDP_PASS:
		*metasize = xdp.data - xdp.data_meta;
		break;
	case XDP_TX:
		...
		xdpf = xdp_convert_buff_to_frame(&xdp);

For XDP_TX, xdp_convert_buff_to_frame() reads xdp->rxq and writes a
struct xdp_frame at xdp->data_hard_start. Both are uninitialized stack
values, and this happens in NAPI context.

For XDP_PASS, a garbage metasize is later passed to skb_metadata_set().
The UMEM frame is attached to an skb, and xsk_buff is never freed or
delivered.

For a failed XDP_REDIRECT, the handler returns false without calling
xsk_buff_free().

Before this patch, the xdp_cnt teardown loop at least reclaimed these
popped but dropped buffers. With the new idx < xdp_top bound, are they now
leaked for good? This doesn't look to be addressed later in the series
either.

[Severity: High]
This isn't a bug introduced by this patch, but does the stack order match
the buffers the hardware actually used?

otx2_xdp_rcv_pkt_handler() picks the buffer by its position on the stack
and never looks at cqe->sg.seg_addr:

	xsk_buff = pool->xdp[--cq->rbpool->xdp_top];

At the end of each NAPI poll, otx2_napi_handler() refills by pushing onto
the same stack top:

	if (rx_cq && rx_cq->pool_ptrs)
		filled_cnt = pfvf->hw_ops->refill_pool_ptrs(pfvf, rx_cq);

Meanwhile otx2_rx_napi_handler() can stop at the budget or at the
pend_cqe snapshot, with CQEs still pending for older buffers.

For example, CQE1 for b9 pops xdp[9] = b9. Refill pushes c0 into xdp[9]
and frees c0 to the aura. In the next poll, CQE2 pops xdp[9] = c0, even
though the NIX wrote its packet into b8 before c0 was in the aura.

c0 holds no packet data, but it is given to the BPF program and the socket
(or freed) while it is still posted in the NPA aura. b8 stays on the stack
as if the hardware still owned it.

Can the NIX then DMA into c0 while user space owns it? If so,
xdp[0..xdp_top) does not reflect which frames the hardware owns, and the
new teardown loop relies on exactly that. This dates back to the original
zero-copy RX support and doesn't look to be fixed later in the series.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> index fa0413b08f695..a8d4848595369 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
> @@ -1332,12 +1332,14 @@ void otx2_free_aura_ptr(struct otx2_nic *pfvf, int type)
>  			iova = otx2_aura_allocptr(pfvf, pool_id);
>  		}
>  
> -		for (idx = 0 ; idx < pool->xdp_cnt; idx++) {
> +		for (idx = 0; idx < pool->xdp_top; idx++) {

[Severity: High]
Can xdp_top end up larger than xdp_cnt here?

otx2_pool_aq_init() allocates pool->xdp[] with exactly xdp_cnt entries.
The push in otx2_xsk_pool_alloc_buf() has no bound check:

	pool->xdp[pool->xdp_top++] = xdp;

After the initial fill, xdp_top already equals xdp_cnt, so any extra push
moves it past the end of the array.

The RX path seems to allow extra pushes in at least two ways.

First, when a zero-copy redirect fails in otx2_xdp_rcv_pkt_handler() (for
example with -ENOBUFS because the AF_XDP RX ring is full), one slot is
popped but cq->pool_ptrs is incremented twice:

	case XDP_REDIRECT:
		cq->pool_ptrs++;
		if (xsk_buff) {
			err = xdp_do_redirect(pfvf->netdev, xsk_buff, prog);
			...
			return false;
		}

otx2_rcv_pkt_handler() then falls through to the skb path:

			if (otx2_skb_add_frag(pfvf, skb, *seg_addr,
					      seg_size[seg], parse, cq->cq_idx))
				cq->pool_ptrs++;

Second, when the RQ has an xsk_pool but pfvf->xdp_prog is NULL (for
example after the XDP program is detached while the socket stays bound),
otx2_xdp_rcv_pkt_handler() is skipped entirely. Nothing is popped, but
every refill still pushes.

The old loop was bounded by the array size. With the new bound, wouldn't
this loop read past the end of the devm-allocated pool->xdp[], pass those
values to xsk_buff_free(), and then write NULL into adjacent heap memory
through the new assignment below?

Would it make sense to clamp the bound to min(pool->xdp_top,
pool->xdp_cnt), and also fix the push accounting in the RX path?

[Severity: High]
This is a pre-existing issue, but can pfvf->qset.pool be NULL when this
loop runs from the otx2_init_hw_resources() error path?

If otx2_sq_aura_pool_init() fails at its fail label, it calls
otx2_aura_pool_free():

fail:
	otx2_mbox_reset(&pfvf->mbox.mbox, 0);
	otx2_aura_pool_free(pfvf);
	return err;

which ends with:

	devm_kfree(pfvf->dev, pfvf->qset.pool);
	pfvf->qset.pool = NULL;

otx2_init_hw_resources() then jumps to:

err_free_rq_ptrs:
	otx2_free_aura_ptr(pf, AURA_NIX_RQ);

otx2_free_aura_ptr() computes pool = &pfvf->qset.pool[pool_id] from the
NULL base without a check.

The RQ auras are still filled at that point, so otx2_free_bufs()
dereferences pool->page_pool. Even with an empty aura, this loop reads
pool->xdp_top through the NULL pointer.

The fail label is reached during otx2_open() when otx2_aura_init(),
otx2_pool_init() or otx2_sync_mbox_msg() fails.

>  			if (!pool->xdp[idx])
>  				continue;
>  
>  			xsk_buff_free(pool->xdp[idx]);

[Severity: Critical]
This is a pre-existing issue, but can pool->xdp[] still point into a freed
xsk_buff_pool here if the socket was closed while the interface was up?

On socket release the XSK core runs
xp_release_deferred()->xp_clear_dev()->ndo_bpf(XDP_SETUP_XSK_POOL, NULL).
That reaches otx2_xsk_pool_disable()->otx2_clean_up_rq().

otx2_clean_up_rq() drains the CQEs and the aura through otx2_free_bufs(),
which does nothing for XSK pools:

	} else if (pool->xsk_pool) {
		/* Note: No way of identifying xdp_buff */

It never calls xsk_buff_free() on pool->xdp[0..xdp_top). It also leaves
pool->xdp[], pool->xdp_top and pool->xsk_pool unchanged.

The core then calls xp_destroy(), which frees the memory the xdp_buff
pointers live in:

	kvfree(pool->tx_descs);
	kvfree(pool->heads);
	kvfree(pool);

The next otx2_stop() (an ifdown, or an XDP attach or detach through
otx2_xdp_setup()) goes through
otx2_free_hw_resources()->otx2_free_aura_ptr() and reaches this loop.
Wouldn't xsk_buff_free() then do list_add() and free_list_cnt++ on the
freed heads array and pool?

NAPI could also use the stale pool->xsk_pool between the disable and the
stop, through xsk_buff_alloc() in refill or through
xsk_set_rx_need_wakeup().

The later patches in this series (RQ buffer sizing, xdp_rxq_info
unregister) don't appear to change this path.

> +			pool->xdp[idx] = NULL;
>  		}
> +		pool->xdp_top = 0;

[Severity: High]
This is a pre-existing issue, but what keeps NAPI from touching xdp[] and
xdp_top while this loop and this reset run?

otx2_stop() only synchronizes NAPI before it cancels the refill work.
napi_disable() comes after the resources are freed:

		napi_synchronize(&cq_poll->napi);
	...
	for (wrk = 0; wrk < pf->qset.cq_cnt; wrk++)
		cancel_delayed_work_sync(&pf->refill_wrk[wrk].pool_refill_work);
	...
	otx2_free_hw_resources(pf);
	otx2_free_cints(pf, pf->hw.cint_cnt);
	otx2_disable_napi(pf);

otx2_napi_handler() arms the refill work when a refill fails, which is
common in zero-copy mode when the fill ring is empty. If it was armed
before OTX2_FLAG_INTF_DOWN was set, it can fire between napi_synchronize()
and the cancel. otx2_pool_refill_task() then schedules NAPI
unconditionally:

	local_bh_disable();
	napi_schedule(wrk->napi);
	local_bh_enable();

cancel_delayed_work_sync() waits only for the work function, not for the
poll it scheduled.

With threaded NAPI, couldn't that poll pop pool->xdp[--xdp_top] or push
pool->xdp[xdp_top++] while this loop and the plain pool->xdp_top = 0 store
run? A buffer could then be handed to the socket and also freed here.

>  	}
>  }
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214233809.55946-1-nshettyj%40marvell.com
