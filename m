Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530002;
	b=03bIzJLrtchahTfXqgO2PATwdQCMgcWPheVMcbO8rijBe+bn8q0cbfUZ3+Y+Fy2SeEI7
	 N//RlRWKfBKcNpGpfLjuvZ6WnFQ/AgUkErlrGS1kmuaSzkVOhbqr0hMDY6M5r2PpNZfKK
	 E/DsvDUrizkl0YNw+ciwdnS3BRRo3n0e7gqT4rxzeLraHYW8uS62AH/0S6ZFkX3SbVYHB
	 t3swcBMNivT+Jujey2MnmK6dZLyf+gVwosC80m5ABQ5WYpN2ec3DyXL8kg8y5ItStzZXX
	 uvI1r9KYRY0tQDHQuJaDgMz3sWkmKHp1+TF0UXRn7qmNqBXmnOE5NP0j/AmrTY1ZG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530002;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O/L50QKAh0dQOoS1gYw8rRwEpgl20BYKtAtU8yotLWY=;
	b=kdV9RsgfhyoV/TPijaNndEKG5N2Ru2wo5lVKkh7JF90GYrMBVVcmENSBvWshAx4SXGsE
	 cDxkCgY+ukFSWoVsLVJukip8bTM3nkKxuccv28lnMX/iywGHAYk6GPTitWMRuPhlFXqQb
	 kQOix9dJ2qO4u6xNVk8nHvgYtXE49GPH7ocEXQBxG7sFlEMYVi4TvVIHQa4QQJ1hEXeh4
	 J4NCiBhZygR9BKPIWmzNzNrtSuSUx2nOuMVkqCNshlpJxRQNb+wipPDvJSlYNiRTCkh16
	 8nMM/TyTakt53CJrkghCwm2lC73W6fsBgznQdo+RLDPtG4r9M1133CSSMSiOj6wU7yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mzcRR2/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC1B606A336;
	Thu, 17 Dec 2026 17:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzcRR2/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDAB1F008B4;
	Thu, 17 Dec 2026 17:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530001;
	bh=O/L50QKAh0dQOoS1gYw8rRwEpgl20BYKtAtU8yotLWY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mzcRR2/UM+svFkPzCzQ3B8BsrgBCrV8O0r7LrzeUynSZwQf7PoctaZXfbmHEAWhLi
	 2NBPLJXimUziFVA8NjXdPVPWSNQMHQ+2u0oUtfZOVvPmvP+HbOlh0gEOWfvliuGKcE
	 LlmL2ryxjs8QrWG3Df6iqZ7bbz1kGYG5oAI3QQktU4KYaxKHGgJYPYegiLCbCF42vd
	 zDJ+IoQz8fM3UOckK/9G7AD1nr9Sa18psZljdageNFvXvPHrj2Jt+Yvu5NIKxqamZA
	 l9N1m2/soUOgC9QWgcLPAv9mWDdeeRHIFB15AebY5qtpqEV16JlN3BNQmiOP9xvva4
	 AcuVuNFVRWz7g==
