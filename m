Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124247;
	b=sk0pwyl0eUGlw1FUmvAGyQVqvngKYGKL1LoNDX/ruPcvwbkylhIcx1EBHIM8qo/pDnEM
	 dKqpmQpO6LalNZDtNmmm/YSUNqHpyKYEHtH73xEDzoV6+vHxlpkUzw/ZjVtzs67osSXtX
	 MjawTgXL5odtIpm3IhmxAfUoUGSV5ntpKaVtn9ngDHpVJ31i2JT0Z5mcVmw3atMosgvpd
	 /S52TA/X7DELeF6qkNQSugBwywtJIcydmDAUW+yT+ApCzNOMza+3Hbl1cAEMDN9z2RgkD
	 icF0G50BGulJycphqyE9GnaYSOWyDhto9S/tkyxHtDeIVrqBv/OXAtQy99ReYqAqong==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124247;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rBj2/RQlkZgVykEc1KN3NqqAePWdF62TgPyOa2Yoe7s=;
	b=On6kBSSJPuznChM5QWapkNlVkA1WYoirwdDN2t1qbcObzmp5toB3fY4wTzCQJXcGwU00
	 F1KAEmdrnW6727/k2UcDd0T4WGbEmOzuOBNILDONUxE6F/CIxdyrCzRP6oJe8mF+9BM4U
	 wibuKEIFVosC1SOeu4zqAF8hlZxGPMVxJjP6tcCzP98/m+Uf+4LsgnI2qxixYck8UFK9m
	 tWzm2T0NtxPWj3lQjbjPXC9r7wsizuoaMxLf9bF8kmGgj75K0JkdPy1y8+DuIeVgvDTb/
	 ND1/dRV4AEAIwE1O7khGNmLii3/RAVRYBJE5UwxF91tHV0uumMoecLEi+kBViPGNsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhbgAyLn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BD8606A33E;
	Sun, 13 Dec 2026 01:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhbgAyLn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E333E1F00936;
	Sun, 13 Dec 2026 01:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124247;
	bh=rBj2/RQlkZgVykEc1KN3NqqAePWdF62TgPyOa2Yoe7s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QhbgAyLncE6KsD31VyKUs79bELp0K/QRJfT/aUQ8kZAJ9NjYdi5O2Xv2Sp6lCgkEY
	 1D/9u9cBI05WWkWhLbqf81eLxthSh85NP29GXvwyYzI8Wpfd/igkpmaJndg8NQ/oZO
	 BTPs1xpL2dnQEC/mF+TrJmG39rU4ceiJjTbNxKKK/g4CA76HCN7M4inoCjzPlPa/+w
	 7LHw8+5rmzZjWQmLPY3uSrwVuE1uHrno1fsQZVDaVyFbO2YFTKlcC7mQLrIKeV49X6
	 K6R/0rOSQHr3l8/KlY4QdPcn9bdv445//NrCg8L/7Q0Bd/jJkvxQPi/56ItT0pQ6T/
	 LamoKJQc+1QiQ==
