Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188124;
	b=cziJz5ZvcpdKyp8h5EVmWGI5E8L5VoUuc9H7Yannbshsba83IbPuhQrnmkuPUb46LDtK
	 H+8RIbXB42Lm15QEU/4CqNsJ2jLM5LvGLsndXbmKCmT9fsgiaB9HcKj/fj/jtC++r3y9X
	 yE+LsUps5K/dLO2iddU0Y52e2bGvx/jFXHeA5PdSGtYh8khoahKKorwmv7ain9UccZH5c
	 Xh3FWuaZpueoRdOHvKfjAu2eVCAhuQQwZHBnstrEpWho1u4omVEk/q77HAbeGYhwCvovN
	 Jg+3nDoKRiL0iAre+pHG8bpU1AKx6B8UFY1j3TGnEn+2C5EmzbtTgaiyrC68nt7dgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188124;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2L+DzOML/NZ8HpmNYgsZaC0rzIDrUyFyer+LOQwGVfM=;
	b=xMTc4MmKNo62UzvTyqnWof2b2E/MJGGE5TWZEGCExEfPyJgrEFDZKIfI0oWYMrZHxEHy
	 HqTPCH8SrnHvTKHoOPkf0toYr5KKpzBCptYu5BR5CssdyLZMxZAGf7cRcfTxhP/Xg6hjP
	 NeWzXoImOqSTkzFr7KF2oykLzFxrChnPa1EU2grS5JEQUO+XEZ9MtMWPpI0WnYOsSijWU
	 6BdpAl/yy5wDF0y7aey/D3CByzKovbcRJAeImCKtNQBoPVxi1/vyulXvxVEFzQi44zYKk
	 PtnZfqgJEb2rmEXYHjnq1EibIXuOaX5R27yXyUldcG+EBrYfjz4pMFshJ01EULoXURQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDBIb90Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C082E606A692;
	Fri, 25 Dec 2026 08:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDBIb90Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820291F000DA;
	Fri, 25 Dec 2026 08:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188124;
	bh=2L+DzOML/NZ8HpmNYgsZaC0rzIDrUyFyer+LOQwGVfM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bDBIb90Q+6fl+YV/iWWUzsq0WWBEmBxbQQk7SUKKZwWhZJIEckbEVBv9J3ofy560Z
	 zkAzYhBbkWTul9HLGK7TGKpa0n/GBwKu5FHvFZPaIuOBfI0kKZJQDy0CClVqOaoaPd
	 vKdl0MkYEUfIQRXxqEkHFX0IOL4WBSGR8wLjyJneBNknmtGWlewyR+Kf/Us3MQIxsX
	 qCqmEsdP1oMOx6WkE3/8PL9J2NIMGfPGDzk4QQw5CRQaXPaVRbmOt/Zhs93suRydNq
	 6/a9/ca5cTbvYarhZe3UJwxGobz7YJetvT3VJ+s7mGfMbeATlE9ZhQniGSUv4PhKuU
	 CZ5d3oTnL2EBg==
Subject: Re: [PATCH net v8 11/12] net: au1000: stop the MAC before PHY suspend
 during system sleep
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:42:03 +0000
Message-ID: <179818812310.179043.10206427865733259899@kernel.org>
In-Reply-To: <20261222174133.2885567-12-f.fainelli@gmail.com>
References: <20261222174133.2885567-12-f.fainelli@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: au1000: au1000_multicast_list() accesses gated MAC during
  au1000_close()
- [Low] In au1000_probe()
  (drivers/net/ethernet/amd/au1000_eth.c:1387-1388), the patch sets…
- [Low] When the interface is up, au1000_suspend() now drops any error
  from the PHY driver's suspend callback.

--

net: au1000: stop the MAC before PHY suspend during system sleep

This commit adds system sleep callbacks to the au1000 driver so the MAC
is stopped before the PHY is suspended. Every PHY on the MAC's MDIO bus
is marked as mac_managed_pm, and only the attached PHY is suspended and
resumed. The pm_suspended and irq_suspended flags let close and open
interact with the disabled IRQ during the sleep interval.

> diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
> index 7131f606a52c9..6d20cbe1645f8 100644
> --- a/drivers/net/ethernet/amd/au1000_eth.c
> +++ b/drivers/net/ethernet/amd/au1000_eth.c

[ ... ]

> @@ -1012,12 +1014,79 @@ static int au1000_close(struct net_device *dev)

[ ... ]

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

[Severity: Medium]
Can au1000_multicast_list() end up accessing the MAC registers while the
MAC clock is gated here?

When close runs after a failed resume, the MAC has already been reset
and aup->mac_enabled is 0. This branch then calls netif_device_attach(),
which marks the device present again. IFF_UP is still set at that point,
because __dev_close_many() only clears it after ndo_stop() returns:

__dev_close_many() {
	...
	if (ops->ndo_stop)
		ops->ndo_stop(dev);

	netif_rx_mode_cancel_retry(dev);
	netif_set_up(dev, false);
	...
}

