Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271809;
	b=j8DKI1m2tmwMGzNwZS8y0Swqf6M2C/GGlKioFFHRxGe7Es5pXE1vPCyPix6cJmIxpa2r
	 xRBjekAoC5/lYx3v1CNcZn/glXEVOL7pHl4WSIMTO1nFEY5OadVhG3F2pq8Jbf3+wJ2E2
	 NYPFJkAtAsGjJPTsRchocwUjw36djIt9HQnUH62RrUHXhWy0zROs8d1l5uLHYnj3U+ICt
	 HWMUCOcsEZzRFE6tEnXGBhqIV1rto0HeCFqJJtlpUeL5CZJ4oSo7Q8SLoGNCFuGCEYt5h
	 k6RWhVmfwMx2DRVHFJfH8mEttopi2xCjqEi1oqivGdj86x5WGMwC6g5LbdmbUtwL+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271809;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2+pRTDPfhe6XL6zlMp5ji1TXQPhY+F0HL5xwBExMdhE=;
	b=ld67LSwK/+csPyZjyssVf07uU+zDo2jxu8qGebnobpLndKZhPCjRnKVKiU093tsVOoO2
	 e2cGkn+kke6cE/5b8iApXbw0FmvkoeszRJB/3cwBfyBQ1O2g/CSXGduGdO/Z8uGT/DIU1
	 ypgPErVMlKCn6hKiGK8rQZtWe976MCO2R7P4NMkFjPvludY/NmHBSCYkM2aueHIsIZ3SY
	 VcREB7c5J6ylbay6oDi/XAaoOU7C9uBIhRJNIcV4SyVm9JOtm9OFgmm96puj/OQcgmFG5
	 YARWCOCUX0wNSpvMraIiGHyizPDAX0hRhGU9RCwVMlKa2IN1FBCxOpX6E007uZeMg7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9WuaPps;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335AB606A33D;
	Sat, 26 Dec 2026 07:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9WuaPps
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ECA81F000E4;
	Sat, 26 Dec 2026 07:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798271808;
	bh=2+pRTDPfhe6XL6zlMp5ji1TXQPhY+F0HL5xwBExMdhE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X9WuaPpsbPgz99XYA+qwM0G7J8waMn9AiRxzhU1NTkklYYHdMIh2w7cvASsd/m2SK
	 W1JJg6X3JFrJxSqYO95Mu0cOt4mSuNcxOZkQFaKl0eZ8o5hJIzXfaLHIbURo6yg0bh
	 yKB41+wBsVY4FU7dpn2w7jNbLEc6iRWTR1waSRTqI5MGF0bNqACAteUbGY5Gpuj+dJ
	 vnfy/sbpNDT6UhLG9+skw1d42L8oSyvRXOqto1Ufbqiij4wFQoZJTKs6sgl7IVWFzw
	 EmTed3xFZWkCRZoOxqHGtQiGPyVGVResLyw9g3dk/pwBHWMC6WEpZO3hMXdNdbnGFH
	 ntkQA4kX5gXxg==
