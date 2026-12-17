Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534331;
	b=wehS8L+RXy6hKZIrjsxSVaR3my/ojPrg/NxKIMWaOg/LjX2fnwp6syXQ1fys1htPqmGI
	 Auhn0e2h640mup3o04NjmXJYxQ4gDQ6Gomz+Eug7IGIOUom4SMQ4sSrBjeZfK5KkCoerv
	 Mve6RYz41OxYXd5C//8MX/vnKhgd+B5X2QAikmymHpjccLIgSgln+UCGCHoLCP2fVzNzz
	 lzp4L7xkFegmBfszXu9GeUgQBLUXkFebFX/gDgPxCk5/wv2dCu+2f5sIzkjG5Fv2BqADQ
	 4Rty8Eg3hHLn4N7i+vv+PJiESIr43Bujpo0/NIROIHBDQVD4LsNvss7l1uheiO4G2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534331;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WnaQCj02tdsbLzeL16Vexij1b/kTPndacH2qk1tZwVk=;
	b=rCpdFkqBwj6NaGLl0tPyPCE6yglSTYtibfEOWUgAcw8RMXDPqQHs6u7uQJvhezFUVfCu
	 EdIerr9SnIjT6j/O6p34HmKzvYyYNtoPfPg0Ettze/dCNNB/mS5RyE95kHlvvttuL6iit
	 Uk/IXmDGU8sksEZMyhH9CJNOnVBpt3FQ37cU3MlM+l2gl3D2oRzinMzN6sRgADwXZ6gr2
	 Tr9UnvHol/MWzyW9bsM1xUEuxfzE1LMxwSCpDmgNlwhtR4n21uig2ae2PGSB6aD8S/h3f
	 2FD6mGxLbivdep4YGDMfC9HdoOeodVaRkcL9a3+V7J3gYmMaPMxZf1lytqSxSkAmcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aINzl2I5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94487606A323;
	Thu, 17 Dec 2026 19:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aINzl2I5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EE301F000D9;
	Thu, 17 Dec 2026 19:05:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534331;
	bh=WnaQCj02tdsbLzeL16Vexij1b/kTPndacH2qk1tZwVk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aINzl2I5+1DcCjRrGWn3rx2hQ3IKLFt7mCpPYzqemgMkpsC9cdACDJF/HyWWYG68a
	 ouuuWJu6A7PNCpyaqPlvSB6WsS5CXfNXfvEQz0mO+VlBMRwSyFkPrJ79yoGTf/EDjQ
	 /sSOJbdG/kwRScWCcZWOJVZY29afMSczrY3oiWSfO+wV+tOM1D8+YxQdU4TQWY92NP
	 fQHokfMTYD4oUXMnTddhzMPDhp5BYQ/V42YbWMPtlZqmz2AbsT9xM//bZ4ulGXzgmW
	 aJCCaPi5HT64SsNhIxGh89Rr09ETFoSMgjubaiCjBTHo9wbyR1k3buX2jUnKFnCbSF
	 7xAiyF8nHfohw==
Subject: Re: [PATCH net v7 09/10] net: au1000: keep the MAC stopped until the
 PHY link is ready
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Thu, 17 Dec 2026 19:05:29 +0000
Message-ID: <179753432981.3147.4646278788598639214@kernel.org>
In-Reply-To: <20261215040455.33732-10-f.fainelli@gmail.com>
References: <20261215040455.33732-10-f.fainelli@gmail.com>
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

- [Medium] net: phy: unpaired second phy_suspend() on error in
  phy_init_hw_and_resume()
- [Medium] net: au1000: au1000_suspend() aborts system suspend on -EBUSY
  from phy_suspend()
- [Low] The subject "net: au1000: keep the MAC stopped until the PHY link
  is ready" names a MAC/PHY ordering fix in one driver.

--

net: au1000: keep the MAC stopped until the PHY link is ready

This commit changes au1000 open and resume so the PHY is initialized and
resumed before the MAC is set up. MAC RX/TX stays disabled until the
link-up callback runs. The commit also adds system sleep callbacks to the
driver, marks every PHY on the bus as mac_managed_pm, and adds a new
exported phylib helper, phy_init_hw_and_resume().

> net: au1000: keep the MAC stopped until the PHY link is ready

