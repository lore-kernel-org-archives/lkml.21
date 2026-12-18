Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576089;
	b=o3Wa7IBMtl+rw2wrGCoUgtVj+LJC72jdwTL1S3aJRUTLTmKg1zQ26XUZGxZ5mH0oiU5r
	 j5gbiRnmIxD2xfPGMPvtPcW5GqkJXTFFQGQwB8PuujvuWPM09Ohuz1poA3gD7bJVc4VoN
	 oEhLB18Um3egFSS0qlHJVQIiCcRTIOFVFOpRBZ0xU0uZQIzmzUbz3bZcqrUr8yNcRrjnB
	 AHHebDdUUKyxU3VlJhXSintpBa+GDJ4yF2L/RWAzEXz+AmJ2lmEI3UswNIXXDgwFV85x9
	 xF1RcVMsXAB6rQzgSrkkqAhgGVQvjlB9HexIUFuDVkidFyQoBO5AIYUNBszZbh0HW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576089;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3Kwd9xjTY6o0HSqcR4ZQM0ufdlhJGEBn9jDBxTwVQrM=;
	b=zngI/CcwFpYNnCwRgcxtLgDpWghpHqpRLjMjfDRjx2GjNlCmpHH9m+e7+4YUSMtD6wHu
	 8SNjyIZsQvXsEqmqfvqyOor1Cbm3cbucUHckoQ9CJw/PFpFwkaVqCiqymw0kLFU3Zj3ty
	 DuQj/PsNAjTIW6uGudmbVhwS65wFJSViwP+C8DQRKarEpnJF7L3f85kjpas64o7oXx5Ff
	 VDgwugm+o8OFBJqo+peHSCiuXO/gOu7/DaDzU3mus/z4lzXq8mPfLwW1geUZdMRr7BqTF
	 OWLWqbz1GlFiownyNQxToZHBBhDw+yZQlRGq/JOXxsab5dNcqNDzpDBVjMDn7bM2PQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H1vOt4N/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EBC606A690;
	Fri, 18 Dec 2026 06:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1vOt4N/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043101F000D9;
	Fri, 18 Dec 2026 06:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576089;
	bh=3Kwd9xjTY6o0HSqcR4ZQM0ufdlhJGEBn9jDBxTwVQrM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H1vOt4N/V2c/zJ258DhkeHroXBGl6DVk1j8Q2WqVr8UhaYi8KsRFvQQQ1ywnq0cZH
	 /+bavYwNOpUCNONnrXe6fXeifuwetBliaqprbO76IrxH4w/unQEOj7z6Vf1qq2oVFZ
	 yggCFQoL2pDXWQz7muAorESCXIAHpFD9TT3o6UzZxeh8POu3B++NwE0J+6vqM4jQES
	 5RaaD8qmc3wCbQIW8ZdTVJWGQLQWt8p1Ws6gfUK3phCe2SzFgWRIsblkdNE7FrqXu6
	 jEESjN1xHr14QD1buDFMSwuNwDNmOZJqvWCq1cg1vAZQl8tfHBh5nKnO24nEvW0UVr
	 xDP0pCROdRkVA==
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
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
Date: Fri, 18 Dec 2026 06:41:27 +0000
Message-ID: <179757608756.3147.10191550320396993145@kernel.org>
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 4 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The MTU check in yt922x_dsa_port_change_mtu()
  (drivers/net/dsa/motorcomm/chip.c:3017) means MTU changes on the…
- [High] yt922x_pcs_config() (drivers/net/dsa/motorcomm/pcs-922x.c) takes
  mutex_lock(&priv->reg_lock) at line 157.
- [Medium] yt922x_port_down() (chip.c:2729-2730) and yt922x_port_up()
  (chip.c:2803-2804) apply the MAC configuration by setting the FORCE_OP…
- [Medium] yt922x_dsa_port_change_mtu() is called per port, but it writes
  that one port's frame_size into switch-wide registers.
- [Medium] net: dsa: yt922x_port_up() unconditionally enables FC_AN and
  LINK_AN
- [Medium] net: dsa: motorcomm: yt922x_pcs_get_state() ignores USXGMII
  an_complete
- [Low] The commit message does not match the code in three places: (1)
  It says 'Add four dsa_switch_ops for the YT9224', but…
