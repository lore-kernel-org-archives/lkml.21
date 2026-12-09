Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793230;
	b=jXqOcuUCxr7MQvWT86UgRwWvf+y5K1LyZWsTTT9xBdENOPaarvgfXGImBUfZdtBWGzC1
	 CWeeYP8NnRgVE1Zd/A5zDrw0gsXxEFQJFgow8ZOOL7qm80+cmULRDzyP74trzvxL4kg6H
	 qlikKsWdA4K/sKDKDMEk0O45ci7yCVu+aJ2tHzFZZl6m/0RPgt11FxTtaShMrQ27qEicr
	 6Wo0uUWZperlIxMDM1vRlwWDmVOVYnFgg9GcXgVjBQAFu99C5InoYRuVVt/6a/kVr9XnC
	 acLD7yD13q5/9R0vV1r51mTlFka9lhk71gd1qtX6eKhq8WtPTZe0LysTFY23wRgQtzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793230;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WDJyD3sD6pra76P07oPfImvmmjkxDeya+Ljty9TmQSo=;
	b=CFXikVgn6NywA8WIUAE4sS94o/cbDVKHbfFf9+5OWCCdoQ4glVDR6Rgbc91k9DXMXxAv
	 j2ktaLp1PqDPixLNrrFBC4JCZtBkbE60EPAPtKSqA6qSfgaUNH7WN0iBebWhI5+MFNqqf
	 +78/r6FMFXIcYxANadbT1n7vTsqpJ8PZolEzrAQ5Oumo02HU84dy/EC4zryJCsx+xJRQB
	 ft4+LDfiXpjmFuyqzb98hG5l5BiVtP9Rh2Y3PaCF3gv518tKkUjEgxcKiLVeYVTgmX003
	 0vHdb5bClRc9+xe002JbOHpI6KX0gML4jWRV/CJ8lloN+0E/BH0qcC5pQ/QNci/OS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw9dQhFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D18A606A6A2;
	Wed,  9 Dec 2026 05:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw9dQhFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFF751F00A13;
	Wed,  9 Dec 2026 05:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793229;
	bh=WDJyD3sD6pra76P07oPfImvmmjkxDeya+Ljty9TmQSo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yw9dQhFrFAS3dye4vwk+RF/teg68TiCsRXtf4eccTfIUwu8mBC0sIv6fqxBIIWmxg
	 bAuvd8NMRfAMeVdeLuiL9mlPwLODmexkvA4wh2/jcUm2la/l5lU6yjVZHkZbZk6PHr
	 an3HV1PTtlLkKRfWjVcmDXu76zZc3asyAaGV5M8fUz5M0DgfbPlgfGlcfQB8zkc/ol
	 qYq8ubXyUYEu2Yi1rbuCF/rQ0F3GtK8IaPVSxYSQhmuXxiR1oytiqdlRSZEXE8YNlt
	 TRIeM9HFRjDGGBNYeWydOoWU4UfeqYFlpBCcGBWnK+kA4U9k9qqBl6cw3qDNgBS3GC
	 QZUtmzLYlZCzQ==
Subject: Re: [PATCH net-next v2 3/4] net: phy: realtek: add Giga Lite support
From: netdev-bot+sashiko@kernel.org
To: hskim@dilluti0n.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, javen_xu@realsil.com.cn,
 bjorn@kernel.org
Date: Wed, 09 Dec 2026 05:13:48 +0000
Message-ID: <179679322856.3148.460932584665498618@kernel.org>
In-Reply-To: <20261205-giga-lite-v2-3-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-3-5b84410edb9f@dilluti0n.com>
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

- [Medium] net: phy: realtek: late 500baseT2 setup breaks LED triggers
  and port caps
- [Medium] net: ethtool: 500baseT2 pairs=2 filters mode out on 4-pair
  BaseT ports
- [Low] At Giga Lite, rtlgen_decode_physr()
  (drivers/net/phy/realtek/realtek_main.c) sets phydev->speed =…

--

net: phy: realtek: add Giga Lite support

