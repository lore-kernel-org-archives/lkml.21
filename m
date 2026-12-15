Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365593;
	b=PLNKJugsWVVnzeOiuEghO2nBnxcXyTiDO9jpqp9AtWF5fZONqWnrIXDL/by5IfCgG+go
	 KgUUztJmtZBIA5gXXdRuXXPfwanTfthQ9qeRZRnkCjgno367etj/bOdW8gz160rrKLyhJ
	 O3EKW9XHDa8dZyCZSGrlFv2PIsmOLy++Wv1kOl5+VrXiGxaBzbv/xyuWdCcW/Gp8PlTHF
	 J1w+KGS8lJVnW9qwxJsjBRMTV+OofzvFjYkFtT5hYQ+XilCdDJ4G9JzJ3gAyeKJsyTLSL
	 zmj3bcP3NbD8TLJd/KdpCmURJTTMOhuGLnQnip5pA8e8oZxXdME4MWHMIWA8R/gmywA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365593;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hROc+HwitRHwvmO2Tkueu7iErjTaL5NyzP+QJ+i7taE=;
	b=wNeR14EliybglsBw9S6Y1JVbrTDjLdQDkORhFLfGzsiDy2tq7Nis0kgZWX5ibFVmfguC
	 P9ibiwkz/S8v0eRbs5D4DACAvPf8/c0+Wl93pQqvX2WAQPTBLcXYAo1aRpPRZj6FpVBLg
	 6cPApuZMX230x8hkKEXvtSsNExliFsu0jh0kgqC0pmm9nw7lEmrvH/yrhB3qfkU3ObWIa
	 T/ZKD2KJjZ5aCN8UnWHNx+Xg+vUK3DGJQixTXiF7hVWaJH/0+Ux1j0JJrRCrIAKbsDxmg
	 EMNNC6O6Uz12wcxukT7KYEveAlDu29QM0t288ZMM/HVI1LIwSzuLWbcvJ5xw8kaCIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC44PtjO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DF15606A31F;
	Tue, 15 Dec 2026 20:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC44PtjO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0A381F01564;
	Tue, 15 Dec 2026 20:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365592;
	bh=hROc+HwitRHwvmO2Tkueu7iErjTaL5NyzP+QJ+i7taE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IC44PtjOBjpTDU/Syhh6C1em+cLx3IIPG0+von8/PUv1ADDRlg/4A1X28OLvFPxm5
	 VCH3DcuHVnzTQKg++An743b/K6diHwroY0VxqhX/hA2+COKmD8rmJYhGCgUdmg/GHz
	 anf0ZlS7pxAGrjGjf2Tp2+VaY3leuoVbTNqiz5x5XEe/L5fCBzToj+T8I4Ail12wX0
	 RNDTar71IfRs0+vK3ol+leO2VGymPCDFkPtm7a16Kl8U3MSTc8Lla7fcloatncTZDV
	 +yTU26T+faTYcAu/pQ8X479jXLswMWpGRLBcBWsxn+KEHubfSOi7ZBkt/xgxGOmCDx
	 lEdLecCJRnhZg==
Subject:
 Re: [PATCH net-next v10 2/7] net: macb: reclaim Tx frames before shuffles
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
Date: Tue, 15 Dec 2026 20:13:11 +0000
Message-ID: <179736559137.3136.11777879762758041379@kernel.org>
In-Reply-To: <20261211-macb-set-channels-v10-2-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-2-c64d63c6c722@bootlin.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: macb: DQL BUG_ON racing macb_mac_link_up() reclaim with
  macb_close()
- [Medium] net: macb: macb_close() resets DQL before phylink_stop()
  drains Tx reclaim
- [Low] The fix itself is correct and complete: gem_shuffle_tx_one_ring()
  now calls macb_tx_reclaim_frames(queue, INT_MAX) under tx_ptr_lock…

--

net: macb: reclaim Tx frames before shuffles

Before this patch, gem_shuffle_tx_one_ring() rotated the Tx ring by
txq->tail without first reclaiming frames the hardware had already
sent. Now it calls macb_tx_reclaim_frames() under tx_ptr_lock before
rotating. macb_tx_reclaim_frames() is the renamed macb_tx_complete().
The subqueue wake and LPI scheduling move out of it into
macb_tx_poll().

> Can this bug trigger in practice on link-up shuffle? I don't know.
> Maybe in system-wide suspend/resume. Bug has not been reproduced.
>
> We fix it here before introducing a new shuffle, done on the ethtool
> set_channels context swap.
>
> Fixes: 881a0263d502 ("net: macb: Shuffle the tx ring before enabling tx")

[Severity: Low]

The reclaim added in gem_shuffle_tx_one_ring() looks correct. Does the
"I don't know" understate things, though? The bug looks reachable on
suspend/resume.

On the non-WoL path, macb_suspend() disables Tx NAPI before the MAC
stops transmitting:

