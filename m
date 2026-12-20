Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797776947;
	b=H+AAIf8ZzdoFS32KbUDrv6GNg+M7baMPl+meLEiNNJwfO3JyTPIpK8s1/cIho1VfwjFZ
	 FgYkx9SjP8FjVB6Pty8zOfh71619t1JXsEScKoe4cXGVJ/Qa67w5nRu/vfTTNrGqp91aB
	 sSjWBuHWlbMBadUjBYDJKSzyT8mXJHY8OlxLWqxilJr3j+RBZEAzb/byLuLPgm8m2oRZr
	 Q6P4kf8ct0u5B/xVIUe1M1mn1eqvbVNIbtkv/rGM54+qx+2gwTlPR9+8SiQKBhC0vqsCf
	 0sLpve6ZVOkwW9WQzpFMpGhlmBPYHGvVUdaqB6RkQ/oWLSe1JL51W7z0i8DJTZdOpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776947;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BzMdjfka4o77Mq5ueaer7djEtR0TvKt8QZPkyF2i/+o=;
	b=aYT0c+9haFwChEpypzWmc/yrjw4AMVzANwoGveaZG0WhLvVnV1JVhASJpkDtlZ26yph0
	 WRQuwN6+He1Z4OzdywF2lfQ17WVjj9XZ3Njj2vw0qw9YZAaYrvd25XAB198JXSVk4N90K
	 yXf+uuctHYqALDIGlDq7Q8ngFxzOOUVPqmMl8VAX5WbGvtb0YyZ4WUo1RfdFj/uLcLwYF
	 YY0J8ztkt7L0oE8EmJjnzU8qLq1b8JoiENVIWFI+MgjE4o6xwtDksMtLj2imOEWkih9ts
	 sMjCDBBcibxupT+jw5sb4Tqu6XQhYwDoFYsVeT5qG/79WfcA2quT5vwI8Bo4aJti7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b="1nClo/E0";
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA758606A31A;
	Sun, 20 Dec 2026 14:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA758606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=1nClo/E0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=BzMdjfka4o77Mq5ueaer7djEtR0TvKt8QZPkyF2i/+o=; b=1nClo/E0hxmEMx2cD8YJj1ngcX
	NSG5yujas1YxixKh37bW0LNVR8hWkEkv/ZqHtq39RGCFrtgAztVXpd5DsJAr0nsS3fxzYUeCmGm+m
	wqwTcX5Ndw6nEeEY3Xy7aqJ67VTw88M/Hyyx5otlANh13FkpWb8J5YScDJLGY3BypOXw=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xfHu4-006FGR-LC; Sun, 20 Dec 2026 15:28:48 +0100
Date: Sun, 20 Dec 2026 15:28:48 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Joseph Telaak <joseph@telaak.dev>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: Re: [PATCH iwl-next v5 2/4] e1000: use phylink for a CE4100 fixed
 link
Message-ID: <3a0fb2dc-4ed7-4f84-9866-96fc5bd8acac@lunn.ch>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-e1000-phylink-v5-2-61d881e9e2c7@telaak.dev>

>  static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
>  {
> +	/* Under phylink the MAC has no PHY of its own to loop back
> +	 * through, so the test is skipped and reports a pass.
> +	 */

Nitpick: This sentence suggests the problem is phylink. However, that
is not strictly true. It is that you only use phylink when there is a
fixed-link, and a fixed-link does not support loopback. Maybe
something like:

/* Currently phylink is only used when there is a fixed link. As such,
 * the MAC has no PHY of its own to loop back through, so the test is
 * skipped and reported as passed.
 */

Maybe in the future the code will get generalised, so that PHYs can be
supported as well using phylink. At that point this code will need
some changes, both nothing serious.

> @@ -1470,6 +1496,13 @@ static int e1000_loopback_test(struct e1000_adapter *adapter, u64 *data)
>  static int e1000_link_test(struct e1000_adapter *adapter, u64 *data)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
> +
> +	/* Under phylink the MAC's link is forced; ask phylink */

I would prefer to try to keep the code generic where possible, don't
make the assumption that a fixed-link is used, if there is a generic
solution which would work in the future with a real PHY.

phylink manages the carrier. It will set it up, independent of
fixed-link, a PHY, or SFP etc. So generic implementation would be to
use netif_carrier_ok()

> +	if (adapter->phylink) {
> +		*data = !READ_ONCE(adapter->phylink_up);
> +		return *data;
> +	}

> +/**
> + * e1000_setup_forced_link - force the MAC to the link phylink resolved
> + * @hw: Struct containing variables accessed by shared code
> + *
> + * phylink owns the link, so set speed, duplex and link up in the MAC from
> + * what it last reported rather than from autonegotiation.
> + *
> + * Return: E1000_SUCCESS, or the error from setting flow control.
> + */
> +s32 e1000_setup_forced_link(struct e1000_hw *hw)

There is a bit of a naming problem here.

"Forced" generally means autoneg has been turned off, and the user has
picked a link mode. Both the MAC and the PHY are forced into that link
mode, without asking the link partner. phylink supports this, it is
just another way ksetting_set() can be used.

The MAC sees no actual difference between a user forcing the
configuration, or autoneg. phylink tells the MAC what to do in both
setups. Fixed link also makes no difference. The MAC should not need
to do anything different due to a fixed link, phylink will tell the
MAC how to configure itself, just the same as if there was a PHY.

So i suggest you drop the _forced_ from the name here. Nothing is
being forced, this is just the way the MAC should be configured.

> +	switch (hw->forced_speed) {
> +	case SPEED_1000:
> +		ctrl |= E1000_CTRL_SPD_1000;
> +		break;
> +	case SPEED_100:
> +		ctrl |= E1000_CTRL_SPD_100;
> +		break;
> +	default:
> +		ctrl |= E1000_CTRL_SPD_10;
> +		break;
> +	}
> +
> +	if (hw->forced_full_duplex)
> +		ctrl |= E1000_CTRL_FD;
> +
> +	ew32(CTRL, ctrl);
> +	E1000_WRITE_FLUSH();
> +
> +	e1000_config_collision_dist(hw);
> +
> +	return e1000_force_mac_fc(hw);

And drop all the _force from these.

> +}
> +
>  /**
>   * e1000_setup_copper_link - phy/speed/duplex setting
>   * @hw: Struct containing variables accessed by shared code
> @@ -2375,6 +2433,12 @@ s32 e1000_check_for_link(struct e1000_hw *hw)
>  	s32 ret_val;
>  	u16 phy_data;
>  
> +	/* phylink tracks the link, with no PHY access from here */
> +	if (e1000_uses_phylink(hw)) {
> +		hw->get_link_status = false;
> +		return E1000_SUCCESS;
> +	}

