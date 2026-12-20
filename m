Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728127;
	b=2kdjn66exR5dgYl4Lhd5m6jefxgWypsc4xqzDxLuIqS9/AYPg1ai4G/lwAl9rCL5WMUI
	 5V3L9pr0XPVBO4r5p2rgDhG/09MGH3l9Kq+pERiRt6heOBN0zZ0S/3uPn2SmgxXU8AZfn
	 jLmyPpp6kTmeGhIw/diJzuhqjLWH+BCjzr1ME09zo1Cnwyb3EUlcsldJV9tteAbpMnaT6
	 k7+V97USL6MOP8DvKME/BFS46Iiq74WpilHKDV/+tJIpLiEBV+JH1ZXVfnDrIwX0VYggb
	 nl/EDUI1XwQ14A0DIjIqe4y2v/C5jHgX+o+xmwvUwaaRDaNEvECVcs9OjSbUqonYI3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728127;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bIboO2EhWOB9Ydi3nAwJvxigFFVZCGAhO7UhYjbzjEI=;
	b=PRkalEfrXk63vzq2UxWGPkefYPXJ2bOSZgm29YkIwIuNf13ScXL9jN33y18fz6ecYFkf
	 pks1WyGPiYD+wV84au3IetYuhXgD7g9EeVZvstJT3SirBYp+RrzplzbWzHxntE8HP/H6H
	 E3hWs14jqT+ZJ3ZAQ1JvCnzZ7sDRuc+OSx5RFTblM+yKWTy991AhoYVasHZAuGeVHYMm1
	 8ZpAiL/+NsgRTeh5lnekuQDDc+iIyyrkzwtIcGyhGaUAekLncwsfrm0jYCxDW7TkDJbYC
	 Frr7e6ITmQtoTb6O1fBQH1a9//tJsNDyHkU2mj1cJgtR28qkBtpjo7hjURlgHd1ZpWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nQZ/v9CE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F15F606A6B5;
	Sun, 20 Dec 2026 00:55:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQZ/v9CE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547EA1F000DA;
	Sun, 20 Dec 2026 00:55:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728126;
	bh=bIboO2EhWOB9Ydi3nAwJvxigFFVZCGAhO7UhYjbzjEI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nQZ/v9CEe4hpyeR7TBKbepG3EiK2s/dqyfbO2R8mfPlrMTmK8HW6iSKTRm4C0C40L
	 8qgmo+nzuyMWH9bmxL/i3U1nKqUWsIC/iJLREyXx2lBB+D/gsgKAO9XmgFexB72O8Y
	 RRa0kUYsrwZGwgeJwpbV2ddPu7hD4e5gzutWFeCdDuObzf+XIyFU+eICyd/B9UrG7W
	 IBrEygtuN1qBhR52pFB1R+OSGQfZAFCNogTSEB1hfuDDUWXiYpk8bpKnnk/X5eOhrq
	 2aOK3qz4ArbO0n91oHU/WXSfMAGWcvR5dq1a4fl5p7MuuwVmkRapb3DYQhC97+0fwZ
	 XFytbc3PSZZPA==
Subject: Re: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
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
Date: Sun, 20 Dec 2026 00:55:24 +0000
Message-ID: <179772812489.3147.18280416504779847837@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message does not match what the code does, and
  existing QCS615 device trees get a different RGMII setup without being…
- [Low] QCS615 now uses the DLL-bypass path, so it no longer gets the
  known register baseline that the qcs404 fallback set up on every link-…

--

net: stmmac: qcom-ethqos: add QCS615 EMAC support

This adds a qcom,qcs615-ethqos match entry and a qcs615_data descriptor
with phy_managed_delays enabled. QCS615 now uses the DLL-bypass RGMII
setup instead of the QCS404 POR table and the MAC delay path.

> Add a dedicated qcom,qcs615-ethqos match and descriptor and enable
> phy_managed_delays so rgmii-id uses the DLL-bypass configuration. The
> descriptor supports RGMII_ID and does not use the QCS404 POR table.
> Other RGMII modes produce the shared probe warning; their initialisation
> is not implemented by this descriptor.

[Severity: Medium]
Where is the shared probe warning for the other RGMII modes?

The only warning in dwmac-qcom-ethqos.c seems to be WARN_ON(!data->setup)
in qcom_ethqos_probe(). The phy mode switch there accepts all four RGMII
variants and prints nothing:

