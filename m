Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303909;
	b=YuOb/yXFKeqt955YRbgqGyf65bEzrBeUVoOcsJWGOVMklQVWtqtcWPHzNESHKWX0r88D
	 Mocvailid6XfhutUrGf1O9u3or7X0gbAlprT3XzKrIUY4hWt+3fNtD6LiX0sMVyxFCjj2
	 BnDT7LlsrJ/cZSZQo81yEfJmBKJEjzAkH7S8BP/4Osa1hx/RkelU5yKCaDpP7ijG7kiuT
	 nd8OiOQhuP/Ydg/jyd1dWGi9eByA/lC+BOGZfq87xwnnPebrmjLAbA9C97AIy3UlI45GN
	 KU6zU3lUbjMBKwLT26fid5x5Fo6dx+MElz2GNzMzzDpz7RG5RTFuMqJdlnNOkK+eX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303909;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fs1YEgshLjwSvAYSNK1V+/boghcPia6l4rcN/Ra+ooY=;
	b=0qqZDBI1fN5RPsr020QkYVq7ig/kLkZYFUY1xZpkd1XhQzxknJ2rkdWXy2ES0j3rb/UF
	 rq44Gc6TnxdarbDfzO37Bsb5Hey3G6XfAz5XKJhFtKid46Rc1P4MyfIOtFEq6jhvfJ03l
	 2eekfNboWXCKv6WlgBdHabhH+e7dpQ/0Kk6LOJJdxnqx3kLpruaXXAYxVhwexfOJXIhlm
	 vwPV4NOHVmSbOJkUY6Eda0Yrx3vxC93jPVQr8RIa3lQAWQmzq9cXb7TIgmSvL883fV/8Z
	 oSdDJJT9fGS8g3jz4m8e0DNio522RwZm1Ih9PsROISq82cA5EsVerp1swfu8Bq/hKEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2M63liT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC8C606A31D;
	Tue, 15 Dec 2026 03:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b2M63liT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09BE1F00936;
	Tue, 15 Dec 2026 03:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303908;
	bh=fs1YEgshLjwSvAYSNK1V+/boghcPia6l4rcN/Ra+ooY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b2M63liTsPqjVIirBlic/9kPJaQv647CgE+t0pvnuSoTHpeWSmK9n1Olqfz2Tes0Q
	 1ZC3bYa4T9yPtwEjWKidmYgnbQ7u+yrMJ9y4kMQ+4kKBp8NZMeKvAlvvq14MqoYyh0
	 VnF9wEjB0YXxfH7VhoO197pqcLY44iBUyevVmlXlJqETt28AlYls0zfSKSIZH+XOTS
	 LzsOuHG+hGRKb71/ekNGTrx4IlYn6Em7cKiXlNr5cNN1Wjrw3+qmmY/Wz6J+VTiAnQ
	 9Mq0RnkcxANtqrpwzPHVuNWPtDa7rYlVUQ02kEM3egNdxhiEBUc4+i+oZr1gQA6U67
	 b6befnOxYM4OA==
Subject:
 Re: [PATCH net] net: dsa: microchip: Fix PHY interrupt issue during suspend
From: netdev-bot+sashiko@kernel.org
To: Tristram.Ha@microchip.com
Cc: woojung.huh@microchip.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Tue, 15 Dec 2026 03:05:07 +0000
Message-ID: <179730390744.3136.10469027742570275613@kernel.org>
In-Reply-To: <20261211025012.12739-1-Tristram.Ha@microchip.com>
References: <20261211025012.12739-1-Tristram.Ha@microchip.com>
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

Critical: 0 · High: 2 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In drivers/net/dsa/microchip/ksz_common.c the fix acknowledges
  only one PHY interrupt, and it works only as a side effect of the IRQ…
- [High] net: dsa: ksz: ksz_irq_bus_sync_unlock() drops live and resume
  PHY IRQs
