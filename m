Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706526;
	b=sOUqQs1W0/rwpo1s4a1n1dBnkNJjgR+h8p09t+LE/3iiwS1mKM2K5JwtW8dl37EMVPgY
	 AgsREVmOZZAS9QqMMKRPe7FbBSSWorgTLzCmPAxEmVeSMvk1CcuhY3Qeu026QXd2qHBsi
	 rpcVBDhsDxmCXEWaaFFyfgrfqphl2jx9oRUoEVwDSu6JOcNlb7ucjHEzXuYEEOq7wpmEe
	 X4c6/SO2RtlwC9kwGU+Aqp/HiuCXdTKg5cKISgBOOwd9cPP/+NMIdsWGotOpwVGQR6VCv
	 vHRI7XHojNIBa4RU7/wROBXefZZ44HqdeIp9urTxAYt+yua9WHIsit/hooQYdNODpSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706526;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=k/wRvRbd6fwRMGKlJ7SRp4wiLTy43wZSzn09FVGY7gI=;
	b=Kv2OEv/VIccGvs7MPZjpk45LEe1g+htgl6bTJ3fl70Nqq3HvdSpzsoZjmVkwi4ZpXYCy
	 g7pCjUqcOj6PMQPr0BYpnqDrSrlgF9SbSNdliwYVK3/z9t56e7eZnuq4be+jlrhz7Ux1T
	 485cZkdTKE9WAoMJOAGWVi9e2Y2MWRDFzqNi54rgwJErENeWP4lCsdj3Qz2U6VaeaAlBG
	 TwGsj4XJ8A3Qe1VaWD2yeYfnHJqiStq9x1VttkxvwHxFqUEr6VywcxnPgxQzw1PTkH1GP
	 Tz1Zrol5evx25NOzQBbUxT/XET1MhXPBDRBfCvKg4NBK4JF4kyPAeEzgAAkT7pxceMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQt2HjwP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92180606A31F;
	Thu, 31 Dec 2026 08:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XQt2HjwP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9A71F000DA;
	Thu, 31 Dec 2026 08:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798706526;
	bh=k/wRvRbd6fwRMGKlJ7SRp4wiLTy43wZSzn09FVGY7gI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XQt2HjwPFS89q23eVitSuMFcE48HWs+lbHXcSHy1dly2fhpf3jXUzDbg9gUtV48Ta
	 Wee5luVU1xKX59hycbTMp64lWBLSw3Ga7NfrEuq/9PXe2/HHL6EN3503AlGgTUOK7r
	 lLfoSDd5FITWopH5vUiMWo61OibRvSiZzN1pYKsEPNEhiY6rOP7KKj1CsUubAa2Kx3
	 +aK06vz4RRb1HrQa/WCG2jUUefo+Tsc8ANPzShK7g7W31CoSGiXU8sZRf/pWleWYrQ
	 TLPgHLWNGy9worTLL5bQEjvlpTZhitxFahwix6Fe2RBGJqc0QOYXlo4tJ3pazhLUZo
	 Tpr7Jgeo6akKQ==
Subject: Re: [PATCH net v4] net: sis190: fix lost TX queue wakeup between xmit
 and completion
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: romieu@fr.zoreil.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hdanton@sina.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 08:42:05 +0000
Message-ID: <179870652526.2435140.4482255652810982785@kernel.org>
In-Reply-To: <179851203077.207009.14027593771425007674@otcaix.iscas.ac.cn>
References: <179851203077.207009.14027593771425007674@otcaix.iscas.ac.cn>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (4) · Medium: 0 (4) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The patch makes tp->dirty_tx the gate that lets
  sis190_start_xmit() reuse a TX slot, but dirty_tx is published and…
- [Low] The new ring-full guard at the top of sis190_start_xmit()
  (drivers/net/ethernet/sis/sis190.c:1198-1200) returns NETDEV_TX_BUSY…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  sis190_tx_timeout() (drivers/net/ethernet/sis/sis190.c:1573-1584) can…
