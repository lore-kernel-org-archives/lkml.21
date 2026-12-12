Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050140;
	b=03DbZT3piMjHUn48UV7Fi7g2H5xMcED3TWrsb7AKZFgMRmByzuNNipPg+s0XIGl121Mh
	 H7V3C3mnP4GxGMi/AFB1/HNLJnVm67goEVXZQLCsuEgijpPzASkdmlZ6yvQ/GTjHe1bVw
	 Wc5/7tF2cPnqzFollj5qqFH2m59bRnXxXKjBJLqCBAvlgY9PjnBK1PNpHrfZmHEi19j9s
	 E4ynmqVr+ZdBzqgfpRrhkmfzGwz0y/K6WfcC/XEsPAeKUD+CdUAvLyY7Bf4Mz3qZ+atZH
	 TIIdrbfSIRYBjjG0n9A9LCCvvIPHGHISFntkVyCWzvyAppZ5FC+zrC+jqWadkmxy74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050140;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=L6+9sFNMCa/WkfqDeWKQkn7ip0RIbAzxBb4vF5cZlOA=;
	b=3sdPK4YrhB6qV+U17d+Zr1nKq3mwFffEjeRXT1gNjxjgUUAPnuzqDNorYSeV9Zc8VlYI
	 Di385vHmEft0/49r6ehxLbcoZwIaZR0TputfsnvcYeTBHiC2Gx8NaKqRlS8fgA4r/2lgO
	 jOBYX/mH0c/SMjVyOgTvaYCRQjp1hTvVkuMmd7gx+QJyVmjykYI8FaIlmVMEdY1BI43UW
	 2QEHUyhA+fglMxR/8te2Z+YpdHgi0+oZNr0VAG1OgTn8i0M6HiVea406rkKAuMFJpRCa/
	 0BOfX29ozxGWeWFYd+5A7uINBMn6XnndDiO+r4ueXWslzQnpK7B+n5fCcduOMYQB4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsStgmmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB87A606A681;
	Sat, 12 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UsStgmmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F4A1F00936;
	Sat, 12 Dec 2026 04:35:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797050140;
	bh=L6+9sFNMCa/WkfqDeWKQkn7ip0RIbAzxBb4vF5cZlOA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UsStgmmghGUfxXbCjftWYeXVE0Pinwuo3dK5k6SThmNEB8ThARSBDfdS0+Z1ZgvWp
	 Zih5sj+z6SgmkIwK9JpGS9zvdLNmXCS8XGQ9GmdiMUEB0RLsonIUHRpkeu2xpDtQ3G
	 8Pogsj031GTlKPLoFhBzQZW2czS8LibD52rmhJqWw5agqNie6/jHAt+/ELg7hFEk8u
	 mO05ou1fexdyEUhGyLFojdYc7EhmJeRJDS8yaG3SgaPgwWNNkzMLasiYBp6Di4MjCK
	 bKz4T9KKA4Ypd70Kk2Xzkz55QefYmi2RsxtFsI+0w3VrZdYMyFwEsfSJscoCEpn6x9
	 5PmQV239iAukw==
Subject: Re: [PATCH RESEND net-next v7 2/7] dt-bindings: net: ftgmac100: Add
 AST2700 compatible
From: netdev-bot+sashiko@kernel.org
To: jacky_chou@aspeedtech.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 ratbert@faraday-tech.com, edumazet@kernel.org, hkallweit1@gmail.com,
 linux@armlinux.org.uk, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, conor.dooley@microchip.com
Date: Sat, 12 Dec 2026 04:35:39 +0000
Message-ID: <179705013918.3148.3048959113520201609@kernel.org>
In-Reply-To: <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
References: <20261208-support_ast2700-v7-2-02c08cf464e5@aspeedtech.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] `properties: compatible` in faraday,ftgmac100.yaml is now a
  flat `enum`.
- [Medium] dt-bindings: net: ftgmac100: missing required clocks breaks
  faraday,ftgmac100
