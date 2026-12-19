Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722982;
	b=5Umbxn56xXjc/iMD+PpLiaTayOiVtQjZDb95b5faQAQmFZpucGaPNx2xWsJyjV+ZaLqG
	 NC9PTuxCH3X2R3NSJt2OuQvJXWSlWle+bsN9SNzqdbVME2SQQtfBMCTPpRDJrXbggMfZR
	 Db1hQ8V3pcoRrjAsYzY84/CI3V9/i2lY4RfbVaz14EOP2V9ia30bta83ih/GOu0HSor7G
	 oJtvhksI9rLOpLh6STphAn0shFFPXn/u7WpahH66OPiVwUlh07JmPcwGmBAU6tuzVY6Y6
	 2KHuazeyjHZ/8cm9sJHuIOLKCj3+HNh3U7PNUsDBsWs9IHpAr3qjb8O8/3El9sHuBgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722982;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pb8ZUF3hBpzrU44LqepqDyqryLShRcoohAJT92TOSzw=;
	b=CHvKVk4nexcioA+jcmBRTmMy/zbASWp0NTi3PGjI3xNaLNWm6hzmwKh9bRAVdYtHeJNF
	 9WI55zafDGg4cGhnsL+ZdaVWEFEizLPcHiQMnZIdWrDozNzs2Lfexvv6IlVtQfYuMiSoD
	 LQkRs7r/22MGMxKM4GjNan7dmDjbH5Pio6n3EZAhEBH1JEh2xEbZA3JEuGsMtIk8F9kWX
	 EF5R95yhFRxB6Qr5wjIy2XOqLt/z86wbEMFxe9ETLoWceI09SHbMvByrkTaA2AuxrT5yf
	 +RKmPfBXxoCXYmKtb6rRztVfjEUMbUt86plQeOiWEC/DQm7Yh4O0PsuSAR2FSUAbg/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaQU5orc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A7606A32F;
	Sat, 19 Dec 2026 23:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaQU5orc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A2C1F000D9;
	Sat, 19 Dec 2026 23:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722982;
	bh=pb8ZUF3hBpzrU44LqepqDyqryLShRcoohAJT92TOSzw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jaQU5orcqJXUMKAKyWlnNLpQC5me5Dll93x6z65lx6Zyh8NWF3j6e7cKTwznCGKnj
	 m+syjc8VquB3oFuLgZY9TR7RO7ru4EpPQ4J+B59J+jhlqXBCHnZKtg7S1DvNrMgXKk
	 IhV9so8tXdL9MxM0/V66TS3cG4Kxp2Vc5sZqvtY7JHkrH5ps6ziCjk83dvzdmAmC0D
	 FlB5gOPvxJZM8pQgjssucwdgUDr91hlexR74IL8vLoJPZPux1EKqHs4+aJS+i7mU8i
	 FT74vB9GVS6Ue36S1hlx7UsyBhPsdw6gfFe/7d1/Xwl45CDymxcwCshLXckoJkDjZQ
	 R9IUacIGeh1+Q==
Subject: Re: [PATCH net-next v11 1/3] net: ti: icssg-prueth: Migrate from
 phylib to phylink
From: netdev-bot+sashiko@kernel.org
To: m-malladi@ti.com
Cc: icheng@nvidia.com, marco.crivellari@suse.com, kees+treewide@kernel.org,
 laixiangwu@cmss.chinamobile.com, arnd@arndb.de, horms@kernel.org, afd@ti.com,
 parvathi@couthit.com, haokexin@gmail.com, linux@armlinux.org.uk,
 vladimir.oltean@nxp.com, rogerq@kernel.org, danishanwar@ti.com,
 pabeni@redhat.com, kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, srk@ti.com,
 vigneshr@ti.com
Date: Sat, 19 Dec 2026 23:29:40 +0000
Message-ID: <179772298028.3147.3254100104517531650@kernel.org>
In-Reply-To: <20261216160344.166468-2-m-malladi@ti.com>
References: <20261216160344.166468-2-m-malladi@ti.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 6 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] After a firmware restart, the negotiated link configuration is
  lost.
