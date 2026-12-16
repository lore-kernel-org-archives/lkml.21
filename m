Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423604;
	b=QkyAunQLm+ACoIZGgOLJ5YyGC09ZD4J8T2XUs10qrO9+7WJzlIe2taa1TNRMlYrmJlXV
	 D39NasPHJs7mPg+RVklJYI4tX8luN51bEUW3Gzqy5cawIOd190/yaP2bL2/ufX4Uitbvd
	 4t/lUM774IlXj2sUpJRPn/0/G29tsrzOGBpJH677cSF0KexfqCHc1WvF6VEmC2/4zyryF
	 L6nmPlTCalwQey551v0+1rTgYUe03hfWA1tlBM9bR4i0l3eQI4mtmi6NcU9RuAIOl8zok
	 +7FFUZMO1EQ4YbwHTQijGiuvjaXPsPo0raCMhgQjrc3VrbYJRU1N6c8zNSBWLwD7VCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423604;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jjkZn/LJiyxIa+bKJjqUet7f1XlPA2WF4d1GkucU7mM=;
	b=zpXAFy1nM7GEiI6utnxCldcLxGcaenfkyzPz+a66mJgh5SLMm59UK2gdiYfCjtOYipaC
	 kFPq1oHNeXOrluwvRABBoCKXWf+ymMOdoNQByERBvaw1XtFFZYhjuWeYbhep1Nm8jV1KX
	 loco9TeN8QMZt0o6iISCEia5vnvP25srizlDuGEqmmJfClVc9+AYfYnngHeyyb3/ZhUC5
	 BfIE+MrbFKpUyhHMbeZsM0C/WG7AnyvJGCm9IxkLcqOz6WvA7Z5USDkBPqOmQh6MzZfGz
	 egOy5FxwydAr51qTLLST7hLsoSlKbXlGyt5VmoQqHubrd7VQwiqzsAbseSmcg8Nn13Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcBYHxbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DDD606A32D;
	Wed, 16 Dec 2026 12:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcBYHxbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DC91F00936;
	Wed, 16 Dec 2026 12:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423604;
	bh=jjkZn/LJiyxIa+bKJjqUet7f1XlPA2WF4d1GkucU7mM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HcBYHxbrdWDcwVBU9OiIBYO3EC+HVTHCo4sAws04YG3e5rFQjtDyXkzlXlefXOgss
	 4khUAckA9hvf3UjDVRT9q1FGzbHkyAVLMYWFRV0mW9YbxgP7NnCMxvTkytaliDp+4h
	 htbLHh8zpdTbFhJ5YXYZanNI5fpmxkrOCk99h5TmsR2ygvGF118hrUMLMYKxvs14bB
	 u/eYICQdV60wRlnlzSisnqh2l9G2cCJWXBqvJM1JpnWr0bjzcbUAuD6S3iF8cJq+4T
	 fewivbvkjG2nkfLmzwq7Jz69vNQRsnQON3bN+XehaTtz3Bhqxamn6fRfFzXRfXgrHl
	 52YFMr3oX81Ug==
Subject: Re: [PATCH net v2] xgmac: cancel tx timeout work on stop and suspend
From: netdev-bot+sashiko@kernel.org
To: haojiang@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yuanfuxie@stu.pku.edu.cn
Date: Wed, 16 Dec 2026 12:20:03 +0000
Message-ID: <179742360312.3136.6064070612953833863@kernel.org>
In-Reply-To: <20261213141907.3543705-1-haojiang@stu.pku.edu.cn>
References: <20261213141907.3543705-1-haojiang@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new mask, synchronize_irq() and cancel_work_sync() sequence
  in xgmac_stop() and xgmac_suspend() does not stop tx_timeout_work from…
- [Medium] The patch removes the `if (readl(priv->base +
  XGMAC_DMA_INTR_ENA))` guard and makes napi_disable() in xgmac_stop()…
- [Medium] In xgmac_suspend(), cancel_work_sync() only covers the
  interrupt-driven source of tx_timeout_work; the ndo_tx_timeout source…
- [Medium] net: xgmac: TX queue woken after netif_device_detach() in
  xgmac_suspend()

--

xgmac: cancel tx timeout work on stop and suspend

The patch masks XGMAC_DMA_INTR_ENA, synchronizes with the interrupt
handler and cancels tx_timeout_work in xgmac_stop() and xgmac_suspend().
It does this before napi_disable(), and it drops the INTR_ENA based NAPI
test from xgmac_stop().

In xgmac_remove() it moves unregister_netdev() ahead of free_irq() and
adds disable_work_sync() for the work item.

