Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365598;
	b=103VRZGTMXpficdAUVT1u/ZrQIyjoKMbIxSQlIoVMh3iYjSKZpK4pef48QmhVU6reAnt
	 qj2Lj9XVdJ4sfYvM5BQGX2CKiNz1bRANyFfR79jEiEwfkDI2avBY0SFSoq/M1GWxjmmq8
	 fhq87d6bSgeK1oqSBhUpkOTiKwNNLV6LkYZ4yp6Txt+y/fU7/nl/17gsin22ffXQ0eNH3
	 bXUhONrvwoPW+R8hmgzxeo46NPQQWn34QaqLLKGjiyNCCK5N20ZItyR983fkXTPute5MS
	 /mLq7ZpB5FO3ocVM3UdqpvcNTQYlopg9eluLCxGC+oc2SIi16eqwekPqoCPvkuzvHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365598;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NtjnXOPSVQX9jglmwhyvNCr2FLGkRHokAKsJgtgK7/w=;
	b=GSUnFjsQ7J/m/tHw34kpPnRnvv/0Srziwqg3oO+AyCSAXSe45Xk53UP3O5Rkdqfj/H/P
	 N/AoYrNIFxumm9TSRm4c+jQYUB/tDztnay6kbiIfr1TpprKNlCdP+DFHrHG0iF5E390cF
	 5FSz3YeKv5Shan86Rka2dYzGi15xM41cnbN9OcEUFlnUQXCIoXFpCUQ5lJKugzk0FxZ7o
	 2NdI4QTtwk8UQZCNcqrn1eNOzTvpJ+pKChDB2AHD60eJoTD0Ejvn3Z+vLQkfc47Pf7Gl2
	 1IW6BfKu4NfPyCfIN9ujkl2OsmqtFmKGPnWrmmYfaaUrHaatMX1068t5w6nz5YWJrCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVVoWCzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E604606A688;
	Tue, 15 Dec 2026 20:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVVoWCzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7721F01564;
	Tue, 15 Dec 2026 20:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365598;
	bh=NtjnXOPSVQX9jglmwhyvNCr2FLGkRHokAKsJgtgK7/w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hVVoWCzgrE4kGrAjhwGsLPRc5MTc5+BvlzJ1tbH00fFU6kO9tBC2xJgFsbzGt2XR1
	 a8MqSIEhxmPmBd+qnT57QivFK6zNH7aEpGei62EwQbd6TrCVJIV3ADT7IhIeAoXS7O
	 puolegZ6r+rBtaxw2YWDAPu2E7DXD7JDpP9l/W1P2fbfnfQtNAZlcvFvPjSac47pQ5
	 12wzVI2WWo3liuWSWUGcEw9gWxQ4/BdYYgiGpBwby+i6GIel8mrVJp5mvknCEvJD2K
	 u/Xh9lvnzBEknbXit917Y00Z+7zfznkMM701Q3WEpilKX6kpR9M23XZKx61aVX6Kz8
	 jNoFg4BlCQcOw==
Subject: Re: [PATCH net-next v10 6/7] net: macb: implement
 ethtool_ops.get|set_channels()
From: netdev-bot+sashiko@kernel.org
To: theo.lebrun@bootlin.com
Cc: conor.dooley@microchip.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, horms@kernel.org, haokexin@gmail.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, nb@tipi-net.de, pvalerio@redhat.com,
 vladimir.kondratiev@mobileye.com, gregory.clement@bootlin.com,
 benoit.monin@bootlin.com, tawfik.bayouk@mobileye.com,
 thomas.petazzoni@bootlin.com, vineeth.karumanchi@amd.com
Date: Tue, 15 Dec 2026 20:13:16 +0000
Message-ID: <179736559666.3136.2142112115892979567@kernel.org>
In-Reply-To: <20261211-macb-set-channels-v10-6-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-6-c64d63c6c722@bootlin.com>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] After this patch a channel reduction leaves netdev TX queues
  awake that have no ring behind them.
- [Medium] When macb_set_channels() fails after
  macb_context_swap_start(), RX descriptors filled during the quiesce…