[Severity: Low]
This isn't a bug, but could this be split into several patches?

The subject only describes a MAC/PHY ordering change in au1000. The commit
carries a Fixes: tag, and it also includes:

- a new phylib core export, phy_init_hw_and_resume(), added to
  drivers/net/phy/phy_device.c with EXPORT_SYMBOL_GPL and declared in
  include/linux/phy.h. It changes how phydev->suspended is handled after
  a failed reset or resume.

- new system sleep support in a driver that had none before. This covers
  au1000_suspend(), au1000_resume(), au1000_pm_ops with
  pm_sleep_ptr(&au1000_pm_ops), and the detach and IRQ masking logic
  driven by the new pm_suspended and irq_suspended fields.

- a probe-time loop in au1000_probe() that turns off phylib MDIO bus PM
  for every PHY on the bus, including PHYs that are never attached:

	mdiobus_for_each_phy(aup->mii_bus, phydev)
		phydev->mac_managed_pm = true;

The body describes each of these. Still, phylib reviewers who filter on
a "net: phy:" prefix could miss the new helper. Stable backports would
also take all of this in as a single fix.

Would it make sense to send phy_init_hw_and_resume() as its own
"net: phy:" patch ahead of the driver change? The suspend/resume support
could either go in its own patch or be mentioned in the subject.

> Fixing the reproduced hang requires both the
> LAN83C183 recovery delay and the MAC/PHY ordering in this patch.

This sentence doesn't name the commit that adds the recovery delay. Could
it reference "net: phy: smsc: wait for LAN83C183 power-down recovery"
directly?

