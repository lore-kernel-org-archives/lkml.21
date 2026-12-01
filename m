Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148808;
	b=D1CkEhf8yrGliu7jXhznKbENaAkZhxnt7a7wDFCjHo7814h2koa4+Pe7AlHLH/rIQ18+
	 kvXP1auD2F5vkU+Fb3SPmtxT1UglQa4pGXN715xDOuuXQPEydU84LXAt2TZgx/wwCBuJ/
	 ePjBXGzCipp7HgnwSS0JkVdvN5kt5RvgUJVqwiy1Ruu1b+rmZ3qkTDh9QeVCSc5dMIAd4
	 GbN5R8qZZgKJA5FAlrgZJzdT7UiLDNBkRR7ooSiAy3KXnCjUENKTRCQ7qZJ8yu1UDKMh0
	 37O02uM/yiEqAH2EKAAeUjUzWwLjDVPBZajKP91kHNn5L3aD6NEt/1qtnOgndtEjJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148808;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PLygvvVEjB+mUr3KyL5mNMMqAMP2Z8oCF9sdpoDtDVQ=;
	b=Lo5tE0bgFsNSkQI3TUqle8MbuNabuALJA6y9JmIxHNFiBHoK6Ve3tZ+zOcEGVzu3TgHa
	 6+aCCJxep18xTUyWLi7eDaTYhEHOdS91vnfQW8W4Wsx2yypdLY54sO9QA9p7LuXRicgUz
	 nQu0ZfftdND28CUKYKHYTb6/vKQq9BMxDs/wATm1Ka03F/Xmznd8sphYseA9VjB+5ClhK
	 V2azo0Wa6+u9wnabvwBP9gJ2FRGoe1YWfza800cch6PvT2SEo27LKu0ZfYmue9X0L/JGm
	 EEbV0f4DNmJrOsfv7AacDC3hemb/zAmBEK7E35TN3yTAuIdPmz2XS1QheqYLCkoP8+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chQsJseI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0827C606A31A;
	Tue,  1 Dec 2026 18:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chQsJseI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C543A1F00898;
	Tue,  1 Dec 2026 18:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148807;
	bh=PLygvvVEjB+mUr3KyL5mNMMqAMP2Z8oCF9sdpoDtDVQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=chQsJseI/yPn97+tYP5wJu3cj5epoMAdL7ckL/y1iGFTGt4ba/BRxT2JwZ0/M/VhD
	 /3UDwCa1mT1Bon4pmuS1RyKYgwjDgTA7jjSmcclw5I04haRKkoMYzq8SztwVZfPkr0
	 0Wzm6dwQ1QxnZ5/MHGtlc6f48C1tvbQorJpZrOSaHmSsgfYphHCaeznJd9KPXLWvs9
	 8nLXujfnydl8sH0bWne/2apdpDlYoepGGt/27OghiWRq5N/qjb9y+53ftavnC3topn
	 BNEjTnZcJEPYfhus4lltAn22ihebIe6XLi4Irhzmlj6IwWcUqdR16zwQT6cLbkDZ7L
	 N10AVfeCYC4/g==
Date: Tue, 1 Dec 2026 18:13:23 +0000
From: Conor Dooley <conor@kernel.org>
To: Charles Perry <charles.perry@microchip.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Romain Caritey <romain.caritey@microchip.com>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller: document
 Microchip PIC64-HPSC/HX NVM intc
Message-ID: <20261201-civil-scrap-ac3460e2623c@spud>
References: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
 <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-1-e87ed786dc1b@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="AN1FvCT+igARDRkM"
Content-Disposition: inline
In-Reply-To: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-1-e87ed786dc1b@microchip.com>

--AN1FvCT+igARDRkM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 11:06:26AM -0500, Charles Perry wrote:
> Microchip PIC64-HPSC features 4 NVM subsystems, each composed of a NAND,
> xSPI and pflash controller. PIC64-HX features 2 NVM subsystems, each
> composed of the same controllers as for PIC64-HPSC, with the addition of =
an
> eMMC/SD controller.
>=20
> For each of these SoCs, the interrupts of each of the NAND, xSPI and
> eMMC/SD controllers go through a local NVM interrupt controller which then
> connects to the APLIC.
>=20
> Document PIC64-HPSC/HX NVM interrupt controller.
>=20
> Signed-off-by: Charles Perry <charles.perry@microchip.com>
> ---
>  .../microchip,pic64hpsc-nvm-intc.yaml              | 59 ++++++++++++++++=
++++++
>  1 file changed, 59 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/micro=
chip,pic64hpsc-nvm-intc.yaml b/Documentation/devicetree/bindings/interrupt-=
controller/microchip,pic64hpsc-nvm-intc.yaml
> new file mode 100644
> index 000000000000..3c5241a6724f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/interrupt-controller/microchip,pi=
c64hpsc-nvm-intc.yaml
> @@ -0,0 +1,59 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/interrupt-controller/microchip,pic64h=
psc-nvm-intc.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Microchip PIC64-HPSC/HX NVM interrupt controller
> +
> +maintainers:
> +  - Charles Perry <charles.perry@microchip.com>
> +
> +description:
> +  The PIC64-HPSC/HX NVM interrupt controller is an on-chip controller th=
at
> +  aggregates interrupts from the xSPI, NAND and eMMC/SD controllers.
> +
> +properties:
> +  compatible:
> +    oneOf:
> +      - const: microchip,pic64hpsc-nvm-intc
> +      - items:
> +          - const: microchip,pic64hx-nvm-intc
> +          - const: microchip,pic64hpsc-nvm-intc
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"

Is this block actually unclocked? Otherwise, it seems fine to me.

Cheers,
Conor.

> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    bus {
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        nvm_intc: interrupt-controller@4001c020000 {
> +            compatible =3D "microchip,pic64hpsc-nvm-intc";
> +            reg =3D <0x400 0x1c020000 0x0 0x518>;
> +            interrupts =3D <80 IRQ_TYPE_LEVEL_HIGH>;
> +            interrupt-controller;
> +            #interrupt-cells =3D <1>;
> +        };
> +    };
>=20
> --=20
> 2.53.0
>=20
>=20

--AN1FvCT+igARDRkM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaw8OQAAKCRB4tDGHoIJi
0vaYAP4/NKbv4lfUrK8B8BkPJx06sOQ3+DslkrB77Yi72GUQwgEA/HZodFWKCH3e
xpV8jwqe8bk+e4jEZXkXJKQXFNXfyAI=
=1S3Z
-----END PGP SIGNATURE-----

--AN1FvCT+igARDRkM--