- [Low] The YT92XX_MODE_YT922X entry in yt92xx_series_table advertises
  num_lag_ids = YT922X_LAG_NUM (4), ageing_time_min/max derived from…
- [Low] yt922x_dsa_teardown() calls dsa_devlink_resources_unregister(ds),
  but yt922x_dsa_setup() never registers devlink resources (there is no…

--

net: dsa: motorcomm: Add support for Motorcomm YT922x

This adds YT9224 support to the yt921x DSA driver. It adds new
dsa_switch_ops and phylink_mac_ops for the YT922x series, a new PCS
implementation in pcs-922x.c, and extended MDIO register helpers. It also
adds an early return for the YT9224 in yt921x_chip_detect() and a 5000
Mbps value to the shared speed enum.

> New functionality:
> - Add four dsa_switch_ops for the YT9224.

[Severity: Low]
This isn't a bug, but the commit message doesn't match the code in a few
places.

yt922x_dsa_switch_ops has seven callbacks, not four: get_tag_protocol,
phylink_get_caps, port_setup, port_max_mtu, port_change_mtu, setup and
teardown. The MTU ops aren't mentioned at all.

> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>   2500BASE-X and USXGMII.

yt922x_pcs_config(), yt922x_pcs_get_state(), yt922x_pcs_setup(),
yt922x_dsa_phylink_get_caps(), yt922x_port_config() and
yt922x_phylink_mac_select_pcs() all handle 100BASE-X as well.

> - Add an early return for YT9224 in yt921x_chip_detect(), skipping
>   the CHIP_MODE, EXTMODE.

The early return also skips the YT921X_SYS_CLK read. That read is the
only place priv->cycle_ns is set, so cycle_ns stays 0 on the YT9224.

Could the message mention this too?

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm/chip.c
> index 5a811b53ad0a1..c4f928748cda1 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2692,6 +2711,539 @@ static const struct dsa_switch_ops yt921x_dsa_switch_ops = {
>  	.setup			= yt921x_dsa_setup,
>  };
>  
> +static int yt922x_port_down(struct yt921x_priv *priv, int port)
> +{
> +	u32 mask;
> +	int res;
> +
> +	/* mac force down */
> +	mask = YT922X_PORT_LINK | YT922X_PORT_RX_MAC_EN |
> +	YT922X_PORT_TX_MAC_EN | YT922X_PORT_LINK_AN;
> +	res = yt921x_reg_clear_bits(priv, YT922X_PORTn_CTRL(port), mask);
> +	if (res)
> +		return res;
> +	/*
> +	 * Need force op to make soft configuration effective
> +	 * FORCE_OP is write-1-to-clear (W1C)
> +	 */
> +	mask = YT922X_PORT_FORCE_OP;
> +	res = yt921x_reg_set_bits(priv, YT922X_PORTn_CTRL(port), mask);

[Severity: Medium]
Can the FORCE_OP strobe get dropped here? yt921x_reg_set_bits() is
yt921x_reg_update_bits(priv, reg, 0, mask), and that skips the bus write
when the value doesn't change:

drivers/net/dsa/motorcomm/smi.c:yt921x_reg_update_bits() {
    ...
	u = v;
	u &= ~mask;
	u |= val;
	if (u == v)
		return 0;
    ...
}

If FORCE_OP ever reads back as 1 (latched or still pending), the trigger
write is skipped. mac_link_down then reports success while the MAC keeps
its old enable state. The clear_bits call just before also writes back
whatever FORCE_OP read, so it could fire the trigger early.

yt922x_port_up() uses the same pattern after it programs speed, duplex
and pause.

The comment describes FORCE_OP as W1C. Would an unconditional
yt921x_reg_write() with FORCE_OP set be safer? It may also need to wait
for a previous force op to finish first.

[ ... ]

> +static int yt922x_dsa_port_change_mtu(struct dsa_switch *ds, int port,
> +				      int new_mtu)
> +{

[ ... ]

> +	frame_size = new_mtu + ETH_HLEN + ETH_FCS_LEN;
> +	if (dsa_port_is_cpu(dp))
> +		frame_size += YT921X_TAG_LEN;
> +
> +	/*
> +	 * The final frame_size only supports multiples of 1024,
> +	 * and larger than 2048.
> +	 */
> +	if ((frame_size % 1024) != 0 || frame_size < 2048)
> +		return -EINVAL;

[Severity: High]
Can any MTU change succeed on the YT9224 with this check?

The DSA core sets MTU 1500 on every user port when it creates it:

dsa_user_create()
  dsa_user_change_mtu(user_dev, ETH_DATA_LEN)
    yt922x_dsa_port_change_mtu()

That gives frame_size = 1518, which is rejected. Every port then logs
"nonfatal error -22 setting MTU to 1500" at probe, and the conduit MTU
bump is rolled back.

When the largest MTU grows, dsa_user_change_mtu() programs the CPU port
through dsa_port_mtu_change(), then the user port, with the same
new_mtu. The CPU port frame_size is 8 bytes larger, so at most one of the
two can be a multiple of 1024. For example, MTU 2030 gives 2048 on the
user port but 2056 on the CPU port.

port_max_mtu reuses yt921x_dsa_port_max_mtu(), which advertises 9190
(frame_size 9208). This check rejects that value too.

Only the XGMAC watchdog field uses 1 KiB units. JUMBO_SIZE and
GMAC_GLOBAL look like byte counts. Could the hardware limit be rounded up
to the next supported value instead of returning -EINVAL?

Also, the comment says "larger than 2048", but the check accepts exactly
2048.

> +
> +	mutex_lock(&priv->reg_lock);
> +	res = yt921x_reg_update_bits(priv,
> +				     YT922X_JUMBO_CTRL_REG,
> +				     YT922X_JUMBO_SIZE_M,
> +				     YT922X_JUMBO_SIZE(frame_size));
> +	if (res)
> +		goto out;
> +
> +	if (port == YT922X_SDS0 || port == YT922X_SDS1) {

[ ... ]

> +	} else {
> +		res = yt921x_reg_update_bits(priv,
> +					     YT922X_GAC_GLOBAL_REG,
> +					     YT922X_GMAC_GLOBAL_M,
> +					     YT922X_GMAC_GLOBAL(frame_size));
> +	}

[Severity: Medium]
pp->inband comes from neg_mode & PHYLINK_PCS_NEG_INBAND in
yt922x_pcs_config(). That bit is set for both
PHYLINK_PCS_NEG_INBAND_DISABLED and PHYLINK_PCS_NEG_INBAND_ENABLED.
So pp->inband ends up true even when yt922x_pcs_config() has just
cleared BMCR_ANENABLE.

In that case yt922x_port_up() sets YT922X_PORT_LINK_AN and
YT922X_PORT_FC_AN and leaves YT922X_PORT_LINK clear. The MAC is then
told to take link and pause from an in-band negotiation that isn't
running. Could the link stay down on a 1000BASE-X or 2500BASE-X port
where in-band AN is disabled?

FC_AN also looks wrong in the INBAND_ENABLED case.
yt922x_pcs_config() ignores permit_pause_to_mac. When ethtool -A
forces pause, the hardware result would override the tx_pause and
rx_pause values that phylink passes to mac_link_up.

For SGMII and USXGMII the in-band word carries no pause bits at all.
The pause result that phylink resolved from the PHY would then be
replaced by whatever the hardware derives.

On YT921x, yt921x_serdes_config() only sets PAUSE_AN when all of these
hold:

  - neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED
  - permit_pause_to_mac is true
  - the interface is not SGMII

Should the YT922x path follow the same rules? For example,
yt922x_pcs_config() could record "AN enabled" and permit_pause_to_mac
separately, and yt922x_port_up() could check them before setting
LINK_AN and FC_AN.

[Severity: Medium]
YT922X_JUMBO_CTRL_REG and YT922X_GAC_GLOBAL_REG take no port index, so
they look like switch-wide limits. port_change_mtu, however, is called
per port with only that port's MTU.

Does lowering one port's MTU shrink the frame limit for every other port?
For example:

    ip link set eth0 mtu 3062
    ip link set lan1 mtu 3054   (JUMBO set to 3072)
    ip link set lan2 mtu 2030   (JUMBO and GAC drop to 2048)

After the last step, lan1 and the CPU port would drop frames of 2049 to
3072 bytes, even though lan1's MTU still allows them.

The YT921x path doesn't have this problem because YT921X_MACn_FRAME is a
per-port register. Should the global registers be programmed from the
largest MTU across all ports?

Ports 0 and 8 also never update GAC_GLOBAL. In SGMII, 1000BASE-X or
2500BASE-X mode, their GMAC limit may then not match their own MTU. Is
that intended?

[ ... ]

> +static void yt922x_dsa_teardown(struct dsa_switch *ds)
> +{
> +	struct yt921x_priv *priv = dsa_to_yt921x_priv(ds);
> +
> +	dsa_devlink_resources_unregister(ds);

[Severity: Low]
This isn't a bug, but yt922x_dsa_setup() never registers devlink
resources (it has no yt921x_devlink_setup() call). This line looks copied
from yt921x_dsa_teardown(). Should it be dropped?

[ ... ]

> @@ -2704,12 +3256,25 @@ static const struct yt92xx_series yt92xx_series_table[] = {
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
This isn't a bug, but yt92xx_register_switch() copies these capability
fields into struct dsa_switch. yt922x_dsa_switch_ops has none of the
matching callbacks: port_lag_join/leave, set_ageing_time,
port_fdb_add/del, port_bridge_join or the dscp_prio ops.

The DSA core falls back to -EOPNOTSUPP, so nothing breaks today. Could
these fields stay at zero until the matching ops are added?

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motorcomm/pcs-922x.c
> new file mode 100644
> index 0000000000000..74994fd02ec70
> --- /dev/null
> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c
> @@ -0,0 +1,304 @@

[ ... ]

> +static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{

[ ... ]

> +	mutex_lock(&priv->reg_lock);

[ ... ]

> +	addr = yt922x_sds_phyaddr_get
> +		(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0)
> +		return addr;

[Severity: High]
Does this return leave priv->reg_lock held? yt922x_pcs_config() takes the
lock earlier, and every other error exit goes through the err label,
which unlocks it.

With the current yt922x_sds_phyaddr_get() this can't fail, because the
earlier call for the same port already passed the serdes_mask check. If
it ever does fail, every later register access in the driver deadlocks.

Should this be "res = addr; goto err;" instead?

[ ... ]

> @@ -0,0 +1,304 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/*
> + * Copyright (c) 2026 Kyle Switch
> + */
> +
> +#include "chip.h"
> +#include "mdio_bus.h"
> +#include "pcs.h"
> +#include "smi.h"
> +
> +#define to_device(priv) ((priv)->ds.dev)
> +
> +static int yt922x_sds_phyaddr_get(struct yt921x_priv *priv, int port,
> +				  enum yt922x_phy_reg_type reg_type)
> +{
> +	const struct yt921x_info *info = priv->info;
> +
> +	if (!(BIT(port) & info->serdes_mask))
> +		return -EINVAL;
> +
> +	/*
> +	 * YT922x PCS MDIO addressing:
> +	 * Chip-level common extended registers are accessed at a fixed MDIO
> +	 * address (YT922X_COMMON_EXT_PHYADDR, 9), regardless of the port.
> +	 * All other register types, including the per-port SDS space, are
> +	 * accessed at the plain port number.
> +	 */
> +	switch (reg_type) {
> +	case YT922X_PHY_REG_TYPE_COMMON_EXT:
> +		return YT922X_COMMON_EXT_PHYADDR;
> +	default:
> +		return port;
> +	}
> +}
> +
> +static void yt922x_pcs_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
> +				 struct phylink_link_state *state)
> +{
> +	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
> +	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
> +	int port = pp->index;
> +	u16 link_ctrl;
> +	int res;
> +	u16 bmsr;
> +	int addr;
> +	u16 lp;
> +
> +	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0) {
> +		state->link = false;
> +		return;
> +	}
> +
> +	mutex_lock(&priv->reg_lock);
> +	switch (state->interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		res = yt921x_intif_read(priv, addr, MII_BMSR, &bmsr);
> +		if (res)
> +			goto err;
> +		res = yt921x_intif_read(priv, addr, MII_LPA, &lp);
> +		if (res)
> +			goto err;
> +		phylink_mii_c22_pcs_decode_state(state, neg_mode, bmsr, lp);
> +		break;
> +	case PHY_INTERFACE_MODE_100BASEX:
> +		res = yt921x_intif_read(priv, addr, MII_BMSR, &bmsr);
> +		if (res)
> +			goto err;
> +		state->speed = SPEED_100;
> +		state->duplex = DUPLEX_FULL;
> +		state->pause |= MLO_PAUSE_TX | MLO_PAUSE_RX;
> +		state->link = !!(bmsr & BMSR_LSTATUS);
> +		break;
> +	case PHY_INTERFACE_MODE_USXGMII:
> +		res = yt921x_intif_read(priv, addr, YT922X_PCS_LINK_CTRL,
> +					&link_ctrl);
> +		if (res)
> +			goto err;
> +		state->link = FIELD_GET(YT922X_PCS_LINK_STATUS, link_ctrl);
> +		state->an_complete = FIELD_GET(YT922X_PCS_AN_COMPLETE,
> +					       link_ctrl);
> +		res = yt921x_intif_read(priv, addr, MII_LPA, &lp);
> +		if (res)
> +			goto err;
> +		if (state->link)
> +			phylink_decode_usxgmii_word(state, lp);
> +		break;
> +	default:
> +		state->link = false;
> +		break;
> +	}
> +	mutex_unlock(&priv->reg_lock);
> +	return;
> +
> +err:
> +	mutex_unlock(&priv->reg_lock);
> +	state->link = false;
> +}
> +
> +static void yt922x_pcs_an_restart(struct phylink_pcs *pcs)
> +{
> +	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
> +	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
> +	struct device *dev = to_device(priv);
> +	int port = pp->index;
> +	u16 bmcr;
> +	int addr;
> +	int res;
> +
> +	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0) {
> +		dev_err(dev, "Invalid SDS PHY addr for port %d\n", port);
> +		return;
> +	}
> +
> +	mutex_lock(&priv->reg_lock);
> +	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr);
> +	if (res)
> +		goto err;
> +	bmcr |= BMCR_ANRESTART;
> +	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr);
> +	if (res)
> +		goto err;
> +	mutex_unlock(&priv->reg_lock);
> +	return;
> +
> +err:
> +	mutex_unlock(&priv->reg_lock);
> +	dev_err(dev, "Failed to an restart PCS port %d: %i\n", port, res);
> +}
> +
> +static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{
> +	bool inband = neg_mode & PHYLINK_PCS_NEG_INBAND;
> +	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
> +	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
> +	bool changed = false;
> +	int res, port;
> +	u16 bmcr_old;
> +	u16 bmcr_new;
> +	u16 data;
> +	u16 ctrl;
> +	int addr;
> +	int adv;
> +
> +	port = pp->index;
> +	addr = yt922x_sds_phyaddr_get
> +		(priv, port, YT922X_PHY_REG_TYPE_SDS_COMMON_EXT);
> +	if (addr < 0)
> +		return addr;
> +
> +	mutex_lock(&priv->reg_lock);
> +
> +	/*
> +	 * Unlock the SerDes extended space so the YT922X_PORT_SDSn write
> +	 * below takes effect. 0xd is the unlock value and is intentionally
> +	 * left in place: the space stays writable for subsequent
> +	 * configuration, no restore is needed.
> +	 */
> +	res = yt921x_intif_ext_write(priv, addr, YT922X_PCS_WRITE_PROTECT, 0xd);
> +	if (res)
> +		goto err;
> +	switch (interface) {
> +	case PHY_INTERFACE_MODE_SGMII:
> +		ctrl = YT922X_SERDES_MODE_SGMII;
> +		break;
> +	case PHY_INTERFACE_MODE_100BASEX:
> +		ctrl = YT922X_SERDES_MODE_100BASEX;
> +		break;
> +	case PHY_INTERFACE_MODE_1000BASEX:
> +		ctrl = YT922X_SERDES_MODE_1000BASEX;
> +		break;
> +	case PHY_INTERFACE_MODE_2500BASEX:
> +		ctrl = YT922X_SERDES_MODE_2500BASEX;
> +		break;
> +	case PHY_INTERFACE_MODE_USXGMII:
> +		ctrl = YT922X_SERDES_MODE_USXGMII;
> +		break;
> +	default:
> +		res = -EINVAL;
> +		goto err;
> +	}
> +	res = yt921x_intif_ext_read(priv, addr, YT922X_PORT_SDSn, &data);
> +	if (res)
> +		goto err;
> +	data &= ~YT922X_SERDES_MODE_M;
> +	data |= ctrl;
> +	res = yt921x_intif_ext_write(priv, addr, YT922X_PORT_SDSn, data);
> +	if (res)
> +		goto err;
> +
> +	if (inband) {
> +		adv = phylink_mii_c22_pcs_encode_advertisement(interface,
> +							       advertising);
> +		if (adv >= 0) {
> +			res = yt921x_intif_modify_changed(priv, port,
> +							  MII_ADVERTISE,
> +							  U16_MAX, adv);
> +			if (res < 0)
> +				goto err;
> +
> +			changed = !!res;
> +		}
> +	}
> +
> +	addr = yt922x_sds_phyaddr_get
> +		(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0)
> +		return addr;
> +	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr_old);
> +	if (res)
> +		goto err;
> +
> +	bmcr_new = bmcr_old;
> +	if (neg_mode == PHYLINK_PCS_NEG_INBAND_ENABLED)
> +		bmcr_new |= BMCR_ANENABLE;
> +	else
> +		bmcr_new &= ~BMCR_ANENABLE;
> +
> +	changed |= (bmcr_new != bmcr_old);
> +
> +	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr_new);
> +	if (res)
> +		goto err;
> +	pp->inband = inband;
> +	mutex_unlock(&priv->reg_lock);
> +
> +	return changed;
> +
> +err:
> +	mutex_unlock(&priv->reg_lock);
> +
> +	return res;
> +}
> +
> +static int yt922x_pcs_enable(struct phylink_pcs *pcs)
> +{
> +	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
> +	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
> +	struct device *dev = yt921x_priv_to_device(priv);
> +	int port = pp->index;
> +	int addr;
> +	u16 bmcr;
> +	int res;
> +
> +	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0)
> +		return addr;
> +
> +	mutex_lock(&priv->reg_lock);
> +
> +	res = yt921x_intif_read(priv, addr, MII_BMCR, &bmcr);
> +	if (res)
> +		goto end;
> +
> +	bmcr &= ~BMCR_PDOWN;
> +	bmcr |= BMCR_ANRESTART;
> +	res = yt921x_intif_write(priv, addr, MII_BMCR, bmcr);
> +
> +end:
> +	mutex_unlock(&priv->reg_lock);
> +
> +	if (res)
> +		dev_err(dev, "Failed to enable PCS port %d: %i\n", port, res);
> +
> +	return res;
> +}
> +
> +static void yt922x_pcs_disable(struct phylink_pcs *pcs)
> +{
> +	struct yt921x_port *pp = pcs_to_yt921x_port(pcs);
> +	struct yt921x_priv *priv = yt921x_port_to_priv(pp);
> +	struct device *dev = yt921x_priv_to_device(priv);
> +	int port = pp->index;
> +	int addr;
> +	int res;
> +
> +	addr = yt922x_sds_phyaddr_get(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0) {
> +		dev_err(dev, "Invalid SDS PHY addr for port %d\n", port);
> +		return;
> +	}
> +
> +	mutex_lock(&priv->reg_lock);
> +	res = yt921x_intif_modify(priv, addr, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);
> +	mutex_unlock(&priv->reg_lock);
> +
> +	if (res)
> +		dev_err(dev, "Failed to power down PCS port %d: %i\n", port,
> +			res);
> +}
> +
> +const struct phylink_pcs_ops yt922x_phylink_pcs_ops = {
> +	.pcs_get_state = yt922x_pcs_get_state,
> +	.pcs_config = yt922x_pcs_config,
> +	.pcs_an_restart = yt922x_pcs_an_restart,
> +	.pcs_enable = yt922x_pcs_enable,
> +	.pcs_disable = yt922x_pcs_disable,
> +};

[Severity: Medium]
Can this report the link up at 10 Mbps half duplex?

The USXGMII branch sets state->link from YT922X_PCS_LINK_STATUS. It
then decodes MII_LPA whenever the link is set, without looking at
state->an_complete.

phylink_decode_usxgmii_word() doesn't check MDIO_USXGMII_LINK. If the
LPA word hasn't been latched yet and reads back as 0, it decodes as
SPEED_10 and DUPLEX_HALF and leaves state->link set.

phylink_resolve() only calls phylink_link_up() when the link state
changes. yt922x_phylink_mac_link_up() would then program the MAC for
10 Mbps half duplex. Later polls after AN completes wouldn't correct
that while the link stays up.

I can't tell from the patch whether the hardware can set the link
status bit before the AN complete bit. If it can, should the link be
reported down until an_complete is set, or until MDIO_USXGMII_LINK is
set in lp? lynx_pcs_get_usxgmii_state() in pcs-lynx.c returns early
when an_complete is clear.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215064004.2133749-1-kyle.switch%40motor-comm.com
