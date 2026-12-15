Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365596;
	b=AWPFIivALg6utGubsm8Ycn0o3xxGui3DcK53kjnMocdAkw4ZX/4XVc7u61wOlaFx5NZY
	 qg8xOjvJjVzUb92D+0dHXNHiafs6G4ZjMfiNkeeFIMYf6yEOMKVPO6iHwhhfi26LsuBSv
	 gpoDMDSYAQ3AXbnK/PBrWS/G+t8O5A7iMha5GeH7nSQvEBcSUh4ZTXEXGzOfgUUEFwZV9
	 MTf4YJAOGNWPIXrteYmARVPWITcScYQSQU9zOxASK1K+rt0CsHhHIYbBCE6tA66ya6kuB
	 WjsLwEagcQS6ZA1RiJfAsB7jBWs3dBBPztuFu3S0lDuEP75qhq+ZTr4Vu2fmu8mjCFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365596;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+bHM/DENFzoib36Ligfq9K7JHATzgkU6tMaQ6iyLpWE=;
	b=GCcxDLuzBizzSDtBljqHgkQHsSBYVlY71SibutaNudnzDglfxq912IUbGkVR38Tf0SuM
	 Pd/gTPp1bbx/k1OYaIIvM0GEV7ma/NAVVIOBZh9lP6aiia6V3w67Aq2cAOH3VfvflGwc0
	 +lPyqaB/Muy2ESmip4AliZi3aHvrvlv46P+kfhBrfK2wbxl96YEr8OGACH7ZLL1yuD5NZ
	 bTbimf1rmiqwfo7bNYLnGa1lYcyHmI8eZ5qpciCqKOLX0vLpR09e0Of6dS89ks+2NcxNO
	 1aGAqAR9Xhd3Q2QNjnl5rzzxzf+3VqokFzr+VtuqiU+dovBdYoVlP+V7OfktpAg4AVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA5lbHYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB5E606A322;
	Tue, 15 Dec 2026 20:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SA5lbHYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402961F01564;
	Tue, 15 Dec 2026 20:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365596;
	bh=+bHM/DENFzoib36Ligfq9K7JHATzgkU6tMaQ6iyLpWE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SA5lbHYa3Oi51QqXe1FhfEtZvhTlvy0CZEA1RGiDbFH/5AUp3/d4UMGfMzCr9vSC/
	 TRyyD3YC+498H0fMXVsABUbYN/uvmK2+kbfpqy18UrK0q0Edbd0X7xyK1LpGvFUwVq
	 N24PUpPSAfkNJ7gLs9krFXKTxlDOdLsIwZRbzibQHrlnV/xe3aw2jsOrZWnq8XR6IR
	 WQQEYKKTjMHaLXfalE8Z1A8LjjAAC6jE8ae/apS7RlbZp8tp6Rw39DVXUWxrhwxySF
	 WPYgnCcHRLIYAkZ3hBmcA+3d6VyXlmEJx2dzWn4JIhxUsw1Tdzx7cfRRsikSfB34LT
	 zsG107SP4apzg==
Subject:
 Re: [PATCH net-next v10 5/7] net: macb: cache ENST config across link down/up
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
Date: Tue, 15 Dec 2026 20:13:14 +0000
Message-ID: <179736559478.3136.7855707116036651392@kernel.org>
In-Reply-To: <20261211-macb-set-channels-v10-5-c64d63c6c722@bootlin.com>
References: <20261211-macb-set-channels-v10-5-c64d63c6c722@bootlin.com>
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

- [Medium] macb_taprio_destroy()
  (drivers/net/ethernet/cadence/macb_main.c) now writes to the ENST…
- [Medium] net: macb: netdev_warn() under bp->lock in
  macb_apply_enst_config()
- [Low] macb_apply_enst_config()
  (drivers/net/ethernet/cadence/macb_main.c) no longer clears the per-…

--

net: macb: cache ENST config across link down/up

This commit caches the TAPRIO/ENST schedule in bp->enst. A new
macb_apply_enst_config() helper re-applies it from macb_mac_link_up(), and
disables ENST if the link speed has changed. It also caches the link speed
in bp->speed_mbps, takes bp->mac_cfg_lock in the taprio replace and
destroy paths, and drops the pm_runtime_suspended() check.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index bea0e59da3d39..1c55fe2e308e2 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c

[ ... ]

