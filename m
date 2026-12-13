Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154872;
	b=cgu/8MaFajcDSvfvf5/LXnM/EDHcEH5Z7+CIZ58vRgeQEkchsu1NarCTb/LgXnibpfCi
	 DuDvHs0dFA5rPh+dyw2ipItL7Wk7Dgyi/AbKqRYiX162CVCR3eKRaLZmWTiiHtNH2Pkyv
	 IJpVITHI2QyqKREUBbraIff0lLx+ck6U+p2k5DRebEw9gcr+0e6Ya/xZQa8k6pwYAs2BY
	 kgQ/cZYKL3Y0fteE0N6DAESe0JGNY4dl2O2JQxvPYPVqLxPFYCxswdz8pduzNOoGSJ5pa
	 m4xJsQTOkVWoFX01o5T/g1xD9CVkSzvDKP2hLjXZB5PZjRKCWtr15hkM0O1nOiSwJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154872;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gY8DyDtgMWsW3V1altpyy4qWEnMtPn5I0BErOYeSBfQ=;
	b=h3KLBTt+qQYaKP28s9YjJa8LrzqzYaCM8rNrtpef1sRhZqMcdPN34k8dqMjn7d3dVFh/
	 MiiFV1bolAgI7+FKBhVO80Kl2urX+1S4WqQ69ageDI2/U3MrXQ/sWTnLZPI73p+NBhFhi
	 Rf6Zq2Bh+kbzRu2vMDG8lEwqgnK+O09ipqsE4va090Lrn0PBViyH21oMtsu1kF5nTDA5H
	 gdFQjHuJlQ0VSY4lMKhKeXuuLM20x5UH5SdZPUdH8nV/fXtt0ur2n6tU/QLoSkvsNvYa0
	 Ay6xGqks26hG4jTtX4afjgz8rHMw9N18KOG7/ZMdJqkTXr5gpxTgBHs6NYrWyvPIvZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8aQyqAU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8764606A31D;
	Sun, 13 Dec 2026 09:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8aQyqAU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36351F00936;
	Sun, 13 Dec 2026 09:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797154872;
	bh=gY8DyDtgMWsW3V1altpyy4qWEnMtPn5I0BErOYeSBfQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=F8aQyqAUGRRzoMtZaslrYtOys13M83m8rPHVTdnpTFlXu6lT87ykd6T45FO/E8FZU
	 sDhV6/YC+EjdNOVuWTt+C088hCEwTE0P5keiGInbV/V4W1E0tfZ1Kis5JrDxw3DhKS
	 fbMKmdhkoR+iFERx05/j2rB447ziq2kaRkSNtKJdxN0N6PIlxmFvnwCzB+h+sX9jWM
	 eOv3iZNLkw2OdL8F6+yvQOZqK8QOoOBO1OzNQ50R0DFwe1gVdhD0RdqyFpO2UVRx+q
	 YZb14s5eEkj1ifFhtS4rbAtmF6LWFafbrRlB3hQ7d5ORH3MZgFCyZLgnWBDXluzKWz
	 IMfteB8YG1Wsw==
Subject:
 Re: [PATCH net] xgmac: disable tx timeout work before unregistering netdev
From: netdev-bot+sashiko@kernel.org
To: haojiang@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, yuanfuxie@stu.pku.edu.cn,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 09:41:11 +0000
Message-ID: <179715487126.3136.14021378696688591220@kernel.org>
In-Reply-To: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn>
References: <20261212093116.2754438-1-haojiang@stu.pku.edu.cn>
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

- [High] The patch is incomplete: it quiesces priv->tx_timeout_work only
  in xgmac_remove(), but the same race with resource teardown is still…
- [Medium] The commit message does not describe how the bug actually
  shows up on real kernel paths.
- [Low] xgmac: Fixes trailer cites initial driver commit instead of
  8746f671ef04

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a self-
  deadlock.

--

xgmac: disable tx timeout work before unregistering netdev

This commit adds disable_work_sync(&priv->tx_timeout_work) to
xgmac_remove(). The call goes after both IRQs are freed and before
unregister_netdev(). The goal is to stop the tx timeout work from running
after the DMA rings and the register mapping have been torn down.

