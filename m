Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728033;
	b=SMPW5qxGm9HSsi07vmUHyVFCxYQY/Cf+R3VcXYus4wx7QPdEgPi3bHzNI/iSFGAb6Hwl
	 n7hxhpRV34JpAsxCzJIbu/vRtw8z+JwF0eRwpozkDw8YI1Wur4x/rolAkGOd5mOhOGDLX
	 R7BWX+JFeCG9/qEWisiz/xsbSbTitmKD0fGuDPZRj9bkg9ybdKDdYszh13DRIP7YYgpoF
	 19q5/rjWCxWNfj8XupRiQCjO0VxHOhE5GtzWD55csJsC4xDpObOs9shcltqVNH+ljjogk
	 iF+e86NrZryD34SN0zUE0Q2My/9Q6u5UMaoPIMWavZBDME/GN9lzt+IeAxQa4p/k4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=93dHoJqDFDTclVn2HdHVFSy+20uK0cRUfQB+sEI2IQw=;
	b=vNC5CY6DNIUWkFCvQJ+OHoyjRJnmDXl+ZIp7+ZHadu0lUBA+M5gGsBSOe5t2oprm/SGh
	 VW6mmhGmFiFA3HCx6SrhHpXstvjJ9/u6aqZWZT1WDWX2dn1mdYyviXk6SUs/0XKRhdHrr
	 SB7SUnz6lW6U62fqU6k4ngCcgK5s4yl5XINrHg+i5f51v7n92yXIYvLJpwyadAfreoNWJ
	 UZ9VkcIwzF6KzQd3Hd8GM/zeyTfKistqZPIHmCz1nJY3SzCacVhKUrAtaBUOZYVcsvZtD
	 EHCq49m9mFrtGr0hTdT6+FfKvs/Y+IybuU3E1s/2fQv+Y58eHkKUL7NfTVPlShfiOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBg+McBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57301606A31F;
	Thu, 31 Dec 2026 14:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBg+McBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751151F000DA;
	Thu, 31 Dec 2026 14:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728033;
	bh=93dHoJqDFDTclVn2HdHVFSy+20uK0cRUfQB+sEI2IQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iBg+McBkje5N0Rfxb8WavrOxTQWBkbof+HFRa/Ev9QQF58i4Thf+4MQmPHeXpd5Zt
	 xxRBCBLfQO+htBNish5z76tnLq7GcIQsLAAHQTOvk5CfbIAFDB2weMF9BjqRcC7981
	 XAGnI885BIfqa47xlnjFsRF+Bzw8T8/VjorPPVl1/uaMyBPIRyrPSYHKslavn4jPkc
	 MU62t9ToMrGom8cUFlMaaHHSIiViTxiPlEIeLpdP5yYmLKrpwMG3ULDLovDkrSzB1+
	 8RqNKZQCAnGEVZqg02a9c5uljR0+YYSovRLrbvkv2lQMRN513opC4ywzfLeEH0lFmu
	 rFiC4dEI11txg==
Subject: Re: [PATCH net v3] net: via-rhine: pair full memory barriers on TX
 queue stop and wake
From: netdev-bot+sashiko@kernel.org
To: wangyang25@otcaix.iscas.ac.cn
Cc: kevinbrace@bracecomputerlab.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Thu, 31 Dec 2026 14:40:32 +0000
Message-ID: <179872803202.2435140.8183678533378861771@kernel.org>
In-Reply-To: <179851203060.207009.10057302332342784320@otcaix.iscas.ac.cn>
References: <179851203060.207009.10057302332342784320@otcaix.iscas.ac.cn>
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

Critical: 0 (1) · High: 1 (4) · Medium: 0 (2) · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The lost-wakeup race this patch claims to close is still
  reachable when rhine_tx() reclaims a batch made up only of zero-length…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  rhine_start_tx() leaves a dangling skb pointer when dma_map_single()…
- [High] This problem wasn't introduced by this patch, but
  rhine_start_tx() dereferences the skb after giving up ownership.
- [High] This problem wasn't introduced by this patch, but
  rhine_reset_task(), the TX-timeout recovery path, releases DMA buffers…
- [High] This problem wasn't introduced by this patch, but
  rhine_start_tx() can send stale kernel memory as Ethernet padding.
- [High] This problem wasn't introduced by this patch, but rhine_tx() has
  a misplaced read barrier in the TX descriptor ownership protocol.
