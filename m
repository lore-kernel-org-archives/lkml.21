Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040727;
	b=tFKEszn0jXpsDtGWbEc2gJ6pk0GjN4iGM32G5uSIYGyaly7sRfArXm2JeiUxWpvU5Dld
	 S2VBRfQSQ9T6n51VyUMyNDuX9NS6lQcK9t/k4+zdFYsCRH8DMLXl407nJKA3i69YmgouP
	 Eid78HgkY0DJCNBWlwPneqP2DFtKnPza9lkwiO7K8WDfweQxUzEE5HVnZQb2Q9cJV2Mpb
	 la8/TEqknCxf7y6emYNTHmEQAL7JGvQ4yCEM+gd1s9+rIw9TPX9y+HWhBAMeVK9PsFYv7
	 Bkp6Lilne5MfYkGZMS4A4TIfXQbJ16ugbxc0ioqgY/NVMXLnluxUNSV0gWw0HW9ZLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Jb33/ncRKBnOBAWVD28+qSRG0f/QaWImwR9b26ahb0U=;
	b=tNudk5j/TTkccoAFI7fOdmeHk9EqdEDjyCM95V673Gbk3WlDvbbP3qZ/fiESO0uHAfQ2
	 +E61/93sc9SAX3c3RCTcDpia/FWbq5OH0pCs/IIH0yaXnEr6GLj3aLRygAheleq1asaVj
	 yRjtZ18jDKGlY6L/DpG9vJ5KtVskwkCDoRi32I0Jc3zTcAvB4t0wXc5BhAzFXGc7KG6A4
	 UrlWOraSUMEm1EzjmkqGIyWF9vwAqtG+8IC5cT5+LXMQ5sKyw7eIU4hbZ1tQE2BOqsDn1
	 jNQcsfY5cOQVQ/8tQ9nyzn7wKG8t7tRXb+5q/Z3rev4L5vfYic5btomnwymyOrbBBvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+C970Vw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14CEF606A31A;
	Wed, 23 Dec 2026 15:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+C970Vw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E470F1F000D9;
	Wed, 23 Dec 2026 15:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798040726;
	bh=Jb33/ncRKBnOBAWVD28+qSRG0f/QaWImwR9b26ahb0U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e+C970VwpwBPkjx9e5FcgW87wwHf0ETNGFs/0AmE/p4lDSf0XS4cQGeS1yl1FQZi6
	 OavJGehzJ1mDE580Z+BRUy195g6Qu8qGs1sMXGP+d+TRmqzzpdntsTEZP+Fuc9x+Pw
	 iAtt4WzWZ4ZhgH0eck+FxDjqFW/sqpmOHSqFVOcSKb1mGTVeMl3xPna+mFd9Cx9R6z
	 p1JINRX1i0YSTH9fEASBI4Ru+K5LOtxhCcNDjo/95O+yavqfSoiPtffJV4gMDYWh4w
	 8kevm87ICWa9p/uqGpM8F+VprjYpKk+Nq1PqoHHzFJLAF3BXDrqpuw034QW7bcI7mO
	 AUYkz50IHOeTw==
Subject: Re: [PATCH] rtase: serialize deferred transmit timeout reset
From: netdev-bot+sashiko@kernel.org
To: jq.zou@outlook.com
Cc: justinlai0215@realtek.com, larry.chiu@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 byu@xidian.edu.cn, 25181214217@stu.xidian.edu.cn,
 26031212449@stu.xidian.edu.cn, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 15:45:25 +0000
Message-ID: <179804072545.179043.8881255784968086809@kernel.org>
In-Reply-To: <TYCPR01MB11607E75C24C9F2058A1D0E01895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
References: <TYCPR01MB11607E75C24C9F2058A1D0E01895A2@TYCPR01MB11607.jpnprd01.prod.outlook.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 (2) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The TX queue stop in rtase_reset_work() can be undone before the
  rings are torn down, so the patch's main claim does not hold.
- [High] rtase_close() cancels the reset work before it shuts off the TX-
  timeout source, so the work can be queued again on the PCI shutdown…
- [Medium] rtase_reset_work() runs the whole reset without RTNL or any
  lock shared with the control paths.
- [Medium] The commit message misdescribes the change and leaves out the
  bug it fixes.
- [Low] There is no Fixes: tag, although the patch fixes a real bug:
  sleeping in atomic context in rtase_tx_timeout() -> rtase_sw_reset()…
