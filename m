Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797137306;
	b=vozwbHOaH02NN2+C7UnT4FVJCn2sAUVZI4kO535Qv+97J1YhqraqRUzxTdb06KUsem8a
	 +VWatKpXS9nC8gF0G0lpeuuSE0KQLfIe1BURfhuvg8ueYR5kpjisbiGbNOk1SCltr5q3k
	 V27QuUoYhjNPmmtSIuP8ZBo4h8Vkb3/LmedGhYI4O7BxptWo5M92d3uKuATalFk+CihL0
	 KHD7cZG9iTb5/tkHxSrw9agN+H9q5ncnGLiS/CKgJdSBWYTFbRN4ulOH4WPWG7nte+Ta5
	 jQqduHOpa4nHyQSbHWBt0DulcGJ5EnMxS73q1MhBCTAl0UvjbPWx5fk3uxPoEi8oDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137306;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=szgveVmZVulhGb8nFSL5BbOOwa07FMwjdJ0AEMamNRU=;
	b=3J0d+7k+kgy4OprexeP62JX4AhIGudx2PWKNDfuIkXXseeV0GB1/nf3Z2tL+tGYJR1/c
	 5y72UtY1zk2pE/KFwNwMjFiaJN1J4MO7QFSKrq9p5ZpY2doGSeeTfWczIHvZ93uwUzkbb
	 V687PnmRTGmY5daYFVH5C2iHRdAXAenFjn/MVbKg/E/uWyv3x4+G8z59/48JnOe7iCQ/z
	 4HqTzyGcXB2UvM/qo20WICcKmlRw4i6truD07iH2oE4LAtoH8wVHsk+woJWz6klR6rvTA
	 VN8l+Mn6bmQkC+F7+mG5ALoiCq59IZWSfYK/jColhlHCnRf+bDOS9nmAqkA/qt+HG+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUdIK7Eh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D316606A31D;
	Sun, 13 Dec 2026 04:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUdIK7Eh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FB31F00936;
	Sun, 13 Dec 2026 04:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797137306;
	bh=szgveVmZVulhGb8nFSL5BbOOwa07FMwjdJ0AEMamNRU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hUdIK7EhRZJABiOOy5pB6lO9Su1gb6LwlnOHpRUEiD3a4ZVHdclJa8DFQOPinqRv5
	 gX4mrCPgZwRvw1NX54BKbZ2jK5JNqNlwWPNOp/+aM5v7RBe+3EWeHtJLHScDCFJ5c1
	 2IJrV1tQ+9AyMqH1qgM4J4dzmgQspnQQCh3df1s9/udtNbb7+MGQp5vJTvvXJAqeln
	 l8IuY5WjmNxnp/wh77IldMbBNd2ecW47wUQpHY2uOsbaZ/UEREnXZYvaXNLVjoFz9P
	 Ze5UagloXZgAaiLZS7FvGMR082wUXXtfmNT2+x3yp03kLOo6s7gCI/nHBG3XbQNpWR
	 9keRdGPmcDZPg==
Subject:
 Re: [PATCH net v2] net: macb: check pdev->dev for wakeup around PHY PM
From: netdev-bot+sashiko@kernel.org
To: NicoleBarnes6102@outlook.com
Cc: theo.lebrun@bootlin.com, conor.dooley@microchip.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, radhey.shyam.pandey@amd.com, nb@tipi-net.de,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 04:48:24 +0000
Message-ID: <179713730489.3136.15416531708329820045@kernel.org>
In-Reply-To: <BL0PR20MB2132AC4B34B5817DB4BD6C97D2522@BL0PR20MB2132.namprd20.prod.outlook.com>
References: <BL0PR20MB2132AC4B34B5817DB4BD6C97D2522@BL0PR20MB2132.namprd20.prod.outlook.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: macb: macb_resume() skips phy_init() when down and wakeup
  enabled

Pre-existing issues:
- [Medium] Non-WoL suspend/resume with the interface up still breaks the
  generic-PHY ordering contract.
- [Medium] macb_suspend() calls phy_exit(bp->phy) at 6521-6522 before it
  validates WAKE_ARP.
- [Low] macb_suspend()/macb_resume() decide the wakeup question with two
  different predicates.

--

net: macb: check pdev->dev for wakeup around PHY PM

