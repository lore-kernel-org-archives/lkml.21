Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908736;
	b=S5w4W4AUJ1CPjde/xv4yjKeIEtYlsd/ZJ6utey7l5T+uBxVr2OcvQQg3hvOa/J4HQ53C
	 GOPt4C+OvdABt2sffoT6R9EJkwk9y2DFtNZZELjlYzq7G4SQRG8OV9yZdZOfs+H74iy2m
	 u1oTHdwkwJMPRsPLKrV1EO/m547DPyjOSsB+eGL5WMqjAxs4sr2KVXLo6RwwG8XrxZnoe
	 g2Jk8E8CEIVD3b6cVUdD5uFexd51OrxRhvgW+BJX0PvwBYeW1jG6bhMlW0brRm7V8X1gD
	 JimH6YReJgEJM2968iKR6uYV2CUjewhGAqfRfbEDl0/Sdimdscc+6fd2DZYF5M4szDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908736;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g8h83AlDITZU2Tbdy/LPS52B0HOyrRNpnt1wgjIu3k0=;
	b=BVBOJBr+Uf3wuzYM9Vt9FjF/L/d+pnuycqwa/LzOOxzG6z/rpHZz1kD5WMfYjhY6Ojzk
	 PujBJBfBCQYNZ5V5SeVab43RVKdhgwXd6Q7UPh0qyOkJWKZltMIag5kT3gJZ0gEsolZBg
	 CIb/BUUi2QiTXLgqN55PPJUMZaMfCHVX5jr/+0eXQLYosBX7f11AIJwVwIEt8wGoR1Df8
	 2di64URg1QrsLy6sQOJxa+c6TgPz958Wp/QZyxO7VIj+cQuri7td7/ce330WAYxu1Q+EO
	 NzDrysfSD4uIBS677Y8VwsaQbmC1LkUVnzdgXfoTJrvqdOnyGc5NWoUhFdLMQmOoRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xtg1YenH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65043606A68A;
	Thu, 10 Dec 2026 13:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xtg1YenH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037961F00A1C;
	Thu, 10 Dec 2026 13:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908736;
	bh=g8h83AlDITZU2Tbdy/LPS52B0HOyrRNpnt1wgjIu3k0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xtg1YenHCSW9amSqhbqnBkoKZBFeT7c2j//QslDWz4UL2N4hNF31iYX3wC7xH+zOe
	 VIzE158HXubqCT3Bi6k5gOoKG3agr+aUaJWK525zvUbtDCDijSVELbHy15QmLSuT8+
	 ZIw3IFFegOqRCT5BdHO6xnwV2FQdByvUJGRg3LuZWY9v7PSZoBKiGUiGaHizw+bqNy
	 5dphKzrqZ+fY9KO77toeBRDz3aYivtb75gFcD/morvtOeBiXKQNw5av9FLespj7/C9
	 4Y7FJMdq6pRmUno0bVlzUuS3NKLdRclU92wuQghO2VqTsVJvPG4fSgX4QVNqDXY4yp
	 2FEERyaQio0aQ==
Subject:
 Re: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 13:18:54 +0000
Message-ID: <179690873454.3148.1949339044544269665@kernel.org>
In-Reply-To: <20261207221352.64396-5-wafgo01@gmail.com>
References: <20261207221352.64396-5-wafgo01@gmail.com>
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

- [Medium] The SerDes BMCR write in b53_adjust_53134_serdes() does not go
  through the block window that every other write in the sequence uses.
- [Low] Series ordering leaves one commit where 2.5G boards have a broken
  CPU port, and the commit message does not state the dependency.
- [Low] The BCM53134 IMP SerDes bring-up is written into
  b53_phylink_mac_config() as raw magic-number register writes, instead…
- [Low] b53_adjust_53134_serdes() writes B53_53134_SGMII_IMP_EN (BIT(0))
  to the whole 8-bit SGMII control register (page 0xe6, offset 0x00)…

--

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

When the BCM53134 CPU port is a 2500base-x fixed-link, this patch
programs the IMP SerDes from b53_phylink_mac_config(). It sets the IMP
enable bit in the SGMII control register. It then runs a sequence taken
from the vendor driver that puts the lane into fiber mode and forces 2.5G.

> The IMP port of BCM53134 is a SerDes. Until now it worked only
> because CFE did set it up. After a switch reset it is in default
> mode and no traffic passes.

[Severity: Low]
Should the commit message say that the switch reset it refers to was
only added earlier in this series?

Before this series, nothing reset a BCM53134 on non-BCM47xx platforms:

- Without CONFIG_BCM47XX, b53_switch_get_reset_gpio() returned
  ERR_PTR(-ENODEV), so b53_switch_reset_gpio() returned early.
- b53_switch_reset() only soft-resets is539x() and BCM58XX/BCM583XX
  chips.

So the CFE SerDes setup always survived probe.

The reset first becomes possible with "net: dsa: b53: Get reset GPIO from
device tree". Then "net: dsa: b53: Allow 2.5G on BCM53134 IMP port" makes
2500base-x a valid CPU port mode. Only this commit reprograms the SerDes.

