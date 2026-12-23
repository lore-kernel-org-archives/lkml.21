Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051603;
	b=Uy/DC0puSYRbPdJPDPOhD1UxrzFIlAw3ABguYZ4QDmQaHXERObpbv4N0UYg18JPhhWpA
	 u5l+UvL1sEwxH9dgD7ahi+3CcPNnK74Ntr3P4c+H0sw2odct5Xo4AGOOrNj1lr3J+5bvZ
	 ActFBQj2XBeUHWVBbxDWS2WGJOcEzDxHu3qM2xx5+Bh4SOyPPAKoG1w7znZMlyGaL7vy7
	 Ow4NbeHx2n5GDszz4orVF3jAryMJ4VkrcVlGz8mRyoquI62/SSwkfJQAkUgE4lleV1Jc9
	 g68OomHkcpg93RiPj9IA6MVjxeYj8HlHSM3YTDveMMkoXDgd4ZHE1jEoZxDnelmCkYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GXVAOYoXPDVU3iaO+phzxpLFYTkWxQY9GEHT+4nLy5w=;
	b=Yq53kLbqboKNIX8Fy44gaqNoxDVkc6c46Ww2dYNT0P4MVpExli7xyzMbROG5t+jWbQSW
	 qKrywBPBEnRrOEIm2rWtBwr8wl7OxG70Xp/N0YCLUT4LHbay7yqaPpJKh/NWNxOMVY5gu
	 /DiOBiOwYRK3tQviCcIGOFlGVcpS74fxQ0E9ZntbCnZkb6yxq+w3mykNkQND5aOTDteUf
	 glbB/VwApKWXKm2aRLHfp4b1rZoBA59FEMrB6qREp0f3nAs1vNZrEaWKkGg2FpPTMkR06
	 XF7BDN8gEaiJRO4MHqHGHGDkl6Ntzl5qUx9jHQIT21Wnj7DFF6+swd/6XQjLchpExeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4msGbsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635BC606A31A;
	Wed, 23 Dec 2026 18:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4msGbsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AB701F000D9;
	Wed, 23 Dec 2026 18:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051603;
	bh=GXVAOYoXPDVU3iaO+phzxpLFYTkWxQY9GEHT+4nLy5w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W4msGbsDRitFUUmQjqPdwBzvrcelRXhblyLAQhIk7g+lPhNimC4pwDeDfuEasnqgx
	 WMq83leadPlBzlSKkh8hVQteWie+SNfqSe8zRzKDCq9eXAPIeaohp8alSzW4H1PlWP
	 7/Si/WReF4EAxG2XG/58B4bXmBqPTgBUE2dTaxbG7RKD0JOFf9BKwm/N0FZuW3XKyK
	 1Kmm+AxA0Oyle4WN9jGwlL9wtrFEXjMZ7e8+xLZO7UPe/K0XnOEd5vJXyRZ8oOE/+h
	 Nnq/Mh8ioZ9jp0BDCgD/e2pKWlfvQe0N+roek9nhEX0ne96pZegnTjbqGpdXkZW5yu
	 5lHKUeIojnAxg==
Subject: Re: [PATCH] net: stmmac: fix TX ring use-after-free during XDP reload
From: netdev-bot+sashiko@kernel.org
To: wen.yang@linux.dev
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 boon.leong.ong@intel.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 18:46:41 +0000
Message-ID: <179805160193.179043.2164931129194150252@kernel.org>
In-Reply-To: <20261220194515.141565-1-wen.yang@linux.dev>
References: <20261220194515.141565-1-wen.yang@linux.dev>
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

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Before this patch, netif_tx_disable() was the first step in
  stmmac_xdp_release().
- [Low] The commit message has typos ('whiile', 'in-flignt') and stray
  double spaces ('rings whiile', 'the queue').

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same TX-
  ring use-after-free that the patch fixes in stmmac_xdp_release() is…
- [High] This problem wasn't introduced by this patch, but
  stmmac_xdp_set_prog()…

--

