Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254440;
	b=PCKnaYPfqOBSYz7KrYHfst1DpgHNPRLgB4S5TSEzKzWnmSxlJXFrbSts5tY3WFPw1wvJ
	 wdkNbQy0dstKUhvj4zxpG0glHgJMq8CWvS60RX8JdZEhASCVsyVzTYTd1ZXoD+ldAcXVJ
	 hHrgcsBFLFpVk9m0zE9k+6UqGwnfRIdUC+u+9eS2ge0OXPFhA6PaEnp7Ymt7fPJdkULb9
	 lqY1k+UJyRBe4oVXJU/ow6J7cw4iNkXwhRvFZaFToS69M9FlHSV4TpncVh/w7YcfGI/eM
	 aAYNoRYuIVvuEdrX1mfHsaSM96Zk5cn98zFygVZGVNJe8+6wupZZODFOcuzzbPnyqNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254440;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e2zVILQuVfHIwWhLxhwJyzRzbTZrHWQTzNNvKz3m+Fc=;
	b=xxYLgxiZDG9HPysz3slPor9Ijzi6tvKmpHo4Jjn4+dASGOTTgrZ9rgjIvEQsjQnDzz7G
	 1dhpZEuIpxYCxpckyVcyAeoNtH8mycYDMvPP3BbFY8nnMt4FLRe/+xPY7do7fub88Q8Qa
	 N3sJTClU0T8HmnRw/o108uAAKRmPdKE9HVl4MtNT2JV+nMBhv92CM8bb2dT6UVnbWRxUK
	 SJpUW7QPpM2qiPUdatkVjzW6g/23a0ItdNfakcxduVAUnZy2FzOgslp18p5mR5b6RKUAo
	 ZX8W2kYVWO8ZVNAVh4HcrZ54+r0JxMVpNZ4jmNewxdRbgFNXzXzU/Ts8YIalNJfdeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YqHZ/1kQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C43606A31D;
	Mon, 14 Dec 2026 13:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqHZ/1kQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5AC1F01563;
	Mon, 14 Dec 2026 13:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254440;
	bh=e2zVILQuVfHIwWhLxhwJyzRzbTZrHWQTzNNvKz3m+Fc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YqHZ/1kQTJ75s+MS4yi2iAo441HE86MiLl0/UgZm/LUMOYFDSlj26bOOe2lCzfqgc
	 bSiLEnjZ27FoOPc9jhx6IgXjJWgTfTCGS9oI6TCHVCHw/UsftlvxkOTwAfhgPqeXbu
	 M+n8GP5rZQwtLtVnWbbMju3uRb7ZqsKrG+m/B76JsN9LuaElmBxr/TJOID3MO/TRXJ
	 D9vt1QmfnjjaqXWG1bkAjBPjaZ8pT5zhnfk094PAuB69HMWWQRCNlFyVt4sQ24Hq5y
	 PkaJcMhBWgtBkfUSNQ1D+0F5HljIz2CDjvmaOxlBaqlIPDgL/FlceiVFQE2Diu+9uj
	 5vuQfstWTsN1g==
