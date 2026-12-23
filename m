Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999059;
	b=SSc4Kf4T3U5jOa+PbwXY/+rWgMBzJUVa63RqIR/RvIKf6PVBXBqg1/RES+AykJUhuGkL
	 UYLgDiLo1Ra003I5GH6AYZmb5SKnn+kFpXoZNDv7rr0NXDgTfyTodP6redEHH55bQjzUv
	 pu8bP8NwkYs9PmQZpPMJhcnJ0N5dlnhHNe7pXslk8LHB+xmz6BVk15Upn1prE/JjGbwVf
	 k9jQsTzBa66kEvWJ8vBxaH8OvCUAlBwoJHWm2kPZc0njSdkp+vgpKTICwemiMIvixM6dt
	 maGCVveyhzH4AakFei/9taU3ZW7HD9O7vU5Sz4nBa+KMwmmm9WKxFBPl8KtQA7S/Luw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999059;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=amdY79sNatQn8FWbO/r2e/1MbhMCUEaaipBZK7VEaas=;
	b=1HRaHVCD1gMNt+b4623PIfeE5FRHpROYdOqeokDZKoCqdaLG+jgjieoxtf8OOzaOzkyN
	 1kOZBA9mjCKdeKCD4W8LAfr+Homx3FwRaPA1U/bFnpMwQlJ/CnoTHqD/yCf1qEDe86z/P
	 OhaWWFBcwNWaR8hnQBza98Y9cIUngKha56xDRJVUoAYTdrUV80aAE4pPwPXAGFgC5Gyxw
	 2j766Esef7GWy1PIKk15nEXs0IcNP8Ze6uebNzvbpVLppRevui52vkZq300I5n+vSueon
	 oJ3ZJpBfOBaBUz3xgIV2/IxLw1RRoaVCJbZf7rdaEVgYL7OC54xPu2YIBVnX9Nx2ZIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgJL2SRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC43606A336;
	Wed, 23 Dec 2026 04:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgJL2SRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904751F000D9;
	Wed, 23 Dec 2026 04:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999058;
	bh=amdY79sNatQn8FWbO/r2e/1MbhMCUEaaipBZK7VEaas=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DgJL2SRT/XORzLtqS/462+aB/I1HIneMkCmtVTlw0smQPhWUiXCtyl42gVJo3eeVg
	 yoCiURZotBLdaLOoLRtqV0vjGNggOi9IU0vjFJS4DznRbeoUivmJYnUvpQJ9XDQ3VD
	 trUrJKSGxEULGvFmTxUcHsRXupwzabKQnZNcIAs5KZkU4tmiIIR+DkSBmMOgHrIYCo
	 s1dcF+fwAsBADPaJDDd2gNqCq76HnrFOUxSkY63EVr1SyrnaOZcGbBrI/z6j2edmmY
	 AbuFJfI9yvrqjyLkBfmE++p/d6kSzDshwK0AIsmyNCXWUQLVkY40vm8jMXqwJQ1D+7
	 rU2cuTb4MyAZw==
Subject: Re: [PATCH net-next v19 03/13] dt-bindings: dpll: add SiTime SiT95316
 clock generator
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:10:57 +0000
Message-ID: <179799905716.179043.747916899090159942@kernel.org>
In-Reply-To: <20261218225925.63198-4-arouhi@sitime.com>
References: <20261218225925.63198-4-arouhi@sitime.com>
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

- [Medium] dt-bindings: dpll: 32-bit supported-frequencies-hz forks
  shared dpll-pin ABI
- [Low] dt-bindings: dpll: missing minimum: 1 on input-pins supported-
  frequencies-hz

--

> diff --git a/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml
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

[Severity: Medium]
supported-frequencies-hz is the generic property from dpll-pin.yaml,
which gives it no type. The one existing user, microchip,zl30731,
encodes it as /bits/ 64 cells. zl3073x_pin_props_get() reads it with
fwnode_property_count_u64() and fwnode_property_read_u64_array(),
and struct dpll_pin_frequency in include/linux/dpll.h is u64 too.

This binding pins the same property to 32-bit cells and, through
maxItems: 1 on input pins and minimum: 1 on output pins, rejects the
64-bit encoding on purpose. The sit9531x driver later in the series
reads it with fwnode_property_read_u32_array(). Once this is merged
there are two incompatible DTB encodings of one shared dpll-pin
property, and neither can change afterwards without breaking DTBs
already in the field. It also rules out a common helper in the DPLL
core that parses supported-frequencies-hz the same way for every
device.

The commit message notes the split and leaves it to a later
dpll-pin.yaml change, but that change would then have to break one
of the two users. The zl30731 encoding is already ABI. Would it not
be simpler to give the property a uint64-array type in dpll-pin.yaml
now, and have this binding and the sit9531x driver use 64-bit cells
as well? Or is there a reason the 32-bit encoding has to stay for
this part?

> +              puts a zero cell ahead of each rate, does not validate.
> +
> +patternProperties:
> +  "^vddo([0-9]|0_1|10_11)-supply$":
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
> +        "^vddo(8|9|0_1|10_11)-supply$": false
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
> +        "^vddo[01]-supply$": false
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
The output pins carry items: minimum: 1, and their description says
no rate is 0 Hz, but the input pin schema only has maxItems: 1. A
node with supported-frequencies-hz = <0> on an input pin therefore
passes dt_binding_check. sit9531x_pin_props_get() later in the
series rejects any zero entry with -EINVAL, so that probe fails.

Could the input pin entry get the same items: minimum: 1, so the
binding and the driver agree on what a valid rate is?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