This patch changes the device_may_wakeup() guards around phy_exit() in
macb_suspend() and phy_init() in macb_resume(). They now check the
platform device (dev) instead of &bp->netdev->dev, because the platform
device is where the WoL wakeup state is kept. As a result, a WoL suspend
on ZynqMP SGMII no longer exits the PS-GTR lane.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index 5ad0e32e2b400..82e0cef58ba17 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -6518,7 +6518,7 @@ static int __maybe_unused macb_suspend(struct device *dev)
>  	u32 tmp, ifa_local;
>  	unsigned int q;
>  
> -	if (!device_may_wakeup(&bp->netdev->dev))
> +	if (!device_may_wakeup(dev))
>  		phy_exit(bp->phy);

[Severity: Medium]
Does this change what happens when the interface is down but wakeup
is enabled on the platform device?

Before this patch, device_may_wakeup(&bp->netdev->dev) was always
false, so phy_exit() and phy_init() always ran when the interface was
down. Now, with device_may_wakeup(dev) true and !netif_running(netdev),
macb_suspend() skips phy_exit() and then returns before arming WoL or
calling enable_irq_wake(). macb_resume() skips phy_init() and also
returns early. Nothing is armed for wakeup in that case, so the PHY
is neither exited on suspend nor re-initialized on resume.

On ZynqMP this looks like it can leave the PS-GTR lane unconfigured.
Consider this sequence:

1. The interface is down and &pdev->dev is runtime-suspended, either
   after the pm_runtime_put_autosuspend() in macb_probe() or the
   pm_runtime_put() in macb_close(), with wakeup disabled. In
   zynqmp_gpd_power_off(), device_may_wakeup() is false, so the PMUFW
   requirement for PD_ETH_x is dropped and the genpd goes to
   GENPD_STATE_OFF.

2. Wakeup is enabled through the sysfs power/wakeup attribute.
   wakeup_store() calls device_set_wakeup_enable(), which sets
   should_wakeup without runtime-resuming the device or telling genpd.

3. On system suspend, genpd_sync_power_off() returns early because the
   domain is already off. zynqmp_gpd_power_off() is not called again,
   so PMUFW never gets ZYNQMP_PM_CAPABILITY_WAKEUP for PD_ETH_x. The
   FPD can be powered down, which resets the PS-GTR PLL and
   ICM_CFG0/1.

4. On resume, xpsgtr_runtime_resume() only restores the saved lane
   calibration registers and sets skip_phy_init to false, expecting
   the consumer to call phy_init(). macb_resume() now skips that call.

5. A later macb_open() does not call phy_init() because init_count is
   still 1, and phy_power_on() reaches xpsgtr_wait_pll_lock(), which
   times out with -ETIMEDOUT.

The interface then can't be brought up until the driver is rebound or
the system is rebooted. Step 2 needs a privileged sysfs write, but the
old code handled this sequence correctly.

Setting WoL through ethtool doesn't seem to hit this, since the ethtool
core does pm_runtime_get_sync()/pm_runtime_put() on dev->dev.parent,
which re-runs zynqmp_gpd_power_off() with the new wakeup state.

macb_suspend() never arms WoL when the interface is down. Should
phy_exit() and phy_init() therefore still run whenever
!netif_running(netdev) || !device_may_wakeup(dev)?

