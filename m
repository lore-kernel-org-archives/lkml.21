Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359160;
	b=r852CIamXg7ajSXiX40TLrG7YZfZhtTQgiL5TGpreM/OcO+19Z5+fNqne9aNoTpusp6C
	 RskfaI4cBTlgORPupxajeGrKCsSve8/yUNExP6vEcu1EjSq0aXj85wjlzZCRB9wdHTQom
	 PBGtWkUm7pC8fFaTdLUUTpzosrhMhchqnbfxoiKwEFcAdH8M1uBFvOx1Um8t05GFJe2ce
	 BWa+pEWZwgsmnGijDjr3xP5IBQW3A8Awc7ieKIAdXxf5yzQ/jX11qGM3KVo7VL7u5k2vE
	 bFBs7/t2EhbYj7Pb1+SXkfDGtARfvqnxFxISUaWb2iZEVRNt4UVzCV1xf+DA8IK2V7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359160;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yg2DOmTcKorBuzCdGcyxToJ6Hi37sDwHk6yftcH0lAU=;
	b=5DfFLlXzeeFLO605PCEY9PAQJkGwDTycu51rRdAlqg3v/GrA1dr5wPLJOkQzjUQU36M5
	 KoxPM3ybiVsUVof1EOZVOB2ptX7dcw9iXiJXumrjEUfvzgGA0aZCqAhVPT3mtt0e9eoxF
	 gEazbcvFBa71Gy7gC4uW709UalYIkrxJwVeNQeBMr3JHbI6TortMEHMmQtPYv85K3CBt+
	 3uKSRqevaSX53m74jhGXnJprs5b0Ux7Scc72dul/HzddX0Fb+kGZgGd/7aqWEQIywjDbt
	 S6yGfzVjwAdsj2bYAIrXSN2JfyOgIe+8jI3DW9bAS5CdvPXbmFEepKL8ANdF7XdH7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz5DSTBY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B58606A31F;
	Sun, 27 Dec 2026 08:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dz5DSTBY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656621F000D9;
	Sun, 27 Dec 2026 08:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798359159;
	bh=yg2DOmTcKorBuzCdGcyxToJ6Hi37sDwHk6yftcH0lAU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Dz5DSTBY/r0A99n08iepSQVDQ6MEyQlOqD4takQqVx1Te3atcQ8OprykbbA7zWGw6
	 Vya9hjDCx71q6gJupfgdkXkevLBYi7C0hjQ196122/3Dd2Gp2GiWzVKtm9tX8dH3TN
	 CW7+x27thtXxAVOQeLgYr7R70waM5PrcjPsArO7fEWs9BYeNRAZQ590b/Qq14NB+Mn
	 4ldeer+87rJE8mS2NKvbjrquU/yE7YyMOfSAlbrKCrDY8gs5f7/g3400NYCUkIYdTL
	 2i08mW8N/nZ1TtxUlWcjEnXwkZa48BHkPaptB7Ol3HG8ov7XCTnZVrJTsEudY7rdv9
	 bq6r95uSIzLgg==
Subject:
 Re: [PATCH net] net: smc91x: do not rely on jiffies in SMC_WAIT_MMU_BUSY()
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: nico@fluxnic.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 torvalds@ppc970.osdl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:12:38 +0000
Message-ID: <179835915897.179043.14680972729567347871@kernel.org>
In-Reply-To: <179801239067.3134561.8037707108889034808@gmail.com>
References: <179801239067.3134561.8037707108889034808@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] SMC_WAIT_MMU_BUSY() is now bounded, but each wait can busy-
  spin for at least 20 ms and the timeout result is only passed to…
- [Medium] When SMC_WAIT_MMU_BUSY() times out, its callers in
  drivers/net/ethernet/smsc/smc91x.c continue as if the MMU were idle.
- [Low] The commit message says the 20 ms timeout 'matches the longest
  wait of the old two jiffies deadline at HZ=100'.
- [Low] The comment this patch adds above SMC_WAIT_MMU_BUSY() in
  drivers/net/ethernet/smsc/smc91x.c says 'This runs with interrupts…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  smc_poll_controller() in drivers/net/ethernet/smsc/smc91x.c calls…

--

net: smc91x: do not rely on jiffies in SMC_WAIT_MMU_BUSY()

This commit replaces the jiffies deadline in SMC_WAIT_MMU_BUSY() with
read_poll_timeout_atomic() and a fixed 20 ms timeout. The goal is to keep
the wait bounded when it runs with interrupts disabled on a single CPU
system, where jiffies cannot advance.

> Poll with read_poll_timeout_atomic() instead, which counts the elapsed
> time with udelay(). The 20 ms timeout matches the longest wait of the
> old two jiffies deadline at HZ=100.

[Severity: Low]
Is 20 ms the longest wait of the old deadline at HZ=100, or the shortest?

