Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530012;
	b=hLC5RAWu5uM1UZ0dEzwwWvmo4P+tvhN/cskRAfebMDOxB7DAVmdfZkayri9qOhsSt1eb
	 1L4mp+jBo8min2JAbCv7J/h8bN5RkuQLwatKS9e2WYtW3qIj11X9HXv2D/tcD5MWFXv7p
	 wwthbDhNyIZjYNeGXcq+hS7c4DujsswJQRgXf1itO4GDa4EmrTggttCaOvA67jJz5bI1i
	 1XiOwRj6mJeVH3cRpKDRBBwS9z9vycUSLCyjhhwQcvQUkvwKqEit3dis5KckwKZ082b6z
	 rwSchIUP2FsgzvQy5ux4hxRee17UJLupkGtut5lbUNjacCv4m0QwfpVN4Kop1hzjLMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530012;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mN+rovzQgjWiD4HSUXgaat2aHlUIZfyaUsxabq+4oEA=;
	b=0SdMe2GAtCwpjYexsfpSnR3E8wi/gdM6Pw/WewefaeNzwF+NobxojlvX/LAc3gll5Spu
	 k9kpyTfh//sqEg3be2oYMFqfRizih/efihKjKEj6HZW6FhUBT9xLzR+skIyaaw4RiYqo2
	 2nyn6c5NARJ+ltyYPbasKCbZNFXdfmSWnsm59nVYrtSQynXYZaU+11VVyShu7ZQVH1IEO
	 RB5hA1QxbfPiqbqIgmFyKsncnLuw8fBLpv6RE/pcvDF88TDwyzQ5ZOTOmzfW0Re9ec2ai
	 1wpiopSbyb/T1RPNXsJYcN7SLZLh2XdRI/gNBcCCetgdR5+AcXKIqwYklE+QVwI3cMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEtTVemh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B44B606A32D;
	Thu, 17 Dec 2026 17:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEtTVemh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7ECC1F00AE8;
	Thu, 17 Dec 2026 17:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530012;
	bh=mN+rovzQgjWiD4HSUXgaat2aHlUIZfyaUsxabq+4oEA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iEtTVemha1wbTqyzIVPYOaJqSFHHTT4m0xFRmwtTG7oStQc/YTfw7i/R7Cq+Nlx65
	 uxwQwKqTWVH+vt5J76nMgQ0COxPEg3B9VvG+nwtOY5D9NUt+nTyGktRspM8tzsxHmj
	 0E267aa9H88WfDWmCrm+ziaGvxlo05vcScKjLUEcNoJSmjUS8MS2FUgw0IW0SNE8Rf
	 saJ+w1QG+SFsEkwn1ysnsXnfm9QlnzQEccO8FXSQiExp1Yb2MjuewyuSuulfIzX0VT
	 qBwxjJWWo5t4dBvkWE2L282D7AMu6HmrxgXfQtKitWk2Gd9fzwRRF8AoGi+rbG0PH1
	 i8mDcakoEcLPA==
Subject: Re: [PATCH net-next v5 10/10] net: stmmac: qcom-ethqos: add QCS615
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
Date: Thu, 17 Dec 2026 17:53:30 +0000
Message-ID: <179753001043.3147.16777378647282291897@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-10-ea0221089a80@oss.qualcomm.com>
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

