Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530004;
	b=MFB3WePnDn4YQudef5xXZayb9xp9XH+La5AsYJNgmagBXSB4ghLK5NWC4HDT5OByduFz
	 ueJQYA6/Bpdgq+RfyUMT8jifA0bQfy7KK7oXGq9B1t4WeAQBW5Tdj6UNntJX2hClzy5T1
	 FW7/zCHC+RGJXn5c6/GGwln4vFPdCehONm+dozziq0MklgdCXpYZX/BHJAf7K/pQC7hoi
	 LGbFqrUB4h95/ZcMZpn0ewV1ZpDCIGqPavkB9GmaiBoAq+xSMwkO/CPoUjUbbxy/YBuGN
	 1y8uyg+CPkvO04lXY8RP23lqIRDwmKXYEEGIO9mhmZxpDzM5dxzapid/k8SlM/8RyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530004;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DIZtJOrY2105k4vM2WZ0OoYkN+M7QQmpEVnFX42A5V0=;
	b=ynLLg8p7Gat1w3PNzRuPiZ9yP4KCj9BwnOVoIWkXtmZ2s3RNm9w8F3rVrFYFojMzQGVe
	 fEiq96o3Cc+0/GOI0V65pm2jlQPM3G7hMUPxmf7vh6yYgOfJXwhbj0msDLzvmQFCMK5J0
	 OzySVJ7qef5P76e4ugwthVF9L43ufOdgYA+hicIRHO01c7APFJfhbauM2LNhVjXOShKdY
	 RebiEPy5gsXZQdiVYZTl7f9kyuw4R7jRLmK/QDV3mJFQ8E2DMUdJgXjOPp2/JEO3XyIPE
	 NlWAhycjkK3vsGlhz5OR48GG/wiHPKQUGNvCOgI2W7se9Q5wuc6k1LTjjAeaIoQo8Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ9TjXct;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C2A606A32C;
	Thu, 17 Dec 2026 17:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQ9TjXct
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738131F008B3;
	Thu, 17 Dec 2026 17:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530003;
	bh=DIZtJOrY2105k4vM2WZ0OoYkN+M7QQmpEVnFX42A5V0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kQ9TjXcthUbBWtlY2kaF8/qyQ8fX3PpuScXJFVWGBXs/F6gK/HRsF/5Q6DtgLuawm
	 /VuLHfu+AtaVKe2j6YAiOlp347Z1gxTHS95mpNPMzWhJEfM0ZLtrmID2E3oQiUnVe4
	 3dHYN2JNxn4VFCOUZjnWYYgWNwJDjFQ7QxTotl+JwKMu66HnGpk4XAZzbKjTdwaKTu
	 N8PWFpeo7GzWqVD/ZNZ6ss59G69lW66gJSO2h0MvtLmfPDr7jYWr4AuQOP4JWNr9Gm
	 Cl2JGIU7vGIwmb4avs+I1bfaaGkBrbC82quYe/ghaG1S/40P/p0OlTJo4vGemAYs0p
	 ONRjffOIq+/hQ==
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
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
Date: Thu, 17 Dec 2026 17:53:22 +0000
Message-ID: <179753000205.3147.3982694006368345416@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The RGMII_ID DLL-bypass path in ethqos_fix_mac_speed_rgmii()
  calls ethqos_configure_rgmii_id() and returns before the 'Reset to POR…
- [Low] At 10/100M, ethqos_rgmii_id_macro_init() calls
  rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15,…
- [Low] Baseline: not a bug (resolved later in the series).

--

net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays

This patch adds a DLL-bypass programming sequence for rgmii-id on
platforms that set a new phy_managed_delays flag. On those platforms
the DLL is powered down, DDR bypass is selected and the IO_MACRO is
programmed through a new helper. The doubled link clock rate at
100M/10M is also dropped, and probe warns when a flagged platform uses
any other RGMII mode.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f2428f0467bbb..d14bfbcabbdff 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
>  	const struct ethqos_emac_por *rgmii_por;
>  	unsigned int num_rgmii_por;
>  	bool rgmii_config_loopback_en;
> +	bool phy_managed_delays;

[Severity: Low]

None of the existing descriptors set phy_managed_delays in this commit.
That covers emac_v2_3_0_data, emac_v2_1_0_data, emac_v3_0_0_data,
emac_v4_0_0_data and emac_v4_0_0_scmi_data. Three things can't run yet
as a result:

  ethqos_configure_rgmii_id()
  the 25/2.5 MHz rates in ethqos_set_clk_tx_rate()
  the new dev_warn() in qcom_ethqos_probe()

