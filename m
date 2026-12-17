Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530010;
	b=wN0EqHmamYuwKUrAwE0C1sWJuVzcehvYb7qZSOtfutSF/6MuOtobUw87J1QPUKV/fhP0
	 HPqEArzc1fYADdbBUOGpAIGZ2q5SWemFghwkm+R1Pm1IUmDUkA+V+7k/gEzxgbE4lMbG2
	 nu1KZr45JAvSRZAVlXMRSl7S/Dn2T+N09Yms7xwDkqIG8y3lx2Mqg+rhBBL/oyzTUxYpd
	 KgPece+5HkT+bDwmBeJVg3GrJ8k3gnVIKN5fjRjsMW/BvHqVWtgPqtPzzCUKW/iGotJnP
	 BZoOv6soQraOThInvZrCKCpI1fmr75bjK2VnXsPqRu7Q7lxd7iWJvy3k80pRFic6eCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530010;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nmcaduFzPqEo8+lodkcJowyNyxwnkzNIpVqEh3BmmA8=;
	b=NLRd44wELllyYWYlnDtffUR3xdKQfJAPqV0Yg3oLJgtDyVQVLD/MyGSSCj3EydZS7LaS
	 VaSjbPbVrQyTjvn9sxLbBXsh4lRl79WDlWzwhGg4T3Y+mwZ4ICp1/LIn4zCtbmmlXsSMu
	 +JJdqZsXwzLA3nAo08FBbYIqU/9CJCIkNBTl0/GkYSiy/LkgXcMJN4wKA11BN8UFtUmYB
	 g/op+mqgLqQmqhRXfo59XFz470wYCMfgv9t9AOYkpVMasQy8AyA2K5EhOnAwOJ1P3U3Pp
	 r6ZHejAbyd87sGJbr8WqimHcJzpM9LxeJvdj5iIuVskfDrmK05NHsh4Hejueq85IUKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiQJyvUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F15606A688;
	Thu, 17 Dec 2026 17:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiQJyvUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0A21F00ACA;
	Thu, 17 Dec 2026 17:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530010;
	bh=nmcaduFzPqEo8+lodkcJowyNyxwnkzNIpVqEh3BmmA8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UiQJyvUAeGROrgVeKPQaPlzA40/pjwvbVk+BFPalGHedBRi+Dx3e9qDFiytTRj/Uf
	 NiBVR2CvAPKCbg7z548gsVhzV8hadbaEz0/G9X0s9g5aCLRAG26+ui67jmIrBuyHnA
	 5vEj/mVS6CC3n4LbWjXm6eDfgQjECl7q5cBEcScNvBTNmrZdU42GLaBtafLRSu8ghM
	 oeH3o1UjSbt+0oK6ZtTIAuw7SHC5fDRw/7MjOdgjHqTUm+mIKlBGDZgyb1PefITsiQ
	 q6wL4JTTT85B/9qQVr3nKFAMZhIreFUWgGBDR/0P55PE1ZQmMr3U4aDDNTqUCMNH5i
	 GHyOdLOT5rqog==
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
From: netdev-bot+sashiko@kernel.org
To: mohd.anwar@oss.qualcomm.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, richardcochran@gmail.com, andersson@kernel.org,
 konradybcio@kernel.org, alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
 joabreu@synopsys.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Date: Thu, 17 Dec 2026 17:53:28 +0000
Message-ID: <179753000846.3147.14512233554136034376@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Shikra puts the core-owned "stmmaceth" AXI clock in the OPP-
  managed clock list (shikra_noc_clk_names).
- [Medium] With qcom,shikra-ethqos, a phy-mode of rgmii, rgmii-rxid or
  rgmii-txid is accepted and the driver goes on to program the hardware…

--

net: stmmac: qcom-ethqos: add Shikra EMAC support

This commit adds a shikra_data descriptor and the qcom,shikra-ethqos
compatible to the qcom-ethqos glue driver. The descriptor enables three
NOC clocks (stmmaceth, axi-noc, pcie-tile-axi-noc) whose rates are set
through an OPP table for VDD_CX voting. It also sets a 36-bit DMA width
and phy_managed_delays to select the rgmii-id DLL-bypass sequence.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c592..0201ba2e3158e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
>  	.setup = ethqos_scmi_setup,
>  };
>  
> +static const char * const shikra_noc_clk_names[] = {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};

[Severity: Medium]
Can stmmaceth run at the max OPP rate while this device holds no VDD_CX
vote?

Listing "stmmaceth" here puts it under OPP rate control. The stmmac core
still enables and disables the same clock (plat->stmmac_clk) on its own
schedule, outside the OPP vote.

On runtime resume, the core ungates the clock before the glue votes:

drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_bus_clks_config() {
    ...
	ret = clk_prepare_enable(plat_dat->stmmac_clk);
    ...
	if (plat_dat->clks_config) {
		ret = plat_dat->clks_config(plat_dat->bsp_priv, enabled);
    ...
}

The previous OPP set left stmmaceth programmed at the max rate. On
suspend, ethqos_clks_config(false) only calls dev_pm_opp_set_rate(dev, 0).
In drivers/opp/core.c, _disable_opp_table() drops the bandwidth, level and
required-OPP votes, but it never lowers the clock rate.

So the clock is ungated at the max OPP frequency before
qcom_ethqos_set_opp(ULONG_MAX) runs. This happens on every ndo_open and on
every MDIO access that goes through pm_runtime_resume_and_get().

Teardown has the reverse ordering. stmmac_dvr_remove() calls
pm_runtime_get_sync() and then pm_runtime_disable()/pm_runtime_put_noidle(),
so no suspend callback drops the core's stmmac_clk reference. The devm
unwind then runs:

ethqos_clks_disable()
    ethqos_clks_config(data, false)
        clk_bulk_disable_unprepare()   <- drops only the glue's reference
        dev_pm_opp_set_rate(dev, 0)    <- CX vote released
...
devm_stmmac_remove_config_dt()
    clk_disable_unprepare(plat->stmmac_clk)

Between these two steps, stmmaceth is still enabled at the max OPP rate
and the CX vote has already been released.

genpd does not seem to cover this window. The driver drops its own vote
before genpd_runtime_suspend() saves the performance state, so genpd
restores 0.

Probe has the same ordering: stmmac_probe_config_dt() enables stmmac_clk
before ethqos_hlos_setup() places the vote.

The commit message says:

    Set the NOC clock rates through an OPP table to ensure proper voting of
    the VDD_CX power domain. The stmmac core enables stmmaceth before the
    glue driver applies the OPP vote, both at probe and on resume.

This covers the probe and resume ordering. It does not explain why
running unvoted at the max OPP frequency is safe, and it does not mention
the teardown case.

Should stmmaceth stay out of the OPP-managed list, or should the vote also
cover the core's enable and disable of that clock?

The QCS615 patch later in this series only adds a descriptor and does not
change this.

> +
> +static const struct ethqos_emac_driver_data shikra_data = {
> +	.dma_addr_width = 36,
> +	.has_emac_ge_3 = true,
> +	.noc_clk_names = shikra_noc_clk_names,
> +	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en = false,
> +	.phy_managed_delays = true,

[Severity: Medium]
What happens on a Shikra board whose DT uses rgmii, rgmii-rxid or
rgmii-txid?

The commit message says these modes are not supported by this descriptor,
but qcom_ethqos_probe() only warns and continues:

	if (data->phy_managed_delays &&
	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
			 phy_modes(ethqos->phy_mode));

ethqos_hlos_setup() then installs ethqos_fix_mac_speed_rgmii() for every
RGMII variant. Inside that function, only RGMII_ID takes the bypass
branch:

	if (ethqos->data->phy_managed_delays &&
	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
		ethqos_configure_rgmii_id(ethqos, speed);
		return;
	}

For the other modes, the POR loop does nothing because shikra_data has no
rgmii_por table:

	for (i = 0; i < ethqos->data->num_rgmii_por; i++)
		rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
			     ethqos->data->rgmii_por[i].offset);

The MAC-delay DLL sequence then runs. That includes the DLL reset and
power-down toggles, a DLL lock wait of up to 1s, ethqos_dll_configure()
and ethqos_rgmii_macro_init().

These read-modify-write RGMII_IO_MACRO_CONFIG, DDR_CONFIG and DLL_CONFIG,
starting from whatever state the bootloader left. Every other descriptor
that reaches this path writes a POR baseline first.

ethqos_set_clk_tx_rate() also doubles the 10M/100M link clock for these
modes.

The Shikra if/then block in qcom,ethqos.yaml only constrains clocks, the
rgmii clock name, operating-points-v2 and power-domains. All rgmii* modes
pass dt_binding_check, and so do sgmii and 2500base-x, although the
binding patch says Shikra's EMAC supports RGMII only.

Elsewhere this driver rejects unsupported modes with -EINVAL, both in the
default case of qcom_ethqos_probe() and in ethqos_scmi_setup().

Should probe fail with -EINVAL for non-RGMII_ID modes here instead of
binding with a delay configuration that has not been validated?

The QCS615 patch later in this series adds a second descriptor with the
same warn-and-continue behaviour, so it does not fix this either.

> +	.dwmac4_addrs = &ethqos_dwmac4_addrs,
> +	.setup = ethqos_hlos_setup,
> +};

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
