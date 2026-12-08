Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748842;
	b=T8JoV+YRPgfvq+H21Pf06RrRsZsMsrH7EsV3r7ABC9gQoUvs/FyFqnmtgK5q43YI0N0N
	 okMXD+XsnQEJR++UDAGMjv2Fnk5deiMnyFdNe9ARp7pryWw7SA/bdVIXXcPEZnE7lgrxG
	 XggBExV/qWwSvXx3L7vVeqhcV+zPsm8m97TOJpGnpT49GO8rSCfi2/OiTMdAVDeNOL1iL
	 wgF89YiWwPK8nCBzLxw86JzahCSvnaJZegE1CKQwZ2Ue1UzRSwUzlu3j+c2SnLK94P3aE
	 hdRS254s4TuUkhvKaPGTwWoBoEKtkRJfy+q/Fh6D4Fd5x/A8yTLi2v+ERPg8luQr9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748842;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ege7UTMAEtKXBaGJ1u/PTp5pPfPI4t3sgpaVOoZFVNM=;
	b=d5DMBoOx5b/QTum+AXAFGHARU9EKXdwA9HgtHOzrB18Q8sOTHd1JrIfeUXP3jyg3tCQD
	 8YO9i2CVyTjlNTI+f6ZHGfpmGiq0oBOhwErWnsbKW9WpmxqNRSHcIhWN/F1pDILZdcJI+
	 7SIuZ6gRkUy17eSOR6jimVZxdsS3PCGHSmZxAa87TAqLgk3enaFZgFa1xW9prOQAX+EQw
	 vdjmi+DMbwxv0zPjsy9e3mW6DI/QIk0+p9NNpo14XNsOXNN1NsfWZqHkVGJ/+ZvlKEw8x
	 OWr/keO0CDX0ojJ7R5S+EuxjTLPjb2/K3qexXk4n7MgpsLV3fvfNGyC0TKArp7xI9uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fj6s+Nn4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C43B6606A31D;
	Tue,  8 Dec 2026 16:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fj6s+Nn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302BB1F00A04;
	Tue,  8 Dec 2026 16:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748842;
	bh=Ege7UTMAEtKXBaGJ1u/PTp5pPfPI4t3sgpaVOoZFVNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fj6s+Nn4d5D/GHfXttFt+83Dt53LXtKtZ2YRW/oMHlUgqOB1UJc4gRZUzacSYJJtA
	 T5FW937RagLGjUOGYbBTYXuVlueQsojR7BQSYHGcj1EqN9idMuUcDNj0QBIUor0A7x
	 mYksm3VKHBUwm0YTciJM3IFcafXBNY0XypGuX5uXXynaELosLDA4PSBO48TrBbASn4
	 p7RizFu0EaDY+mDTiSLlKBGXTEWlV7KkhRuygeUmln4G3kv8zn5CUGJTlapOTTgeIe
	 7rid1D7pDu6tOHIkk/VFV58ri3DuatKOhUbCQ78IWQYwIYZWlJ+CCwVnNkjufZ1Dv8
	 VT8UR/7twwK2w==
Date: Tue, 8 Dec 2026 10:54:00 -0600
From: Rob Herring <robh@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, conor+dt@kernel.org,
	davem@davemloft.net, devicetree@vger.kernel.org,
	edumazet@kernel.org, krzk+dt@kernel.org, kuba@kernel.org,
	linux-kernel@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net-next v2 1/6] dt-bindings: net: describe the Northstar
 flow accelerator
Message-ID: <20261208165400.GA934221-robh@kernel.org>
References: <20261201182227.3990791-1-florian.fainelli@broadcom.com>
 <20261201182227.3990791-2-florian.fainelli@broadcom.com>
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
In-Reply-To: <20261201182227.3990791-2-florian.fainelli@broadcom.com>

