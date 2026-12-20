Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727306;
	b=LZpdUJ3k7V874EaVRzufdF4aBtVziRZnXW+USzu/fY/yRJoHfIBk1bXiSVfkJKVt6Rn4
	 gtgQvp36tHwOrdjIJX7QjyUxHMrmZqYRsMSdb18iDkrluKaeAZH9/HtgnIBcVkgnfvm5s
	 E4oVoP2ifHx+YWD/CI2lAfTsHulhhYdVIobIBt+oWEMGPQH4OPMRi53LslMIZ1eXKJWEf
	 ZVrzz1Bjuva/UNQdRifupCtKHxW5mCqFyCiqOPVgLad6ZT/ietF5Hv8ATLiACODk1uIKp
	 po/MJBHJEXSdNd1HyhnMyN5RzPzEjcc2nQdztiAomNHgwVwROkwVXOGcs6uV59/FHeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727306;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ewd4BNLf2yj/okfuiETBlN1D1WyEwFoIeOoiNpVJrgg=;
	b=HuhgAeizi8T5NhQWLySLGYU4GUY6v3CM5hKmHERHYEMNVJuyd8ULRlQHZFmvCD7Z5GzU
	 fLIPQi+tMJny2AQa4T2VLKmKwUCW7pkAIRIUyPfXIPJox6Mxz3kFwdwz+i8Rlz6ozBKfx
	 /ZkuZuHrTMD8kIgQ9/iqXe3N6hlzPO61A9jjmadE/425+eZmD/L52kzWDf5MxSXqQArpe
	 z2KbvcLNPmBsuPJrOQmh7Wrf8xt0l98g0qkda4+Gjuswq55OSBZZI8I0g7KG9n7zoRiQd
	 dyqosk8Ac4G7k0RESucY4FBwtLOzZ9u9yZTBmNrvHmeGFqMqjpLqueTGKvE0w6+awNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2HaWLkc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E1E606A33C;
	Sun, 20 Dec 2026 00:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2HaWLkc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3581F1F000D9;
	Sun, 20 Dec 2026 00:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727306;
	bh=Ewd4BNLf2yj/okfuiETBlN1D1WyEwFoIeOoiNpVJrgg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B2HaWLkc+dzyh8MxMPMscwBhK6WjknM06GYNJHNVNa0ldpx1lUMWgW4+dcc88qcTy
	 RXff8MU7kCWkspl0PYT5mm+xdmr4EdQa82VdagSMZessh0gS3TqZRh5nCE3JOo/2xX
	 9WR3t6CJWpaxHEh43XcXRixJm3pX31QBZr58aDTFFWOM9qkUFwzKY0pdCxqd63INAW
	 OuSMRujDnXUv/n8RC6n41X3pstPC3R1FZhVqfLGFfAmFA4AMFJsWNC6MYl+MA+uoPU
	 8YAmz8k1yakbLTLENlQn2J39wmFb1Gf+YGrpLH5t9gTRdDRc7pm6WChCfX3A4fAgAy
	 l4uiOG3NxaXJw==
Subject:
 Re: [PATCH net-next 3/3] net: hibmcge: add RX recovery via RX_DROP interrupt
From: netdev-bot+sashiko@kernel.org
To: shaojijie@huawei.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, shenjian15@huawei.com,
 liuyonglong@huawei.com, chenhao418@huawei.com, yangshuaisong@h-partners.com,
 ningwei15@huawei.com, fengzheng6@huawei.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:41:44 +0000
Message-ID: <179772730472.3147.4282749215905339617@kernel.org>
In-Reply-To: <20261216032654.2892229-4-shaojijie@huawei.com>
References: <20261216032654.2892229-4-shaojijie@huawei.com>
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

- [High] net: hibmcge: unmasked RX_DROP IRQ and no OOM backoff cause IRQ
  storm
- [Medium] The recovery added by this patch depends on RX_DROP staying
  unmasked in HBG_REG_CF_INTRPT_MSK_ADDR, but a race can mask it until…
- [Medium] net: hibmcge: hbg_irq_handle_rx_drop() schedules NAPI without
  masking RX IRQ
- [Low] This patch fixes a real RX stall that already exists in released
  kernels, but it is not marked as a fix.

--

net: hibmcge: add RX recovery via RX_DROP interrupt

The RX_DROP interrupt used to be a log-only error entry. This patch gives
it a handler that schedules RX NAPI and then unmasks the interrupt again.
The goal is to retry RX buffer allocation after the hardware FIFO has been
drained by sustained page allocation failures.

> diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
> index 2d67c7557b72e..351e2660d4538 100644
> --- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
> +++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_irq.c
> @@ -35,6 +35,13 @@ static void hbg_irq_handle_rx_buf_val(struct hbg_priv *priv,
>  	hbg_hw_irq_enable(priv, irq_info->mask, true);
>  }
>
> +static void hbg_irq_handle_rx_drop(struct hbg_priv *priv,
> +				   const struct hbg_irq_info *irq_info)
> +{
> +	hbg_irq_handle_rx(priv, irq_info);
> +	hbg_hw_irq_enable(priv, irq_info->mask, true);
> +}

[Severity: High]
Can this turn into an interrupt storm while the RX FIFO is empty?

hbg_irq_handle_rx_drop() unmasks HBG_INT_MSK_RX_DROP_B again from
hardirq context, before NET_RX_SOFTIRQ has run hbg_napi_rx_poll().
HBG_INT_MSK_RX_B stays masked until napi_complete_done(). Nothing
holds RX_DROP off in the same way while NAPI is pending.

In the condition this patch targets the FIFO is empty, so every frame
the hardware receives is dropped and raises another RX_DROP. Each one
costs a hardirq, several MMIO accesses in hbg_irq_handle(), and a
napi_schedule() call. If it lands while the poll is running it sets
NAPIF_STATE_MISSED, napi_complete_done() returns false, and NAPI is
polled again.

If memory is still short, hbg_rx_fill_buffers() at the top of
hbg_napi_rx_poll() fails again in page_pool_dev_alloc_frag(). The
error is ignored, and the poll completes with packet_done == 0. The
next dropped frame repeats the whole hardirq, softirq and failing
atomic allocation cycle, at whatever rate the link delivers frames.
Nothing backs off, which can also starve the reclaim needed for the
allocation to succeed.

The frame rate is set by whoever sends traffic to the interface, so a
remote peer can drive this without any local privilege.

The rx and err interrupts set up in hbg_irq_init() are separate
MSI/MSI-X vectors and can be affined to different CPUs. Repeated
napi_schedule() calls from the err vector would also bounce the
rx_ring.napi state between CPUs and move the poll onto the err CPU.

Would it work to leave RX_DROP masked until the NAPI poll completes,
and re-enable it next to HBG_INT_MSK_RX_B in hbg_napi_rx_poll()? Or
could the retry after an allocation failure be rate limited, for
example from the existing hbg_service_task() delayed work, instead of
relying only on RX_DROP?

[Severity: Medium]
Does the NAPI poll scheduled here run with the RX completion
interrupt still unmasked?

hbg_irq_handle() only masks info->mask before calling the handler,
and for RX_DROP that is HBG_INT_MSK_RX_DROP_B in
HBG_REG_CF_INTRPT_MSK_ADDR. hbg_hw_irq_enable() handles
HBG_INT_MSK_RX_B separately and writes it to
HBG_REG_CF_IND_RXINT_MSK_ADDR. Masking RX_DROP therefore leaves the
RX completion interrupt alone.

In the recovery case the previous hbg_napi_rx_poll() has already
called napi_complete_done() and written 1 to
HBG_REG_CF_IND_RXINT_MSK_ADDR. hbg_irq_handle_rx_drop() then calls
napi_schedule() while RX_B is still unmasked, so the poll that
refills the ring runs with RX completion interrupts enabled.

Once hbg_rx_fill_buffers() refills the FIFO, each received frame can
raise the rx vector while the poll is still running. That means extra
hardirqs and NAPIF_STATE_MISSED repolls, and napi_defer_hard_irqs and
gro_flush_timeout can no longer keep RX interrupts quiet.

There also seems to be a window at the end of hbg_napi_rx_poll():

	if (likely(packet_done < budget &&
		   napi_complete_done(napi, packet_done)))
		hbg_hw_irq_enable(priv, HBG_INT_MSK_RX_B, true);

If the rx hardirq fires after napi_complete_done() has cleared
NAPIF_STATE_SCHED but before hbg_hw_irq_enable() runs, it masks RX_B
and schedules a new poll. The old poll then writes 1 to
HBG_REG_CF_IND_RXINT_MSK_ADDR, and the new poll also runs with RX_B
unmasked. The hardirq can run on another CPU, or it can preempt
NET_RX_SOFTIRQ on the same CPU. The normal RX path keeps RX_B masked
during the poll, so this window does not exist there.

Should hbg_irq_handle_rx_drop() mask HBG_INT_MSK_RX_B before it
schedules NAPI? For example, it could use napi_schedule_prep() and
__napi_schedule() as described in Documentation/networking/napi.rst.

