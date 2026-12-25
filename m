Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188121;
	b=zGi8ngRpt8xwEnrIvG2G/w4Ahk5ve7kdiwI7e+R1Tl8+NG5A/LvPLS1lNiZmN+8mTNXo
	 th3e8t5PnbVlf7jelapT+B56/o9ssXYR9L/eDWXNzje3P1u48WdxjnQklWRMte+DfA+/K
	 JJ2Wpi+7cUJ+8bpSEZxypoRzxcWB8EzQ2HtzGDxJztviCJmbwQq50RdNY1dDv+gXx0BPG
	 V4iUt/ecqRr1435kbQ1LCdz+npWp3Dhbq0FE1dms6SLi1Rjgjv4DOuG35iI3rhWRD5WG2
	 xBZ1/7JAmeqMD32TftHevOXeHlVcMRGgPgBTECN2n4GphcrRiDFyE7AXKRdlEVag0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188121;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LuR07zT0oDsUG5JokHkAvwd570oOIBJyC9SCdacfAsI=;
	b=dsutvIT71F6WAW1L6h/1ZSsnw2cmiljj18OybYzRfD/hEePAgCMFy1yPUutIt2lztVrg
	 tvOYnx2aJZ+4PBAVUN5sBdV5OyIcwdefbtJ+Lwn1E/upZQ0jK6jtRlJgGZ65Q87MkQmq2
	 IhC21ww3lKxyiF9uCOvDcNRJZX3un+vqU2EOLIe/wC3fagIGVpYylGYRpWiZWILesel99
	 bdP26w2Keal4Vx84KNeCfSJ66icKJ0J/Il2CdeyT1/heAEv14BOhYPl6yFItsLSsJPKBU
	 IrBATG+gtFBy0uTwTEnm2+2dfnhOh7jEkYpwtQVZ+CyQI1eCyt5twGPcAieaNl9APaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HYxq3/A/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C73606A69B;
	Fri, 25 Dec 2026 08:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HYxq3/A/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643821F000DD;
	Fri, 25 Dec 2026 08:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188121;
	bh=LuR07zT0oDsUG5JokHkAvwd570oOIBJyC9SCdacfAsI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HYxq3/A/KtkUQqnRuSTUt/a0+F6jdb0qnDVLCDSfPV4auV8IL+FiD8HnBuEnz5j4R
	 LTgGS/DRH06DQurX9ZBctMM6I+Znae7XcHOg9rPJltDRnJCn8YEE9g6VWnDNj2yERw
	 HU7LdR9w5sPeHG5ZznWCmbU8mUrx0PLvsdFZAS12twfl11kuyx0gx7KmASgmh44ca8
	 qaaRB4l1TbEnP5lH+AqvjkHZIoFikDvyjXYfBrlPsK9/M/RnB0Pe3Skhv6k8KI2QZI
	 hHVCuqGz13OwnHKBeAkbTpa8BznVYXB6/dQgCAX0DgKE5raUFCVAxJCCAhkuTaBMdP
	 7nd3Q7LZYlNkg==
Subject: Re: [PATCH net v8 09/12] net: phy: add helpers for MAC-managed PHY
 power transitions
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:41:59 +0000
Message-ID: <179818811987.179043.16673725066940286341@kernel.org>
In-Reply-To: <20261222174133.2885567-10-f.fainelli@gmail.com>
References: <20261222174133.2885567-10-f.fainelli@gmail.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] phy_init_hw_and_resume() (drivers/net/phy/phy_device.c:2176)
  is meant to bring a stopped PHY back up so the MAC can be set up…
- [Medium] net: phy: phy_init_hw_and_resume() skips suspend after failed
  soft_reset()
- [Medium] net: phy: phy_init_hw_and_resume() can unbalance PHY clk on
  init failure
- [Low] Likely false positive.

--

net: phy: add helpers for MAC-managed PHY power transitions

