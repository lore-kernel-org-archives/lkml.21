Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200793;
	b=oFlR1rdGQ3+EltgvW3O5Rg3c8551kkTL+k9+HbVO+A0myaWGPG30eIPw1A4rikFrXDwS
	 a4KZXwLq3JIg9SEUxBdu6Qg2BmmbQkq2LqYjM/Jy1j8bKLLLMSDjUMPtjzweF+mj1EDvC
	 Cw/N9ZZmKql5Bm7AHc0MmghHZEtYsG16a+K1pgrqe8wy6sCcQQyWEGqDxSZpi17GyKR0H
	 jSpnOF+9SHVQrMVf091id4Iku6jMGKAWMNU3ufq2R6r8CHaoZFRS8rS925nBL9QExtITr
	 3uKjAGoHrlkxkXiYLMySP5S4OEiElrF6rIwOAi9ZWKoWP5vh1wzsG3nRMS09MVwzuXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200793;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=H/GsXlN6oZSW91atI1D/Gl8M2PBrApvsCMaIRI3sZCo=;
	b=KrCdHWDv44y3XSK9tLE320Yk9Y3zUgAvdSJRt56XuKNoMIpH+31U51hubutzG5G9oprw
	 wrsbPe3vtIPpVNTdIutAWYgNQAQ1lVJ/xIvYRMOQAh7Lb+0CJlCEBMbhf1MZJOnkJSv7u
	 EnJrK+JdO3Roh8d1B8UHkrGoZyjSof3l8vOh7YWYsdPNtyr/2TBnf4Ra/S4YlsYw4CW/B
	 CihRJAQ5BxSAEgGcRZwU/ZrnLeIvI1tMZCSA/ApaRy/tq3IssL8VYtZ5R5kLmNi/LKv1l
	 uSK5GoIUX3S8H7WFCFDnTf+pSqPBaktjiGgtYy4kIHklyZEHYFXnq6UHKBhrHGHF3Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0KCPoDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BBE606A6A9;
	Sun, 13 Dec 2026 22:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y0KCPoDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4917C1F01567;
	Sun, 13 Dec 2026 22:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200793;
	bh=H/GsXlN6oZSW91atI1D/Gl8M2PBrApvsCMaIRI3sZCo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Y0KCPoDQMbNxeDDYGyMlKapf6hZ/9u/M9EXwvtRTYtAmJTdHoKpblpvV67b+1qMjr
	 OAthT8ba7eWMN5rpYBesTYLE+BpJliS/zSjyQJaRsVDz5W1xw+OrcMdRkyDUUpe6o0
	 DvgD6YlMUTzAstq9lsl1PR+0k5zdxmTq9P+iqcn0v0GZ2j8m9waBV+5gt2A046pHAd
	 M1jAxqc3mlw2+Wd6SmoB0FHfDnDaNNpDh+EvysjsX9sU7r7hc8jcm4Gms74uzbYeU5
	 /YO7V955Ux8/p6pHBnCbnL5ftNXLjfBaqgpVZprTkMyT983imS73q/WbanvCOKSxwj
	 dXY30fLh9wv/Q==
