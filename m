Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793227;
	b=FpbpoDVrRWv94PzbFm9iqAx2iV1AFoty2qh5Ljnxi4w0KOMhiFX4xfgB69cQK76chuQQ
	 GhEzGCPLE2Wle1G8WL0lDV5hJ9WJrdwi1uxAnKZs45TGkT8WxSDnhvRAZAMkIeeiyT0qy
	 co0+0rVjZnVqPPMf2h4Ez0kJjk/LnUf7nkOAQsKGXWJ+K9Ky/wrMGCLTtxkSqpCNppIC5
	 vFEoCBZTyjLjWaXdbP5qj6E2T4uqzevDcZVTqjMxEwTYnGEmGQ/w4K1cgTvNjFK76w2b6
	 cfEZ3sXSs7KdX/uvW5gXUnn9Dxnbi1I/mpURYAhJVPEarvBu40O52x95ZYxQo7Y3WRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793227;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mVANSePReFw8lqqTWOQfUkFw2cU6F7g5/AF2dm3rtdg=;
	b=hs3Ihi87epfmOemQuJod4cDwbA0gYbi8A9BHKbcfYpIWl4txkuJ3726mrLkv9olLoxf2
	 4f4nDGfnYLihWeOf3DlYVxnwfUR3nDqkzz53rrlGoBzz2xLrKfMm1Irb1QRANi0c+fkW6
	 9mJ8JArfwmUJVnDw++jHQQ5XS9lOGTfskFEir1huXTTtduIbGJ+Niy6x5lktSuc7i5sln
	 DPnT4QF2osWohzVYTfyGa3Oy//cTDVhVDrP9LtJ9P3LhKY+wrgU2KvAL38W12HCeyFspu
	 l/YmKZGzymLpMtGGo59guLWNF4Q4wTy3B1mrfm5oPMII3EuLILuTRDkHEgl33viJcCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEenof70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314D0606A31D;
	Wed,  9 Dec 2026 05:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEenof70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F022F1F00A04;
	Wed,  9 Dec 2026 05:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793226;
	bh=mVANSePReFw8lqqTWOQfUkFw2cU6F7g5/AF2dm3rtdg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FEenof702Oi5V2E0k/g+HAiIH0rN67y3Fg6CCOBZbA5/YxZ232uXEKSZ1ZVuBSKPy
	 SVWBfmM4VGDHndgWixbfahQoc7kBhK7wXjhwPrw49VxTe1ri896Hut/A+ndAt0Bdwm
	 /exKty48uGRNYIwCkecbYVf2Etsdi1059USBZjmeM1piE2U7a8ye4TVKEFgZozrZkd
	 ElYGh66yur7bCFDiYNdlUSd8KtT/vMnmuesuEW5w216J+dj4evRV8GpgwuwdlrLHvQ
	 +y/5ROD/iwio+t9TJJS7/taUdBOpeU0+L3QDEsL4rQC3Rfv4UmnF555tA6Mur+K78S
	 cP5C1XE0vZM+g==
Subject: Re: [PATCH net-next v2 1/4] net: ethtool: add 500baseT2 link mode
From: netdev-bot+sashiko@kernel.org
To: hskim@dilluti0n.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 maxime.chevallier@bootlin.com, daniel@makrotopia.org, nic_swsd@realtek.com,
 andrew+netdev@lunn.ch, linux-kernel@vger.kernel.org, javen_xu@realsil.com.cn,
 bjorn@kernel.org
Date: Wed, 09 Dec 2026 05:13:45 +0000
Message-ID: <179679322548.3148.11909285611172581520@kernel.org>
In-Reply-To: <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-1-5b84410edb9f@dilluti0n.com>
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

- [Medium] This patch adds SPEED_500 as a new uAPI speed, but the bonding
  802.3ad speed mapping in drivers/net/bonding/bond_3ad.c was not…
- [Medium] The link_mode_params entry for 500baseT2 is
  `__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T)`, i.e.…
- [Low] net: ethtool: changelog omits 500baseT2 UAPI rationale and GMII
  restriction

--

net: ethtool: add 500baseT2 link mode

This commit adds ETHTOOL_LINK_MODE_500baseT2_Full_BIT and the SPEED_500
uAPI constant. It also adds the matching LINK_CAPA_500FD phylib
capability, which is advertised for GMII interfaces.

> diff --git a/include/uapi/linux/ethtool.h b/include/uapi/linux/ethtool.h
> index 9e60c17b48c81..aa978de7390af 100644
> --- a/include/uapi/linux/ethtool.h
> +++ b/include/uapi/linux/ethtool.h

[ ... ]

