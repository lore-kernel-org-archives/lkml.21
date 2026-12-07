Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664669;
	b=JTgFpCyhKR/drz1IwqBwsBjLHs38bYT8oxP1UzG7omUEapQbILzS5/iEvVSAKCyg5jVk
	 lDUOr5dkAwYp/5jBjwZ8T7X6wZYemb/S3y0ZHaWJzliS0cp9wMgjD8uEMeW1hmLydb5LK
	 oG+gxV1JS+zmjCmQaE2urg4yn/PNOIQ9VFHYeA+pZYG7jTbFqiJyeXLEVKxGs1NzzOMoj
	 7Ifqc5jub1x4+FZLXjmItH1XReA9nTEwLm3WX5b84HyrigXmypLuOgirsw1ZV76+cWR0X
	 IuRaY3a0uqr6wv+jRU8HDHEVbIGmVZUTWNGitei/1eFDMXaPW/mZbLebWvKZxHacXTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=m+uikSI/3JqXrJjzX0hBa5LwfKuMpo2FWIMs7dsOUCo=;
	b=0VaeweX483up1hkA++wWc3hp44uct93Rv16x5+fFS8f+z8beCRca6VXnH3Xa178hO6Hg
	 lddDqYqRKgOOE2/e6DiIuuBQ+bvhk4Em/8SiKy1VqjiUJd5OsxCNroTewtVj7N1XCosiz
	 KzhdbUD4Nn1wT8ppxvQdfE+kobyYak1QsYStIk82+TxpyEY82ko2V9dsZH5ud6ZS+UfhS
	 x47F3Y4eo99aenUi5Kn7MIpLC04v9sUk4emnsOmvxnAU5eCBEcWpvlbblPZkd4dMcTaFN
	 FeHXDPmLTZkhEqJ3tXML55KgrSbpHDMJg0t5ggCAjW6BsUVAjO0h7HThYs/i646zmFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWKQve91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC35606A31F;
	Mon,  7 Dec 2026 17:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWKQve91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B705C1F0093B;
	Mon,  7 Dec 2026 17:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664669;
	bh=m+uikSI/3JqXrJjzX0hBa5LwfKuMpo2FWIMs7dsOUCo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jWKQve91tJjySN4rHz5oSHlijj4PKDubyWgWAaakfcQGa8p8wJoqiT7O36YFY00bW
	 Fp3mBg50f3NwznJJcoqOK33Zv6sJT7S0BMNBI2cjb3QoQnSO1qJPWUGDmxPj0AhFdQ
	 WSL2bqV9XUIrgnO5iTwvI3GhNmKJE0QaCgM99S0NuGHRHE05Ppbo5lYfaMX7EbYoTc
	 PNyAua6SKvP2ji1QECMwboTqV4fjj5Z/VVNPkKodDS5lTqi3A2iimGB25+U/vNPV5N
	 cRUONIShg0b674ycXbeEPj64QKq1wpP2I8GA7+ApO92x2vM3il+EVUr3HU7evJj8HL
	 0FfhnpqIds3lQ==
Date: Mon, 7 Dec 2026 11:31:07 -0600
From: Rob Herring <robh@kernel.org>
To: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: Mayuresh Chitale <mchitale@gmail.com>, Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <20261207173107.GA1256361-robh@kernel.org>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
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
In-Reply-To: <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>

