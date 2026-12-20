Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728118;
	b=Uz8lgU9F6zWQLIKSaddCJ8vMyAsvnfBVMqdj0kMRwLLZuFBrVrLXWCkTA3GaaoX9YU2a
	 9qKXCR8EsjlJH+NoKJYi2xadHzXN0QNKPtFe+t+1pXUaYliRQ61O4iQnlhtrSbwt848DI
	 AdUGl13lNWUFPeAkBK/EVbaUwo63Ix3hOWrTEl5nzfPsLru58WRPJNcM1rPIGXw5dr5LZ
	 s+1jZA5HUXAtp4w0ubJYXRXrLzRCB5gtyWPKCj9EqG3uJgJDa6+lp3FC6+lkud0nuutv6
	 HI1c9PRaQ4St2cqfEARv2nrNJhIIU6q6zz2fMjG0Gc9JBHyxBW/WeAfyRpEhU/BtpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728118;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9bHDfERf6a+42cAgHfBDIhW1GDc0zpLrcMr5fNk12YE=;
	b=qSnH/Fxc0a00NGn2sIx+etcttSEe/bhcaZjzNbNXP2VAxK+1LUhCdGdygmzZSLk5Lrjq
	 oCZuNZmyazEGYZxFlHCH9XcDTySzvf+ShuV8isA2CPMu67LdL28bGRLc+9wl/O8XTYD5u
	 BVDGvQKgY9yNnxwmZdG9BqvYRi1Xcp4zbDLGPathNaP/DsCMkNI/aBDph9V9+ovpIjtlj
	 wih/RQ2TYB5NG/m94KrCChZ4UueRrofIfHmUaGD1hDxSmSLc6Cdx+5SVRklmzNT+67kj4
	 NddJQrjsBUNom2RiXJ7mJTvdEEn0nXXT62aPui6E9c2Ufx17PEFjxKpiiO9oP/crxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMoXF3XZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B8E606A334;
	Sun, 20 Dec 2026 00:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMoXF3XZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F22A1F000DE;
	Sun, 20 Dec 2026 00:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728118;
	bh=9bHDfERf6a+42cAgHfBDIhW1GDc0zpLrcMr5fNk12YE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hMoXF3XZm4W2KxH+nmmavdlIjGDA8zh0QLLxebj0CbLgRJqwlrEzy3vCXomHyHhlr
	 nivr/gxBjK9p6GfNEpfGbBoQ/JCcg/o+CeJ3BnFyENjbqLKZPoT9rVKfkbTToyQ7jB
	 kNCXY0yUuHPHmMVd0I4IGYQq1QFvg0XaxS+TWUmnKsZv/ln8Pp7jz3BfxjmdvMtb3K
	 /64HYSU4JcRuAyWZh8wWnNrKZFcDhb5iXTx00rknlKwb4lArEkRHpDdpe8jHHwEkTH
	 FXFf6Mw2J4zEWTQCwLjpGTGc1sj1eYZdZBZlxbBSTvaa/MMk4fZ3pYdUATSzAV3Ag5
	 f+X4Vx3SlWJdA==
Subject: Re: [PATCH net-next v6 03/10] dt-bindings: net: qcom,ethqos: add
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
Date: Sun, 20 Dec 2026 00:55:16 +0000
Message-ID: <179772811690.3147.2054847470034709769@kernel.org>
In-Reply-To: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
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

- [Medium] The Shikra branch of qcom,ethqos.yaml requires `pcie-tile-axi-
  noc` (clock index 5) on every qcom,shikra-ethqos node.
- [Low] In Documentation/devicetree/bindings/net/qcom,ethqos.yaml the
  patch declares `operating-points-v2` and `opp-table` under the top-…
- [Low] The commit message says "Shikra's EMAC supports RGMII only".
- [Low] For EMAC0, the operating-points-v2 description in
  qcom,ethqos.yaml (lines 86-89) asks for three separate OPP rates:…

--

dt-bindings: net: qcom,ethqos: add qcom,shikra-ethqos compatible

This patch adds the qcom,shikra-ethqos compatible to the qcom,ethqos and
snps,dwmac bindings. Shikra needs six clocks, including two NOC access
clocks, plus operating-points-v2 and power-domains, and a new if/else
block in allOf enforces this. Existing compatibles stay limited to four
clocks.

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
For EMAC0, this description asks for three separate OPP rates. Can these
clocks actually run at different rates?

