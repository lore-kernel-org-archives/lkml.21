Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583345;
	b=bkCirsccanDdsNpVmlYR5ycgIitkEfLLFpuLn7hwKKTfcKjKkw31jljl//J4JNchG0gZ
	 B05HLreVVJyz/VfufTZSpHCHXa+4b6WXDNXBEI/FwOmEV/Hvcei0/YRtsGzGwJgS82/Ro
	 UA9azgz2TGAYgSIiMX/AW6ZRgDzxCVX4yMYruNcvVk6dXdsnqU2dHPK2sRBm+Jsdik6iq
	 KDWLgUM9pVHldebX+VxIgp0oFDq52m9L6SKCZrxaotcGob/Kpygy0VrrniRKwRvny0ibB
	 a7DVWvDS8WKdBkp9Fhrf3iG+VmlvbJFIs31b4jt2UCIvH2mSb97piQlmrE0KeOFUEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583345;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ViHaPF3C/v3EJBAPZIL0IQy5e+dKIe+rmBxWLx7OXc4=;
	b=xkuGmgBMBO+zJhJJ/Tl/buT5poyfTTg5PdHlwzsrZlQaqq1sYyWAN1mw8eVL6ujCzN6l
	 CLeyeJEO36LywukC1udQcFTuapTg73vSPwXxWcYtG+BuRr5oX5XU+bZNEhnCj6NzV01ep
	 WdUjRhgwf4tOTa8i4EOD0p4bd/U650Ivxu1j4EyELfzd2Cw75qe8IpPAFlUPIo4nrV4Cv
	 Vx2BE5fwUWz6F9D/qj9jytHYbep7Wc+/HehUv+fmX5+TWpm29+jU8vmUZMcbUM6Z4tBNr
	 6oXRlyGTm/p8Z50JoIjB3h03VF9egtT5Y0cX4wImkgJ7lak6EzQ4VG8kV0OWYVzmR+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJaD1aeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42320606A33D;
	Fri, 18 Dec 2026 08:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJaD1aeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A0751F000DD;
	Fri, 18 Dec 2026 08:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583344;
	bh=ViHaPF3C/v3EJBAPZIL0IQy5e+dKIe+rmBxWLx7OXc4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mJaD1aeHicjTImaTTBO6XswiZlQN27/KHrrTo7mSkxXEjX47Upn2SsS5AKsArMIuC
	 QXI+YSnEpCyIZtkX4g06hvimQehy5abucDxX8MaHvPAxMSBKRTuLXR9JlNiElZYYlM
	 hmHW1W3jIn5I8fI81zQBYbweurDM1p1Oh8+sYn+BUsIx5tq0gFB5PSf6WLUI/qjAKh
	 j8DtVzC4hAPiCFzWgv6cee8ENWbuHlopYqZeMSb1kOi1KB2vfm0LFih+w4/NLh2u58
	 QE9odCDZfn9jGpLSJHH+N9IdjJPzIYeaznnocNkbsqFJEa4vZlrXz/eiar2QzY4uXg
	 Ag/yIRmYMCrIw==
Subject: Re: [PATCH net 2/2] net: nixge: unmap and free in-flight TX skbs on
 ring release
From: netdev-bot+sashiko@kernel.org
To: jbt24@mails.tsinghua.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, mdf@kernel.org,
 linux-kernel@vger.kernel.org
Date: Fri, 18 Dec 2026 08:42:23 +0000
Message-ID: <179758334397.3147.14172582644690157709@kernel.org>
In-Reply-To: <20261214174123.3822696-3-jbt24@mails.tsinghua.edu.cn>
References: <20261214174123.3822696-3-jbt24@mails.tsinghua.edu.cn>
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

Critical: 0 · High: 1 (5) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch adds a loop to nixge_hw_dma_bd_release()
  (drivers/net/ethernet/ni/nixge.c:293-298).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  nixge_start_xmit() leaks TX skbs, and mishandles DMA mappings, on its…
- [High] This problem wasn't introduced by this patch, but
  nixge_check_tx_bd_space() (lines 505-514) decides whether a TX…
- [High] This problem wasn't introduced by this patch, but
  nixge_device_reset() (lines 442-454) only logs a…
- [High] This problem wasn't introduced by this patch, but nixge_stop()
  calls tasklet_kill(&priv->dma_err_tasklet) at line 940 before…
- [High] This problem wasn't introduced by this patch, but the RX side of
  nixge_hw_dma_bd_release() (lines 271-291) and the dma_free_coherent()…

--

net: nixge: unmap and free in-flight TX skbs on ring release

This patch moves nixge_tx_skb_unmap() above nixge_hw_dma_bd_release().
It adds a loop that walks all TX_BD_NUM slots, starting at
priv->tx_bd_ci, and unmaps and frees any TX skbs still recorded in
priv->tx_skb[] before the array is freed. The goal is to stop leaking
in-flight TX skbs and streaming DMA mappings when nixge_stop() runs.