- [High] This problem wasn't introduced by this patch, but
  sis190_remove_one() (drivers/net/ethernet/sis/sis190.c:1943-1946)…
- [High] This problem wasn't introduced by this patch, but tp->cur_tx is
  published and consumed without the ordering needed to protect the…
- [High] This problem wasn't introduced by this patch, but
  sis190_tx_timeout() (drivers/net/ethernet/sis/sis190.c:1565-1584)…
- [Medium] This problem wasn't introduced by this patch, but when
  dma_map_single() fails, sis190_start_xmit()…
- [Medium] This problem wasn't introduced by this patch, but on half-
  duplex links sis190_start_xmit()…
- [Medium] This problem wasn't introduced by this patch, but
  sis190_tx_timeout() (drivers/net/ethernet/sis/sis190.c:1577-1579)…
- [Medium] This problem wasn't introduced by this patch, but
  sis190_rx_interrupt() (drivers/net/ethernet/sis/sis190.c:590-593)…

--

net: sis190: fix lost TX queue wakeup between xmit and completion

This commit reworks the lockless TX queue stop/wake handshake between
sis190_start_xmit() and sis190_tx_interrupt(). It drops the stale
queue_stopped snapshot on the completion side, adds smp_mb() after publishing
tp->dirty_tx, and adds sis190_tx_avail() with netif_subqueue_maybe_stop()
checks at the start and end of sis190_start_xmit().

Link: https://lore.kernel.org/netdev/179810094455.2581819.8787085895799823873@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179790806013.1290947.7903106532099804083@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.1650924786462437855@otcaix.iscas.ac.cn/

> diff --git a/drivers/net/ethernet/sis/sis190.c b/drivers/net/ethernet/sis/sis190.c
> index ed5276d492b97..29a2b94053cde 100644
> --- a/drivers/net/ethernet/sis/sis190.c
> +++ b/drivers/net/ethernet/sis/sis190.c

[ ... ]

