Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143306;
	b=WXBUyMy0WDK1alCKZGGV94OG78+cn/+uJq95c+JEabvxDfOk7L/AivuBrjCH3EUPubLn
	 dejg/8acdFr2+wcMu9WIlAn+rEzwfval/ia0zmI0MDUokWHOPreM5+09MktUTHEH8gsUt
	 OEr2Ep0X5oxOdYInOVsqScFrrBRUZEQsJAzuPAOAAH67lMC+sLNt93qnfYkB7PmbhW/GG
	 C86LSvwccVeljtmnLoCH48YKpdBVFA3YjpctOCoibtusoS7RONSIsmjrlUtK/NLtL4xMz
	 wxoPT0X5SsSyLIuXuPJe38ivtTL96HrGnnUMAmlHciKLiaVr8yk94aGTxiznXe1xghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143306;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IOafTA0uZK4HCd/x7IYlmTV6yjFh+DvOTmwuhwO2mhQ=;
	b=k1vv9+GVS/8KzwP85njyZTxpJJzfrmFbahWK0DV8k6OSG6G2VjDX7YlRQ/d79AYzbZc9
	 Nsaepth7DYqa+zQYC7Y3IiodSoUVPrsz04my52fyAzkR4bZ+Mp1Z3e9x44AAaxhiuliV/
	 +hWuuzET+mdZ9kArm/UzYCGl7I1ldCFkmL2c8ozpxS2O0KrZl1Z9RBw7Ms/VvJZ+2k67Y
	 fIiHkqkfFQDP17qjE2FreJkHJUqQx4HHQCEuw4866ML01byNd4HCckaJQROchCNAXTJ/7
	 WPK2fNVzEBHxIe3QLfwoNDshreiP9XLpBUb8Hf9l0suuht4HrgNvct3SahBCbiVtc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSGxd2VS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F2606A31D;
	Sun, 13 Dec 2026 06:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSGxd2VS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFA91F00936;
	Sun, 13 Dec 2026 06:28:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797143306;
	bh=IOafTA0uZK4HCd/x7IYlmTV6yjFh+DvOTmwuhwO2mhQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FSGxd2VSbuVRfzlDUfmwKya6y8TwfVGJZVp1vNbUP2SI91EkV2dN3hknEmenW5UIq
	 dQiLnd00DuX5L5v1fn9t4KSq0Aw9azFz6E/+bvtaXSDs/ZRyzZUgA4Rbn6vSlfVZUF
	 FuBmP8PnZb1KEhmfLHNXhbd3p29bJoquuNZnSjGD6uyWYkHKFeFrj0f9DPoLKO5E75
	 nskSSt12Vipx5t33UvYwu5ugZm67Ijaa25raFNMr4bWUf16aMDKtHpimsyYk7U6rXt
	 LSjbC7giBGwPMEl/7wrNMPrAkWOf8rjNxePkOBFe3JfmYLEAR7QlKX054YUEehDH4i
	 MZZ08na95udYw==
Subject: Re: [PATCH net] net: amd-xgbe: wire up MII ioctl support via phylib
From: netdev-bot+sashiko@kernel.org
To: SarathBabuNaidu.Gaddam@amd.com
Cc: netdev@vger.kernel.org, pabeni@redhat.com, kuba@kernel.org,
 edumazet@kernel.org, davem@davemloft.net, andrew+netdev@lunn.ch,
 linux-kernel@vger.kernel.org, prashanthkumar.k.r@amd.com, Ajit.Kumar@amd.com
Date: Sun, 13 Dec 2026 06:28:25 +0000
Message-ID: <179714330535.3136.12470243961294997295@kernel.org>
In-Reply-To: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
References: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new `.ndo_eth_ioctl = phy_do_ioctl_running` hook
  (drivers/net/ethernet/amd/xgbe/xgbe-drv.c:2056) lets userspace use…
- [Medium] The patch also sends SIOCSMIIREG to phy_mii_ioctl().
- [Low] With SIOCSMIIREG, phy_mii_ioctl() writes
  phydev->autoneg/speed/duplex/advertising without phydev->lock and may…