> diff --git a/drivers/net/ethernet/ni/nixge.c b/drivers/net/ethernet/ni/nixge.c
> index 255f649de214e..dcd543b74cb68 100644
> --- a/drivers/net/ethernet/ni/nixge.c
> +++ b/drivers/net/ethernet/ni/nixge.c

[ ... ]

> @@ -271,6 +291,12 @@ static void nixge_hw_dma_bd_release(struct net_device *ndev)
>  	}
>  
>  	if (priv->tx_skb) {
> +		for (i = 0; i < TX_BD_NUM; i++) {
> +			u32 idx = (priv->tx_bd_ci + i) % TX_BD_NUM;
> +
> +			nixge_tx_skb_unmap(priv, &priv->tx_skb[idx]);
> +		}

[Severity: High]
Is the TX DMA engine guaranteed to be stopped by the time this loop runs?

Before nixge_hw_dma_bd_release(), nixge_stop() only clears the
run/stop bit:

nixge_stop() {
    ...
	cr = nixge_dma_read_reg(priv, XAXIDMA_TX_CR_OFFSET);
	nixge_dma_write_reg(priv, XAXIDMA_TX_CR_OFFSET,
			    cr & (~XAXIDMA_CR_RUNSTOP_MASK));

	tasklet_kill(&priv->dma_err_tasklet);

	free_irq(priv->tx_irq, ndev);
	free_irq(priv->rx_irq, ndev);

	nixge_hw_dma_bd_release(ndev);
    ...
}

On AXI DMA, clearing RS only asks the engine to halt. The engine finishes
the transfers already in progress and reports the halt in the status
register later. Nothing here polls XAXIDMA_TX_SR_OFFSET for the halted
bit, and __nixge_device_reset() is not called.

The other TX ring teardown in this driver, nixge_dma_err_handler(),
resets both channels first:

	__nixge_device_reset(lp, XAXIDMA_TX_CR_OFFSET);
	__nixge_device_reset(lp, XAXIDMA_RX_CR_OFFSET);

	for (i = 0; i < TX_BD_NUM; i++) {
		...
		nixge_tx_skb_unmap(lp, tx_skb);

The comment in __nixge_device_reset() says pending transfers "will be
flushed or completed during this reset process".

axienet_dma_stop() in xilinx_axienet_main.c drives the same IP. It waits
for XAXIDMA_SR_HALT_MASK and then resets ("Do a reset to ensure DMA is
really stopped").

Before this patch these in-flight buffers were leaked, so anything MM2S
was still reading stayed valid. With the new loop, could the device read
through an IOVA or swiotlb slot that was just unmapped? Could it read skb
memory that dev_kfree_skb_any() has just freed?

With an IOMMU that would be a DMA fault. Without one, the device could
send reallocated memory onto the wire.

Would a bounded wait for the halted bit, or a __nixge_device_reset() on
both channels, before the release fix this?

The commit message also says:

    In nixge_stop(), the driver stops the TX queue, halts the AXI DMA
    channels, kills dma_err_tasklet, ...

Is "halts" accurate, given that nixge_stop() only clears RUNSTOP and
never confirms the halt?

[Severity: High]
This is a pre-existing issue, but the missing halt also affects the RX
side of nixge_hw_dma_bd_release() and the BD rings themselves.

After nixge_stop() clears RUNSTOP on XAXIDMA_RX_CR_OFFSET, the release
unmaps and frees the RX skbs and frees the rings:

	dma_unmap_single(ndev->dev.parent, phys_addr,
			 NIXGE_MAX_JUMBO_FRAME_SIZE,
			 DMA_FROM_DEVICE);
	...
	dev_kfree_skb(skb);
	...
	dma_free_coherent(ndev->dev.parent,
			  sizeof(*priv->rx_bd_v) * RX_BD_NUM,
			  priv->rx_bd_v,
			  priv->rx_bd_p);

If frames arrive during ifdown, can the S2MM engine still write a
received frame into an RX skb that was just freed?

Can a pending descriptor status write-back land in rx_bd_v or tx_bd_v
after dma_free_coherent()?

The halt-and-reset step suggested above for TX would cover this too.

> +
>  		devm_kfree(ndev->dev.parent, priv->tx_skb);
>  		priv->tx_skb = NULL;
>  	}

[Severity: High]
This is a pre-existing issue, but with this loop there are now two
teardown callers of nixge_tx_skb_unmap() on priv->tx_skb[]. Nothing
serializes them.

nixge_stop() kills the tasklet before it frees the IRQs. It also leaves
the XAXIDMA_IRQ_ALL_MASK enables set:

	tasklet_kill(&priv->dma_err_tasklet);

	free_irq(priv->tx_irq, ndev);
	free_irq(priv->rx_irq, ndev);

	nixge_hw_dma_bd_release(ndev);

An error interrupt between tasklet_kill() and free_irq() can call
tasklet_schedule(&priv->dma_err_tasklet) again from nixge_tx_irq() or
nixge_rx_irq(). free_irq() does not flush tasklets.

nixge_dma_err_handler() could then run on another CPU at the same time
as, or after, nixge_hw_dma_bd_release():

CPU1                                 CPU2
nixge_hw_dma_bd_release()            nixge_dma_err_handler()
  nixge_tx_skb_unmap(&tx_skb[idx])     nixge_tx_skb_unmap(&tx_skb[i])
    if (tx_skb->skb)                     if (tx_skb->skb)
      dev_kfree_skb_any(tx_skb->skb)       dev_kfree_skb_any(tx_skb->skb)
  devm_kfree(..., priv->tx_skb)        tx_skb = &lp->tx_skb[i];

Can this unmap the same mapping twice, free the same skb twice, or use
tx_skb[] after devm_kfree()?

If the tasklet runs after the release, tx_bd_v, tx_skb and rx_bd_v are
already NULL.

There is a second case. A tasklet that is already pending when RUNSTOP
is cleared runs inside tasklet_kill(). nixge_dma_err_handler() ends by
setting XAXIDMA_IRQ_ALL_MASK and XAXIDMA_CR_RUNSTOP_MASK on both
channels again.

Could RX DMA be running again when the RX skbs and BD rings are freed
right after that?

[Severity: High]
This isn't a bug introduced by this patch, but the commit message reports
"zero leaked skbs". nixge_start_xmit() still leaks skbs on several paths.
The new loop cannot reclaim them, because these skbs are never stored in
tx_skb[].

The ring-full path returns NETDEV_TX_OK without freeing the skb:

	if (nixge_check_tx_bd_space(priv, num_frag)) {
		if (!netif_queue_stopped(ndev))
			netif_stop_queue(ndev);
		return NETDEV_TX_OK;
	}

Should this return NETDEV_TX_BUSY, or free the skb?

The drop label is reached on a head dma_mapping_error() and from
frag_err, and it doesn't free the skb either:

drop:
	ndev->stats.tx_dropped++;
	return NETDEV_TX_OK;

The frag_err rewind also looks off by one:

frag_err:
	for (; ii > 0; ii--) {
		if (priv->tx_bd_tail)
			priv->tx_bd_tail--;
		else
			priv->tx_bd_tail = TX_BD_NUM - 1;

		tx_skb = &priv->tx_skb[priv->tx_bd_tail];
		nixge_tx_skb_unmap(priv, tx_skb);
		...
	}
	dma_unmap_single(priv->ndev->dev.parent,
			 tx_skb->mapping,
			 tx_skb->size, DMA_TO_DEVICE);

Take the head at slot T and frag ii failing. The loop runs ii times and
stops with tx_bd_tail == T + 1.

The final dma_unmap_single() then uses tx_skb[T + 1]. Its mapping is
already 0 when ii > 0, and stale when ii == 0.

Doesn't that leave the head mapping in tx_skb[T], with descriptor T
marked SOF but not EOF, and tx_bd_tail never rewound to T?

[Severity: High]
This is a pre-existing issue, but can nixge_check_tx_bd_space() detect
descriptors that are submitted but not yet completed?

	cur_p = &priv->tx_bd_v[(priv->tx_bd_tail + num_frag) % TX_BD_NUM];
	if (cur_p->status & XAXIDMA_BD_STS_ALL_MASK)
		return NETDEV_TX_BUSY;

nixge_start_xmit() never writes status. Only the hardware sets it, on
completion, and nixge_start_xmit_done() clears it back to 0.

A pending descriptor therefore has status == 0 and looks free. Also,
only one slot is checked.

Suppose the producer gets TX_BD_NUM descriptors ahead of the hardware.
Can nixge_start_xmit() then overwrite tx_skb[].skb and .mapping for
entries still in flight, and rewrite descriptors the engine still owns?

Those skbs and mappings would no longer be reachable from the new
release loop. For the same IP, axienet_check_tx_bd_space() tests
cur_p->cntrl instead.

[Severity: High]
This is a pre-existing issue. The commit message says the new loop is a
no-op on the nixge_hw_dma_bd_init() error path. After that path,
however, nixge_open() still succeeds with NULL rings:

static void nixge_device_reset(struct net_device *ndev)
{
	...
	if (nixge_hw_dma_bd_init(ndev))
		netdev_err(ndev, "%s: descriptor allocation failed\n",
			   __func__);
	...
}

nixge_device_reset() returns void. nixge_open() then requests the IRQs
and calls netif_start_queue() anyway.

The error path in nixge_hw_dma_bd_init() calls nixge_hw_dma_bd_release(),
which sets priv->tx_bd_v to NULL. Would the first transmit then
dereference NULL through &priv->tx_bd_v[...] in nixge_check_tx_bd_space()?

Should the -ENOMEM be returned from nixge_open()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214174123.3822696-1-jbt24%40mails.tsinghua.edu.cn