- [Low] The commit message's account of driver enforcement is still wrong
  once the whole series is applied.
- [Low] Concern: the binding documents aspeed,ast2700-mac, but
  ftgmac100.c has no match entry, so AST2700 nodes cannot bind.
- [Low] The AST2700 conditional (faraday,ftgmac100.yaml line 96) uses
  `oneOf` over `required: [phy-mode]` and `required: [use-ncsi]`.

--

dt-bindings: net: ftgmac100: Add AST2700 compatible

This adds aspeed,ast2700-mac to the faraday,ftgmac100 binding. It allows
the reset line and the one-or-two-clock layout for AST2700. It also
requires exactly one of phy-mode or use-ncsi on AST2700 nodes.

> Require exactly one of "phy-mode" or "use-ncsi" in the device tree
> when the AST2700 compatible is used. The driver only enforces
> "phy-mode" when NC-SI is not in use: ftgmac100_probe_dt() takes the
> NC-SI path before ftgmac100_mii_probe(), where the AST2700 phy-mode
> check lives, is ever reached.

[Severity: Low]
Is this description of where the driver enforces phy-mode accurate?

The AST2700 phy-mode check in ftgmac100_mii_probe() only arrives later in
the series, in "net: ftgmac100: Require phy-mode for AST2700". Even with
that patch applied, the check doesn't look reachable on AST2700.