The old SMC_WAIT_MMU_BUSY() in drivers/net/ethernet/smsc/smc91x.c did:

	unsigned long timeout = jiffies + 2;
	...
	if (time_after(jiffies, timeout)) {

time_after() is a strict comparison, so the loop only gave up on the third
tick. Depending on where in a tick the wait started, that gives:

  HZ=100:   20-30 ms
  HZ=250:    8-12 ms
  HZ=1000:   2-3 ms

SMC_MMU_BUSY_TIMEOUT_US is 20000 for every HZ value, so with MC_BUSY stuck
and jiffies advancing, the wait gets longer on kernels with HZ above 100.
poll_timeout_us_atomic() also counts little more than the udelay() time, so
the register reads come on top of the 20 ms.

Could the commit message correct the HZ=100 comparison and mention the longer
wait at higher HZ values?

> diff --git a/drivers/net/ethernet/smsc/smc91x.c b/drivers/net/ethernet/smsc/smc91x.c
> index d16c178d10344..8fa8952a0ee6c 100644
> --- a/drivers/net/ethernet/smsc/smc91x.c
> +++ b/drivers/net/ethernet/smsc/smc91x.c

[ ... ]

> @@ -216,20 +217,19 @@ static inline void PRINT_PKT(u_char *buf, int length) { }
>  /*
>   * Wait while MMU is busy.  This is usually in the order of a few nanosecs
>   * if at all, but let's avoid deadlocking the system if the hardware
> - * decides to go south.
> + * decides to go south.  This runs with interrupts disabled, so the
> + * timeout must not rely on jiffies.

[Severity: Low]
Is this comment accurate for every user of SMC_WAIT_MMU_BUSY()?

smc_reset() in drivers/net/ethernet/smsc/smc91x.c drops the lock with
spin_unlock_irq(&lp->lock) near the top, which enables interrupts. It then
runs the wait later without retaking the lock:

	/* Reset the MMU */
	SMC_SELECT_BANK(lp, 2);
	SMC_SET_MMU_CMD(lp, MC_RESET);
	SMC_WAIT_MMU_BUSY(lp);

Would "may run with interrupts disabled" be more precise?

The commit message names only smc_rcv() and smc_tx() as users. Could it also
mention that the timeout in smc_reset() changes?

>   */
> +#define SMC_MMU_BUSY_TIMEOUT_US	20000
> +
>  #define SMC_WAIT_MMU_BUSY(lp) do {					\

[ ... ]

> +	unsigned int smc_mmu_cmd;					\
> +									\
> +	if (read_poll_timeout_atomic(SMC_GET_MMU_CMD, smc_mmu_cmd,	\
> +				     !(smc_mmu_cmd & MC_BUSY), 1,	\
> +				     SMC_MMU_BUSY_TIMEOUT_US, false, lp)) \

[Severity: Medium]
How long can smc_interrupt() in drivers/net/ethernet/smsc/smc91x.c now keep
interrupts off if MC_BUSY is stuck and the interrupt sources stay asserted?

smc_interrupt() holds lp->lock and makes up to MAX_IRQ_LOOPS (8) passes, with
no exit when an MMU wait times out:

smc_interrupt()
  spin_lock(&lp->lock)
  up to 8 passes:
    smc_tx()     two waits, about 40 ms per pass
    or smc_rcv() one wait, about 20 ms per pass
  SMC_SET_INT_MASK(lp, mask)

That looks like up to about 320 ms through smc_tx(), or about 160 ms through
smc_rcv(), plus the register read time.

The handler then restores the interrupt mask and no reset is scheduled. If
the chip does not honour MC_RELEASE while it is busy, can IM_RCV_INT stay
asserted so that the handler is re-entered immediately? I have not checked
the chip's behaviour against a datasheet.

Would it make sense to use a shorter timeout and return the status, so that
smc_interrupt() can leave the chip interrupts masked and schedule a reset?

> +		netdev_dbg(dev, "timeout %s line %d\n",		\
> +			   __FILE__, __LINE__);				\
>  } while (0)

[Severity: Medium]
Should the callers of SMC_WAIT_MMU_BUSY() in
drivers/net/ethernet/smsc/smc91x.c be told about the timeout? The -ETIMEDOUT
result only reaches netdev_dbg(), so they continue as if the MMU were idle.

In smc_rcv(), the release is issued with MC_BUSY still set, and the skb is
then passed to netif_rx() regardless:

	SMC_WAIT_MMU_BUSY(lp);
	SMC_SET_MMU_CMD(lp, MC_RELEASE);

If the chip drops that MC_RELEASE, can the same RX packet be delivered again
on each pass of smc_interrupt(), up to 8 times per interrupt?

In smc_tx(), the packet number register is restored even if both waits timed
out:

	/* kill the packet */
	SMC_WAIT_MMU_BUSY(lp);
	SMC_SET_MMU_CMD(lp, MC_FREEPKT);

	/* Don't restore Packet Number Reg until busy bit is cleared */
	SMC_WAIT_MMU_BUSY(lp);
	SMC_SET_PN(lp, saved_packet);

If the free is still pending at that point, could it act on saved_packet,
which the interrupted transmit path may still be filling?

smc_reset() also ignores a timeout after MC_RESET.

The old macro fell through in the same way once jiffies advanced. On UP with
interrupts disabled the old loop never exited, so this patch makes the path
reachable there.

Could the wait return its status, so that callers can skip the dependent
register writes and schedule a reset?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but the
patch notes mention that the wait is also reachable through the netpoll
controller with IRQs disabled. Is it valid for smc_poll_controller() in
drivers/net/ethernet/smsc/smc91x.c to call disable_irq() there?

	static void smc_poll_controller(struct net_device *dev)
	{
		disable_irq(dev->irq);
		smc_interrupt(dev->irq, dev);
		enable_irq(dev->irq);
	}

When a netpoll transmit does not complete, for example because the TX queue
is stopped or contended, the call chain is:

netpoll_send_skb()
  local_irq_save(flags)
  __netpoll_send_skb()
    netpoll_poll_dev()
      ops->ndo_poll_controller(dev)
        smc_poll_controller()
          disable_irq()
            might_sleep()
            synchronize_irq()

With CONFIG_DEBUG_ATOMIC_SLEEP this should trigger the "sleeping function
called from invalid context" warning.

If smc_interrupt() is force-threaded and its thread is active, can
synchronize_irq() then schedule with interrupts disabled?

e1000 and e1000e use disable_hardirq() and check its return value in the same
callback. Would that work here as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179801239067.3134561.8037707108889034808%40gmail.com
