Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282138;
	b=q17vdF2NbKhyf3OyLyGSaRMMy9KInmEok+A82Dofbt+9lVQ/aN5YNq1aBf7MO1uwF/wu
	 /U4oYdYKJUXKntTLbvasMCPaWvpdgzcEFDhBAkMku7gII4Rk+nZ4v7Ir9yA1XpTlhYol3
	 UDyplq5CyHzG/6qm2ZbXxQvFdvmX50B6Gc8LPsqBUURG8CwLjoPqAqlaH4sQGzj7gE0aq
	 HP3ZBKEVc1OxurNZ4J2CBl2pWSpZfxXjoEEA7gY7NF1u7j0jdp7CkHVBSfggJEl51xWHu
	 ZsLaf/iLF0m40hkIIopmHmwdAlnr50MpR8hsMkgwVB2KW4M8GYIiOLIgdOPZWbAmEEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282138;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ivv6bwsy4nCedElP4Lu6qXhHojmMwScapEtVZPCc5qU=;
	b=EitulVTrO3vtEfANZwApMuS7cg84w247hmxvhhw/PkpjySwnXmvCh5moLQsh1V4c3vej
	 cQbZwKhbZ7s6dIDBUd5AzQkIJkUwwQSUKbUCBvYHaGWRfhU0H1todGAAPybwd15FkeQ3C
	 wHcLQQo/ggpGfWMMQSpiOBli8S0hx5Rf8ADpJvt5LW3g+tEvE/K1SGjeRfyeWxMFvfeTG
	 IOcdG/W0h6m19eJT3R3KM4iw93K2wTgVbmDaef40XmzQ3tYRfB4rRI1481i14apjFtHh7
	 CtLBQalbDVaClG6wloFxZtI2h6wyaIBnYbAPJhSnmSCizGg+LsFULJKW6UcYpNFZg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy21oaQR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E162606A332;
	Mon, 14 Dec 2026 21:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cy21oaQR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74B41F0156F;
	Mon, 14 Dec 2026 21:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282137;
	bh=ivv6bwsy4nCedElP4Lu6qXhHojmMwScapEtVZPCc5qU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cy21oaQRviaZov23XS9cSkgGKcCvWvzAtLJMQw4745tr89LWzEZMTuhRKqmHVhY7H
	 UAmGSJal3D6Xw1Fg8X5MWORXeUF4qzQJNfP8wgyN8wof8K9FzeWqK3dLGNGgB4L/3r
	 DIFq/lCltI8nCubuX4MYAsq07Lzr4GAu5+YD0E3PxFqLv/ifMIhBba9jxcCzFBepwU
	 L2WLtJoPY+L2Q0ByRNhUskxow9gW5rXvUgQfm/FCYjDC8aJ/BlMbSVpgcXAkKEGKjR
	 6a6OsnW2fNgAEtHE5A+T5wiewtBFQKoomsUyxAhTmUGCnoZWW+B2OEQngALaG7n4cv
	 JjkWaSsmzzpBg==
Subject: Re: [PATCH net-next v7 2/2] net: stmmac: Add glue layer for Synaptics
 SL2610 SoC
From: netdev-bot+sashiko@kernel.org
To: jszhang@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com
Date: Mon, 14 Dec 2026 21:02:16 +0000
Message-ID: <179728213625.3136.17431840282018644955@kernel.org>
In-Reply-To: <20261211145940.9010-3-jszhang@kernel.org>
References: <20261211145940.9010-3-jszhang@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The clock description in the SL2610 binding conflicts with how
  the stmmac core uses that clock, and the new glue driver does not…

--

net: stmmac: Add glue layer for Synaptics SL2610 SoC

This adds a glue driver for the DesignWare GMAC controllers in the
Synaptics SL2610 SoC. It configures the PHY interface mode through the
system controller and selects which MAC drives the shared external MDIO
bus, using a driver-wide atomic claim so that only one MAC can provide
it.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c
> new file mode 100644
> index 0000000000000..07f60e152d444
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-syna.c

[ ... ]

> +static int syna_dwmac_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	dwmac->dev = &pdev->dev;
> +	dwmac->plat = plat;
> +	plat->bsp_priv = dwmac;
> +	plat->init = syna_dwmac_init;
> +	plat->set_phy_intf_sel = syna_dwmac_set_phy_intf_sel;

[Severity: Medium]
Will the stmmac core use the wrong CSR clock rate on this SoC?

The SL2610 binding (syna,sl2610-dwmac.yaml) describes the stmmaceth clock
like this:

    MAC reference clock, divided by two by the SL2610 clock logic
    before reaching the MAC. [ ... ] The reference clock must run at
    250 MHz for RGMII or 100 MHz for RMII.

It also lists pclk separately as the "Peripheral register interface
clock".

The stmmac core treats plat->stmmac_clk as the CSR clock and uses its
undivided rate directly. One example is dwmac4_core_init():

	clk_rate = clk_get_rate(priv->plat->stmmac_clk);
	if (clk_rate >= 1000000)
		writel((clk_rate / 1000000) - 1,
		       ioaddr + GMAC4_MAC_ONEUS_TIC_COUNTER);

The same rate is also used in these places:

  stmmac_clk_csr_set(), to pick the MDC divider when plat->clk_csr is
  not set
  stmmac_usec2riwt() and stmmac_riwt2usec(), for rx-usecs coalescing
  stmmac_safety_feat_configuration(), for csr_clk_mhz

syna_dwmac_probe() does not set plat->clk_csr. It also does nothing else
to account for the divide-by-two or for the separate pclk.

If the divided clock feeds the CSR domain, the 1us tick is programmed as
249 instead of 124 for RGMII, or 99 instead of 49 for RMII. The EEE LPI
timers would then run twice as long, and the RIWT conversions would be
off by a factor of two.

If pclk is the real CSR clock, all of these calculations are based on an
unrelated clock. In RMII mode, stmmac_clk_csr_set() picks the /42 divider
for 100 MHz. That would drive MDC above the IEEE 802.3 limit of 2.5 MHz
whenever pclk runs faster than about 105 MHz.

Should the glue set plat->clk_csr and adjust the other derived values?
Or should the binding's clock description be brought in line with what
the core expects from the stmmaceth clock?

> +
> +	ret = syna_dwmac_claim_mdio(dwmac);
> +	if (ret)
> +		return ret;
> +
> +	return devm_stmmac_pltfr_probe(pdev, plat, &stmmac_res);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211145940.9010-1-jszhang%40kernel.org
