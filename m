Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773852;
	b=qyUJvVOk9jinBq/x/RabNtxn3WI+nnNSuAQ4iGFyylRJAiED2h/zudQfPj/3NCpqJXSB
	 3Hs0CSh5iru/MaOi7IVCNHsOXtm3HnYzvQyH1eMTVeWN0HOSxZpwjkvY4o2oc3HcRg4Vm
	 nC09vn++uU2w2k5+WTz6E84XjTRxatclIwBVwBeqi1pv7YgJtrXDFeop+rV0coKjYZ+mQ
	 Pgv5i7lO2BmCnSKqesN29uypyVLl3vnD3/pC+qEBfIP9woyCfV16FnTJggyYb/w2+sXHM
	 BRwF80dCBm9QwTBu7Z4Z/NAPFLkJsC5lZb3jHAQgGuxmEY+z6FRZSQ4vqmzRyM+qUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773852;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cz8Y0bgVPXPZbqMekrKuldPRpJ+t+X7jOhhA1fNlxyI=;
	b=QXfgJVZZbJTi0dmZr7sFUDY+xxcbgzJBssCqSGJni1Ut9Sfbp4nHbOi7spDy4xCO7Bmc
	 Zi1nTxAKFlRuXgta4i1AlHCgOgJRD7LFu0SbWfmkKC/pvy84bD98lXFRa1VTCT9LUcOvN
	 DGY/BudNg6w5Wh9hTvU2hreyIjx24c8HnfjXVd+dGjWD6v1T/2eNzbKsPPU7a/ftR7aUR
	 +hVyoEQXNo6GBtFT5WNXA6o0doN6p0Lczl3FSN/DmVD7xP+2qIQaxsG/hWze/7u6+q0Zt
	 15IFpMNBNkqLkeCHviV/uVgkcykQrX20/QOBVyXbrdcWF8y7IsPNGSDHg9Y1tEY4S7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq7m9f8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C405A606A332;
	Sun, 20 Dec 2026 13:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq7m9f8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB621F000D9;
	Sun, 20 Dec 2026 13:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797773852;
	bh=cz8Y0bgVPXPZbqMekrKuldPRpJ+t+X7jOhhA1fNlxyI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lq7m9f8AARKHtSaqyeEz0dQ3j+dxNBvWnIhL7QEHdKa73jUabVfB+xgJmAymWBvId
	 IG5/7G9gIGoAV5enSxdjIqWqMV5zH6hMsdW5tcD0VjWrCt/AKASizVDVek7wh0mvQT
	 BWC+oV9fifU2vUHBA1NUkRI7u+P4wrUnsqnDduhPDvhSbm1s6KJzQ0nQ3jrkOiU21j
	 H8y0LHyLX0Cq/q+a66eFbAsW4/3C4uEPNufbrVNHSc+pl+RI4but7lFMWLLOLfW6M6
	 DUSfd+9lJ6Ks0uBYLCIp/A7pWk6/p/DKIiojM39YUcCXFOAe1y3qK/3VqiHusFQ1/P
	 uncy7UwZqRy4w==
Subject:
 Re: [PATCH net v3] net: macb: check pdev->dev for wakeup around PHY PM
From: netdev-bot+sashiko@kernel.org
To: NicoleBarnes6102@outlook.com
Cc: theo.lebrun@bootlin.com, conor.dooley@microchip.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, radhey.shyam.pandey@amd.com, nb@tipi-net.de,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 13:37:31 +0000
Message-ID: <179777385112.3147.13664327201640880997@kernel.org>
In-Reply-To: <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new PHY teardown guard in macb_suspend()/macb_resume()
  checks device_may_wakeup(dev), which is the PM wakeup policy flag.
- [Medium] macb_pm_ops uses SET_SYSTEM_SLEEP_PM_OPS(macb_suspend,
  macb_resume), so the same callbacks also serve .freeze/.poweroff and…
- [Medium] Before this patch the guard in macb_resume() was always true,
  because &bp->netdev->dev is never wakeup-capable.

--

net: macb: check pdev->dev for wakeup around PHY PM

This patch changes the phy_exit() and phy_init() guards in macb_suspend()
and macb_resume() to check device_may_wakeup() on the platform device
instead of the net_device. The PHY is still torn down and reinitialised
when the interface is not running.

> diff --git a/drivers/net/ethernet/cadence/macb_main.c b/drivers/net/ethernet/cadence/macb_main.c
> index 5ad0e32e2b400..81949b375dfbe 100644
> --- a/drivers/net/ethernet/cadence/macb_main.c
> +++ b/drivers/net/ethernet/cadence/macb_main.c
> @@ -6518,7 +6518,7 @@ static int __maybe_unused macb_suspend(struct device *dev)
>  	u32 tmp, ifa_local;
>  	unsigned int q;
>  
> -	if (!device_may_wakeup(&bp->netdev->dev))
> +	if (!netif_running(netdev) || !device_may_wakeup(dev))
>  		phy_exit(bp->phy);

[Severity: Medium]

Should this guard check bp->wol & MACB_WOL_ENABLED instead of
device_may_wakeup(dev)?