- [High] net: ti: icssg: PHY detach/attach in suspend/resume corrupts PM
  core lists
- [High] net: ti: icssg: register_netdev() called before
  emac_phylink_init()
- [Medium] emac_phylink_init() sets config->mac_capabilities =
  MAC_SYM_PAUSE | MAC_ASYM_PAUSE | ... (icssg_prueth.c:415).
- [Medium] The conversion only covers link management.
- [Medium] prueth_suspend() and prueth_resume()
  (icssg_common.c:1828-1876), used through prueth_dev_pm_ops by the SR2…
- [Medium] The patch removes the phydev->lock that serialized the
  restart-path link reconfiguration against the link callback, and adds…
- [Medium] The patch removes the phy_remove_link_mode() and
  phy_set_max_speed(SPEED_100) pruning of phydev->supported.
- [Medium] net: ti: icssg: phylink_resolve() still holds phy->lock in
  emac_mac_link_up()
- [Low] prueth_netdev_init() still calls
  of_phy_register_fixed_link(eth_node) and sets emac->phy_node =…
- [Low] The commit message describes code that is not in the tree it
  applies to.

--

net: ti: icssg-prueth: Migrate from phylib to phylink

This patch moves the ICSSG PRU Ethernet driver from phylib to phylink.
emac_adjust_link() and emac_phy_connect() are replaced with the phylink
mac_link_up/mac_link_down/mac_config ops and emac_phylink_init(). PHY
attach moves from probe to ndo_open. On firmware restart,
prueth_emac_common_start() now re-applies the stored speed and duplex
directly instead of calling adjust_link under phydev->lock.

> The phylib adjust_link callback is invoked under phydev->lock. FPE adds
> a synchronous firmware-driven verify handshake (up to 384 ms) on link-up,
> which would block pyddev->lock for that duration. This also forced
> pyddev->lock to be taken in ndo_setup_tc and emac_set_mm to preserve lock
> ordering, introducing a NULL-pointer hazard at teardown and an ordering
> violation in the firmware restart path.

[Severity: Low]
Does this match the tree the patch applies to? In the baseline, only
prueth_emac_common_start() takes phydev->lock. ndo_setup_tc does not take
it, and emac_set_mm does not exist yet. The NULL-pointer hazard and the
ordering violation seem to describe an earlier, unmerged revision.

Also, "pyddev->lock" appears to be a typo for phydev->lock.

> prueth_emac_common_start() replaces the WRITE_ONCE+adjust_link trick
> with direct speed/RGMII reconfiguration using values stored by the
> previous mac_link_up().

The baseline uses a plain "emac->link = 0;", not WRITE_ONCE().

The next patch in the series ("Add Frame Preemption MAC Merge support")
still describes a "phydev->lock -> fpe_lock ordering established by
emac_adjust_link()". This patch removes emac_adjust_link().

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> index 9bb67e185a3ea..3786eb8c9e417 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c

[ ... ]

> @@ -279,17 +281,22 @@ static int prueth_emac_common_start(struct prueth *prueth)
>  		if (ret)
>  			goto disable_class;
>  
> -		/* Reset link state to force reconfiguration in
> -		 * emac_adjust_link(). Without this, if the link was already up
> -		 * before restart, emac_adjust_link() won't detect any state
> -		 * change and will skip critical configuration like writing
> -		 * speed to firmware.
> +		/* icssg_config() resets PORT_LINK_SPEED_OFFSET and sets
> +		 * emac->speed to SPEED_1000 by default. If the link was
> +		 * already up before restart, re-apply the actual negotiated
> +		 * speed and RGMII config so the rebooted firmware starts with
> +		 * correct settings. mac_link_up() will have stored the
> +		 * negotiated values in emac->speed / emac->duplex.
>  		 */
> -		emac->link = 0;
> -
> -		mutex_lock(&emac->ndev->phydev->lock);
> -		emac_adjust_link(emac->ndev);
> -		mutex_unlock(&emac->ndev->phydev->lock);
> +		if (READ_ONCE(emac->link)) {
> +			if (emac->duplex == DUPLEX_HALF)
> +				icssg_config_half_duplex(emac);
> +			icssg_update_rgmii_cfg(prueth->miig_rt, emac);
> +			spin_lock_irqsave(&emac->lock, flags);
> +			icssg_config_ipg(emac);
> +			spin_unlock_irqrestore(&emac->lock, flags);
> +			icssg_config_set_speed(emac);
> +		}