> diff --git a/drivers/net/ethernet/calxeda/xgmac.c b/drivers/net/ethernet/calxeda/xgmac.c
> index a2410fba6be2e..864fb06332de6 100644
> --- a/drivers/net/ethernet/calxeda/xgmac.c
> +++ b/drivers/net/ethernet/calxeda/xgmac.c
> @@ -1046,10 +1046,11 @@ static int xgmac_stop(struct net_device *dev)
>  {
>  	struct xgmac_priv *priv = netdev_priv(dev);
>  
> -	if (readl(priv->base + XGMAC_DMA_INTR_ENA))
> -		napi_disable(&priv->napi);
> -

[Severity: Medium]
Without this guard, can napi_disable() run twice after a failed MTU
change?

xgmac_change_mtu() stops and reopens the device:

	xgmac_stop(dev);
	WRITE_ONCE(dev->mtu, new_mtu);
	return xgmac_open(dev);

xgmac_open() calls xgmac_hw_init(), which writes 0 to INTR_ENA, and then
does:

	ret = xgmac_dma_desc_rings_init(dev);
	if (ret < 0)
		return ret;

If xgmac_dma_desc_rings_init() fails with -ENOMEM, napi_enable() is
skipped. netif_set_mtu_ext() only returns the error and does not close the
device, so the device stays up with NAPI disabled.

The next ndo_stop (ip link set down, or unregister_netdev() from
xgmac_remove()) then reaches the unconditional napi_disable() below. It
would loop forever in napi_disable_locked() while holding netdev_lock,
with rtnl held by the caller.

Before this patch, INTR_ENA read 0 in that state and napi_disable() was
skipped.

The commit message says "cancel_work_sync() leaves NAPI enabled either
way". That covers the worker, but does it also cover this
xgmac_change_mtu() caller?

>  	writel(0, priv->base + XGMAC_DMA_INTR_ENA);
> +	synchronize_irq(dev->irq);
> +	cancel_work_sync(&priv->tx_timeout_work);
> +
> +	napi_disable(&priv->napi);

[Severity: High]
Can XGMAC_DMA_INTR_ENA be re-armed after the writel(0) above, so that
tx_timeout_work is queued again after cancel_work_sync()?

There seem to be three writers that can undo the mask before the driver
stops TX DMA itself.

First, the worker that cancel_work_sync() waits for ends with:

xgmac_tx_timeout_work() {
    ...
	napi_enable(&priv->napi);

	/* Enable interrupts */
	writel(DMA_INTR_DEFAULT_MASK, priv->base + XGMAC_DMA_STATUS);
	writel(DMA_INTR_DEFAULT_MASK, priv->base + XGMAC_DMA_INTR_ENA);
}

Second, napi_disable() now runs after the mask. A poll that is in flight,
or one that completes while napi_disable() waits, re-arms the register
without checking the return value of napi_complete_done():

xgmac_poll() {
    ...
	if (work_done < budget) {
		napi_complete_done(napi, work_done);
		__raw_writel(DMA_INTR_DEFAULT_MASK, priv->base + XGMAC_DMA_INTR_ENA);
	}
    ...
}

Before this patch napi_disable() ran ahead of the mask, so this window did
not exist. This path needs only RX/TX traffic during ifdown or suspend,
not a TX timeout.

Third, an xgmac_interrupt() that read INTR_ENA before the mask still
writes to it. synchronize_irq() waits for the handler but does not undo
the write:

xgmac_interrupt() {
    ...
	if (intr_status & (DMA_STATUS_RI | DMA_STATUS_TU | DMA_STATUS_TI)) {
		__raw_writel(DMA_INTR_ABNORMAL, priv->base + XGMAC_DMA_INTR_ENA);
		napi_schedule(&priv->napi);
	}
    ...
}

Both DMA_INTR_DEFAULT_MASK and DMA_INTR_ABNORMAL include
DMA_INTR_ENA_TSE and DMA_INTR_ENA_AIE.

After napi_disable(), xgmac_stop() calls xgmac_mac_disable(). That clears
DMA_CONTROL_ST, which stops the TX process and sets DMA_STATUS_TPS. The IRQ
is still requested, since free_irq() now runs after unregister_netdev(), so
xgmac_interrupt() reaches:

		if (intr_status & DMA_STATUS_TPS) {
			netdev_err(priv->dev, "transmit process stopped\n");
			x->tx_process_stopped++;
			schedule_work(&priv->tx_timeout_work);
		}

The worker that gets queued again starts with napi_disable() on a NAPI
that is already disabled. Would it then loop forever in
napi_disable_locked() while holding netdev_lock?

If so, these paths look affected:

  - After ip link set down, the next xgmac_open() blocks in napi_enable()
    on netdev_lock with rtnl held.

  - On unbind, xgmac_remove() disables the MAC while interrupts are still
    live, right before xgmac_stop() runs:

	xgmac_mac_disable(priv->base);

	unregister_netdev(ndev);
	disable_work_sync(&priv->tx_timeout_work);

    That raises DMA_STATUS_TPS and queues the worker, which makes the
    first case likely. disable_work_sync() would then wait forever on the
    stuck worker.

  - In xgmac_suspend(), the ST/SR clear (WoL) or xgmac_mac_disable() after
    napi_disable() takes the same path. xgmac_resume() then blocks in
    napi_enable().

The commit message says:

  "once the handler has finished, xgmac_interrupt() cannot queue the work
  item again"

Is this accurate given the paths above?

Would one of these approaches be needed instead?

  - keep the work disabled across stop and suspend with
    disable_work_sync() and enable_work()

  - mask and synchronize again after napi_disable() and after the DMA
    stop

>  
>  	netif_tx_disable(dev);
>  

[ ... ]

> @@ -1862,8 +1864,10 @@ static int xgmac_suspend(struct device *dev)
>  		return 0;
>  
>  	netif_device_detach(ndev);
> -	napi_disable(&priv->napi);
>  	writel(0, priv->base + XGMAC_DMA_INTR_ENA);
> +	synchronize_irq(ndev->irq);
> +	cancel_work_sync(&priv->tx_timeout_work);
> +	napi_disable(&priv->napi);

[Severity: Medium]
Can the TX queue be woken again after netif_device_detach() here?

netif_device_detach() clears __LINK_STATE_PRESENT and stops the TX
queues. Nothing in xgmac_suspend() stops them again after the worker
and NAPI have been drained.

The worker that cancel_work_sync() now waits for wakes the queue
unconditionally before it returns:

xgmac_tx_timeout_work() {
    ...
	netif_tx_unlock(priv->dev);
	netif_wake_queue(priv->dev);

	napi_enable(&priv->napi);
    ...
}

A poll that runs before napi_disable() can do the same from
xgmac_tx_complete():

	if (unlikely(netif_queue_stopped(priv->dev) &&
	    (tx_dma_ring_space(priv) > MAX_SKB_FRAGS)))
		netif_wake_queue(priv->dev);

netif_tx_wake_queue() clears __QUEUE_STATE_DRV_XOFF and reschedules
the qdisc without checking netif_device_present(). sch_direct_xmit()
only checks netif_xmit_frozen_or_stopped().

So xgmac_xmit() can be called again while xgmac_suspend() clears
DMA_CONTROL_ST/SR, disables the MAC or programs PMT powerdown. It can
also be called after xgmac_suspend() returns. That would DMA map skbs
and post descriptors to a TX ring whose DMA engine is stopped for the
whole suspend, with tx_head advanced behind the hardware's back.

With this patch, a running worker is guaranteed to finish after
netif_device_detach(). napi_disable() also moves behind
cancel_work_sync(). Both wakeup windows are therefore wider than
before.

xgmac_stop() calls netif_tx_disable() after napi_disable(). Should
xgmac_suspend() do the same once napi_disable() returns, so the queues
stay stopped until netif_device_attach() in xgmac_resume()?

[Severity: Medium]
Can ndo_tx_timeout queue tx_timeout_work again after this
cancel_work_sync() during suspend?

dev_watchdog() takes tx_global_lock and checks netif_device_present(). It
then prints the watchdog message and calls ndo_tx_timeout().
netif_device_detach() only clears __LINK_STATE_PRESENT and stops the
queues. It does not take tx_global_lock, and it does not stop the watchdog
timer synchronously.

With a real TX stall, this interleaving looks possible:

CPU1                                CPU0
dev_watchdog()
  netif_device_present() is true
                                    xgmac_suspend()
                                      netif_device_detach()
                                      writel(0, ... XGMAC_DMA_INTR_ENA)
                                      synchronize_irq()
                                      cancel_work_sync()
                                      napi_disable()
  ndo_tx_timeout()
    xgmac_tx_timeout()
      schedule_work(&priv->tx_timeout_work)

The worker then calls napi_disable() on the disabled NAPI and spins while
holding netdev_lock. xgmac_resume()->napi_enable() would then block.

The ndo_stop path is not affected, because __dev_close_many() stops the
watchdog before it calls ndo_stop. The suspend path has no equivalent
step.

Is the napi_disable() hang that the commit message says is fixed for
xgmac_suspend() still reachable through this path?

>  
>  	if (device_may_wakeup(priv->device)) {
>  		/* Stop TX/RX DMA Only */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213141907.3543705-1-haojiang%40stu.pku.edu.cn
