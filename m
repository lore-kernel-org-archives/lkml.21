Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728125;
	b=GqnXftU1/G9dpNRpW19iL8g4Z143feM5gV3zAF7yK2YUWRzPm9mfMU3V1hGozRhZtQKv
	 4nwuS+jxZJe9IIC0OTR2mjIZP2XTzuWscT8MbSWxg/4QTho6oBLqOIKg2l5bz+eJaJo48
	 QHbTUbnsIiXpLR2PyiWQhldqlDJjI3hwXBWy5HvVWtibNdIlOZxTROFKxdJaU9e/rpbvU
	 WWFdl235hDV5imtePVqN01ogTUBj26b+psv1rR4k4A/sZ9/a/nFJwKseej9mFY09gt3l/
	 iesI4s6lN6mlPO0om2KvHsqq8x4zxXF06qVZR132Fy/6Xk668A2hPm+j+U7ZGL/biEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728125;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/1/an/oHs8/AQB2sfXJjUkfQtbH6WHbg+Bq9gYWcxkk=;
	b=H7ZNcBQQTew9w0Vh9yJKK4SHE5QkWv+AHqOyQy5gORLHZrm6MPy93K0WFHINABJ98ROm
	 UeadizJwm160YzHBh2sGGhfiWBp2cRvinUXDkEa53qn9zuHij9Zo75JJr9ULZl04T91IB
	 hqJYgtnq2/wDb3wOL20Lft54UPkdy86lQQG+hVRBO7+qUAibGT+oe9WbPl8pSahnnOAXZ
	 +Kw88jjEiwleqpX/cCk6ADHHLSrvIFTOlKNwWcPq4BqL0kL6LUtq31iOJPK1I+k1JEHqv
	 ePVG7pEADe4PvIw+Qc4rqyCGxotOhliwy6ybH2FyrhEruXpQIiT1VhN1O8lTHpFrVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkKF4tRd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DC2606A68F;
	Sun, 20 Dec 2026 00:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkKF4tRd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CA11F000DA;
	Sun, 20 Dec 2026 00:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728124;
	bh=/1/an/oHs8/AQB2sfXJjUkfQtbH6WHbg+Bq9gYWcxkk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SkKF4tRdlfz21Cvgfga0s0sRi+YKWzju6uFvdp+s3kfIRzZa07YNVBgpLVmmdfOVd
	 5AIrm48ox02fdpdvHbu5uyaLNBHLUo+14JmPEwfo7mB0tv7GWwJw3NJrmS0aHd0gAz
	 9/17f3BjEUgTUHPjX/AvwVO3ghaEVChuDjmLIqdM/TIDYvUmowHNPj4qWwL/Vu8Btp
	 b6/ZisS0stFUMfQBQsSjpRe4/5R/yPVqrsJrTWGcB+hrUllmJUTbUuN5ZV7MvSM0Xj
	 qNcMmMTPGmWwpKs1//0155hVGXnhE82M0Oeg7eMjY8UNyjW3Rv1zDlpfm34I2O/7vX
	 OGJcJfCXwwoGw==
Subject: Re: [PATCH net-next v6 09/10] net: stmmac: qcom-ethqos: add Shikra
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
Date: Sun, 20 Dec 2026 00:55:22 +0000
Message-ID: <179772812273.3147.18286591281008801475@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-9-c0f7e076b0b3@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "Other RGMII modes produce the shared
  probe warning and are not supported by this descriptor", but no such…
- [Medium] shikra_noc_clk_names puts "stmmaceth" in the multi-clock OPP
  whose required-opps vote VDD_CX.