Subject:
 Re: [PATCH net-next v2 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 22:26:31 +0000
Message-ID: <179720079183.3136.17404365504694514561@kernel.org>
In-Reply-To: <20261209213540.409737-5-wafgo01@gmail.com>
References: <20261209213540.409737-5-wafgo01@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The BCM53134 IMP SerDes setup can be skipped without any
  error.
- [Medium] The new MDIO host uses the shared b53_serdes PCS but has no
  way to report link changes.
- [Medium] For BCM53134, b53_serdes_config() returns
  b53_serdes_53134_config(dev, lane, interface) and ignores both…
- [Medium] b53_serdes_53134_config() ignores the return values of its
  register reads and uses uninitialized stack variables when a read…
- [Low] The BCM53134 PCS is only partly adapted.
- [Low] Every BCM53134 pcs_config call runs the full disruptive sequence.

--

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

This patch connects the existing b53_serdes PCS to the MDIO driver for the
BCM53134 IMP port. On this chip the SerDes is reached through the port 4
MII page and has a single lane. A 53134-specific pcs_config path sets
DETECT2P5_CTRL, forces 2.5G fiber mode, restarts the PLL sequencer and
waits for PLL lock.

> diff --git a/drivers/net/dsa/b53/b53_mdio.c b/drivers/net/dsa/b53/b53_mdio.c
> index fc1ce57a80a36..3fd1abc5985fa 100644
> --- a/drivers/net/dsa/b53/b53_mdio.c
> +++ b/drivers/net/dsa/b53/b53_mdio.c

[ ... ]

> @@ -281,6 +292,11 @@ static const struct b53_io_ops b53_mdio_ops = {
>  	.write64 = b53_mdio_write64,
>  	.phy_read16 = b53_mdio_phy_read16,
>  	.phy_write16 = b53_mdio_phy_write16,
> +#if IS_ENABLED(CONFIG_B53_SERDES)
> +	.phylink_mac_select_pcs = b53_serdes_phylink_mac_select_pcs,
> +	.serdes_map_lane = b53_mdio_serdes_map_lane,
> +	.serdes_link_set = b53_serdes_link_set,
> +#endif
>  };

[Severity: Medium]

The MDIO host now uses the shared b53_serdes PCS. How does phylink learn
about link changes on it?

b53_serdes_init() sets pcs->dev, pcs->lane and pcs->pcs.ops, but leaves
pcs->pcs.poll false. The existing SRAB user does not need polling.
b53_srab_ops.irq_enable sets up a per-port interrupt, and its handler
calls b53_port_event().

b53_mdio_ops has no irq_enable, and nothing on the MDIO path calls
b53_port_event(). phylink_pcs_poll_start() only polls a PCS when:

	if (pl->pcs && pl->pcs->poll && pl->cfg_link_an_mode == MLO_AN_INBAND)
		mod_timer(&pl->link_poll, jiffies + HZ);

Suppose the CPU port uses 2500base-x with managed = "in-band-status".
b53_serdes_53134_config() returns once the PLL locks, which can be before
the link is up.

If the first resolve sees link down, what triggers another resolve? Should
pcs.poll be set for the MDIO host, as other DSA PCS drivers without a link
IRQ do?

> @@ -342,6 +358,14 @@ static int b53_mdio_probe(struct mdio_device *mdiodev)
>  
>  	dev_set_drvdata(&mdiodev->dev, dev);
>  
> +	/* The SerDes setup needs to know the chip */
> +	if (b53_switch_detect(dev))
> +		return dev_err_probe(&mdiodev->dev, -EINVAL,
> +				     "failed to detect switch\n");
> +
> +	if (dev->chip_id == BCM53134_DEVICE_ID)
> +		b53_serdes_init(dev, B53_CPU_PORT);

[Severity: Medium]

The return value of b53_serdes_init() is dropped here. Can the IMP SerDes
setup be skipped without any message? That would bring back the problem
the commit message describes: "After a switch reset it is in default mode
and no traffic passes".

With CONFIG_B53_SERDES=n, the serdes ops are compiled out of b53_mdio_ops.
The stub in b53_serdes.h returns an error without logging anything:

static inline int b53_serdes_init(struct b53_device *dev, int port)
{
	return -ENODEV;
}

B53_SERDES is still "default ARCH_BCM_NSP". The new "depends on
B53_SERDES || !B53_SERDES" on B53_MDIO_DRIVER only constrains linking.

On non-NSP platforms with an external BCM53134 on MDIO, B53_SERDES is off
by default. On those platforms b53_serdes_53134_config() is never built.

With CONFIG_B53_SERDES=y, b53_serdes_init() can also fail. If its ID read
returns 0 or 0xffff, dev->pcs[0].dev stays NULL. Then
b53_serdes_phylink_mac_select_pcs() returns NULL, and probe still
succeeds. The SRAB caller does check this return value.

b53_phylink_get_caps() still advertises 2500BASE-X for the 53134 CPU port
without checking for a PCS:

	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
			  config->supported_interfaces);
		config->mac_capabilities |= MAC_2500FD;
	}

So phylink accepts a 2500base-x CPU port that has no PCS. In fixed-link
mode only b53_force_port_config() and b53_force_link() run.

