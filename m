Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756419;
	b=SUZH4HcqndSY+5FFLqI4dAyLTENopg687tAaMN8ZH/tlanWlriiGD0K9k5xcldt+WvIB
	 JeCZK/hyVmRUWGc02PT/0ooOi5TZROVh7r+etZ09SpoF46HYdgpFWVimugdkx4gTPVns5
	 HuNWSddpizdY8bwMPFKYajDi/3jIvkDFGG1jEORB8gJSYGZ8KN6bJJAjXUzF8KHrGs7Ip
	 fFO/kChX4o06i7sDYLtvR/5z408b1KdvFhl/fDmyKL32oXXT4X0nRvpFzZ4xM8k0N2L7E
	 bwI/gZS6s568eZs+8U5Yop2vSuAdIXNMFVfs04A6yyAykFi3KmWzz0UqG7wxQAyHxug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756419;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zQ/W9KE3I6aNdPr94WEUKTN0rirvAN4+B6S7Hxg5DpQ=;
	b=UD0m5y324p6Z48jc3v+lUU4zeWfJELw35z/qqk0/8sUgxmGXeObICSwwYdCMhxKavcBV
	 JZE4U3Njj5NouARTFS2zLvaE4NO9Uj4m3t9deCdxsVwuKO3IHiZ6jdZ9WA6wzsUptuiSO
	 DjNufyihW6V5PP+WGzDv/SEMyTZXTZv249BnV47k4MmipbqxRX/cl17AM9+DA3WVyW9X5
	 ck/sNdvvAP77LdKX6zsQAixckKhTrfwqLjWrSkESYQkXcVc5QkeKgGGAnfmYDJC4hmj4p
	 z8M+OgH8Qhq3/2aBJ1TQuTw0Dwp1CDYGce7JuPYJKOgcn58xUgqHJu3JPLDGvj376Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf7wFlTe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E7E606A32D;
	Tue,  8 Dec 2026 19:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf7wFlTe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796B81F0092B;
	Tue,  8 Dec 2026 19:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756419;
	bh=zQ/W9KE3I6aNdPr94WEUKTN0rirvAN4+B6S7Hxg5DpQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wf7wFlTe7pOpId8NLVlRlFKU7sEKW17vbq+/RQ/g28WhrRxBau6d9GzN0CFErC6CL
	 k10dV7B+ofl2sIA/A3ooGavMyqT0AvHBqdwa1xhUdq+F7bBYHaor52O7iPaAqp5zi0
	 oS3cqfRhbGYX9yJQYaABtQLqUKWFJDAU8ZsYiam2I3YZdolEV1tVsQeSbMcYhkilQ/
	 3LvO+jVdIPXLlL2pGYDXOzso77v4dIN3S/+dG1VL2Zva9/evnAO6CzLB9cPTpgfUbz
	 A7Eih4bQA6jYatOJyLRIKV7+lw/VQyeG57aIUIIDIaPpiqGmsOvfSKv/WpYPE1xlUz
	 R54IjoyDP26Nw==
Date: Tue, 8 Dec 2026 19:00:13 +0000
From: Conor Dooley <conor@kernel.org>
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
Message-ID: <20261208-ankle-evacuate-9c03c9379d2b@spud>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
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
	protocol="application/pgp-signature"; boundary="6lR7K5k6UU+XxE8T"
Content-Disposition: inline
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>

--6lR7K5k6UU+XxE8T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:46:07PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>=20
> The MT7620A/N frame engine has a single internal MAC in front of the
> integrated switch, one FE clock, one FE reset and one interrupt. It has
> no ethsys syscon, and its MDIO bus belongs to the switch.
>=20
> Add the compatible and describe these resources. The single clock and
> the single reset are allowed for MT7620 only. The constraints for the
> other compatibles are unchanged, and they still require
> mediatek,ethsys.
>=20
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++=
++++--
>  1 file changed, 46 insertions(+), 3 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Do=
cumentation/devicetree/bindings/net/mediatek,net.yaml
> index 6bbd83c6aaf7..ef8e98f3e914 100644
> --- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
> +++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
> @@ -19,6 +19,7 @@ properties:
>      enum:
>        - mediatek,mt2701-eth
>        - mediatek,mt7623-eth
> +      - mediatek,mt7620-eth
>        - mediatek,mt7621-eth
>        - mediatek,mt7622-eth
>        - mediatek,mt7629-eth
> @@ -31,11 +32,11 @@ properties:
>      maxItems: 1
> =20
>    clocks:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24
> =20
>    clock-names:
> -    minItems: 2
> +    minItems: 1
>      maxItems: 24
> =20
>    interrupts:
> @@ -58,9 +59,11 @@ properties:
>      maxItems: 1
> =20
>    resets:
> +    minItems: 1
>      maxItems: 3
> =20
>    reset-names:
> +    minItems: 1
>      items:
>        - const: fe
>        - const: gmac
> @@ -137,6 +140,47 @@ properties:
> =20
>  allOf:
>    - $ref: ethernet-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt7620-eth
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          items:
> +            - const: fe
> +        resets:
> +          maxItems: 1


> +        reset-names:
> +          items:
> +            - const: fe

Instead just set maxItems: 1 here, since the first entry is "fe".
Looks okay otherwise.

pw-bot: changes-requested

Thanks,
Conor.

> +        interrupts:
> +          maxItems: 1
> +        mediatek,ethsys: false
> +        mediatek,wed: false
> +        mediatek,wed-pcie: false
> +        mdio-bus: false
> +        sram: false
> +        mac@1: false
> +        mac@2: false
> +      required:
> +        - resets
> +        - reset-names
> +        - mac@0
> +    else:
> +      properties:
> +        clocks:
> +          minItems: 2
> +        clock-names:
> +          minItems: 2
> +        resets:
> +          minItems: 3
> +        reset-names:
> +          minItems: 3
> +      required:
> +        - mediatek,ethsys
>    - if:
>        properties:
>          compatible:
> @@ -473,7 +517,6 @@ required:
>    - interrupts
>    - clocks
>    - clock-names
> -  - mediatek,ethsys
> =20
>  unevaluatedProperties: false
> =20
>=20
> --=20
> 2.53.0
>=20
>=20

--6lR7K5k6UU+XxE8T
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhTvQAKCRB4tDGHoIJi
0iwVAQDsXsOlPX2rIbekFOq8Wt/J13fwWz9LcDmXAyCFy+1cywEA9GVeBHZk9wFT
FlBv8IvlFFrydUXDxQhIm3dcOgeNdgQ=
=/QoZ
-----END PGP SIGNATURE-----

--6lR7K5k6UU+XxE8T--