- [Medium] Shikra is the first descriptor that enables phy_managed_delays
  with no rgmii_por table ("no POR table is needed for that bypass…

--

net: stmmac: qcom-ethqos: add Shikra EMAC support

This adds a qcom,shikra-ethqos compatible backed by a new shikra_data
descriptor. The descriptor enables three NOC clocks (stmmaceth, axi-noc,
pcie-tile-axi-noc) whose rates are voted through an OPP table, and sets a
36-bit DMA address width. It also sets phy_managed_delays so rgmii-id uses
the DLL-bypass sequence.

> Shikra's rgmii-id configuration supplies both TX and RX delays in the
> PHY. Therefore, enable phy_managed_delays to select the DLL-bypass
> sequence. This descriptor supports RGMII_ID; no POR table is needed
> for that bypass operation. Other RGMII modes produce the shared probe
> warning and are not supported by this descriptor.

[Severity: Medium]
Which probe warning does this refer to? qcom_ethqos_probe() accepts every
RGMII variant and logs nothing:

	switch (ethqos->phy_mode) {
	case PHY_INTERFACE_MODE_RGMII:
	case PHY_INTERFACE_MODE_RGMII_ID:
	case PHY_INTERFACE_MODE_RGMII_RXID:
	case PHY_INTERFACE_MODE_RGMII_TXID:
		break;

The only WARN_ON() in probe checks for a missing data->setup.

After that, ethqos_hlos_setup() installs ethqos_fix_mac_speed_rgmii() for
all four modes. With phy_managed_delays set, that function always goes to
ethqos_configure_rgmii_bypass(), and ethqos_set_clk_tx_rate() always picks
the bypass rates, whatever the mode.

So a Shikra DT with phy-mode = "rgmii", "rgmii-rxid" or "rgmii-txid" looks
like it probes silently in DLL-bypass mode. Should these modes get a
warning or be rejected, or should the commit message be reworded?

The follow-up commit "net: stmmac: qcom-ethqos: add QCS615 EMAC support"
makes the same claim and doesn't add a warning either.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f3c5090a470d5..73ae0797ada6b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -331,6 +331,24 @@ static const struct ethqos_emac_driver_data emac_v4_0_0_scmi_data = {
>  	.setup = ethqos_scmi_setup,
>  };
>  
> +static const char * const shikra_noc_clk_names[] = {
> +	"stmmaceth",

[Severity: Medium]
Can putting "stmmaceth" in the OPP-voted clock list leave that clock
running with no VDD_CX vote? The stmmac core holds its own enable
reference on the same clock through plat->stmmac_clk, and that reference
is outside the window where the glue driver holds the OPP vote.

On runtime resume (for example ndo_open after the interface was down, or
system resume through pm_runtime_force_resume()), stmmac_bus_clks_config()
enables stmmaceth before it calls clks_config():

stmmac_bus_clks_config() {
	if (enabled) {
		ret = clk_prepare_enable(plat_dat->stmmac_clk);
		...
		if (plat_dat->clks_config) {
			ret = plat_dat->clks_config(plat_dat->bsp_priv, enabled);

The vote is only restored later, inside ethqos_clks_config():

		if (ethqos->num_noc_clks) {
			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);

On the suspend before that, ethqos_clks_config(false) called
dev_pm_opp_set_rate(dev, 0). That ends in _disable_opp_table(), which
drops the bandwidth, level and required-opps votes but leaves clock rates
alone. The RCG keeps the highest OPP rate, so stmmaceth is ungated at that
rate before the CX vote comes back.

Remove and probe-failure unwind have a similar window. Devres runs in LIFO
order:

- ethqos_clks_disable() and qcom_ethqos_noc_opp_cleanup() drop the vote
  first.
- devm_stmmac_remove_config_dt() was registered earlier, so it disables
  stmmaceth only afterwards.

The commit message notes part of this ordering:

  The stmmac core enables stmmaceth before the glue driver applies the
  OPP vote, both at probe and on resume.

It doesn't say why this is safe, and it doesn't mention the remove path.
axi-noc and pcie-tile-axi-noc are enabled after the vote and disabled
before it is dropped, so only stmmaceth has this gap.

Is the unvoted window for stmmaceth intended? Whether it causes a real
problem depends on the CX corner other consumers are voting for at the
time.

> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};
> +
> +static const struct ethqos_emac_driver_data shikra_data = {
> +	.dma_addr_width = 36,
> +	.has_emac_ge_3 = true,
> +	.noc_clk_names = shikra_noc_clk_names,
> +	.num_noc_clks = ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en = false,
> +	.phy_managed_delays = true,

[Severity: Medium]
With phy_managed_delays set and no rgmii_por table, does
RGMII_IO_MACRO_CONFIG ever get a known baseline on Shikra?
ethqos_fix_mac_speed_rgmii() returns before the POR writes:

	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}

ethqos_rgmii_bypass_macro_init() writes DDR_MODE, BYPASS_TX_ID_EN,
POS_NEG_DATA_SEL, PROG_SWAP, DATA_DIVIDE_CLK_SEL, TX_CLK_PHASE_SHIFT_EN,
RSVD_CONFIG15, LOOPBACK_EN and RX_PROG_SWAP. It never writes
RGMII_CONFIG_INTF_SEL, RGMII_CONFIG_MAX_SPD_PRG_2 or
RGMII_CONFIG_MAX_SPD_PRG_9.

The DLL path restores the POR word (INTF_SEL=0, MAX_SPD_PRG_2=1,
MAX_SPD_PRG_9=19) on every link-up. In bypass mode these fields keep
whatever reset or the bootloader left. Meanwhile ethqos_set_clk_tx_rate()
now programs 25/2.5 MHz instead of 50/5 MHz at 100M/10M.

If a bootloader leaves these fields at non-default values, could 100M/10M
links fail on Shikra?

Shikra is the first descriptor to use the bypass sequence with no POR
table. That sequence came from "net: stmmac: qcom-ethqos: add DLL-bypass
for PHY-managed RGMII delays", which says it configures all required
fields.

The POR words used by other descriptors suggest the reset values of these
fields already match what the DLL path programs. The QCS615 follow-up also
reports hardware testing of the same bypass sequence. So this would mostly
matter when a bootloader has changed the fields.

> +	.dwmac4_addrs = &ethqos_dwmac4_addrs,
> +	.setup = ethqos_hlos_setup,
> +};

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com
