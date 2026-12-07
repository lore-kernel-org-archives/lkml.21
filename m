Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616767;
	b=d4t+OfRcfdeWCO/wjs/rDyqZCyemcwvz72Ksg5Gv1gqtJCTloXUZza1uLhcKkmFPmYSN
	 JWBUzFUBbaYS1OMlCB6PCU0vjDOJ5z0BK7Pui70YjJfgch4tPiwzi7aOO9JwY55OSFRdM
	 FqxKNPwQEpTxeOFhbXHcx2msGt5NLvd6tHy9boi8R7vNfi7dYnfo6LdZ5l/9BvWKI98C4
	 sx8Zr49grNe7oPaGnJ7VApx8OkfhfBjKtKziD4AgPnAqRpWMb1gk9BVCxUZCCySR5PIQC
	 Q/9V/vQTbyw6PxFhRJgCOKa2FouWUBt4rm9cZuOPxL2SoMBISWwzhOkK+nwl2D4QPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iAZGDqeXQ7kkoXvhS0+fvXwaAZH8QENZoLhn1EqElkE=;
	b=Z65bh+EJH5Qqlkv8CLtwwUHDpBGIQkEIT1ZU1UHXHRXpEmmYZyON0Z4paFzGWsPk3Rj4
	 brxLPh6r3t4n0jiq4PK7J5CRII0+p9vhlYKFhdcXCEwslPAe/OHyAR8iCBguJ2IgLTFZ5
	 kbxQoNYVodI5kWIN1n2NLue5A6SAftTrGaCDXtKJj+yoPTWZkMoM5O4A4gCc9XJCDt6X7
	 D3RVleF8vDjW0EUz/Rj3d1Ml9+NlNliKSRaFMuVT1GxPPo0WOeCfx0ii3tyPk4YIlBmSl
	 /hmnJqUubpSo73S4ShzOqt3ntP6MHBQCgC5MShWCQyWKI85qvMAPzXiBPV3+rtHSQ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV12l9jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E70606A31D;
	Mon,  7 Dec 2026 04:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BV12l9jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A991F00936;
	Mon,  7 Dec 2026 04:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616767;
	bh=iAZGDqeXQ7kkoXvhS0+fvXwaAZH8QENZoLhn1EqElkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BV12l9jd35IHjI6aPj+IhiU6lu+hX0Niqn8xrUbg4erYS1PZCRK1hwF/4n5cqrYUe
	 be8lNCiL3anjo69OiB0nYP18aDgT0v41hMUV1CHFIY4j3rx1/p5L4W7Xbs+Uqlou/N
	 JAQ5/U7KwV7DoX2TAL6nTSKlfexQPXE77NuT5Y8h0j+RaUl1fJ2hTR1pYpECL52Okd
	 7uc8iB133g2BvNe0RnVJM403BFXpv2nHN4kbS880JkAwIfUKVk9tHCiPHYJdRxJTpv
	 pIM13IZ2+mBDpWhAv+TuzKozTArecXcZzoOWVZrohvt+06cOxF2xEyLaJUgOj2hU5/
	 zW8FjJwUPIOHA==
Date: Mon, 7 Dec 2026 05:12:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, Iker Pedrosa <ikerpedrosam@gmail.com>, 
	Anand Moon <linux.amoon@gmail.com>
Subject: Re: [PATCH v5 1/5] dt-bindings: timer: Add SpacemiT K1 timer
Message-ID: <20261207-excellent-lovely-rook-dad16c@quoll>
References: <20261204-spacemit-soc-timer-v5-0-c863b6ffc645@linux.spacemit.com>
 <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>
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
In-Reply-To: <20261204-spacemit-soc-timer-v5-1-c863b6ffc645@linux.spacemit.com>

On Fri, Dec 04, 2026 at 06:01:31AM +0000, Troy Mitchell wrote:
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Functional clock
> +      - description: APB bus clock
> +
> +  clock-names:
> +    items:
> +      - const: func
> +      - const: bus
> +
> +  interrupts:
> +    minItems: 1

Either your DTS is incomplete or commit msg misses explanation why this
is flexible.

> +    items:
> +      - description: Counter 0 interrupt
> +      - description: Counter 1 interrupt
> +      - description: Counter 2 interrupt
> +
> +  resets:
> +    maxItems: 1

Best regards,
Krzysztof