- [Low] rtase: homebrew atomic tx_timeout_pending guard violates netdev
  policy

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but this patch
  makes it reachable at runtime.
- [High] This problem wasn't introduced by this patch, but this patch
  makes it reachable at runtime.

--

rtase: serialize deferred transmit timeout reset

This patch moves the rtase TX timeout reset out of ndo_tx_timeout into a
work item, and disables TX before the worker calls rtase_sw_reset(). It
also cancels the work in rtase_close() and rtase_suspend(), and adds an
atomic flag so a second reset is not queued while one is in flight.

> rtase: serialize deferred transmit timeout reset
>
> Moving the timeout reset to a work item makes the operation sleepable, but
> the work no longer runs under dev_watchdog()'s TX serialization. Stop and
> synchronize all TX queues before rtase_sw_reset() tears down the rings.

[Severity: Medium]
Does this description match what the patch does? The subject and the first
sentence read as if the reset was already deferred to a work item. In the
baseline, rtase_tx_timeout() still calls the reset directly:

static void rtase_tx_timeout(struct net_device *dev, unsigned int txqueue)
{
	rtase_dump_state(dev);
	rtase_sw_reset(dev);
}

This patch is the one that adds tx_timeout_work, rtase_reset_work() and
the schedule_work() call.

The message also doesn't name the bug being fixed. dev_watchdog() calls
ndo_tx_timeout from timer context with tx_global_lock held, and
rtase_sw_reset() sleeps there. It calls read_poll_timeout() in
rtase_nic_reset(), and synchronize_irq() and napi_disable() in
rtase_wait_for_quiescence().

Could the message say that the old code slept in atomic context, and that
the reset now runs asynchronously to the timeout callback?

[ ... ]

> Signed-off-by: Jianqiang Zou <jq.zou@outlook.com>

[Severity: Low]
This fixes sleeping in atomic context in rtase_tx_timeout(), so should it
carry a tag like this one, and maybe Cc: stable?

Fixes: 0796004899601 ("rtase: Implement net_device_ops")

rtase_tx_timeout() has called rtase_sw_reset() directly since that commit.

> diff --git a/drivers/net/ethernet/realtek/rtase/rtase_main.c b/drivers/net/ethernet/realtek/rtase/rtase_main.c
> index e3cd4f7c13804..5c01dd2d3753e 100644
> --- a/drivers/net/ethernet/realtek/rtase/rtase_main.c
> +++ b/drivers/net/ethernet/realtek/rtase/rtase_main.c
> @@ -1199,6 +1199,8 @@ static int rtase_close(struct net_device *dev)
>  	const struct pci_dev *pdev = tp->pdev;
>  	u32 i;
>  
> +	cancel_work_sync(&tp->tx_timeout_work);
> +	atomic_set(&tp->tx_timeout_pending, 0);
>  	rtase_down(dev);

[Severity: High]
Can the reset work be queued again after this cancel?

rtase_suspend() fences the watchdog with netif_device_detach() and
netif_tx_disable() before it calls cancel_work_sync(). rtase_close()
cancels first and clears tx_timeout_pending. TX and carrier are only
stopped later, in rtase_down():

rtase_down()
    napi_disable() for each vector    <- may sleep
    netif_tx_disable(dev);
    netif_carrier_off(dev);

On the PCI shutdown path, rtase_shutdown() calls rtase_close() directly
rather than going through dev_close(). The netdev watchdog timer stays
armed, and the device stays present and running:

rtase_shutdown()
    if (netif_running(dev))
        rtase_close(dev);

    rtase_reset_interrupt(pdev, tp);

Suppose a TX hang is in progress and dev_watchdog() fires before
netif_carrier_off(). It calls rtase_tx_timeout(), and the
atomic_cmpxchg() on tx_timeout_pending succeeds because the flag was just
reset to 0. schedule_work() then queues the work again.

rtase_reset_work() only checks netif_device_present(), and shutdown never
clears that. The worker can then run rtase_sw_reset() in one of two ways:

- Alongside the rest of rtase_close(), which means double
  rtase_tx_clear()/rtase_rx_clear() calls and list_del() on rings that
  are being torn down.

- After rtase_free_desc() and rtase_reset_interrupt() have run. In that
  case napi_disable() in rtase_wait_for_quiescence() waits forever on an
  already disabled NAPI. If it got past that, rtase_init_ring() would use
  a NULL page_pool and NULL ring->desc.