> xgmac_remove() frees both IRQs, unregisters the net device and unmaps the
> device registers, but it never cancels priv->tx_timeout_work.  That work item
> is queued from xgmac_tx_timeout() (ndo_tx_timeout) and from xgmac_interrupt(),
> and it starts with napi_disable() followed by
> writel(0, priv->base + XGMAC_DMA_INTR_ENA).  A work item that is still queued
> or running when xgmac_remove() reaches iounmap(priv->base) writes to an
> unmapped address, and the workqueue worker takes a page fault.

[Severity: Medium]
Is this how the unpatched bug shows up on real kernel paths?

In xgmac_remove(), iounmap() runs after unregister_netdev(), which goes
through dev_close(). That clears __LINK_STATE_START and deactivates the
watchdog, and dev_watchdog() only calls ndo_tx_timeout() when
netif_running() is true. free_irq() has already removed the TPS interrupt
source. So the stack itself cannot queue the work inside the window after
iounmap() that the test environment holds open.

Suppose a work item was queued before remove but has not started yet. It
finds NAPI already disabled by xgmac_stop(), because INTR_ENA is normally
non-zero on a running device:

xgmac_stop() {
	if (readl(priv->base + XGMAC_DMA_INTR_ENA))
		napi_disable(&priv->napi);
    ...
}

The worker would then spin in the napi_disable() at the top of
xgmac_tx_timeout_work() while holding netdev_lock(). It would never reach
the writel(0, priv->base + XGMAC_DMA_INTR_ENA). That blocks
netif_napi_del() in xgmac_remove(). If the work only starts after
free_netdev(), it becomes a use-after-free instead.

The writel() fault after iounmap() needs xgmac_stop() to have skipped
napi_disable() while NAPI was still enabled. Only the worker itself, or a
fake MMIO window, creates that state. The KASAN slab-use-after-free
variant mentioned below the cut line looks closer to what real hardware
would hit.

Could the commit message describe that failure mode and how it is
triggered instead?

> diff --git a/drivers/net/ethernet/calxeda/xgmac.c b/drivers/net/ethernet/calxeda/xgmac.c
> index a2410fba6be2e..aafec9e6e1743 100644
> --- a/drivers/net/ethernet/calxeda/xgmac.c
> +++ b/drivers/net/ethernet/calxeda/xgmac.c
> @@ -1829,6 +1829,7 @@ static void xgmac_remove(struct platform_device *pdev)
>  	free_irq(ndev->irq, ndev);
>  	free_irq(priv->pmt_irq, ndev);
>  
> +	disable_work_sync(&priv->tx_timeout_work);

[Severity: Low]
Is 85c10f282861 ("net: add calxeda xgmac ethernet driver") the right
commit for the Fixes: tag?

The original driver had no tx_timeout_work. In that version struct
xgmac_priv had no work_struct, and xgmac_tx_timeout() and
xgmac_interrupt() called xgmac_tx_err() directly instead of going
through a workqueue. Nothing in xgmac_remove() could have been missing
a cancel at that point.