This commit adds two helpers. phy_init_hw_and_resume() reinitializes and
resumes a stopped PHY. phy_suspend_for_pm() works like phy_suspend() but
returns success when phylib keeps the PHY awake for Wake-on-LAN. Both are
meant for the Au1000 driver, which needs the PHY up before it enables the
MAC and down before it gates the clock that supplies MDIO.

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 06c5a8c8cc2a2..a6720ce358707 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> @@ -2141,6 +2163,44 @@ int phy_resume(struct phy_device *phydev)
>  }
>  EXPORT_SYMBOL(phy_resume);
>  
> +/**
> + * phy_init_hw_and_resume - initialize and resume a stopped PHY
> + * @phydev: PHY device to bring up
> + *
> + * The caller must serialize this with other power transitions and keep
> + * the PHY state machine stopped. On failure, try to suspend the PHY again
> + * before the caller removes access to the MDIO bus.
> + *
> + * Return: Zero on success or the original setup error.
> + */
> +int phy_init_hw_and_resume(struct phy_device *phydev)
> +{
> +	int ret, err;
> +
> +	ret = phy_init_hw(phydev);
> +	if (!ret) {
> +		mutex_lock(&phydev->lock);
> +		ret = __phy_resume(phydev);
> +		/* A failed resume may already have powered up the PHY. */
> +		if (ret)
> +			phydev->suspended = false;
> +		mutex_unlock(&phydev->lock);
> +	}

[Severity: Medium]
The kernel-doc says the caller must keep the PHY state machine stopped.
Can a caller with an interrupt-driven PHY actually guarantee that?

phy_stop() sets PHY_HALTED and calls phy_stop_machine(). It does not free
or disable the PHY interrupt, and phydev->interrupts stays
PHY_INTERRUPT_ENABLED. phy_init_hw() then re-arms the PHY side of the
interrupt through drv->config_intr().

Suppose a PHY interrupt arrives after phy_init_hw_and_resume() returns but
before the caller's phy_start(). The path would be:

phy_interrupt()
  drv->handle_interrupt()       /* under phydev->lock */
    phy_trigger_machine()
      phy_queue_state_machine(phydev, 0)

Then, in the state machine work, with phydev->state == PHY_HALTED:

_phy_state_machine() returns PHY_STATE_WORK_SUSPEND
_phy_state_machine_post_work()
    if (state_work == PHY_STATE_WORK_SUSPEND)
        phy_suspend(phydev);

This helper has just cleared phydev->suspended. Wouldn't this power the PHY
down again right after the helper reported success? For a MAC whose MII
clock comes from the PHY, that is the state this helper is supposed to
avoid.

There is also a locking question. phy_init_hw() writes the
phydev->suspended bitfield and runs the driver's config_intr and EEE
register sequences without phydev->lock. handle_interrupt() and the state
machine run under that lock. Can these race?

mdio_bus_phy_suspend() and mdio_bus_phy_resume() avoid this by setting
phydev->irq_suspended, but both return early when mac_managed_pm is set.
Should phy_init_hw_and_resume() gate the PHY IRQ in a similar way? If not,
should the kernel-doc say that the helper is only safe for polled PHYs?

au1000_start(), added later in the series, uses PHY polling, so it is not
affected today. This is still an exported API, though.

[ ... ]

> diff --git a/include/linux/phy.h b/include/linux/phy.h
> index 21afc2082b174..64069320e8538 100644
> --- a/include/linux/phy.h
> +++ b/include/linux/phy.h
> @@ -2190,7 +2190,9 @@ void phy_device_free(struct phy_device *phydev);
>  void phy_device_remove(struct phy_device *phydev);
>  int phy_get_c45_ids(struct phy_device *phydev);
>  int phy_init_hw(struct phy_device *phydev);
> +int phy_init_hw_and_resume(struct phy_device *phydev);
>  int phy_suspend(struct phy_device *phydev);
> +int phy_suspend_for_pm(struct phy_device *phydev);

[Severity: Low]
This isn't a bug, but neither phy_init_hw_and_resume() nor
phy_suspend_for_pm() has an in-tree caller in this patch. The callers
arrive later in the series:

au1000_start() in "net: au1000: keep the MAC stopped until the PHY link
is ready"

au1000_suspend() in "net: au1000: stop the MAC before PHY suspend during
system sleep"

If the au1000 changes are meant for stable, would it help to note that
they depend on this patch, so backporters pick it up as well?

>  int phy_resume(struct phy_device *phydev);
>  int __phy_resume(struct phy_device *phydev);
>  int phy_loopback(struct phy_device *phydev, bool enable, int speed);

[ ... ]

> @@ -2141,6 +2163,44 @@ int phy_resume(struct phy_device *phydev)
>  }
>  EXPORT_SYMBOL(phy_resume);
>  
> +/**
> + * phy_init_hw_and_resume - initialize and resume a stopped PHY
> + * @phydev: PHY device to bring up
> + *
> + * The caller must serialize this with other power transitions and keep
> + * the PHY state machine stopped. On failure, try to suspend the PHY again
> + * before the caller removes access to the MDIO bus.
> + *
> + * Return: Zero on success or the original setup error.
> + */
> +int phy_init_hw_and_resume(struct phy_device *phydev)
> +{
> +	int ret, err;
> +
> +	ret = phy_init_hw(phydev);
> +	if (!ret) {
> +		mutex_lock(&phydev->lock);
> +		ret = __phy_resume(phydev);
> +		/* A failed resume may already have powered up the PHY. */
> +		if (ret)
> +			phydev->suspended = false;
> +		mutex_unlock(&phydev->lock);
> +	}
> +
> +	if (ret) {
> +		/* On init failure, keep the suspend state left by reset.
> +		 * Checking WoL can take phydev->lock.
> +		 */
> +		err = phy_suspend_for_pm(phydev);
> +		if (err)
> +			phydev_warn(phydev, "failed to suspend after setup error: %d\n",
> +				    err);
> +	}
> +
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(phy_init_hw_and_resume);
> +
>  /**
>   * phy_reset_after_clk_enable - perform a PHY reset if needed
>   * @phydev: target phy_device struct

[Severity: Medium]
Can this call drv->suspend() a second time without a resume in between,
and unbalance a PHY clock?

The commit message says that honoring the suspend state left by
phy_init_hw() avoids this. But phydev->suspended == 0 after a soft reset
only means that the reset cleared BMCR_PDOWN. It does not mean that
drv->resume() ran and re-enabled resources managed by the driver.

Take a suspended RTL8211F with an external clock (priv->clk),
realtek,clkout-disable set and WoL disabled. rtl821x_suspend() has
already called clk_disable_unprepare(priv->clk). Then:

phy_init_hw_and_resume()
  phy_init_hw()
    rtl8211f_config_init()
      rtl8211f_config_clk_out()
        genphy_soft_reset()
          phydev->suspended = 0
          phy_poll_reset()      /* fails */
  /* __phy_resume() skipped, priv->clk is still disabled */
  phy_suspend_for_pm()
    phy_suspend_internal()
      rtl8211f_suspend()
        rtl821x_suspend()
          genphy_suspend()
          clk_disable_unprepare(priv->clk)      /* second disable */

An error from a later step in phy_init_hw(), such as
rtl8211f_config_intr(), ends up in the same place. If genphy_suspend()
succeeds, the clock is disabled and unprepared twice for one enable.
That can trigger the clock framework underflow warnings, or drop a
reference held by another user if the clock is shared.

The commit message also says that a successful soft reset clears the
suspend state. genphy_soft_reset() clears it before phy_poll_reset(), so
a failed reset can clear it too.

phydev->suspended seems to be standing in for two things here: whether
the hardware is powered down, and whether drv->suspend() still needs a
matching drv->resume(). Would it make sense to record the suspend state
before calling phy_init_hw(), and on failure either run the resume
callback before suspending again or only put the hardware back into
power-down? Or should drivers like realtek track whether their clock is
enabled?

[Severity: Medium]
Can this leave the PHY powered up when drv->soft_reset() itself fails?

The cleanup relies on phydev->suspended being accurate after
phy_init_hw() returns an error. However, phy_init_hw() only clears the
flag once drv->soft_reset() has succeeded. If the callback returns an
error, phy_init_hw() returns early and the flag keeps its old value.

genphy_soft_reset() handles this by clearing phydev->suspended itself,
right after it writes BMCR_RESET. Several other callbacks do not:

dp83822_phy_reset() writes DP83822_SW_RESET and then returns the result
of config_init().

genphy_c45_pma_soft_reset() sets MDIO_CTRL1_RESET and then polls for
completion.

In both cases the reset write can take the PHY out of power-down before
a later step fails. For a PHY that was suspended on entry:

phy_init_hw_and_resume()
  phy_init_hw()
    drv->soft_reset()           /* PHY awake, then returns an error */
  phy_suspend_for_pm()
    phy_suspend_internal()
      if (phydev->suspended || !phydrv)
          return 0;             /* drv->suspend() is skipped */

The helper then returns the setup error without a warning, and the
caller goes on to gate the MDIO clock with the PHY still powered and
phydev->suspended still true. Later phy_suspend() calls would also be
skipped until something clears the flag.

Where should this be handled? Clearing phydev->suspended in
phy_init_hw() when soft_reset() fails would cover these drivers, but it
would also be wrong if the reset write never reached the PHY, and it
could cause the unbalanced suspend that the commit message wants to
avoid. Should the soft_reset() callbacks clear the flag themselves after
the reset write, as genphy_soft_reset() does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
