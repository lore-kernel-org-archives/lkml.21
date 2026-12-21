Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838599;
	b=zn+CW08ODjdyE+nC20yFH7HUfOBMqQDrunEa6AwkZZZlGOC/zO9w/NVqmaM3RcQO7064
	 bAMsuYp6b28POU0udT8lW4kbt1U28hAJw0Rveb5JeoSwJgKddQDaSijqnWZ8uRdm7dWzW
	 uXgORSygaZc4/KeOmEWlyq3faxpWnPFCTArwChd6mqETQOEuhKNwluOlCQ945jsRwYZzE
	 KGpfQIaLhEbXhA1ULXp1hlIshjmaDpa3VOMyEEyasddB1JPaDMZUvJk8ukpWLTI4S8LV9
	 2sgQjK/XvZicSDT01uGsrh3YGJS2G8ZjTrK4gZbNjKGGEcQebDFq1dvfsJbOn7HZV4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838599;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aJp2ZXFZoCtkD8QIOqExinTc9oE9vyh8TV3LWGoa5Sg=;
	b=uoyU+4DfoIprypkAWFViV/xGAHA1tLAFHX8XXYHDJyPJp7f29L0EazXVpaM/wcChiQ2O
	 ZvzXhZVCrsJU/WyPgPPKEdIuA/uc6mVizFhLDa+7EhhtG+VwYbrLmNMH0k4qfrBtFh4Mu
	 PX+L6PoeZA2SUAZqMbEBtYOYNCUbqCXSmOcDmLVem08jrRfehX9jJ4xw1LWUpeDrW4Hi2
	 IpMZSD565yMX23EvykNJc241FALntBJhUPGg2WEPGi0YbnGJOXa/HHwOkTxShCdwkJNIs
	 eYPmA1SaWW8lKtg9ndMN6hpycYLhzBknwuIaPTTXQ+DY6dwXyaMSvZE77vPbGCXfPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oRs5o/AQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7382B606A31A;
	Mon, 21 Dec 2026 07:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRs5o/AQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871241F000D9;
	Mon, 21 Dec 2026 07:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838599;
	bh=aJp2ZXFZoCtkD8QIOqExinTc9oE9vyh8TV3LWGoa5Sg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oRs5o/AQoQT/ojCVjmkZI0y4YsikeMszQ35vhBTd3ABPyBkrPtMPV+KJ+h2s3QCS6
	 9K7abBObro1N3DxneDo3ouUYV9UTdBFGZfPLyOqLast5/orBuY+PX7GC9vIXfh8K8L
	 i2lblwmd7Mc8mKeEW9aQHeI/up+qJvye1L59vEcEsFx7umbjPfRjCrJ5BlLqYmtlFE
	 DRj8mhrIacO1WMBBM6kuDU3wjGDsgP8VA1RSvpwaKnpsF1J/gkhLnidqMqMc4Mr9pE
	 2ck0AKE7BSnH3/UQXeFl5xK3jieAQJKMxIS/7R/JBharPeI818lQcAMlpnJOivyQJa
	 3HNe9gbsnJ6Dg==
Date: Mon, 21 Dec 2026 08:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v2 01/10] dt-bindings: bus: Convert
 brcm,bus-axi to DT schema
Message-ID: <20261221-vivacious-coyote-of-romance-54c1cd@quoll>
References: <20261215223908.177979-1-wafgo01@gmail.com>
 <20261215223908.177979-2-wafgo01@gmail.com>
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
In-Reply-To: <20261215223908.177979-2-wafgo01@gmail.com>

On Tue, Dec 15, 2026 at 11:38:58PM +0100, Wadim Mueller wrote:
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +  "#interrupt-cells":
> +    const: 1
> +
> +  interrupt-map: true
> +
> +  interrupt-map-mask: true
> +
> +patternProperties:
> +  "@[0-9a-f]+$":
> +    type: object

On this level: additionalProperties: true

> +
> +required:
> +  - compatible
> +  - reg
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
> +    gic: interrupt-controller {
> +        #interrupt-cells = <3>;
> +        #address-cells = <0>;
> +        interrupt-controller;
> +    };

Drop node

Best regards,
Krzysztof