priv->tx_timeout_work, xgmac_tx_timeout_work(), and the INIT_WORK()
in xgmac_probe() came later, in commit 8746f671ef04 ("net:
calxedaxgmac: fix race between xgmac_tx_complete and xgmac_tx_err").
That commit also added the schedule_work() calls in xgmac_tx_timeout()
and xgmac_interrupt(). It did not add any cancel or disable of the work
in xgmac_remove(), so the missing teardown that this patch addresses
starts there.

Could the tag be changed to point at 8746f671ef04? As written, stable
tooling would try to backport this to trees where tx_timeout_work does
not exist, and the line added here would not build.

[Severity: High]
Does this leave the same race reachable through xgmac_stop() and
xgmac_suspend()?

The commit message already describes the race:

  "a work item queued before xgmac_remove() would still race with that
  free and dereference NULL in desc_init_tx_desc()"

It then says "The ndo_stop() path is unchanged."

While the device is up, the work is queued from xgmac_tx_timeout() via
dev_watchdog(), and from xgmac_interrupt() on DMA_STATUS_TPS. Neither
xgmac_stop() nor xgmac_suspend() cancels it, and the work takes no lock
shared with those paths.

If the work runs at the same time as ip link set down:

CPU1: xgmac_tx_timeout_work()
  napi_disable(&priv->napi);
  writel(0, priv->base + XGMAC_DMA_INTR_ENA);

CPU2: xgmac_stop()
  if (readl(priv->base + XGMAC_DMA_INTR_ENA))   /* reads 0 */
          napi_disable(&priv->napi);            /* skipped */
  ...
  xgmac_free_dma_desc_rings(priv);
    dma_free_coherent(..., priv->dma_tx, priv->dma_tx_phy);
    priv->dma_tx = NULL;
    ...
    kfree(priv->tx_skbuff);

CPU1:
  xgmac_free_tx_skbufs(priv);
  desc_init_tx_desc(priv->dma_tx, DMA_TX_RING_SZ);
  ...
  writel(priv->dma_tx_phy, priv->base + XGMAC_DMA_TX_BASE_ADDR);
  writel(reg | DMA_CONTROL_ST, priv->base + XGMAC_DMA_CONTROL);
  ...
  napi_enable(&priv->napi);

Several things could go wrong here:

- Both paths call xgmac_free_tx_skbufs(), so tx skbs could be freed
  twice.
- desc_init_tx_desc() could memset a NULL or freed ring.
- TX DMA could restart on freed coherent memory.
- The trailing napi_enable() and DMA_INTR_DEFAULT_MASK writes would
  re-enable NAPI and interrupts on a closed device.

The readl() of XGMAC_DMA_INTR_ENA in xgmac_stop() is also a
check-then-act race with the worker. The worker clears that register
around its own napi_disable() and sets it again after napi_enable().

Now suppose the work was queued before ndo_stop or suspend but only runs
afterwards. NAPI is already disabled, so the worker's napi_disable() never
returns from napi_disable_locked(), and it keeps holding netdev_lock().
Would that block the next napi_enable() in xgmac_open() or
xgmac_resume()?

With this patch, a later xgmac_remove() would also wait forever in
disable_work_sync(). That doesn't match "it waits for a running work item
to finish" in the commit message.

Would it be better to synchronize the work in xgmac_stop(), and in
xgmac_suspend()? That would mean masking and synchronizing the interrupt,
calling cancel_work_sync() before napi_disable() and the ring free, and
dropping the INTR_ENA based NAPI test. unregister_netdev() reaches
ndo_stop after the watchdog is deactivated, so that would also cover the
remove path and replace the line added here.

[Severity: High]
This isn't a bug introduced by this patch, but xgmac_remove() now waits
synchronously on this worker. Is the locking in xgmac_tx_timeout_work()
safe against dev_watchdog()?

xgmac_tx_timeout_work() {
    ...
	netif_tx_lock(priv->dev);

	reg = readl(priv->base + XGMAC_DMA_CONTROL);
	writel(reg & ~DMA_CONTROL_ST, priv->base + XGMAC_DMA_CONTROL);
	do {
		value = readl(priv->base + XGMAC_DMA_STATUS) & 0x700000;
	} while (value && (value != 0x600000));
    ...
	netif_tx_unlock(priv->dev);
    ...
}

netif_tx_lock() is a plain spin_lock(&dev->tx_global_lock) followed by
netif_freeze_queues(), so BH stays enabled in this workqueue context.
dev_watchdog() is a timer_list callback that runs in softirq, and it takes
the same lock with spin_lock(&dev->tx_global_lock).

The worker holds tx_global_lock across the unbounded DMA status poll. If
the timer softirq runs on the worker's CPU during that time, can
dev_watchdog() spin forever against its own interrupted holder?

Lockdep should report this as {SOFTIRQ-ON-W} -> {IN-SOFTIRQ-W} usage.
drivers/net/ethernet/qualcomm/qca_spi.c moved to netif_tx_lock_bh()
after a report of this kind.

Should the work use netif_tx_lock_bh() and netif_tx_unlock_bh() instead?
With this patch, a worker stuck this way would also hang xgmac_remove()
in disable_work_sync().

>  	unregister_netdev(ndev);
>  	netif_napi_del(&priv->napi);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212093116.2754438-1-haojiang%40stu.pku.edu.cn