Later patches in the series fix this. "net: stmmac: qcom-ethqos: add
Shikra EMAC support" adds shikra_data, and "net: stmmac: qcom-ethqos:
add QCS615 EMAC support" adds qcs615_data. Both set
.phy_managed_delays = true.

Could the commit message say that the flag is turned on by later
patches in the series?

>  	bool has_emac_ge_3;
>  	u8 dma_addr_width;
>  	const char *link_clk_name;

[ ... ]

> +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
> +{

[ ... ]

> +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
> +		      RGMII_IO_MACRO_CONFIG2);
> +
> +	if (speed == SPEED_1000)
> +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> +	else
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);

[Severity: Low]

RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17). At 10/100M this line
therefore sets all 15 bits of a field the driver names as reserved.
Does bypass mode really need the whole field set to ones?

Everywhere else the driver clears this field. ethqos_rgmii_macro_init()
always calls rgmii_clrmask() on RGMII_CONFIG2_RSVD_CONFIG15. The POR
tables also use CONFIG2=0x00002060, where bits 31:17 are zero.

If the programming guide only needs some bits in this range, could they
get their own names? Another option is to write a documented value with
FIELD_PREP().

> +
> +	if (ethqos->data->rgmii_config_loopback_en)
> +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> +	else
> +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> +
> +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> +}
> +
> +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
> +{
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	/* For rgmii-id mode, the PHY should add the required delays.
> +	 * Therefore, power down the DLL and program it in bypass mode.
> +	 * Program the IO_MACRO as per the settings recommended by the
> +	 * programming guide for bypass mode. This will ensure that the
> +	 * MAC core doesn't add any additional delays.
> +	 */
> +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> +
> +	ethqos_rgmii_id_macro_init(ethqos, speed);
> +}
> +
>  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  				       phy_interface_t interface, int speed,
>  				       unsigned int mode)
> @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  	unsigned int i;
>  	u32 val;
>  
> +	if (ethqos->data->phy_managed_delays &&
> +	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> +		ethqos_configure_rgmii_id(ethqos, speed);
> +		return;
> +	}
> +
>  	dev = &ethqos->pdev->dev;
>  
>  	/* Reset to POR values and enable clk */

[Severity: Medium]

This early return skips the "Reset to POR values" loop.
ethqos_configure_rgmii_id() only sets three bits:

  RGMII_CONFIG_FUNC_CLK_EN
  SDCC_DLL_CONFIG_PDN
  SDCC_USR_CTL_DDR_BYPASS

ethqos_rgmii_id_macro_init() then changes a fixed set of IO_MACRO
bits. Is it safe to assume the other registers are already in a usable
state here?

These fields are never written on this path, so they keep whatever the
bootloader or a previous kernel (for example via kexec) left:

  SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY_EN,
                          EXT_PRG_RCLK_DLY_CODE
  SDCC_HC_REG_DLL_CONFIG: DLL_EN, CDR_EN, CDR_EXT_EN, CK_OUT_EN
  SDCC_HC_REG_DLL_CONFIG2 and SDCC_TEST_CTL
  RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_2, MAX_SPD_PRG_9, GPIO_CFG
  RGMII_IO_MACRO_CONFIG2: RGMII_CLK_SEL_CFG, CLK_DIVIDE_SEL

The commit message says:

  The retained DLL and DDR delay fields are outside the active timing
  path while the DLL is powered down and DDR bypass is selected.

The existing has_emac_ge_3 10/100M sequence suggests otherwise. In
ethqos_fix_mac_speed_rgmii() it sets BIT(30) in SDCC_USR_CTL, which is
the same DDR_BYPASS bit:

    rgmii_writel(ethqos, 0x40010800, SDCC_USR_CTL);

ethqos_rgmii_macro_init() then still programs the external RCLK delay:

    rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
                  SDCC_HC_REG_DDR_CONFIG);

If the EXT RCLK delay stays active under DDR bypass, a leftover
EXT_PRG_RCLK_DLY_EN would add a MAC RX delay on top of the PHY's
rgmii-id delay. Is that possible here?

The has_emac_ge_3 POR tables also use DDR_CONFIG=0x80040800. That means
PRG_DLY_EN (bit 31) is set at reset, and this path never clears it.

Later in the series, shikra_data (has_emac_ge_3=true) and qcs615_data
set phy_managed_delays=true and have no rgmii_por table. So no baseline
is ever written before this sequence runs.

Should this path explicitly clear the DDR_CONFIG delay enables, the DLL
enables and the INTF_SEL and MAX_SPD_PRG fields?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
