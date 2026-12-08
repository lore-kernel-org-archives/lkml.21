Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755359;
	b=37HPzjtoGckst5rewo1IvFGnoMB8Nojws/KR00AHaQtgbmTZ3nQ7eoXxP1Fv3PnzBb0b
	 PJ1G+oc6oRTPUYCIUn48a7TEmzdYTU/we1G9Pb94tUeq7tv6Yoxw1ILQLQ7tcMXpnAc/L
	 68ACgYuaXM1jQiv07v3Za49oojUwe4OqDetL7n/YTYwD7W71O8KIt/DRfDWqVPUlMgNan
	 g+6QR/0BLNoEpm8/xMCDpmSd7ccUj+IPBxSCEOBflpekk1qPHmv8zCq4nKG01i2fU4BlJ
	 OZEaW/rhvhEGvuFfq1wrHPo6wlR9BGO+oS5HrdrWdMKFpfrf5V/akI2i3QsRjlDHEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755359;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OkaMXkc655vOfI3rJfLf06Iqf8HGYDYH+IeGsddnosk=;
	b=4srW4mvtH4rF0fxtxE+gMdGOoVslBdyqf6RVbT41MQ6jmLwja1xWBmYlW07t6Sm85qCZ
	 Dch/fYriqkCus6KKd2ophUm3zeVxGeSH95UBiWA3ej1HpwFFeTeWGvjVevA8zdW0oOezm
	 3kTloGNM+s9j4LTnX1B8gABekamvNOtMTwQih07tzpENCI/AZkTlXA2nZth9fOCuEDoUR
	 fkTr20xkbz8aKrRtM7cyIxvm+sj1Srj63iIdSz4O5I1FODeGtuXq7PbxXyELBuftKQhhk
	 tiWDQfr/ybtyAWE/TmMNbd8HuDx1Jpy5RZLZX7iAI1XlkM37TGf5/qMbf/iZ/B8HlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8vMZjU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9042606A6A7;
	Tue,  8 Dec 2026 18:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8vMZjU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C471F00936;
	Tue,  8 Dec 2026 18:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755359;
	bh=OkaMXkc655vOfI3rJfLf06Iqf8HGYDYH+IeGsddnosk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V8vMZjU0hsWHltELs9RBnl//OW4xBuGmaVv16dcaJFLEnlEaZjuF5UMOPw4wFW+jN
	 bzh+3PtrCfapENZVT9hNfvmAQmjuKvHNpeLWGnqr7DvlGUo3oSZ/8vO9l0JJWQPT18
	 BBf8+6krIgsfBoJ9RBd1vZxjBdfDAcyJohsgmyKqRlFL1vpur0M23p47lCXI0FDxs9
	 oo9tbppG/jhIzdJkT4/ABclOAZV839oVLvZYP5PygW4zfZYajCOekV11tT9tJ74OGU
	 IjjixINvnqMqcGKum9lXJscKeakAInO7YaDR+l+QpEa89pL+6y480msm7GhcIiXLXb
	 /UVpoNJSy12gQ==
Date: Tue, 8 Dec 2026 18:42:33 +0000
From: Conor Dooley <conor@kernel.org>
To: Kory Maincent <kory.maincent@bootlin.com>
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
Message-ID: <20261208-algebra-baguette-e2e9580ff8eb@spud>
References: <20261207-feat_tps23861-v2-0-56cd36af4767@bootlin.com>
 <20261207-feat_tps23861-v2-1-56cd36af4767@bootlin.com>
 <20261207-decipher-canola-d46222fee34b@spud>
 <70162626-6571-4c6d-857c-b64a6d377216@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="p6AS7yPNkxatfxmz"
Content-Disposition: inline
In-Reply-To: <70162626-6571-4c6d-857c-b64a6d377216@bootlin.com>

--p6AS7yPNkxatfxmz
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 10:54:03AM +0100, Kory Maincent wrote:
>=20
>=20
> On 12/7/26 20:29, Conor Dooley wrote:
> > On Mon, Dec 07, 2026 at 02:08:43PM +0100, Kory Maincent (AddSecure) wro=
te:
> > > The TPS23881 takes a 3.3V power supply on VDD and a 54V supply on VPW=
R.
> > > Document the VDD and VPWR supply properties.
> > >=20
> > > Signed-off-by: Kory Maincent (AddSecure) <kory.maincent@bootlin.com>
> > > ---
> > > Change in v2:
> > > - Extend the vpwr supply description
> > > - Modify the vpwr supply devicetree example.
> > > ---
> > >   .../devicetree/bindings/net/pse-pd/ti,tps23881.yaml     | 17 ++++++=
+++++++++--
> > >   1 file changed, 15 insertions(+), 2 deletions(-)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881=
=2Eyaml b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > index 0b3803f647b7b..0c7427335c988 100644
> > > --- a/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > +++ b/Documentation/devicetree/bindings/net/pse-pd/ti,tps23881.yaml
> > > @@ -30,6 +30,18 @@ properties:
> > >     reset-gpios:
> > >       maxItems: 1
> > > +  vdd-supply:
> > > +    description: Regulator that provides 3.3V VDD power supply.
> > > +
> > > +  vpwr-supply:
> > > +    description: |
> > > +      Regulator that provides 54V VPWR power supply. This supply pow=
ers
> > > +      the controller and is also the source of the power delivered t=
o the
> > > +      PSE PIs, therefore the vpwr-supply property of the PIs referen=
ces
> > > +      the same regulator. This is why the same vpwr naming is used.
> > > +      Describe the supply both at the controller and PSE PI levels to
> > > +      keep the power topology explicit.
> >=20
> > If these are channels of the same device, does it not make sense to drop
> > it from the child nodes?
> >=20
> > Or is the device re-exporting the supply to external devices connected
> > to the channels/is the supply also attached to the external devices
> > connected to the channels.
> >=20
> > I dunno what PSE PI so I cannot tell, but I don't think connecting it in
> > both places is the correct topology unless there are independent
> > connections to the channel and parent.
>=20
> The PSE PI (Power Interface) is the RJ45 port.
> The VPWR is wired to the TPS23861 and to all the PIs, so I think it's how=
 we
> should describe it.
>=20
> Here is how the datasheet describes it:
>=20
> VPWR-----+----------------+-----------+
> VDD---+  |                |           |
>       |  |                |           |
> +-----+--+-----+          |           |  +--------------+
> |              |Drain1    |           +--+  RJ45 Port 1 |

In that case,
Acked-by: Conor Dooley <conor.dooley@microchip.com>

> |  TPS23861    +-------------------------+    (PI 1)    |
> |              |          |              +--------------+
> |              |          +---+---+
> |              |              |   |      +--------------+
> |              |Drain2        |   +------+  RJ45 Port 2 |
> |              +-------------------------+    (PI 2)    |
> |              |              |          +--------------+
> |              |              |
> |              |              |          +--------------+
> |              |Drain n       +----------+  RJ45 Port n |
> |              +-------------------------+    (Pi n)    |
> +--------------+                         +--------------+
>=20
> --=20
> K=F6ry Maincent, Bootlin
> Embedded Linux and kernel engineering
> https://bootlin.com
>=20

--p6AS7yPNkxatfxmz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhPmQAKCRB4tDGHoIJi
0rzLAPwNmehtjU/gNw40APhkkX0xOo/E4XYfl1wFN05UPQtvEwEAwgPfDsP9lgP4
W64Ky5+YxW+H8EUdLZM1m1/2YGYh1gc=
=4BVE
-----END PGP SIGNATURE-----

--p6AS7yPNkxatfxmz--
