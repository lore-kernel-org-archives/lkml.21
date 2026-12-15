Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377766;
	b=4PDQiLoGWPoaP6ZziJjkPxaS7o8PNVrvZmu7OgpSPp3b7ZDyw+rJtF7eRIPmmhg8hcL+
	 h90rj9RUtOkJhWW3rxtS+xlP1Kx8IdKFQ5HZiwydFDGw/A4cogc2zdm3nOwVxjMbjMlA0
	 QhQTwmkfU+ZBNywP/S1/b8wlCZubx8x1w/aXxqGuoKjjVV4iZnFde/i0IGDpSlbYumFs7
	 jQjTKVeeRTTQTqW8C6jHNTwWhSXJszmaXPx4Ps3uPFzbMg1kc6G44cW/vpgyodJT60ijL
	 6KixrP+yOTGxVjyOYX1MOZyGDB/tNgs+7ldjp6TJtCsThAcEyi9itmatsgHQn4icraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377766;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CpopypPa181ouhIJSte+pOAUY108U8CN+1l/XHOsi4o=;
	b=MkLntfrluuKPjbtHKN+btQ5NWlWYNN39Al4yxf09QDb7YQg+f2LHx8AOm700PqZnBlPW
	 7YK91FEADhSI//UN+JB9o1ZcHwQIqR7aOKAc+olHLlA6E80ieYqhZynbWTfAFwjamG2CT
	 vRbbvXEZp6xeaIPrqDu0hH/r5H0vIC+cdcz+0Zygen0KXlocBb3rq+9VgxKSSLDUHu6ie
	 SfDTPzsft+ClALKnx9STmIUx0lwjTr162tyvqfBu6londuQa6OzvRaBEkIUAZXBjI7PAo
	 mdCWspMZb553WF7SjtmssPApmHDZjx4bH9Ho+naCoq2/WfG3jxKnd3pCUY2a4gLqWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQXCcJ7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B305606A31D;
	Tue, 15 Dec 2026 23:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQXCcJ7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28CDB1F00936;
	Tue, 15 Dec 2026 23:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377765;
	bh=CpopypPa181ouhIJSte+pOAUY108U8CN+1l/XHOsi4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GQXCcJ7uxaI9SS2ecxTANWb+z4F6mheKfKfMc2IrGZXghHwOVkMYZenGNyIsnea5G
	 Gr6PXmuaQpvLluVbW8pjOsfXnCX9JIn6NAJz5mFa02GkN9sdeWq2DeMzwJD/IMjGus
	 4lqAS67Nz8CZyPt8RdU2J5X2OL/p9RaivxoZBhWgGz8IwxzhUdsa6HOxTES/1VmdAD
	 0Tp8A2QzL6UqyOqHcQybKAK1T/TPckvpw9jMmgQB//3YZdM26nO2UzVVYGZhat8mZc
	 tWaUJcWTRVMBUOj0B+NBqHEtnY+cZdHh06C70YJ8N+rZvc99KOlEWZgnCsgV0Cv0SV
	 6hA6KvPHQQjow==
Date: Tue, 15 Dec 2026 23:35:59 +0000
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
Message-ID: <20261215-gazing-train-2627b7a8d0e5@spud>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-1-8197af91cffb@9elements.com>
 <20261215-modify-reward-0a509c68da6e@spud>
 <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>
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
	protocol="application/pgp-signature"; boundary="PxXPDwSMfQWKWQ+c"
Content-Disposition: inline
In-Reply-To: <DNLKJW41MC02.3HOBSABL6Z1BI@9elements.com>

--PxXPDwSMfQWKWQ+c
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 08:55:34PM +0100, Michal Gorlas wrote:
> On Tue Dec 15, 2026 at 8:21 PM CET, Conor Dooley wrote:
> > On Tue, Dec 15, 2026 at 02:56:04PM +0100, Michal Gorlas wrote:
> >> Add bindings for the HPE GXP SoC reset controller. Consists
> >> of a single register which holds one reset line per bit. A
> >> line is asserted while its bit is set.
> >>=20
> >> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
> >> ---
> >>  .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 +++++++++++++=
+++++++++
> >>  1 file changed, 40 insertions(+)
> >>=20
> >> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yam=
l b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> >> new file mode 100644
> >> index 000000000000..715e26f8fe41
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
> >> @@ -0,0 +1,40 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: HPE GXP Reset controller
> >> +
> >> +maintainers:
> >> +  - Michal Gorlas <michal.gorlas@9elements.com>
> >> +
> >> +description: |
> >> +  Reset controller of the HPE GXP SoC. The register holds one reset
> >> +  line per bit. A line is asserted while the bit is set.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    const: hpe,gxp-reset
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  '#reset-cells':
> >> +    const: 1
> >> +    description: Bit number of the reset line.
> >> +
> >> +required:
> >> +  - compatible
> >> +  - reg
> >> +  - '#reset-cells'
> >> +
> >> +additionalProperties: false
> >> +
> >> +examples:
> >> +  - |
> >> +    reset-controller@c00000c0 {
> >> +        compatible =3D "hpe,gxp-reset";
> >> +        reg =3D <0xc00000c0 0x4>;
> >
> > Highly suspect offset and size, sounds like something that is actually
> > part of a syscon register region that you are neglecting to fully
> > document.
> >
> I will ask HPE again, but AFAIK it is not part of a syscon register.

If it genuinely is a device of its own, and not part of some general
register region that starts at 0xc0000000, please note it in the commit
message so that you don't get these comments again on the next revision.
I see other devices with pretty suspect looking offsets and sizes though
in hpe-gxp.dtsi (e.g. serial at 0xe0, 0xe8, 0xf0) that are genuinely
their own devices which lends you credibility.

>=20
> >> +        #reset-cells =3D <1>;
> >> +    };
> >>=20
> >> --=20
> >> 2.56.0
> >>=20
>=20
> Best,
> Michal

--PxXPDwSMfQWKWQ+c
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayHO3wAKCRB4tDGHoIJi
0kxOAP90/fPj19Ywcx3c0M2q4vO0JbRw7DZLRTfO++PGFC4v8AEAtP8rPEU7K1fV
3etZt02+7Ffj+sXMbzT4S8oinkKwSgw=
=N6sd
-----END PGP SIGNATURE-----

--PxXPDwSMfQWKWQ+c--