> @@ -1076,6 +1077,56 @@ static void gem_shuffle_tx_rings(struct macb *bp)
>  		gem_shuffle_tx_one_ring(queue);
>  }
>  
> +static void macb_apply_enst_config(struct macb *bp)
> +{

[ ... ]

> +	/* Disable ENST for all queues.
> +	 * Reconfiguring timings must be done with ENST disabled.
> +	 */
> +	queue_mask = BIT_U32(bp->num_queues) - 1;
> +	gem_writel(bp, ENST_CONTROL,
> +		   queue_mask << GEM_ENST_DISABLE_QUEUE_OFFSET);
> +
> +	/* No ENST configured. */
> +	if (!bp->enst.speed_mbps)
> +		return;
> +
> +	/* The cached config is only valid for a given link speed.
> +	 * At other speeds, disable ENST.
> +	 */
> +	if (bp->speed_mbps != bp->enst.speed_mbps) {
> +		netdev_warn(bp->netdev,
> +			    "TAPRIO ignored because link speed changed\n");
> +		return;
> +	}

[Severity: Medium]
macb_apply_enst_config() takes bp->lock with guard(spinlock_irqsave),
so the lock stays held until the function returns. That includes this
netdev_warn(). Can this deadlock when netconsole is bound to the macb
interface?

printk() goes straight into netpoll_send_skb() on the same CPU. Two
paths lead back into bp->lock from there.

After a close/open cycle, macb_open() has already called
netif_tx_start_all_queues(). __netpoll_send_skb() therefore sees a
running device with a queue that is not stopped, and calls
macb_start_xmit(). macb_start_xmit() takes spin_lock(&bp->lock) for
the LPI wake.

If the queue is stopped, netpoll falls back to netpoll_poll_dev().
That runs macb_poll_controller(), which calls macb_interrupt(), which
also takes bp->lock. macb_mac_link_up() has already written IER for
the queues before it calls macb_apply_enst_config(). A pending
interrupt bit is enough to reach that path.

In both cases the CPU spins on a lock it already owns, with interrupts
disabled, so it locks up hard.

The trigger needs a TAPRIO schedule and netconsole on the same port,
followed by a link-up at a different speed from the one the schedule
was computed for. One example is a 1G link renegotiating at 100M.

All callers hold bp->mac_cfg_lock, which already serialises
bp->speed_mbps and bp->enst. Could the speed comparison be done before
bp->lock is taken? Alternatively, the result could be remembered and
the warning printed after the spinlock section ends, for example by
putting a scoped_guard() around the register writes only.

[Severity: Low]
Both of these early returns come after the ENST_CONTROL disable write,
but before the loop that writes ENST_START_TIME, ENST_ON_TIME and
ENST_OFF_TIME. Is it intended that the per-queue timing registers are
left untouched on these paths?

The comment in the loop below says:

    Those fields must be zero if the queue has ENST disabled

Before this patch, macb_taprio_destroy() wrote 0 to all three registers
on every queue. Now it does memset(&bp->enst, 0, ...) and then calls
macb_apply_enst_config(), which returns at the !bp->enst.speed_mbps
check. After tc qdisc del the cache is all zero, but the hardware still
holds the old start/on/off values.

The same happens on a link-up at a different speed. The hardware keeps
byte counts that were computed for the previous speed.

Every enable path rewrites all queues before it sets the enable bits, so
these stale values may never be used for gating. Should the disable-only
paths still clear the timing registers, to match the comment and the old
destroy behaviour? The commit message also doesn't say that destroy no
longer clears them.

> +
> +	for (q = 0, queue = bp->queues; q < bp->num_queues; ++q, ++queue) {
> +		/* Configure queue timing registers.
> +		 *
> +		 * Those fields must be zero if the queue has ENST disabled:
> +		 * notice we don't bother reading bp->enst.queue_mask & BIT(q).
> +		 */
> +		config = &bp->enst.queues[q];
> +		queue_writel(queue, ENST_START_TIME, config->start_time_mask);
> +		queue_writel(queue, ENST_ON_TIME, config->on_time_bytes);
> +		queue_writel(queue, ENST_OFF_TIME, config->off_time_bytes);
> +	}

[ ... ]

>  static void macb_taprio_destroy(struct net_device *netdev)
>  {
>  	struct macb *bp = netdev_priv(netdev);
> -	struct macb_queue *queue;
> -	u32 queue_mask;
> -	unsigned int q;
> +
> +	guard(mutex)(&bp->mac_cfg_lock);
>  
>  	netdev_reset_tc(netdev);
> -	queue_mask = BIT_U32(bp->num_queues) - 1;
> +	memset(&bp->enst, 0, sizeof(bp->enst));
>  
> -	scoped_guard(spinlock_irqsave, &bp->lock) {
> -		/* Single disable command for all queues */
> -		gem_writel(bp, ENST_CONTROL,
> -			   queue_mask << GEM_ENST_DISABLE_QUEUE_OFFSET);
> +	if (bp->link_up)
> +		macb_apply_enst_config(bp);
>  
> -		/* Clear all queue ENST registers in batch */
> -		for (q = 0, queue = bp->queues; q < bp->num_queues; ++q, ++queue) {
> -			queue_writel(queue, ENST_START_TIME, 0);
> -			queue_writel(queue, ENST_ON_TIME, 0);
> -			queue_writel(queue, ENST_OFF_TIME, 0);
> -		}
> -	}
>  	netdev_info(netdev, "TAPRIO destroy: All gates disabled\n");
>  }

[Severity: Medium]
Does this leave ENST armed in hardware if the taprio qdisc is deleted
while the link is down? One example is an open interface with the cable
unplugged.

In that case bp->link_up is false, so no register is written.
ENST_CONTROL keeps the enable bits of the old schedule, and the per-queue
timing registers keep their values. bp->enst is still cleared, and the
driver logs "TAPRIO destroy: All gates disabled".

The old code wrote the disable mask and zeroed the timings here unless
the device was runtime-suspended.

ENST_CONTROL appears to be written only in macb_apply_enst_config().
macb_mac_link_down(), macb_close(), macb_reset_hw() and macb_remove()
don't touch it.

Within this driver, the next macb_mac_link_up() corrects this before it
sets RE/TE. If no link-up follows, the next owner of the device inherits
ENST gating with no software schedule behind it. Examples are deleting
the qdisc with the link down, then unbinding the driver or doing a kexec
without a controller reset. That could limit Tx to a window, or stall
it, on a gated queue. A kexec with an active qdisc already behaved this
way before this patch, so the new exposure is the link-down delete case.

Should macb_taprio_destroy() write the ENST registers whatever the value
of bp->link_up?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211-macb-set-channels-v10-0-c64d63c6c722%40bootlin.com