- [Medium] This problem wasn't introduced by this patch, but ChipCmd1 is
  updated by unserialized ioread8()/iowrite8() read-modify-write…
- [Medium] This problem wasn't introduced by this patch, but rhine_tx()
  loses the VLAN tag when it re-arms a descriptor for retry after a TX…
- [Low] This problem wasn't introduced by this patch, but the stop/wake
  handshake it repairs accesses rp->cur_tx and rp->dirty_tx locklessly…
- [Low] This problem wasn't introduced by this patch, but the driver's
  'IIId.

--

net: via-rhine: pair full memory barriers on TX queue stop and wake

This commit changes the barriers used in the TX queue stop/wake handshake in
via-rhine. rhine_start_tx() now uses smp_mb__after_atomic() after
netif_stop_queue(), and rhine_tx() uses netdev_txq_completed_mb() in place of
smp_wmb() plus netdev_completed_queue(). The goal is to close a lost-wakeup
race that leaves the TX queue stopped until the watchdog fires.

Link: https://lore.kernel.org/netdev/179810094455.2581819.13924401429044723392@otcaix.iscas.ac.cn/
Link: https://lore.kernel.org/netdev/179782946958.3834726.11712716810685720988@otcaix.iscas.ac.cn/

> diff --git a/drivers/net/ethernet/via/via-rhine.c b/drivers/net/ethernet/via/via-rhine.c
> index dbbbaf7f20ac9..2580cab3051e8 100644
> --- a/drivers/net/ethernet/via/via-rhine.c
> +++ b/drivers/net/ethernet/via/via-rhine.c

[ ... ]

