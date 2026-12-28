Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443945;
	b=hGx1UQ31mtCK5N6wl9mD/4sjU4oGlqVWCl1T+cglsNmsGTWJc1RbwrT5g9AlYrO1gy7w
	 rzFT9wVBe2KaLVpnpYtCl+1/mhexOiYUb3Rf6tC9sheDhhrRMZeRVffpEbUZ5UldgaiLl
	 riuFUaFCdQZf98RZywfOAUuBvxZyHRkxfYJ1AtyNOExDicVGO7vv6RxH2oYIQPx1nqqjn
	 UmY5IUePtRrZM4gK33kMWWNWvQv8qdyGMFCqN+mu1gQLf/TsU/jGDaW2Q8FT3sg6DIk9Z
	 tMl5RtNsiBmp+gwIIxqwlyll1ZzJaVmPOxDprSKHvrhDUjoC9fwUk4Sk7+t8j4g5OqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443945;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=pBPCSvO70ljTPJAl0iQG5xxJ8HVrMcKJLsQic9TGuTI=;
	b=c+diRzh8OF7ip+TdsCNPFXAKDXWjUpPVgBIboC9geJh881Fb+tDQ7FCfo2kmYnbVKE8Q
	 cDxk+IV1vz1bK+AqDW/yU+VvRYDdSqKeLyGIgFkeC9q+zGjOsOzJzMcMJgbjygi5qG98Z
	 VIaUqjwngJCd8LMM+rKtY6EwyOISRmFcG/jyPbBGCb+/ng1lI9sZPKuxW21p1eGqoZB07
	 wfV5BRAivIdYZgyKGFkA7V+VXDGR0qmp2/Lph0S7/qFVor4jG2saDjVZ7pbWgPOY3KE4r
	 oPon1hl+N274nArO1lZDY8QeLp3PNpyoFFuKEIju/iiu48gouHUMP2NUK0fINL2qk3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQ17fSnk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E40606A68D;
	Mon, 28 Dec 2026 07:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQ17fSnk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7AC1F000DA;
	Mon, 28 Dec 2026 07:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798443945;
	bh=pBPCSvO70ljTPJAl0iQG5xxJ8HVrMcKJLsQic9TGuTI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IQ17fSnkairlTXleZVIbrAfI6BkcNp3lkqWlxcD/O8EVWAPFcE3nbpgPKvXhBituU
	 u0pSXqEfbqEZi1ZMENtChHZy4xnkruNbKTjulEDGHj7KsTGVo7VThNvuWC22Nsgiqy
	 5WA56TJqyDb35Jdf6NHoNGvGoZlxccpZV8ohUFjJep2y9lwuxRX3irnWviXW7YC/F3
	 f6o8nQmuvVYahLMOqaAP+WJTnJSKyai2euFQQUUxDiXZSBhmSed+cA+N/6U0YJS+tB
	 1h8i0+LwBwwCyjSSeG20o7AvucyXFWjHggztFthG5OadmZkEUZnfK1NUQGFjSeCR4T
	 82IdEoq2T6EIQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: regulator: add Intersil ISL6271A
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xingjian Du <xingjian.du97@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
Date: Mon, 28 Dec 2026 08:45:39 +0100
Message-Id: <179844393957.57310.2559403621799116898.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-27 23:38 -0500, Xingjian Du wrote:
> Add a YAML Device Tree binding schema for the Intersil ISL6271A I2C

Yuo hit combo... all possible name redundancies. Just "Add a binding for
for the Intersil...".

> voltage regulator used with Intel/Marvell PXA27x SoCs.
> 
> The chip provides one programmable core buck converter (core-buck,
> 0.85 V to 1.60 V in 50 mV steps) and two fixed LDO outputs (ldo1 at
> 1.1 V and ldo2 at 1.3 V). Also add a MAINTAINERS entry covering the
> binding and driver.

Drop last sentence, pretty pointless to explain what you did here.
Especially if it is not correct - you should not add here maintainer
entry for driver because driver does not even exist.


> 
> Signed-off-by: Xingjian Du <xingjian.du97@gmail.com>
> ---
>  .../bindings/regulator/isil,isl6271a.yaml          | 74 ++++++++++++++++++++++
>  MAINTAINERS                                        |  7 ++
>  2 files changed, 81 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> new file mode 100644
> index 000000000..9f344a7f1
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/regulator/isil,isl6271a.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Intersil ISL6271A Voltage Regulator
> +
> +maintainers:
> +  - Xingjian Du <xingjian.du97@gmail.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

> +  The Intersil ISL6271A is a single-phase buck regulator with two fixed LDOs
> +  intended for Intel XScale PXA27x core voltage scaling over I2C.
> +
> +properties:
> +  compatible:
> +    const: isil,isl6271a
> +
> +  reg:
> +    maxItems: 1
> +
> +  regulators:
> +    type: object
> +    additionalProperties: false
> +
> +    properties:
> +      core-buck:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Core buck converter (0.85 V to 1.60 V in 50 mV steps).
> +
> +      ldo1:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Fixed 1.1 V LDO regulator.
> +
> +      ldo2:
> +        type: object
> +        $ref: regulator.yaml#
> +        unevaluatedProperties: false
> +        description: Fixed 1.3 V LDO regulator.
> +
> +required:
> +  - compatible
> +  - reg
> +  - regulators
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        pmic@c {
> +            compatible = "isil,isl6271a";
> +            reg = <0x0c>;
> +
> +            regulators {
> +                core-buck {
> +                    regulator-name = "vcc_core";
> +                    regulator-min-microvolt = <850000>;
> +                    regulator-max-microvolt = <1600000>;
> +                    regulator-always-on;
> +                    regulator-boot-on;
> +                };
> +            };
> +        };
> +    };
> +...
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccac..5c80195c8 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14101,6 +14101,13 @@ L:	linux-iio@vger.kernel.org
>  F:	Documentation/devicetree/bindings/counter/interrupt-counter.yaml
>  F:	drivers/counter/interrupt-cnt.c
>  
> +INTERSIL ISL6271A VOLTAGE REGULATOR
> +M:	Xingjian Du <xingjian.du97@gmail.com>
> +L:	linux-kernel@vger.kernel.org

No need to mention LKML. That's completely redundant.

> +S:	Maintained
> +F:	Documentation/devicetree/bindings/regulator/isil,isl6271a.yaml
> +F:	drivers/regulator/isl6271a-regulator.c

Path does not exist.


Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
