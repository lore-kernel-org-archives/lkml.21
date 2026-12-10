Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908734;
	b=uVZQHgjkUdEuiTVDL0aeNZWqUnc8KucipGd9vkbYlhuLE7+4txmiqKd7+9G0f7PDO4yt
	 mH8pnz8ga8sDeqvOGGJwcRG4mCLeSV4n+XJaV5osv6VStHQxwx2mHGolHixWjkzg8bzy3
	 lMaWkr1yp6ADkWjUtQQSYcXj6JeaCJKEha0TIlm5Ri8an/R94+7salE+SNr6GuwPbXjuK
	 r2JDMiJHFRLVB1jbhDSdrvRzL5gFzUVcA+FruZCYH3rvKryu1s2yx/t+rSu5AWvzI2n7p
	 2OIRoAx82NKMqzV1Gr3PeoojBrT8klBw03aIbynx6pNy60445OCrwc4pcd87O73okpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908734;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4flRb9Ov9QLuBoI4di824KuztzWYEvA9sIVIK+zlPZk=;
	b=46wTg4/Jqkb9nWuMJiFObARsv9AfhS88hA1j4SJvyldVtFFy7BSR/LCyj/ckHTqrCmQb
	 V4WA5op3H+MoYnGkU+p0u/HyFU//oM+LqseHsV+UffqEeJuzZeBO+gfzxfCWt9tTwE6UJ
	 kUEOdKJgSVJuDXQqwQYwcrOVMfEYW1l2+tnJHfkZ08DAEunWg0dWh3o8FjFEvepyxcpdu
	 2g/lMw2A6owdPBhZIjn3Z5g6JCUXUezqEHxNAhzbOuoeW6Eb2iODx9SEJcp6E7dvX6kLJ
	 0BYvcox20yc+TLW+rpjbmVXZl9yA0vSWFp540FiBH0zHgFbFd8Yi9a/PoHP+j18KHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e41ITXaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95426606A33A;
	Thu, 10 Dec 2026 13:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e41ITXaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79ECC1F00A13;
	Thu, 10 Dec 2026 13:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908734;
	bh=4flRb9Ov9QLuBoI4di824KuztzWYEvA9sIVIK+zlPZk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e41ITXaXkmBQpPC3rrcuQQjVs7QyE8pUeFtGB0K/DHuYcwzHKpRpbbHa6uMwNs+Al
	 v4WrxGZEgrTQN+mTMo9a+dDAY1PUKYJX2TldrjyFT3GNz0hZRYm/VRpggt2fXX6BpB
	 wxgKaAAztoGpjFiwezenFovf0fSChutT5GZs3IgbG6owyXX7Nmr96jM17XDvqxzl/u
	 nd6wI3Vft1EvMtiQnjfPW4N41wzPggKQy1i2pE91Px5jEciuk+kllj1GB6nmRGAt1b
	 Bs2O2lEcno4c7WRPMXFsRsyyGn/w8QmXTgJuN0v9T9vDCR804vQ+3Vq/GAqJ2ZhNI0
	 l9Ba3MMVsGpDA==
Subject:
 Re: [PATCH net-next 3/4] net: dsa: b53: Allow 2.5G on BCM53134 IMP port
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:18:53 +0000
Message-ID: <179690873307.3148.12507655476899464146@kernel.org>
In-Reply-To: <20261207221352.64396-4-wafgo01@gmail.com>
References: <20261207221352.64396-4-wafgo01@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] b53_phylink_get_caps() now advertises
  PHY_INTERFACE_MODE_2500BASEX/MAC_2500FD on BCM53134 port 8.
- [Low] The subject and body ('Allow 2.5G on BCM53134 IMP port') say the
  change only affects the BCM53134 IMP port.
- [Low] The new comment in b53_phylink_get_caps() says "BCM53134 IMP
  port: 2.5G SGMII to the SoC", but the code adds only…
- [Low] The patch maps SPEED_2500 to PORT_OVERRIDE_SPEED_1000M |
  speed2000 in b53_force_port_config().

--

net: dsa: b53: Allow 2.5G on BCM53134 IMP port

