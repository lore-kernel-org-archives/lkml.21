Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447708;
	b=Yb5HZaXK6mW8tqU4osutdLTjjjXeBmFDMZKZMPPXhZ7SC742WVFZ9GBrrwGrAxy6Vnnc
	 o5x/thn5fdhIOyk4RtHoNrKHcqddlPygl/PzmZ98X9KudKE1RuLVXcTsBW4F8yx2/irSe
	 nUCP10sZJxVkh2AORBzyUSut4c3w1kyEYLnl3xarABmotAfiWJ7W4sdEZjvZMSdYIN4KA
	 QvKBUZAi0ucUhfgGDQU7NjPj+B8SemV6K6wECW9i2D/coiol+W3XE2c5oHvZ1s+i8WpRd
	 1bO9wzvArwZpedGqb9LDBeIg6Wv7aTvcd7AbDIQaxGg/giyFgyD5GZQKIeHErltmXFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447708;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=c5DH0holZ/CwZpKYBWDqhANr4rMII63pvND+e/cYjxg=;
	b=kIJ7IaYrPfnqnfWJwg7B0ndxAMu1qlJ8A37T28jRcUKeOM5jTJ3GmV9HciyIUptAlhq2
	 TIGh7J5nWIPBGYydGrJSvvtvg7nCQsTomGMdtlofTrQTtP6aIqKfiiIRciJ+KkGWSnShG
	 8y/E6cDAtpWsHGHWScWKMNk/z7wyUHWLoH8fgyDpqxeiZZ9i38d0cVRIpl7DEmrKikmTJ
	 zAh/YzrLwOHLyTj9uXG/NEfmK1mxnkQeoqYPDn55XYOQFX8Hj+uI5BoO16KPHFkApvMn7
	 L8stOOx6CqGEuyoUjq4D65rKoJPXOtL8JvyU3/1lb5DP3QmlS3kPQOK2A6jZgQh1ITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WVC/yuAw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50985606A31F;
	Mon, 28 Dec 2026 08:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVC/yuAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5DB1F000D9;
	Mon, 28 Dec 2026 08:48:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798447708;
	bh=c5DH0holZ/CwZpKYBWDqhANr4rMII63pvND+e/cYjxg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WVC/yuAwNFl4aQgiOTXx7cp7+4yThyqYbY3daXCx5Jv6noVv1PpAgCTKD80DFuQnM
	 7Em/YuhIAxFG2KfODNDEPrLcSHvybZljNokbtVQ1Ree49fmksN8diI4jWEZjjzUfhA
	 mRnfvLMPjnM/uaz7mH5ljm72P0m604uqlrmsjcmd09EgnZAxU8Uct0BZj1UwEsY9DK
	 T3+kuFDJ4IuYu9gOK8Teno225poDsH0UtKb6mtKcYsJsOQ2EU971noFShairLas290
	 Rx91R+tnehhlOBgW0Oop7zcRu/mRXmgupnZkMxm/kKIDSsHdlmrRhIb9dkdKKbRviS
	 MiXijydy0B03g==
Subject: Re: [PATCH net v2] net: via-rhine: pair full memory barriers on TX
 queue stop and wake
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: kevinbrace@bracecomputerlab.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 28 Dec 2026 08:48:27 +0000
Message-ID: <179844770716.179043.15261604890672480369@kernel.org>
In-Reply-To: <179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn>
References: <179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn>
X-sashiko-severity: Medium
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

Critical: 0 (1) · High: 0 (5) · Medium: 1 (1) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: via-rhine: redundant smp_mb() in rhine_tx() instead of
  BQL helper

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  rhine_start_tx() in drivers/net/ethernet/via/via-rhine.c leaves a…
- [High] This problem wasn't introduced by this patch, but rhine_close()
  in drivers/net/ethernet/via/via-rhine.c cancels slow_event_task before…
- [High] This problem wasn't introduced by this patch, but
  rhine_reset_task() in drivers/net/ethernet/via/via-rhine.c tears down…
- [High] This problem wasn't introduced by this patch, but rhine_tx() in
  drivers/net/ethernet/via/via-rhine.c has no read barrier between…
- [High] This problem wasn't introduced by this patch, but
  rhine_start_tx() in drivers/net/ethernet/via/via-rhine.c can send…
- [High] This problem wasn't introduced by this patch, but the RX
  copybreak path of rhine_rx() in drivers/net/ethernet/via/via-rhine.c…
- [Medium] This problem wasn't introduced by this patch, but rhine_tx()
  in drivers/net/ethernet/via/via-rhine.c loses the VLAN tag when it re-…
