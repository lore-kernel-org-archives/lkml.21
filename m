Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050139;
	b=lyb2zTqtZtcXzSyQgkf0JWnEMZU/NfbhVPs1/I6+gurPMtEig4BX3eOdDiFRDV/Fj/Pl
	 UaOwldxXHYjJx+yvDeXSO5M/+79k321V1bD5jx6DcGdqRPzU7ET2hQJ5PJsvA1+6ffK0c
	 q6luL/YnUejBpTvsvhMz9BFK2Hec5p8/hpplj7NGuRgB67TzrEwGdYO90Ibh0UQpn28AI
	 c3b311rbtJh1sTAB8Qj+gimb/RSm6VzaOS//9ud8L123zSeXcs/mdYSZakzUEzJvxbZaV
	 bzC4s+AzJyPafeNEE9atQl9snEcUWbydwv8KMdslGzOUvtjEaB6ni8i4e6DEbmpw64A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050139;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JNitZyzdlEq3BEBh9yHO0Iq+E0qbSJhIjD+dZSdmcV8=;
	b=2oXKuXhhiYbpDLaB6ZmAX9du/J0cZ+ADaYHI/Xaubf+TPbIdrZXd5+jQLruKTjb41CLN
	 1qcJGZ1U5UDIDKGK0orFXnbPyb/eK4J+ttP6HQ0ne1PSd/Amm+c0439ZpiopVx5WYgTjF
	 AkiXR12Jr52+Jd9N5IAB0hUfzDNlb62aWW+YJ4xmlbBddS9EOv7CRe1U6wNeKpfFU1Zi1
	 3eDgXUmUN0yfgh6j3YqTI2+nWJIetEd1QY7VG/Ze4IXjSjjoDGmUYKNl+2ibnoHo9lBhq
	 Yu8Ppw5RIDIEVSVLbJsfj5J65dcQLZLr9203eAHZ2Ozkv/gT1DpHzVwJDOhFjtrlATg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcfwTvGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C257606A31A;
	Sat, 12 Dec 2026 04:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcfwTvGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161021F00936;
	Sat, 12 Dec 2026 04:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050139;
	bh=JNitZyzdlEq3BEBh9yHO0Iq+E0qbSJhIjD+dZSdmcV8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fcfwTvGG79XopC4F2/Kj3J1ZHVB88l8x5bcdwdKDoZPq35b7xTYrJ65BupO/9ylOg
	 OCQbLT54w/oEvmdAUmFVstTO3hU6i6h8FGezIVmeQjXFkyNBQKGyFxwceBtq09xwfe
	 6ajVZhr+zR3dxTK1g/4Zg/sYvsdcFH/Eqhe9bqAQABHH5GCmdqSVL2DWXcuaZQAfY5
	 CtG7lc+JtFmF0ynATz5n2ao/3z3BoOSQb/FCzKX0p5UJ5Ppbcyr1migs1qZr5OdWZr
	 jXsV0agay0vbFyN2ZegXrGYBqcZNpjnIp3pXgxyeISkt18qoN+BpJjHOEg+zMu91yg
	 mJI+U6n/sDzzQ==
Subject: Re: [PATCH RESEND net-next v7 1/7] dt-bindings: net: ftgmac100: Make
 Aspeed compatibles standalone
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:37 +0000
Message-ID: <179705013755.3148.16914750160507673059@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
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