On Tue, Dec 01, 2026 at 10:22:22AM -0800, Florian Fainelli wrote:
> Describe the BCM4708/BCM53011/BCM53012 accelerator register resource and
> the GMAC2 consumer phandle. The accelerator is inline on switch CPU port
> 8 (IMP0); GMAC0 and GMAC1 bypass it. Document the additional port 5
> (IMP1)/GMAC0 CPU connection for exceptions that cannot safely traverse
> the inline lookup. Keep existing boards unchanged unless their topology
> explicitly opts in.
> 
> The accelerator registers belong to the AXI MAC + flow accelerator block
> and sit in the 4 KiB BCMA window of the GMAC3 core, outside of the range
> described for the GMAC3 node. BCMA GMAC nodes have no compatible string,
> so the consumer schema is selected by the property and restricted to the
> GMAC2 node name.
> 
> Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
> ---
> Changes in v2:
>   - Describe the AXI MAC/FA block and the register placement within the
>     GMAC3 4 KiB BCMA window; clarify that FA has no separate DT clock or
>     reset input and correct port 5 to IMP1.
>   - Explain property-based schema selection for BCMA GMAC nodes and
>     restrict the consumer to GMAC2 (ethernet@26000).
> 
>  .../bindings/net/brcm,bcm4708-fa.yaml         | 52 +++++++++++++++++++
>  .../bindings/net/brcm,bcm5301x-gmac.yaml      | 33 ++++++++++++
>  MAINTAINERS                                   |  2 +
>  3 files changed, 87 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
> new file mode 100644
> index 0000000000000..69dcfd060589b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm4708-fa.yaml
> @@ -0,0 +1,52 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm4708-fa.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom Northstar BCM4708 and BCM5301X flow accelerator
> +
> +maintainers:
> +  - Florian Fainelli <f.fainelli@gmail.com>
> +
> +description: |
> +  The flow accelerator is part of the AXI MAC + flow accelerator block, which
> +  also contains the four GMAC cores enumerated by BCMA. It is inline between
> +  GMAC2 and switch port 8 (IMP0); GMAC0 and GMAC1 bypass it. The GMAC2 BCMA
> +  Ethernet node references this register block through a
> +  brcm,flow-accelerator phandle. Miss packets carry a prepended accelerator
> +  descriptor in place of the embedded switch tag.
> +
> +  The registers are in the same 4 KiB BCMA window as the GMAC3 core (the
> +  loopback port of the block), above the 0x800 bytes that the GMAC3 node
> +  describes. The accelerator is part of that block and has no clock or reset
> +  input of its own in the device tree.
> +
> +  Switch port 5 (IMP1), connected to GMAC0, provides a second CPU path for
> +  exceptions that must bypass the accelerator, including TCP control,
> +  low-TTL and oversized packets. Describe that CPU port with an ethernet
> +  phandle to GMAC0 and an internal, 1 Gbps full-duplex fixed link in the
> +  switch's ports node. Port 8 remains the data connection to GMAC2.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - brcm,bcm4708-fa
> +      - brcm,bcm53011-fa
> +      - brcm,bcm53012-fa
> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    flow-accelerator@18027c00 {
> +        compatible = "brcm,bcm53011-fa";
> +        reg = <0x18027c00 0xc0>;
> +    };
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
> new file mode 100644
> index 0000000000000..c560731987bed
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm5301x-gmac.yaml
> @@ -0,0 +1,33 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm5301x-gmac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom Northstar BCMA GMAC flow accelerator connection
> +
> +maintainers:
> +  - Florian Fainelli <f.fainelli@gmail.com>
> +
> +description: |

Don't need '|' here.

> +  BCMA enumerates the Northstar GMACs, and their nodes have no compatible
> +  string. This schema is therefore selected by the brcm,flow-accelerator
> +  property and describes the optional inline flow accelerator connection on
> +  GMAC2, connected to switch IMP0.
> +
> +select:
> +  required:
> +    - brcm,flow-accelerator
> +
> +properties:
> +  $nodename:
> +    pattern: "^ethernet@26000$"

That's very specific...

> +
> +  brcm,flow-accelerator:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: |
> +      Phandle to the BCM4708, BCM53011 or BCM53012 inline flow accelerator.
> +      Only GMAC2 (BCMA Ethernet core unit 2, ethernet@26000) has this
> +      connection.
> +
> +additionalProperties: true

This doesn't work. Whatever nodes have this property need to have a 
complete schema (i.e. one that defines what properties are allowed).

Rob