- [Low] This problem wasn't introduced by this patch, but the "IIId.
- [Low] This problem wasn't introduced by this patch, but the stop/wake
  handshake in drivers/net/ethernet/via/via-rhine.c still uses plain C…

--

net: via-rhine: pair full memory barriers on TX queue stop and wake

This commit replaces smp_rmb() with smp_mb__after_atomic() after
netif_stop_queue() in rhine_start_tx(), and smp_wmb() with smp_mb() after
the rp->dirty_tx store in rhine_tx(). The goal is to close a
store-buffering race where the TX queue stays stopped because each side
misses the other side's update.

Link: https://lore.kernel.org/netdev/179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn/

All of the comments below are about pre-existing issues in via-rhine.c, not
problems introduced by this patch.

> diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
> index dbbbaf7f20ac9..9f6f43c1d9970 100644
> --- a/drivers/net/ethernet/via/via-rhine.c
> +++ b/drivers/net/ethernet/via/via-rhine.c
> @@ -1868,7 +1868,8 @@ static netdev_tx_t rhine_start_tx(struct sk_buff *skb,
>  	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
>  	if (rhine_tx_queue_full(rp)) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		/* Pairs with smp_mb() in rhine_tx(). */
> +		smp_mb__after_atomic();

[Severity: Low]
This is a pre-existing issue, but should the "IIId. Synchronization" comment
near the top of via-rhine.c be updated to match the protocol these new
barrier comments describe?

It currently says:

    The driver runs as two independent, single-threaded flows of control. One
    is the send-packet routine, which enforces single-threaded use by the
    netdev_priv(dev)->lock spinlock.

It also says the interrupt handler reaps TX, and that the queue is woken when
at least half of the entries in the Rx ring are available.

In the code, rhine_start_tx() never takes rp->lock, rhine_tx() is called from
rhine_napipoll(), and the wake condition only looks at TX occupancy:

    if (!rhine_tx_queue_full(rp) && netif_queue_stopped(dev)) {

Could a reader who trusts the old text conclude that the barriers are
redundant?

>  		/* Rejuvenate. */
>  		if (!rhine_tx_queue_full(rp))
>  			netif_wake_queue(dev);

[Severity: Critical]
This isn't a bug introduced by this patch, but can rhine_start_tx() leave a
dangling skb pointer in rp->tx_skbuff[] when dma_map_single() fails?

The slot is filled before the mapping is attempted, and the error path frees
the skb without clearing it:

drivers/net/ethernet/via/via-rhine.c:rhine_start_tx() {
    ...
	rp->tx_skbuff[entry] = skb;
    ...
		if (dma_mapping_error(hwdev, rp->tx_skbuff_dma[entry])) {
			dev_kfree_skb_any(skb);
			rp->tx_skbuff_dma[entry] = 0;
			dev->stats.tx_dropped++;
			return NETDEV_TX_OK;
		}
    ...
}

cur_tx is not advanced, so the next transmit would overwrite the slot. If
rhine_close(), rhine_reset_task() or rhine_resume() runs before that happens,
free_tbufs() walks every slot regardless of cur_tx and dirty_tx:

		if (rp->tx_skbuff[i]) {
			...
			dev_kfree_skb(rp->tx_skbuff[i]);
		}

Does that free the same skb a second time?

The oversized packet path in rhine_start_tx() already does
rp->tx_skbuff[entry] = NULL after freeing. Should the mapping error path do
the same?

[Severity: High]
This is a pre-existing issue, but can rhine_start_tx() send stale swiotlb
bounce buffer contents as Ethernet padding for frames shorter than ETH_ZLEN?

On the direct-map path, skb_padto() zeroes the tail padding but leaves
skb->len unchanged. The mapping then covers only skb->len bytes, while the
descriptor asks the NIC to fetch ETH_ZLEN bytes:

	if (skb_padto(skb, ETH_ZLEN))
		return NETDEV_TX_OK;
    ...
			dma_map_single(hwdev, skb->data, skb->len,
				       DMA_TO_DEVICE);
    ...
	rp->tx_ring[entry].desc_length =
		cpu_to_le32(TXDESC | (skb->len >= ETH_ZLEN ? skb->len : ETH_ZLEN));

If the mapping is bounced, swiotlb_tbl_map_single() copies only the mapped
size into the slot:

	swiotlb_bounce(dev, tlb_addr, mapping_size, DMA_TO_DEVICE, pool);

Would the remaining ETH_ZLEN - skb->len bytes then be whatever an earlier
mapping left in the slot, and go out on the wire? A short ARP reply would be
one example of such a frame.

Would it make sense to map and unmap max(skb->len, ETH_ZLEN), or to use
skb_put_padto() instead?

> @@ -1989,8 +1990,11 @@ static void rhine_tx(struct net_device *dev)
>  	}
>  

[Severity: High]
This isn't a bug introduced by this patch, but is there a missing read
barrier in rhine_tx() between the rp->cur_tx load and the descriptor loads in
the loop above?

The only smp_rmb() comes before the cur_tx load:

	smp_rmb();
	cur_tx = rp->cur_tx;
	/* find and cleanup dirty tx descriptors */
	while (dirty_tx != cur_tx) {
		unsigned int entry = dirty_tx % TX_RING_SIZE;
		u32 txstatus = le32_to_cpu(rp->tx_ring[entry].tx_status);

The producer in rhine_start_tx() writes the descriptor, then does wmb(), then
rp->cur_tx++. On the consumer side the loop condition is only a control
dependency, which doesn't order one load against a later load.

On weakly ordered SMP systems, can this happen while a packet is being queued
in slot N?

CPU1 rhine_tx()                      CPU0 rhine_start_tx()
  loads old tx_status for slot N
  (DescOwn clear)
                                       tx_skbuff[N] = skb
                                       tx_status |= DescOwn
                                       wmb()
                                       cur_tx++
  loads new cur_tx, accepts slot N

If tx_skbuff[N] is also stale it is NULL, and skb->len is a NULL pointer
dereference. If it is current, the skb is unmapped and freed while the NIC
still owns the descriptor.

Would an smp_rmb() after the cur_tx load, or smp_load_acquire() paired with a
release store in rhine_start_tx(), close this?

[Severity: Medium]
This is a pre-existing issue, but does rhine_tx() lose the VLAN tag when it
re-arms a descriptor for retransmission?

On TX error status 0x0800 or 0x1000 (or 0x0002 on Rhine-I), the loop keeps
the skb and overwrites the whole status word:

				rp->tx_ring[entry].tx_status = cpu_to_le32(DescOwn);
				break; /* Keep the skb - we try again */

For tagged frames, rhine_start_tx() stored the VID and PCP in that same word
and requested tag insertion in desc_length:

		rp->tx_ring[entry].tx_status = cpu_to_le32((vid_pcp) << 16);
		/* request tagging */
		rp->tx_ring[entry].desc_length |= cpu_to_le32(0x020000);

The tag request stays set, so rhine_restart_tx() kicks the descriptor again
as a tagged frame. Would the retried frame then go out with VID 0 and
priority 0?

Could the retry path rebuild the VID/PCP bits from the retained skb before
setting DescOwn?

>  	rp->dirty_tx = dirty_tx;

[Severity: Low]
This is a pre-existing issue, but should the lockless accesses to
rp->dirty_tx and rp->cur_tx in this handshake be marked with READ_ONCE() and
WRITE_ONCE()?

rhine_tx() runs from NAPI without the TX queue lock and does:

	cur_tx = rp->cur_tx;
	...
	rp->dirty_tx = dirty_tx;

Concurrently, rhine_start_tx() does rp->cur_tx++ under the TX queue lock and
reads dirty_tx through rhine_tx_queue_full():

	return (rp->cur_tx - rp->dirty_tx) >= TX_QUEUE_LEN;

There is no common lock, so these are data races under the LKMM and KCSAN can
report them. The barriers added here also act as compiler barriers, so this
doesn't appear to reopen the lost wakeup.

> -	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
> -	smp_wmb();
> +	/*
> +	 * Pity we can't rely on the nearby BQL completion implicit barrier.
> +	 * Pairs with smp_mb__after_atomic() in rhine_start_tx().
> +	 */
> +	smp_mb();
>  
>  	netdev_completed_queue(dev, pkts_compl, bytes_compl);
>  

[Severity: Medium]
Does this add a second full barrier to every TX completion batch when
CONFIG_BQL=y, which is the default?

netdev_completed_queue() is called right after the new smp_mb(), and
netdev_tx_completed_queue() already issues its own full barrier whenever
bytes is non-zero:

	smp_mb(); /* NOTE: netdev_txq_completed_mb() assumes this exists */

So each rhine_tx() call from rhine_napipoll() that reaps packets now
runs two full barriers almost back to back. A call that reaps nothing
also runs one, although rp->dirty_tx has not advanced and there is no
new value to order.

On x86 the old smp_wmb() was only a compiler barrier, so this is an
extra serializing instruction there even with CONFIG_BQL=y. The
changelog only describes the completion side changing for CONFIG_BQL=n.

The ordering itself looks correct, so this is a hot path cost rather
than a functional problem. However, include/net/netdev_queues.h already
has netdev_txq_completed_mb() for this case:

	if (IS_ENABLED(CONFIG_BQL))
		netdev_tx_completed_queue(dev_queue, pkts, bytes);
	else if (bytes)
		smp_mb();

Could rhine_tx() call netdev_txq_completed_mb() on
netdev_get_tx_queue(dev, 0) instead of open-coding smp_mb() followed by
netdev_completed_queue()? The comment saying that we can't rely on the
BQL completion barrier would then need to be updated as well, along with
the pairing comment in rhine_start_tx().

The remaining comments are about functions outside the hunks in this patch.

[Severity: High]
This isn't a bug introduced by this patch, but does the copybreak path in
rhine_rx() need a dma_rmb() between the DescOwn check and the payload read?

drivers/net/ethernet/via/via-rhine.c:rhine_rx() {
    ...
		u32 desc_status = le32_to_cpu(desc->rx_status);
    ...
		if (desc_status & DescOwn)
			break;
    ...
				skb_copy_to_linear_data(skb,
						 rp->rx_skbuff[entry]->data,
						 pkt_len);
    ...
			rhine_rx_vlan_tag(skb, desc, data_size);
    ...
}

The only dma_rmb() is inside rhine_rx_vlan_tag(), which runs after the copy.
On cache-coherent devices, dma_sync_single_for_cpu() does no arch cache work,
so it doesn't appear to provide the ordering either.

On a weakly ordered system with coherent DMA and pkt_len < rx_copybreak, can
the CPU load the payload before rx_status and copy stale buffer contents into
the skb passed up the stack? rx_copybreak defaults to 1518 on arm, mips,
alpha and a few others, and to 0 elsewhere.

Would a dma_rmb() immediately after the DescOwn check cover the payload,
desc_length and VLAN trailer reads?

[Severity: High]
This is a pre-existing issue, but does rhine_reset_task() tear down the rings
while the NIC's DMA engines are still enabled?

drivers/net/ethernet/via/via-rhine.c:rhine_reset_task() {
    ...
	napi_disable(&rp->napi);
	netif_tx_disable(dev);
    ...
	/* clear all descriptors */
	free_tbufs(dev);
	alloc_tbufs(dev);

	rhine_reset_rbufs(rp);

	/* Reinitialize the hardware. */
	rhine_chip_reset(dev);
    ...
}

napi_disable() and netif_tx_disable() only quiesce software. free_tbufs()
then writes 0xBADF00D0 into the descriptors and unmaps and frees every
outstanding TX buffer, including those the NIC still owns.

After a TX timeout with descriptors outstanding, can the TX engine read
freed or unmapped memory before rhine_chip_reset() runs?

Can the RX engine also complete descriptors after rhine_reset_rbufs() has
re-armed them, leaving stale completed entries in the ring?

rhine_close() writes CmdStop to ChipCmd before freeing the buffers. Should
the reset path also stop or reset the chip first?

[Severity: High]
This isn't a bug introduced by this patch, but can slow_event_task be queued
again after rhine_close() has cancelled it?

drivers/net/ethernet/via/via-rhine.c:rhine_close() {
    ...
	rhine_task_disable(rp);
	napi_disable(&rp->napi);
	netif_stop_queue(dev);
    ...
	rhine_irq_disable(rp);
    ...
}

rhine_task_disable() runs cancel_work_sync() while NAPI and the device
interrupt are both still active. In that window rhine_napipoll() can do this
without checking task_enable:

	if (status & RHINE_EVENT_SLOW) {
		enable_mask &= ~RHINE_EVENT_SLOW;
		schedule_work(&rp->slow_event_task);
	}

There is no later cancel or flush in rhine_close(), rhine_remove_one_pci() or
rhine_remove_one_platform(). On device removal, can this sequence lead to a
use-after-free of the netdev private area?

unregister_netdev()
  rhine_close()
    rhine_task_disable()
      cancel_work_sync()
                             rhine_napipoll()
                               schedule_work(&rp->slow_event_task)
    napi_disable()
free_netdev()
                             rhine_slow_event_task()
                               mutex_lock(&rp->task_lock)

The task_enable check in the worker doesn't seem to help, since rp has
already been freed by the time it is read.

Should the interrupt and NAPI be stopped before the work is cancelled?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179810094455.2581819.13924401429044723392%40otcaix.iscas.ac.cn