[Severity: Medium]
The recovery only works if the RX_DROP bit stays unmasked in
HBG_REG_CF_INTRPT_MSK_ADDR. Can a concurrent update lose that bit?

hbg_hw_irq_enable() does an unlocked MMIO read-modify-write of the shared
mask register:

drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c:hbg_hw_irq_enable() {
    ...
	value = hbg_reg_read(priv, HBG_REG_CF_INTRPT_MSK_ADDR);
	if (enable)
		value |= mask;
	else
		value &= ~mask;

	hbg_reg_write(priv, HBG_REG_CF_INTRPT_MSK_ADDR, value);
}

hbg_irq_init() registers the same hbg_irq_handle() on the tx, rx and err
vectors. Those vectors can run at the same time on different CPUs.

Each call to hbg_irq_handle() reads the combined status from
hbg_hw_get_irq_status(). It then does disable and re-enable
read-modify-writes for every set bit, whichever vector fired.

One possible interleaving when RX_DROP and RX_BUF_AVL are both pending in
the low-FIFO condition:

CPU A (err vector)                    CPU B (rx vector)
hbg_hw_irq_enable(RX_DROP, false)
                                      read mask (RX_DROP=0)
hbg_irq_handle_rx_drop()
  hbg_hw_irq_enable(RX_DROP, true)
    read, set, write RX_DROP=1
                                      write stale mask
                                      (RX_DROP=0, RX_BUF_AVL=0)
                                      ...
                                      hbg_irq_handle_rx_buf_val()
                                        re-enables only RX_BUF_AVL

After that, hbg_irq_handle() skips the bit every time:

	if (!hbg_hw_irq_is_enabled(priv, info->mask))
		continue;

Nothing unmasks RX_DROP again until hbg_all_irq_enable() runs on the next
open. The hbg_all_irq_enable() loop in hbg_net_open(), which runs in
process context, appears to race with the hardirq handler in the same way.

Before this patch a lost RX_DROP bit only cost a debugfs counter. With
this patch, would it silently disable the recovery path and let the RX
stall described in the commit message come back?

Would putting a spinlock_t, taken with spin_lock_irqsave(), around the
INTRPT_MSK read-modify-write close this?

>  #define HBG_IRQ_I(name, handle) \
>  	{#name, HBG_INT_MSK_##name##_B, false, false, false, handle}
>  #define HBG_ERR_IRQ_I(name, need_print, need_reset) \
> @@ -56,7 +63,7 @@ static const struct hbg_irq_info hbg_irqs[] = {
>  	HBG_ERR_IRQ_I(REL_BUF_ERR, true, false),
>  	HBG_ERR_IRQ_I(TXCFG_AVL, false, false),
>  	HBG_ERR_IRQ_I(TX_DROP, false, false),
> -	HBG_ERR_IRQ_I(RX_DROP, false, false),
> +	HBG_IRQ_I(RX_DROP, hbg_irq_handle_rx_drop),

[Severity: Low]
This change appears to fix an RX stall that already exists in released
kernels. Should it carry a Fixes: tag and go to net instead of net-next?

When page_pool allocation fails, hbg_rx_fill_one_buffer() in hbg_txrx.c
returns early without advancing ntu:

	ret = hbg_buffer_alloc_page(buffer);
	if (unlikely(ret))
		return ret;

hbg_napi_rx_poll() then drains until hbg_queue_is_empty(ntc, ntu). After
that it re-arms only the RX completion interrupt:

	if (likely(packet_done < budget &&
		   napi_complete_done(napi, packet_done)))
		hbg_hw_irq_enable(priv, HBG_INT_MSK_RX_B, true);

At that point the FIFO is empty, so no RX completion ever fires again.
hbg_service_task() does not refill the ring, and RX_BUF_AVL only bumps a
counter. The interface stays dead until it is brought down and up.

The stall appears to date back to:

f72e25594061 ("net: hibmcge: Implement rx_poll function to receive packets")

The RX_DROP entry reused here came from:

fd394a334b1c ("net: hibmcge: Add support for abnormal irq handling feature")

The patch is titled "add RX recovery", has no Fixes: tag, and is the last
patch of a series whose other two patches are features. Without a Fixes:
tag it would go to net-next, so stable kernels that have the stall would
not get the fix.

>  	HBG_ERR_IRQ_I(RX_AHB_ERR, true, false),
>  	HBG_ERR_IRQ_I(MAC_FIFO_ERR, true, true),
>  	HBG_ERR_IRQ_I(RBREQ_ERR, true, true),

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216032654.2892229-1-shaojijie%40huawei.com