> @@ -688,15 +689,9 @@ static void sis190_tx_interrupt(struct net_device *dev,
>  {
>  	struct net_device_stats *stats = &dev->stats;
>  	u32 pending, dirty_tx = tp->dirty_tx;

[Severity: Medium]
This isn't a bug introduced by this patch, but is a dma_rmb() missing in
sis190_rx_interrupt(), just above this function?

drivers/net/ethernet/sis/sis190.c:sis190_rx_interrupt() {
    ...
		if (le32_to_cpu(desc->status) & OWNbit)
			break;

		status = le32_to_cpu(desc->PSize);
    ...
}

The NIC writes the receive result into PSize before releasing the descriptor
through status. The branch on OWNbit doesn't order the two loads, so a weakly
ordered CPU can see OWNbit clear and still use the PSize value from before the
write-back.

sis190_give_to_asic() sets PSize to 0 when arming the descriptor. With that
stale value, would sis190_rx_pkt_err() see CRCOK missing, count a good frame
as a CRC error and drop it?

[ ... ]

> @@ -721,9 +716,11 @@ static void sis190_tx_interrupt(struct net_device *dev,
>  	}
>  
>  	if (tp->dirty_tx != dirty_tx) {
> -		tp->dirty_tx = dirty_tx;
> -		smp_wmb();
> -		if (queue_stopped)
> +		WRITE_ONCE(tp->dirty_tx, dirty_tx);

[Severity: High]
Is the slot cleanup in sis190_tx_interrupt() ordered before this dirty_tx
store on weakly ordered SMP systems?

With this patch, dirty_tx decides when sis190_start_xmit() may reuse a slot.
The reclaim loop does this for each slot:

		sis190_unmap_tx_skb(tp->pci_dev, skb, txd);
		tp->Tx_skbuff[entry] = NULL;
		dev_consume_skb_irq(skb);

where sis190_unmap_tx_skb() ends with a memset() of the descriptor. The new
smp_mb() comes only after dirty_tx is published, so it doesn't order those
stores before it.

On the transmit side, sis190_tx_avail() uses READ_ONCE(), and
netif_txq_maybe_stop() issues no barrier when space is available. Nothing
orders the dirty_tx load before the desc->status load.

Can the cleanup overwrite a newly queued frame?

CPU0 sis190_tx_interrupt()          CPU1 sis190_start_xmit()
  dirty_tx store becomes visible
                                      sees the new dirty_tx, slot is free
                                      Tx_skbuff[entry] = skb
                                      fills desc, sets OWNbit
  Tx_skbuff[entry] = NULL lands
  memset(desc) lands

That would lose the new skb pointer and its descriptor.

Can CPU1 also see the new dirty_tx but a stale OWNbit? It would then take this
branch, which stops the queue with no re-check:

	if (unlikely(le32_to_cpu(desc->status) & OWNbit)) {
		netif_stop_queue(dev);

If CPU0 has already made its last wake decision, TX would stay stopped until
dev_watchdog() fires.

Would it work to publish dirty_tx with smp_store_release() (or put smp_wmb()
before the store) while keeping the smp_mb() after it, read it with
smp_load_acquire() in sis190_tx_avail(), and re-check after stopping in the
OWNbit branch?

> +		/* Pairs with netif_subqueue_maybe_stop() in sis190_start_xmit(). */
> +		smp_mb();
> +		if (netif_queue_stopped(dev) &&
> +		    (READ_ONCE(tp->cur_tx) - dirty_tx) < NUM_TX_DESC)
>  			netif_wake_queue(dev);
>  	}
>  }

[Severity: High]
This is a pre-existing issue, but can sis190_tx_timeout() free TX skbs while
sis190_tx_interrupt() is still using them on another CPU?

drivers/net/ethernet/sis/sis190.c:sis190_tx_timeout() {
    ...
	/* Disable interrupts by clearing the interrupt mask. */
	SIS_W32(IntrMask, 0x0000);

	/* Stop a shared interrupt from scavenging while we are. */
	spin_lock_irq(&tp->lock);
	sis190_tx_clear(tp);
	spin_unlock_irq(&tp->lock);
    ...
}

Neither sis190_irq() nor sis190_tx_interrupt() takes tp->lock, and there is no
synchronize_irq() here, so a handler that is already running isn't excluded:

CPU0 sis190_tx_timeout()            CPU1 sis190_tx_interrupt()
                                      skb = tp->Tx_skbuff[entry]
  sis190_tx_clear()
    sis190_unmap_tx_skb(skb)
    Tx_skbuff[entry] = NULL
    dev_kfree_skb(skb)
                                      reads skb->len
                                      sis190_unmap_tx_skb(skb)
                                      dev_consume_skb_irq(skb)

Could this lead to a use-after-free and double free of the skb? If CPU1 loads
Tx_skbuff[entry] after it was cleared, could it dereference a NULL skb
instead?

sis190_down() does call synchronize_irq() before sis190_tx_clear().

[Severity: Medium]
This is also a pre-existing issue, but should sis190_tx_clear() be calling
dev_kfree_skb() when sis190_tx_timeout() holds tp->lock with interrupts
disabled?

drivers/net/ethernet/sis/sis190.c:sis190_tx_clear() {
    ...
		sis190_unmap_tx_skb(tp->pci_dev, skb, tp->TxDescRing + i);
		tp->Tx_skbuff[i] = NULL;
		dev_kfree_skb(skb);
    ...
}

dev_kfree_skb() is consume_skb(), and the comment in include/linux/netdevice.h
says that must not be called with hardware interrupts disabled. This happens
on every TX timeout that has frames pending in Tx_skbuff[].

Would dev_kfree_skb_any() or dev_kfree_skb_irq() be a better fit?

> @@ -1177,15 +1174,31 @@ static int sis190_close(struct net_device *dev)
>  	return 0;
>  }
>  
> +static u32 sis190_tx_avail(struct sis190_private *tp)
> +{
> +	u32 used = tp->cur_tx - READ_ONCE(tp->dirty_tx);
> +
> +	return used < NUM_TX_DESC ? NUM_TX_DESC - used : 0;
> +}
> +

[Severity: High]
This isn't a bug introduced by this patch, but does sis190_tx_timeout() unmap
and free the TX buffers before the NIC is known to have stopped?

drivers/net/ethernet/sis/sis190.c:sis190_tx_timeout() {
    ...
		SIS_W8(TxControl, tmp8 & ~CmdTxEnb);
    ...
	SIS_W32(IntrMask, 0x0000);
    ...
	sis190_tx_clear(tp);
    ...
	/* ...and finally, reset everything. */
	sis190_hw_start(dev);
    ...
}

The TxControl and IntrMask writes are posted. The only register reads between
them and sis190_tx_clear() are netif_info() arguments, evaluated only when
tx_err logging is enabled, which it isn't by default. The soft reset happens
later, in sis190_hw_start().

If the timeout fires with descriptors still owned by the NIC, can it still be
reading those buffers by DMA when they are freed?

The indexes also look exposed to a handler that is still running. If
sis190_tx_interrupt() stores its old dirty_tx after sis190_tx_clear() has done:

	tp->cur_tx = tp->dirty_tx = 0;

then cur_tx is 0 and dirty_tx is non-zero, so used wraps to a very large value
and sis190_tx_avail() returns 0.

With the new entry guard, would the next transmit then stop the queue and
return NETDEV_TX_BUSY on an empty ring until another timeout?

Could the chip and the interrupt handler be quiesced before the ring is
cleared?

>  static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
>  				     struct net_device *dev)
>  {

[ ... ]

> +	/*
> +	 * Lockless wakeups can race with a full ring; stop and re-check
> +	 * before touching Tx_skbuff[] or the next descriptor.
> +	 * Pairs with smp_mb() in sis190_tx_interrupt().
> +	 */
> +	if (unlikely(!netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp),
> +						1, 1)))
> +		return NETDEV_TX_BUSY;