> @@ -1868,7 +1869,8 @@ static netdev_tx_t rhine_start_tx(struct sk_buff *skb,
>  	/* dirty_tx may be pessimistically out-of-sync. See rhine_tx. */
>  	if (rhine_tx_queue_full(rp)) {
>  		netif_stop_queue(dev);
> -		smp_rmb();
> +		/* Pairs with netdev_txq_completed_mb() in rhine_tx(). */
> +		smp_mb__after_atomic();

[Severity: Critical]
This is a pre-existing issue, but can rhine_start_tx() leave a freed skb in
rp->tx_skbuff[entry] when dma_map_single() fails?

The skb is stored in the ring before the mapping is attempted, and the error
branch doesn't clear it:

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

cur_tx isn't advanced here, so rhine_tx() doesn't visit the slot. However,
free_tbufs() walks every ring entry and frees any non-NULL pointer:

drivers/net/ethernet/via/via-rhine.c:free_tbufs() {
    ...
		if (rp->tx_skbuff[i]) {
			if (rp->tx_skbuff_dma[i]) {
    ...
			}
			dev_kfree_skb(rp->tx_skbuff[i]);
		}
    ...
}

If rhine_close(), rhine_reset_task() or rhine_resume() calls free_tbufs()
before another transmit overwrites that slot, is the skb freed twice?

Should this branch set rp->tx_skbuff[entry] = NULL, as the oversized packet
path already does?

[Severity: High]
This isn't a bug introduced by this patch, but is the skb still safe to
dereference in rhine_start_tx() after DescOwn is set and cur_tx is advanced?

drivers/net/ethernet/via/via-rhine.c:rhine_start_tx() {
    ...
	rp->tx_ring[entry].tx_status |= cpu_to_le32(DescOwn);
	wmb();

	rp->cur_tx++;
    ...
	if (skb_vlan_tag_present(skb))
		/* Tx queues are bits 7-0 (first Tx queue: bit 7) */
		BYTE_REG_BITS_ON(1 << 7, ioaddr + TQWake);
    ...
}

If the TX engine is still working through earlier frames, it can complete this
one before the Cmd1TxDemand write.

rhine_napipoll()->rhine_tx() on another CPU takes neither the TX queue lock
nor rp->lock. It could see DescOwn clear and call dev_consume_skb_any(skb)
before skb_vlan_tag_present(skb) is evaluated.

Could the VLAN-present state be saved in a local variable before DescOwn is
set?

[Severity: High]
This is a pre-existing issue, but can rhine_start_tx() transmit stale bounce
buffer contents as padding for frames shorter than ETH_ZLEN?

skb_padto() zeroes the tail without changing skb->len. The mapping then covers
only skb->len bytes, while the descriptor asks the NIC for at least ETH_ZLEN:

drivers/net/ethernet/via/via-rhine.c:rhine_start_tx() {
    ...
	if (skb_padto(skb, ETH_ZLEN))
		return NETDEV_TX_OK;
    ...
			dma_map_single(hwdev, skb->data, skb->len,
				       DMA_TO_DEVICE);
    ...
	rp->tx_ring[entry].desc_length =
		cpu_to_le32(TXDESC | (skb->len >= ETH_ZLEN ? skb->len : ETH_ZLEN));
    ...
}

When the mapping goes through SWIOTLB, swiotlb_tbl_map_single() copies only
the mapped length into the slot. The zeroed padding isn't copied, so the NIC
would read up to ETH_ZLEN - skb->len bytes left over from earlier use of the
slot.

Would skb_put_padto() work here, or mapping and unmapping
max(skb->len, ETH_ZLEN) consistently in all of the TX paths?

[Severity: Medium]
This isn't a bug introduced by this patch, but what serializes the
read-modify-write updates of ChipCmd1?

rhine_start_tx() does this holding only the TX queue lock:

	iowrite8(ioread8(ioaddr + ChipCmd1) | Cmd1TxDemand,
	       ioaddr + ChipCmd1);

rhine_check_media() changes the duplex bit in the same register, holding only
rp->task_lock when called from the slow event, ethtool or ioctl paths:

	if (rp->mii_if.full_duplex)
	    iowrite8(ioread8(ioaddr + ChipCmd1) | Cmd1FDuplex,
		   ioaddr + ChipCmd1);
	else
	    iowrite8(ioread8(ioaddr + ChipCmd1) & ~Cmd1FDuplex,
		   ioaddr + ChipCmd1);

rhine_restart_tx() also updates ChipCmd1 from NAPI without a lock.

If rhine_start_tx() reads ChipCmd1 just before rhine_check_media() changes
Cmd1FDuplex, can its write put the old duplex setting back and leave the MAC
mismatched with the PHY?

[Severity: Low]
This is a pre-existing issue, but the "IIId. Synchronization" comment at the
top of via-rhine.c doesn't match the scheme used here:

    The send packet thread has partial control over the Tx ring. It locks the
    netdev_priv(dev)->lock whenever it's queuing a Tx packet.
    ...
    If at least half of the entries in
    the Rx ring are available the transmit queue is woken up if it was stopped.

rhine_start_tx() never takes rp->lock, and rhine_tx() wakes the queue as soon
as the TX ring is no longer full.

Could the comment be updated to describe the barrier-based handshake?

>  		/* Rejuvenate. */
>  		if (!rhine_tx_queue_full(rp))
>  			netif_wake_queue(dev);
> @@ -1989,10 +1991,9 @@ static void rhine_tx(struct net_device *dev)
>  	}
>  
>  	rp->dirty_tx = dirty_tx;
> -	/* Pity we can't rely on the nearby BQL completion implicit barrier. */
> -	smp_wmb();
> -
> -	netdev_completed_queue(dev, pkts_compl, bytes_compl);
> +	/* Pairs with smp_mb__after_atomic() in rhine_start_tx(). */
> +	netdev_txq_completed_mb(netdev_get_tx_queue(dev, 0),
> +				pkts_compl, bytes_compl);

[Severity: High]
Can rhine_tx() still miss the wakeup when a completion batch contains only
zero-length skbs?

The commit message says:

    (every queued frame has skb->len > 0, so bytes_compl is non-zero
    whenever dirty_tx advances)

Is that enforced anywhere? skb_padto() in rhine_start_tx() pads the tail
without increasing skb->len, and the core transmit path doesn't appear to
reject a zero-length skb after the egress hook.

One way to get there seems to be a 14-byte untagged SOCK_RAW frame combined
with a TC egress vlan pop_eth action:

packet_snd()
  __dev_queue_xmit()
    sch_handle_egress()
      tcf_vlan_act()
        skb_eth_pop()         <- pulls ETH_HLEN, skb->len becomes 0
    ...
      rhine_start_tx()        <- desc_length is still raised to ETH_ZLEN

rhine_tx() then advances dirty_tx and pkts_compl, but bytes_compl stays 0. In
that case netdev_txq_completed_mb() issues no barrier with either BQL setting:

include/net/netdev_queues.h:netdev_txq_completed_mb() {
	if (IS_ENABLED(CONFIG_BQL))
		netdev_tx_completed_queue(dev_queue, pkts, bytes);
	else if (bytes)
		smp_mb();
}

include/linux/netdevice.h:netdev_tx_completed_queue() {
    ...
	if (unlikely(!bytes))
		return;
    ...
	smp_mb(); /* NOTE: netdev_txq_completed_mb() assumes this exists */
    ...
}

The rp->dirty_tx store would then be unordered against the
netif_queue_stopped() load. If that batch drains the ring while
rhine_start_tx() is stopping the queue, can the queue stay stopped until
dev_watchdog fires?

Could rhine_tx() guarantee a full barrier whenever pkts_compl is non-zero, for
example with an smp_mb() fallback when bytes_compl is 0? Another option might
be ensuring a positive skb->len before queueing, for example with
skb_put_padto().

[Severity: High]
This isn't a bug introduced by this patch, but is the smp_rmb() at the top of
rhine_tx() in the right place?

drivers/net/ethernet/via/via-rhine.c:rhine_tx() {
    ...
	smp_rmb();
	cur_tx = rp->cur_tx;
	/* find and cleanup dirty tx descriptors */
	while (dirty_tx != cur_tx) {
		unsigned int entry = dirty_tx % TX_RING_SIZE;
		u32 txstatus = le32_to_cpu(rp->tx_ring[entry].tx_status);
    ...
}

rhine_start_tx() publishes DescOwn, then wmb(), then cur_tx. On the reader
side nothing orders the cur_tx load before the tx_status load, since the loop
condition is only a control dependency between two loads.

On a weakly ordered CPU, can rhine_tx() see the new cur_tx together with an
older tx_status that has DescOwn clear? It would then unmap and free an skb
that the NIC still owns.

The rp->tx_skbuff[entry] load has the same problem and could return a stale
NULL, which is then dereferenced for skb->len.

Is an smp_rmb() or dma_rmb() needed after the cur_tx load and before the first
tx_status load?

[Severity: High]
This is a pre-existing issue in the TX timeout recovery path, but can
rhine_reset_task() unmap and free TX buffers while the NIC is still reading
them?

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

napi_disable() and netif_tx_disable() only quiesce software, and the TX and RX
engines aren't stopped until rhine_chip_reset().

free_tbufs() clears tx_status before each free, but that doesn't help for a
descriptor the NIC has already fetched.

rhine_close() writes CmdStop to ChipCmd before it calls free_tbufs(). Should
the reset path also stop or reset the chip before the buffers are unmapped and
the rings are rebuilt?

[Severity: Medium]
This isn't a bug introduced by this patch, but does rhine_tx() lose the VLAN
tag when it re-arms a descriptor after a TX FIFO error?

rhine_start_tx() keeps the tag in tx_status and the insert request in
desc_length:

	rp->tx_ring[entry].tx_status = cpu_to_le32((vid_pcp) << 16);
	/* request tagging */
	rp->tx_ring[entry].desc_length |= cpu_to_le32(0x020000);

The retry path in rhine_tx() overwrites the whole tx_status word:

	rp->tx_ring[entry].tx_status = cpu_to_le32(DescOwn);
	break; /* Keep the skb - we try again */

rhine_restart_tx() still finds 0x020000 set in desc_length and wakes the VLAN
queue. If the NIC takes the tag from tx_status on the retry, as it does on the
first attempt, would the frame go out with VID 0 and PCP 0?

This is inferred from how the driver programs the first attempt, and wasn't
checked against a datasheet. Should the re-arm rebuild the VID/PCP bits from
the skb?

>  
>  	/* cur_tx may be optimistically out-of-sync. See rhine_start_tx. */
>  	if (!rhine_tx_queue_full(rp) && netif_queue_stopped(dev)) {

[Severity: Low]
This is a pre-existing issue, but should the lockless accesses to rp->cur_tx
and rp->dirty_tx in this handshake be annotated?

rhine_start_tx() runs under the TX queue lock and rhine_tx() runs from NAPI
without it, so these plain accesses can overlap:

rhine_tx_queue_full():
	return (rp->cur_tx - rp->dirty_tx) >= TX_QUEUE_LEN;

rhine_start_tx():
	rp->cur_tx++;

rhine_tx():
	cur_tx = rp->cur_tx;
	...
	rp->dirty_tx = dirty_tx;

KCSAN can report these as data races. The example in
Documentation/networking/driver.rst uses READ_ONCE() for the index loads:

	u32 used = READ_ONCE(dr->prod) - READ_ONCE(dr->cons);

Would READ_ONCE() and WRITE_ONCE() be appropriate here as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179851203060.207009.10057302332342784320%40otcaix.iscas.ac.cn