Subject: Re: [PATCH net-next v18 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:45 +0000
Message-ID: <179712424542.3136.15866972597974054388@kernel.org>
In-Reply-To: <20261211224841.8862-4-arouhi@sitime.com>
References: <20261211224841.8862-4-arouhi@sitime.com>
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

- [Medium] The generic DPLL pin property `supported-frequencies-hz` now
  has two incompatible encodings in the tree.
- [Low] The `required` list in
  `Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml` (line…
- [Low] dt-bindings: dpll: dead 1[01] alternative in sit95316
  vddo*-supply regexes

--

dt-bindings: dpll: add SiTime SiT95316 clock generator

This adds a devicetree binding for the SiTime SiT95316/SiT95317 family
of I2C-controlled clock generators, described as a DPLL provider. It
also documents the XO as a clock or a clock-frequency property, and the
supplies named after the device's power pins.

> diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
> new file mode 100644
> index 0000000000000..6e6a3dc9f5205
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml

[ ... ]

> +  vdd-supply:
> +    description: Core supply of the PLLs, 1.8 V (the VDD pins).
> +
> +  vddin-supply:
> +    description:
> +      Supply of the input receivers and dividers, 3.3 V (VDDIN).

[ ... ]

> +  input-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          reg:
> +            maximum: 7
> +
> +          supported-frequencies-hz:
> +            maxItems: 1
> +            description:
> +              The rate wired to the input, in Hz, as a single entry.  An
> +              input runs at the rate the board feeds it and has no
> +              frequency to select, so that entry is what the pin reports
> +              as its frequency.  The rate is one 32-bit cell, as is each
> +              rate an output pin lists.
> +
> +  output-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          supported-frequencies-hz:
> +            items:
> +              minimum: 1
> +            description:
> +              The rates the output may be set to, in Hz, one 32-bit cell
> +              each.  No rate is 0 Hz, so a list in 64-bit cells, which
> +              puts a zero cell ahead of each rate, does not validate.

[Severity: Medium]
Does this give the generic DPLL pin property supported-frequencies-hz a
second encoding that conflicts with the one already in the tree?

The shared schema in dpll-pin.yaml has only a description for this
property and no $ref type, so it never sets the cell width:

Documentation/devicetree/bindings/dpll/dpll-pin.yaml:
  supported-frequencies-hz:
    description: List of supported frequencies for this pin, expressed in Hz.

The existing peer binding microchip,zl30731.yaml writes it in 64-bit cells
in all of its examples:

    supported-frequencies-hz = /bits/ 64 <1>;

and zl3073x_pin_props_get() in drivers/dpll/zl3073x/prop.c reads it as
u64:

    num_freqs = fwnode_property_count_u64(props->fwnode,
                                          "supported-frequencies-hz");

This binding requires one 32-bit cell per rate. Input pins get
maxItems: 1, and output pins get items: minimum: 1, which is there to
reject the 64-bit form. The driver later in this series follows the
binding: it reads the property with fwnode_property_count_u32() and
fwnode_property_read_u32_array() in drivers/dpll/sit9531x/prop.c, and
fails any zero cell as "malformed supported-frequencies-hz ... 0 Hz".

So a board DT that follows the zl30731 style, for example
/bits/ 64 <10000000> (cells <0 10000000>), fails dt_binding_check on a
SiT node, and at runtime the SiT driver rejects the pin.

The other direction breaks too. A 32-bit SiT-style value read with the
u64 helpers counts as 0 entries, and two 32-bit rates merge into one
wrong 64-bit value. That means a shared DPLL-core fwnode helper could not
serve both bindings.

The commit message does not mention this split. Would it be better to
give the property a single type in dpll-pin.yaml and have the device
bindings follow it?

[ ... ]

> +required:
> +  - compatible
> +  - reg

[Severity: Low]
Should vdd-supply and vddin-supply be in this required list?

The binding describes them as the core supply of the PLLs and the supply
of the input receivers, and the part cannot run without these rails. As
written, a board node that leaves them out passes dt_binding_check.

sit9531x_supplies_enable() in drivers/dpll/sit9531x/core.c, added later in
this series, calls devm_regulator_bulk_get_enable() on "vdd" and "vddin".
Its comment says these supplies "take a dummy regulator when the board
does not describe them".

Take a board whose VDD or VDDIN rail is controlled by a regulator driver
but is missing from the DT. The driver gets a dummy regulator and never
enables the real rail. The start-up wait then runs from an enable that
never powered the chip, and the first I2C access goes to an unpowered or
still-ramping part.

If the supplies were required, boards with always-on rails could still
describe them as fixed regulators.

[ ... ]

> @@ -0,0 +1,229 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/dpll/sitime,sit95316.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SiTime SiT95316/SiT95317 DPLL Clock Generator
> +
> +maintainers:
> +  - Ali Rouhi <arouhi@sitime.com>
> +
> +description: |
> +  SiTime SiT95316 and SiT95317 are I2C-controlled programmable clock
> +  generators with integrated DPLL for synchronization applications.  Both
> +  variants contain four PLLs with automatic/manual reference selection,
> +  DCO frequency adjustment, and phase offset measurement via an on-chip
> +  TDC (Time-to-Digital Converter).
> +
> +  Both parts have 4 differential input pairs whose lanes can also be
> +  driven independently as single-ended references, so 8 inputs are
> +  individually selectable.  SiT95317 drives 8 outputs, SiT95316
> +  drives 12.
> +
> +  Pin numbering.  An input pin's reg is its lane: 2k is INkP and 2k + 1
> +  is INkN, 0 to 7.  A pair the loaded configuration runs differential is
> +  one input, described at 2k.  An output pin's reg is its physical output
> +  OUTn, 0 to 11; the SiT95317 bonds out the die's outputs 0, 3, 4, 5, 7, 8,
> +  9 and 11, which its datasheet names OUT0 to OUT7 in that order.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - sitime,sit95316
> +      - sitime,sit95317
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-names:
> +    items:
> +      - const: xtal
> +
> +  clock-frequency:
> +    description:
> +      XO rate in Hz feeding XIN/XO_CLK, for firmware that describes the
> +      oscillator as a property rather than as a clock provider, such as
> +      ACPI.  Use either this or "clocks", not both.
> +
> +  reset-gpios:
> +    maxItems: 1
> +    description:
> +      GPIO connected to the chip's active-low reset pin (RESETB).
> +
> +  interrupts:
> +    maxItems: 1
> +    description:
> +      Interrupt from the chip's active-low INTRB output.  Asserted when
> +      the device detects a status change such as lock acquisition or loss.
> +
> +  dpll-types:
> +    maxItems: 4
> +
> +  vdd-supply:
> +    description: Core supply of the PLLs, 1.8 V (the VDD pins).
> +
> +  vddin-supply:
> +    description:
> +      Supply of the input receivers and dividers, 3.3 V (VDDIN).
> +
> +  vdds-supply:
> +    description:
> +      Supply of the two GPIO pins that have their own rail (VDDS).  The
> +      SiT95316 has no such pin.
> +
> +  input-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          reg:
> +            maximum: 7
> +
> +          supported-frequencies-hz:
> +            maxItems: 1
> +            description:
> +              The rate wired to the input, in Hz, as a single entry.  An
> +              input runs at the rate the board feeds it and has no
> +              frequency to select, so that entry is what the pin reports
> +              as its frequency.  The rate is one 32-bit cell, as is each
> +              rate an output pin lists.
> +
> +  output-pins:
> +    type: object
> +    patternProperties:
> +      "^pin@[0-9a-f]+$":
> +        type: object
> +        properties:
> +          supported-frequencies-hz:
> +            items:
> +              minimum: 1
> +            description:
> +              The rates the output may be set to, in Hz, one 32-bit cell
> +              each.  No rate is 0 Hz, so a list in 64-bit cells, which
> +              puts a zero cell ahead of each rate, does not validate.
> +
> +patternProperties:
> +  "^vddo([0-9]|1[01]|0_1|10_11)-supply$":
> +    description: |
> +      Supply of an output driver, named after its VDDO pin.  The SiT95317
> +      has one per output, VDDO0 to VDDO7, numbered as that part's
> +      datasheet numbers its outputs; in the pin numbering of this binding
> +      those are outputs 0, 3, 4, 5, 7, 8, 9 and 11, in that order.  The
> +      SiT95316 has VDDO0_1, VDDO2 to VDDO9 and VDDO10_11, the two shared
> +      pins each powering the pair of outputs they are named after.
> +
> +required:
> +  - compatible
> +  - reg
> +
> +dependencies:
> +  clocks: [ clock-names ]
> +
> +oneOf:
> +  - required:
> +      - clocks
> +  - required:
> +      - clock-frequency
> +
> +allOf:
> +  - $ref: /schemas/dpll/dpll-device.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: sitime,sit95317
> +    then:
> +      properties:
> +        output-pins:
> +          patternProperties:
> +            "^pin@[0-9a-f]+$":
> +              properties:
> +                reg:
> +                  enum: [0, 3, 4, 5, 7, 8, 9, 11]
> +      patternProperties:
> +        "^vddo(8|9|1[01]|0_1|10_11)-supply$": false
> +    else:
> +      properties:
> +        vdds-supply: false
> +        output-pins:
> +          patternProperties:
> +            "^pin@[0-9a-f]+$":
> +              properties:
> +                reg:
> +                  maximum: 11
> +      patternProperties:
> +        "^vddo(1[01]|[01])-supply$": false
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        dpll@68 {
> +            compatible = "sitime,sit95316";
> +            reg = <0x68>;
> +            clocks = <&xo2>;
> +            clock-names = "xtal";
> +            reset-gpios = <&gpio 78 GPIO_ACTIVE_LOW>;
> +            interrupts = <12 IRQ_TYPE_LEVEL_LOW>;
> +            vdd-supply = <&reg_1v8>;
> +            vddin-supply = <&reg_3v3>;
> +            vddo0_1-supply = <&reg_3v3>;
> +            vddo10_11-supply = <&reg_1v8>;
> +            dpll-types = "eec", "eec", "eec", "eec";
> +
> +            input-pins {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                /* IN0P and IN0N: pair 0 runs single-ended */
> +                pin@0 {
> +                    reg = <0>;
> +                    label = "clkin0";
> +                    connection-type = "ext";
> +                    supported-frequencies-hz = <10000000>;
> +                };
> +
> +                pin@1 {
> +                    reg = <1>;
> +                    label = "clkin1";
> +                    connection-type = "synce";
> +                    supported-frequencies-hz = <156250000>;
> +                };
> +            };
> +
> +            output-pins {
> +                #address-cells = <1>;
> +                #size-cells = <0>;
> +
> +                pin@0 {
> +                    reg = <0>;
> +                    label = "clkout0";
> +                    supported-frequencies-hz = <156250000>;
> +                };
> +
> +                pin@1 {
> +                    reg = <1>;
> +                    label = "clkout1";
> +                    supported-frequencies-hz = <25000000>;
> +                };
> +
> +                pin@a {
> +                    reg = <10>;
> +                    label = "clkout10";
> +                    supported-frequencies-hz = <10000000>;
> +                };
> +            };
> +        };
> +    };
> +...

[Severity: Low]
Can the 1[01] alternative in this pattern ever match a property that
validates?

Neither part has a VDDO10 or a VDDO11 pin. The SiT95317 has VDDO0 to
VDDO7. The SiT95316 has VDDO0_1, VDDO2 to VDDO9 and VDDO10_11. The
supply tables added to drivers/dpll/sit9531x/core.c later in this
series list the same names.

The top-level pattern still accepts vddo10-supply and vddo11-supply.
Both branches of the allOf if/else then reject them again:

  - the sitime,sit95317 branch through
    ^vddo(8|9|1[01]|0_1|10_11)-supply$
  - the else branch through ^vddo(1[01]|[01])-supply$

compatible only allows these two parts, so 1[01] is dead in all three
regexes. Dropping it gives the same validation result:

  ^vddo([0-9]|0_1|10_11)-supply$
  ^vddo(8|9|0_1|10_11)-supply$: false
  ^vddo[01]-supply$: false

This changes nothing for dt_binding_check or the driver. Still, someone
reading only the top-level pattern would assume vddo10-supply and
vddo11-supply are valid names for some variant.

Is this meant to leave room for a planned part with separate
VDDO10/VDDO11 pins? If not, could the alternative be removed from all
three patterns?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
