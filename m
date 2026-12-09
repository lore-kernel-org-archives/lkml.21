Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839217;
	b=2CnrCURpIGN7tHRaqSy/CSXMFHtAy+FfNrSo/qWPxefepZtOsICjYf+SpRSKeVXK2Z6d
	 bYV3JNQupbuAQrIJNzt05ML1DTkDNVd7DWS3HQc5Z3HfOqS5Z4z0FOv5WMiXsrdl3ClnH
	 ujFVrl5ilPOb/yLGiS+b0bSjYOTKfruN2TYRqAdOkkQLy86KdHYH7QbG8ADPSbF4x82/R
	 9ksRMX9Glek2XOSQHaWsk9nxd4mXCHAMpGbYqCztPW6rfgNRZslz/rOjX7nKG67QAYETa
	 zz4MKjc86Wtf763wRUO/6GzRNdNH4+5us0gx5T4AmF5vkx/ZEY/v82RbRfE8kBy8uNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839217;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=C+WlD8BbHo2KqAwdYyK0mtNpwqhwYIwF6RK9z7x9tBo=;
	b=h5s9sga8g4Pr0BIySSt+30vmdwrZ7Q4e7uI6DXKSin9DRWIsvMXMJdSKY1bVs+LDJ1Eg
	 FZaeQ9Xvv3rNCDMNCgemlTpK8XiTkY0kCvtHShX91eADSoGWnO4XrghOUHdw9nRegIdmb
	 GDd1yq9Uyx+XTYuJYN4YTFe6Q3je2NdVCcsGwlNahNUQeVOIg7tPCABi1nqSvaBJ4rFEs
	 R8zpC13nHg9svtYIkzzUBQ0AIWtWlwD/KxpNk7sxZNXNawL6ZKsIb48nRBKptvWwljboc
	 6Abc0Kqy5u2sqPw9IHnW1CV8B2jMGKghl9Lm6U5wHwYsXaBdFA2LgTSBa+JvKNUMKTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5TIG8pT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF00F606A327;
	Wed,  9 Dec 2026 18:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5TIG8pT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B3B1F00936;
	Wed,  9 Dec 2026 18:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839217;
	bh=C+WlD8BbHo2KqAwdYyK0mtNpwqhwYIwF6RK9z7x9tBo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O5TIG8pTa9RneeA2/+Hncx7s6i1M0wBacBHyFn5RaOJ+631afkbMpBHIAZQG8Znn9
	 BwgOiJ685bt59gB1nUlRQYxCEZLxHawtIkO2Q65FnsUI1Y6PbpaheBVPDBghRvlVox
	 Wf8m4z6Sg8Ekeg6v1NqGanh/kyRNA/S92Z8BHGWza7oVvLWtMGGkJn88BJ8q/aEEvs
	 uJpuicNjng89FuFYrsy+0UaXyUi4IyEJFyL0KiDVP6CKx8GHaeYMT6ZGTDsUtUiuJi
	 EzEuuM4gvQ1Z445J6quR+n4PcAMGByrqPNVoK1+pyhB2MQSScGtnc/kZBRZhFeRQFE
	 lc2KkTnJOydfg==
Date: Wed, 9 Dec 2026 18:00:12 +0000
From: Conor Dooley <conor@kernel.org>
To: =?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jun Chang <jun.chang@metanoia-comm.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Randolph Sheng-Kai =?utf-8?B?TGluKOael+iBluWHsSk=?= <randolph@andestech.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: reset: add Metanoia MT2824
Message-ID: <20261209-uncut-elevator-f482e135e013@spud>
References: <20261209-mt2824-reset-v1-0-7cf101ce9e1b@bootlin.com>
 <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="1JSEL1JwJCznF/4r"
Content-Disposition: inline
In-Reply-To: <20261209-mt2824-reset-v1-1-7cf101ce9e1b@bootlin.com>

--1JSEL1JwJCznF/4r
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 04:28:50PM +0100, Beno=EEt Monin wrote:
> Document the reset block found in the Metanoia MT2824 SoC.
>=20
> Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
> Signed-off-by: Beno=EEt Monin <benoit.monin@bootlin.com>
> ---
>  .../bindings/reset/metanoia,mt2824-reset.yaml      | 40 ++++++++++++++++=
++++++
>  1 file changed, 40 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/reset/metanoia,mt2824-rese=
t.yaml b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> new file mode 100644
> index 000000000000..a1cbc0829927
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/reset/metanoia,mt2824-reset.yaml
> @@ -0,0 +1,40 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/reset/metanoia,mt2824-reset.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Metanoia Reset Controller
> +
> +maintainers:
> +  - Jun Chang <jun.chang@metanoia-comm.com>
> +
> +description: |
> +  The Metanoia MT2824 reset controller provides two reset functions:
> +  a system reset request, used to reboot the SoC, and the individual
> +  reset lines of the on-chip controllers.
> +
> +properties:
> +  compatible:
> +    const: metanoia,mt2824-reset
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#reset-cells":
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#reset-cells"
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    reset-controller@10000000 {
> +        compatible =3D "metanoia,mt2824-reset";
> +        reg =3D <0x10000000 0x20>;

Suspect region size. Please provide a relatively clean soc dts where I
can see this in use, that demonstrates that this should not actual be a
syscon.

Thanks,
Conor.

> +        #reset-cells =3D <1>;
> +    };
>=20
> --=20
> 2.56.1
>=20

--1JSEL1JwJCznF/4r
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmXLAAKCRB4tDGHoIJi
0hJKAP4jd9pYj8UZ6aLS5q0eREM1dp24BzvMipvQAOB5BmxkbQD/XV4+o4fVFigO
DMcE3iGl7bVTdX8I6TPS5t8C+OcRNQY=
=cKXo
-----END PGP SIGNATURE-----

--1JSEL1JwJCznF/4r--
