Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806440;
	b=BjIFPkk/rUXpnn6QGnUbYyUmy2KzazSZmLxuGm/pAXcNDvbPwgZg1wtbjAol/X1YFMaY
	 PqzBicXmyG8GN4YRiUtZUCc6eCZs949UIvVidwC29ktaeo8sB2lcjJsBrrxAtsGLAXSPH
	 EPhZFe7/7uRoX+1rXKcDSIjGV0w0T9itkdv4oCKnFiJS1DETr8oMl6L50YIXNiAE54Gco
	 6lpGmOcCc/bVmWRNuCpJKZ9usSMymZsUD5p7wWldDr1ic/vntwnI/gEoC7mXJywH5//H0
	 9cHkYdtGKWA/5G+whErgzNSzh9D4O8lyx4v1AOaOZTbvTtaQtVSa9WssLYnvDuX58gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806440;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ji63GNsDnaxXvrczDlt7m/2GvJRfjkpByXHBBY2f9xE=;
	b=ccHYorVrgnet078/U2i24Vc8S+bBMMEpaAHcQCiPBh4h56GHakSDKo7a96DtQN+2GK2G
	 AYVYizg6ALTLsv4Y9f3ram7OoEtpvgzBeZ+0Y1KWtcaQHqeYkmyMWKvuLQ/477yemyVeL
	 yaA/5zs/8JIirxyNsdaQHsuW3MyMXyXkJcnQy2gvmvto70afqUJgSLYvvu737GE13CjZh
	 Ccy5t3VOf2Ufx7jVoVwdXj0NVb26+uVc9KXt3Ap1Fv//VWzOxhsEE35esWnxmdwn0J+hk
	 YcaK3odt2Q8IoMKJwBaoaJK3jtsxSb3H9QZy4boAbbvuOcRLgdbC0dKbN4B1/uiBgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAQ3xjTk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB1F606A31D;
	Wed,  9 Dec 2026 08:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAQ3xjTk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807A61F0092B;
	Wed,  9 Dec 2026 08:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796806440;
	bh=ji63GNsDnaxXvrczDlt7m/2GvJRfjkpByXHBBY2f9xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GAQ3xjTkCE78JblSY3aFEU40wZRyElPw39lKEK1AlYYVwyvTPP86qnEDcEBeLt0Dq
	 ObCyGp6UKGsxHCVxAM5fwttTzOuHEGPXZG17nq7g+CgICGdbPKo4rBR5nHk7BP0RLS
	 1W7pQf6mz5Giv/6TqBFT4stsVwbu/6WZCVjiaCpcm4q4+0k/+y5iTBucV92VDoYb9r
	 ga2ffHCOIsaO4pJ43k2w5wTGR1qACbZUOHEFfuemL/YQ835vw0TuAImWB1eloEbeSP
	 53CKvOymJ52SoeGHXCKOe0Yt+BQRJvD+57Zz4tWPOqKEUW2UEFRk/8wFmMf/LgXurC
	 ZNGD4Qvz0zbpA==
Date: Wed, 9 Dec 2026 09:53:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wang Yang <yang.wang@deepcomputing.io>
Cc: linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 06/13] dt-bindings: bus: Add SpacemiT K3 Intel eSPI
 controller
Message-ID: <20261209-green-crane-of-music-3cefcb@quoll>
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
 <20261204042112.2985112-7-yang.wang@deepcomputing.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204042112.2985112-7-yang.wang@deepcomputing.io>

On Fri, Dec 04, 2026 at 12:21:04PM +0800, Wang Yang wrote:
> Describe the Intel eSPI protocol replacing LPC and its CPU-accessible
> peripheral window. Reference the already-added K3 EC schema from

Same comments

> the first commit. Use vendor properties and frequency units in Hz.

Pointless sentence.

> 
> Prepared with OpenAI Codex assistance.

Same comments

> 
> Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
> ---
>  .../bindings/bus/spacemit,k3-espi.yaml        | 149 ++++++++++++++++++
>  1 file changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> 
> diff --git a/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml b/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> new file mode 100644
> index 000000000000..4bd13cc33c90
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/spacemit,k3-espi.yaml
> @@ -0,0 +1,149 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/bus/spacemit,k3-espi.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: SpacemiT K3 eSPI controller
> +
> +maintainers:
> +  - Yixun Lan <dlan@kernel.org>
> +
> +description: |
> +  The K3 controller implements the Intel Enhanced Serial Peripheral Interface
> +  (eSPI), which replaces LPC. This is a different protocol from the ordinary
> +  SPI bus implemented by the Freescale/NXP controller called eSPI.

But isn't this still SPI?

> +
> +  The controller connects the application processor to an embedded controller.
> +  It exposes a CPU-accessible peripheral-channel window, translated by ranges.
> +  EC clients access command, response and memory-map registers through this
> +  window. The controller manages clocks, resets, channel negotiation and link
> +  recovery after an EC reboot.
> +
> +properties:
> +  compatible:
> +    const: spacemit,k3-espi
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#address-cells':
> +    const: 1
> +
> +  '#size-cells':
> +    const: 1
> +
> +  ranges:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Serial clock source
> +      - description: Serial clock
> +      - description: Bus clock
> +
> +  clock-names:
> +    items:
> +      - const: sclk_src
> +      - const: sclk
> +      - const: mclk
> +
> +  resets:
> +    items:
> +      - description: Bus reset
> +      - description: Serial clock reset
> +
> +  spacemit,pr-mem-base1:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Base address programmed into the controller's second peripheral-channel memory base register.
> +
> +  max-frequency:
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    description: Maximum eSPI serial clock frequency in Hz.

You just said in commit msg that in "hz"?

> +    enum: [20000000, 25000000, 33333333, 50000000, 66666666]
> +    default: 20000000
> +
> +  spacemit,io-mode:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Requested number of eSPI data lines.
> +    enum: [single, dual, quad]
> +    default: single
> +
> +  spacemit,alert-mode:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Use the shared IO1 line or the dedicated alert pin.
> +    enum: [io1, pin]
> +    default: io1
> +
> +  spacemit,alert-type:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    description: Electrical mode of the dedicated alert pin.
> +    enum: [open-drain, push-pull]
> +    default: open-drain
> +
> +  spacemit,watchdog-timeout:

No, you do not get custom properties reimplementing common ones. Anyway,
why all this is not implied by the compatible?

Best regards,
Krzysztof