qcom_ethqos_probe() {
    ...
	switch (ethqos->phy_mode) {
	case PHY_INTERFACE_MODE_RGMII:
	case PHY_INTERFACE_MODE_RGMII_ID:
	case PHY_INTERFACE_MODE_RGMII_RXID:
	case PHY_INTERFACE_MODE_RGMII_TXID:
		break;
    ...
}

ethqos_hlos_setup() then installs ethqos_fix_mac_speed_rgmii() for all
four modes. That callback checks only phy_managed_delays:

ethqos_fix_mac_speed_rgmii() {
    ...
	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}
    ...
}

With qcs615_data, wouldn't rgmii, rgmii-rxid and rgmii-txid also run with
the DLL powered down, DDR_BYPASS set and TX_CLK_PHASE_SHIFT_EN cleared?
In that case the MAC adds no delay in any mode.

ethqos_rgmii_macro_init() is the only place that reads ethqos->phy_mode to
set the TX phase shift and the RX delay. It is never reached on this path.

> The bypass sequence has been tested on three QCS615 board designs,
> two with a Micrel KSZ9031 PHY and one with a TI DP83867 PHY. The
> existing compatible binding and qcom,qcs404-ethqos fallback remain
> unchanged.

The binding in qcom,ethqos.yaml only allows QCS615 as the pair
"qcom,qcs615-ethqos", "qcom,qcs404-ethqos". Before this patch such a node
matched emac_v2_3_0_data, which gave it:

  - the POR reset
  - an RX delay (PRG_RCLK_DLY at 1G, EXT_PRG_RCLK_DLY at 10/100)
  - the TX phase shift for rgmii and rgmii-rxid
  - 50/5 MHz link clocks at 100M/10M

The new match entry is more specific, so the same DT now takes the bypass
path. ethqos_set_clk_tx_rate() also gives it 25/2.5 MHz link clocks.

Given that, is it accurate to say the fallback remains unchanged?

Some QCS615 DTs may use rgmii, rgmii-rxid or rgmii-txid and rely on the
MAC to add delays. Those boards would lose the delays with nothing logged,
which could cause CRC errors or no link at 1G. There is no in-tree QCS615
ethernet DTS at this revision.

Could the non-RGMII_ID modes get the warning or rejection the commit
message describes when phy_managed_delays is set? If not, could the
message say that every RGMII variant uses the bypass and that the PHY or
PCB must provide all delays?

The same "shared probe warning" wording is in the earlier Shikra EMAC
support commit in this series. The warning does not appear to be added
anywhere in the series.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 73ae0797ada6b..144dfadb5afa9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
>  	.setup = ethqos_hlos_setup,
>  };
>  
> +static const struct ethqos_emac_driver_data qcs615_data = {
> +	.rgmii_config_loopback_en = true,
> +	.phy_managed_delays = true,
> +	.has_emac_ge_3 = false,
> +	.setup = ethqos_hlos_setup,
> +};

[Severity: Low]
With phy_managed_delays set, ethqos_fix_mac_speed_rgmii() calls
ethqos_configure_rgmii_bypass() and returns before the POR loop:

	if (ethqos->data->phy_managed_delays) {
		ethqos_configure_rgmii_bypass(ethqos, speed);
		return;
	}

	dev = &ethqos->pdev->dev;

	/* Reset to POR values and enable clk */
	for (i = 0; i < ethqos->data->num_rgmii_por; i++)

Under the qcs404 fallback, the emac_v2_3_0_por table was written on every
link-up. It set RGMII_IO_MACRO_CONFIG to 0x00C01343, DDR_CONFIG to 0 and
DLL_CONFIG2 to 0x00200000.

ethqos_configure_rgmii_bypass() and ethqos_rgmii_bypass_macro_init() only
set PDN and DDR_BYPASS, then read-modify-write a few IO_MACRO bits. These
fields are never written:

  RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_9, MAX_SPD_PRG_2,
                         GPIO_CFG_RX_INT, GPIO_CFG_TX_INT
  SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY(_EN)
  SDCC_HC_REG_DLL_CONFIG: DLL_EN, CK_OUT_EN, CDR_EN
  SDCC_HC_REG_DLL_CONFIG2: DDR_CAL_EN

Do these fields keep whatever boot firmware or a previous kernel (for
example via kexec) left in them?

The earlier DLL-bypass commit says the retained DLL/DDR delay fields are
outside the timing path once the DLL is powered down and DDR bypass is
selected. That does not seem to cover the IO_MACRO_CONFIG fields such as
INTF_SEL, which ethqos_rgmii_macro_init() clears explicitly on the
non-bypass path.

Adding rgmii_por to qcs615_data would not help, because the bypass branch
returns before the POR loop. Would it make sense to reset these fields
inside the bypass sequence so QCS615 starts from a known baseline?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com
