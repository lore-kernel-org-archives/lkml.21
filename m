Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499753;
	b=t/nBTvUIBQGsMzO8cKOhIlEafofpPY74XfpZHdDUnTutUHye5ztYgyr8oEm0F+C3C4li
	 7prGeQf08hJ58/3nz+B77CIR9bacPpnt2I+64MR7CJNdUsu1ETezwVRM3dgCb2dFsxwiw
	 wMSH3z9mjXBcUNi4upq+D/N3gykF9eGSfWJ8QMCjsnqbFHKzqhnrLv8LVgAquz0LYuudi
	 NcDcyFCXeiFb0KB8ZLQCeNI/GWdfVFwmYe/q60qTagX26Pa1BLK0lxwQNUjYw6o3YXBrh
	 9fWs+qucODban/IZoZfS/4iRj1ejzK80xbEFOQPLC0Kv0272OJnpWewUoHMZ9JzLL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499753;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tP3zDvA6HJPVAAFL3pDhqKbn+6oEJ0cAQWyIpv2O7Cs=;
	b=SRXriqz6RaXqMTGClr+5cWY8LhNmgTkqVzbqpg6DMDwCuPoic7GKNpObjgCLyiLaiUVH
	 /S9y60xzM1CsayUfovn9cMjKW3Q+ezoHoFGXjZufdELXf4n3lkSAgVGfZEGWPoknG6gCL
	 +jfs5/xTavwaXsMn41RQIifuBvgtUw2ifhtgJ94fl/TnM9qn696VgOFqs6njqWb0C/b1a
	 S1yt4H4JccVDRrvaMLcGqiSCwg4BWfu5Zsy/63s1+1VmgJURwYXtctRJJROILIHPPXMzu
	 ShzkMbtz1eywtuE0lathpCCMVhYH636MBvnpa8BgrQmXC4WRYvXccdjGVlh8K+cLSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TxN8Yl/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5E1606A6AA;
	Thu, 17 Dec 2026 09:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxN8Yl/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC93A1F01569;
	Thu, 17 Dec 2026 09:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499753;
	bh=tP3zDvA6HJPVAAFL3pDhqKbn+6oEJ0cAQWyIpv2O7Cs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TxN8Yl/TqIEesIqFeNyzjWGpTVBK4F88syBkJDE/jJSCEIohLmt8y2JZchaACqy3B
	 pN3bPUlittk4S6dzBBgnppsAGdWoQDq1JBi40j578cg6Jtggd8B/guwJdOe+qxmG43
	 wSZDCgk9HiedQdl3ZC7ULqTaJ61y2Ztsk2D9saBKVixgjgdUhY9FBguS3Ua04iAsAo
	 HNxo6N/tbTJoyaOVhiQEUicWH980zNVYB9Sl1+AqwTkbd0hvhsPYN2fObgbeadqVcO
	 AqgSntCFtfhXpOhJqZI2BKQzapTV87Fb4bC9316V4OOINhjT3Q4yTKddjZj3JFcTg+
	 aAhm+n58TnZ3g==
Subject: Re: [net-next v3 5/7] net: z87: add PHY support using phylink
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:12 +0000
Message-ID: <179749975239.3147.10665151071585600484@kernel.org>
In-Reply-To: <20261214152855.68066-6-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-6-dev-josejavier.rodriguez@duagon.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In drivers/net/ethernet/men/z87/men_z87_phy.c the messages and
  comments do not match the code.
- [Low] z87_mdio_read() (drivers/net/ethernet/men/z87/men_z87_phy.c, line
  59) returns the whole 32-bit MIIRX_DATA register as the C22 read…
