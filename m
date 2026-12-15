Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362494;
	b=nnoDbM72/CpyCEEjqyrADX+vGwGFeyJNg+uOYtkyQWq6C7SKmeIMoVYHNRP9mqIlu1Qx
	 AUxUoWoZBAG/CgYeNDtiIbnLbFtLM7Qoa6iMxEC6ugt7L1IlgEHvZsg7Wy/5RT6L5e2kE
	 Ai1B5lsc3g6L3iS81B0zM+LSfZfn4ri2GOnQnuqoipyR/aCJXfzpUS0QNHEekJ8GfzPkQ
	 jiRtkl8IUxWVLdpw16qQcWQg7qFpQLBDQlKJ2lAHkrjkjjnY7WfKK6caZeup0qo491x0H
	 H2qGc2ZxnbYeY3J5OxTGBggfoFhbJ0RuNnM4BuwVoCZk8z1q3nF3r2Kb+6g7i6Mcm3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=845cTtzBhpmD7oj+qI/uLbDGWRTmGjL+bK4PM0aFfsI=;
	b=J0gc+rl7DlTceYbf0/3/4/XyaVjBWOWTXba9YUfWwHwjjxsi5sPq3yUpovf3tjBtvel6
	 O0iJpWazLEI7n2HRW4HmjB2jcxTeucUzEqvQNEjMephsmZq6zhaL/DsmV8VV4/Aj1/360
	 e9xtoc0GlOcm9RRcNYTuQavQNe3bfVimkn+BXzi14YNUZeBUl9ahH2ofsSJzbk7AzvzZx
	 jBZg5Gk9wdGM7OmoQ7PkAQP3wXxx3f3BCqTg9NMfYraDWAVqG8+RM1EbQD9ADPmXa5dCr
	 QrVO0upWZdOZdB2vzSauhB7q4aZhOU1Olfz1n3TiAb9dd4rmUadL+G9g6mH28hBjcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUGArkKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8919E606A31D;
	Tue, 15 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUGArkKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2EB81F00936;
	Tue, 15 Dec 2026 19:21:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362494;
	bh=845cTtzBhpmD7oj+qI/uLbDGWRTmGjL+bK4PM0aFfsI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VUGArkKY/D/Bs9Lfo6GqgjImrrIrLlLlLaODxBlELPH51RAnvFOLRGgbxlNXwQ1S6
	 sMOHZjTj89VPxwWdvhrseLWtyPJs5y8Cd+qdr334vnv8I5oxO1I9T38zOqnunhoDNF
	 eHxF4c2MwQzI0D6BqSx19O/DVz/lUPp/R6Kmg1shf0BCQLpb8RChlbzKwezBKCdQEw
	 VwwnbbAizgglOfPBqowOc80wlu17gumveFTOZblfNTT1czMtz2RZTCL5n72TlO59UA
	 vaymLfQLr+tdVn10A4plt7tucC8WzEKcjCsdX0sl62XQy9wBVNjLtSJQJNVxcUsA4q
	 NGBpNIzN3K5fg==
Date: Tue, 15 Dec 2026 19:21:28 +0000
From: Conor Dooley <conor@kernel.org>
To: Michal Gorlas <michal.gorlas@9elements.com>
Cc: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/5] dt-bindings: reset: add HPE GXP reset
 controller
Message-ID: <20261215-modify-reward-0a509c68da6e@spud>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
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
	protocol="application/pgp-signature"; boundary="z2rHXPuSAUyJOTP6"
Content-Disposition: inline
In-Reply-To: <20261215-umac-v3-1-8197af91cffb@9elements.com>

--z2rHXPuSAUyJOTP6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
> Add bindings for the HPE GXP SoC reset controller. Consists
> of a single register which holds one reset line per bit. A
> line is asserted while its bit is set.
>=20
> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
> ---
>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++=
++++++
>  1 file changed, 40 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b=
/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> new file mode 100644
> index 000000000000..715e26f8fe41
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> @@ -0,0 +1,40 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HPE GXP Reset controller
> +
> +maintainers:
> +  - Michal Gorlas <michal.gorlas@9elements.com>
> +
> +description: |
> +  Reset controller of the HPE GXP SoC. The register holds one reset
> +  line per bit. A line is asserted while the bit is set.
> +
> +properties:
> +  compatible:
> +    const: hpe,gxp-reset
> +
> +  reg:
> +    maxItems: 1
> +
> +  '#reset-cells':
> +    const: 1
> +    description: Bit number of the reset line.
> +
> +required:
> +  - compatible
> +  - reg
> +  - '#reset-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    reset-controller@c00000c0 {
> +        compatible =3D "hpe,gxp-reset";
> +        reg =3D <0xc00000c0 0x4>;

Highly suspect offset and size, sounds like something that is actually
part of a syscon register region that you are neglecting to fully
document.

> +        #reset-cells =3D <1>;
> +    };
>=20
> --=20
> 2.56.0
>=20

--z2rHXPuSAUyJOTP6
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGTOAAKCRB4tDGHoIJi
0oVwAQCboi2DKqvXy2tu3DeCJBUwLRwkdlJ5XESD3MGia6oXGAD9HklQQfm8LdzX
VfncZiXo+gp7mNq6UZhgJdlxf0rKxAI=
=cNVA
-----END PGP SIGNATURE-----

--z2rHXPuSAUyJOTP6--
