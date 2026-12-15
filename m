Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294718;
	b=tE+8LjNGMxDKOqb9hJNP3goDOpns9s4mRgRjsuXpJzxqXzfIWJUrRSuKLNDqK9hKa87Y
	 +oaCMOHsuVqSDOaslBqBo1s0reO2wVbNs2/CBAQwp6fynzeUajdjOzadFFpRnIzMwm46f
	 qL6TnPugF++kLKqNX2GZpfS4jz6tOjT8iTgw3ypDVidS6Yoth9YcyROlz0Ph5MZhE85Uf
	 CX1H1imBT5tNNGEyRUXn3/icRleSAmDueX0L+JPVIomyxbO4jPIM5uiO72Okn76y6L/83
	 OI8AMy6aCWBfgvaOClXqET3WlCY3Ix06lIfCuitYU4nby735KxsEuZiVYT6Kv0wMIYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294718;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YY/1TCG+bJe3KDUx06GK5K66KCxTEOm5EYKAd4fqClI=;
	b=VWLjAfU106oK0PTOuIIIi27nfYJGodYQnQO3dmatGOs910lUZXE9NFw2A61Y01PkKW6U
	 UhSZVxn1iq2U4T7cyop+KkUCe7bgufOWrt7qGzlJAKhT0PMe7SWB0cq9sYckR8q6RddOc
	 MANecT7yz4PFJIQcDjkguw4avHKB553vctFswy9YfrYIb9IgO8vb0hrRqJBrDW6ZQEXxU
	 7olmdP/cSJgGh9M26l+1oCDP5erwqZXwssaDWM2uH94p3ufN6CyoTPFdtg70qDVw6tjmW
	 oyl/OZXSJrV4/+qMbj2IXI9UJjJF+6wUChAhx3YGeI1YJKzaoJCWTQIA9BM0vEoLP3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGYZDgEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E54A606A31D;
	Tue, 15 Dec 2026 00:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGYZDgEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424C91F01564;
	Tue, 15 Dec 2026 00:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294718;
	bh=YY/1TCG+bJe3KDUx06GK5K66KCxTEOm5EYKAd4fqClI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UGYZDgEyiW1hf/0pA3QJqAKBDM704fIjVIJr2r3LY+o5O3JtUlR8VO0vtST9yhtCL
	 8xMkR5LdJnJ8IFPKvF+LIGqGgMd6qSQJYXuMKB1MYG5HAO5IVrS2du1pkEtf8GnQSy
	 sSKRHqBCu8CXnMuWjucmKe0oyJTBwDiKKVp9h3U0g+RjGtiKrcO7Q646b35ROlwLOP
	 kPbAdP3g1saKoglQofenqfWoudqJwKV8ST3Qv1dpT0uR7OYjm7FvEF9Pl3GmOJt2TU
	 G0DlYiTO5KERAjHBv5+g9Sk0f5Q+U3ryLLuSwVjtBsP1U37EzLxJimJQvAqRpcPXYr
	 x403lhzg5mIxA==
Subject:
 Re: [PATCH net-next v2 1/5] dt-bindings: reset: add HPE GXP reset controller
From: netdev-bot+sashiko@kernel.org
To: michal.gorlas@9elements.com
Cc: verdun@hpe.com, nick.hawkins@hpe.com, p.zabel@pengutronix.de,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 marcello.bauer@9elements.com, linux@armlinux.org.uk,
 tan.siewert@9elements.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Tue, 15 Dec 2026 00:31:56 +0000
Message-ID: <179729471678.3136.14065000410743646590@kernel.org>
In-Reply-To: <20261210-umac-v2-1-a046cb62323c@9elements.com>
References: <20261210-umac-v2-1-a046cb62323c@9elements.com>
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

- [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
  reset.yaml describes one 32-bit register as a standalone device.
- [Low] Claim: the binding file
  Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml is never…
- [Low] Claim: no driver or DT consumer uses 'hpe,gxp-reset', and the
  `#reset-cells` specifier is an undocumented raw bit number with no…

--

dt-bindings: reset: add HPE GXP reset controller

This adds a devicetree binding for the HPE GXP SoC reset controller. The
controller is a single register with one reset line per bit. A line is
asserted while its bit is set.

> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> new file mode 100644
> index 0000000000000..715e26f8fe41a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> @@ -0,0 +1,40 @@

[ ... ]

> +maintainers:
> +  - Michal Gorlas <michal.gorlas@9elements.com>

[Severity: Low]
This patch doesn't add the new file to MAINTAINERS. On its own,
get_maintainer.pl would send changes to this binding only to the generic
reset framework entry.

A later patch in the series fixes this. "MAINTAINERS: Add HPE GXP UMAC
entry" adds the file to a new HPE GXP UMAC DRIVER section, with Michal
Gorlas as M:.

Is it intended to list the file under the UMAC driver entry instead of the
existing ARM/HPE GXP ARCHITECTURE entry?

> +
> +description: |
> +  Reset controller of the HPE GXP SoC. The register holds one reset
> +  line per bit. A line is asserted while the bit is set.
> +
> +properties:
> +  compatible:
> +    const: hpe,gxp-reset
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#reset-cells':
> +    const: 1
> +    description: Bit number of the reset line.

[Severity: Low]
This might not be a real problem, but the specifier is only documented as a
raw bit number with no range. Could the description list the valid bits,
or the ones that are actually wired to reset lines?

Out-of-range values are already rejected at runtime. reset_simple_probe()
in drivers/reset/reset-simple.c sets:

    data->rcdev.nr_resets = resource_size(res) * BITS_PER_BYTE;

That gives 32 for a 4 byte reg. fwnode_reset_simple_xlate() in
drivers/reset/core.c then checks:

    if (reset_spec->args[0] >= rcdev->nr_resets)
        return -EINVAL;

The compatible also gets a consumer later in the series:

- "reset: simple: add HPE GXP support" adds it to reset_simple_dt_ids.
- The UMAC driver gets the reset through
  devm_reset_control_get_exclusive_deasserted().
- The UMAC binding example uses resets = <&gxp_rst 2>.

> +
> +required:
> +  - compatible
> +  - reg
> +  - '#reset-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    reset-controller@c00000c0 {
> +        compatible = "hpe,gxp-reset";
> +        reg = <0xc00000c0 0x4>;

[Severity: Low]
Which hardware block does this register belong to? The binding describes
one 32-bit word as a standalone device (reg: maxItems: 1). Neither the
description nor the commit message names the block it sits in.

In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 of the AHB window sits
between small, tightly packed blocks:

    st: timer@80 { compatible = "hpe,gxp-timer"; reg = <0x80 0x16>; ... }
    uarta: serial@e0 { ... reg = <0xe0 0x8>; ... }

There is already an hpe,gxp-sysreg syscon in
Documentation/devicetree/bindings/mfd/syscon.yaml.
dwcmshc_hpe_gsc_init() in drivers/mmc/host/sdhci-of-dwcmshc.c reaches a
control register inside it by phandle plus offset.

No in-tree DTS instantiates hpe,gxp-sysreg, so its address range couldn't
be checked. If this word falls inside that area, two bindings would
describe the same register with different owners. A one-register node
also can't be extended later to cover neighbouring registers without a
new compatible or a change that breaks existing DTBs.

Should this be a child of the hpe,gxp-sysreg syscon, or take a syscon
phandle, rather than being its own node? If it really is a separate
block, could the description say so?

> +        #reset-cells = <1>;
> +    };

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-umac-v2-0-a046cb62323c%409elements.com
