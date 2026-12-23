Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058321;
	b=Id6pgRu2G1lyWoJlsf0J+xS63dneMR5MBbVu3tEc0uWBVk7BvF8QaiK8kxCTmtEDm3ZX
	 4Etuh8n5gdc8XHYUhcWMl/JCyTdrLsjEubVU2rHyGir0S1kUcaf6d5yMjaS66DIS6cXIh
	 fKtdZe0Y090tbKAU9wISXslHHTb2VQocnJ94n56r5x4TNJqWZaLGkgRiOiCCVn5FK7gLa
	 lhyTuIs3ctMryeBcqT4W9QA6S5q+Yq5R6NMRyPXAxCy1dFveJRjPxB5nkO7jz7yjF0Dvf
	 S0/uk8AXvbblHW27wTGccNaQ8xMUcVqwmBePE0VPWG+Osqqxveeyg+dFZcDPzZe0zBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058321;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6oBGjoiUjXbjEKDVb/tORNqN23wES2h0UBWV1AxO9/M=;
	b=ZJYwhZWdNixldiYh9fozwhplUDV5OXb56UFNn41l7xK4yZe/F1Z+dJ9wer+s/x7WhWFW
	 dHT+HyT7vOdyeLlphxaJOTKzll80US9QUcaJISJV3j2dB3yzFOQBGhJcaVIN8D6hTjqQ2
	 4bXMnTJ41vhwtNDvZnF/uqaQptheuAk/cTt+0+mSZLi48djEb7CtwgAFqN+gcjBknpXUo
	 M6r5GLUi4T5e4/ixu8H6Fa8Xtoew66qMo2aJbJCDIjy2qu2zXbi8MGfZ7K2l64yZPcfC7
	 EhpiF2yzEPIQbWJ6sUTDNYAaeZRFRH9UDNquiXZHtxXI84THFlcjNqGcoa2hMcO9mxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGn0fdND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8166D606A31A;
	Wed, 23 Dec 2026 20:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HGn0fdND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDC761F000D9;
	Wed, 23 Dec 2026 20:38:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058321;
	bh=6oBGjoiUjXbjEKDVb/tORNqN23wES2h0UBWV1AxO9/M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HGn0fdNDwf5ki7mPhMN19K9mCmGBLnyFVfuC8v2pAxWJB7B+WWKp8+mFsehYcXT8e
	 TT4cOaT0P5gFYN0m4jB2gRrOPFCCzy1BQMFpE7/WPP3b3SktU3wybyl69gcvogKzo3
	 X8114pJM3zQ5FytG8G07ywOnwtlIWxZ834bsXBea2XPMckRf3WfD3CCyRkS9GGMbB6
	 9M8GF9TWUnx7D8T4vSYXcr1KKVMU8zZ46ym4KkIoM9as+cau0hw17OZUOiYygKgWsb
	 n7kwqlz4Cr2KiXESerywqtrl72+wNKrbzZXHv5MtuD8F05KaxV403LRiMyDAfevgMb
	 DI2SyCIa20DfA==
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free during
 XDP reload
From: netdev-bot+sashiko@kernel.org
To: wen.yang@linux.dev
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 boon.leong.ong@intel.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, kurt@linutronix.de,
 muhammad.nazim.amirul.nazle.asmade@altera.com
Date: Wed, 23 Dec 2026 20:38:40 +0000
Message-ID: <179805832031.179043.11730410204813434160@kernel.org>
In-Reply-To: <20261222053801.145181-1-wen.yang@linux.dev>
References: <20261222053801.145181-1-wen.yang@linux.dev>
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

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Medium] The reorder in stmmac_xdp_release() lets a TX path re-arm
  tx_q->txtimer after hrtimer_cancel() has run.
- [Medium] net: stmmac: stmmac_xdp_release() frees IRQs before TX stop
  and DMA mask
- [Low] The commit message names 'dwmac4_setr_addr()' as the function
  that writes the freed descriptors, but no such function exists.

--

net: stmmac: fix TX ring use-after-free during XDP reload

This patch moves netif_tx_disable() in stmmac_xdp_release() so it runs
after NAPI, the TX coalesce hrtimers and the IRQs are stopped. The goal is
to stop stmmac_tx_clean() or stmmac_tx_err() from waking the TX queue
before the rings are freed. It also adds a synchronize_net() call so
in-flight XDP redirects finish before the descriptor rings are freed.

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
This isn't a bug, but there is no dwmac4_setr_addr() in the tree. Was
dwmac4_set_addr() in dwmac4_descs.c intended?

There are also a few typos: "whiile", "in-flignt", and doubled spaces in
"rings  whiile" and "the  queue".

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
> +
> +	/* Wait for in-flight XDP redirects */
> +	synchronize_net();
> +

[Severity: Medium]
Can this leave the device raising interrupts with no handler attached
when dev->irq is shared?

In single-IRQ mode, stmmac_request_irq_single() registers
stmmac_interrupt() on dev->irq with IRQF_SHARED. If another device sits
on the same line, stmmac_free_irq() only removes the stmmac handler and
the line itself stays enabled.