Again, the generic solution is netif_carrier_ok() when phylink is in
use.

> @@ -2787,6 +2851,9 @@ s32 e1000_read_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 *phy_data)
>  	u32 ret_val;
>  	unsigned long flags;
>  
> +	if (e1000_uses_phylink(hw))
> +		return -E1000_ERR_PHY;
> +

Taking a quick look at the code, most callers of e1000_read_phy_reg()
don't actually look at the return value. Maybe you should also set
*phy_data to a value. 0xffff would be consistent with there not
actually being a PHY.

But i also think you need to see where the calls are coming
from. e1000_get_regs() in the ethtool code you don't need to worry
about too much. But calls from other places suggests you have some
holes in your phylink conversion.

> @@ -2924,6 +2991,9 @@ s32 e1000_write_phy_reg(struct e1000_hw *hw, u32 reg_addr, u16 phy_data)
>  	u32 ret_val;
>  	unsigned long flags;
>  
> +	if (e1000_uses_phylink(hw))
> +		return -E1000_ERR_PHY;

Maybe add a netdev_warn_once() here. Any writes the to PHY suggests
you are missing something in your phylink conversion.

> +	/* phylink does not report a link it still has after a reset */

How disruptive is a reset? Maybe you need to call phylink_stop()
before the reset and phylink_start() after? That will then trigger
phylink calling into the MAC driver to tell it how it should be
configured.

