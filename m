Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864610;
	b=AbUmOZMUDa5sKjLfafewm50hm54Ztc2VdC9U2ChUQ+pw7aw5/d1h/MgY+wnure2lmg1G
	 Op1DVQFJ6fNIY1K9ofTeKjvFhv3hyDQpAi1SbE8q2h9RHuJ6/41Polb11eo5LMNkGG3cw
	 /4Mfxf+yumg0WKMBUy9LZ60nnBAWOWZBUOzGbPUBkv2kJiX5uoDVI0Ykz/Oml2wxcql81
	 kYXDdA+E0YLUsHVORwEBD6nTAq/RZ6ZbVN+WnkwQDXI/+iwsTcGkeNcjTMYlReh/XCcUg
	 dh12Qwez/mHVpCf9d7GtPXtk+IxOmYkAZ5uazGo3MhWLg16O+CRRKiWhWBV8Rj68dgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864610;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ck5PVwjMmm0b6rA8ApH9vRKxsM55jh3BTIIdha+QUSs=;
	b=SY4o5STGoH/U0IJWlQMlrdqmrfuqrTQbwK5rSmFNQMMLnD7Q0K04WZ9TOoi6+NWI8vZP
	 aTMNEwkjeXQWCOPf/HuiBnLK4W7BXSzKgL3Z416TbgpVtC5bswTLhOlhZc/30mg+rPBzh
	 lVnEUcp1J6yp1aE31RnaClgx/Ed6eZf+UQJ1AXIHFxuXSeaJxDYtOsSrT4xZkxpcbNEv/
	 KQXNL/XiCzaHsLv0DNtVq8rMJ50sVklJX6huFsOPUa+T7uzH3ElZp/QT47KA7ocdoEPxr
	 E17IeStSaO5SDE3HjPM2r3IB1RMv4Yh279rZBKFeIYbsvwhMBDFWmSbVALMkkisqofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPebSP+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A340D606A31A;
	Thu, 10 Dec 2026 01:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPebSP+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 351351F0092B;
	Thu, 10 Dec 2026 01:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864610;
	bh=Ck5PVwjMmm0b6rA8ApH9vRKxsM55jh3BTIIdha+QUSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LPebSP+xlSpXb7b3oCH5Puoeh2BDFmPwYVFtE06aadMa0jxH1t8SOzvNdRRB1+p7u
	 IWjszWcig/CVoL+XMouPZEneg+ukVGYfjZ4jvFfBiIUoYc3Slkq1AlIc+CO9abTxM5
	 Ds5xZaEFiLiAOJqC4+DF75azZAVvypUvHUbogDEfqgugx64+JawvVWLIAaj7QU0zoe
	 Q9uutgcnOFoH6azMNXzxJjJA1UYlji50pX/uHlgcBF2lzOiDi4FzTcUxlVFNcUzT2H
	 h1Ce8UX4jORfWxm59LAycVAAeCEz8a/Tnac+BBDFWv6Dhm4aS6DbLFz8Ozli0Vx+jo
	 0+IEPaQEXkYMA==
Date: Thu, 10 Dec 2026 08:43:04 +0800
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
Subject: Re: [PATCH net-next v5 2/2] net: stmmac: Add glue layer for
 Synaptics SL2610 SoC
Message-ID: <axn1mGhbUrqNuncx@xhacker>
References: <20261204152836.31432-3-jszhang@kernel.org>
 <179648662180.3146.5110527824140503520@kernel.org>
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
In-Reply-To: <179648662180.3146.5110527824140503520@kernel.org>