Nothing before that point masks the DMA channel interrupts.
stmmac_disable_all_queues() only disables NAPI. Once napi_disable() has
set NAPI_STATE_SCHED, napi_schedule_prep() fails in stmmac_napi_check(),
so stmmac_disable_dma_irq() is skipped there as well.

With the new ordering, the sequence after the handler is gone is:

stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
  <stmmac_xmit(), stmmac_tso_xmit() and stmmac_xdp_xmit() can still
   queue descriptors and kick TX DMA>
netif_tx_disable(dev);
synchronize_net();
  <blocks for a grace period, RX and TX DMA still running>
stmmac_stop_all_dma(priv);

If the DMA asserts a level-triggered interrupt in this window, nobody
can clear it. The remaining handlers on the line return IRQ_NONE, and
the IRQ core may eventually report "nobody cared" and disable the line
for the other devices too.

There was already a short gap between stmmac_free_irq() and
stmmac_stop_all_dma() before this patch, but TX had been stopped by
then and there was no blocking wait in between. The reorder makes the
window much easier to hit during an XDP reload under traffic.

Should the DMA channel interrupts be masked, for example with
stmmac_disable_dma_irq() on each channel, before stmmac_free_irq() is
called? Relying on stmmac_stop_all_dma() for this does not look
sufficient even if it is moved earlier, since the stmmac_deinit_chan()
callback it uses is only implemented for the dwmac4 cores and not for
dwxgmac2, dwmac1000, dwmac100 or dwmac-sun8i.

Alternatively, is there an ordering that stops TX and the DMA before the
IRQs are freed, while still preventing stmmac_tx_err() from waking the
queue again?

[Severity: High]
Can the same use-after-free still be reached through __stmmac_release()?

The commit message gives the cause as netif_tx_disable() running before
stmmac_free_irq() while the netdev is still up. __stmmac_release() still
uses that order:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:__stmmac_release() {
    ...
	stmmac_disable_all_queues(priv);

	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
		hrtimer_cancel(&priv->dma_conf.tx_queue[chan].txtimer);

	netif_tx_disable(dev);

	/* Free the IRQ lines */
	stmmac_free_irq(dev, REQ_IRQ_ERR_ALL, 0);
    ...
	free_dma_desc_resources(priv, &priv->dma_conf);
    ...
}

On ndo_stop, dev_deactivate_many() has already shut down the qdisc. These
other callers run with netif_running() true and the qdisc still active:

stmmac_change_mtu() -> __stmmac_release() -> __stmmac_open()
stmmac_reinit_queues() -> stmmac_release()      (ethtool -L)
stmmac_reinit_ringparam() -> stmmac_release()   (ethtool -G)

A TX error interrupt can be handled by stmmac_dma_interrupt() or
stmmac_msi_intr_tx() between netif_tx_disable() and stmmac_free_irq(). In
that case stmmac_tx_err() ends with:

	netif_tx_wake_queue(netdev_get_tx_queue(priv->dev, chan));

That reschedules the still-active qdisc. stmmac_xmit() has no STMMAC_DOWN
check. Could it then write into tx_q->dma_tx and tx_q->tx_skbuff after
free_dma_desc_resources() has freed them?

Should __stmmac_release() get the same reordering? If that path is safe,
could the commit message explain why?

[Severity: Medium]
With netif_tx_disable() moved later, the hrtimer_cancel() loop now runs
while stmmac_xmit() and stmmac_tso_xmit() can still execute on other CPUs.
Can a sender re-arm tx_q->txtimer after it has been cancelled?

stmmac_tx_timer_arm() checks and then starts the timer without a lock:

	if (unlikely(!napi_is_scheduled(napi))) {
		if (unlikely(!(hrtimer_active(&tx_q->txtimer))))
			hrtimer_start(&tx_q->txtimer,
				      STMMAC_COAL_TIMER(tx_coal_timer),
				      HRTIMER_MODE_REL);

One possible interleaving:

CPU1 (stmmac_xmit)                  CPU0 (stmmac_xdp_release)
stmmac_tx_timer_arm()
  napi_is_scheduled() == false
  hrtimer_active() == false
  <stalls>
                                    stmmac_disable_all_queues()
                                    hrtimer_cancel(&tx_q->txtimer)
                                      (timer not active, returns)
  hrtimer_start(&tx_q->txtimer)
                                    netif_tx_disable(dev)

Nothing cancels the timer after this point. In-flight stmmac_xdp_xmit()
calls can also arm the timer, because synchronize_net() now waits for them
only after the cancel. That variant existed before, but the reorder makes
the window wider.

If the release and open sequence finishes before the coalesce timer
expires, stmmac_xdp_open() then calls:

		hrtimer_setup(&tx_q->txtimer, stmmac_tx_timer, CLOCK_MONOTONIC, HRTIMER_MODE_REL);

The timer may still be enqueued at that point. Could this corrupt the
hrtimer timerqueue?

Before this patch netif_tx_disable() ran first, so stmmac_xmit() could not
be part of this race. Would moving the hrtimer_cancel() loop after
netif_tx_disable() and synchronize_net() close the window?

>  	/* Stop TX/RX DMA channels */
>  	stmmac_stop_all_dma(priv);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222053801.145181-1-wen.yang%40linux.dev