This commit advertises PHY_INTERFACE_MODE_2500BASEX and MAC_2500FD on the
BCM53134 IMP port. It also makes b53_force_port_config() treat SPEED_2500
like the existing 2000 case, so it sets the 1000M speed bits plus the
2000M speed-up bit.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 8db0251952187..2a18a63931031 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1458,6 +1458,7 @@ static void b53_force_port_config(struct b53_device *dev, int port,
>  		reg &= ~speed2000;
>  
>  	switch (speed) {
> +	case SPEED_2500:
>  	case 2000:
>  		if (is5301x(dev) || is58xx(dev))
>  			reg |= speed2000;

[Severity: Low]
The subject says this only affects the BCM53134 IMP port. Doesn't this new
case apply to every b53 variant and port that calls
b53_force_port_config() with speed == 2500?

Before this patch, such a call printed "unknown speed: 2500" and returned
without writing the override register. Now it writes
PORT_OVERRIDE_SPEED_1000M. On any is5301x() or is58xx() chip it also sets
speed2000, which is PORT_OVERRIDE_SPEED_2000M on the IMP port and
GMII_PO_SPEED_2000M on other ports.

Other chips can already reach this path. On SRAB-attached switches,
b53_serdes_phylink_get_caps() advertises 2500BASEX for lane 0:

drivers/net/dsa/b53/b53_serdes.c:b53_serdes_phylink_get_caps() {
    ...
	case 0:
		/* It appears lane 0 supports 2500base-X and 1000base-X */
		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
			  config->supported_interfaces);
		config->mac_capabilities |= MAC_2500FD;
    ...
}

b53_srab_serdes_map_lane() maps port 5 in SGMII mux mode to lane 0.
b53_phylink_mac_link_up() only forces the speed to 2000 for CPU ports on
5301x and BCM58XX:

		if ((is5301x(dev) || dev->chip_id == BCM58XX_DEVICE_ID) &&
		    dsa_is_cpu_port(ds, port)) {
			tx_pause = true;
			rx_pause = true;
			speed = 2000;
		}

Take a fixed-link 2500 on SRAB port 5 that is not one of those CPU ports.
It used to take the error path. Now it gets 1000M plus
GMII_PO_SPEED_2000M written to B53_GMII_PORT_OVERRIDE_CTRL(5).

Should this case be limited to BCM53134? If not, could the commit message
describe the change for the other chips?

[Severity: Low]
Does the 2000M bit really select 2.5G operation on BCM53134? In the tree,
the bit is only ever described as a 2000M setting for BCM5301X:

drivers/net/dsa/b53/b53_regs.h:
#define   PORT_OVERRIDE_SPEED_2000M	BIT(6) /* BCM5301X only, requires setting 1000M */
...
#define   GMII_PO_SPEED_2000M		BIT(7) /* BCM5301X only, requires setting 1000M */

Its only existing user, in b53_phylink_mac_link_up(), has the comment
"Force flow control and 2Gbits/sec on BCM5301x and NSP CPU ports".

If the bit means 2 Gb/s on this chip, phylink and ethtool would report
2500 while the MAC runs at 2000. The BCM6755 sends at the 2500base-x line
rate, so it could overrun the IMP port under load.

The only reason given is "like the vendor driver does". If the hardware
does use this bit for 2500, could the register definitions be updated to
say so?

> @@ -1636,6 +1637,13 @@ static void b53_phylink_get_caps(struct dsa_switch *ds, int port,
>  	if (!(is5325(dev) || is5365(dev)))
>  		config->mac_capabilities |= MAC_1000;
>  
> +	/* BCM53134 IMP port: 2.5G SGMII to the SoC */

[Severity: Low]
This isn't a bug, but the comment says SGMII while the code below only
adds PHY_INTERFACE_MODE_2500BASEX. Phylink treats SGMII and 2500base-x as
separate interface modes, so the comment could lead someone to use
phy-mode = "sgmii" in DT.

Also, b53_regs.h still says PORT_OVERRIDE_SPEED_2000M and
GMII_PO_SPEED_2000M are "BCM5301X only". is58xx() includes
BCM53134_DEVICE_ID, so the new SPEED_2500 case in b53_force_port_config()
is the first path that sets this bit on BCM53134. Should those register
comments be updated as well?

> +	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
> +		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
> +			  config->supported_interfaces);
> +		config->mac_capabilities |= MAC_2500FD;
> +	}

[Severity: Medium]
What happens if port 8 is described with phy-mode = "2500base-x" and
managed = "in-band-status"?

BCM53134 is only probed through b53_mdio ("brcm,bcm53134"). The b53_mdio
ops set neither phylink_mac_select_pcs nor serdes_link_set. Only
b53_srab_ops sets them:

drivers/net/dsa/b53/b53_srab.c:b53_srab_ops = {
    ...
	.phylink_mac_select_pcs = b53_serdes_phylink_mac_select_pcs,
	.serdes_map_lane = b53_srab_serdes_map_lane,
	.serdes_link_set = b53_serdes_link_set,
    ...
};

That leaves this port without a PCS. Phylink stays in MLO_AN_INBAND, and
phylink_mac_pcs_get_state() does:

	pcs = pl->pcs;
	if (pcs)
		pcs->ops->pcs_get_state(pcs, pl->pcs_neg_mode, state);
	else
		state->link = 0;

So the link never comes up and b53_phylink_mac_link_up() is never called.
Even if it were called, its in-band path only does this:

	if (phy_interface_mode_is_8023z(interface) &&
	    dev->ops->serdes_link_set)
		dev->ops->serdes_link_set(dev, port, mode, interface, true);

and serdes_link_set is NULL for b53_mdio. b53_force_port_config() is only
called from the MLO_AN_FIXED branch, so B53_PORT_OVERRIDE_CTRL is never
written. b53_phylink_mac_config() does no IMP setup for this mode either.

The later patch in this series, "net: dsa: b53: Setup BCM53134 IMP SerDes
for 2.5G", adds b53_adjust_53134_serdes() only inside the
mode == MLO_AN_FIXED block of b53_phylink_mac_config(). The in-band case
is still unhandled at the end of the series.

Before this patch, 2500base-x on port 8 failed phylink validation. Now an
in-band configuration passes validation, but the link stays down and the
IMP port is left at its strap/reset settings.

Should in-band mode be rejected for this port, or documented as
unsupported if fixed-link is the only intended setup?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207221352.64396-1-wafgo01%40gmail.com