- [Low] phy_mii_ioctl() passes the user-supplied phy_id (any address
  below PHY_MAX_ADDR) straight to mdiobus_read/mdiobus_write (and the…
- [Low] On SFP ports, the xgbe mii_bus C22 accessors ignore the `addr`
  argument.
- [Low] In CL22 mode, xgbe_set_ext_mii_mode() (xgbe-dev.c) sets Clause-22
  framing in MAC_MDIOCL22R only for the configured port (`reg_val |= (1…

--

net: amd-xgbe: wire up MII ioctl support via phylib

This commit sets ndo_eth_ioctl in xgbe_netdev_ops to
phy_do_ioctl_running(). The standard MII ioctls (SIOCGMIIPHY, SIOCGMIIREG,
SIOCSMIIREG) then go to the external PHY that phy_attach_direct()
attached. Interfaces without a phylib PHY now return -ENODEV instead of
-EOPNOTSUPP.

> diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> index 2d6d00e3689ba..281ab5be2c767 100644
> --- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> +++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> @@ -2053,6 +2053,7 @@ static const struct net_device_ops xgbe_netdev_ops = {
>  	.ndo_fix_features	= xgbe_fix_features,
>  	.ndo_set_features	= xgbe_set_features,
>  	.ndo_features_check	= xgbe_features_check,
> +	.ndo_eth_ioctl		= phy_do_ioctl_running,

[Severity: High]
Is netdev->phydev stable for the duration of this ioctl on SFP ports?

The ioctl path holds only RTNL. phy_do_ioctl() loads dev->phydev twice
and takes no reference:

drivers/net/phy/phy.c:phy_do_ioctl() {
	if (!dev->phydev)
		return -ENODEV;

	return phy_mii_ioctl(dev->phydev, ifr, cmd);
}

On SFP ports, xgbe frees the external phy_device at runtime from the
service workqueue, which does not take RTNL:

xgbe_service()
  pdata->phy_if.phy_status()
    xgbe_phy_link_status()
      xgbe_phy_sfp_detect()
        xgbe_phy_sfp_mod_absent()
          xgbe_phy_free_phy_device()

drivers/net/ethernet/amd/xgbe/xgbe-phy-v2.c:xgbe_phy_free_phy_device() {
	...
	if (phy_data->phydev) {
		phy_detach(phy_data->phydev);
		phy_device_remove(phy_data->phydev);
		phy_device_free(phy_data->phydev);
		phy_data->phydev = NULL;
	}
}

This runs on every poll in three cases:

- the module is absent
- any EEPROM read fails ("Treat any error as if there isn't an SFP
  plugged in")
- the EEPROM contents change

The only lock held there is xgbe_phy_comm_lock. The ioctl path takes that
lock only briefly, inside each mii_bus access.

If phy_detach() clears netdev->phydev between the two loads, can
phy_mii_ioctl() be called with a NULL phydev?

If the free happens after the check, wouldn't phy_mii_ioctl() read
phydev->mdio.bus and phydev->mdio.addr from freed memory?

The SIOCSMIIREG path looks like the widest window:

	mdiobus_write(phydev->mdio.bus, prtad, devad, val);

	if (prtad == phydev->mdio.addr &&
	    devad == MII_BMCR &&
	    val & BMCR_RESET)
		return phy_init_hw(phydev);

	if (change_autoneg)
		return phy_start_aneg(phydev);

Once mdiobus_write() drops the comm lock, the worker can free the phydev.
phy_start_aneg() would then call mutex_lock(&phydev->lock) on freed
memory.

phy_init_hw() also polls for reset completion with many separate
phy_read() calls. Each of those calls drops the comm lock.

The same worker also creates the PHY and publishes it in netdev->phydev,
again without RTNL:

xgbe_phy_config_aneg()
  xgbe_phy_an_config()
    xgbe_phy_find_phy_device()
      phy_attach_direct()

The commit message says:

  No new driver state is needed.

As far as I can tell, phy_do_ioctl_running() is only safe when RTNL
serializes phydev attach and detach, for example when they happen only in
ndo_open and ndo_stop. Does xgbe's SFP hot-plug handling meet that
condition?

[Severity: Medium]
This also sends SIOCSMIIREG to phy_mii_ioctl(), whose kernel-doc says:

 * Note that this function is currently incompatible with the
 * PHYCONTROL layer.  It changes registers without regard to
 * current state.  Use at own risk.

Some SIOCSMIIREG writes go to MII_BMCR, MII_ADVERTISE or MII_CTRL1000 at
the PHY's own address. For those, phy_mii_ioctl() updates
phydev->autoneg, speed, duplex and advertising. It then calls
phy_start_aneg(), or phy_init_hw() when BMCR_RESET is set.

amd-xgbe keeps its real settings in pdata->phy. xgbe_phy_an_config()
copies them into phydev and never reads phydev back:

	phy_data->phydev->autoneg = pdata->phy.autoneg;
	linkmode_and(phy_data->phydev->advertising,
		     phy_data->phydev->supported,
		     lks->link_modes.advertising);

How do the two stay consistent after a user write? For example, a
forced-speed BMCR write sets phydev->autoneg to AUTONEG_DISABLE.
pdata->phy.autoneg stays AUTONEG_ENABLE.

xgbe_phy_link_status() would then keep reporting link down even though
the PHY has link:

		if ((pdata->phy.autoneg == AUTONEG_ENABLE) &&
		    !phy_aneg_done(phy_data->phydev))
			return 0;

ethtool would keep showing the old settings. The next
xgbe_phy_config_aneg() would silently revert the change. That can come
from xgbe_check_link_timeout(), an_restart or ethtool.

A BMCR_RESET write runs phy_init_hw(). That does not re-apply the SFP PHY
quirks, which xgbe_phy_external_phy_quirks() applies only once, from
xgbe_phy_find_phy_device(). Could the SGMII-to-copper programming on
those modules be lost?

The commit message advertises SIOCSMIIREG, but only reads (mii-tool -v)
were tested. Would it make sense to limit this to SIOCGMIIPHY and
SIOCGMIIREG, or to document these caveats?

[Severity: Low]
Is there a lock shared between this ioctl and the xgbe service worker
for these phydev fields?

phy_mii_ioctl() writes phydev->autoneg, speed, duplex and advertising
without phydev->lock. phy_init_hw() does not take that lock either.

Meanwhile, the service worker reaches xgbe_phy_link_status(), which calls
phy_read_status() and phy_aneg_done() without phydev->lock:

		ret = phy_read_status(phy_data->phydev);

xgbe_phy_an_config() writes the same fields holding only pdata->an_mutex,
and the ioctl never takes that lock.

Could a forced speed or duplex from the ioctl race with
genphy_read_status() updating the same fields?

Could a PHY soft reset from the ioctl interleave with the worker's status
reads and give bogus transient link results?

[Severity: Low]
phy_mii_ioctl() passes the user-supplied phy_id straight to
mdiobus_read() and mdiobus_write(), and to the C45 variants. It does not
restrict the address to phydev->mdio.addr.

On MDIO-connected ports, xgbe_phy_mii_write_c22() forwards that address
unchanged:

	else if (phy_data->conn_type & XGBE_CONN_TYPE_MDIO)
		ret = xgbe_phy_mdio_mii_write_c22(pdata, addr, reg, val);

The comment in xgbe_phy_get_comm_ownership() says the bus is shared:

	/* The I2C and MDIO/GPIO bus is multiplexed between multiple devices,

dev_ioctl() requires only ns_capable(net->user_ns, CAP_NET_ADMIN) for
these ioctls.

Can an admin in a netns that owns one xgbe port now read and write PHYs
of sibling ports on the same bus, including ports in another netns? One
example would be setting BMCR_PDOWN on another port's PHY.

Any driver on a shared MDIO bus gets this behavior from phy_mii_ioctl(),
but this patch is what exposes it on xgbe.

[Severity: Low]
On SFP ports, the C22 mii_bus accessors ignore the addr argument.
xgbe_phy_i2c_mii_read() and xgbe_phy_i2c_mii_write() always target the
fixed SFP PHY address:

	ret = xgbe_phy_i2c_write(pdata, XGBE_SFP_PHY_ADDRESS,
				 mii_data, sizeof(mii_data));

All 32 MDIO addresses therefore alias the same physical PHY.

phy_mii_ioctl() only updates the phydev state and runs the phy_init_hw()
or phy_start_aneg() follow-ups when this matches:

		if (prtad == phydev->mdio.addr) {

Would a SIOCSMIIREG with any other phy_id still reset or reconfigure the
real SFP PHY and skip all of that bookkeeping?

Tools that scan addresses would also see the same PHY at every address.

[Severity: Low]
In CL22 mode, xgbe_set_ext_mii_mode() enables Clause-22 framing only for
the configured port:

	case XGBE_MDIO_MODE_CL22:
		if (port > XGMAC_MAX_C22_PORT)
			return -EINVAL;
		reg_val |= (1 << port);

xgbe_phy_mdio_mii_read_c22() checks only the global mode before using the
user-supplied addr:

	if (phy_data->phydev_mode != XGBE_MDIO_MODE_CL22)
		return -EOPNOTSUPP;

	return pdata->hw_if.read_ext_mii_regs_c22(pdata, addr, reg);

xgbe_create_mdio_sca_c22() then builds the SCA with only RA and PA set.

Suppose the controller uses Clause-45 framing for ports whose
MAC_MDIOCL22R bit is clear. Would a C22 SIOCGMIIREG or SIOCSMIIREG to
another phy_id then go out as a C45 frame to MMD 0?

If so, a read would return data from a different register space and
report it as a successful C22 read. A write could land in the C45
register space of whatever device sits at that address.

The code does not confirm how the hardware frames these transactions, so
this one may not happen in practice.

>  	.ndo_hwtstamp_get	= xgbe_get_hwtstamp_settings,
>  	.ndo_hwtstamp_set	= xgbe_set_hwtstamp_settings,
>  };

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209054927.969649-1-SarathBabuNaidu.Gaddam%40amd.com