> @@ -2204,6 +2205,7 @@ enum ethtool_link_mode_bit_indices {
>   */
>  #define SPEED_10		10
>  #define SPEED_100		100
> +#define SPEED_500		500

[Severity: Low]
The changelog says what is added but not why. This adds a new link
mode bit and a new SPEED_ constant to include/uapi/linux/ethtool.h,
and both become permanent once merged. Could the commit message also
explain the reason for them?

500 Mbps over two pairs is not an IEEE 802.3 mode. From the rest of
the series, the motivation seems to be Realtek's proprietary Giga Lite
mode, which is used by "net: phy: realtek: add Giga Lite support" and
"r8169: enable Giga Lite on RTL8168H/EP/FP". Anyone who later runs git
blame on ETHTOOL_LINK_MODE_500baseT2_Full_BIT or SPEED_500 will find
only this commit. It would help to name Giga Lite here and say that it
is a vendor extension and not a standard mode. Earlier non-standard
additions, such as the BroadR-Reach link mode added for bcm54811,
described the motivating mode in the uAPI commit itself.

The phy_caps_from_interface() change also needs a sentence in the
changelog. The new check grants LINK_CAPA_500FD only when interface is
PHY_INTERFACE_MODE_GMII. It sits outside the RGMII/SGMII/QSGMII/GMII
fallthrough that every other gigabit capability uses, so RGMII and
SGMII users never get the capability. The in-code comment says the
only PHYs known to support 500baseT2 are attached over GMII. The
changelog does not say which PHYs those are, or why GMII in particular
is the right gate. Could you spell that out? Could you also say what a
future driver using a different interface mode would need to change
to expose 500baseT2?

[Severity: Medium]

SPEED_500 is now a valid speed. Should the bonding 802.3ad speed mapping
in drivers/net/bonding/bond_3ad.c be updated to match?

enum ad_link_speed_type has no AD_LINK_SPEED_500MBPS. __get_link_speed()
has no case for SPEED_500, so a slave that reports 500 Mbps takes the
default branch:

drivers/net/bonding/bond_3ad.c:__get_link_speed() {
    ...
		default:
			/* unknown speed value from ethtool. shouldn't happen */
			if (slave->speed != SPEED_UNKNOWN)
				pr_err_once("%s: (slave %s): unknown ethtool speed (%d) for port %d (set it to 0)\n",
				...
			speed = 0;
    ...
}

This seems to cause the following:

- ad_update_actor_keys() builds the LACP actor key with speed 0 and logs
  "speed changed to 0 on port N".

- Because speed is 0, it takes the !speed branch and skips setting
  AD_PORT_BEGIN. A real speed change, such as a downshift from 1000 to
  500, then does not restart the LACP state machine.

- __get_agg_bandwidth() also has no 500 Mbps case and returns 0 for the
  aggregator, so ad_select=bandwidth can pick the wrong aggregator.

This case can happen later in the same series. "net: phy: realtek: add
Giga Lite support" makes the PHY report SPEED_500, and "r8169: enable
Giga Lite on RTL8168H/EP/FP" sets MAC_500FD. An RTL8168H/EP/FP bond slave
linked at Giga Lite would therefore reach this path. No patch in the
series touches bond_3ad.c.

Earlier speed additions such as SPEED_800000 and SPEED_1600000 did update
these tables.

> diff --git a/net/ethtool/common.c b/net/ethtool/common.c
> index ec67fbd6bb86a..f8fc67e1f3a2c 100644
> --- a/net/ethtool/common.c
> +++ b/net/ethtool/common.c

[ ... ]

> @@ -469,6 +471,7 @@ const struct link_mode_info link_mode_params[] = {
>  	__DEFINE_LINK_MODE_PARAMS(1600000, KR8, Full, K),
>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8, Full, D),
>  	__DEFINE_LINK_MODE_PARAMS(1600000, DR8_2, Full, D),
> +	__DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 2, Full, T),

[Severity: Medium]

Is (2, 2) the right pair encoding for this mode? It sets both min_pairs
and pairs to 2, which says 500baseT2 only works on a BASE-T port with
exactly 2 pairs.

phy_caps_medium_get_supported() in drivers/net/phy/phy_caps.c keeps a
pair-aware mode only when:

		if (link_mode_params[i].mediums & BIT(medium) &&
		    (!link_mode_params[i].min_pairs ||
		      (link_mode_params[i].min_pairs <= pairs &&
		      link_mode_params[i].pairs >= pairs)))
			linkmode_set_bit(i, supported);

On a 4-pair port the check "pairs >= 4" fails for this entry, so the mode
is dropped. Here is the path:

phy_setup_ports()
  phy_default_setup_single_port()
    port->pairs = 4 (taken from 1000baseT)
  phy_add_port()
    phy_port_update_supported()
      phy_caps_medium_get_supported(.., BASET, 4)

The same happens for a DT-described port with pairs = <4>.

500baseT2 is then missing from port->supported, which user space sees
through ETHTOOL_A_PORT_SUPPORTED_MODES. phy_setup_ports() then ANDs
phydev->supported with that mask, so the mode is removed from
phydev->supported as well.

10baseT and 100baseT also use 2 pairs of a 4-pair cable, and they are
encoded as (2, 4). Giga Lite also runs over ordinary 4-pair RJ45 cabling.

Should this be __DEFINE_LINK_MODE_PARAMS_PAIRS(500, T2, 2, 4, Full, T)?

The only user in this series, rtlgen_config_init() from "net: phy:
realtek: add Giga Lite support", avoids the filter only because it sets
the bit in config_init(), which runs after the probe-time
phy_setup_ports(). A PHY driver that declares 500baseT2 in get_features()
or probe would silently lose the mode.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-giga-lite-v2-0-5b84410edb9f%40dilluti0n.com