- [Medium] The new last `allOf` entry in
  Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml (lines…
- [Low] Changing `properties: compatible` from `oneOf` (generic alone, or
  Aspeed + `faraday,ftgmac100`) to a flat single-string `enum` (yaml…
- [Low] The committed message says that if an Aspeed node bound through
  the generic entry, ftgmac100_probe() would "set…
- [Low] For aspeed,ast2500-mac and aspeed,ast2600-mac (and
  aspeed,ast2700-mac by the end of the series), the new entry at…

--

dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone

This changes the ftgmac100 binding so that aspeed,ast2400-mac,
aspeed,ast2500-mac and aspeed,ast2600-mac are standalone compatibles
and no longer need the faraday,ftgmac100 fallback. It also adds
per-compatible constraints for clocks and clock-names, and updates the
examples to match.

> The aspeed,ast2400-mac, aspeed,ast2500-mac, and aspeed,ast2600-mac
> compatibles are currently only valid when paired with the generic
> "faraday,ftgmac100" fallback: if a node ever bound through the
> generic entry alone, ftgmac100_probe() would set
> rxdes0_edorr_mask/txdes0_edotr_mask to BIT(15) instead of the Aspeed
> BIT(30), skip Aspeed clock setup, and leave the DMA mask too narrow.

[Severity: Low]
Is the "leave the DMA mask too narrow" part right for these three
compatibles?

The EDORR/EDOTR and clock setup differences match ftgmac100_probe().
However, at this commit there is no dma_set_mask or DMA_BIT_MASK call
anywhere in drivers/net/ethernet/faraday/.

DMA mask handling only arrives later in the series, in "net: ftgmac100:
Add AST2700 upper DMA address support". It is gated on a quirk that
only ftgmac100_match_data_ast2700 sets:

    if (priv->quirks & FTGMAC100_QUIRK_DMA_35BIT) {
        err = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(35));

AST2400, AST2500 and AST2600 never change the DMA mask, so binding
through the generic entry could not leave it too narrow for them.

The note below the --- says no kernel plus devicetree combination has
ever bound through the generic entry. That note won't be in git
history.

Could the commit message drop the DMA mask clause and include that
disclaimer?

> diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> index d14410018bcf6..9d352e3686aaf 100644
> --- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> +++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> @@ -11,14 +11,11 @@ maintainers:
>  
>  properties:
>    compatible:
> -    oneOf:
> -      - const: faraday,ftgmac100
> -      - items:
> -          - enum:
> -              - aspeed,ast2400-mac
> -              - aspeed,ast2500-mac
> -              - aspeed,ast2600-mac
> -          - const: faraday,ftgmac100
> +    enum:
> +      - faraday,ftgmac100
> +      - aspeed,ast2400-mac
> +      - aspeed,ast2500-mac
> +      - aspeed,ast2600-mac

[Severity: Low]
With the flat enum, the two-string "aspeed,astXXXX-mac",
"faraday,ftgmac100" form no longer validates. Every in-tree Aspeed MAC
node still uses that form.

arch/arm/boot/dts/aspeed/aspeed-g4.dtsi (mac0, mac1):
    compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";

arch/arm/boot/dts/aspeed/aspeed-g5.dtsi (mac0, mac1):
    compatible = "aspeed,ast2500-mac", "faraday,ftgmac100";

arch/arm/boot/dts/aspeed/aspeed-g6.dtsi (mac0 to mac3):
    compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";

Won't dtbs_check now fail for every AST2400/2500/2600 board until these
.dtsi files are updated?

Runtime binding is not affected, because ftgmac100_of_match still has
per-SoC entries. The plan to fix the .dtsi files through the Aspeed
tree only appears in the note below the ---, so the commit message
does not record this.

Could the commit message mention it?

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - aspeed,ast2500-mac
> +              - aspeed,ast2600-mac
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 1
> +          maxItems: 2
> +        clock-names:
> +          minItems: 1
> +          maxItems: 2
> +      required:
> +        - clocks

[Severity: Low]
This block limits clocks and clock-names separately, so can mismatched
counts still validate? Both of these appear to pass:

  - two clocks with clock-names = "MACCLK"
  - one clock with clock-names = "MACCLK", "RCLK"

The new rule at the end of allOf only requires clock-names to be
present. It does not require two entries.

The second case already exists in tree. &mac3 in
aspeed-bmc-ampere-mtmitchell.dts has:

	clock-names = "MACCLK", "RCLK";
	use-ncsi;

It only inherits clocks = <&syscon ASPEED_CLK_GATE_MAC4CLK> from
aspeed-g6.dtsi.

In both cases ftgmac100_setup_clk() does this:

    priv->rclk = devm_clk_get_optional_enabled(priv->dev, "RCLK");

That call returns NULL when no clock exists at that name's index. Probe
then succeeds, but the RCLK gate is never enabled.

The one clock with two names gap existed before this patch. Would
pairing the counts cover both cases? For example, require clock-names
minItems 2 when clocks has two items, and the reverse for maxItems 1.

> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              enum:
> +                - aspeed,ast2400-mac
> +                - aspeed,ast2500-mac
> +                - aspeed,ast2600-mac
> +    then:
> +      properties:
> +        clocks: false
> +        clock-names: false
> +  - if:
> +      properties:
> +        clocks:
> +          minItems: 2
> +    then:
> +      required:
> +        - clock-names

[Severity: Medium]
Does this last if also match nodes that have no clocks property? The if
has no required: [clocks], and in JSON Schema a properties condition
passes when the property is absent.

For a plain compatible = "faraday,ftgmac100" node, the block above
forbids clocks and clock-names. Clocks is therefore always absent, so
this if always matches and makes clock-names required. The block above
forbids clock-names, so the two rules contradict each other.

That seems to mean no faraday,ftgmac100 node can pass dtbs_check. This
includes a node that follows the commit message's "the plain
faraday,ftgmac100 compatible takes none".

The driver still binds that compatible on its own through
ftgmac100_of_match. ftgmac100_probe() only calls ftgmac100_setup_clk()
when priv->is_aspeed is set, so a node without clocks is valid.

The examples only cover aspeed,ast2500-mac, so dt_binding_check
doesn't catch this. The block is unchanged at the end of the series,
where only aspeed,ast2700-mac is added to the neighbouring lists.

Would adding required: [clocks] to the if fix this? qca,qca7000.yaml
and qcom,ipa.yaml already do that.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
