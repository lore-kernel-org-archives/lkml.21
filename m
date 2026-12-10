Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935762;
	b=puGAIoXkFtyez617fjYyq1htbgH2bbZbjHt/3YnaWkmXeGN8cZxnm6NOZzWNnooa20WE
	 MH/ub337B2E7qecl0U4696/+i9o+9iwPW0Oi341zsUkUQhpB3TasJN8f2Llj09KmCBtMA
	 IBozQmgy6WrRwVs9kIviYFD3wbiztL+v7zIWhUCOLYy/IbYj1Zxi/agbrjFxqgO1rDYuQ
	 aEdV8TsloItrFKld4YVyfokVO+Djc7hhQAi0aLC0sRJzQVSFxnF96ALkHjvg3GUnYno6W
	 C3a6GuxuKuUbKudUKq9+ILVBy2q6pAef0CeyRY5tFCcbdv754bUidB/iA+FZN/lHdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AY1tWGvcQwKdGFs3JatVGT0t2rF4P0qjXAnoM4cQVZI=;
	b=Z/4t+Ui0nU/l1lQS3ef1D/tYQHFv56mHdR4rqMQ6cdATifdIyCjl/bshymjepJcihxS0
	 OBOi8Sb6pPsrP6Iu9aJl03/GYfl80F/tE+P9kbWX+hll3iPdlwAj2dlaa/RqSOjd7csor
	 y0zw8IGJAz/137RyHea/IRXbYKYlGPGbCynIeQParPEwcLqifbIfeirv0UVibtSX4kqKk
	 2wir9pdHS7CNansMT0PvMniXrplZUWTU/a6+1hx5KHkDU3pai26bbUJ94u0ZtBR7UgESG
	 yvkHdSABKUNBvGP1WKGwXPDM7wD2dzCFFBA8eMwob/SXS9shftO8A/Lt2NQKXNHXDBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epb2Au8v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E08606A31A;
	Thu, 10 Dec 2026 20:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Epb2Au8v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42CD21F0092B;
	Thu, 10 Dec 2026 20:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935761;
	bh=AY1tWGvcQwKdGFs3JatVGT0t2rF4P0qjXAnoM4cQVZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Epb2Au8va8Mxnz/4BdLIxeC0gtpsGxYHt1qMu680QK+5LUWwUr/vIw2zXDjpkE4GD
	 oujqYCUQZg+t6+GeEoczeaZtH+ZrnMbuDOWUNqndGX/UvqVZsmJucYZx1c7OShoB2L
	 HhmpjiEQkP6T7xlmCdxjLCmc53Q3uEhduU38zPfi+Wlf9j616fv/ubT3wyOt5Lm2+G
	 j8Ug6dWIRIpYK4VKzyScseqhlclAzbNtc+eUk7zQEfRgtLKJZSb59mvLmzHdjqjZk8
	 JqNXLjf/BkdQDEnax//L8ArrVRGRaljRHMq2zSq5wVRGAqxwBmM2f8LfL+XQmplDDI
	 nXpCfY+kKta4g==
Date: Thu, 10 Dec 2026 14:49:19 -0600
From: Rob Herring <robh@kernel.org>
To: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Roullier <christophe.roullier@foss.st.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Simeon Marijon <simeon.marijon@foss.st.com>,
	linux-stm32@st-md-mailman.stormreply.com,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram child
 node for syscon
Message-ID: <20261210204919.GA1880963-robh@kernel.org>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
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
In-Reply-To: <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>

On Tue, Dec 08, 2026 at 03:13:20PM +0100, Patrice Chotard wrote:
> The STM32 TAMP node (compatible "st,stm32-tamp", "syscon", "simple-mfd")
> exposes its backup registers through an nvram child node described by
> nvmem/st,stm32-tamp-nvram.yaml. That requires the TAMP node to carry
> "#address-cells", "#size-cells", "ranges" and an "nvram@..." child.
> 
> st,stm32-syscon.yaml uses "additionalProperties: false" and disallowed
> these properties for the TAMP variant, so wiring the nvram provider into
> the DTSI made "make dtbs_check" fail on every STM32MP TAMP node:
> 
>   tamp@46010000 (st,stm32-tamp): 'nvram@46010100', 'ranges' do not match
>   any of the regexes: '^phy@2[48]00$', '^pinctrl-[0-9]+$'
> 
> Allow "#address-cells", "#size-cells", "ranges" and the nvram child on
> the TAMP node, without making them required since the nvram child is
> optional. The other syscon variants stay strict: "ranges" and the nvram
> child are only allowed on TAMP, and the addressing properties only on
> TAMP and on the STM32MP23/25 syscfg, which keep requiring them.
> "#size-cells" may be 1 or 2: the STM32MP21 soc bus uses two size cells
> while the other STM32MP SoCs use one.
> 
> Signed-off-by: Patrice Chotard <patrice.chotard@foss.st.com>
> ---
>  .../bindings/arm/stm32/st,stm32-syscon.yaml        | 37 ++++++++++++++++++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> index a559f8b03b84..b1fed82540f8 100644
> --- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> +++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> @@ -43,13 +43,19 @@ properties:
>      const: 1
>  
>    "#size-cells":
> -    const: 1
> +    enum: [1, 2]

You have more than 2^32 worth of nvram? Use ranges to go from 2 
parent cells to 1 cell.

> +
> +  ranges: true
>  
>  patternProperties:
>    "^phy@2[48]00$":
>      type: object
>      $ref: /schemas/phy/st,stm32-usb2phy.yaml
>  
> +  "^nvram@[0-9a-f]+$":
> +    type: object
> +    $ref: /schemas/nvmem/st,stm32-tamp-nvram.yaml
> +
>  required:
>    - compatible
>    - reg
> @@ -76,6 +82,9 @@ allOf:
>                - st,stm32mp23-syscfg
>                - st,stm32mp25-syscfg
>      then:
> +      properties:
> +        "#size-cells":
> +          const: 1
>        required:
>          - "#address-cells"
>          - "#clock-cells"
> @@ -84,11 +93,33 @@ allOf:
>          - phy@2800
>      else:
>        properties:
> -        '#address-cells': false
>          '#clock-cells': false
> -        '#size-cells': false
>          phy@2400: false
>          phy@2800: false
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: st,stm32-tamp
> +    then:
> +      properties:
> +        ranges: false

Are the phy nodes MMIO? If so, then 'ranges' should have been present 
there.

Rob
