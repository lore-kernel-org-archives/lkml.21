Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447525;
	b=XaV9Yq39wajfWHVW9V+HYmlK5CZXD8e4RoUk8UjHksra5iwDWrrt+j6R+D2iM9gYXGMn
	 PJwTnuQrWdneIH+2XqWgjUduV1bFUZP9TJjyRmkPC8R/JzgqQ/lWNp4izlfZvWBrFc2ay
	 sUSS1dA8WT1dsIvklbETF5JcM/vZ47YR5deOMyHG88SH8uMH6pq6bR/vr+YxS998xz0r8
	 9+A9gYEwZR1kY50+xVfwxL3iBElgfC7h8lt+m+bVtFPP6D/HaUdVjhnYOMjv5Jl4c0CTg
	 2uBAJHiZYLeFbttAcZYHJv5MT9hQp+rKqfAyg9JYVDVDVklYlBNKLMW4+Iq+sO1DUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447525;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WnyUulROWvBVcRzNugiBB2NBufKlsUgRCQL6X/SPN1Q=;
	b=gCXOtEtPmMU/+RUC/cPm2AdmJTqwqFllShftycOfva5x3WCjZji+pfIYmCI+/DdzJ3EJ
	 yTnCWWLKFz85+zj1DnQgwk6NjLMOTp3nnzexkLlxEjyqXiNySUySsGAt8Lxtt197c13z+
	 dG1C3KMs6hnAOuQUiUQmiLdH2iqJcaOhOb9p6CzdACbCz5ZOS5yMGV0f9F+Cb7Fllw0Ki
	 mz5QcjI8Jn1ZfZM3LDmrljO79Apo2KtYnOIFOJtnYuzgqJIVsySDrgzLSXdw54CEo4ki5
	 v1Vl3hY1G1X35wzWWXea9Ujxh2MklluPd4wtSOI1sAJHZkCGNv6ZJZe5alFsGjrdDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QapETCjT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DFE2606A31F;
	Mon, 28 Dec 2026 08:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QapETCjT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7685A1F000DA;
	Mon, 28 Dec 2026 08:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798447525;
	bh=WnyUulROWvBVcRzNugiBB2NBufKlsUgRCQL6X/SPN1Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QapETCjTncbYkTWkC7FzHOgSfNbfu6683mYKcjY68r+KWS0R1AbZV3puGl7Ktb/6y
	 Pw4TpUy/6q2zdF/2RqRWSmTv8Rdq8YvU58AcZH24No7EPwGkX3vDm1glDdBfKrPPtQ
	 cHtnhGptRLPS8uEDVaPt8gwYx21J3bVqq7pzXFSWU/50pGm8Y4dC32m3H8SZod494K
	 67WtqXVF4hWJ6gX6OYqp7cG8crlrI2k9eBnL6UO0f5bRTPszWoreiJZWeTd0rMa8I8
	 QGB0pwYF2fSjmSfWQL4sgXmZT1ShjvgSrRNVhIbhHTGdjc0B7tCqyvYt2hSJmpU0Ht
	 2LVOU6BCy+opQ==
Subject: Re: [PATCH net v3] net: sis190: fix lost TX queue wakeup between xmit
 and completion
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: romieu@fr.zoreil.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hdanton@sina.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 08:45:24 +0000
Message-ID: <179844752402.179043.1567926827474746080@kernel.org>
In-Reply-To: <179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn>
References: <179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn>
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

Critical: 0 (2) · High: 2 (2) · Medium: 0 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves a second lost-wakeup path open.
- [High] The new wake condition in sis190_tx_interrupt() can still wake a
  completely full TX ring, contrary to the commit message claim that it…
- [Low] The commit message describes a completion-side ordering bug that
  the pre-patch code did not have.
- [Low] The patch reworks a lockless handshake on tp->cur_tx and
  tp->dirty_tx but marks only one access.

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  sis190_tx_timeout() can race with sis190_tx_interrupt() on another CPU…
- [Critical] This problem wasn't introduced by this patch, but
  sis190_remove_one() calls cancel_work_sync(&tp->phy_task) before…
- [High] This problem wasn't introduced by this patch, but cur_tx and
  dirty_tx are published without ordering against the descriptor and…
- [High] This problem wasn't introduced by this patch, but
  sis190_tx_timeout() tears down the TX ring before the chip and the…
- [Medium] This problem wasn't introduced by this patch, but
  sis190_mii_probe() calls list_add(&tp->first_phy, &phy->list) with the…