Subject: Re: [PATCH v20 net-next 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
From: netdev-bot+sashiko@kernel.org
To: kyle.switch@motor-comm.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, mmyangfl@gmail.com,
 horms@kernel.org, linux@armlinux.org.uk, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, david.laight.linux@gmail.com, ming.xu@motor-comm.com,
 xiaolin.xu@motor-comm.com, jianmin.wang@motor-comm.com, wei.zhang@gl-inet.com,
 sijia.huang@gl-inet.com, robh@kernel.org, willemb@google.com, mail@tioan.org
Date: Sat, 26 Dec 2026 07:56:47 +0000
Message-ID: <179827180721.179043.17879796839832515901@kernel.org>
In-Reply-To: <20261222071251.3430711-6-kyle.switch@motor-comm.com>
References: <20261222071251.3430711-6-kyle.switch@motor-comm.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/dsa/motorcomm/chip.c,
  yt922x_dsa_port_change_mtu() does nothing (returns 0) for every non-…
- [Medium] Neither yt922x_pcs_config() nor yt922x_pcs_enable() in
  drivers/net/dsa/motorcomm/pcs-922x.c clears BMCR_ISOLATE in the SerDes…
- [Medium] net: dsa: yt922x_port_up()/down() write FORCE_OP via write-
  eliding RMW
- [Low] The commit message says the YT9224 early return in
  yt921x_chip_detect() skips "the CHIP_MODE, EXTMODE" reads.
- [Low] yt922x_port_up() (drivers/net/dsa/motorcomm/chip.c) sets
  YT922X_PORT_FC_AN only when `mode == PHYLINK_PCS_NEG_INBAND_ENABLED &&…
- [Low] The DT binding
  (Documentation/devicetree/bindings/net/dsa/motorcomm,yt921x.yaml)…
- [Low] The YT92XX_MODE_YT922X entry in yt92xx_series_table copies
  YT921x-style capability fields: num_lag_ids = YT922X_LAG_NUM (4),…
- [Low] yt922x_pcs_config() sets pp->inband = (neg_mode &
  PHYLINK_PCS_NEG_INBAND), which is also true for…

--

net: dsa: motorcomm: Add support for Motorcomm YT922x

This commit adds basic DSA support for the Motorcomm YT9224 switch to the
yt921x driver. It adds separate dsa_switch_ops and phylink_mac_ops sets and
a new PCS driver in pcs-922x.c. It also changes shared code by adding a
5000 speed value and an early return for YT9224 in yt921x_chip_detect().

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 057459660183d..fcaab00bd38ab 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2287,6 +2294,16 @@ static int yt921x_chip_detect(struct yt921x_priv *priv)
>  		return -ENODEV;
>  	}
>  
> +	if (!is_extmode_check(major)) {
> +		dev_info(dev,
> +			 "Motorcomm %s ethernet switch, chipid: 0x%x\n",
> +			 info->name, chipid);
> +		priv->info = info;
> +		priv->series = &yt92xx_series_table[info->series_mode];
> +
> +		return 0;
> +	}
> +

[Severity: Low]
The commit message says this early return skips "the CHIP_MODE, EXTMODE"
reads. It also returns before the YT921X_SYS_CLK read and the cycle_ns
switch further down, so priv->cycle_ns stays 0 for YT922x. Should the
commit message mention this in the shared code section?

priv->cycle_ns is the time base in yt921x_chip_setup_tc():

    op_ns = 8 * priv->cycle_ns;

    ctrl = max(priv->meter_slot_ns / op_ns, YT921X_METER_SLOT_MIN);

Right now that function is only called from yt921x_chip_setup() on the
YT921x path, so nothing divides by zero yet. It would if the tc, meter or
shaper setup were later reused for YT922x.

[ ... ]

> +static int
> +yt922x_port_up(struct yt921x_priv *priv, int port, unsigned int mode,
> +	       phy_interface_t interface, int speed, int duplex,
> +	       bool tx_pause, bool rx_pause)
> +{

[ ... ]

> +	/* Link auto-negotiation: enable LINK_AN as long as inband is true */
> +	if (pp->inband)
> +		ctrl |= YT922X_PORT_LINK_AN;
> +	else
> +		ctrl |= YT922X_PORT_LINK;

[Severity: Low]
yt922x_pcs_config() sets pp->inband like this:

    bool inband = neg_mode & PHYLINK_PCS_NEG_INBAND;

That is also true for PHYLINK_PCS_NEG_INBAND_DISABLED. phylink_pcs_neg_mode()
picks that mode for a 1000BASE-X or 2500BASE-X port with
managed = "in-band-status", no PHY, and autoneg turned off with ethtool. In
that case yt922x_pcs_config() clears BMCR_ANENABLE. This code still sets
YT922X_PORT_LINK_AN and leaves YT922X_PORT_LINK cleared.

If LINK_AN makes the MAC take link from the autoneg result rather than
from PCS sync, can the port pass no traffic while phylink reports link up?

The yt921x code uses the same inband logic, so this may be intended. Can
the datasheet meaning of YT922X_PORT_LINK_AN be confirmed for this case?

> +
> +	if (mode == PHYLINK_PCS_NEG_INBAND_ENABLED &&
> +	    interface != PHY_INTERFACE_MODE_SGMII)
> +		ctrl |= YT922X_PORT_FC_AN;

[Severity: Low]
Can this condition ever be true? The mode argument comes from
mac_link_up(), which phylink_link_up() calls with pl->act_link_an_mode.
That is an MLO_AN_* value (MLO_AN_PHY, MLO_AN_FIXED or MLO_AN_INBAND, so 0
to 2). PHYLINK_PCS_NEG_INBAND_ENABLED is a PCS neg_mode value (0x50).

So YT922X_PORT_FC_AN is never set. Pause still ends up correct, because
tx_pause and rx_pause are written as forced bits above. This branch is
dead code, though.

The yt921x code sets the matching bit in yt921x_serdes_config(), using the
real PCS neg_mode and checking permit_pause_to_mac:

    if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED && permit_pause_to_mac &&
        interface != PHY_INTERFACE_MODE_SGMII)
            ctrl |= YT921X_PORT_CTRL_PAUSE_AN;

Should this branch be removed, or moved into yt922x_pcs_config() with the
permit_pause_to_mac check? Just comparing against MLO_AN_INBAND here would
drop that check.

[ ... ]

> +static int yt922x_dsa_port_change_mtu(struct dsa_switch *ds, int port,
> +				      int new_mtu)
> +{

[ ... ]

> +	/*
> +	 * Since the configuration is global, the current setting
> +	 * applies to all ports, and the frame size is calculated
> +	 * on the CPU port.
> +	 */
> +	if (!dsa_port_is_cpu(dp))
> +		return 0;

[ ... ]

> +	if (port == YT922X_SDS0 || port == YT922X_SDS1) {
> +		if (port == YT922X_SDS1)
> +			index = 1;
> +
> +		/* bit4: means the configuration has taken effect */
> +		data = ((frame_size / 1024) - 2) | (1 << 4);
> +		res = yt921x_reg_update_bits(priv,
> +					     YT922X_XGMAC_WATCHDOG_REG(index),
> +					     YT922X_XGMAC_WDOG_M,
> +					     YT922X_XGMAC_WDOG(data));
> +		if (res)
> +			goto out;
> +	} else {
> +		res = yt921x_reg_update_bits(priv,
> +					     YT922X_GAC_GLOBAL_REG,
> +					     YT922X_GMAC_GLOBAL_M,
> +					     YT922X_GMAC_GLOBAL(frame_size));
> +		if (res)
> +			goto out;
> +	}

[Severity: Medium]
Does this leave the frame-size limits of the user ports at their reset
defaults?

Only the CPU port gets this far. After the global YT922X_JUMBO_CTRL_REG
write, the code programs exactly one MAC limit, chosen by the CPU port's
own index.

On YT9224, yt922x_port_config() allows SerDes modes only on ports 0 and 8,
and only PHY_INTERFACE_MODE_INTERNAL on ports 4-7. The CPU port is
therefore normally a SerDes port (port 8 in the binding example), and the
first branch is always taken.

In that case YT922X_GAC_GLOBAL_REG, which covers the GMAC user ports 4-7,
is never written. The XGMAC watchdog of the other SerDes port is never
written either. yt921x_dsa_port_max_mtu() still reports 9190 on every user
port, so a command like "ip link set lan1 mtu 9000" is accepted.

Would the MAC then drop or truncate jumbo frames on ports 4-7 and on the
other SerDes port?

The comment also says the configuration is global, but
YT922X_XGMAC_WATCHDOG_REG() is per SerDes:

    #define YT922X_XGMAC_WATCHDOG_REG(port)	(0xd0008 + 0x800 * (port))

[ ... ]

> +static int yt922x_dsa_setup(struct dsa_switch *ds)
> +{

[ ... ]

> +	/* Register the internal mdio bus. */
> +	child = of_get_child_by_name(np, "mdio");
> +	if (child) {
> +		res = yt921x_mbus_int_init(priv, child);
> +		of_node_put(child);
> +		if (res)
> +			goto err;
> +	}

[Severity: Low]
What happens to an "mdio-external" node on a YT9224? The binding in
motorcomm,yt921x.yaml says:

    External PHYs for GMACs
    (Port 8-9 on YT921x) or SerDes ports (Port 0 and 8 on YT9224) are
    expected to be connected to the external MDIO bus

yt922x_dsa_setup() registers only the internal "mdio" bus, and
yt922x_dsa_teardown() cleans up only mbus_int. On a board that follows the
vendor reference design, a phy-handle on port 0 or 8 would point at a bus
that is never registered. The PHY would then fail to attach, with no
message explaining why.

yt921x_dsa_setup() at least detects that node and fails with "Untested
external mdio bus" and -ENODEV. Should the YT922x path do the same, or
should the binding text be changed?

[ ... ]

> @@ -2709,6 +3273,17 @@ static const struct yt92xx_series yt92xx_series_table[] = {
>  		.switch_ops = &yt921x_dsa_switch_ops,
>  		.mac_ops = &yt921x_phylink_mac_ops
>  	},
> +	[YT92XX_MODE_YT922X] = {
> +		.name = "YT922x",
> +		.max_ports = YT922X_PORT_NUM,
> +		.num_lag_ids = YT922X_LAG_NUM,
> +		.ageing_time_min = 1U * YT922X_AGEING_TIME_UNIT,
> +		.ageing_time_max = U16_MAX * YT922X_AGEING_TIME_UNIT,
> +		.dscp_prio_mapping_is_global = true,
> +		.assisted_learning_on_cpu_port = true,
> +		.switch_ops = &yt922x_dsa_switch_ops,
> +		.mac_ops = &yt922x_phylink_mac_ops,
> +	},

[Severity: Low]
This has no visible effect today, but are these capability fields meant
to be set yet?

yt92xx_register_switch() copies num_lag_ids, ageing_time_min/max,
dscp_prio_mapping_is_global and assisted_learning_on_cpu_port into
struct dsa_switch. However, yt922x_dsa_switch_ops has no port_lag_join or
port_lag_leave, set_ageing_time, DSCP/DCB ops, port_fdb_add or
port_fdb_del, or port_bridge_join.

With the current DSA core all of these fall back to software or do
nothing. The descriptor still advertises offloads that the ops table does
not implement, which could cause problems once some of those ops are
added.

Could these fields be left out until the matching ops exist?

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motorcomm/pcs-922x.c
> new file mode 100644
> index 0000000000000..5ecf3519eaa51
> --- /dev/null
> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c

[ ... ]

> +static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{

[ ... ]

> +	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr_old);
> +	if (res)
> +		goto err;
> +
> +	bmcr_new = bmcr_old;
> +	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
> +		bmcr_new |= BMCR_ANENABLE;
> +	else
> +		bmcr_new &= ~BMCR_ANENABLE;

[Severity: Medium]
Can this FORCE_OP write be silently skipped? yt921x_reg_set_bits() is a
wrapper around yt921x_reg_update_bits(), which does not touch the
hardware when the value it read back would not change:

    u = v;
    u &= ~mask;
    u |= val;
    if (u == v)
            return 0;

    return yt921x_reg_write(priv, reg, u);

If YT922X_PORT_FORCE_OP reads back as 1, the strobe is never issued.
That could happen if the bit really is W1C as the comment says, or if
the hardware has not yet cleared the previous strobe.

The preceding yt921x_reg_clear_bits() call also leaves
YT922X_PORT_FORCE_OP out of its mask. A bit that reads as 1 is then
written back together with the new configuration, before the intended
strobe.

yt922x_port_up() has the same sequence, with yt921x_reg_update_bits()
followed by yt921x_reg_set_bits(). In both functions, could the MAC miss
the new settings, so that speed, duplex, pause, MAC enable or link state
no longer match what phylink asked for? No error would be returned in
that case.

Other trigger bits in this driver, such as YT921X_RST_HW and
YT921X_MBUS_OP_START, are issued with an unconditional
yt921x_reg_write(). Would it be safer to do the same here: read
YT922X_PORTn_CTRL once, write the new configuration with
YT922X_PORT_FORCE_OP masked out, then write it again with the bit set?

Can you also confirm how this bit behaves? "write-1-to-clear (W1C) to 0"
reads like a status bit, but the code uses it as a self-clearing
trigger. If it is self-clearing, does the driver need to wait for it to
clear before the next update?

[Severity: Medium]
Should BMCR_ISOLATE be cleared here? Neither yt922x_pcs_config() nor
yt922x_pcs_enable() touches it. yt922x_pcs_config() changes only
BMCR_ANENABLE. yt922x_pcs_enable() only clears BMCR_PDOWN and sets
BMCR_ANRESTART.

The yt921x PCS code clears it explicitly in yt921x_serdes_config():

    bmcr &= ~BMCR_ISOLATE;
    res = yt921x_intif_write(priv, port, MII_BMCR, bmcr);

The YT9224 SerDes could come out of the YT921X_RST_HW reset in
yt922x_dsa_setup() with ISOLATE set, or a bootloader or strap could leave
it set. Could a SerDes port, possibly the CPU port, then report link up
while passing no traffic?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222071251.3430711-1-kyle.switch%40motor-comm.com