In drivers/clk/qcom/gcc-shikra.c, gcc_emac0_axi_clk,
gcc_emac0_axi_sys_noc_clk and gcc_pcie_tile_axi_sys_noc_clk are all
branches of gcc_emac0_axi_clk_src. None of them has its own divider, and
all of them pass rate requests up to the parent:

	.name = "gcc_emac0_axi_clk",
	.parent_hws = (const struct clk_hw*[]) {
		&gcc_emac0_axi_clk_src.clkr.hw,
	},
	.num_parents = 1,
	.flags = CLK_SET_RATE_PARENT,

The driver later in the series uses dev_pm_opp_config_clks_simple(),
which calls clk_set_rate() on each clock in turn. If so, every call
reprograms the same RCG and the last value wins.

A DT that gives these three clocks different opp-hz values would pass
validation. The hardware would then run at a rate other than the one the
selected OPP, and its required-opps VDD_CX vote, describes.

Should the description state that the three values must match, or
document the shared parent?

> +
> +  opp-table:
> +    type: object
> +

[ ... ]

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

[Severity: Medium]
This makes pcie-tile-axi-noc mandatory on every qcom,shikra-ethqos node.
Is that right for both EMAC instances?

Shikra seems to have two EMACs, each with its own AXI RCG
(gcc_emac0_axi_clk_src and gcc_emac1_axi_clk_src) and its own GDSC.
There is only one PCIe-tile NOC branch, though, and its parent is EMAC0's
RCG:

drivers/clk/qcom/gcc-shikra.c:
	.name = "gcc_pcie_tile_axi_sys_noc_clk",
	.parent_hws = (const struct clk_hw*[]) {
		&gcc_emac0_axi_clk_src.clkr.hw,
	},
	.num_parents = 1,
	.flags = CLK_SET_RATE_PARENT,

The commit message says:

  The three clocks under the EMAC RCG gate DMA NOC access.

Does that hold for EMAC1? Its stmmaceth and axi-noc clocks come from
gcc_emac1_axi_clk_src, but pcie-tile-axi-noc comes from EMAC0's RCG.

In "net: stmmac: qcom-ethqos: add Shikra EMAC support", every instance
registers stmmaceth, axi-noc and pcie-tile-axi-noc through
dev_pm_opp_config_clks_simple(). An OPP set on EMAC1 would then go
through:

ethqos_clks_config(true)
  qcom_ethqos_set_opp()
    dev_pm_opp_set_opp()
      clk_set_rate() on pcie-tile-axi-noc
        -> gcc_emac0_axi_clk_src reprogrammed

If the two OPP tables give different rates, could EMAC1 probing or
resuming retune EMAC0's AXI/NOC RCG while EMAC0 DMA is running?

The binding has no per-instance way to describe this shared parent. I
could not tell from the tree whether EMAC1 needs the PCIe-tile path at
all.

> +          contains:
> +            const: rgmii

[Severity: Low]
The commit message says "Shikra's EMAC supports RGMII only", and this
contains: const: rgmii is how the binding enforces it, by ruling out
"phyaux". Other in-tree hardware descriptions seem to disagree.
Documentation/devicetree/bindings/clock/qcom,shikra-gcc.yaml lists these
GCC inputs:

      - description: EMAC0 sgmiiphy mac rclk source
      - description: EMAC0 sgmiiphy mac tclk source
      - description: EMAC1 sgmiiphy mac rclk source
      - description: EMAC1 sgmiiphy mac tclk source

gcc-shikra.c also implements gcc_emac{0,1}_cc_sgmiiphy_{rx,tx}_clk
phy-mux clocks and gcc_emac{0,1}_phy_aux_clk. That is the same layout
sa8775p uses for SGMII ethqos with "phyaux" and phys = <&serdes>.

If the silicon can do SGMII, does this exclude a valid phyaux/SerDes
configuration?

If it really is RGMII-only, the Shikra branch still accepts phys,
phy-names = "serdes" and any phy-mode. Should those be constrained too?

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
operating-points-v2 and opp-table are added under the top-level
properties, so every compatible now accepts them. Only the description
text limits them to Shikra.

Before this patch, unevaluatedProperties: false rejected both properties
on every ethqos compatible, and snps,dwmac.yaml does not define them.

This else branch only caps clocks and clock-names. Should it also set
operating-points-v2: false and opp-table: false? Otherwise qcs404,
qcs615, sa8775p, qcs8300, sc8280xp and sm8150 nodes with an OPP table
pass dtbs_check.

The commit message says existing compatibles "retain their four-clock
layout", but it does not mention this loosening.

> +
>  unevaluatedProperties: false

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218-shikra_ethernet-v6-0-c0f7e076b0b3%40oss.qualcomm.com