> +static void e1000_mac_link_down(struct phylink_config *config,
> +				unsigned int mode, phy_interface_t interface)
> +{
> +	struct e1000_adapter *adapter = e1000_from_phylink(config);
> +	struct e1000_hw *hw = &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	WRITE_ONCE(adapter->phylink_up, false);
> +	WRITE_ONCE(adapter->link_speed, 0);
> +	WRITE_ONCE(adapter->link_duplex, 0);
> +	ew32(TCTL, er32(TCTL) & ~E1000_TCTL_EN);
> +	mutex_unlock(&adapter->phylink_lock);

mutex locks, plus WRITE_ONCE suggests there is something wrong. What
is accessing these members without taking the locks?

> +static void e1000_mac_link_up(struct phylink_config *config,
> +			      struct phy_device *phy, unsigned int mode,
> +			      phy_interface_t interface, int speed, int duplex,
> +			      bool tx_pause, bool rx_pause)
> +{
> +	struct e1000_adapter *adapter = e1000_from_phylink(config);
> +	struct e1000_hw *hw = &adapter->hw;
> +
> +	mutex_lock(&adapter->phylink_lock);
> +	hw->forced_speed = speed;
> +	hw->forced_full_duplex = duplex == DUPLEX_FULL;

> +	if (tx_pause && rx_pause)
> +		hw->fc = E1000_FC_FULL;
> +	else if (tx_pause)
> +		hw->fc = E1000_FC_TX_PAUSE;
> +	else if (rx_pause)
> +		hw->fc = E1000_FC_RX_PAUSE;
> +	else
> +		hw->fc = E1000_FC_NONE;

Please double check this. It might be correct, but i cannot say
without more checking. Generally, phylink resolves pause to the two
bits you need to write into the hardware. No further processing is
required. Now it could be this hardware is odd, and this is
correct. I've no idea. But pause is often wrong, so it would be good
to verify this.

Maxime was also shown that a number of Intel drivers get pause
wrong. So don't assume the current code is correct.

> +static int e1000_phylink_init(struct e1000_adapter *adapter)
> +{
> +	struct device_node *np = adapter->pdev->dev.of_node;
> +	struct phylink_config *config = &adapter->phylink_config;
> +	struct e1000_hw *hw = &adapter->hw;
> +	phy_interface_t interface;
> +	struct phylink *phylink;
> +
> +	if (!np || !of_phy_is_fixed_link(np))
> +		return 0;
> +
> +	if (of_get_phy_mode(np, &interface) ||
> +	    !phy_interface_mode_is_rgmii(interface)) {
> +		e_dev_err("phy-mode must be an rgmii mode\n");
> +		return -EINVAL;
> +	}
> +
> +	config->dev = &adapter->netdev->dev;
> +	config->type = PHYLINK_NETDEV;
> +	config->mac_managed_pm = true;
> +	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE | MAC_10 |
> +				   MAC_100 | MAC_1000FD;
> +	phy_interface_set_rgmii(config->supported_interfaces);
> +
> +	phylink = phylink_create(config, of_fwnode_handle(np), interface,
> +				 &e1000_phylink_mac_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);
> +
> +	adapter->phylink = phylink;
> +	hw->forced_speed = SPEED_1000;
> +	hw->forced_full_duplex = true;
> +	hw->autoneg = 0;
> +	adapter->fc_autoneg = 0;
> +	hw->fc = E1000_FC_NONE;

I would actually set these to SPEED_UNKNOWN, DUPLEX_UNKNOWN etc. If
anything is accessing them before e1000_mac_link_up() is called, that
code is broken, and you want to know.

> @@ -1414,6 +1596,13 @@ int e1000_open(struct net_device *netdev)
>  	/* fire a link status change interrupt to start the watchdog */
>  	ew32(ICS, E1000_ICS_LSC);
>  
> +	if (adapter->phylink) {
> +		mutex_lock(&adapter->phylink_lock);
> +		adapter->phylink_tx = true;

What exactly does phylink_tx mean?

You don't actually start transmitting packets until you get
carrier. phylink will call mac_link_up() when everything is ready.

> @@ -1453,6 +1642,9 @@ int e1000_close(struct net_device *netdev)
>  	set_bit(__E1000_DOWN, &adapter->flags);
>  	clear_bit(__E1000_RESETTING, &adapter->flags);
>  
> +	if (adapter->phylink)
> +		phylink_stop(adapter->phylink);
> +

You call phylink_start() while holding phylink_lock. But you don't
hold the lock when calling phylink_stop()? That seems odd.

> @@ -2397,6 +2589,9 @@ bool e1000_has_link(struct e1000_adapter *adapter)
>  	struct e1000_hw *hw = &adapter->hw;
>  	bool link_active = false;
>  
> +	if (adapter->phylink)
> +		return READ_ONCE(adapter->phylink_up);

Another place for checking the carrier.

>  	/* for non-gigabit speeds, just fix the interrupt rate at 4000 */
> -	if (unlikely(adapter->link_speed != SPEED_1000)) {
> +	if (unlikely(READ_ONCE(adapter->link_speed) != SPEED_1000)) {
>  		new_itr = 4000;
>  		goto set_itr_now;
>  	}

It appears to me, this is an existing problem. adapter->link_speed is
set by e1000_get_speed_and_duplex(), which is called from a few
different locations. There is no clear locking scheme. So you might
want to add the READ_ONCE/WRITE_ONCE calls in a preparation patch,
which will make your phylink conversion patch smaller.

> @@ -3602,15 +3797,20 @@ void e1000_update_stats(struct e1000_adapter *adapter)
>  	struct net_device *netdev = adapter->netdev;
>  	struct e1000_hw *hw = &adapter->hw;
>  	struct pci_dev *pdev = adapter->pdev;
> +	u16 link_speed, link_duplex;
>  	unsigned long flags;
>  	u16 phy_tmp;
>  
>  #define PHY_IDLE_ERROR_COUNT_MASK 0x00FF
>  
> +	/* phylink may change these while the watchdog runs */

I'm not sure this is actually phylink specific. It probably could
happen with the existing driver. So again, make this part of a
preparation patch.

> @@ -4904,8 +5106,12 @@ static void __e1000_vlan_mode(struct e1000_adapter *adapter,
>  			      netdev_features_t features)
>  {
>  	struct e1000_hw *hw = &adapter->hw;
> +	bool phylink = adapter->phylink;
>  	u32 ctrl;
>  
> +	/* phylink's link-up rewrites CTRL too */
> +	if (phylink)
> +		mutex_lock(&adapter->phylink_lock);

Does this need to be conditional? Can you just take the lock in all
cases? That keeps the code simpler.

	Andrew
