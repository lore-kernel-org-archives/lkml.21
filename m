Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792345;
	b=ctK5r1kzMMup8gaR5q/58G55sf6FV4pzKqohFo5DTXixIUf774Rlg28W1U+w6OYF1MV3
	 zDaGHts+QRg1s3JecprLAcu1h005mHLkIORXzeFtHhHCnIvFAcDYWIOeWIEGMRAvrvtVt
	 jXXL7A2AT8hYpLdSPSqonkeIe+/A6DlYWsMKZM6CDLWsIlA/Sn+fTBeKvcB1uWjFtRBAc
	 /syFK/QbQhO6MMgBi5gqwA4s/gSRTYOxoPcAmj4roaUPXJzeIaNRhnzvx52ykw8Z3lOzO
	 Ab/GQP9A5Tw+NLWNdHYxF4Uypa9eH0sh+YAiT7QVHPrrLmgJ4wTcqHULqZZgoN7awtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792345;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XgzgRbRzP2VAqfYY1XS/HXAEM7nmBHc7an0LYpGDtN4=;
	b=NGj5O9iJ+68+X9E9Fg8/LDUgEh2/s0WE5odWHMzula3jxw1k4JTrxrt1kNcwEM32SgTW
	 zsCXAcW+0MnVczefAzIa0eiWzr1FCf7/KkcMWyJXlp1yKzV/N092hmJhwppIlxCvDlgMN
	 xFpt0HS8qNALGmVd9kfTPxYRm/xPqGtFzMgrfRxJEpEruVeg4L0+eUQWUzoW3P62qVlzo
	 LdxyR7vbti0tns3GYUADZF6ni0Noq2gzi7HsURUvW91cpc/4uSljeZqAigJm8N4jAou1w
	 1nZpM1NeG2SnyH51E0g7XFe/4Fx6VuSm+kysnehvu7oqc3sb6sU7+G03QV04nwhqDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUCZl6MJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D299606A33F;
	Sun, 20 Dec 2026 18:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUCZl6MJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33BC81F000DA;
	Sun, 20 Dec 2026 18:45:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792344;
	bh=XgzgRbRzP2VAqfYY1XS/HXAEM7nmBHc7an0LYpGDtN4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AUCZl6MJLBWJZ7DuW/nnDZ+J/pBglLJIi8YD4vptsErSLBIbCBm5TlrORjKE+uOs8
	 PhQTAJ4X9Cq3yJJo5tkXnuLwceToTLzMu79mx8SoZFY1D9gB7BJxFFYpnES5B3CyqI
	 7w5nVWUVgZOVmqzLr9tE0+jeiTk0xf8Nb/U16LcFWbjSwTqhmK3VCRyl2CqYK0bjW2
	 BOMYcYU/8890Bg15u4ous0MH1yGEwu2U7vj9j70z+XAJihBUkEkMzzv8UcbkF17CzS
	 tttdZ3Z1OfpiueRzVE1DSp3GNxiunNY9xsFuBOV7U0cJoF+pMSfChmEX8jeaJ3l0iM
	 Vwz8Ka/SxjLaA==
Date: Sun, 20 Dec 2026 19:45:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yu-Chun Lin <eleanor.lin@realtek.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, tglx@kernel.org, radu@rendec.net, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, james.tai@realtek.com, 
	cy.huang@realtek.com, stanley_chang@realtek.com
Subject: Re: [PATCH v6 1/6] dt-bindings: mfd: Add RTD1319 and later system
 controllers
Message-ID: <20261220-dazzling-industrious-wasp-c9bcda@quoll>
References: <20261220154408.2351892-1-eleanor.lin@realtek.com>
 <20261220154408.2351892-2-eleanor.lin@realtek.com>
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
In-Reply-To: <20261220154408.2351892-2-eleanor.lin@realtek.com>

On Sun, Dec 20, 2026 at 11:44:03PM +0800, Yu-Chun Lin wrote:
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - realtek,rtd1319-iso
> +          - realtek,rtd1319-misc
> +          - realtek,rtd1319d-iso
> +          - realtek,rtd1319d-misc
> +          - realtek,rtd1325-iso
> +          - realtek,rtd1325-misc
> +          - realtek,rtd1619b-iso
> +          - realtek,rtd1619b-misc
> +          - realtek,rtd1625-iso
> +          - realtek,rtd1625-isom
> +          - realtek,rtd1625-misc
> +      - const: syscon
> +      - const: simple-mfd

You do not have any children.

> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  interrupts:
> +    minItems: 1
> +    maxItems: 4
> +    description:
> +      Contains the GIC SPI interrupts mapped to the external interrupt lines.

Why is this flexible?

> +
> +  '#interrupt-cells':
> +    enum: [1, 2]

Why is this flexible?

> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false

Why?

Best regards,
Krzysztof

