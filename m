Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362435;
	b=Ae1vo8+dx++xjPZuHlmpaYICjUmyQ99Wmi9PprjTFklXPwt7oSkQmfKhfnUnz6MHcPiY
	 YL5K0taMvQSltcizHPzLScfQG31evDpNWWJ8opeE84GC8nOVvlT5cYendXXGgS6i1dmmR
	 Zr1HiN5va89vSv1YHA7qWbTLbrctX81LDmuD+ZnRe4cXSFqHoFmxXFQBSfmsbP5B0MMGn
	 lXeYdO7b/jv+AikZ8t3+96x9Xx3yyuv5fKrVjg1x9mcVw9sZDfU7fpCjhc16BMsY0jBhR
	 hFwQ7TnWoarvQ1mhVdPe6MRs25xbYmyW2rnGGpcW5gYaSFwC26rQ11VrgpFqVaQ2K8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362435;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DMFwcOVMtWwLAeI5J1AZ9sKRPCdiJvh4M++GquNs0Js=;
	b=yOeB4gz4g12fFrSDFBWu9HOBRtyk1NX4m3LnXcFH8TXzHeWYS5kGSSiJEGxeGjrMEHD1
	 ETTnMX697SjPOwTcBRtDln11Of6gZR9uLqnK+jHfqIBnguHGenx9PncX/zBFDEyp9IOUG
	 lIsx4OwsWy4OJOmBRf/dDY5jZoIw8g/+G2dAcI8zW0A2UrLv20Pdm/qd2ZeGJLnmNpWVR
	 rqurVL2C3TgMDu3Imz+UaBwGGP4GGRlOxTJDF6IZzNfGmG5BtELrBQSEawooIn+pbGH4V
	 goe19b85DTRjJCEYQDWefBZHQHpU4gM38ZoFLuoKIDh1iOjfiX2vOIaYwWGhCl10Ivw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2GYIjDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B17606A31D;
	Tue, 15 Dec 2026 19:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2GYIjDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479191F01565;
	Tue, 15 Dec 2026 19:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362435;
	bh=DMFwcOVMtWwLAeI5J1AZ9sKRPCdiJvh4M++GquNs0Js=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2GYIjDg3qwnakgDGkJ2ZADs4o4SSNBg7hwtEu1/0+vdw2xDkbUn8tT5CYIxGmibb
	 QmhulC85rh0Hey1sdyRjaI6cnxyT9ypfSFSPSl27idzvGUayxKJ/Hxz85PAzdIn7M+
	 dD8owFX2WKv9gGcm90sFVMmPkwJP7Alr3SjpR+bCtub1B+pX29DVLHsMdbfHzWezDL
	 44akghQ2YfKAvxBDo+dTtppq+8WntW+X6l53Uk4V/pmOS7bgmMwS36RlG0DhKQ8zqQ
	 htDup+PqViLI77JBKbvWadvFN6ZKPAEx3RRRHwYUW58gE1FvZ4v0j9A/j6Nnfu4Uvq
	 kj4+enip+g85g==
Date: Tue, 15 Dec 2026 19:20:30 +0000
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
Subject: Re: [PATCH net-next v3 3/5] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <20261215-hardened-wilt-936ef44e4a49@spud>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
 <20261215-umac-v3-3-8197af91cffb@9elements.com>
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
	protocol="application/pgp-signature"; boundary="BZspwjsQEEvkqkS+"
Content-Disposition: inline
In-Reply-To: <20261215-umac-v3-3-8197af91cffb@9elements.com>

--BZspwjsQEEvkqkS+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 02:56:06PM +0100, Michal Gorlas wrote:
> From: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
>=20
> Add device tree bindings for the HPE GXP UMAC Ethernet controller and
> its associated MDIO bus. The GXP SoC is used as the BMC in HPE ProLiant
> Gen10 and Gen11 servers.
>=20
> The GXP includes two UMAC Ethernet controllers:
> - One connected to an external PHY for dedicated BMC management
> - One using NC-SI for sideband communication with the host NIC
>=20
> The UMAC reaches an external SGMII PHY through an internal SGMII PCS,
> accessed through a Clause 22 register on a UMAC MDIO bus.
>=20
> The PCS sits on the NC-SI UMAC's MDIO bus, which shares that UMAC's reset.
>=20
> Signed-off-by: Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> Co-developed-by: Michal Gorlas <michal.gorlas@9elements.com>
> Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
> ---
>  .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 156 +++++++++++++++=
++++++
>  1 file changed, 156 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Do=
cumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 000000000000..9cde099faaea
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,156 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/hpe,gxp-umac.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: HPE GXP UMAC Ethernet Controller
> +
> +maintainers:
> +  - Marcello Sylvester Bauer <marcello.bauer@9elements.com>
> +
> +description:
> +  The HPE GXP SoC includes two UMAC ethernet controllers for BMC
> +  network connectivity. One is typically connected to an external
> +  Marvell PHY for dedicated management and the other uses NCSI
> +  for sideband communication with the host NIC.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +  - if:
> +      required:
> +        - use-ncsi
> +    then:
> +      properties:
> +        phy-mode: false
> +        phy-handle: false
> +        pcs-handle: false
> +    else:
> +      required:
> +        - phy-mode
> +        - phy-handle
> +        - pcs-handle