Take a DT with reset-gpios and a 2500base-x fixed-link CPU port. At "net:
dsa: b53: Allow 2.5G on BCM53134 IMP port", wouldn't its CPU port pass no
traffic?

Could the patches be reordered or squashed to close this bisect hole?

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 2a18a63931031..3b2ea282d00e1 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switch *ds, int port,
>  		phy_modes(interface));
>  }
>  
> +static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 val)
> +{
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    reg & 0xfff0);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
> +}
> +
> +/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
> +static void b53_adjust_53134_serdes(struct b53_device *dev)
> +{
> +	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
> +		   B53_53134_SGMII_IMP_EN);

[Severity: Low]
Is this meant to overwrite the whole 8-bit register at page 0xe6, offset
0x00?

b53_regs.h only defines BIT(0) of this register. Any other bits, whether
set by straps, by CFE or reserved, would be cleared.

The other port setup helpers in this driver all read before they write:
b53_adjust_531x5_rgmii(), b53_adjust_63xx_rgmii(),
b53_force_port_config() and b53_adjust_5325_mii().

BCM53134 also has port 5 enabled besides the IMP. If this register holds
fields for another SGMII-capable port, would those be silently cleared?

Could this read the register with b53_read8() first, or add a comment on
why the full write is needed?

> +
> +	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
> +	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
> +	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
> +	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
> +	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
> +		    0x8000);
> +	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
> +		    BMCR_FULLDPLX | BMCR_SPEED1000);

[Severity: Medium]
Does this BMCR write actually reach the combo-core BMCR?

Every other write in this sequence goes through 0x20 + (reg & 0xf) * 2,
which is the block-mapped MII 0x10-0x1f window. This write selects block
0x8000 and then writes raw page offset 0x00, which is MII register 0.

The blocks used here belong to the same Broadcom XGXS/SerDes family that
bnx2 (5709S) and b53_serdes.c drive:

- 0x8000 is XGXSBLK0.
- 0x8300 is the digital block.
- 0x8308 is MISC1, and 0xc010 is FORCE | 2.5G.

Both of those drivers reach the combo BMCR through the Combo-IEEE0 block
0xffe0 at MII 0x10:

drivers/net/ethernet/broadcom/bnx2.c:bnx2_init_5709s_phy() {
    ...
	bp->mii_bmcr = MII_BMCR + 0x10;
    ...
	bnx2_write_phy(bp, MII_BNX2_BLK_ADDR, MII_BNX2_BLK_ADDR_COMBO_IEEEB0);
    ...
}

drivers/net/dsa/b53/b53_serdes.c:
	reg = b53_serdes_read(dev, lane, B53_SERDES_MII_REG(MII_BMCR),
			      SERDES_MII_BLK);

drivers/net/dsa/b53/b53_serdes.h:
#define B53_SERDES_MII_REG(x)		(0x20 + (x) * 2)
#define SERDES_MII_BLK			0xffe0

On 5709S, raw registers 0x00-0x0f are AER/MMD-mapped, not the combo
BMCR. If BCM53134 works the same way, the combo BMCR keeps its reset
default with CL37 autoneg enabled while MISC1 forces 2.5G.

Could the IMP link then still fail to come up after a GPIO reset, which
is the case this patch is meant to fix?

Raw MII 0x00-0x0f is not block-mapped in this scheme, so the block 0x8000
select just before it would have no effect. Could the vendor sequence
have been transcribed differently at this step?

> +	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */
> +}
> +

[ ... ]

> @@ -1678,6 +1702,11 @@ static void b53_phylink_mac_config(struct phylink_config *config,
>  		if (is531x5(dev) && phy_interface_mode_is_rgmii(interface))
>  			b53_adjust_531x5_rgmii(ds, port, interface);
>  
> +		if (dev->chip_id == BCM53134_DEVICE_ID &&
> +		    port == B53_CPU_PORT &&
> +		    interface == PHY_INTERFACE_MODE_2500BASEX)
> +			b53_adjust_53134_serdes(dev);
> +

[Severity: Low]
Would this SerDes bring-up fit better as a phylink_pcs than as raw
register writes in b53_phylink_mac_config()?

The call only runs inside the existing mode == MLO_AN_FIXED block.
However, b53_phylink_get_caps() advertises 2500BASEX and MAC_2500FD for
the BCM53134 CPU port in any AN mode:

	if (dev->chip_id == BCM53134_DEVICE_ID && port == B53_CPU_PORT) {
		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
			  config->supported_interfaces);
		config->mac_capabilities |= MAC_2500FD;

So a CPU port described with a phy-handle (MLO_AN_PHY) passes validation
but never gets the SerDes init.

b53_phylink_mac_select_pcs() returns no PCS for this chip, so phylink
cannot see the SerDes state. In-band mode would always report link = 0.

The patch also adds a second block-address accessor,
b53_53134_serdes_write(), next to the existing b53_serdes_write_blk() in
b53_serdes.c. That one is hardwired to page 0x16 and only built with
CONFIG_B53_SERDES, so reusing it isn't trivial.

Also, unlike b53_adjust_531x5_rgmii(), b53_adjust_53134_serdes() logs
nothing, so a skipped setup leaves no trace.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207221352.64396-1-wafgo01%40gmail.com