[Severity: Medium]
This isn't a bug introduced by this patch, but phy_exit() still runs
before the WAKE_ARP check later in macb_suspend():

	if (bp->wol & MACB_WOL_ENABLED) {
		if (bp->wolopts & WAKE_ARP) {
			...
			if (!ifa) {
				rcu_read_unlock();
				netdev_err(netdev, "IP address not assigned as required by WoL walk ARP\n");
				return -EOPNOTSUPP;
			}

If this error return is taken, does the PS-GTR lane stay exited with
nothing to undo it?

The PM core sets dev->power.is_suspended only when the suspend callback
returns 0. Otherwise device_resume() skips the device:

drivers/base/power/main.c:device_resume() {
	...
	if (!dev->power.is_suspended)
		goto Complete;
	...
}

So macb_resume() and its phy_init() never run. The interface stays up
with the lane refclk disabled (init_count 0, power_count 1), and traffic
stops. A later ifdown/ifup would then reach
xpsgtr_phy_power_on()->xpsgtr_wait_pll_lock() with no refclk.

A later successful suspend calls phy_exit() again with init_count at 0.
phy_exit() decrements the count without an underflow check:

drivers/phy/phy-core.c:phy_exit() {
	...
	--phy->init_count;
	...
}

Once init_count is -1, phy_init() only brings it back to 0 and never
calls ops->init again. Does that leave the lane unconfigured until a
reboot or a driver rebind?

With this patch, the path is only reachable when device_may_wakeup(dev)
is false while bp->wol has WoL enabled, for example after a sysfs
power/wakeup write that contradicts the ethtool setting. Before this
patch, ethtool WoL with WAKE_ARP and no IPv4 address was enough.

Could the WAKE_ARP check be moved before phy_exit(), or could phy_init()
be called on this error path?

[Severity: Low]
This is a pre-existing issue, but macb_suspend() now makes the wakeup
decision with two different predicates.

The phy_exit() guard and pm_runtime_force_suspend() use
device_may_wakeup(dev). The WoL arming, and the skip of
phylink_stop()/macb_reset_hw(), depend only on bp->wol:

	if (bp->wol & MACB_WOL_ENABLED) {
		...
		enable_irq_wake(bp->queues[0].irq);
	}

The two are only kept in sync in macb_set_wol():

	device_set_wakeup_enable(&bp->pdev->dev, bp->wol);

A write to the sysfs power/wakeup attribute goes through
wakeup_store()->device_set_wakeup_enable(). It changes should_wakeup but
leaves bp->wol alone.

Suppose power/wakeup is set to disabled while ethtool WoL is on. Then
phy_exit() runs and macb_runtime_suspend() gates the clocks, but the WoL
registers are still armed and enable_irq_wake() is still called.

Should the WoL arming in macb_suspend() also require
device_may_wakeup(dev)? The predicate this patch uses matches the one in
macb_runtime_suspend() and in zynqmp_gpd_is_active_wakeup_path(), so
this would extend the same approach. The most serious effect of the
mismatch is the WAKE_ARP case above.

>  
>  	if (!netif_running(netdev))
> @@ -6631,7 +6631,7 @@ static int __maybe_unused macb_resume(struct device *dev)
>  	unsigned long flags;
>  	unsigned int q;
>  
> -	if (!device_may_wakeup(&bp->netdev->dev))
> +	if (!device_may_wakeup(dev))
>  		phy_init(bp->phy);

[Severity: Medium]
This isn't a bug introduced by this patch, but does the non-WoL path
still have the same problems that the commit message describes as WoL
symptoms?

  On ZynqMP SGMII this drops the PS-GTR lane refclk, and
  when the interface is running, phy_init() on resume logs
  "phy_power_on was called before phy_init" and reprograms the lane PLL.

macb_open() calls phy_power_on(bp->phy). The only phy_power_off() calls
are in macb_close() and the macb_open() error path.

On a non-WoL suspend with the interface up, macb_suspend() calls
phy_exit() first, while the GEM is still running. phylink_stop() and
macb_reset_hw() only run later:

	if (!(bp->wol & MACB_WOL_ENABLED)) {
		rtnl_lock();
		phylink_stop(bp->phylink);
		rtnl_unlock();
		spin_lock_irqsave(&bp->lock, flags);
		macb_reset_hw(bp);
		spin_unlock_irqrestore(&bp->lock, flags);
	}

The phy-core kerneldoc for phy_exit() says "Must be called after
phy_power_off()". Here xpsgtr_phy_exit() disables the lane refclk while
the MAC/PCS is still active.

On resume, phy_init() finds power_count (1) greater than init_count (0):

drivers/phy/phy-core.c:phy_init() {
	...
	if (phy->power_count > phy->init_count)
		dev_warn(&phy->dev, "phy_power_on was called before phy_init\n");
	...
}

So the warning and the PLL reprogramming still happen on every non-WoL
suspend/resume cycle with the interface up.

power_count stays at 1, so phy_power_on() is never called again.
xpsgtr_phy_power_on()->xpsgtr_wait_pll_lock() is then skipped before
macb_init_hw() and phylink_start().

This ordering was introduced by 6c461e394d11. Would it be better to call
phy_power_off() and phy_exit() after the MAC is quiesced in
macb_suspend(), and phy_init(), phy_set_mode_ext() and phy_power_on() in
macb_resume()?

>  
>  	if (!netif_running(netdev))

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/BL0PR20MB2132AC4B34B5817DB4BD6C97D2522%40BL0PR20MB2132.namprd20.prod.outlook.com