With CONFIG_PREEMPT=y another task can run in that window. An IPv6
multicast join gets to the driver without holding rtnl_lock():

ipv6_sock_mc_join()
  __ipv6_dev_mc_inc()
    igmp6_group_added()
      dev_mc_add()
        __dev_set_rx_mode()
          au1000_multicast_list()

__dev_set_rx_mode() checks IFF_UP and netif_device_present(), and both
are true here. au1000_multicast_list() takes aup->lock but does not look
at aup->mac_enabled. It reads aup->mac->control, may write
multi_hash_high and multi_hash_low through au1000_rx_mode(), and writes
control back, all with aup->enable at 0. On Alchemy that risks a bus
error or a hang.

The normal close branch has the same window once au1000_stop() has gated
the MAC, since the device stays present and IFF_UP is still set. That
part is not new in this patch, but the re-attach after a failed resume
adds a second way to get there.

Would it make sense for au1000_multicast_list() to return early under
aup->lock when aup->mac_enabled is 0, similar to the check au1000_stop()
already does before au1000_disable_rx_tx()? That should cover both close
paths, provided the next open programs the RX filter again.

[Severity: Low]
When the interface is up, is an error from the PHY driver's suspend
callback lost here?

In this branch the only thing that powers the PHY down is:

au1000_stop()
  phy_stop()
    _phy_state_machine()          /* PHY_HALTED */
    _phy_state_machine_post_work()
      phy_suspend(phydev);

_phy_state_machine_post_work() returns void, so the return value of
phy_suspend() is dropped. au1000_suspend() then sets pm_suspended and
returns 0. For example, an -ETIMEDOUT from au1000_mdio_write() during
genphy_suspend() would never reach the PM core.

Before this patch, mdio_bus_phy_suspend()->phy_suspend() returned that
error for a running, non-WoL PHY. Setting mac_managed_pm in
au1000_probe() turns that path off:

drivers/net/phy/phy_device.c:mdio_bus_phy_suspend() {
	...
	if (phydev->mac_managed_pm)
		return 0;
	...
}

The down branch just below returns the error from phy_suspend_for_pm().
That means a PHY suspend failure aborts system sleep when the interface
is down. When it is up, the system goes to sleep with the PHY in an
unknown power state.

Should the running branch report the failure as well?

> +	} else {
> +		/* Down or still stopped after a failed resume. */
> +		if (dev->phydev)
> +			ret = phy_suspend_for_pm(dev->phydev);
> +		au1000_reset_mac(dev);
> +		if (ret)
> +			goto out;

[ ... ]

> @@ -1313,6 +1383,10 @@ static int au1000_probe(struct platform_device *pdev)
>  		goto err_mdiobus_reg;
>  	}
>  
> +	/* Unattached PHYs, including aliases, must not access a gated MAC. */
> +	mdiobus_for_each_phy(aup->mii_bus, phydev)
> +		phydev->mac_managed_pm = true;
> +

[Severity: Low]
Does this leave PHYs that the MAC never attaches powered up during
system sleep?

With mac_managed_pm set, mdio_bus_phy_suspend() and
mdio_bus_phy_resume() return 0 right away for every PHY on the bus.
au1000_suspend() and au1000_resume() only handle dev->phydev.

Before this patch, an unattached PHY with a bound driver went through
mdio_bus_phy_may_suspend() and was powered down by phy_suspend(). On
resume it was restored with phy_init_hw()/phy_resume().

The commit message describes the unattached PHYs as aliases:

  Mark all PHYs on the bus as MAC-managed so MDIO bus PM cannot access
  the gated MAC or power down the same PHY through an unattached alias.

Some unattached PHYs can be separate devices, though. With
phy_static_config, au1000_mii_probe() looks up the PHY but returns
without connecting it, so dev->phydev stays NULL:

au1000_mii_probe() {
	if (aup->phy_static_config) {
		...
		if (aup->phy_addr)
			phydev = mdiobus_get_phy(aup->mii_bus, aup->phy_addr);
		else
			netdev_info(dev, "using PHY-less setup\n");
		return 0;
	}
	...
}

With the default lowest-address search, any PHY at a higher address on
MAC0's bus is also left unattached. That includes the second PHY on a
dual-PHY board, because the MAC1 fallback loop breaks right away when
mac_id == 1.

Is it intended that nothing suspends or re-initializes these PHYs any
more?

The "cannot access the gated MAC" reason also seems imprecise.
au1000_mdiobus_read(), au1000_mdiobus_write() and au1000_mdiobus_reset()
all ungate the MAC before each access:

au1000_mdiobus_read() {
	...
	au1000_enable_mac(dev, 0);

	return au1000_mdio_read(dev, phy_addr, regnum);
}

So an MDIO access from bus PM would turn the MAC clock back on and
leave it running. It would not access a gated MAC.

Could the commit message describe this more precisely?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