This adds support for Realtek's proprietary Giga Lite mode (500 Mbps over
two pairs) to the generic FE-GE Realtek PHY driver. When the MAC driver
sets RTL_PHY_F_GIGA_LITE, the mode is exposed as 500baseT2/Full. The PHYSR
speed code 0x0030 is decoded as SPEED_500, and the Giga Lite enable bit is
set or cleared in config_aneg according to the advertisement.

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
> index a39ad18382f25..bf62823252d94 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c

[ ... ]

> @@ -1708,6 +1709,9 @@ static void rtlgen_decode_physr(struct phy_device *phydev, int val)
>  	case 0x0020:
>  		phydev->speed = SPEED_1000;
>  		break;
> +	case 0x0030:	/* Giga Lite */
> +		phydev->speed = SPEED_500;
> +		break;

[Severity: Medium]
Does adding 500baseT2/Full from config_init() leave state that phylib
derived from phydev->supported at probe time out of date?

In r8169_mdio_register(), devm_mdiobus_register() probes the PHY
before RTL_PHY_F_GIGA_LITE is set in tp->phydev->dev_flags. As the
generic FE-GE driver has neither features nor get_features,
phy_probe() fills phydev->supported via genphy_read_abilities() with
only the 10/100/1000 modes. It then snapshots that mask in two places:

  - phy_setup_ports() -> phy_default_setup_single_port() copies it
    into port->supported
  - phy_led_triggers_register() calls phy_supported_speeds() and
    registers per-speed LED triggers for 10, 100 and 1000 only

rtlgen_config_init() only runs later, from phy_attach_direct() ->
phy_init_hw(). It updates phydev->supported and phydev->advertising,
but neither of the snapshots above.