[ ... ]

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -2141,6 +2141,42 @@ int phy_resume(struct phy_device *phydev)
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
> +
> +	mutex_lock(&phydev->lock);
> +	if (!ret)
> +		ret = __phy_resume(phydev);
> +	/* Even a failed reset or resume may have powered up the PHY. */
> +	if (ret)
> +		phydev->suspended = false;
> +	mutex_unlock(&phydev->lock);
> +
> +	if (ret) {
> +		/* Checking WoL in phy_suspend() can take phydev->lock. */
> +		err = phy_suspend(phydev);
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
Can this call phydrv->suspend() twice in a row without a resume in
between?

If the PHY was suspended on close or system suspend,
phydev->suspended is true on entry. Now suppose phy_init_hw() fails
before any reset runs. One example is a driver with no soft_reset
callback whose config_init(), phy_scan_fixups() or config_intr()
returns an error.

In that case __phy_resume() is skipped and phydrv->resume() never
runs. This path still clears phydev->suspended, so the following
phy_suspend() gets past its suspended guard and calls
phydrv->suspend() a second time.

au1000 itself only sees the LAN83C183, but phy_init_hw_and_resume()
is exported as a generic phylib helper. Some PHY drivers expect
suspend and resume to be paired. RTL8211F has no soft_reset, and
rtl821x_suspend() calls clk_disable_unprepare(priv->clk) on every
successful suspend. A second suspend without rtl821x_resume() in
between would unbalance the clock enable and prepare counts and
trigger clock framework warnings.

phy_init_hw() already clears phydev->suspended after a successful
soft_reset. Could the forced clear here be limited to the cases where
a reset or __phy_resume() was actually attempted? A failure before
either of them would then leave phy_suspend() as a no-op.

[ ... ]

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c
> @@ -947,31 +988,105 @@ static int au1000_open(struct net_device *dev)
>  	return 0;
>  }
>  
> -static int au1000_close(struct net_device *dev)
> +/* The IRQ and TX queue must be quiescent before resetting the rings. */
> +static void au1000_stop(struct net_device *dev)
>  {
> +	struct au1000_private *aup = netdev_priv(dev);
>  	unsigned long flags;
> -	struct au1000_private *const aup = netdev_priv(dev);
> +	bool wait;
>  
> -	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
> +	/* phy_stop() need not deliver a link-down callback. */
> +	spin_lock_irqsave(&aup->lock, flags);
> +	wait = aup->mac_enabled && au1000_disable_rx_tx(dev);
> +	spin_unlock_irqrestore(&aup->lock, flags);
> +	if (wait)
> +		usleep_range(10000, 11000);
>  
>  	if (dev->phydev)
>  		phy_stop(dev->phydev);
> +	au1000_reset_mac(dev);
> +}
>  
> -	spin_lock_irqsave(&aup->lock, flags);
> -
> -	au1000_reset_mac_unlocked(dev);
> -
> -	/* stop the device */
> -	netif_stop_queue(dev);
> +static int au1000_close(struct net_device *dev)
> +{
> +	struct au1000_private *aup = netdev_priv(dev);
>  
> -	spin_unlock_irqrestore(&aup->lock, flags);
> +	netif_dbg(aup, drv, dev, "close: dev=%p\n", dev);
>  
> -	/* disable the interrupt */
>  	free_irq(dev->irq, dev);
> +	if (!aup->irq_suspended) {
> +		netif_stop_queue(dev);
> +		au1000_stop(dev);
> +	} else {
> +		/* Stay detached during sleep, but allow ifup after a failed resume. */
> +		aup->irq_suspended = false;
> +		if (!aup->pm_suspended)
> +			netif_device_attach(dev);
> +	}
>  
>  	return 0;
>  }
>  
> +static int au1000_suspend(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct au1000_private *aup = netdev_priv(dev);
> +	int ret = 0;
> +
> +	rtnl_lock();
> +	if (netif_running(dev) && !aup->irq_suspended) {
> +		netif_device_detach(dev);
> +		/* Drain TX after the last IRQ that could wake the queue. */
> +		disable_irq(dev->irq);
> +		aup->irq_suspended = true;
> +		netif_tx_disable(dev);
> +		au1000_stop(dev);
> +	} else {
> +		/* Down or still stopped after a failed resume. */
> +		if (dev->phydev)
> +			ret = phy_suspend(dev->phydev);
> +		au1000_reset_mac(dev);
> +		if (ret)
> +			goto out;
> +
> +		/* Block opens until resume, including on a PHY-less MAC. */
> +		netif_device_detach(dev);
> +	}
> +	aup->pm_suspended = true;
> +out:
> +	rtnl_unlock();
> +	return ret;
> +}
> +
> +static int au1000_resume(struct device *device)
> +{
> +	struct net_device *dev = dev_get_drvdata(device);
> +	struct au1000_private *aup = netdev_priv(dev);
> +	int ret = 0;
> +
> +	rtnl_lock();
> +	aup->pm_suspended = false;
> +
> +	/* A close during sleep may have freed the IRQ. */
> +	if (aup->irq_suspended) {
> +		ret = au1000_start(dev);
> +		if (ret)
> +			goto out;
> +
> +		enable_irq(dev->irq);
> +		aup->irq_suspended = false;
> +		if (dev->phydev)
> +			phy_start(dev->phydev);
> +	}
> +
> +	netif_device_attach(dev);
> +out:
> +	rtnl_unlock();
> +	return ret;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(au1000_pm_ops, au1000_suspend, au1000_resume);
> +
>  /*
>   * Au1000 transmit routine.
>   */

[Severity: Medium]
Does this abort system suspend when the PHY reports WoL?

phy_suspend() returns -EBUSY when phydev->wol_enabled ends up true and
the driver does not set PHY_ALWAYS_CALL_SUSPEND. The flag comes from
phy_may_wakeup() or netdev->ethtool->wol_enabled. A PHY driver whose
get_wol() reports WoL as enabled, for example from strap or bootloader
settings, is enough to set it. That -EBUSY is the normal signal that
the PHY has to stay powered, not a failure.

In the running branch the same condition is harmless. au1000_stop()
calls phy_stop(), and _phy_state_machine_post_work() ignores the
return value of phy_suspend().

This branch handles an interface that is down or still stopped after
a failed resume. Here the -EBUSY is returned from the dev_pm_ops
suspend callback, so the PM core aborts the whole system suspend.
netif_device_detach() and pm_suspended = true are skipped as well,
even though au1000_reset_mac() has already gated the MAC.

mac_managed_pm now keeps the MDIO bus PM path from handling the PHY.
Given that, should -EBUSY here be treated as the PHY staying awake for
WoL and let suspend continue? Or is there a reason a down interface
must fail suspend in that case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215040455.33732-1-f.fainelli%40gmail.com