[Severity: High]
Does this block apply the negotiated values, or the defaults? icssg_config()
runs just before it and overwrites them unconditionally:

drivers/net/ethernet/ti/icssg/icssg_config.c:icssg_config() {
    ...
	emac->speed = SPEED_1000;
	emac->duplex = DUPLEX_FULL;
	if (!phy_interface_mode_is_rgmii(emac->phy_if)) {
		emac->speed = SPEED_100;
		emac->duplex = DUPLEX_FULL;
	}
    ...
}

So when this block runs, emac->speed and emac->duplex no longer hold the
values mac_link_up() stored. The comment above it looks inaccurate.

The old code worked because emac_adjust_link() re-read phydev->speed and
phydev->duplex. phylink sees no link change across prueth_emac_restart(),
so it does not call mac_link_up() again:

icssg_change_mode()->prueth_emac_restart()
    prueth_emac_common_stop()
    prueth_emac_common_start()
        icssg_config()                  /* speed = 1000, duplex = full */
        if (READ_ONCE(emac->link)) ...  /* programs 1G/FD */
    icssg_set_port_state(emac0, ICSSG_EMAC_PORT_FORWARD);

Take an RGMII port linked at 100M, 10M or half duplex. After this path,
RGMII_CFG GIG_EN would be set (and INBAND_EN cleared at 10M), the IPG would
have the 1G value, and PORT_LINK_SPEED would say 1G/FD. The port is then
forced to FORWARD. Adding both ports to a bridge or enabling HSR offload is
enough to trigger this.

A later patch in the series adds a comment in prueth_emac_restart() saying
that common_start "calls mac_link_up()". That does not appear to be true
either, and the problem is still present at the end of the series.

[Severity: Medium]
Now that phydev->lock is gone, what serializes this block against the
phylink resolve worker? prueth_emac_restart() runs under RTNL, but it does
not stop either port's phylink. emac_mac_link_up() and emac_mac_link_down()
run from the phylink resolve work under pl->state_mutex and phy->lock.
Neither RTNL nor any driver lock is held there.

Suppose a link-down is resolved between prueth_emac_common_stop() and
prueth_emac_common_start(). emac_mac_link_down() would send
ICSSG_EMAC_PORT_DISABLE to halted firmware, which times out. Then
prueth_emac_restart() forces FORWARD on a link that is down.

A concurrent emac_mac_link_up() has two problems:

- icssg_config()'s memset_io() can wipe its PORT_LINK_SPEED write.
- Its emac->speed store races with the plain store in icssg_config().

emac->speed and emac->duplex are plain stores. Nothing orders them against
the WRITE_ONCE(emac->link, ...) or this READ_ONCE().

Later patches in the series add more unserialized re-apply work
(icssg_qos_link_state_update()) to this path.

[ ... ]

> @@ -336,71 +343,105 @@ static int prueth_emac_common_stop(struct prueth *prueth)

[ ... ]