When a Giga Lite link comes up, rtlgen_decode_physr() sets SPEED_500
and phy_link_up() calls phy_led_trigger_change_speed(). With
CONFIG_LED_TRIGGER_PHY, phy_speed_to_led_trigger() returns NULL for
SPEED_500. Every Giga Lite link-up then logs a netdev_alert() ("No phy
led trigger registered for speed(500)") and falls through to
phy_led_trigger_no_link(), which turns the link LED trigger off while
the link is actually up.

The port data is stale too. port_prepare_data() in net/ethtool/port.c
reports port->supported, so ETHTOOL_MSG_PORT_GET never lists
500baseT2/Full, even though the link modes reported by ethtool do.
Patch 4 doesn't appear to address this either.

Is there a way to know about Giga Lite before phy_probe() runs, so the
mode can be added from get_features() instead? If config_init()
has to stay, should the port and LED trigger state be refreshed after
phydev->supported changes?

[Severity: Low]
Does this report the wrong master/slave state for a Giga Lite link?

Further down in rtlgen_decode_physr(), the existing check uses 1000 as the
threshold:

drivers/net/phy/realtek/realtek_main.c:rtlgen_decode_physr() {
    ...
	if (phydev->speed >= 1000) {
		if (val & RTL_PHYSR_MASTER)
			phydev->master_slave_state = MASTER_SLAVE_STATE_MASTER;
		else
			phydev->master_slave_state = MASTER_SLAVE_STATE_SLAVE;
	} else {
		phydev->master_slave_state = MASTER_SLAVE_STATE_UNSUPPORTED;
	}
}

With SPEED_500, the else branch runs and sets master_slave_state to
MASTER_SLAVE_STATE_UNSUPPORTED. That overwrites the value that
genphy_read_status()->genphy_read_master_slave() just read from
MII_STAT1000 in rtlgen_read_status(). RTL_PHYSR_MASTER is never checked
in this mode.

On the configuration side, rtlgen_config_aneg() still calls
__genphy_config_aneg()->genphy_setup_master_slave(), so the user's
master/slave preference is still written to CTRL1000.

Giga Lite comes from 1000BASE-T and runs over two pairs, so it most likely
still resolves master/slave. If so, ethtool would show "unsupported" for a
Giga Lite link on RTL8168H/EP/FP, even though the setting can be
configured.

I couldn't confirm that PHYSR bit 11 (or the MII_STAT1000 resolution) is
valid in Giga Lite mode. If it is, should the check be widened to
phydev->speed >= SPEED_500?

[ ... ]

> +static int rtlgen_config_aneg(struct phy_device *phydev)
> +{
> +	int ret = 0;
> +
> +	if (phydev->dev_flags & RTL_PHY_F_GIGA_LITE) {
> +		bool en = phydev->autoneg == AUTONEG_ENABLE &&
> +			  linkmode_test_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
> +					    phydev->advertising);
> +
> +		ret = phy_modify_paged_changed(phydev, 0xa42, 0x14, BIT(9),
> +					       en ? BIT(9) : 0);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return __genphy_config_aneg(phydev, ret > 0);
> +}

[ ... ]

> @@ -1735,6 +1739,52 @@ static void rtlgen_decode_physr(struct phy_device *phydev, int val)
>  	}
>  }
>  
> +/* Giga Lite is a Realtek proprietary mode which runs at 500 Mbps over
> + * two pairs. It is negotiated on its own and does not depend on 1000baseT
> + * being advertised, so it is exposed as the 500baseT2/Full link mode.
> + *
> + * The PHY ID is shared by all PHYs integrated into the RTL8168 family, so
> + * the MAC driver tells us whether the chip supports it. dev_flags is not
> + * known before the MAC driver has attached, hence the link mode is added
> + * here instead of in get_features().
> + */
> +static int rtlgen_config_init(struct phy_device *phydev)
> +{
> +	if (!(phydev->dev_flags & RTL_PHY_F_GIGA_LITE))
> +		return 0;
> +
> +	/* Advertise it by default, but only the first time, so that the
> +	 * user setting survives a later phy_init_hw().
> +	 */
> +	if (!linkmode_test_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
> +			       phydev->supported)) {
> +		linkmode_set_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
> +				 phydev->supported);
> +		linkmode_set_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
> +				 phydev->advertising);
> +	}
> +
> +	return 0;
> +}
> +
> +static int rtlgen_config_aneg(struct phy_device *phydev)
> +{
> +	int ret = 0;
> +
> +	if (phydev->dev_flags & RTL_PHY_F_GIGA_LITE) {
> +		bool en = phydev->autoneg == AUTONEG_ENABLE &&
> +			  linkmode_test_bit(ETHTOOL_LINK_MODE_500baseT2_Full_BIT,
> +					    phydev->advertising);
> +
> +		ret = phy_modify_paged_changed(phydev, 0xa42, 0x14, BIT(9),
> +					       en ? BIT(9) : 0);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	return __genphy_config_aneg(phydev, ret > 0);
> +}
> +
>  static int rtlgen_read_status(struct phy_device *phydev)
>  {
>  	int ret, val;

[Severity: Medium]
The pair counts in the link_mode_params[] entry for 500baseT2/Full,
added earlier in this series in net/ethtool/common.c, look like they
will cause trouble here:

	__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T),

That sets both min_pairs and pairs to 2. 10baseT and 100baseT also
use only two pairs but run over regular 4-pair RJ45. They are defined
with min_pairs = 2 and pairs = 4.

phy_caps_medium_get_supported() only keeps a link mode when its
min_pairs is <= the port's pairs and its pairs is >= the port's
pairs. On a gigabit BaseT port pairs is 4, so 2 >= 4 fails and
500baseT2/Full is filtered out. phy_port_update_supported() then
masks port->supported with that result, and phy_setup_ports() masks
phydev->supported with ports_supported. The bit gets stripped from
both.

Today this is hidden only because rtlgen_config_init() sets the bit
after phy_setup_ports() has already run. Suppose the 500baseT2/Full
setup moves to probe or get_features() time, for instance to fix the
stale port and LED trigger state. The mode would then silently
disappear from phydev->supported on these PHYs.

Should the entry be (500, T2, 2, 4, Full, T) to match 10baseT and
100baseT, given that Giga Lite is used on ordinary 4-pair cabling? Or
is pairs = 2 intentional for some reason I'm missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
