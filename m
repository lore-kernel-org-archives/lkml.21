Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841459;
	b=UaOIs2h+yM3FUG08uElrtHuLiWObquw5a+px/nmPO71bAD3RUPzNOVW817zlHTkEHRtw
	 32EYRB+rx0/woqLY7yO8uZvCyi3Kd6CbUP7FVvpzCaFxNWcI0KelfINYdF3H007Mk8xYn
	 vMlRV7zhmV6QfRu0OXinbjagN9ITXdxj8/3QRCQ2DVZ29O11dFR22UQ1A6r6T6KH+vC9F
	 bVbQdFGp+n7WayIHFI91sJZq403U0fEY2p2+5w9M3oSHiATbr56eznB/WYlUt1Rg2CAQF
	 m3b5q9fL+txKpBIfGNDWWw27wxWdkID4hpa2XxACw/aE37V6EujRoePc61DVAWP88Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841459;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mAs/VtC5LBOIVhmXjc7/gNTX/Lkay8x49xvswhZiRvQ=;
	b=tvjo1z4uptL5B5vnvLgVI3WCO0OApczq3hJN4EuETfh3Fyy4bVUiS0K/LJqE+IH4fqaz
	 bsnW5hpZi2FKe8KzTJaxT/GGz3YpVS0u5Da3QYdvkuVPFD5EMy82KHsRapu6JcqMuA+PD
	 fFg0cxrM0BMEO9ixId0xrSvHD4GkCm9DuPHMCgOm1IhKXCUqk8TLpLP98Un5fzFNTuZzq
	 MMIZpgKNfII4gfvwTyieFriqmgPOlfK0AGchj0CglqCoeVIRXrhnkPF2QiaIEnazgM+QM
	 IFUYeO1DKIja2Yozkd6lroaCn9h4RGle74VKdol6/QTvXakK7P08hRFPH29m/LZuEFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LttXBI6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD7A606A325;
	Wed,  9 Dec 2026 18:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LttXBI6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6CF1F0092B;
	Wed,  9 Dec 2026 18:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841459;
	bh=mAs/VtC5LBOIVhmXjc7/gNTX/Lkay8x49xvswhZiRvQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LttXBI6Z2KRGpYv4KVDZmxdC+BcnyFHILJL8Yg1os9zZuRu8ra/mbv3a2RyOTB005
	 OTIBRNhnV1mpuouDK+aHyEyyhzrmTxyYH7yAD3CEq2GRde2VOlLeJVzALpqiYu/Z+u
	 /l7TfVbV9fr+uYThSHW8UwWawWn1OPZxJwX6yGcIbzq2DuS8qp6nUrWbbgr3sGVl9D
	 W5HVUnBB3lszxQFSkmUEmZM02CMbzyXmsbCkQbU+W9qxMTlK0I30wIO/6Z1j5htn/O
	 2AtiCT/s5CIW8gKTEVim8vXdcNx4SbCZrpOWYAtQzfNuutGXxGko6ivMI2N6QQ1HvN
	 sog+IF5wheTnw==
Subject:
 Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 florian.fainelli@broadcom.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, hjf3108@gmail.com, william.zhang@broadcom.com,
 anand.gore@broadcom.com, kursad.oney@broadcom.com, rafal@milecki.pl,
 linux@armlinux.org.uk, bcm-kernel-feedback-list@broadcom.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 18:37:37 +0000
Message-ID: <179684145756.3148.5774758489448178092@kernel.org>
In-Reply-To: <20261206193516.136771-2-wafgo01@gmail.com>
References: <20261206193516.136771-2-wafgo01@gmail.com>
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

- [Low] The binding says it covers the 'BCM47622 family' of SoCs and
  names BCM6755 as an example (description, lines 12-14).
- [Low] The binding defines no `clocks`/`clock-names`, `resets` or
  `power-domains`, and it sets `unevaluatedProperties: false` (line 53).
- [Low] The binding has a single SoC-specific compatible
  (`brcm,bcm47622-systemport`), yet `interrupts` and `interrupt-names`…
- [Low] dt-bindings: net: unrelated sibling mdio node in bcm47622 binding
  example

--

dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT

This patch adds a new YAML binding for the SYSTEMPORT Ethernet controller
in BCM47622 family SoCs. The block shares the UniMAC with brcm,systemport
but has a different DMA engine, so it gets its own compatible.

> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 0000000000000..ab489ec1a6eff
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,81 @@

[ ... ]

> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport

[Severity: Low]

The description says this binding covers BCM47622 family SoCs and gives
BCM6755 as an example. The schema only accepts the single const
compatible, though. How would a BCM6755 board put a SoC-specific
compatible in front of the fallback?

Documentation/devicetree/bindings/writing-bindings.rst says:

  DO use a SoC-specific compatible for all SoC devices, followed by a
  fallback if appropriate