ftgmac100_probe() only sets up the MDIO bus for the older MACs:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_probe() {
    ...
	if (priv->mac_id == FTGMAC100_FARADAY ||
	    priv->mac_id == FTGMAC100_AST2400 ||
	    priv->mac_id == FTGMAC100_AST2500) {
		err = ftgmac100_setup_mdio(netdev);
    ...
}

So priv->mii_bus stays NULL on AST2700, and ftgmac100_mii_probe() returns
before it reaches the AST2700 test:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_mii_probe() {
    ...
	if (!priv->mii_bus) {
		dev_err(priv->dev, "No MDIO bus available\n");
		return -ENODEV;
	}
    ...
		if (priv->mac_id == FTGMAC100_AST2700) {
			dev_err(priv->dev, "phy-mode is required for this SoC\n");
			return -EINVAL;
    ...
}

The only phy-mode enforcement that actually runs for AST2700 seems to be
the generic of_get_phy_mode() call inside of_phy_get_and_connect(), on the
phy-handle/fixed-link path.

Should the commit message point to that path instead? Alternatively,
should the driver check move to a place where it can run?

> diff --git a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> index 9d352e3686aaf..95f4993939cf6 100644
> --- a/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> +++ b/Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml
> @@ -16,6 +16,7 @@ properties:
>        - aspeed,ast2400-mac
>        - aspeed,ast2500-mac
>        - aspeed,ast2600-mac
> +      - aspeed,ast2700-mac

[Severity: Medium]
Does this flat enum still accept the existing in-tree Aspeed MAC nodes?

dt-schema treats a bare enum under compatible as a single-item array, so
it allows only one string. Every in-tree Aspeed MAC node uses the
two-string fallback form:

arch/arm/boot/dts/aspeed/aspeed-g6.dtsi:
	compatible = "aspeed,ast2600-mac", "faraday,ftgmac100";

aspeed-g4.dtsi (mac0/mac1), aspeed-g5.dtsi (mac0/mac1) and
aspeed-g6.dtsi (mac0-mac3) all use this form. Every AST2400/2500/2600
board includes one of these files.

Won't dtbs_check now report all of these nodes as too long?

The flat enum came from the preceding patch, "dt-bindings: net:
ftgmac100: Make Aspeed compatibles standalone". This patch extends it and
describes the result as "consistent with the other Aspeed compatibles".
The series doesn't touch arch/, so nothing updates these nodes.

Could the dtsi files be updated? Another option is to keep the two-string
form (the SoC-specific string followed by faraday,ftgmac100) valid next to
the standalone form.

[Severity: Low]
At this commit, ftgmac100_of_match[] in ftgmac100.c has no
aspeed,ast2700-mac entry, so AST2700 nodes wouldn't bind yet.

The next patch, "net: ftgmac100: Add AST2700 compatible support", adds
FTGMAC100_AST2700, ftgmac100_match_data_ast2700 and the matching
ftgmac100_of_match[] entry. It also sets is_aspeed for AST2700.

This looks like the normal binding-before-driver order. Are the driver
changes expected to be merged together with this patch?

>  
>    reg:
>      maxItems: 1

[ ... ]

> @@ -79,12 +80,24 @@ allOf:
>            contains:
>              enum:
>                - aspeed,ast2600-mac
> +              - aspeed,ast2700-mac
>      then:
>        properties:
>          resets: true
>      else:
>        properties:
>          resets: false
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: aspeed,ast2700-mac
> +    then:
> +      oneOf:
> +        - required:
> +            - phy-mode
> +        - required:
> +            - use-ncsi

[Severity: Low]
Doesn't oneOf make phy-mode and use-ncsi mutually exclusive here?

oneOf fails when both subschemas match, so a node like this would be
rejected:

	phy-mode = "rmii";
	use-ncsi;

The driver accepts this combination. ftgmac100_probe_dt() checks use-ncsi
first:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_probe_dt() {
    ...
	if (of_get_property(np, "use-ncsi", NULL))
		return ftgmac100_probe_ncsi(netdev, priv, pdev);
    ...
}

ftgmac100_probe_ncsi() then connects the fixed PHY with
PHY_INTERFACE_MODE_RMII and never reads phy-mode.

Several in-tree Aspeed boards already set both properties. Examples are
aspeed-bmc-asus-x4tf.dts (mac2/mac3), aspeed-bmc-nvidia-gb200nvl-bmc.dts,
aspeed-bmc-quanta-s6q.dts and aspeed-bmc-inventec-starscream.dts.

The rationale in the commit message only calls for at least one of the
two. Would anyOf fit better? An if on use-ncsi with phy-mode required in
the else branch would also work.

[ ... ]

> @@ -124,6 +138,7 @@ allOf:
>                  - aspeed,ast2400-mac
>                  - aspeed,ast2500-mac
>                  - aspeed,ast2600-mac
> +                - aspeed,ast2700-mac
>      then:
>        properties:
>          clocks: false
>

[Severity: Medium]
Can a plain faraday,ftgmac100 node still pass validation with the
clock rules as they stand after this series?

This block sets clocks: false and clock-names: false for any compatible
that isn't one of the Aspeed strings, so a faraday,ftgmac100 node has
to omit both properties. The allOf entry right after it, added in
"dt-bindings: net: ftgmac100: Make Aspeed compatibles standalone",
looks like this:

	- if:
	    properties:
	      clocks:
	        minItems: 2
	  then:
	    required:
	      - clock-names

The if clause has no required: [clocks]. In JSON Schema, properties
only checks keys that are present. When clocks is absent, the if
therefore matches vacuously and the then branch requires clock-names.
That contradicts clock-names: false above. As a result every
faraday,ftgmac100 node fails dtbs_check, whatever it contains.

There's a second gap in the same rule. When clocks does have two
entries on AST2500/2600/2700, the then branch only requires clock-names
to exist. Both the top-level clock-names and the AST2500/2600/2700
branch allow minItems: 1, so a node with two clocks and only one
clock-names entry passes. ftgmac100_setup_clk() looks up the RMII
gate by the name "RCLK". On such a node the second clock would
silently never be found and enabled.

This patch extends the exclusion list right above that rule, so
AST2700 nodes are affected by it too.

Could the if clause gain required: [clocks], and could the then branch
require two clock-names entries? Alternatively, should the check move
inside the AST2500/2600/2700 then branch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-support_ast2700-v7-0-02c08cf464e5%40aspeedtech.com