- [Low] z87_mdio_read() (line 50) and z87_mdio_write() (line 75) in
  drivers/net/ethernet/men/z87/men_z87_phy.c build MIIADR as `(regnum &…
- [Low] z87_mac_link_up() (drivers/net/ethernet/men/z87/men_z87_phy.c,
  lines 112-115) wakes the TX queue whenever __Z87_DOWN is clear.
- [Low] z87_wait_status_busy_change()
  (drivers/net/ethernet/men/z87/men_z87_phy.c, lines 24-27) polls…
- [Low] When a PHY at address N also answers at broadcast address 0,
  mdiobus_register() (called from z87_phy_register_mdio()) creates,…
- [Low] net: z87: missing struct forward declarations in men_z87_phy.h

--

net: z87: add PHY support using phylink

This commit registers an MDIO bus for the Z87 MII management interface
and scans it to find the PHY. If a PHY is also found at a non-zero
address, address 0 is skipped. phylink then handles link management over
MII at 10/100 Mbps.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.c b/drivers/net/ethernet/men/z87/men_z87_phy.c
> new file mode 100644
> index 0000000000000..9e968b70b4c87
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_phy.c
> @@ -0,0 +1,229 @@

[ ... ]

> +/* timeout to wait for reply from MII */
> +#define MII_ACCESS_TIMEOUT	10000
> +
> +#define Z087_PHY_IDLE_POLL_US	10
> +#define Z087_PHY_IDLE_TOUT_US	10000
> +
> +static int z87_wait_status_busy_change(struct net_device *dev)
> +{
> +	u32 miival;
> +	int res;
> +
> +	res = read_poll_timeout_atomic(z87_read32, miival,
> +				       !(miival & OETH_MIISTATUS_BUSY),
> +				       Z087_PHY_IDLE_POLL_US, Z087_PHY_IDLE_TOUT_US,
> +				       false, dev, Z087_REG_MIISTATUS);

[Severity: Low]
Is the atomic variant needed here?

The only callers are the mii_bus read and write callbacks. They run in
process context with bus->mdio_lock, a mutex, held:

drivers/net/phy/mdio_bus.c:__mdiobus_read() {
    ...
	lockdep_assert_held_once(&bus->mdio_lock);
    ...
}

As written, every MDIO access busy-waits in 10 us udelay steps. If the
MII engine gets stuck, each read or write can spin for up to 20 ms (two
waits of 10 ms). phylib's periodic PHY polling repeats that every second.

Could read_poll_timeout() be used instead?

> +	if (res) {
> +		netdev_err(dev, "*** MII Read timeout!\n");

[Severity: Low]
This isn't a bug, but some of the messages and comments don't match the
code.

z87_mdio_write() calls this helper twice, so a write timeout is logged as
"MII Read timeout".

The second wait in z87_mdio_write() runs after the MIICMD write. It waits
for the command just issued, but the comment says:

	/* wait until a previous BUSY disappears */
	res = z87_wait_status_busy_change(dev);

The read path calls the same wait "wait until the PHY finished".

MII_ACCESS_TIMEOUT is commented as "timeout to wait for reply from MII",
but nothing uses it. The timeout actually used is Z087_PHY_IDLE_TOUT_US.

> +		return -ETIMEDOUT;
> +	}
> +
> +	return 0;
> +}
> +
> +static int z87_mdio_read(struct mii_bus *bus, int addr, int regnum)
> +{

[ ... ]

> +	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);

[Severity: Low]
Should regnum be masked with 0x1f here rather than 0xff?

In the OpenCores MII block, the register-address field (RGAD) is 5 bits
wide at [12:8]. ethoc encodes it as:

#define	MIIADDRESS_RGAD(x)	(((x) & 0x1f) << 8)

With an 8-bit mask, bits 5-7 of regnum land in the reserved MIIADR bits
[15:13]. __mdiobus_read() only checks addr against PHY_MAX_ADDR, not
regnum. The SIOCGMIIREG/SIOCSMIIREG path passes the user's reg_num
through unchanged:

z87_phy_ioctl()
  phylink_mii_ioctl()
    phylink_phy_read() / phylink_phy_write()
      mdiobus_read() / mdiobus_write()
        z87_mdio_read() / z87_mdio_write()

So a reg_num of 32 or more sets reserved bits, and the access goes to
whatever register the hardware decodes. z87_mdio_write() uses the same
encoding. These ioctls require CAP_NET_ADMIN.

> +	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_RSTAT);
> +
> +	/* wait until the PHY finished */
> +	res = z87_wait_status_busy_change(dev);
> +	if (res < 0)
> +		goto mdio_read_out;
> +
> +	/* fetch read Value from MIIRX_DATA */
> +	res = z87_read32(dev, Z087_REG_MIIRX_DATA);

[Severity: Low]
Should this value be masked to the 16-bit data field before it goes back
to phylib?

The ethoc driver for the same OpenCores MII block uses:

#define	MIIRX_DATA_VAL(x)	((x) & 0xffff)

If the Z87 core drives non-zero values in bits 31:16, get_phy_c22_id()
would build wrong PHY IDs during the mdiobus_register() scan. The BMCR,
BMSR and LPA values passed to phylib would also be wrong. If bit 31 were
set, a successful read would look like a negative errno.

These bits read as zero in the OpenCores reference design, so this
depends on the Z87 implementation.

> +
> +mdio_read_out:
> +	return res;
> +}

[ ... ]

> +static void z87_mac_link_up(struct phylink_config *config,
> +			    struct phy_device *phy, unsigned int mode,
> +			    phy_interface_t interface, int speed, int duplex,
> +			    bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	spin_lock_bh(&np->tx_lock);
> +	if (!test_bit(__Z87_DOWN, &np->state))
> +		netif_wake_queue(dev);
> +	spin_unlock_bh(&np->tx_lock);
> +}
> +
> +static void z87_mac_link_down(struct phylink_config *config, unsigned int mode,
> +			      phy_interface_t interface)
> +{
> +	struct z87_private *np = z87_config_to_priv(config);
> +
> +	netif_stop_queue(np->dev);
> +}

[Severity: Low]
Can this wake undo a stop that z87_start_xmit() made because the TX ring
was full?

z87_mac_link_up() wakes the queue based only on __Z87_DOWN and does not
check cur_tx/dty_tx. Suppose the ring fills, the link drops, and the link
comes back before the BDs are reclaimed:

phylink_resolve()
  phylink_link_up()
    z87_mac_link_up()
      netif_wake_queue()

z87_start_xmit() then sees the full ring and returns NETDEV_TX_BUSY with
the "tx ring full, stopping queue" warning. Later in the series, that
check stops any BD from being overwritten. The effect is a spurious
requeue and a warning.

z87_mac_link_down() stops the queue without tx_lock. Later in the series,
z87_reclaim_tx() wakes the queue under tx_lock based only on __Z87_DOWN
and ring space. A TX completion can therefore reverse this stop
immediately.

phylink_link_up() calls netif_carrier_on() after mac_link_up, and
phylink_link_down() calls netif_carrier_off() before mac_link_down. Are
these stop and wake calls needed at all?

[ ... ]

> +int z87_phy_register(struct net_device *dev)
> +{

[ ... ]

> +	/*
> +	 * Address 0 may be a broadcast alias of the PHY, which its driver can
> +	 * disable at attach time. Prefer the PHY's own address when present.
> +	 */
> +	if (phydev->mdio.addr == 0) {
> +		struct phy_device *next = phy_find_next(np->phy.mdiobus, phydev);
> +
> +		if (next)
> +			phydev = next;
> +	}

[Severity: Low]
What happens to the address 0 phy_device in this case?

When the PHY at address N also answers at address 0, mdiobus_register()
in z87_phy_register_mdio() creates two phy_device objects for the one
physical PHY. Both are registered and both get a driver bound. This code
only picks which one phylink uses. The address 0 alias stays registered
and is not excluded through bus->phy_mask.

The alias has no attached_dev, so mdio_bus_phy_may_suspend() returns
!phydev->suspended for it. That means it takes part in MDIO bus system
PM:

drivers/net/phy/phy_device.c:mdio_bus_phy_may_suspend() {
    ...
	if (!netdev)
		goto out;
    ...
out:
	return !phydev->suspended;
}

On suspend, phy_suspend() writes BMCR_PDOWN to address 0. On resume,
phy_init_hw() and phy_resume() run against address 0.

While broadcast is still enabled, these operations reach the real PHY
behind phylink's back. After the real PHY's driver disables broadcast,
they go to an absent device. A genphy soft reset that polls BMCR could
then time out on resume.

Should the alias be removed, or address 0 kept out of the scan, once
another PHY is found?

[ ... ]

> diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.h b/drivers/net/ethernet/men/z87/men_z87_phy.h
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_phy.h
> @@ -0,0 +1,17 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#ifndef _MEN_Z87_PHY_
> +#define _MEN_Z87_PHY_
> +
> +int z87_phy_register_mdio(struct net_device *dev);
> +int z87_phy_unregister_mdio(struct net_device *dev);
> +int z87_phy_register(struct net_device *dev);
> +void z87_phy_unregister(struct net_device *dev);
> +int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd);
> +
> +#endif /* _MEN_Z87_PHY_ */

[Severity: Low]
This isn't a bug today, but men_z87_phy.h is not self-contained.

The prototypes for z87_phy_register_mdio(), z87_phy_unregister_mdio(),
z87_phy_register(), z87_phy_unregister() and z87_phy_ioctl() take
struct net_device * and struct ifreq *. The header neither includes
linux/netdevice.h nor forward-declares either struct. It builds now only
because men_z87_phy.c and men_z87_main.c include men_z87_main.h before
it.

Suppose the header is included before those definitions are visible.
Each struct tag that first appears inside a parameter list then has
prototype scope only. The compiler warns that the struct is declared
inside the parameter list. Callers that pass the real struct net_device
or struct ifreq then get incompatible pointer type errors.

Could you add forward declarations for struct net_device and struct
ifreq at the top of the header, or include the headers that define
them?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
