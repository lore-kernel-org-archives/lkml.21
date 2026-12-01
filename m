Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158160;
	b=Zch8FFqcAh2Uc6e41zIUnflR4eEo68CplhFjIIvIiuEFt9y6oyY0+JMFu/5q96C3CHhY
	 54wfRitH4u6AYo4NZOgSitPbujVxHnIuI3DVPmNkLVrExA/LP76Mj+yaHPpAEiTfV9GF0
	 lV8Sl85eaQiN5E0IEz2QMFNscn9tIB3yQsrwvaIEBtAUzBD2oqnRS9818W37b3mO5FIxA
	 guhfvL3P3hdRJW3OHCmUy3UjXObxL90Uky7S+pcudOIEVt0xgvtYbiwc0V8t1YjQPK8F4
	 pxi0cDHCS3IzTKby1YhBCHm/atTgojwBbNaokezZO0uDK/fHeh03oi8Uh1BEYLdXsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158160;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CwPp5fonT0pWLcKTBhCI0JAfrBVi7hi/gTSy+ftK5X8=;
	b=VnPZ1ZPusbkcCJ3qwecc5sS1D5vIoXLPhOzVUwCekNbQ+9k8mfYkDYxry9QiYH1nKFRA
	 WfbWIchxHmttSxEpI6ApAtoOsJWsOu7clYBbxlR40obXcRe4Z/WJIIUBMOOkrripw3WwP
	 6Vs9i95R/ZGHrQPYNlXkphwr19qiLbKq6PGBDvd9bUe6Ezc3RcqFk8Fq0xA7cXMgJwlJY
	 BBX7HHRBvjUYeBJokfDzyJG0Tq52J19zVNkCSnkmpPwg8VIj23btbhBncN+efC917tkZL
	 C1tNz6E2D+4z2LmeGpVtXqxcjl81F5UtZmiao4a0cDpwR81xATqkaXvkhsfl/LU/CdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubp+OdzW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5289A606A31A;
	Tue,  1 Dec 2026 20:49:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubp+OdzW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42221F00897;
	Tue,  1 Dec 2026 20:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158160;
	bh=CwPp5fonT0pWLcKTBhCI0JAfrBVi7hi/gTSy+ftK5X8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ubp+OdzWcmMDgzocfOL++nmgihrlBe1Kenqu3TBZuUIKPw0W2KrSDEgv77rzpR6H6
	 ftQtEv33i9wC4bcLOXlZyqF65RCP79XACGyJ5hO6QWzmtl9IDvS/SiRRsGumsoub/p
	 NCwiRyLI2MSJBOjmfG9NFJibJSF/BL+zJIkBrDy52Qv4qUdUYcTwaeaUpZzRNgZZUH
	 7BmY2975Dd6CjFTz3fGsnacd3ilwF2RRRuoP71K+rFW8RHzzrbEXXz5cuYEKpLG7NO
	 pBe86XvwB4wHBbMfsk5oInaiYrq1MWhGli8+bn9KY9StfucU49adqYycZxbP7AADWv
	 6rGGiM5g+6FPA==
Date: Tue, 1 Dec 2026 14:49:17 -0600
From: Rob Herring <robh@kernel.org>
To: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vyacheslav Yurkov <uvv.mail@gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
Message-ID: <20261201204917.GA3857649-robh@kernel.org>
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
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
In-Reply-To: <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>

On Fri, Nov 20, 2026 at 09:24:03AM +0000, Vyacheslav Yurkov wrote:
> The Altera AXI Timeout Bridge is an FPGA IP core placed between an AXI
> host, such as the HPS-to-FPGA bridge, and peripherals implemented in
> the FPGA fabric. It forwards transactions unchanged and monitors each
> one for completion. If a peripheral does not respond in time, the
> bridge terminates the transaction with an error response so that the
> host does not hang, raises an interrupt, and reports the address of
> the timed-out transaction in its control and status registers.
> 
> Signed-off-by: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> ---
>  .../bindings/bus/altr,axi-timeout-bridge-1.0.yaml  | 86 ++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml
> new file mode 100644
> index 000000000000..2cf1ab537595
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-1.0.yaml
> @@ -0,0 +1,86 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/bus/altr,axi-timeout-bridge-1.0.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Altera AXI Timeout Bridge
> +
> +maintainers:
> +  - Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
> +
> +description: |
> +  The Altera AXI Timeout Bridge is an FPGA soft IP placed between an AXI
> +  host, such as the HPS-to-FPGA bridge, and the downstream peripherals
> +  implemented in the FPGA fabric. It forwards transactions unchanged and
> +  monitors each one for completion.
> +
> +  If a downstream peripheral does not respond within a configured number
> +  of clock cycles, the bridge terminates the outstanding transaction with
> +  an error response so that the host does not hang,
> +  and raises an interrupt.
> +
> +properties:
> +  compatible:
> +    const: altr,axi-timeout-bridge-1.0

Where does 1.0 come from?

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  ranges:
> +    maxItems: 1
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^[a-zA-Z][a-zA-Z0-9,+._-]*@[0-9a-f]+$":

Just "@[0-9a-f]+$". A bus only needs to define the unit-address form.

> +    type: object
> +    description: |
> +      Device connected to the timeout bridge.
> +
> +    required:
> +      - compatible
> +      - reg
> +
> +    additionalProperties: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - ranges
> +  - "#address-cells"
> +  - "#size-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    bus@10000 {
> +        compatible = "altr,axi-timeout-bridge-1.0";
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        reg = <0x10000 0x10>;
> +        interrupts = <0 12 IRQ_TYPE_LEVEL_HIGH>;
> +        ranges = <0x0 0x10010 0x1000>;
> +
> +        gpio@100 {
> +            compatible = "altr,pio-1.0";
> +            reg = <0x100 0x10>;
> +            interrupts = <GIC_SPI 13 IRQ_TYPE_EDGE_RISING>;
> +            interrupt-controller;
> +            #interrupt-cells = <2>;
> +            gpio-controller;
> +            #gpio-cells = <2>;
> +        };
> +    };
> 
> -- 
> 2.34.1
> 
