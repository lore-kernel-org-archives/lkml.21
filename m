Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003484;
	b=c++bAhcMW76oF+1Rg2A/Cuzhr5a8jQ46q0uSa0ARPxpAXPTGhP4C5/VehNy7W3Fd47xB
	 babm4NGIO2YDB3tkTMLTHu3T9bZmgcpIYWs6jb4Y1wmjVANgGa6Aq6lSdyEobJ/pFdJIt
	 XMBxAXS7nIcMn1Yuz9UKZEb+nfWwDjNAF8I4n52mSIf/qCrYLQFMGwUuJV0pAyTCKPAWm
	 a6rcVMngXl9ISp4rF/criy0e+blGDGg+mXgh9jEXZMDnTnyPSnaMIap6mf1sFN+BkLNGL
	 g1LYEePl44aMx94yR/g79XqkmeopOZVvwhEOoOaUQqWO0C+nZif066fsHpKDqkG2uuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0+cH3UMl5OGO8wooDrtddFxalPJ7hkoR+rHXQ+dM2xA=;
	b=v9XBAYXiTBfUWHB+zjhLqrcCwE2JHrOZdmMld+pXlZjUQaxQporkRRkZs3jCLvyN/yYV
	 Ls3lXVQkm18k1ERoEvgFtJ6SF7gSGoq44XqwUExiSDcoKUxD7NFRCMjse1U1DwlmAt/oi
	 RcJMmaDfzVVpWLYXKPED0bA65yCKGOY3s12z0lknx2rfbYorZ/vZFDTS0qfR7UuerMWHr
	 9iGniZwH4GSqQSa2VNAkN/bgJ3uudIh+osxgQqtNb2003vmTzw0QGRT61fY7eoGM48Pdb
	 Re6rkl/579fgVpuerF/Fs6w443UaugIcbWEAYeF12ezuoETfCdC7tRV23zZsOUrePuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b0D0/QYe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B162B606A31D;
	Fri, 11 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0D0/QYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8491F01D7F;
	Fri, 11 Dec 2026 15:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003484;
	bh=0+cH3UMl5OGO8wooDrtddFxalPJ7hkoR+rHXQ+dM2xA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b0D0/QYe4kX7Z5xuhrIgP42mTHqFVGm8BZRF71Im3n/E81a4yKzqu0XE+kqcYPVve
	 CbgT4F/+AEHT/UVo7Y964hmf2cgkqgFtzHc4aZa6DP58PuBsdVx0hGTc0p6r0+q1aI
	 XSmOVLSoTgY9x4SYVdFbkriQv+5FgByQKNChcT3dFW8NnUtnMNEwsNPLCDPv2sJQYj
	 FOq241Ix3+YTQQQm6wV2VUQb0xbq3nYElkotE7Yz57ubjHOvqZvolgMKZYq22vqF4F
	 0IbDiym1rAOCGpq2yyjboAzMFTzdwDQEqppeN6kqpIg95kdq66dNuRfnKMt5pC3jsc
	 5OnQF6arTYe8Q==
Date: Fri, 11 Dec 2026 23:17:32 +0800
From: Jisheng Zhang <jszhang@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
	davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
	pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, sebastian.hesselbarth@gmail.com,
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, richard.genoud@bootlin.com
Subject: Re: [PATCH net-next v6 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <axwUDEC_YZz6u_HO@xhacker>
References: <20261210004105.7311-3-jszhang@kernel.org>
 <179695103353.3148.15803601221763947710@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179695103353.3148.15803601221763947710@kernel.org>

On Fri, Dec 11, 2026 at 01:03:53AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] syna_dwmac_probe() in
>   drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c frees…
> - [Low] CTL_PHY_INTF_SEL in drivers/net/ethernet/stmicro/stmmac/dwmac-
>   syna.c is defined as GENMASK(4, 1), a 4-bit field.

Both issues should have been addressed in v7