- [Medium] The Fixes: tag blames 3fc87cb94f5f ("net: dsa: microchip: Add
  suspend/resume support to KSZ DSA driver", v6.14), but that commit…
- [Low] net: dsa: microchip: dead store to ret in
  ksz_irq_bus_sync_unlock()

--

net: dsa: microchip: Fix PHY interrupt issue during suspend

This commit changes ksz_irq_bus_sync_unlock() so that it reads the port
interrupt status. If the PHY source is pending and not masked, it reads
MII_TPISTATUS to acknowledge the PHY interrupt. The goal is to avoid a
system hang when the PHY raises a link down interrupt during suspend that
phylib does not process.

> Fixes: 3fc87cb94f5f ("net: dsa: microchip: Add suspend/resume support to KSZ DSA driver")

[Severity: Medium]
Is this the right commit for the Fixes: tag?

3fc87cb94f5f only adds ksz_suspend() and ksz_resume(), which cancel and
reschedule the mib_read delayed work, and wires up the
dsa_switch_suspend/resume PM ops. It doesn't touch PHYs or interrupts.

The hang seems to need two things. The first is PHY interrupts routed
through the KSZ port IRQ domain in ksz_irq_phy_setup(), which came from
ff319a64482942 in 2022:

    irq = irq_find_mapping(dev->ports[port].pirq.domain,
                           PORT_SRC_PHY_INT);
    ...
    ds->user_mii_bus->irq[phy] = irq;

The second is phylib's irq_suspended handling in mdio_bus_phy_suspend()
and phy_interrupt().

The PHY devices are children of the MDIO bus, and the bus is a child of
the switch device. So mdio_bus_phy_suspend() and the PHY power down run
whether or not the switch has PM ops.

If the bug exists before v6.14, won't this tag keep the fix out of the
6.1, 6.6 and 6.12 stable kernels?

> diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/microchip/ksz_common.c
> index 78af51c182b91..25b830299b9d2 100644
> --- a/drivers/net/dsa/microchip/ksz_common.c
> +++ b/drivers/net/dsa/microchip/ksz_common.c
> @@ -2516,8 +2516,22 @@ void ksz_irq_bus_sync_unlock(struct irq_data *d)
>  {
>  	struct ksz_irq *kirq  = irq_data_get_irq_chip_data(d);
>  	struct ksz_device *dev = kirq->dev;
> -	int ret;
> +	int port, ret;
> +
> +	port = (kirq->reg_mask & 0xf000) >> 12;
> +	if (port > 0 && (kirq->reg_mask & 0xff) == REG_PORT_INT_MASK &&
> +	    !(kirq->masked & BIT(PORT_SRC_PHY_INT))) {
> +		u8 data;
>  
> +		/* Need to read PHY interrupt status to acknowledge the
> +		 * PHY interrupt during suspend as the core PHY driver skips
> +		 * the interrupt handling.
> +		 */
> +		ret = ksz_read8(dev, kirq->reg_status, &data);
> +		if (!ret && (data & BIT(PORT_SRC_PHY_INT)))
> +			ret = dev->ds->ops->phy_read(dev->ds, port - 1,
> +						     MII_TPISTATUS);
> +	}

[Severity: Low]
The value returned by dev->ds->ops->phy_read() is stored in ret, then
overwritten by ksz_write8() on the next statement without being looked
at.

The lower level accessors behind ksz9477_phy_read16() and
lan937x_phy_read16() already log failures with dev_err(), so the
runtime impact is small. Still, this is a new dead store that Smatch,
Coverity and clang's deadcode checker will flag.

It also leaves it unclear what was intended. If this read fails, the
PHY interrupt stays latched, which is the hang this patch is meant to
prevent.

Was a check intended here? phy_read() returns the register value on
success, so the check would have to be ret < 0 rather than if (ret).
If no check was intended, can the assignment just be dropped?

[Severity: High]
Is this condition the right way round?

ksz_irq_mask() sets BIT(d->hwirq) in kirq->masked and ksz_irq_unmask()
clears it. So !(kirq->masked & BIT(PORT_SRC_PHY_INT)) is true whenever
the PHY source is enabled.

The commit message says the interrupt is acknowledged when the port
interrupt is turned off. Instead, this branch runs on every bus sync
unlock of the port pirq domain while the PHY IRQ is live. Nothing
checks d->hwirq or irqd_irq_disabled(d) either.

MII_TPISTATUS is the same register as MII_KSZPHY_INTCS in micrel.c,
and it is read-to-clear. Reading it here and dropping the value clears
the latched event without ever calling phy_trigger_machine().

On resume, mdio_bus_phy_resume() does:

drivers/net/phy/phy_device.c:mdio_bus_phy_resume() {
    ...
		if (phydev->irq_rerun) {
			phydev->irq_rerun = 0;
			enable_irq(phydev->irq);
			irq_wake_thread(phydev->irq, phydev);
		}
    ...
}

The postponed event was already cleared by the bus sync unlock that
follows disable_irq_nosync() in phy_interrupt(). enable_irq() then goes
through ksz_irq_bus_sync_unlock() again with the PHY source unmasked,
and clears anything that latched since.

When irq_wake_thread() later runs phy_interrupt(),
kszphy_handle_interrupt() finds KSZPHY_INTCS_STATUS clear and returns
IRQ_NONE:

drivers/net/phy/micrel.c:kszphy_handle_interrupt() {
    ...
	if (!(irq_status & KSZPHY_INTCS_STATUS))
		return IRQ_NONE;

	phy_trigger_machine(phydev);
    ...
}

Doesn't that defeat the irq_rerun mechanism, which relies on the status
staying latched until resume?

The same thing can happen at runtime. ksz_irq_bus_sync_unlock() runs
under dev->lock_irq, but neither ksz_irq_thread_fn() nor the nested
phy_interrupt() takes that lock. phydev->lock is not held here either.

PORT_SRC_PTP_INT shares port->pirq.domain with PORT_SRC_PHY_INT
(see ksz_ptp_irq_setup()). Requesting, freeing, enabling or disabling
the PTP IRQ therefore ends up in this function, and so does the IRQ
request in phy_request_interrupt(). If REG_PORT_INT_STATUS shows a
pending PHY event at that moment, the new code can clear MII_TPISTATUS
before kszphy_handle_interrupt() gets to read it.

Interrupt driven PHYs don't run the polling timer, so wouldn't the link
state stay stale until the next PHY event?

Is there a way to do this without consuming the PHY status from the
irqchip? For example, PORT_SRC_PHY_INT could be masked in
REG_PORT_INT_MASK while the IRQ is disabled, so that phylib still sees
the event on resume.

[Severity: High]
Does this acknowledge anything after the first PHY interrupt during
suspend?

ksz_irq_chip has no .irq_disable callback, and ksz_irq_domain_map() does
not set IRQ_DISABLE_UNLAZY. This is what phy_interrupt() does when it
sees irq_suspended:

drivers/net/phy/phy.c:phy_interrupt() {
    ...
		phydev->irq_rerun = 1;
		disable_irq_nosync(irq);
		return IRQ_HANDLED;
    ...
}

With lazy disable, __irq_disable() only marks the IRQ as disabled and
never calls ksz_irq_mask(). kirq->masked keeps BIT(PORT_SRC_PHY_INT)
clear, so the PHY source stays enabled in REG_PORT_INT_MASK.

The new code runs once, from the chip_bus_sync_unlock() of that
disable_irq_nosync(). It does a single read to clear MII_TPISTATUS.

Suppose the PHY latches another event before mdio_bus_phy_resume() calls
enable_irq(). ksz_irq_thread_fn() then calls handle_nested_irq() for it,
which ends up here:

kernel/irq/chip.c:irq_can_handle_actions() {
    ...
	if (unlikely(!desc->action || irqd_irq_disabled(&desc->irq_data))) {
		desc->istate |= IRQS_PENDING;
		return false;
	}
    ...
}

That path doesn't mask the source and doesn't go through a bus lock or
unlock, so the new acknowledge never runs. ksz_irq_thread_fn() still
counts the bit as handled and returns IRQ_HANDLED, so spurious IRQ
detection doesn't trip either.

Wouldn't the level interrupt then stay asserted and the parent oneshot
IRQ keep firing? That is the hang the commit message describes.

This could happen if the PHY stays powered, for example with WoL or when
mdio_bus_phy_may_suspend() returns false, and the link changes more than
once during the transition.

The fix also depends on lazy disable without saying so. If .irq_disable
or IRQ_DISABLE_UNLAZY were added later, this branch would stop running.

Would it be more robust to mask PORT_SRC_PHY_INT in REG_PORT_INT_MASK
when the PHY IRQ is disabled? Setting IRQ_DISABLE_UNLAZY in
ksz_irq_domain_map() or adding an .irq_disable callback would do that.
The line would then stay deasserted for later events, and phylib could
handle the latched PHY status after resume.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211025012.12739-1-Tristram.Ha%40microchip.com