[Severity: Low]
Should this new check in sis190_start_xmit() log the ring-full case?

When a false wakeup hits a full ring, sis190_tx_avail() returns 0 and this
returns NETDEV_TX_BUSY silently. The existing message further down is now
reached only when at least one slot was just reported free:

	if (unlikely(le32_to_cpu(desc->status) & OWNbit)) {
		netif_stop_queue(dev);
		netif_err(tp, tx_err, dev,
			  "BUG! Tx Ring full when queue awake!\n");
		return NETDEV_TX_BUSY;
	}

At that point the ring isn't full. The branch means that OWNbit disagrees with
the cur_tx/dirty_tx indexes.

The example in Documentation/networking/driver.rst puts this warning on the
descriptor availability check. Could the message move here, and the OWNbit
branch get its own wording?

> +
>  	if (unlikely(skb->len < ETH_ZLEN)) {
>  		if (skb_padto(skb, ETH_ZLEN)) {
>  			dev->stats.tx_dropped++;

[Severity: Medium]
This is a pre-existing issue, but what happens to the skb in
sis190_start_xmit() when dma_map_single() fails?

drivers/net/ethernet/sis/sis190.c:sis190_start_xmit() {
    ...
	if (dma_mapping_error(&tp->pci_dev->dev, mapping)) {
		netif_err(tp, tx_err, dev,
				"PCI mapping failed, dropping packet");
		return NETDEV_TX_BUSY;
	}
    ...
}

The message says the packet is dropped, but NETDEV_TX_BUSY asks the stack to
retry it. sch_direct_xmit() calls dev_requeue_skb(), which reschedules the
qdisc, and dequeue_skb() picks the same skb first because the queue was never
stopped.

If mapping keeps failing, for example when swiotlb slots run out, does this
retry repeatedly and block all TX behind that packet?

Should this path free the skb, increment tx_dropped and return NETDEV_TX_OK?

> @@ -1233,19 +1246,14 @@ static netdev_tx_t sis190_start_xmit(struct sk_buff *skb,
>  			desc->status |= cpu_to_le32(EXTEN | BSTEN); /* gigabit HD */
>  	}
>  

[Severity: Medium]
This isn't a bug introduced by this patch, but on half-duplex links, is
sis190_start_xmit() modifying the descriptor after handing it to the NIC?

	desc->status = cpu_to_le32(OWNbit | INTbit | DEFbit | CRCbit | PADbit);
	if (tp->negotiated_lpa & (LPA_1000HALF | LPA_100HALF | LPA_10HALF)) {
		/* Half Duplex */
		desc->status |= cpu_to_le32(COLEN | CRSEN | BKFEN);

If the TX engine is still running from an earlier packet, it may be able to
fetch the descriptor before COLEN, CRSEN and BKFEN are set. This depends on
when the hardware fetches descriptors.

Could the read-modify-write also overwrite a completion status written back by
the NIC and set OWNbit again, so that reclaim stops at that entry?

Would it be safer to build the full status in a local variable and write it
once after the wmb()?

> -	tp->cur_tx++;
> +	WRITE_ONCE(tp->cur_tx, tp->cur_tx + 1);
>  
>  	smp_wmb();

[Severity: High]
This is a pre-existing issue, but is the OWNbit store to desc->status ordered
before this cur_tx store in sis190_start_xmit()?

The wmb() is before the desc->status store and the smp_wmb() is after the
cur_tx store, so nothing separates the two. The reader has a similar gap,
because its barrier comes before the cur_tx load:

drivers/net/ethernet/sis/sis190.c:sis190_tx_interrupt() {
    ...
	smp_rmb();
	pending = READ_ONCE(tp->cur_tx) - dirty_tx;

	for (; pending; pending--, dirty_tx++) {
    ...
		u32 status = le32_to_cpu(txd->status);
    ...
}

On a weakly ordered SMP system, can sis190_tx_interrupt() see the new cur_tx
together with the zeroed status left by an earlier reclaim of that slot?

The OWNbit check would then pass for a frame that hasn't been sent. The
handler would either unmap and free an skb the NIC is about to read, or
dereference a NULL Tx_skbuff[entry] when reading skb->len.

The READ_ONCE()/WRITE_ONCE() annotations added here don't provide this
ordering. Would smp_store_release() for cur_tx here and smp_load_acquire() in
sis190_tx_interrupt() close it?

>  
>  	SIS_W32(TxControl, 0x1a00 | CmdReset | CmdTxEnb);
>  

[ ... ]

> +	/* Pairs with smp_mb() in sis190_tx_interrupt(). */
> +	netif_subqueue_maybe_stop(dev, 0, sis190_tx_avail(tp), 1, 1);
>  out:
>  	return NETDEV_TX_OK;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can phy_task run after the
netdev is freed when sis190_remove_one() is called with the interface up?

drivers/net/ethernet/sis/sis190.c:sis190_remove_one() {
    ...
	cancel_work_sync(&tp->phy_task);
	unregister_netdev(dev);
	sis190_release_board(pdev);
}

After cancel_work_sync() returns, both sis190_phy_timer() and a LinkChange
interrupt in sis190_irq() can still call:

	schedule_work(&tp->phy_task);

Those sources are stopped only later, through this path:

unregister_netdev()
  sis190_close()
    sis190_down()
    free_irq()

Nothing cancels the work a second time. sis190_release_board() then calls
iounmap() and free_netdev(), and the work_struct is embedded in the freed
netdev private data.

If the work is still pending, or blocked in rtnl_lock() at that point, would
sis190_phy_task() then access freed memory?

Could the cancel_work_sync() move to between unregister_netdev() and
sis190_release_board()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179851203077.207009.14027593771425007674%40otcaix.iscas.ac.cn