- [Low] Two comments touched by this patch no longer match the code.

--

net: macb: implement ethtool_ops.get|set_channels()

This patch moves the queue count into the per-context struct as
ctx->num_queues. It adds bp->max_num_queues and bp->configured_num_queues,
and implements .get_channels/.set_channels. When the interface is running,
the reallocation uses the context swap window, which can now fail and
recover using the old context.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index 1c55fe2e308e2..c0bead8895147 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -504,11 +504,25 @@ static void macb_init_buffers(struct macb *bp)
>  		macb_writel(bp, TBQPH, upper_32_bits(txq->ring_dma));
>  	}
>  
> -	for (q = 0, queue = bp->queues; q < bp->num_queues; ++q, ++queue) {
> -		rxq = &bp->ctx->rxq[q];
> -		txq = &bp->ctx->txq[q];
> -		queue_writel(queue, RBQP, lower_32_bits(rxq->ring_dma));
> -		queue_writel(queue, TBQP, lower_32_bits(txq->ring_dma));
> +	for (q = 0, queue = bp->queues; q < bp->max_num_queues; ++q, ++queue) {
> +		if (q < bp->ctx->num_queues) {
> +			rxq = &bp->ctx->rxq[q];
> +			txq = &bp->ctx->txq[q];
> +			queue_writel(queue, RBQP, lower_32_bits(rxq->ring_dma));
> +			queue_writel(queue, TBQP, lower_32_bits(txq->ring_dma));
> +		} else {
> +			/* macb_set_channels(), which is the only way of writing
> +			 * to bp->configured_num_queues, is only allowed if
> +			 * MACB_CAPS_QUEUE_DISABLE.
> +			 */

[Severity: Low]

This isn't a bug, but is this comment accurate? macb_probe() also writes
bp->configured_num_queues:

	bp->max_num_queues = num_queues;
	bp->configured_num_queues = num_queues;

It looks like the intended meaning is that only macb_set_channels() can
make it smaller than max_num_queues.

The "Disable all interrupts" loop in macb_reset_hw() has a similar mismatch.
It now only covers the active queues:

	/* Disable all interrupts */
	for (q = 0, queue = bp->queues; q < bp->ctx->num_queues; ++q, ++queue) {

The remaining queues are masked only because macb_init_buffers() already
wrote IDR=-1 to them. Could one of these comments mention that dependency?

> +			queue_writel(queue, RBQP, MACB_BIT(QUEUE_DISABLE));
> +			queue_writel(queue, TBQP, MACB_BIT(QUEUE_DISABLE));

[ ... ]

> @@ -3410,16 +3432,28 @@ static void macb_context_swap_end(struct macb *bp,
>  
>  	lockdep_assert_held(&bp->mac_cfg_lock);
>  
> -	/* Swap contexts & give buffer pointers to HW. */
> +	/* Swap contexts & give buffer pointers to HW.
> +	 * !new_ctx means that the swap failed and we keep the old context.
> +	 */
>  
> -	old_ctx = bp->ctx;
> -	WRITE_ONCE(bp->ctx, new_ctx);
> -	wmb(); /* ensure IRQ enabled below read the new context */
> -	macb_init_buffers(bp);
> +	if (new_ctx) {
> +		old_ctx = bp->ctx;
> +		WRITE_ONCE(bp->ctx, new_ctx);
> +		wmb(); /* ensure IRQ enabled below read the new context */
> +
> +		macb_init_buffers(bp);
> +
> +		/* Clear DQL (only on successful context swap). */
> +		for (q = 0; q < bp->max_num_queues; ++q)
> +			netdev_tx_reset_queue(netdev_get_tx_queue(bp->netdev,
> +								  q));
> +	} else {
> +		gem_shuffle_tx_rings(bp);
> +	}
>  
>  	/* Start NAPI, HW Tx/Rx and software Tx. */
>  
> -	for (q = 0, queue = bp->queues; q < bp->num_queues; ++q, ++queue) {
> +	for (q = 0, queue = bp->queues; q < bp->ctx->num_queues; ++q, ++queue) {
>  		napi_enable(&queue->napi_rx);
>  		napi_enable(&queue->napi_tx);
>  	}

[Severity: Medium]

On the failed-swap path, does RX get recovered the way TX does?

RE stays set during macb_quiesce_start() and macb_halt_tx(), so the
hardware can keep filling RX descriptors after napi_disable(). Then
macb_context_swap_start() wipes each active queue's interrupt status:

	for (q = 0, queue = bp->queues; q < bp->ctx->num_queues; ++q, ++queue) {
		queue_writel(queue, IDR, -1);
		queue_readl(queue, ISR);
		macb_queue_isr_clear(bp, queue, -1);
	}

Before this patch the old RX ring was always replaced, so the lost RCOMP
did not matter.

Now macb_set_channels() calls macb_context_swap_end(bp, NULL) when
netif_set_real_num_queues() fails, and the old RX rings are kept. This
branch only shuffles the TX rings and kicks TSTART. napi_enable() does not
schedule a poll, and nothing calls napi_schedule() on napi_rx.

Frames already in the ring would then wait for the next RCOMP. If the ring
filled up during the window, can RX on that queue stall until the next
reconfiguration? RXUBR is only in bp->rx_intr_mask with
MACB_CAPS_NEEDS_RSTONUBR, and versal_config and eyeq5_config don't set it.

Should the !new_ctx branch also schedule napi_rx for each active queue?

[ ... ]

> @@ -4629,6 +4678,78 @@ static int gem_set_rxnfc(struct net_device *netdev, struct ethtool_rxnfc *cmd)

[ ... ]

> +	if (running) {
> +		new_ctx = macb_context_alloc(bp, num_queues, netdev->mtu,
> +					     bp->configured_rx_ring_size,
> +					     bp->configured_tx_ring_size);
> +		if (IS_ERR(new_ctx))
> +			return PTR_ERR(new_ctx);
> +
> +		macb_context_swap_start(bp);
> +	}
> +
> +	ret = netif_set_real_num_queues(bp->netdev, num_queues, num_queues);

[Severity: High]

After a reduction with the interface up, for example from 8 to 2 combined
channels, can macb_start_xmit() still get an skb for one of the disabled
queues?

macb_start_xmit() uses the queue mapping without checking it against
ctx->num_queues:

macb_start_xmit() {
	unsigned int q = skb_get_queue_mapping(skb);
	...
	struct macb_queue *queue = &bp->queues[q];
	struct macb_txq *txq = macb_txq(queue);
	...
}

The new ctx is kzalloc'd and macb_alloc() only fills txq[0..num_queues-1].
So for q >= num_queues, both ctx->txq[q].ring and ctx->txq[q].skb are NULL.

macb_context_swap_end() then calls netif_tx_wake_all_queues(). That loops
over dev->num_tx_queues, not real_num_tx_queues, so queues 2..7 are awake
again. macb_open() (netif_tx_start_all_queues()) and macb_mac_link_up()
(netif_tx_wake_all_queues()) behave the same way.

Some transmit paths keep a queue index chosen before the reduction:

  pktgen_xmit() with clone_skb:
      txq = skb_get_tx_queue(odev, pkt_dev->skb);

  AF_PACKET with PACKET_QDISC_BYPASS:
      dev_direct_xmit(skb, packet_pick_tx_queue(skb));

For both, the only gate is netif_xmit_frozen_or_drv_stopped(txq), which
passes once the queue has been woken. macb_start_xmit()->macb_tx_map() would
then write through macb_tx_skb() and macb_tx_desc(), and both start from
NULL pointers.

Would it work to drop skbs with q >= bp->ctx->num_queues in
macb_start_xmit()? Another option is to wake only the queues below
real_num_tx_queues and keep the rest stopped. Other drivers, such as
bnxt_start_xmit(), bound-check the ring index, and netpoll's
queue_process() re-checks q_index against real_num_tx_queues.

> +	if (ret) {
> +		if (running) {
> +			macb_free(new_ctx);
> +			kfree(new_ctx);
> +			macb_context_swap_end(bp, NULL);
> +		}
> +		return ret;
> +	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-macb-set-channels-v10-0-c64d63c6c722%40bootlin.com