Subject: Re: [PATCH net-next v5 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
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
Date: Thu, 17 Dec 2026 17:53:20 +0000
Message-ID: <179753000010.3147.15977793572439144173@kernel.org>
In-Reply-To: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-3-ea0221089a80@oss.qualcomm.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch makes `operating-points-v2` and `opp-table` valid for
  every ETHQOS compatible (qcs404, qcs615, sa8775p, qcs8300, sc8280xp,…
- [Low] The Shikra `then:` branch in
  Documentation/devicetree/bindings/net/qcom,ethqos.yaml (lines 120-123)…
- [Low] The binding requires every `qcom,shikra-ethqos` node to have
  exactly six clocks, including `pcie-tile-axi-noc` (allOf `then:`,…
- [Low] The `operating-points-v2` description in
  Documentation/devicetree/bindings/net/qcom,ethqos.yaml (lines 86-89)…

--

dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible

This patch adds the qcom,shikra-ethqos compatible to qcom,ethqos.yaml and
snps,dwmac.yaml. It extends clocks and clock-names to up to six entries
(axi-noc, pcie-tile-axi-noc) and adds operating-points-v2 and opp-table
properties. An if/else block then makes Shikra use six clocks, the rgmii
clock and the operating-points-v2 and power-domains properties.

> diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> index ef520f8105773..3dd2bda1af514 100644
> --- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
> +++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml

[ ... ]

> @@ -81,6 +83,14 @@ properties:
>        - const: cpu-mac
>        - const: mac-mem
>  
> +  operating-points-v2:
> +    description: |
> +      For Shikra, the OPP table specifies the rates for the NOC access
> +      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.

[Severity: Low]
This description says each OPP gives separate rates for "stmmaceth",
"axi-noc" and "pcie-tile-axi-noc". Can those three rates ever differ in
practice?

In drivers/clk/qcom/gcc-shikra.c, gcc_emac0_axi_clk,
gcc_emac0_axi_sys_noc_clk and gcc_pcie_tile_axi_sys_noc_clk all look like
branch gates with CLK_SET_RATE_PARENT. All three sit under one RCG,
gcc_emac0_axi_clk_src, which uses clk_rcg2_shared_ops. The commit message
also says "The three clocks under the EMAC RCG gate DMA NOC access".

The driver later in the series uses dev_pm_opp_config_clks_simple() in
drivers/opp/core.c:

    for (i = 0; i < opp_table->clk_count; i++) {
        ret = clk_set_rate(opp_table->clks[i], opp->rates[i]);

Each call reprograms the same RCG, so the last value wins.

A DTS could list different opp-hz values for each clock. That OPP would
describe a rate/CX combination the hardware can't reach, and the
required-opps vote might not match the real NOC clock rate.

Should the binding say the per-clock values must be identical, or model
this as one scaled clock plus gates?

> +
> +  opp-table:
> +    type: object
> +
>    phys: true
>  
>    phy-names:
> @@ -95,6 +105,32 @@ required:
>    - clock-names
>    - reg-names
>  
> +allOf:
> +  - $ref: snps,dwmac.yaml#
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,shikra-ethqos
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 6
> +        clock-names:
> +          minItems: 6

[Severity: Low]
With minItems: 6, every qcom,shikra-ethqos node must list
pcie-tile-axi-noc. Shikra seems to have two EMAC instances.
drivers/interconnect/qcom/shikra.c has both xm_emac_0 and xm_emac_1.
gcc-shikra.c also has a separate EMAC1 clock set (gcc_emac1_axi_clk_src,
gcc_emac1_axi_sys_noc_clk).

The only PCIe-tile NOC clock appears to be fed by EMAC0's RCG:

drivers/clk/qcom/gcc-shikra.c:gcc_pcie_tile_axi_sys_noc_clk
			.name = "gcc_pcie_tile_axi_sys_noc_clk",
			.parent_hws = (const struct clk_hw*[]) {
				&gcc_emac0_axi_clk_src.clkr.hw,
			},
			.num_parents = 1,
			.flags = CLK_SET_RATE_PARENT,

EMAC1 has no matching clock. How is an EMAC1 node expected to meet this
constraint?

Suppose an EMAC1 node references GCC_PCIE_TILE_AXI_SYS_NOC_CLK. Later in
the series, qcom_ethqos_init_noc_clks() gets shikra_noc_clk_names with
devm_clk_bulk_get(), and dev_pm_opp_config_clks_simple() sets the rates.
EMAC1's OPP transitions would then reach gcc_emac0_axi_clk_src and change
the rates of EMAC0's stmmaceth and axi-noc clocks.

>From the tree, it isn't clear whether EMAC1's DMA really goes through the
PCIe tile. Could the binding document this per-instance difference, or
make pcie-tile-axi-noc depend on the instance?

> +          contains:
> +            const: rgmii

[Severity: Low]
This makes the fourth clock rgmii and rules out phyaux. The commit message
gives the reason:

  "Shikra's EMAC supports RGMII only."

Does that match the hardware? drivers/clk/qcom/gcc-shikra.c defines SGMII
PHY RX/TX muxes and branches for both EMACs:

  gcc_emac0_cc_sgmiiphy_rx_clk_src
  gcc_emac0_cc_sgmiiphy_tx_clk_src
  gcc_emac1_cc_sgmiiphy_rx_clk_src
  gcc_emac1_cc_sgmiiphy_tx_clk_src

It also exports GCC_EMAC0_PHY_AUX_CLK and GCC_EMAC1_PHY_AUX_CLK. On
sa8775p, these clocks back the phyaux SGMII mode.

Some things do fit RGMII-only. There is no Shikra SerDes PHY driver under
drivers/phy/, and shikra_data in the driver doesn't set
link_clk_name = "phyaux".

If Shikra really is RGMII-only, should the then branch also disallow phys
and phy-names? The top-level properties still apply to Shikra:

  phys: true

  phy-names:
    const: serdes

So a Shikra node that describes a SerDes PHY would still pass dtbs_check.
qcs404 already follows the same pattern.

> +      required:
> +        - operating-points-v2
> +        - power-domains
> +    else:
> +      properties:
> +        clocks:
> +          maxItems: 4
> +        clock-names:
> +          maxItems: 4

[Severity: Low]
operating-points-v2 and opp-table are added as top-level properties with
no compatible guard, and this else branch only limits clocks and
clock-names. Doesn't this make both properties valid for qcs404, qcs615,
sa8775p, qcs8300, sc8280xp and sm8150 as well?

Before this patch, unevaluatedProperties: false rejected them on every
ethqos node, because snps,dwmac.yaml doesn't define them.

The operating-points-v2 description starts with "For Shikra, ...". The
commit message only mentions "Existing compatibles retain their
four-clock layout".

Should the else branch also set operating-points-v2: false and
opp-table: false?

> +
>  unevaluatedProperties: false
>  
>  examples:

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-shikra_ethernet-v5-0-ea0221089a80%40oss.qualcomm.com
