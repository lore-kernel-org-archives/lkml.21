Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539725;
	b=4aBc2yvtq9vaYTvL4mZcglBZGSd7xcwVgfvl0uBBLWfRf9ZpkZAbJ7CGFgM+zQn7ngNC
	 1cbJgCWA+TBI/fMtcyXXciwLQcoTea4/C68ekrWK7PqM0VY8ivDmo8moXbJiDBtpc59EL
	 4cHL+qOD49wj49c1ZPAVMtMYHe2QC668dzOO6UGjFfkpCw56OFkxLXNsaWNhOWiyZtD4U
	 LT9vEUUnePbWpjA7Qe3nAR+41ARqPNw6Rar9G/qrE9UShlKVGKrN2JUbzfWYkq5R2AH9E
	 AD8LrZufWuIMhbLDJjXzBiDRRHNozp4c9nphURVuS+XSr9cmSGHxVsiTYRvnXfol3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FkHqINElC7GlF55hGDILrm9tPQbUd6SgGE/Sx5yPyts=;
	b=EDmAdzzy2difcg6ZKBT6B0zbMz7iX29sdqfRf+BRdn/JwvviPAvzMTq5NqBvFbMFnupA
	 0ZTrIkTJtmVuYBJA2UoW4NMNou5cVUVcRENU4q/tSY4a5glvO0pj2Ir2leEdAXPlbPmMs
	 JOSRgV8NzWMcXofIYJessWmPPu6yYqHFOmjvwOnxsB7DLqYFNH5ingeQmW8FB7XDrhvsT
	 t+qkHP6NwT3JOqiLvCyYEmU3I2skMpHs+fQCRnNFKQ5Fx6G3gkXkRufDtK6Isif0oiP3A
	 GeVMWvcnDZN54vLbsHEaNsuSO2mbo+PYudyWjfroo10ilUNR6C3Ltm+UwbaxKzJdTYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV2dlONj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0586606A31D;
	Thu, 17 Dec 2026 20:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV2dlONj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6C681F000D9;
	Thu, 17 Dec 2026 20:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539725;
	bh=FkHqINElC7GlF55hGDILrm9tPQbUd6SgGE/Sx5yPyts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SV2dlONjJ8QykNHcWj14UegunxQDtxWmKNTdrK7oqfS6zutEIyyt3GqSXzTiy9/Sc
	 0XATVwcy6ERl9q7e0aukvttYlkbmBHWvHbNfJbY8X0an3EtQpwE5NZ48sEwJfPN7UR
	 w3JPU1+/9l8+NDFKRNep6DJzhfXUX1l/P+Pj1n/Bvxcm0YpbDHON7r48sws3bOgjFV
	 PE4B/XlEHaGbv0+lrIlmoQY8XY0TynW9VFMyhjP6Y+LBJNZgXYpBB+RQmy3CN8zUzQ
	 aX38n61UiAGdz8JbuPPjEGambKgPe41BKchyjTyBDwYKE855L6InnNGWmyqCG5YTgB
	 HLXYU4Tm2/VfA==
Date: Thu, 17 Dec 2026 20:35:19 +0000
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
	Po-Yu Chuang <ratbert@faraday-tech.com>,
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
	Russell King <linux@armlinux.org.uk>,
	Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net-next v4 4/6] dt-bindings: net: add HPE GXP UMAC
 Ethernet controller
Message-ID: <20261217-astronomy-purging-899802e8aeab@spud>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
 <20261217-umac-v4-4-5b09ed224277@9elements.com>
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
	protocol="application/pgp-signature"; boundary="qhvTKX1xJNya0Xc+"
Content-Disposition: inline
In-Reply-To: <20261217-umac-v4-4-5b09ed224277@9elements.com>

--qhvTKX1xJNya0Xc+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 06:23:39PM +0100, Michal Gorlas wrote:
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

I (still) find it hard to believe that this device has no clock inputs.
There are several HPE people on CC, they need to confirm that there
genuinely are none.

Thanks,
Conor.

> ---
>  .../devicetree/bindings/net/hpe,gxp-umac.yaml      | 151 +++++++++++++++=
++++++
>  1 file changed, 151 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml b/Do=
cumentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> new file mode 100644
> index 000000000000..29e0277af8c9
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
> @@ -0,0 +1,151 @@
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
> +          accessed through a Clause 22 register set. The internal SGMII
> +          PCS used by the PHY-connected UMAC sits on the NC-SI UMAC's MD=
IO
> +          bus, which shares that UMAC's reset. The NC-SI UMAC's MDIO hol=
ds
> +          two SGMII PCS.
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
> 2.56.1
>=20

--qhvTKX1xJNya0Xc+
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRHhwAKCRB4tDGHoIJi
0jVRAP9AcUQkU6WgzokN9s1RV7bDrFOtFsVk6kzy3DhissFqOgEAowiuDpvFebBW
8N7GHZB1m2gqZB/oNjK8g73G91OWagU=
=fK4b
-----END PGP SIGNATURE-----

--qhvTKX1xJNya0Xc+--