The rest of macb_suspend() uses bp->wol to decide whether to arm the MAC
or reset it:

macb_suspend() {
    ...
	if (bp->wol & MACB_WOL_ENABLED) {
		... program WOL register, IER WOL ...
		enable_irq_wake(bp->queues[0].irq);
	}
    ...
	if (!(bp->wol & MACB_WOL_ENABLED)) {
		rtnl_lock();
		phylink_stop(bp->phylink);
		rtnl_unlock();
		spin_lock_irqsave(&bp->lock, flags);
		macb_reset_hw(bp);
		spin_unlock_irqrestore(&bp->lock, flags);
	}
    ...
}

The two flags are only synced in macb_set_wol():

	device_set_wakeup_enable(&bp->pdev->dev, bp->wol);

macb_probe() calls device_set_wakeup_capable(&pdev->dev, 1). That exposes
a writable power/wakeup attribute in sysfs. Writing to it changes
should_wakeup but leaves bp->wol alone.

Take the case where power/wakeup is enabled, ethtool WoL is off and the
interface is up. macb_suspend() skips phy_exit() but still goes through
phylink_stop() and macb_reset_hw(). macb_resume() then skips phy_init()
too.

If the SERDES loses its state during suspend, could the PS-GTR lane PLL
and protocol still be unprogrammed when macb_init_hw() and phylink_start()
run? Before this patch the lane was reinitialised on every resume.

Now take the opposite case: ethtool WoL is on and power/wakeup is
disabled. The MAC is still armed and enable_irq_wake() is still called
while phy_exit() runs. This is the "phy_exit() while the MAC is armed"
case from the commit message. pm_runtime_force_suspend() also gates the
MAC clocks here, so this case behaves the same as before the patch.

[ ... ]

> @@ -6631,7 +6631,7 @@ static int __maybe_unused macb_resume(struct device *dev)
>  	unsigned long flags;
>  	unsigned int q;
>  
> -	if (!device_may_wakeup(&bp->netdev->dev))
> +	if (!netif_running(netdev) || !device_may_wakeup(dev))
>  		phy_init(bp->phy);

[Severity: Medium]

How does this guard behave across hibernation? macb_pm_ops uses
SET_SYSTEM_SLEEP_PM_OPS(macb_suspend, macb_resume), so these callbacks
also run for .freeze/.poweroff and .thaw/.restore.

With WoL enabled and the interface up, .freeze now skips phy_exit(). The
hibernation image is then taken with the PHY's init_count at 1 and the
refclk counted as enabled. .restore then skips phy_init().

The hardware is power cycled between image creation and restore. The boot
kernel's quiesce runs ->freeze with the interface down, so it calls
phy_exit(). xpsgtr_phy_exit() then does:

	clk_disable_unprepare(gtr_dev->clk[gtr_phy->refclk]);

After restore, the image kernel never reprograms the lane, and its clock
framework still treats the refclk as enabled. Calling phy_init() would
not help either, because of this check in phy_init():

	if (phy->init_count == 0 && phy->ops->init) {

init_count was restored as 1, so xpsgtr_phy_init() would not run.

Could macb_init_hw() and phylink_start() then bring up SGMII on a lane
that is unconfigured or has no refclk? A later ifdown/ifup only calls
phy_power_on() -> xpsgtr_wait_pll_lock(), which may time out.

Before this patch the old guard was always true. .restore therefore
always ran xpsgtr_phy_init(): refclk enable, xpsgtr_configure_pll(),
xpsgtr_lane_set_protocol() and xpsgtr_phy_init_sgmii().

Whether this actually breaks depends on the board's refclk provider. For
example, the boot kernel's phy_exit() would really stop a gateable si5341
output.

[Severity: Medium]

Does the SERDES stay powered during a WoL suspend on ZynqMP?

Before this patch every resume, WoL resumes included, went through
phy_init() -> xpsgtr_phy_init() and reprogrammed the PLL and lane
protocol. With this change a WoL resume (interface running, wakeup
enabled on the platform device) never touches the PS-GTR lane.

Commits f22bd29ba19a and 6c461e394d11 describe PMU firmware powering off
the whole FPD, SERDES included, "if none of the FPD devices are in use".
The GEM is in the LPD, and zynqmp_gpd_power_off() only requests the
wakeup capability for the GEM's own node:

	may_wakeup = zynqmp_gpd_is_active_wakeup_path(pdd->dev, NULL);

Suppose the FPD still goes down. xpsgtr_runtime_resume() only restores the
saved lane registers and recomputes skip_phy_init, which only affects USB
in xpsgtr_phy_init_required(). It does not restore ICM_CFG or the PLL.

Would macb_init_hw() and phylink_start() then run on an unconfigured
lane? init_count stays at 1, so a later ifdown/ifup only reaches
xpsgtr_phy_power_on():

	return xpsgtr_wait_pll_lock(phy);

Could that hit the same "PLL lock timeout" failure that 6c461e394d11
fixed for the non-wakeup case? The commit message says the change was not
tested on ZynqMP hardware.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/DM5PR20MB2134C50276AD43E743322607D25E2%40DM5PR20MB2134.namprd20.prod.outlook.com