Subject: Re: [PATCH net-next v13 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
From: netdev-bot+sashiko@kernel.org
To: filipp.dunsky@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 13:20:38 +0000
Message-ID: <179725443864.3136.16029236760199551252@kernel.org>
In-Reply-To: <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
References: <20261210-b4-cs7542-ethernet-v13-1-025bff965171@gmail.com>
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

- [Low] The example in
  Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml…
- [Low] The binding defines no clocks, clock-names or power-domains for
  the network engine (NI, FE, QM, TM, SCH, DMA, XRAM) or its three RGMII…
- [Low] The binding lists exactly three interrupts (lines 44-48), all
  per-GMAC CPU RX-queue interrupts named eth0-eth2.
- [Low] dt-bindings: net: missing blank line before fixed-link child node
  in example
- [Low] dt-bindings: net: cortina,global-syscon ordered before standard
  properties

--

dt-bindings: net: Add Cortina CS7542 network engine

This adds a YAML binding for the Cortina CS7542 network engine. It
describes seven register windows, three per-GMAC RX interrupts, seven
resets, a global syscon phandle, a reserved queue-manager memory region
and up to three ethernet-port child nodes.

Link: https://patch.msgid.link/179689732708.3148.2299114981460369238@kernel.org
Link: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..0626e7266cb7b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> @@ -0,0 +1,157 @@

[ ... ]

> +  interrupts:
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt
> +      - description: GMAC1 CPU receive queue interrupt
> +      - description: GMAC2 CPU receive queue interrupt

[Severity: Low]
Does the engine have other interrupt outputs that belong here?

The driver in this series, drivers/net/ethernet/cortina/cs752x_ne.c,
defines its own DMA-LSO interrupt status and enable registers:

    #define DMA_LSO_INTERRUPT_0             0x1d0
    #define DMA_LSO_INTENABLE_0             0x1d4
    #define DMA_LSO_TXQ_INTERRUPT(q)        (0x228 + (q) * 8)
    #define DMA_LSO_TXQ_INTENABLE(q)        (0x22c + (q) * 8)

The driver masks these during DMA init. cs_ne_ni_init() also clears an
engine-level interrupt enable in the global syscon:

    ret = regmap_write(ne->global, GLOBAL_NETWORK_ENGINE_INTENABLE_0, 0);

TX completions are instead reaped from a 200 us hrtimer
(cs_ne_tx_timer).

Documentation/devicetree/bindings/writing-bindings.rst says "if a device
has an interrupt, then include the interrupts property even if the driver
is only polled mode."

If the DMA-LSO/TXQ or engine-level sources have their own GIC lines,
could they be listed here, for example as optional items? If they are
ORed into the three RX lines, could the description say so?

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - cortina,global-syscon
> +  - resets
> +  - reset-names
> +  - memory-region
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false

[Severity: Low]
Does this engine really have no clock inputs and no power domain?

The binding defines no clocks, clock-names or power-domains. Because of
additionalProperties: false, a DTS can't describe them either. That would
be unusual for a block with seven register windows, a packet DMA and
three RGMII MACs.

writing-bindings.rst asks for bindings to be complete even if a driver
doesn't support some features. The driver in this series doesn't use clk
or pm_runtime at all. It assumes firmware has left the engine clocked
before it releases the resets and accesses the NI/DMA/QM registers.

If the hardware does have gateable clocks, adding a required clocks
property later would break existing DTBs. If there are none, could the
binding description or the commit message say so?

> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>

[ ... ]

> +        cortina,global-syscon = <&global>;
> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;

[Severity: Low]
Can dt_binding_check build this example?

include/dt-bindings/reset/cortina,cs7542-reset.h is not in the tree at
this commit, and it is still missing at the end of this series. The only
Cortina header in include/dt-bindings/reset/ is cortina,gemini-reset.h.
The CS7542_RESET_* macros used above are not defined anywhere else
either.

The commit message names the dependency:

  The reset IDs in the example are defined by the Cortina
  CS7542 global-controls series v7.

If this patch is applied without that series, cpp fails on the example.
For example, net-next could take this series before the reset/SoC tree
merges the header.

The cortina,global-syscon phandle and the resets also point at a &global
provider that has no schema in the tree. That means #reset-cells and the
provider's compatible can't be checked.

Could the header be carried in this series, or could the merge order be
stated explicitly?

[ ... ]

> @@ -0,0 +1,157 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/cortina,cs7542-ethernet.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Cortina Systems CS7542 network engine
> +
> +maintainers:
> +  - Fil Dunsky <filipp.dunsky@gmail.com>
> +
> +description: |
> +  The CS7542 network engine contains three GMACs, the network interface (NI),
> +  forwarding engine (FE), queue manager (QM), traffic manager (TM), scheduler,
> +  CPU XRAM interface and packet DMA. The DMA-LSO and DMA-SSP functions
> +  share a register block and reset line.
> +  The three GMAC station addresses share their first five bytes in NI
> +  registers; only the last byte is independent for each port.
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-ethernet
> +
> +  reg:
> +    items:
> +      - description: NI registers
> +      - description: Complete DMA-LSO and DMA-SSP registers
> +      - description: FE registers and indirect table interfaces
> +      - description: QM registers
> +      - description: TM registers
> +      - description: Scheduler registers
> +      - description: CPU XRAM
> +
> +  reg-names:
> +    items:
> +      - const: ni
> +      - const: dma
> +      - const: fe
> +      - const: qm
> +      - const: tm
> +      - const: sch
> +      - const: xram
> +
> +  interrupts:
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt
> +      - description: GMAC1 CPU receive queue interrupt
> +      - description: GMAC2 CPU receive queue interrupt
> +
> +  interrupt-names:
> +    items:
> +      - const: eth0
> +      - const: eth1
> +      - const: eth2
> +
> +  cortina,global-syscon:

[Severity: Low]
Could cortina,global-syscon move after the standard properties?

dts-coding-style.rst orders node properties as compatible, reg,
ranges, then standard properties without a vendor prefix, then
vendor-specific properties, then status. writing-schema.rst asks for
the properties map and the required list of a schema to follow the
same order.

Here the vendor property sits ahead of resets, reset-names,
memory-region, #address-cells and #size-cells in the properties map,
in the required list and in the example node. In the example,
_property_bucket() puts cortina,global-syscon in the vendor-specific
bucket and resets in the standard bucket. As a result,
check_property_order() in scripts/dtc/dt-check-style reports resets
as out of canonical order in strict mode. submitting-patches.rst
expects the example in a new binding to pass that check without
warnings.

Moving cortina,global-syscon after #size-cells in all three places
should resolve it. There is no runtime impact; this is only about the
schema and example layout.

> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Global control syscon for network drive strength and status.
> +
> +  resets:
> +    items:
> +      - description: Network interface reset.
> +      - description: Forwarding engine reset.
> +      - description: Traffic manager reset.
> +      - description: Scheduler reset.
> +      - description: Queue manager reset.
> +      - description: Shared DMA-LSO/SSP reset, exclusively owned by this consumer.
> +      - description: Network interface XRAM reset.
> +
> +  reset-names:
> +    items:
> +      - const: ni
> +      - const: fe
> +      - const: tm
> +      - const: sch
> +      - const: qm
> +      - const: dma
> +      - const: xram
> +
> +  memory-region:
> +    maxItems: 1
> +    description: Reserved no-map DDR region used by the packet queue manager.
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0
> +
> +patternProperties:
> +  "^ethernet-port@[0-2]$":
> +    type: object
> +    $ref: ethernet-controller.yaml#
> +    unevaluatedProperties: false
> +    properties:
> +      reg:
> +        maxItems: 1
> +      phy-mode:
> +        enum: [rgmii, rgmii-id, rgmii-rxid, rgmii-txid]
> +    required:
> +      - reg
> +      - phy-mode
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - cortina,global-syscon
> +  - resets
> +  - reset-names
> +  - memory-region
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cortina,cs7542-reset.h>
> +
> +    ethernet@f0010000 {
> +        compatible = "cortina,cs7542-ethernet";
> +        reg = <0xf0010000 0x500>, <0xf0090000 0x800>,
> +              <0xf0020000 0x4000>, <0xf0030000 0x400>,
> +              <0xf0040000 0x800>, <0xf0060000 0x100>,
> +              <0xf0400000 0x100000>;
> +        reg-names = "ni", "dma", "fe", "qm", "tm", "sch", "xram";
> +        interrupts = <GIC_SPI 37 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 38 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 39 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "eth0", "eth1", "eth2";
> +        cortina,global-syscon = <&global>;
> +        resets = <&global CS7542_RESET_NI>,
> +                 <&global CS7542_RESET_FE>,
> +                 <&global CS7542_RESET_TM>,
> +                 <&global CS7542_RESET_SCH>,
> +                 <&global CS7542_RESET_QM>,
> +                 <&global CS7542_RESET_DMA>,
> +                 <&global CS7542_RESET_NI_XRAM>;
> +        reset-names = "ni", "fe", "tm", "sch", "qm", "dma", "xram";
> +        memory-region = <&qm_reserved>;
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        ethernet-port@1 {
> +            reg = <1>;
> +            /* Fixed MAC-to-switch link; peer inserts RX/TX clock delays. */
> +            phy-mode = "rgmii-id";
> +            fixed-link {
> +                speed = <1000>;
> +                full-duplex;
> +            };
> +        };
> +    };
>

[Severity: Low]
Should there be a blank line between phy-mode and the fixed-link
subnode here?

Documentation/devicetree/bindings/dts-coding-style.rst asks for each
child node to be preceded by a blank line, and
Documentation/devicetree/bindings/submitting-patches.rst says the
example DTS in a new binding should pass scripts/dtc/dt-check-style
in strict mode without warnings.

check_required_blank_lines() in that script flags any child node
opening line that directly follows a property. The fixed-link node
under ethernet-port@1 comes straight after phy-mode = "rgmii-id";
so the strict check warns on every run.

This has no runtime effect, but could the example be made clean
before the binding lands?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210-b4-cs7542-ethernet-v13-0-025bff965171%40gmail.com
