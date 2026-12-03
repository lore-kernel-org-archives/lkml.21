Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322456;
	b=dI9MBBbDTudXUsi9RadaQTW1UPqneY2RW47ddEduAtE9mhklZwnJswhciNYx1l4Q+2LE
	 l8jO20DgrAUHQlnkWKZRsx+EzSOzxdkMjWArO557TS+SQnNIEXgulAWWjjbRy+A82YTaJ
	 Qya2nGgRpLUs2nR6BpLIH0VltyxGbhI1meCEaFMbL+578f3IAaKJ+sapwF5n8VEhw8+6h
	 0qNM6w7oANFze5U0qF9WES3b3GVZbdNwkq2nsCjHzcE/yvuGJ1v5Mkx6VVokYnkd/ywAr
	 IosGHyBeibgHpTNBn4WMaICP5KzXcSyi6zggrIpAOACjKMzYnE3bO4ExESGVo764s0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CdCeIuJUOcd7pLb9JIuTqVse9UfdlU2j4CS0Vwi6bHw=;
	b=r/EDUIBAlJduU7U9Tr4KV5/xzUykqHtb2f1LKylEDt7nzzt43oaneE7j2o+MXdr7juof
	 jpPQ7XgheD+hKS0mxcHjJMNUMzvY/oxB6u6nHqKacXSTo3EFO5e4cckkGWYRGix3m1hVJ
	 N6/L7Iq6ODrDkxrxBlqegVXg9iTDNRZ/hOmrZQawEBEfnwMeZrBtJoLMoAdLEgesZEczR
	 IKVSfMzjLTTMm0n1mif/bIRMcBUYFGauSNVUbiDCIQcDl0FgnHDvv9n1qhFO4dLPr+Vpz
	 VHl3aSKBu8h7Oy8iNYS+ZKuY1G5b7BuDw4Zlv+Vx+B65XorxUrvBlkoZwuuI8WhGS0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDazHo0e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60946606A322;
	Thu,  3 Dec 2026 18:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDazHo0e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6BF41F000C1;
	Thu,  3 Dec 2026 18:27:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322456;
	bh=CdCeIuJUOcd7pLb9JIuTqVse9UfdlU2j4CS0Vwi6bHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GDazHo0eH47Rz0z07T/BJnMlusXDjOz3PKoUvNd2eXJ1gOv9znkJrxllhs++V+GMw
	 ssgBVzBau+NxavVgszwJJaTitFcJgstqarD/qncWziCMlFqf+TdJGXPhqWbmaFMi+j
	 TeDn+yoIicV96L1jtJv6PJrrnhqbhMj7/1UbBFGUp8SxOm6NWEH2xnmgqWKGTB+BEE
	 4ClN8r++nS1chqsu2JumkaW+SpMk06cswSFejTbot25p2BvHJ3x44SRxWbczQkrCMP
	 vV3aOzN2vN0qEI/0YO5LW/KHa/pvUc6cyLoMfrWmCaMBxpnqNOj2h4lpEXk6UCNi8T
	 dkwGzNaw1nQHw==
Date: Thu, 3 Dec 2026 12:27:33 -0600
From: Rob Herring <robh@kernel.org>
To: Ramesh Ramalingam <r-ramalingam@ti.com>
Cc: johannes@sipsolutions.net, krzk+dt@kernel.org, conor+dt@kernel.org,
	linux-wireless@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 01/17] dt-bindings: net: wireless: cc33xx: Add
 ti,cc33xx.yaml
Message-ID: <20261203182733.GA3809328-robh@kernel.org>
References: <20261203070906.1294171-1-r-ramalingam@ti.com>
 <20261203070906.1294171-2-r-ramalingam@ti.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203070906.1294171-2-r-ramalingam@ti.com>

On Thu, Dec 03, 2026 at 12:38:50PM +0530, Ramesh Ramalingam wrote:
> From: Michael Nemanov <michael.nemanov@ti.com>
> 

sashiko is correct about the subject.

> Add device-tree bindings for the CC33xx family.
> 
> Signed-off-by: Michael Nemanov <michael.nemanov@ti.com>
> Signed-off-by: Ramesh Ramalingam <r-ramalingam@ti.com>
> ---
>  .../bindings/net/wireless/ti,cc33xx.yaml      | 56 +++++++++++++++++++
>  1 file changed, 56 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml b/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
> new file mode 100644
> index 000000000000..cf2c9a0e87c9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml
> @@ -0,0 +1,56 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/wireless/ti,cc33xx.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Texas Instruments CC33xx Wireless LAN Controller
> +
> +maintainers:
> +  - Ramesh Ramalingam <r-ramalingam@ti.com>
> +
> +description:
> +  The CC33xx is a family of IEEE 802.11ax chips from Texas Instruments.
> +  These chips must be connected via SDIO and support in-band / out-of-band IRQ.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: ti,cc3300
> +      - items:
> +          - enum:
> +              - ti,cc3301
> +              - ti,cc3350
> +              - ti,cc3351
> +          - const: ti,cc3300
> +
> +  reg:
> +    const: 2
> +
> +  interrupts:
> +    description:
> +      The out-of-band interrupt line.
> +      Can be IRQ_TYPE_EDGE_RISING or IRQ_TYPE_LEVEL_HIGH.
> +      If property is omitted, SDIO in-band IRQ will be used.

Is this 3 paragraphs or 1? If 1, line wrapping is not correct. Wrap at 
80 chars. If 3, you need '>' and blank line between paragraphs.

Supporting both IRQ_TYPE_EDGE_RISING and IRQ_TYPE_LEVEL_HIGH is 
generally not correct unless this is configurable or varies by chip. 
Rising kind of works on high level interrupts. If the irq stays asserted 
until you do something to clear it, that is level. Edge is a pulse.

> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false

Standard properties aren't allowed? It should reference: 
schemas/net/wireless/wireless-controller.yaml

> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    mmc {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        wifi@2 {
> +            compatible = "ti,cc3300";
> +            reg = <2>;
> +            interrupts = <19 IRQ_TYPE_EDGE_RISING>;
> +        };
> +    };
> -- 
> 2.34.1
> 