net: stmmac: fix TX ring use-after-free during XDP reload

This patch changes the order in stmmac_xdp_release(). netif_tx_disable()
now runs after NAPI is disabled, the TX hrtimers are cancelled and the IRQs
are freed. It also adds a synchronize_net() so that in-flight XDP redirects
finish before the descriptor rings are freed.

> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
> dwmac4_setr_addr()/dwxgmac2_set_addr().
>
> Move netif_tx_disable() after NAPI, tx timers and IRQs are stopped,
> and wait for in-flignt XDP redirects before freeing the rings.

[Severity: Low]
This isn't a bug, but the commit message has typos ("whiile",
"in-flignt") and double spaces ("rings  whiile", "the  queue").

stmmac_xdp_xmit() also ignores the TX queue stopped state, so
netif_tx_disable() does not gate it. The added synchronize_net() only stops
new redirects for two reasons. First, the only caller,
stmmac_xdp_set_prog(), clears the redirect target before calling
stmmac_xdp_release() when the program is removed:

	if (!prog)
		xdp_features_clear_redirect_target(dev);

Second, the redirect target is not advertised before a program is
attached.

Could the commit message or a comment mention that this depends on the
caller?

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 296ada1990f90..e538c8ae9de73 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -7268,9 +7268,6 @@ void stmmac_xdp_release(struct net_device *dev)
>  	struct stmmac_priv *priv = netdev_priv(dev);
>  	u8 chan;
>  
> -	/* Ensure tx function is not running */
> -	netif_tx_disable(dev);
> -
>  	/* Disable NAPI process */
>  	stmmac_disable_all_queues(priv);
>  
> @@ -7280,6 +7277,12 @@ void stmmac_xdp_release(struct net_device *dev)
>  	/* Free the IRQ lines */
>  	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
>  
> +	/* Ensure tx function is not running */
> +	netif_tx_disable(dev);

[Severity: High]
netif_tx_disable() now runs after stmmac_disable_all_queues() and the
hrtimer_cancel() loop. Can stmmac_xmit() arm txtimer again after it has
been cancelled?

stmmac_xmit() always ends with stmmac_tx_timer_arm(), which checks a
condition and then acts on it:

stmmac_tx_timer_arm() {
	...
	if (unlikely(!napi_is_scheduled(napi))) {
		if (unlikely(!(hrtimer_active(&tx_q->txtimer))))
			hrtimer_start(&tx_q->txtimer,
				      STMMAC_COAL_TIMER(tx_coal_timer),
				      HRTIMER_MODE_REL);
	...
}

One possible interleaving:

CPU1: stmmac_xmit() -> stmmac_tx_timer_arm(), txq lock held
  napi_is_scheduled(napi) == false

CPU0: stmmac_xdp_release()
  stmmac_disable_all_queues() -> napi_disable() completes
  hrtimer_cancel(&tx_q->txtimer) returns, timer not armed yet

CPU1:
  hrtimer_active(&tx_q->txtimer) == false
  hrtimer_start(&tx_q->txtimer, ...)

CPU0:
  netif_tx_disable(dev)
  synchronize_net()

After this, nothing cancels the timer again. stmmac_xdp_open() then calls
hrtimer_setup(&tx_q->txtimer, ...) without cancelling it first.
__hrtimer_setup() memsets the hrtimer while it is still queued in the
per-CPU hrtimer base.

Could that corrupt the hrtimer rbtree, or trigger "ODEBUG: init active"
when debugobjects is enabled?

In-flight ndo_xdp_xmit calls can do the same thing. synchronize_net() only
waits for them after the cancel:

stmmac_xdp_xmit() {
	...
	if (flags & XDP_XMIT_FLUSH) {
		stmmac_flush_tx_descriptors(priv, queue);
		stmmac_tx_timer_arm(priv, queue);
	}
	...
}

tx_coal_timer defaults to 5000 us and can be as high as 100 ms, so the
timer can easily still be pending when the reopen runs. On PREEMPT_RT the
txq lock region is preemptible, which makes the window wider.

The commit message says netif_tx_disable() is moved "after NAPI, tx timers
and IRQs are stopped". With this race, are the tx timers really stopped at
that point? Would cancelling the hrtimers after netif_tx_disable() and
synchronize_net() close the window?

> +
> +	/* Wait for in-flight XDP redirects */
> +	synchronize_net();

[Severity: High]
This isn't a bug introduced by this patch, but does __stmmac_release()
still use the ordering that this patch fixes here?

__stmmac_release() {
	...
	stmmac_disable_all_queues(priv);

	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
		hrtimer_cancel(&priv->dma_conf.tx_queue[chan].txtimer);

	netif_tx_disable(dev);

	/* Free the IRQ lines */
	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);

	/* Stop TX/RX DMA and clear the descriptors */
	stmmac_stop_all_dma(priv);

	/* Release and free the Rx/Tx resources */
	free_dma_desc_resources(priv, &priv->dma_conf);
	...
}