The earlier patch in this series, "net: dsa: b53: Get reset GPIO from
device tree", makes boards with reset-gpios reset the switch. In the
default configuration such a board would reset the BCM53134 and never
reprogram the IMP SerDes.

Would it make sense to imply or select B53_SERDES here? Checking the
b53_serdes_init() result for BCM53134, or advertising 2500BASE-X only
when the PCS exists, would also help.

The setup also only runs when the CPU port phy-mode is 2500base-x, since
select_pcs returns NULL for anything other than 802.3z or SGMII. Could the
commit message mention that requirement?

> +
>  	ret = b53_switch_register(dev);

[ ... ]

> diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_serdes.c
> index 7460122f6abca..8fd00f90bb7c4 100644
> --- a/drivers/net/dsa/b53/b53_serdes.c
> +++ b/drivers/net/dsa/b53/b53_serdes.c

[ ... ]

> @@ -65,6 +80,64 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 lane,
>  	return b53_serdes_read_blk(dev, offset, block);
>  }
>  
> +/* Force the BCM53134 IMP SerDes to 2.5G fiber mode, sequence from the
> + * vendor driver.
> + */
> +static int b53_serdes_53134_config(struct b53_device *dev, u8 lane,
> +				   phy_interface_t interface)
> +{
> +	unsigned int timeout = 10;
> +	u16 ctrl, sts;
> +	u32 reg;
> +
> +	if (interface != PHY_INTERFACE_MODE_2500BASEX)
> +		return -EINVAL;
> +
> +	b53_read32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, &reg);
> +	reg &= ~DETECT2P5_CTRL_VALUE_MASK;
> +	reg |= FIELD_PREP(DETECT2P5_CTRL_VALUE_MASK, 1);
> +	b53_write32(dev, B53_53134_SGMII_PAGE, B53_53134_DETECT2P5_CTRL, reg);

[Severity: Medium]

reg is uninitialized, and the return value of b53_read32() is not checked.
Can this write uninitialized stack data into bits 31:8 of DETECT2P5_CTRL?

b53_mdio_read32() returns without writing *val when b53_mdio_op() fails.
That covers a page select or address write error, and the -EIO completion
timeout.

The following b53_write32() calls b53_mdio_op() again. So the write can
succeed after a transient read failure.

The PLL lock poll further down does the same with an uninitialized sts:

	do {
		b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
			   &sts);
		if (sts & SGMII_STATUS_PLL_LOCK)
			break;

There is one more case. b53_mdio_op() can succeed and then the final read
in b53_mdio_read16() can fail. The negative errno is then stored in the
u16:

	*val = mdiobus_read_nested(bus, BRCM_PSEUDO_PHY_ADDR, REG_MII_DATA0);

-EIO becomes 0xfffb and -ETIMEDOUT becomes 0xff92. Both have BIT(11) set.

Wouldn't the loop then break on the first pass and report the PLL as
locked? In that case "IMP SerDes PLL did not lock" is never printed.

> +
> +	ctrl = b53_serdes_read(dev, lane, B53_SERDES_XGXS_CONTROL,
> +			       SERDES_XGXSBLK0_BLK);
> +	ctrl &= ~XGXS_CONTROL_START_SEQ;
> +	b53_serdes_write(dev, lane, B53_SERDES_XGXS_CONTROL,
> +			 SERDES_XGXSBLK0_BLK, ctrl);

[Severity: Low]

Every pcs_config call on BCM53134 stops the PLL sequencer here. It then
rewrites DIGITAL_CONTROL1, DIGITAL_MISC1, DIGITAL5_MISC6 and BMCR and waits
for PLL lock again. This happens even when the hardware is already in the
requested mode.

The pcs_config() documentation in include/linux/phylink.h says:

 * pcs_config() will be called when configuration of the PCS is required
 * or when the advertisement is possibly updated. It must not unnecessarily
 * disrupt an established link.

phylink_change_inband_advert() calls pcs_config from
phylink_ethtool_set_pauseparam() and phylink_ethtool_ksettings_set() in
in-band mode, even when nothing changed.

If port 8 is ever bound to a netdev in in-band mode, would each such
ethtool call drop the SerDes link for up to about 20 ms? The NSP path only
does a read-modify-write of FIBER_MODE_1000X and never restarts the
sequencer.

