Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.101.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935246;
	b=PnhBBLNtFfV5Tp6XKawYWC17p81u2OkU7N3m2IZG47qJH1oztkaoQynI7+7HbP17gsf2
	 klGAAQkixLy2Mp0CAu+2JVJXt9wfHjFNxnHIbf1CKCarStNFPgSP02VsJPRvrav2BZGYF
	 2eR43LvxSZbk7hx6XtOA6JHQTaqMHQAUceSlQG0rH08uz5gmSg7d6kN1kjaeHV8SMPIG2
	 kqP0PB77ypWc+rM5GDo5dxGX8XbeYmoLeQCvxdYI0zwZKSYWcL9AvuYtP/1XMVEnykc/A
	 aeutd3J2UwoWR/uysY4KXtpjT5qTnswisZgSOly8zSTGVjbb98jEIisnO74Pkj9bg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935246;
	h=DMARC-Filter:Received:Received:X-Spam-Checker-Version:X-Spam-Level:
	 X-Spam-Status:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h42HIWcHeiujPudvH/5MAPz8kVeCu66NgTY3XdzANnM=;
	b=slvuUOw5+OKFptx/Zrw4jCiuFDYvzUSU6usmV3gyQW92bB9kn4gEvxmB3Gu/dAN9WPBt
	 EZKa2wPv7M5fRbXJhgDwr/kRT0yI/TwqC0SrXnqfZFJYbtVOJbn/lOR65IxJ+MpLbE3oP
	 XTllypt2DXwlrPNQrAyvutepnxIvVwZXOmi8snJmy3RlAVpk0ol8qeD/6o5aw28bPGr3/
	 8iKJoMVT7rzlcwoxsaVppojATDjq/jBgMpZQj/wHgPF+IB+pjqUzQ4FVa4+EhAEjnMY43
	 0d88rRDFYYx7UeXcKOaXCkb94jEX7KG+irAusEJDa0EzRi3TR4PEwwzKrTZ4oHHusSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sys-base.io;
	spf=pass smtp.mailfrom=sys-base.io;
	arc=none smtp.remote-ip=185.233.101.22
Received: from leonov.paulk.fr (leonov.paulk.fr [185.233.101.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DF3606A31A;
	Thu, 10 Dec 2026 20:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0DF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sys-base.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sys-base.io
Received: from laika.paulk.fr (12.234.24.109.rev.sfr.net [109.24.234.12])
	by leonov.paulk.fr (Postfix) with ESMTPS id 54434370023C;
	Thu, 10 Dec 2026 20:40:35 +0000 (UTC)
Received: by laika.paulk.fr (Postfix, from userid 65534)
	id A4E0AB8AE21; Thu, 10 Dec 2026 20:40:33 +0000 (UTC)
X-Spam-Level: 
Received: from shepard (unknown [192.168.1.1])
	by laika.paulk.fr (Postfix) with ESMTPSA id 21E31B8AE1C;
	Thu, 10 Dec 2026 20:40:31 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:40:30 +0100
From: Paul Kocialkowski <paulk@sys-base.io>
To: Zunyi Hu <roberhu001@163.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Message-ID: <axsOPtzQ59Vz2MQc@shepard>
References: <20261205154002.13537-1-roberhu001@163.com>
 <20261205154002.13537-2-roberhu001@163.com>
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
	protocol="application/pgp-signature"; boundary="c3ZFg9Lg2l2a7xv7"
Content-Disposition: inline
In-Reply-To: <20261205154002.13537-2-roberhu001@163.com>

--c3ZFg9Lg2l2a7xv7
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi,

On Sat 05 Dec 26, 23:40, Zunyi Hu wrote:
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

You should split the vendor-prefixes addition into a separate commit.
Do you know more information about the company, like its full name?
Usually something like "Shenzhen AiLian Technology Co., Ltd.".

Do you know if this is really the designer of the board or just one of
the distributors of the board?

See more comments below.

> The MR-DHV3 V1.0 is a commercial Allwinner V3s OEM/B2B board used in
> China. PCB silkscreen reads "MR-DHV3_V1.0".
>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0

You should include the vendor there too and drop the pcb revision,
like "AiLian MR-DHV3".

> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian

You can use the full company name there if you know it.

All the best,

Paul

>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
> --=20
> 2.17.1
>=20
>=20

--=20
Paul Kocialkowski,

Independent contractor - sys-base - https://www.sys-base.io/
Free software developer - https://www.paulk.fr/

Expert in multimedia, graphics and embedded hardware support with Linux.

--c3ZFg9Lg2l2a7xv7
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAEBCgAdFiEEAbcMXZQMtj1fphLChP3B6o/ulQwFAmsbDj4ACgkQhP3B6o/u
lQyIqA//ZfoK2xBdDhIcVNWMNjx1eVXVsT4dF2RXC6WrGQi3GvxYz5CbE9XpQw8Q
tf1aA6iXJtwh/PuPMd5xET6zufdYKXGdK+xhwR/Ft9UN4sLRZr2PtDRquOBCtpek
9NmnuGu78b2xXh4yg4xjrZ700tvPFHStIg5vscmOb1FonkFOTVRFbg6I58t/td/F
JnALwPUn/mlrZEDFn5sO5sN0ez1Oug9Gpk5PtZprhX0h1scVzzgz3xtYFsUT/quH
cWS7pM1JGbsxmHiizYfFLfD5Wn1KkcfY3XJzAOQTMpK6DmQ6ZMiqRCBOsmJH98Yu
ctX7j0Uqly+AyCcOzPoW6wrc5ltADEGry12P5QmTYDDut8M64pAHu2bjS3fq+fQR
f05yhUD/Kv+grgFMuBCPY6pKql1nxjaE3JrUTxMpWNTPM1EugIHaKlDqFtdy6LGK
mcvTPjgAFKp/LhR50kARqTLBrYtAcQh9RJgaYs29XLhDz5D3PXtdYfZTd0kXf30N
8FaI9ihnItG1JhBrR2p5G4zTgcNfk5Ko3M+D8Q+ggFfLxCOm/2sEnYwEPCcOIHz+
kO9ap9mmPBJRMeVJV+eodYSEmM9ru0rxRo6rnAPsJdd2l0dJIJWyRGWaPJ5Ef6yR
7+CvC1RuO22bnSCOY8rTekiQCql4bYcx85z7VycAKKXmDAmX8tc=
=Wbnj
-----END PGP SIGNATURE-----

--c3ZFg9Lg2l2a7xv7--