macb_suspend()
	for (q = 0, queue = bp->queues; q < bp->num_queues;
	     ++q, ++queue) {
		napi_disable(&queue->napi_rx);
		napi_disable(&queue->napi_tx);
	}

	if (!(bp->wol & MACB_WOL_ENABLED)) {
		rtnl_lock();
		phylink_stop(bp->phylink);

TE is only cleared later, in phylink_stop()->macb_mac_link_down(). If
the MAC finishes a frame in that window, the frame gets TX_USED set but
is never reclaimed, so txq->tail stays behind it.

On resume, Tx interrupts stay masked until link-up. Then this path runs:

phylink_start()->macb_mac_link_up()->gem_shuffle_tx_rings()->
    gem_shuffle_tx_one_ring()

It rotates by the stale txq->tail and moves the already-sent descriptor
to slot 0. That looks like the same stall 881a0263d502 described for the
NFS-root after suspend report ("The transmission may become stuck on a
packet that has already been sent out, with its 'TX_USED' bit set").

A plain link flap seems to have a smaller version of the same window.
macb_mac_link_down() masks Tx interrupts before it clears TE:

	queue_writel(queue, IDR,
		     bp->rx_intr_mask | MACB_TX_INT_FLAGS | MACB_BIT(HRESP));

	/* Disable Rx and Tx */
	ctrl = macb_readl(bp, NCR) & ~(MACB_BIT(RE) | MACB_BIT(TE));
	macb_writel(bp, NCR, ctrl);

Could the commit message describe the suspend/resume path as a
reachable trigger?

About the Fixes: tag: 881a0263d502 was marked for stable, but this
patch depends on code that only exists in net-next. That includes
macb_txq(), bp->ctx and ctx->tx_ring_size, plus the earlier patch in
the series that moves macb_tx_complete(). At 881a0263d502 the driver
still uses queue->tx_head and queue->tx_tail.

Stable tooling will pick this patch up from the Fixes: tag, but it
won't apply to the trees that carry 881a0263d502. Would it make sense
to send a standalone version of this fix to net ahead of the feature
series, or to add a backport note?

[ ... ]

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -1013,6 +1005,9 @@ static void gem_shuffle_tx_one_ring(struct macb_queue *queue)
>  		return;
>  
>  	spin_lock_irqsave(&queue->tx_ptr_lock, flags);
> +
> +	macb_tx_reclaim_frames(queue, INT_MAX);
> +
>  	head = txq->head;
>  	tail = txq->tail;
>  	ring_size = ctx->tx_ring_size;

[Severity: Medium]
The ordering in macb_close() looks like the place to fix this. With
this patch, NAPI is no longer the only path that reclaims the Tx ring.
Resetting BQL is therefore only safe once every reclaim path has
stopped.

macb_close() runs these steps in order:

  1. macb_quiesce_start(), which stops Tx NAPI and the error task.
  2. netif_tx_stop_all_queues().
  3. netdev_tx_reset_queue() on each queue.
  4. phylink_stop().

phylink_stop() is the first point that flushes the resolve work. So
macb_mac_link_up() can still run after the reset and reach
macb_tx_reclaim_frames() through gem_shuffle_tx_one_ring().

The window is wider than a few instructions. macb_mac_link_up() calls
macb_set_tx_clk() right before gem_shuffle_tx_rings(), and
macb_set_tx_clk() can sleep in clk_set_rate(). A link-up resolve can
sleep there while macb_close() resets BQL.

It can then reclaim a TX_USED frame that the previous
macb_mac_link_down() left behind after masking Tx interrupts. That
calls dql_completed() with bytes > 0 against a freshly reset dql and
hits the BUG_ON() on num_queued - num_completed in
lib/dynamic_queue_limits.c.

As far as I can tell this ordering is unchanged at the end of the
series, after "net: macb: distribute evenly Tx SRAM segments".

Does the BQL reset have to happen before phylink_stop()? If not, could
the netdev_tx_reset_queue() loop move after it, so no link-up shuffle
can report completions against the reset queues?

[Severity: Medium]
Does the new reclaim here let phylink reach dql_completed() without
any serialization against macb_close()?

Before this patch, only macb_tx_poll() and macb_tx_error_task() called
netdev_tx_completed_queue(). macb_close() drains both in
macb_quiesce_start() before it resets BQL. Now the shuffle reports
completions too, and it runs from the phylink resolve worker:

phylink_resolve()->phylink_link_up()->macb_mac_link_up()->
    gem_shuffle_tx_rings()->gem_shuffle_tx_one_ring()->
    macb_tx_reclaim_frames()->netdev_tx_completed_queue()

phylink_resolve() does not take rtnl_lock(). macb_mac_link_up() only
takes bp->mac_cfg_lock, and it does not check bp->irq_quiesced.

macb_close() resets BQL for every queue before it stops phylink:

	for (q = 0; q < bp->num_queues; ++q)
		netdev_tx_reset_queue(netdev_get_tx_queue(netdev, q));

	phylink_stop(bp->phylink);

It holds neither bp->mac_cfg_lock nor tx_ptr_lock at that point.

Suppose a link-up resolve lands between those two steps while a
descriptor with TX_USED set is still at txq->tail. That can happen
because macb_quiesce_start() just disabled Tx NAPI. It can also happen
because an earlier macb_mac_link_down() masked Tx interrupts.

macb_tx_reclaim_frames() then calls dql_completed() with bytes > 0
after dql_reset() has zeroed num_queued and num_completed, and this
fires:

	BUG_ON(count > num_queued - dql->num_completed);

Would moving the netdev_tx_reset_queue() loop after phylink_stop() in
macb_close() work? Or should the link-up shuffle be skipped while the
interface is being closed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-macb-set-channels-v10-0-c64d63c6c722%40bootlin.com