> +static int emac_phylink_init(struct prueth_emac *emac)
> +{
> +	struct device_node *np = emac->ndev->dev.of_node;
> +	struct prueth *prueth = emac->prueth;
> +	struct phylink_config *config;
> +	struct phylink *phylink;
> +
> +	config = &emac->phylink_config;
> +	config->dev = &emac->ndev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_managed_pm = true;
> +	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
> +				   MAC_10FD | MAC_100FD | MAC_1000FD;

[Severity: Medium]
Should MAC_SYM_PAUSE and MAC_ASYM_PAUSE be set here? The removed
emac_phy_connect() stripped Pause and Asym_Pause under the "remove
unsupported modes" comment. emac_phy_connect() in icssg_prueth_sr1.c, for
the same hardware, still does.

emac_mac_link_up() ignores tx_pause and rx_pause, and nothing in the driver
or the firmware interface configures flow control. phylink_bringup_phy()
will now keep Pause and Asym_Pause in the PHY advertisement. Link partners
could then negotiate pause that this MAC never honours or sends, and
ethtool would report flow control as negotiated.

[ ... ]

> +	phylink = phylink_create(config, of_fwnode_handle(np),
> +				 emac->phy_if, &emac_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);

[Severity: Low]
For fixed-link ports, prueth_netdev_init() still calls
of_phy_register_fixed_link(eth_node), and prueth_netdev_exit() still calls
of_phy_deregister_fixed_link(). phylink parses fixed-link from the same
fwnode itself. phylink_fwnode_phy_connect() also returns early in that
case:

	if (!phylink_expects_phy(pl))
		return 0;

Does anything still attach the registered fixed PHY device? It looks like
leftover phylib state that could be removed.

[ ... ]

> @@ -417,37 +458,6 @@ static enum hrtimer_restart emac_rx_timer_callback(struct hrtimer *timer)

[ ... ]

> -	if (!emac->half_duplex) {
> -		dev_dbg(prueth->dev, "half duplex mode is not supported\n");
> -		phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_10baseT_Half_BIT);
> -		phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_100baseT_Half_BIT);
> -	}
> -
> -	/* remove unsupported modes */
> -	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_1000baseT_Half_BIT);
> -	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_Pause_BIT);
> -	phy_remove_link_mode(ndev->phydev, ETHTOOL_LINK_MODE_Asym_Pause_BIT);
> -
> -	if (emac->phy_if == PHY_INTERFACE_MODE_MII)
> -		phy_set_max_speed(ndev->phydev, SPEED_100);

[Severity: Medium]
Without this pruning of phydev->supported, what stops ethtool from
selecting an unsupported mode? phylink_bringup_phy() only restricts
phy->advertising:

	linkmode_copy(phy->advertising, config.advertising);

emac_set_link_ksettings() in icssg_ethtool.c still calls phylib directly:

	return phy_ethtool_set_link_ksettings(ndev, ecmd);

That only masks the request against phydev->supported.

Could "ethtool -s ethX advertise ..." then make a gigabit-capable PHY on an
MII port negotiate 1000BASE-T? Could it enable half duplex on a port
without ti,half-duplex-capable?

In those cases emac_mac_link_up() would either set RGMII_CFG GIG_EN and a
1G firmware speed on an MII interface, or set FW_LINK_SPEED_HD while
icssg_config_half_duplex() returns early because !emac->half_duplex.
get_link_ksettings would also list these modes as supported.

[ ... ]

> @@ -1095,8 +1105,13 @@ static int emac_ndo_open(struct net_device *ndev)
>  	if (ret)
>  		goto destroy_rxq;
>  
> -	/* start PHY */
> -	phy_start(ndev->phydev);
> +	ret = phylink_of_phy_connect(emac->phylink, emac->ndev->dev.of_node, 0);
> +	if (ret) {
> +		netdev_err(ndev, "failed to connect PHY: %d\n", ret);
> +		goto destroy_txq;
> +	}
> +
> +	phylink_start(emac->phylink);

[Severity: High]
register_netdev() makes the netdev visible to userspace while
emac->phylink is still NULL. emac_phylink_init() only runs
afterwards.

If udev or a network manager opens the interface in that window,
emac_ndo_open() passes a NULL emac->phylink to
phylink_of_phy_connect(). phylink_fwnode_phy_connect() then
dereferences it straight away in phylink_expects_phy(). The same
window exists for PRUETH_MAC1.

emac_ndo_stop() also calls phylink_stop() and
phylink_disconnect_phy() unconditionally. The old code checked
ndev->phydev first. Meanwhile the netdev_unregister path checks
emac->phylink before phylink_destroy(). That check implies a
registered netdev can exist without a phylink, which ndo_open and
ndo_stop do not handle.

The old code had the same ordering. However, phylink_create() does
not touch the PHY, and emac_phylink_init() only uses fields that
prueth_netdev_init() already set up, including ndev->dev.of_node
and emac->phy_if. Could emac_phylink_init() be called before
register_netdev() for each port?