On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> From: Eric Lin <eric.lin@sifive.com>
> 
> Add compatible strings for the SiFive pre-ratified encoder and funnel
> trace components. These implement version 0.x of the RISC-V trace
> specification and do not support the generic riscv,trace-component
> fallback.
> 
> A pre-ratified component with an embedded RAM sink can use a reserved
> memory region for its trace buffer, as the sink registers restrict the
> buffer to a single 4GB window. Add an optional memory-region property
> for this.
> 
> Co-developed-by: Nick Hu <nick.hu@sifive.com>
> Signed-off-by: Nick Hu <nick.hu@sifive.com>
> Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> Signed-off-by: Eric Lin <eric.lin@sifive.com>
> Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> ---
>  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++++++++--
>  1 file changed, 89 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> index bb519bc4a163..10660b8ce071 100644
> --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> @@ -16,16 +16,23 @@ description:
>    The RISC-V trace components have implementation specific directed acyclic
>    graph style interdependency where output of one component serves as input
>    to another component and certain components (such as funnel) can take inputs
> -  from multiple components. The type and version of a RISC-V trace component
> -  can be discovered from it's IMPL memory mapped register hence component
> -  specific compatible strings are not needed.
> +  from multiple components. While the type and version of a RISC-V trace component
> +  can be discovered from it's IMPL memory mapped register, specific compatible strings
> +  are used for pre-ratified trace components.
>  
>  properties:
>    compatible:
> -    items:
> -      - enum:
> -          - qemu,trace-component
> -      - const: riscv,trace-component
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qemu,trace-component
> +          - const: riscv,trace-component
> +      - items:
> +          - const: sifive,trace-encoder0
> +        description: SiFive Pre-ratified Encoder Trace Component
> +      - items:
> +          - const: sifive,trace-funnel0
> +        description: SiFive Pre-ratified Funnel Trace Component
>  
>    reg:
>      maxItems: 1
> @@ -35,6 +42,16 @@ properties:
>      description:
>        phandle to the cpu to which the RISC-V trace component is bound.
>  
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      phandle to a reserved memory region (shared-dma-pool) used for the
> +      trace buffer of a pre-ratified trace component which has an embedded
> +      RAM sink. The sink limit and write pointer registers of such a
> +      component share their upper 32 bits with the sink base address
> +      register, so the trace buffer must not cross a 4GB boundary. The
> +      region must be aligned and sized accordingly.

Should this be restricted to only the sifive compatibles?

> +
>    in-ports:
>      $ref: /schemas/graph.yaml#/properties/ports
>      patternProperties:
> @@ -117,4 +134,69 @@ examples:
>        };
>      };

Looks like existing examples used 2 spaces and then you used 4. Be 
consistent.

>  
> +  - |
> +    // Example 2: SiFive trace encoder and funnel connection
> +    reserved-memory {
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +        ranges;
> +
> +        trace_buf: trace@80000000 {
> +            compatible = "shared-dma-pool";
> +            reg = <0x80000000 0x1000000>;
> +            reusable;
> +        };
> +    };

Don't show providers in examples.

> +
> +    encoder-0@2000000 {

Drop the '-0'.

> +        compatible = "sifive,trace-encoder0";
> +        reg = <0x2000000 0x1000>;
> +        cpus = <&CPU0>;
> +
> +        out-ports {
> +            port {
> +                encoder0_out: endpoint {
> +                  remote-endpoint = <&funnel_in0>;
> +                };
> +            };
> +        };
> +    };
> +
> +    encoder-1@2001000 {
> +        compatible = "sifive,trace-encoder0";
> +        reg = <0x2001000 0x1000>;
> +        cpus = <&CPU1>;
> +
> +        out-ports {
> +            port {
> +                encoder1_out: endpoint {
> +                  remote-endpoint = <&funnel_in1>;
> +                };
> +            };
> +        };
> +    };

This is pretty much the same as encoder-0, drop. Is encoder-0 really 
that different from the existing examples? We generally only have 
multiple examples if they are substantually different.

> +
> +    funnel-0@2002000 {

Drop '-0'.

> +        compatible = "sifive,trace-funnel0";
> +        reg = <0x2002000 0x1000>;
> +        memory-region = <&trace_buf>;
> +
> +        in-ports {
> +            #address-cells = <1>;
> +            #size-cells = <0>;
> +            port@0 {
> +                reg = <0x0>;
> +                funnel_in0: endpoint {
> +                    remote-endpoint = <&encoder0_out>;
> +                };
> +            };
> +
> +            port@1 {
> +                reg = <0x1>;
> +                funnel_in1: endpoint {
> +                    remote-endpoint = <&encoder1_out>;
> +                };
> +            };
> +        };
> +    };
>  ...
> 
> -- 
> 2.43.7
> 