It is also called while the netdev stays up, from stmmac_change_mtu(),
stmmac_reinit_ringparam() (ethtool -G) and stmmac_reinit_queues()
(ethtool -L).

A TX hard-error IRQ can arrive between netif_tx_disable() and
stmmac_free_irq(). It runs stmmac_dma_interrupt() or stmmac_msi_intr_tx()
-> stmmac_tx_err(), which ends with:

	netif_tx_wake_queue(netdev_get_tx_queue(priv->dev, chan));

In stmmac_change_mtu() the real qdisc is still attached and
dev_deactivate() has not run. Could stmmac_xmit() then write into
tx_q->dma_tx while it is being freed?

These paths also don't call synchronize_net() or set STMMAC_RESETING. With
an XDP program attached, the device stays IFF_UP and is still advertised as
a redirect target. stmmac_xdp_xmit() only checks:

	if (unlikely(test_bit(STMMAC_RESETING, &priv->state)))
		return -ENETDOWN;

Can a devmap redirect from a peer device reach stmmac_xdp_xmit_xdpf() on
priv->dma_conf.tx_queue[].dma_tx after free_dma_desc_resources()? The ring
pointers are only replaced when __stmmac_open() copies in the new
dma_conf, so the window would span the whole release/open sequence.

> +
>  	/* Stop TX/RX DMA channels */
>  	stmmac_stop_all_dma(priv);
>  

[Severity: High]
This is a pre-existing issue, but what happens if the stmmac_xdp_open()
after this release fails? stmmac_xdp_set_prog() ignores its return value:

stmmac_xdp_set_prog() {
	...
	if (if_running && need_update)
		stmmac_xdp_open(dev);

	if (prog)
		xdp_features_set_redirect_target(dev, true);

	return 0;
}

alloc_dma_desc_resources(), init_dma_desc_rings() or stmmac_request_irq()
can fail. When they do, the error paths in stmmac_xdp_open() either free
the rings again or never reallocate them, and then return.

__free_dma_tx_desc_resources() does not clear tx_q->dma_tx or
tx_q->tx_skbuff_dma. NAPI and the IRQs stay torn down, and the device stays
IFF_UP.

If prog != NULL, the redirect target is then advertised and 0 is returned.
stmmac_xdp_xmit() only checks STMMAC_RESETING. Can a peer devmap redirect
then reach stmmac_xdp_xmit() -> stmmac_xdp_xmit_xdpf() and write into the
freed TX ring?

There is a separate problem on the next teardown. A later dev_close(),
ethtool -G or ethtool -L goes through __stmmac_release() ->
stmmac_disable_all_queues() -> napi_disable() on NAPIs that are already
disabled. Wouldn't napi_disable_locked() then loop forever here while rtnl
is held?

net/core/dev.c:napi_disable_locked() {
	...
		while (val & (NAPIF_STATE_SCHED | NAPIF_STATE_NPSVC)) {
			usleep_range(20, 200);
			val = READ_ONCE(n->state);
		}
	...
}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220194515.141565-1-wen.yang%40linux.dev