> 
> --
> 
> net: stmmac: Add glue layer for Synaptics SL2610 SoC
> 
> This adds a glue driver for the DesignWare GMACs in the Synaptics SL2610
> SoC. It configures the PHY interface mode and the routing of the shared
> MDC/MDIO signals through the system controller. Only the MAC with an
> enabled MDIO child node provides the shared bus, and a driver-wide atomic
> claim rejects a second provider.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> > new file mode 100644
> > index 0000000000000..29ab6286b1a6b
> > --- /dev/null
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> > @@ -0,0 +1,169 @@
> 
> [ ... ]
> 
> > +#include "stmmac_platform.h"
> > +
> > +#define CTL_PHY_INTF_SEL	GENMASK(4, 1)
> 
> [Severity: Low]
> Is GENMASK(4, 1) the right width for this field? The driver only writes
> the standard 3-bit DWMAC phy_intf_sel encodings, PHY_INTF_SEL_RGMII (1)
> and PHY_INTF_SEL_RMII (4). After FIELD_PREP() these become 0x2 and 0x8,
> so bit 4 (0x10) is never set.
> 
> syna_dwmac_set_phy_intf_sel() does a read-modify-write with this mask:
> 
>     return regmap_update_bits(dwmac->regmap, dwmac->rgmii_ctl, CTL_PHY_INTF_SEL, phyif);
> 
> So bit 4 of the interface control register at 0xa18/0xa3c is cleared
> before every MAC reset, which happens on each open and resume.
> 
> The SL2610 selector might really be bits [3:1], with bit 4 a separate
> control such as a clock direction, clock enable or delay setting. Would
> its boot or firmware value be overwritten here in that case?
> 
> If bit 4 is part of the selector, or reserved within it, could a comment
> or the commit message say so?
> 
> > +#define CTL_PHY_INTF_RGMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RGMII)
> > +#define CTL_PHY_INTF_RMII	FIELD_PREP(CTL_PHY_INTF_SEL, PHY_INTF_SEL_RMII)
> 
> [ ... ]
> 
> > +	plat = devm_stmmac_probe_config_dt(pdev, stmmac_res.mac);
> > +	if (IS_ERR(plat))
> > +		return dev_err_probe(&pdev->dev, PTR_ERR(plat),
> > +				     "dt configuration failed\n");
> > +
> > +	/* Require an explicit, enabled MDIO child; do not scan a legacy bus. */
> > +	if (!of_device_is_available(plat->mdio_node)) {
> > +		devm_kfree(&pdev->dev, plat->mdio_bus_data);
> > +		plat->mdio_bus_data = NULL;
> > +	}
> 
> [Severity: Medium]
> What happens in syna_dwmac_probe() if the MAC has no MDIO child, no
> phy-handle and no fixed-link?
> 
> In that case stmmac_mdio_setup() allocates mdio_bus_data only through the
> legacy path:
> 
> drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_mdio_setup() {
>     ...
> 	legacy_mdio = !of_phy_is_fixed_link(np) && !plat->phy_node;
> 	if (legacy_mdio)
> 		dev_info(dev, "Deprecated MDIO bus assumption used\n");
> 
> 	if (plat->mdio_node || legacy_mdio) {
> 		plat->mdio_bus_data = devm_kzalloc_obj(dev, ...
>     ...
> }
> 
> This block then frees it. Probe still succeeds, but the MAC has no MDIO
> bus and no PHY reference. stmmac_mdio_register() returns early, so
> priv->mii stays NULL:
> 
> 	if (!mdio_bus_data)
> 		return 0;
> 
> On open, stmmac_open()->stmmac_init_phy() finds no phy-handle and falls
> back to the PHY address path.
> 
> With the default phy_addr of -1, open fails with "no phy found" (-ENODEV).
> The log also still says the deprecated MDIO bus assumption is being used.
> 
> phy_addr can also be >= 0. The stmmac phyaddr module parameter is applied
> to every instance in stmmac_dvr_probe(), and the deprecated snps,phy-addr
> property sets it too. Can that lead to a NULL pointer dereference?
> 
> stmmac_init_phy()
>   mdiobus_get_phy(priv->mii, addr)    /* priv->mii == NULL */
>     mdiobus_find_device()
>       return bus->mdio_map[addr];
> 
> The core's missing priv->mii NULL check is older. This glue does seem to
> be the first to make that path reachable from a DT-based platform.
> 
> The syna,sl2610-dwmac.yaml binding requires compatible, clocks,
> clock-names, resets, reset-names, phy-mode and syna,syscon. It does not
> require phy-handle or fixed-link. The rule that non-provider controllers
> must use phy-handle appears only in the description text. A DT that passes
> the schema can therefore reach this path.
> 
> Should probe reject the case where there is no available MDIO child and
> neither plat->phy_node nor a fixed-link is present? The schema could also
> require phy-handle or fixed-link when the MDIO child is absent or
> disabled.
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210004105.7311-1-jszhang%40kernel.org