The commit message says "it cannot queue work after cancellation", but
only rtase_suspend() uses that ordering. Should rtase_close() also stop the
timeout source before it cancels the work?

[ ... ]

> @@ -1757,6 +1759,21 @@ static void rtase_sw_reset(struct net_device *dev)
>  	netif_wake_queue(dev);
>  }
>  
> +static void rtase_reset_work(struct work_struct *work)
> +{
> +	struct rtase_private *tp =
> +		container_of(work, struct rtase_private, tx_timeout_work);
> +
> +	if (!netif_device_present(tp->dev)) {
> +		atomic_set(&tp->tx_timeout_pending, 0);
> +		return;
> +	}
> +
> +	netif_tx_disable(tp->dev);

[Severity: Low]
The tx_timeout_pending flag is set with atomic_cmpxchg() on entry to
rtase_tx_timeout() and cleared with atomic_set() at the end of
rtase_reset_work(). It guards a code region rather than describing
state, and netdev asks drivers not to do that.

Lockdep can't see it, and it doesn't order anything against
rtase_close(), rtase_shutdown(), rtase_suspend(), rtase_resume() or the
ndo and ethtool callbacks that touch the same rings and registers.

What does it add over the workqueue itself? schedule_work() already
returns false while tx_timeout_work is pending. The workqueue core also
won't run the same work_struct concurrently. The only extra effect is
skipping rtase_dump_state() and a requeue while the worker is running.

The atomic_set() in rtase_close(), and so on the rtase_shutdown() path,
doesn't stop a new reset being queued either. Here is the sequence:

- rtase_tx_timeout() on another CPU has already done the cmpxchg and
  is still in rtase_dump_state().
- cancel_work_sync() returns because nothing is queued yet.
- atomic_set() clears the flag.
- The timeout callback then reaches schedule_work().

The work ends up queued while the flag reads 0. That means the flag
doesn't reliably track whether a reset is in flight.

Would it be cleaner to drop the flag? rtase_close() and rtase_suspend()
could use disable_work_sync(), with enable_work() in rtase_open() and
rtase_resume(), so a late schedule_work() becomes a no-op after
teardown.

If skipping the second dump while a reset runs really matters, could
that decision be made under a real lock instead? For example, the worker
could take rtnl_lock() and recheck netif_running().

[Severity: High]
Does this keep rtase_start_xmit() out for the whole reset?

netif_tx_disable() only sets __QUEUE_STATE_DRV_XOFF. Before this patch,
the reset ran inside dev_watchdog() between netif_freeze_queues() and
netif_unfreeze_queues(). netif_tx_wake_queue() cannot clear
__QUEUE_STATE_FROZEN.

In the worker, interrupts stay enabled and NAPI can keep running until
rtase_hw_reset() and the napi_disable() in rtase_wait_for_quiescence().
A NAPI poll on another CPU can wake the queue again:

rtase_poll()
  tx_handler()
    netif_subqueue_completed_wake(dev, ring->index, pkts_compl,
                                  bytes_compl,
                                  rtase_tx_avail(ring),
                                  RTASE_TX_START_THRS);
      netif_tx_wake_queue()    <- clears DRV_XOFF

netif_carrier_off() doesn't block xmit either, because linkwatch defers
dev_deactivate() for a non-urgent carrier down.

rtase_wait_for_quiescence() also re-enables NAPI before rtase_tx_clear()
runs. That means busy-poll or netpoll can reach tx_handler() during the
teardown as well.

rtase_start_xmit() could then write ring->skbuff[], cur_idx and the
descriptors while the worker runs rtase_tx_clear() and
rtase_init_ring()->rtase_tx_desc_init(). Can that lead to an skb double
free or use-after-free, or a double DMA unmap?

Would it work to keep NAPI disabled and the queues blocked or frozen for
the whole teardown and rebuild?

> +	rtase_sw_reset(tp->dev);

[Severity: Medium]
This worker calls rtase_sw_reset() without holding RTNL. rtase_sw_reset()
calls netif_queue_set_napi() on a registered device:

rtase_sw_reset()
    netif_queue_set_napi(tp->dev, ring->index,
                         ring->type, NULL);

It calls it again through rtase_init_ring()->rtase_tx_desc_init() and
rtase_rx_desc_init(). netif_queue_set_napi() requires the ops lock or
RTNL:

include/net/netdev_lock.h:netdev_assert_locked_ops_compat() {
	if (netdev_need_ops_lock(dev))
		lockdep_assert_held(&dev->lock);
	else
		ASSERT_RTNL();
}

Won't every TX timeout reset trigger the ASSERT_RTNL() warning?

The reset also does read-modify-write on registers that ndo callbacks
write under RTNL. rtase_nic_reset() reads RX_CONFIG_0, sleeps in the FIFO
polls, and then writes the old value back:

	rx_config = rtase_r16(tp, RTASE_RX_CONFIG_0);
	...
	rtase_poll_timeout(tp, RTASE_TX_FIFO_EMPTY, 100, 100000,
			   RTASE_FIFOR);
	...
	rtase_w16(tp, RTASE_RX_CONFIG_0, rx_config);

rtase_hw_config() also calls rtase_hw_set_features(dev, dev->features).
If ndo_set_features, ndo_set_rx_mode, ndo_set_mac_address or ndo_setup_tc
runs at the same time, can the hardware's RX checksum, RXALL or VLAN
offload state end up different from what dev->features reports?

The old softirq reset didn't hold RTNL either. Now that the reset is a
sleepable worker, could it take rtnl_lock() and recheck netif_running()?
That would also mean reworking the cancel_work_sync() calls in
rtase_close() and rtase_suspend(), which run under RTNL.

[Severity: High]
This isn't a bug introduced by this patch, but the patch makes it easier
to hit. rtase_sw_reset() re-enables NAPI before it tears down the rings:

rtase_wait_for_quiescence()
    for each vector:
        synchronize_irq(ivec->irq);
        napi_disable(&ivec->napi);
    rtase_irq_dis_and_clear(tp);
    for each vector:
        napi_enable(&ivec->napi);

rtase_sw_reset()
    rtase_tx_clear(tp);
    rtase_rx_clear(tp);       <- destroys tp->page_pool, sets it to NULL
    ...
    list_del(&ring->ring_entry);

rtase_poll() walks ivec->ring_list without any lock:

	list_for_each_entry(ring, &ivec->ring_list, ring_entry)
		total_workdone += ring->ring_handler(ring, budget);

The NAPI has a napi_id and RX goes through napi_gro_receive(). So busy
polling (the sysctls or epoll busy poll) or netpoll on another CPU can
pick up the re-enabled NAPI during the reset.

Could that follow LIST_POISON pointers, run rtase_rx_ring_fill() against
a destroyed or NULL page_pool, or run tx_handler() on skbs that are being
freed?

rtase_resume() has the same ordering. The reset now runs in a preemptible
worker with sleeping polls, so the window is much longer than before.

[Severity: High]
This isn't a bug introduced by this patch either, but rtase_sw_reset()
now runs to completion in a worker. What happens if rtase_init_ring()
fails here?

rtase_sw_reset()
    ret = rtase_init_ring(dev);
    if (ret) {
        netdev_err(dev, "unable to init ring\n");
        rtase_free_desc(tp);
        return;
    }

rtase_init_ring() can fail in page_pool_create(), or in a partial
rtase_rx_ring_fill() under memory pressure. Its err_out path calls
rtase_rx_clear(). That puts the pages without clearing ring->data_buf[],
destroys the page_pool and sets tp->page_pool to NULL. rtase_free_desc()
then sets every ring->desc to NULL.

The interface stays up with NAPI enabled. On the next close,
rtase_down()->rtase_rx_clear()->rtase_rx_ring_clear() runs with a NULL
ring->desc and a NULL page_pool:

	for (i = 0; i < RTASE_NUM_DESC; i++) {
		desc = ring->desc + sizeof(union rtase_rx_desc) * i;
		page = virt_to_head_page(ring->data_buf[i]);

		if (ring->data_buf[i])
			page_pool_put_full_page(page_pool, page, true);

		rtase_make_unusable_by_asic(desc);
	}

Can this oops on the next ifdown? rtase_resume() would also memset the
NULL ring->desc in rtase_tx_desc_init().

Before this patch, rtase_sw_reset() ran in atomic context and hit the
sleeping calls first. Now this path can actually be reached.

> +	atomic_set(&tp->tx_timeout_pending, 0);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/TYCPR01MB11607E75C24C9F2058A1D0E01895A2%40TYCPR01MB11607.jpnprd01.prod.outlook.com