> +
> +	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL_CONTROL(1),
> +			 SERDES_DIGITAL_BLK,
> +			 FIBER_MODE_1000X | SIGNAL_DETECT_EN |
> +			 INVERT_SIGNAL_DETECT | COMMA_DET_EN);
> +	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL_MISC1,
> +			 SERDES_DIGITAL_BLK,
> +			 MISC1_REFCLK_SEL_50MHZ | MISC1_FORCE_2P5G);
> +	b53_serdes_write(dev, lane, B53_SERDES_DIGITAL5_MISC6,
> +			 SERDES_DIGITAL5_BLK, MISC6_OS2_MODE);
> +	b53_serdes_write(dev, lane, B53_SERDES_MII_REG(MII_BMCR),
> +			 SERDES_MII_BLK, BMCR_FULLDPLX | BMCR_SPEED1000);

[Severity: Medium]

Writing BMCR_FULLDPLX | BMCR_SPEED1000 clears BMCR_ANENABLE whatever
neg_mode phylink passed. For this chip b53_serdes_config() drops neg_mode
and advertising:

	if (dev->chip_id == BCM53134_DEVICE_ID)
		return b53_serdes_53134_config(dev, lane, interface);

The pcs_config() contract in include/linux/phylink.h says "When operating
in %MLO_AN_INBAND, inband should always be enabled, otherwise inband should
be disabled."

b53_pcs_ops has no .pcs_inband_caps, so phylink_pcs_neg_mode() does not
rule out in-band. With 2500base-x and managed = "in-band-status" it can
pass PHYLINK_PCS_NEG_INBAND_ENABLED.

phylink would then think in-band AN is on while the hardware has it off.
The other shared ops also assume AN works:

- b53_serdes_an_restart() sets BMCR_ANRESTART on a PCS with AN disabled.
- b53_serdes_get_state() takes an_complete from BMSR and pause from the AN
  result.

Could a pcs_inband_caps that returns LINK_INBAND_DISABLE for BCM53134 be
added? Honouring neg_mode here would also work.

[ ... ]

> diff --git a/drivers/net/dsa/b53/b53_serdes.h b/drivers/net/dsa/b53/b53_serdes.h
> index 3d367c4df4d9b..04e856c37b57a 100644
> --- a/drivers/net/dsa/b53/b53_serdes.h
> +++ b/drivers/net/dsa/b53/b53_serdes.h
> @@ -91,12 +91,36 @@

[ ... ]

> +/* BCM53134 IMP SGMII registers */
> +#define B53_53134_SGMII_PAGE		0xe6
> +#define B53_53134_DETECT2P5_CTRL	0x00
> +#define  DETECT2P5_CTRL_VALUE_MASK	GENMASK(7, 0)
> +#define B53_53134_SGMII_STATUS		0x40
> +#define  SGMII_STATUS_LNK_STAT		BIT(0)
> +#define  SGMII_STATUS_SPD_2P5G		BIT(9)
> +#define  SGMII_STATUS_PLL_LOCK		BIT(11)

[Severity: Low]

SGMII_STATUS_LNK_STAT and SGMII_STATUS_SPD_2P5G are defined but never used.
Is b53_serdes_get_state() valid on BCM53134?

pcs_config now has a 53134-specific path. pcs_get_state does not, and it
still uses the Northstar Plus layout. It reads B53_SERDES_DIGITAL_STATUS
in SERDES_DIGITAL_BLK, through the port 4 MII page, for link, speed,
duplex and pause:

	dig = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_STATUS,
			      SERDES_DIGITAL_BLK);

The unused definitions suggest the chip reports link status on page 0xe6.

Adding .serdes_link_set = b53_serdes_link_set to b53_mdio_ops also has an
effect. In in-band mode, b53_phylink_mac_link_down() and link_up() now
toggle BMCR_PDOWN on the 53134 SerDes. Is that intended? The commit message
does not mention it.

This only affects in-band (MLO_AN_INBAND) setups. Fixed-link never calls
pcs_get_state, and the mac link hooks return early for MLO_AN_FIXED.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209213540.409737-1-wafgo01%40gmail.com