If so, the error handling would need adjusting. A port whose
register_netdev() fails would need its phylink destroyed, and
netdev_exit does not do that today.

[Severity: High]
PHY attach and detach now happen in ndo_open and ndo_stop.
prueth_suspend() and prueth_resume() in icssg_common.c call
ndo_stop() and ndo_open() directly, rather than phylink_suspend()
and phylink_resume(). So every system sleep cycle now disconnects
and reconnects the PHY.

On AM65x/AM64x the MDIO controller is a separate device from
prueth->dev. In that case phy_attach_direct() adds a stateless
DL_FLAG_PM_RUNTIME device link from prueth->dev to
phydev->mdio.dev, and phy_detach_internal() deletes it again. That
seems to cause two problems.

On suspend, phylink_disconnect_phy() drops the link. The PM core
then no longer orders prueth->dev after the PHY and its MDIO
controller, so prueth_resume() could run before the MDIO bus has
resumed.

On resume, prueth_resume() runs from device_resume() inside
dpm_resume(). By then prueth->dev has already been moved to
dpm_prepared_list. The path is:

prueth_resume()
    emac_ndo_open()
        phylink_of_phy_connect()
            phy_attach_direct()
                device_link_add()
                    device_reorder_to_tail()
                        device_pm_move_last()

This moves prueth->dev and all its children onto dpm_list. As a
result:

- dpm_complete() never calls device_complete() for prueth->dev.
  power.is_prepared stays set, and the runtime PM reference taken in
  device_prepare() leaks.
- Children still on dpm_suspended_list, such as the net_devices,
  skip both device_resume() and device_complete().

Was keeping the PHY attached for the netdev's whole lifetime
considered, as the old code did from probe to remove? Or should
suspend and resume use phylink_suspend() and phylink_resume()
instead of going through ndo_stop and ndo_open?

[Severity: Medium]
The PHY is now attached only between ndo_open and ndo_stop, and never for
fixed-link. What happens to the ethtool and ioctl paths that still use
ndev->phydev? In icssg_ethtool.c:

emac_get_link_ksettings()
	return phy_ethtool_get_link_ksettings(ndev, ecmd);

emac_nway_reset()
	return phy_ethtool_nway_reset(ndev);

emac_get_eee() / emac_set_eee()
	if (!ndev->phydev)
		return -EOPNOTSUPP;

emac_netdev_ops also still has:

	.ndo_eth_ioctl = phy_do_ioctl,

Before this patch, of_phy_connect() at probe kept a phydev attached for the
netdev's whole lifetime, including the fixed PHY on fixed-link ports. Will
"ethtool ethX", EEE get/set, nway_reset and MII ioctls now fail whenever
the interface is down, and always fail on fixed-link ports?

While the interface is up, set_link_ksettings also bypasses phylink's
link_config. Were phylink_ethtool_ksettings_get()/set(),
phylink_ethtool_nway_reset(), phylink_ethtool_get_eee()/set_eee() and
phylink_mii_ioctl() meant to replace these?

The commit message also doesn't say that PHY connect failures now show up
at ifup instead of probe, or that phy_attached_info() is dropped.

[ ... ]

> @@ -1139,9 +1156,8 @@ static int emac_ndo_stop(struct net_device *ndev)
>  	/* inform the upper layers. */
>  	netif_tx_stop_all_queues(ndev);
>  
> -	/* block packets from wire */
> -	if (ndev->phydev)
> -		phy_stop(ndev->phydev);
> +	phylink_stop(emac->phylink);
> +	phylink_disconnect_phy(emac->phylink);

[Severity: Medium]
prueth_suspend() and prueth_resume() in icssg_common.c call ndo_stop() and
ndo_open() directly, without holding RTNL:

prueth_suspend()
	ret = ndev->netdev_ops->ndo_stop(ndev);

prueth_resume()
	ret = ndev->netdev_ops->ndo_open(ndev);

phylink_start(), phylink_stop() and phylink_disconnect_phy() all begin with
ASSERT_RTNL(). Won't suspend or resume with a running interface now trip
that assertion, with the phylink state changes left unserialized?

The old phy_start() and phy_stop() had no such requirement. am65-cpsw takes
rtnl_lock() around the equivalent suspend/resume sequence.