Please move this allOf down the bottom, before the example. Only when
something is just doing an include does the allOf appear at the top of
the file.

> +
> +properties:
> +  compatible:
> +    const: hpe,gxp-umac
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  resets:

No clocks?

> +    maxItems: 1
> +    description:
> +      Reset line of the UMAC block. The line also includes UMAC's MDIO c=
ontroller.
> +
> +  phy-handle:
> +    description: Reference to the external PHY
> +
> +  phy-mode:
> +    const: sgmii
> +
> +  phy-connection-type: false
> +
> +  fixed-link: false
> +
> +  managed: false
> +
> +  pcs-handle:
> +    maxItems: 1
> +    description: Phandle to the internal SGMII PCS
> +
> +  use-ncsi:

Missing a vendor prefix.

pw-bot: changes-requested

Cheers,
Conor.

> +    type: boolean
> +    description:
> +      Whether the device should use NCSI. Only one of the MACs can
> +      support NCSI, and it requires a physical connection on the
> +      board to be present. This property being set implies that the
> +      physical connection is present and should be used.
> +
> +  mdio:
> +    $ref: mdio.yaml#
> +    unevaluatedProperties: false
> +
> +    properties:
> +      clock-frequency: false
> +      suppress-preamble: false
> +
> +    patternProperties:
> +      '^ethernet-pcs@[0-9a-f]+$':
> +        type: object
> +        description:
> +          Internal SGMII PCS bridging a GXP UMAC to an external SGMII PH=
Y,
> +          accessed through a Clause 22 register set.
> +
> +        properties:
> +          compatible:
> +            const: hpe,gxp-umac-pcs
> +
> +          reg:
> +            maxItems: 1
> +
> +        required:
> +          - compatible
> +          - reg
> +
> +        additionalProperties: false
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - resets
> +  - mdio
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    ethernet@c0004000 {
> +        compatible =3D "hpe,gxp-umac";
> +        reg =3D <0xc0004000 0x100>;
> +        interrupts =3D <10>;
> +        resets =3D <&gxp_rst 2>;
> +        nvmem-cells =3D <&mac0>;
> +        nvmem-cell-names =3D "mac-address";
> +        phy-handle =3D <&ext_phy0>;
> +        pcs-handle =3D <&int_pcs0>;
> +        phy-mode =3D "sgmii";
> +
> +        mdio {
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +
> +            ext_phy0: ethernet-phy@0 {
> +                reg =3D <0>;
> +            };
> +        };
> +    };
> +
> +    ethernet@c0005000 {
> +        compatible =3D "hpe,gxp-umac";
> +        reg =3D <0xc0005000 0x100>;
> +        interrupts =3D <11>;
> +        resets =3D <&gxp_rst 7>;
> +        nvmem-cells =3D <&mac1>;
> +        nvmem-cell-names =3D "mac-address";
> +        use-ncsi;
> +
> +        mdio {
> +            #address-cells =3D <1>;
> +            #size-cells =3D <0>;
> +
> +            int_pcs0: ethernet-pcs@0 {
> +                compatible =3D "hpe,gxp-umac-pcs";
> +                reg =3D <0>;
> +            };
> +
> +            ethernet-pcs@1 {
> +                compatible =3D "hpe,gxp-umac-pcs";
> +                reg =3D <1>;
> +            };
> +        };
> +    };
>=20
> --=20
> 2.56.0
>=20

--BZspwjsQEEvkqkS+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGS/gAKCRB4tDGHoIJi
0pumAPoCvlq6j2l94CdxoU3S5U3vT8UuFXn0PHTa+0QdDXf0vgD+ItdMteEyYTGb
O6/cGoXR1TxOo9Rg64gVRye68dyxJQU=
=uRUQ
-----END PGP SIGNATURE-----

--BZspwjsQEEvkqkS+--