- [Medium] This problem wasn't introduced by this patch, but on half-
  duplex links sis190_start_xmit() modifies a descriptor after handing…

--

net: sis190: fix lost TX queue wakeup between xmit and completion

This commit reworks the TX queue stop/wake handshake between
sis190_start_xmit() and sis190_tx_interrupt(). It replaces the pre-reclaim
queue_stopped snapshot with a check of the queue state and ring space after
tp->dirty_tx is published. It also upgrades the barriers on both sides to
full barriers.

Link: https://lore.kernel.org/netdev/179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn/

> 2. Missing store-load ordering on both sides:

[ ... ]

>    (arm64, powerpc, riscv). On the completion side, smp_wmb() after
>    publishing tp->dirty_tx does not order that store before checking
>    netif_queue_stopped(dev).

[Severity: Low]
This isn't a runtime problem, but is this description of the completion side
accurate? Before this patch, sis190_tx_interrupt() in
drivers/net/ethernet/sis/sis190.c never called netif_queue_stopped(). It only
tested the local snapshot:

	tp->dirty_tx = dirty_tx;
	smp_wmb();
	if (queue_stopped)
		netif_wake_queue(dev);

When queue_stopped was true, the first access to the XOFF bit was the
test_and_clear_bit() in netif_tx_wake_queue(), which is already fully
ordered. When it was false, XOFF was not examined at all, so that failure is
entirely the stale snapshot described in item 1.

Could the message say that smp_mb() is needed because of the newly added
netif_queue_stopped() check, and that the only store-load hole that existed
before was in sis190_start_xmit()?

> diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
> index ed5276d492b97..6fcc48f187dc4 100644
> --- a/drivers/net/ethernet/sis/sis190.c
> +++ b/drivers/net/ethernet/sis/sis190.c
> @@ -688,15 +688,9 @@ static void sis190_tx_interrupt(struct net_device *dev,
>  {
>  	struct net_device_stats *stats = &dev->stats;
>  	u32 pending, dirty_tx = tp->dirty_tx;
> -	/*
> -	 * It would not be needed if queueing was allowed to be enabled
> -	 * again too early (hint: think preempt and unclocked smp systems).
> -	 */
> -	unsigned int queue_stopped;
>  
>  	smp_rmb();
>  	pending = tp->cur_tx - dirty_tx;

[Severity: High]
This isn't a bug introduced by this patch, but are cur_tx and dirty_tx
published with enough ordering against the descriptors and skb slots they
cover?

In sis190_start_xmit() the barrier comes after the increment, so nothing
orders the OWNbit store before the new cur_tx:

	desc->status = cpu_to_le32(OWNbit | INTbit | DEFbit | CRCbit | PADbit);
	...
	tp->cur_tx++;

	smp_wmb();

In sis190_tx_interrupt() there is no read barrier between the cur_tx load
here and the later load of txd->status in the loop.

If a handler is running for an earlier completion on a weakly ordered CPU,
can it see the new cur_tx together with the old zeroed status? It would then
treat a just-queued frame as completed, and unmap and free its skb while the
device is about to read it.

In the other direction, tp->dirty_tx is stored with no barrier after the
descriptor and tp->Tx_skbuff[entry] are cleared. Can those late clearing
stores overwrite a slot that sis190_start_xmit() has already reused?

The barriers changed by this patch cover only the stop/wake handshake.

> -	queue_stopped = (pending == NUM_TX_DESC);
>  
>  	for (; pending; pending--, dirty_tx++) {
>  		unsigned int entry = dirty_tx % NUM_TX_DESC;

[Severity: Critical]
This is a pre-existing issue, but can this reclaim loop race with
sis190_tx_timeout() on another CPU and free the same skb twice?

sis190_tx_timeout() in drivers/net/ethernet/sis/sis190.c relies on tp->lock
to keep the handler out:

	/* Stop a shared interrupt from scavenging while we are. */
	spin_lock_irq(&tp->lock);
	sis190_tx_clear(tp);
	spin_unlock_irq(&tp->lock);

Neither sis190_irq() nor sis190_tx_interrupt() takes tp->lock, and the
timeout path never waits for a handler that is already running.

If a TX timeout coincides with completion handling, both CPUs can load the
same tp->Tx_skbuff[i] before either one clears it. Both would then unmap and
free that skb.

If sis190_tx_clear() gets there first, the handler can instead see the zeroed
status as a completion and dereference a NULL skb at:

	stats->tx_bytes += skb->len;

[Severity: High]
This is also a pre-existing issue, but does sis190_tx_timeout() tear down the
TX ring before the chip and the interrupt handler are quiesced? This overlaps
with the tp->lock question above, but the DMA and stale index parts look
separate.

The timeout path clears CmdTxEnb and IntrMask with posted writes, then calls
sis190_tx_clear(). The soft reset only happens afterwards, in
sis190_hw_start(). The writes are not unconditionally flushed, and there is no
wait for the Tx engine to stop.

Can the chip still be reading buffers while sis190_tx_clear() unmaps and
frees them?

For the index, suppose a handler on another CPU is in this loop with a local
dirty_tx of 70:

sis190_tx_timeout()
  sis190_tx_clear()
    tp->cur_tx = tp->dirty_tx = 0;

sis190_tx_interrupt()
  tp->dirty_tx = dirty_tx;	/* stores 70 */

On a later TX interrupt, would pending = tp->cur_tx - dirty_tx underflow, so
that the loop walks into an empty slot and dereferences a NULL skb?

sis190_down() has the ordering that seems to be needed: sis190_asic_down(),
then synchronize_irq(), then sis190_tx_clear(). Since ndo_tx_timeout runs in
timer context, where synchronize_irq() may not be usable, would the reset need
to move to a work item?

> @@ -722,8 +716,10 @@ static void sis190_tx_interrupt(struct net_device *dev,
>  
>  	if (tp->dirty_tx != dirty_tx) {
>  		tp->dirty_tx = dirty_tx;

[Severity: Low]
Should the other lockless accesses to tp->cur_tx and tp->dirty_tx be marked
as well? The patch adds READ_ONCE(tp->cur_tx) below, but these stay plain:

sis190_tx_interrupt():
	pending = tp->cur_tx - dirty_tx;
	tp->dirty_tx = dirty_tx;

sis190_start_xmit():
	tp->cur_tx++;
	dirty_tx = tp->dirty_tx;
	if (dirty_tx != tp->dirty_tx)

These are data races under the LKMM and can be reported by KCSAN. The herd7
result in the commit message applies here only if the accesses in the litmus
test match the source.

The re-check in sis190_start_xmit() also depends on the compiler emitting a
second load of tp->dirty_tx. On x86, __smp_mb__after_atomic() is an empty
statement, so that now relies on the memory clobber in set_bit().

Documentation/networking/driver.rst shows WRITE_ONCE() and READ_ONCE() for
ring indexes. Could the same be used here?

> -		smp_wmb();
> -		if (queue_stopped)
> +		/* Pairs with smp_mb__after_atomic() in sis190_start_xmit(). */
> +		smp_mb();
> +		if (netif_queue_stopped(dev) &&
> +		    (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC)
>  			netif_wake_queue(dev);

[Severity: High]
Can this still wake a completely full ring? The commit message says the check
"preserves the guard against waking a ring that was concurrently refilled",
but the two tests are not atomic with netif_wake_queue().

With NUM_TX_DESC = 64, dirty_tx = D and cur_tx = D+63:

CPU1 sis190_start_xmit()
  cur_tx = D+64, reads dirty_tx = D, stops the queue

CPU0 sis190_tx_interrupt()
  publishes dirty_tx = D+1
  sees the queue stopped, 63 < 64, decides to wake

CPU1 sis190_start_xmit()
  re-reads dirty_tx = D+1, wakes the queue itself
  next xmit: cur_tx = D+65, ring full again, stops the queue

CPU0 sis190_tx_interrupt()
  netif_wake_queue() clears the newer stop

sis190_start_xmit() has no index-based ring-full check on entry and relies
only on OWNbit. If the oldest descriptor still has OWNbit set, the next xmit
hits "BUG! Tx Ring full when queue awake!".

If the chip has completed that descriptor but it has not been reclaimed yet,
doesn't the next xmit overwrite tp->Tx_skbuff[entry], leaking the old skb and
its DMA mapping?

In that case cur_tx - dirty_tx becomes 65, and the equality test in
sis190_start_xmit() no longer stops the queue:

	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {

Reclaim can then visit the same slot twice and dereference a NULL skb at
skb->len on the second visit.

include/net/netdev_queues.h notes that this style of lockless wake does not
prevent false wake ups, and that drivers should check for ring full at the
start of the xmit handler. Would a cur_tx - dirty_tx >= NUM_TX_DESC check,
with stop and re-check, at the top of sis190_start_xmit() close this?

>  	}
>  }
> @@ -1242,7 +1238,8 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
>  	dirty_tx = tp->dirty_tx;
>  	if ((tp->cur_tx - NUM_TX_DESC) == dirty_tx) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		/* Pairs with smp_mb() in sis190_tx_interrupt(). */
> +		smp_mb__after_atomic();
>  		if (dirty_tx != tp->dirty_tx)
>  			netif_wake_queue(dev);

[Severity: High]
Does the other netif_stop_queue() call in sis190_start_xmit() need the same
treatment? The OWNbit branch at the top of the function stops the queue with
no barrier and no re-check:

	if (unlikely(le32_to_cpu(desc->status) & OWNbit)) {
		netif_stop_queue(dev);
		netif_err(tp, tx_err, dev,
			  "BUG! Tx Ring full when queue awake!\n");
		return NETDEV_TX_BUSY;
	}

This branch needs an awake queue on a full ring, which the wake race described
above can still produce. If the ring then drains completely between the OWNbit
read and the stop:

sis190_start_xmit()
  reads desc->status, OWNbit set

sis190_tx_interrupt()
  reclaims all outstanding descriptors
  netif_queue_stopped(dev) is false, no wake

sis190_start_xmit()
  netif_stop_queue(dev)
  return NETDEV_TX_BUSY

The ring is now empty, so no further TX completion will arrive to wake the
queue. Wouldn't it stay stopped until dev_watchdog() calls
sis190_tx_timeout(), which is the failure this patch sets out to fix?

Could this branch use the same stop, full barrier, re-check and wake sequence
as the ring-full path here?

[Severity: Medium]
This isn't a bug introduced by this patch, but on half-duplex links, does
sis190_start_xmit() modify the descriptor after the chip already owns it?

	desc->status = cpu_to_le32(OWNbit | INTbit | DEFbit | CRCbit | PADbit);
	if (tp->negotiated_lpa & (LPA_1000HALF | LPA_100HALF | LPA_10HALF)) {
		/* Half Duplex */
		desc->status |= cpu_to_le32(COLEN | CRSEN | BKFEN);
		if (tp->negotiated_lpa & (LPA_1000HALF | LPA_1000FULL))
			desc->status |= cpu_to_le32(EXTEN | BSTEN); /* gigabit HD */
	}

If the Tx engine is already working through earlier descriptors, it could
fetch this one without COLEN, CRSEN and BKFEN.

If the chip also writes back completion status between the load and store of
one of these updates, the store would put OWNbit back on a finished
descriptor. sis190_tx_interrupt() would then stop at that entry until the
watchdog resets the device.

Could the full status value be built in a local variable and written once
after the wmb()?

[Severity: Critical]
This is a pre-existing issue, but can phy_task run after the net_device has
been freed? sis190_remove_one() in drivers/net/ethernet/sis/sis190.c cancels
the work before unregistering the device:

	sis190_mii_remove(dev);
	cancel_work_sync(&tp->phy_task);
	unregister_netdev(dev);
	sis190_release_board(pdev);

If the interface is up when the device is removed, both sis190_phy_timer()
and the LinkChange branch in sis190_irq() can call
schedule_work(&tp->phy_task) after the cancel. sis190_down() and
sis190_close() stop the timer and the interrupt later, but nothing cancels or
flushes the work again.

sis190_release_board() then calls iounmap() and free_netdev(). A phy_task that
is still pending, or blocked in rtnl_lock(), would be using freed memory,
including the work_struct itself.

Should cancel_work_sync() move to after unregister_netdev() and before
sis190_release_board()?

[Severity: Medium]
This isn't a bug introduced by this patch, but are the list_add() arguments
swapped in sis190_mii_probe() in drivers/net/ethernet/sis/sis190.c?

	list_add(&tp->first_phy, &phy->list);

The prototype is list_add(new, head), so this inserts the list head into the
new entry's list. When more than one PHY address responds, only the last
sis190_phy stays reachable from tp->first_phy.

Doesn't that leak the earlier sis190_phy allocations, since sis190_free_phy()
walks from first_phy? sis190_default_phy() walks the same list, so it would
only consider the last PHY when choosing a transceiver.

Should this be list_add(&phy->list, &tp->first_phy), or list_add_tail() with
the same argument order?

>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179810094455.2581819.8787085895799823873%40otcaix.iscas.ac.cn