On Sat, Dec 05, 2026 at 04:03:41PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net: stmmac: dwmac-syna: legacy MDIO fallback bypasses shared
>   MDIO guard
> - [Low] The new driver dwmac-syna.c adds a devicetree ABI that nothing in
>   the tree documents.
> - [Low] The driver does more than the commit message and Kconfig help
>   describe, and the extra behaviour is not obvious.
> 
> --
> 
> net: stmmac: Add glue layer for Synaptics SL2610 SoC
> 
> This commit adds a dwmac glue driver for the DesignWare GMAC controllers
> in the Synaptics SL2610 SoC. The driver gets a syscon regmap and a
> per-MAC interface control register offset from the device tree. It uses
> them to set the PHY interface and to select the master of the shared
> MDIO bus.
> 
> > diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> > new file mode 100644
> > index 0000000000000..b2cb47c0d39e4
> > --- /dev/null
> > +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> 
> [ ... ]
> 
> > +/* Only one MAC can provide the shared external MDIO bus. */
> > +static unsigned long syna_mdio_claimed;
> > +
> > +static void syna_dwmac_release_mdio(void *data)
> > +{
> > +	clear_bit(0, &syna_mdio_claimed);
> > +}
> > +
> > +static int syna_dwmac_claim_mdio(struct syna_dwmac *dwmac)
> > +{
> > +	if (!dwmac->plat->mdio_node ||
> > +	    !of_device_is_available(dwmac->plat->mdio_node))
> > +		return 0;
> > +
> > +	if (test_and_set_bit(0, &syna_mdio_claimed))
> > +		return dev_err_probe(dwmac->dev, -EINVAL,
> > +				     "Shared MDIO bus already claimed\n");
> 
> [Severity: Medium]
> Does this guard cover the case where stmmac falls back to the legacy
> MDIO bus?
> 
> devm_stmmac_probe_config_dt() calls stmmac_mdio_setup(). When the MAC
> node has no mdio child, no phy-handle and no fixed-link, legacy_mdio is
> set and plat->mdio_bus_data is allocated, but plat->mdio_node stays
> NULL.
> 
> In that case both syna_dwmac_claim_mdio() and syna_dwmac_init() return
> 0 early. syna_mdio_claimed is never set, and SYNA_MDIO_MASTER_SEL in
> SYNA_TW_PORT_CTRL is never written. stmmac_mdio_register() only checks
> plat->mdio_bus_data, though. It calls of_mdiobus_register() with a
> NULL node, which registers and scans a live bus on that MAC.
> 
> Suppose MAC0 takes the legacy path. It scans the shared external MDIO
> bus without claiming it. When MAC1 later probes with an available mdio
> child, the claim succeeds and syna_dwmac_init() switches
> SYNA_MDIO_MASTER_SEL to MAC1 underneath MAC0's registered bus. MAC0's
> PHY accesses would then go out through the other MAC. If MAC1 takes
> the legacy path instead, it scans the bus without selecting itself as
> master at all.
> 
> If the legacy auto-probe isn't supported on SL2610, should the driver
> clear plat->mdio_bus_data when there is no available mdio node? Or
> should the claim and the master select key off plat->mdio_bus_data,
> which is the condition stmmac_mdio_register() uses?
> 
> [Severity: Low]
> The commit message only says this adds glue for the SL2610 GMACs. The
> Kconfig help says "This configures the PHY interface through the system
> controller." Could the changelog also describe the shared MDIO handling?
> 
> The two MACs appear to share one external MDIO bus. syna_dwmac_init()
> picks the master by writing SYNA_MDIO_MASTER_SEL in SYNA_TW_PORT_CTRL,
> and the value depends on which RGMIIx_CTRL offset the DT supplied.
> 
> syna_mdio_claimed is module-global. If a second MAC instance has an
> available mdio child node, its whole probe fails here with -EINVAL. That
> Ethernet port is then lost, not just its MDIO bus.
> 
> The syscon offset is only checked against SYNA_RGMII0_CTRL and
> SYNA_RGMII1_CTRL on the MAC that owns the MDIO bus. On the other MAC,
> syna_dwmac_set_phy_intf_sel() writes to whatever offset the DT provides,
> with no check.
> 
> These rules decide how board DTs have to be written. Only one MAC may
> carry an mdio child, and the other has to use a phy-handle into that
> bus. Would it make sense to state them in the commit message, and to
> explain there why the cross-instance global state is needed?
> 
> > +
> > +	return devm_add_action_or_reset(dwmac->dev, syna_dwmac_release_mdio, NULL);
> > +}
> 
> [ ... ]
> 
> > +	dwmac->regmap = syscon_regmap_lookup_by_phandle_args(pdev->dev.of_node,
> > +							     "syna,syscon", 1,
> > +							     &dwmac->rgmii_ctl);
> > +	if (IS_ERR(dwmac->regmap))
> > +		return dev_err_probe(&pdev->dev, PTR_ERR(dwmac->regmap),
> > +				     "Failed to get syscon regmap\n");
> 
> [ ... ]
> 
> > +static const struct of_device_id syna_dwmac_match[] = {
> > +	{ .compatible = "syna,sl2610-dwmac" },
> > +	{ /* sentinel */ }
> > +};
> 
> [Severity: Low]
> This adds the "syna,sl2610-dwmac" compatible. syna_dwmac_probe() also
> requires the "syna,syscon" property: a phandle plus one argument cell,
> which is used as the RGMIIx_CTRL offset. Is there a devicetree binding
> for these?
> 
> I couldn't find a schema for syna,sl2610-dwmac under
> Documentation/devicetree/bindings/net/, and snps,dwmac.yaml doesn't list
> it. The only sl2610 bindings in the tree seem to be syna,sl2610-uart and
> syna,sl2610-spi.

This seems a false alarm, the binding is the first patch of this series

Other issues should have been addressed in v6.

> 
> Without a binding, dtbs_check can't validate board DTs, and checkpatch
> will warn about an undocumented compatible. Nothing states that the
> syscon argument cell must be 0xa18 or 0xa3c, as syna_dwmac_init()
> expects.
> 
> Should a binding patch be posted before or alongside this driver?
> 
> > +MODULE_DEVICE_TABLE(of, syna_dwmac_match);
> 
> [ ... ]
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204152836.31432-1-jszhang%40kernel.org
