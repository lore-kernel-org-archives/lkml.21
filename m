Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671746;
	b=n6QF7nP3/gst0SOwULzL5YoO1Xn2F0KUUHJtGC2YO4IHE3cWxkBE/WBwOEcExjocLKWe
	 Tv5//gLFtj1G+NIxQzcVDkeccYlotKKa+vhM6qJ9HaUmI40l5S6XwhOd+D2W9NKqmMQBP
	 LsLbeeW3OG6ut+V+D0JecAOtF9UR6UXnJ5oK6ORuyl5+eXl6+8zJY8awWoKMnSzb64DLO
	 1L8NxUr81Uu4pL7MHQ71wfC6gce16jP3hzo31wo6Yc81QWtwm3gK2dQ81PE1LpZTibAj5
	 0MBoWlsla+B4/vWkn1zQ5OhDtuNbFWPslx3RjnHOKJI6mhrRZvd4DARI3/IOpwrExtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671746;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/5TlDkQkza4j67RyO/X17WLdbveo0tAG1I7Nk2FVW38=;
	b=0KmK51uny3JVg/VYwHVduzSgcFtaM/Ws2soZUEQjmwcwOqToYMBliExMm44AwZrGecFu
	 ajm15Kz5WQqbYdh2J+yGhQyJ+NiMbTK5wsSaJA+N4y/0MxbeFWe1Cz2RVyP/if+os5Qrv
	 P8k7Cv/jxHprvETD88AY9wKm9MDnz30lZfr7dGeO6PYTWRi/c3hE8Ui3/cKiHx90DQJVF
	 SoagSSvRDTtYVg1X2NJH+2dJ5pNXusot9r0TiHJqok3N3r5hlPLZQ9cTqycRWA7YiJepE
	 JikusNEXoXHr2vnYdIprg3j/5rFTCntCOmh4wjsX8HIfcxooraJOEOk/Vja7uv18Vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub8dHns9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB2F606A33F;
	Mon,  7 Dec 2026 19:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ub8dHns9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620C01F0093B;
	Mon,  7 Dec 2026 19:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671745;
	bh=/5TlDkQkza4j67RyO/X17WLdbveo0tAG1I7Nk2FVW38=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ub8dHns94Q/Mfb5LUJ5dNR1Lq/4Q2QTw1L8o7AHWqLwhs3D6w31i6AR7bj9qw0Dqf
	 y5dBiRt9TjKnOXljv3n0ygCHPScOyRuBoM8s3BtApgYtN6iNJoUUOwMsTtZtvsImZQ
	 x1PJuc8y++NHiQhGiZTdl+K+L8dS7TF/eomiRDbDnVWL/VSRq7LqU5BV9zT9QhKBMQ
	 C/MqItGx6uqcKNPQZVAMoW4iHiHomeXKyD0pxaCvniosY1VuEH0MQyHyWyNjYabyTb
	 Q380B/uxGgcnxSTdpztVQK4+4DeZNVHPeJoz34EBrbbWcSixGLB31pchiyBbaKNsYO
	 0m0OB0y1phK2g==
Date: Mon, 7 Dec 2026 19:29:00 +0000
From: Conor Dooley <conor@kernel.org>
To: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, roman@damex.org,
	maxime.chevallier@bootlin.com,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Phil.Edworthy@addsecure.com, devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/8] dt-bindings: pse-pd: ti,tps23881: Add
 VDD and VPWR regulator supply
Message-ID: <20261207-decipher-canola-d46222fee34b@spud>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
 <20261207-feat_tps23861-v2-1-56cd36af4767@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="9+UU3XM+2H4+oN+T"
Content-Disposition: inline
In-Reply-To: <20261207-feat_tps23861-v2-1-56cd36af4767@bootlin.com>

--9+UU3XM+2H4+oN+T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 02:08:43PM +0100, Kory Maincent (AddSecure) wrote:
> The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPWR.
> Document the VDD and VPWR supply properties.
>=20
> Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> ---
> Change in v2:
> - Extend the vpwr supply description
> - Modify the vpwr supply devicetree example.
> ---
>  .../devicetree/bindings/net/pse-pd/ti,tps23881.yaml     | 17 +++++++++++=
++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yam=
l b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> index 0b3803f647b7b..0c7427335c988 100644
> --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> @@ -30,6 +30,18 @@ properties:
>    reset-gpios:
>      maxItems: 1
> =20
> +  vdd-supply:
> +    description: Regulator that provides 3.3V VDD power supply.
> +
> +  vpwr-supply:
> +    description: |
> +      Regulator that provides 54V VPWR power supply. This supply powers
> +      the controller and is also the source of the power delivered to the
> +      PSE PIs, therefore the vpwr-supply property of the PIs references
> +      the same regulator. This is why the same vpwr naming is used.
> +      Describe the supply both at the controller and PSE PI levels to
> +      keep the power topology explicit.

If these are channels of the same device, does it not make sense to drop
it from the child nodes?

Or is the device re-exporting the supply to external devices connected
to the channels/is the supply also attached to the external devices
connected to the channels.

I dunno what PSE PI so I cannot tell, but I don't think connecting it in
both places is the correct topology unless there are independent
connections to the channel and parent.

> +
>    channels:
>      description: |
>        Defines the 8 physical delivery channels on the controller that can
> @@ -83,6 +95,7 @@ examples:
>          reg =3D <0x20>;
>          interrupts =3D <8 IRQ_TYPE_LEVEL_HIGH>;
>          interrupt-parent =3D <&gpiog>;
> +        vpwr-supply =3D <&vpwr>;
> =20
>          channels {
>            #address-cells =3D <1>;
> @@ -111,7 +124,7 @@ examples:
>              pairset-names =3D "alternative-a", "alternative-b";
>              pairsets =3D <&phys0>, <&phys1>;
>              polarity-supported =3D "MDI", "S";
> -            vpwr-supply =3D <&vpwr1>;
> +            vpwr-supply =3D <&vpwr>;
>            };
> =20
>            pse_pi1: pse-pi@1 {
> @@ -120,7 +133,7 @@ examples:
>              pairset-names =3D "alternative-a";
>              pairsets =3D <&phys2>;
>              polarity-supported =3D "MDI";
> -            vpwr-supply =3D <&vpwr2>;
> +            vpwr-supply =3D <&vpwr>;
>            };
>          };
>        };
>=20
> --=20
> 2.43.0
>=20

--9+UU3XM+2H4+oN+T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcI/AAKCRB4tDGHoIJi
0g/SAQDkb1qKpitphd8lnVZ1nZYMCP5EWfD8uAF0HDiL15ZdxwD/eG5CAD1spPl3
PNyMBJRpta+2UGo41jSPqKnFXFj9dA8=
=I8pM
-----END PGP SIGNATURE-----

--9+UU3XM+2H4+oN+T--