[ ... ]

> @@ -336,71 +343,105 @@ static int prueth_emac_common_stop(struct prueth *prueth)
>  	return 0;
>  }
>  
> -/* called back by PHY layer if there is change in link state of hw port*/
> -static void emac_adjust_link(struct net_device *ndev)
> +static void emac_mac_config(struct phylink_config *config, unsigned int mode,
> +			    const struct phylink_link_state *state)
>  {
> -	struct prueth_emac *emac = netdev_priv(ndev);
> -	struct phy_device *phydev = ndev->phydev;
> -	struct prueth *prueth = emac->prueth;
> -	bool new_state = false;
> -	unsigned long flags;
> +	/* nothing needed for RGMII/MII interface mode changes */
> +}
>  
> -	if (phydev->link) {
> -		/* check the mode of operation - full/half duplex */
> -		if (phydev->duplex != emac->duplex) {
> -			new_state = true;
> -			emac->duplex = phydev->duplex;
> -		}
> -		if (phydev->speed != emac->speed) {
> -			new_state = true;
> -			emac->speed = phydev->speed;
> -		}
> -		if (!emac->link) {
> -			new_state = true;
> -			emac->link = 1;
> -		}
> -	} else if (emac->link) {
> -		new_state = true;
> -		emac->link = 0;
> +static void emac_mac_link_down(struct phylink_config *config, unsigned int mode,
> +			       phy_interface_t interface)
> +{
> +	struct prueth_emac *emac = container_of(config, struct prueth_emac,
> +						phylink_config);
>  
> -		/* f/w should support 100 & 1000 */
> -		emac->speed = SPEED_1000;
> +	WRITE_ONCE(emac->link, 0);
> +	/* f/w should support 100 & 1000 */
> +	emac->speed = SPEED_1000;
> +	/* half duplex may not be supported by f/w */
> +	emac->duplex = DUPLEX_FULL;
>  
> -		/* half duplex may not be supported by f/w */
> -		emac->duplex = DUPLEX_FULL;
> -	}
> +	icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
>  
> -	if (new_state) {
> -		phy_print_status(phydev);
> +	netif_tx_stop_all_queues(emac->ndev);
> +	prueth_cleanup_tx_ts(emac);
> +}
>  
> -		/* update RGMII and MII configuration based on PHY negotiated
> -		 * values
> -		 */
> -		if (emac->link) {
> -			if (emac->duplex == DUPLEX_HALF)
> -				icssg_config_half_duplex(emac);
> -			/* Set the RGMII cfg for gig en and full duplex */
> -			icssg_update_rgmii_cfg(prueth->miig_rt, emac);
> +static void emac_mac_link_up(struct phylink_config *config,
> +			     struct phy_device *phy, unsigned int mode,
> +			     phy_interface_t interface, int speed, int duplex,
> +			     bool tx_pause, bool rx_pause)
> +{
> +	struct prueth_emac *emac = container_of(config, struct prueth_emac,
> +						phylink_config);
> +	struct prueth *prueth = emac->prueth;
> +	unsigned long flags;
>  
> -			/* update the Tx IPG based on 100M/1G speed */
> -			spin_lock_irqsave(&emac->lock, flags);
> -			icssg_config_ipg(emac);
> -			spin_unlock_irqrestore(&emac->lock, flags);
> -			icssg_config_set_speed(emac);
> -			icssg_set_port_state(emac, ICSSG_EMAC_PORT_FORWARD);
> +	emac->speed = speed;
> +	emac->duplex = duplex;
> +	WRITE_ONCE(emac->link, 1);
> +
> +	if (emac->duplex == DUPLEX_HALF)
> +		icssg_config_half_duplex(emac);
> +	/* Set the RGMII cfg for gig en and full duplex */
> +	icssg_update_rgmii_cfg(prueth->miig_rt, emac);
> +	/* update the Tx IPG based on 100M/1G speed */
> +	spin_lock_irqsave(&emac->lock, flags);
> +	icssg_config_ipg(emac);
> +	spin_unlock_irqrestore(&emac->lock, flags);
> +	icssg_config_set_speed(emac);
> +	icssg_set_port_state(emac, ICSSG_EMAC_PORT_FORWARD);
> +
> +	netif_tx_wake_all_queues(emac->ndev);
> +}
>  
> -		} else {
> -			icssg_set_port_state(emac, ICSSG_EMAC_PORT_DISABLE);
> -		}
> -	}
> +static const struct phylink_mac_ops emac_phylink_mac_ops = {
> +	.mac_config	= emac_mac_config,
> +	.mac_link_down	= emac_mac_link_down,
> +	.mac_link_up	= emac_mac_link_up,
> +};
>  
> -	if (emac->link) {
> -		/* reactivate the transmit queue */
> -		netif_tx_wake_all_queues(ndev);
> -	} else {
> -		netif_tx_stop_all_queues(ndev);
> -		prueth_cleanup_tx_ts(emac);
> +static int emac_phylink_init(struct prueth_emac *emac)
> +{
> +	struct device_node *np = emac->ndev->dev.of_node;
> +	struct prueth *prueth = emac->prueth;
> +	struct phylink_config *config;
> +	struct phylink *phylink;
> +
> +	config = &emac->phylink_config;
> +	config->dev = &emac->ndev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_managed_pm = true;
> +	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
> +				   MAC_10FD | MAC_100FD | MAC_1000FD;
> +	if (emac->half_duplex)
> +		config->mac_capabilities |= MAC_10HD | MAC_100HD;
> +
> +	switch (emac->phy_if) {
> +	case PHY_INTERFACE_MODE_MII:
> +		__set_bit(PHY_INTERFACE_MODE_MII,
> +			  config->supported_interfaces);
> +		config->mac_capabilities &= ~(MAC_1000FD | MAC_1000HD);
> +		break;
> +	case PHY_INTERFACE_MODE_RGMII:
> +	case PHY_INTERFACE_MODE_RGMII_ID:
> +	case PHY_INTERFACE_MODE_RGMII_RXID:
> +	case PHY_INTERFACE_MODE_RGMII_TXID:
> +		phy_interface_set_rgmii(config->supported_interfaces);
> +		break;
> +	default:
> +		dev_err(prueth->dev, "unsupported phy-mode %s\n",
> +			phy_modes(emac->phy_if));
> +		return -EOPNOTSUPP;
>  	}
> +
> +	phylink = phylink_create(config, of_fwnode_handle(np),
> +				 emac->phy_if, &emac_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	emac->phylink = phylink;
> +	return 0;
>  }
>  
>  static enum hrtimer_restart emac_rx_timer_callback(struct hrtimer *timer)

[Severity: Medium]
The commit message says mac_link_up() runs under
phylink->state_mutex and not under phydev->lock. Is that accurate?

phylink_resolve() takes three locks in order: pl->phydev_mutex, then
phy->lock whenever a PHY is attached, then pl->state_mutex. It holds
all three across phylink_link_up() and phylink_link_down():

phylink_resolve()
    mutex_lock(&pl->phydev_mutex);
    phy = pl->phydev;
    if (phy)
        mutex_lock(&phy->lock);
    mutex_lock(&pl->state_mutex);
    ...
    phylink_link_up()
        pl->mac_ops->mac_link_up()    /* emac_mac_link_up() */
    ...
    mutex_unlock(&pl->state_mutex);
    if (phy)
        mutex_unlock(&phy->lock);
    mutex_unlock(&pl->phydev_mutex);

So emac_mac_link_up() and emac_mac_link_down() still run with
phydev->lock held, just as emac_adjust_link() did.

The next patch hooks icssg_qos_link_state_update() into
emac_mac_link_up(). After that, the verify handshake of up to 384 ms
still holds phy->lock for its full duration. It also holds
pl->phydev_mutex and pl->state_mutex. phy_state_machine(), PHY
ethtool queries and phylink_disconnect_phy() would all block behind
it.

This is the stated reason for the whole migration, so could the
rationale be revisited? If the goal is to keep the handshake off
phydev->lock, does the handshake need to move out of mac_link_up()
altogether?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216160344.166468-1-m-malladi%40ti.com
