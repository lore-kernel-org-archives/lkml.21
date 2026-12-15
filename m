Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365544;
	b=hz/617eM7eWKH+e6U2HaGTOOTzC4BzJj9aezaezUFg558VBJII1rLexBB8IPk5u6fm81
	 cOPa34YTcMq9ndBpyC6Vm8McsZePbu9KNazDIvLBIEmdn/sYZcFCdlGa1d5twAMrYfGnA
	 l+b/uTrTBNrU2Vg4PCyp/u8eEWmgBKNdiAjPkzZp/OWEU2UMrmifK4PyephzvzWDvC2WY
	 LcIKkmaQTtwSdhIFtHFtkW1T2Yiy4ssVOgKqgcVJBBg9W2Ok9PRL01JLh7r4xdVIx/9rT
	 jijm8d67HQYaa8FrpSeeZhXT3wzSNV+IrfkdHjClm8Wha2gwLXU9lrib7CqecDmUxGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365544;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DouxOyfi9KplttUieGWy7LMNoZX9i/Y6s/MvN8xlrgA=;
	b=SOiNrRdYCZTny1FWHbvwP5UKUTxg2wr2kDZ0n70swD3V/+HyJ/jFgTUG5RnOS9jM/XIv
	 Kk78bxCTrvK/6ip0SinVF8qKWoxFerJN1+tMNuvHo++sQnICv8pz8EpRfrvbPNmQpWWzP
	 lLxRSvJLmHBLAgxS6Zxq65CCbm7o8EndQDQONLRjRMaa4ckGfQwNzgd2kYTOINyapnLmE
	 OC07Sgl9AAW34Fj1L7dGclEodVdI4LxuMaViuZO7Xx9vNp4IQj2Ci32NzBJhEO4h8s7XD
	 iT+K7uxAy3mZB3AvOsbtPyxbXKy4ZBdUBy1ZTF1BXuKbQw8cAU9CGWHMv2pSMhwWdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbBq2JFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA62B606A31D;
	Tue, 15 Dec 2026 20:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbBq2JFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4831F00936;
	Tue, 15 Dec 2026 20:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365543;
	bh=DouxOyfi9KplttUieGWy7LMNoZX9i/Y6s/MvN8xlrgA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EbBq2JFR2299PeaMfqWNG94synHxnNhg263s4zHdIoVKiwRBzZdzOkjFkMvFiMpJe
	 IOSZFHZ99zaHB96vE0AyEnlvpp2Z/Jnc9z6gSp/pw5RuZY3+08k5TRGdda0RL7Zl+I
	 RK638as+c/l/Z18kW9KmiNILApjRT6yLl/2jqB0PJ/VxgaQUpe11zFrsBkdCT9DX2y
	 tgnysq7rx3FjYD7sS4ne2yv3tjGOYrxtfaqGXpGv51yAw7XQJYS4diIzZH8dTLLMSO
	 mJzsmWEuQv0QpCyfJYKq05fDGFullhHLUAxtP+U2aD69mEoCa0sFbYZ6fddG5xwWET
	 ZOG6ZnF+mxn5g==
Date: Tue, 15 Dec 2026 14:12:22 -0600
From: Rob Herring <robh@kernel.org>
To: Jens Emil Schulz =?iso-8859-1?Q?=D8stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Colin Foster <colin.foster@in-advantage.com>,
	Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/5] dt-bindings: mfd: Add the Microchip LAN9645x
 switch family
Message-ID: <20261215201222.GA2569258-robh@kernel.org>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-3-d0b811aebfbf@microchip.com>

On Fri, Dec 04, 2026 at 01:02:38PM +0100, Jens Emil Schulz Østergaard wrote:
> The LAN9645x switch is controlled externally over SPI the same way as
> the VSC7512 described by mscc,ocelot.yaml, but the two families share
> no child devices. Add a schema of its own for the LAN9645x.
> 
> The microchip,lan96455s compatible, the smallest SKU of the family, is
> the fallback of the compatibles of the other SKUs, as in the switch
> binding. The children are the microchip,lan96455f-pinctrl pin
> controller, microchip,lan966x-miim MDIO buses and the switch.
> 
> Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> ---
> The $ref in this binding is to net/dsa/microchip,lan96455s-switch.yaml,
> and the MAINTAINERS entry extended here is MICROCHIP LAN9645X ETHERNET
> SWITCH DRIVER, both added by the LAN9645x DSA series in net-next and
> expected in v7.5-rc1.
> ---
>  .../bindings/mfd/microchip,lan96455s.yaml          | 132 +++++++++++++++++++++
>  MAINTAINERS                                        |   1 +
>  2 files changed, 133 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
> new file mode 100644
> index 000000000000..82f7c6290004
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/microchip,lan96455s.yaml
> @@ -0,0 +1,132 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/microchip,lan96455s.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Microchip LAN9645x Externally-Controlled Ethernet Switch
> +
> +maintainers:
> +  - Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
> +
> +description: |

Don't need '|' here.

> +  The LAN9645x is a family of ethernet switch chips without an internal CPU.
> +  The chips are controlled externally over SPI. Besides the switch, they
> +  contain a pin controller and MDIO controllers.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: microchip,lan96455s
> +      - items:
> +          - enum:
> +              - microchip,lan96455f
> +              - microchip,lan96457f
> +              - microchip,lan96459f
> +              - microchip,lan96457s
> +              - microchip,lan96459s
> +          - const: microchip,lan96455s
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^pinctrl@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/pinctrl/mscc,ocelot-pinctrl.yaml

Drop this and add 'additionalProperties: true' here.

Otherwise, the schema ends up being applied twice.

> +    properties:
> +      compatible:
> +        contains:
> +          const: microchip,lan96455f-pinctrl

required:
  - compatible



> +
> +  "^mdio@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/mscc,miim.yaml
> +    properties:
> +      compatible:
> +        const: microchip,lan966x-miim

Same changes in here.

> +
> +  "^ethernet-switch@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/net/dsa/microchip,lan96455s-switch.yaml
> +    unevaluatedProperties: false

Use the same pattern here too.