The companion driver patch says it was tested on an ASUS RT-AX56U, which
is a BCM6755 board. That means the only tested hardware has to identify
itself as brcm,bcm47622-systemport.

If a later family member needs a quirk, existing DTs would have no SoC
compatible to match on. Adding one later would change the ABI.

Would a structure along these lines work instead?

  compatible:
    oneOf:
      - const: brcm,bcm47622-systemport
      - items:
          - enum:
              - brcm,bcm6755-systemport
          - const: brcm,bcm47622-systemport

[ ... ]

> +  interrupts:
> +    minItems: 2
> +    items:
> +      - description: INTRL2_0 interrupt controller output
> +      - description: INTRL2_1 interrupt controller output
> +      - description: INTRL2_2 interrupt controller output
> +      - description: INTRL2_3 interrupt controller output
> +      - description: INTRL2_4 interrupt controller output
> +      - description: Wake-on-LAN (MPD) interrupt
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: intrl2-0
> +      - const: intrl2-1
> +      - const: intrl2-2
> +      - const: intrl2-3
> +      - const: intrl2-4
> +      - const: wol

[Severity: Low]

There is only one SoC compatible here, so isn't the set of six interrupt
lines fixed by the silicon? With minItems: 2, a dtsi that lists only
intrl2-0 and intrl2-1 passes dt_binding_check. That dtsi would leave out
the wired INTRL2_2..4 and MPD lines.

The minimum of 2 seems to follow what bcmbca_sysport_probe() requests
today, rather than what the hardware provides:

    priv->irq_rx = platform_get_irq_byname(pdev, "intrl2-0");

The list is also ordered, so wol is only valid as the sixth entry. The
WoL interrupt can't be described unless all five INTRL2 lines are listed
too.

Should minItems be dropped so that all six interrupts are required?

> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false

[Severity: Low]

Does the SYSTEMPORT block have any clocks, resets or power domains? The
binding defines no clocks, clock-names, resets or power-domains. With
unevaluatedProperties: false, any node that describes them would fail
validation.

The commit message says this uses the same UniMAC as brcm,systemport.
brcm,systemport.yaml documents a main clock and a separate Wake-on-LAN
clock:

  clocks:
    items:
      - description: main clock
      - description: Wake-on-LAN clock

This binding has a wol (MPD) interrupt but no matching clock. The
companion driver also doesn't use any clock, reset or PM API. It relies
on the bootloader leaving the block clocked and powered.

This may well be fine. bcm47622.dtsi only has fixed clocks, and there are
no BCM47622 domains under drivers/pmdomain/bcm/.

If the block really has no controllable clocks, resets or power domains,
could the description say so? If it does have them, could they be added
to the binding?

[ ... ]

> @@ -0,0 +1,81 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    minItems: 2
> +    items:
> +      - description: INTRL2_0 interrupt controller output
> +      - description: INTRL2_1 interrupt controller output
> +      - description: INTRL2_2 interrupt controller output
> +      - description: INTRL2_3 interrupt controller output
> +      - description: INTRL2_4 interrupt controller output
> +      - description: Wake-on-LAN (MPD) interrupt
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: intrl2-0
> +      - const: intrl2-1
> +      - const: intrl2-2
> +      - const: intrl2-3
> +      - const: intrl2-4
> +      - const: wol
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible = "brcm,bcm47622-systemport";
> +        reg = <0x80400000 0x10000>;
> +        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 99 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 100 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 101 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "intrl2-0", "intrl2-1", "intrl2-2", "intrl2-3",
> +                          "intrl2-4", "wol";
> +        phy-handle = <&phy8>;
> +        phy-mode = "internal";
> +    };
> +
> +    mdio {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        phy8: ethernet-phy@8 {
> +            reg = <8>;
> +        };
> +    };

[Severity: Low]
The example adds a top-level mdio node with an ethernet-phy@8 child.
Its only purpose is to give phy-handle = <&phy8> a target. That node
is not part of the brcm,bcm47622-systemport binding, and this schema
does not define an mdio child either.

Documentation/devicetree/bindings/writing-schema.rst asks for examples
that implement only the binding being documented. It says examples
should not contain unrelated device nodes, such as the provider nodes a
consumer references. Phandles in binding examples do not have to
resolve, so dt_binding_check is happy with a dangling &phy8 on its own.

The extra node also makes the example somewhat misleading. A reader
could take the bare sibling mdio node, which has no compatible and no
reg, as something the SYSTEMPORT node depends on. They could also read
it as the MDIO bus layout on BCM47622, which this binding does not
describe.

Could the mdio node be dropped, keeping phy-handle = <&phy8> in the
ethernet@80400000 node by itself? Other Ethernet bindings such as
cirrus,ep9301-eth.yaml do it that way.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206193516.136771-1-wafgo01%40gmail.com