- [Medium] The new `qcs615_data` descriptor
  (drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c, lines…

--

net: stmmac: qcom-ethqos: add QCS615 EMAC support

This commit adds a dedicated qcom,qcs615-ethqos match entry and a
qcs615_data descriptor with phy_managed_delays enabled. With it, rgmii-id
on QCS615 uses the DLL-bypass configuration. The new descriptor does not
carry the QCS404 POR table.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 0201ba2e3158e..d6dd0d510f09c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -251,6 +251,13 @@ static const struct ethqos_emac_driver_data emac_v2_3_0_data = {
>  	.setup = ethqos_hlos_setup,
>  };
>  
> +static const struct ethqos_emac_driver_data qcs615_data = {
> +	.rgmii_config_loopback_en = true,
> +	.phy_managed_delays = true,
> +	.has_emac_ge_3 = false,
> +	.setup = ethqos_hlos_setup,
> +};

[Severity: Medium]

Does leaving out .rgmii_por and .num_rgmii_por change behaviour for
QCS615 boards that use rgmii, rgmii-rxid or rgmii-txid?

The binding in qcom,ethqos.yaml requires QCS615 nodes to use
"qcom,qcs615-ethqos", "qcom,qcs404-ethqos". It does not restrict
phy-mode.

Before this patch those nodes matched the qcs404 fallback and got
emac_v2_3_0_data, which carries emac_v2_3_0_por. The new qcs615 entry
in qcom_ethqos_match is more specific, so those nodes now get
qcs615_data instead.

There don't seem to be any in-tree DTS users of qcs615-ethqos yet.
DTBs built against the binding would still be affected.

For the non-ID RGMII modes, qcom_ethqos_probe() only warns:

    if (data->phy_managed_delays &&
        phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
        ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
        dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
                 phy_modes(ethqos->phy_mode));

ethqos_fix_mac_speed_rgmii() then runs the full DLL and IO macro
sequence for these modes. The POR reset loop now runs zero times:

    /* Reset to POR values and enable clk */
    for (i = 0; i < ethqos->data->num_rgmii_por; i++)
        rgmii_writel(ethqos, ethqos->data->rgmii_por[i].value,
                     ethqos->data->rgmii_por[i].offset);

So none of these registers are reset to a known value:

    RGMII_IO_MACRO_CONFIG
    SDCC_HC_REG_DLL_CONFIG
    SDCC_HC_REG_DDR_CONFIG
    SDCC_HC_REG_DLL_CONFIG2
    SDCC_USR_CTL
    RGMII_IO_MACRO_CONFIG2

Much of the rest of the sequence only sets bits and relies on that reset
to clear them. In ethqos_rgmii_macro_init():

    if (speed != SPEED_1000) {
        ...
        rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
                      SDCC_HC_REG_DDR_CONFIG);
    } else {
        ...
        rgmii_setmask(ethqos, SDCC_DDR_CONFIG_PRG_DLY_EN,
                      SDCC_HC_REG_DDR_CONFIG);
    }

Neither branch clears the enable that the other branch sets.

Other bits behave the same way:

- At 1G, ethqos_fix_mac_speed_rgmii() sets DLL_EN, CK_OUT_EN and
  SDCC_USR_CTL[26:24]. Nothing clears them at 10/100.

- The CDR_EN, CDR_EXT_EN and DDR_CAL_EN settings from
  ethqos_dll_configure() are only undone by the POR write.

- RGMII_CONFIG_MAX_SPD_PRG_2 and RGMII_CONFIG_MAX_SPD_PRG_9 are written
  only at 100M and 10M.

After a renegotiation between 1G and 10/100, could both RX delay
mechanisms end up enabled at once, with the DLL still enabled at 10/100?
The first link-up would also depend on whatever state the bootloader
left.

The commit message says:

    The
    existing compatible binding and qcom,qcs404-ethqos fallback remain
    unchanged.

The binding text is unchanged. At runtime, though, these modes used to
get a POR-baselined setup through emac_v2_3_0_data, and now they run
without that baseline.

The RGMII_ID bypass in ethqos_fix_mac_speed_rgmii() returns before the
POR loop. Would adding this to qcs615_data leave the tested rgmii-id
path untouched and restore the previous behaviour for the other modes?

    .rgmii_por = emac_v2_3_0_por,
    .num_rgmii_por = ARRAY_SIZE(emac_v2_3_0_por),

Failing probe for the unsupported modes would be another option.

> +
>  static const struct ethqos_emac_por emac_v2_1_0_por[] = {
>  	{ .offset = RGMII_IO_MACRO_CONFIG,	.value = 0x40C01343 },
>  	{ .offset = SDCC_HC_REG_DLL_CONFIG,	.value = 0x2004642C },

[ ... ]

> @@ -1124,6 +1131,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
>  
>  static const struct of_device_id qcom_ethqos_match[] = {
>  	{ .compatible = "qcom,qcs404-ethqos", .data = &emac_v2_3_0_data},
> +	{ .compatible = "qcom,qcs615-ethqos", .data = &qcs615_data},
>  	{ .compatible = "qcom,sa8255p-ethqos", .data = &emac_v4_0_0_scmi_data},
>  	{ .compatible = "qcom,sa8775p-ethqos", .data = &emac_v4_0_0_data},
>  	{ .compatible = "qcom,sc8280xp-ethqos", .data = &emac_v3_0_0_data},

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
