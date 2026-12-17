Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539163;
	b=rCsmVVpRIOKT2wqiZWi/Uk6w7FASBr1rnT3VcDvj4yVX5LjMQaPMiLgpZ8GgAMU1UsZW
	 03W7o2WthYe7auEPSBj5GdwgqlLdVxEzGDntTISRKe2UBMNKeaEkDYJfEt/Gh2lccUPm5
	 JdVT6HDJgM0KIs0K+Aj0Yauam4g9tE0oLJeDp5JS8JGzSAm62NOOr2LJHJ4XyrjrTBcZL
	 sAd8Vg7iRCMfRu7qs2dvEvCb0oaR7LMciNHgp01B7SGD7B2EIvTQvJY8bYY57KUDrcJtL
	 rPiv5UV3n/C18PrgXP+2Du6jrMNO5R1Z89ujRX4QMMqWAQ5fR5zigmy6MaMxG7lTu6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OAf07hfWpbPYP27fBT2c48+sABZR0ocW7HMoBaFzgho=;
	b=Z3QOeiLbA2gzWdhFIp2SrCfe4Y5eAjbSYueIOYpOvRtN+nGm9LzupTH0Xqd4oRNpnwfy
	 tpIUwJyrxoYXeJUv6NLp/630Qa9TfDioa0WSTVnnioQ+XqQZhejKmFJaq3E3jsq131Tvi
	 kXrPYPLyDKD80SR5/cLn3yP57mU8aOFEbXRiANpfK+JpENZFhkFyW9sehuTG4or/Pgflu
	 zVit2+9bGH20sbOd2ECd2cswyE1T5eDT3gRJhJh0NqQg33/W7WcMFkUnCBiX6zbbYfaeZ
	 d/qSQQC9XFOtHRyQWV37JbbCNVQ1ZlSLVxyzgDLXYCjg9nej5pCbAjXFpYK8GLyQmJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RK38AaFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688DF606A31D;
	Thu, 17 Dec 2026 20:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RK38AaFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0E131F000D9;
	Thu, 17 Dec 2026 20:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539163;
	bh=OAf07hfWpbPYP27fBT2c48+sABZR0ocW7HMoBaFzgho=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RK38AaFVZw4JeF9YPBUqUiaxIlIyE21pCwDzC5cQn1VMb9/cyhyE2c7Unz+3KdwzF
	 5/2GKuevBZrN1hzYhC45vTSPoQxshRb7J8cfY5oV3yNNyB006hhp5sb6R9WJH+dtEp
	 Yw3Zurq0V0UHK2yolyv7/1JfR7w/Mgrbjm4MylFNemvghsooUODvz2jp7CcBOYCeF1
	 UQKQk6mv9IxXHR9ZS0gMLB+O9Ue6EL40QNS35UxrDmELMlcuMVvrmCatPeYb6eQWtQ
	 nIUS06+2rxbM2KpRaZe6dtUFebvalStsTtThoXUCrRoZYfOTi56KSDG6j4izjC2ivo
	 Rdiy7EriiEh9A==
Date: Thu, 17 Dec 2026 20:25:58 +0000
From: Conor Dooley <conor@kernel.org>
To: Yanli Yang <yanli.yang@bedmex.com>
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	zhirunliu@aicsemi.com, dijiaxu@aicsemi.com, chunqiuliu@aicsemi.com,
	zilinwang@aicsemi.com, cindywang@aicsemi.com, liheng.wei@bedmex.com
Subject: Re: [PATCH wireless-next v6 1/3] dt-bindings: net: wireless: Add
 AIC8800D80 SDIO Wi-Fi
Message-ID: <20261217-sphere-unsettled-9e160bee5414@spud>
References: <cover.1797474519.git.yanli.yang@bedmex.com>
 <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>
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
	protocol="application/pgp-signature"; boundary="oIGd8SajwdVuX53u"
Content-Disposition: inline
In-Reply-To: <6aa3bcf088f409c6d9f35dade3205d0bd62419df.1797474519.git.yanli.yang@bedmex.com>

--oIGd8SajwdVuX53u
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 11:19:35AM +0800, Yanli Yang wrote:
> From: Zhirun Liu <zhirunliu@aicsemi.com>
>=20
> Document SDIO function 1 of the AIC8800D80 and AIC8800D80N Wi-Fi
> controllers and add the aicsemi vendor prefix.
>=20
> Describe the shared compatible and function number. Chip selection is
> performed using SDIO vendor and device IDs; the supplies and enable
> sequencing belong to the MMC host through vmmc-supply and mmc-pwrseq.
>=20
> Limit the binding to the properties described here. Out-of-band wake
> interrupts and device-wakeup GPIOs are not described by this binding.

The binding should be complete.

>=20
> Signed-off-by: Chunqiu Liu <chunqiuliu@aicsemi.com>
> Signed-off-by: Zhirun Liu <zhirunliu@aicsemi.com>
> Signed-off-by: Yanli Yang <yanli.yang@bedmex.com>

Valid looking sashiko stuff,
pw-bot: changes-requested

Signoff chain is definitely not correct given Zhirun is the author.

Thanks,
Conor.

> ---
>  .../net/wireless/aicsemi,aic8800d80-fmac.yaml | 50 +++++++++++++++++++
>  .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
>  2 files changed, 52 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/wireless/aicsem=
i,aic8800d80-fmac.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/net/wireless/aicsemi,aic88=
00d80-fmac.yaml b/Documentation/devicetree/bindings/net/wireless/aicsemi,ai=
c8800d80-fmac.yaml
> new file mode 100644
> index 000000000000..e6c4039ac29d
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/wireless/aicsemi,aic8800d80-f=
mac.yaml
> @@ -0,0 +1,50 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/wireless/aicsemi,aic8800d80-fmac.=
yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: AICSemi AIC8800D80 and AIC8800D80N SDIO Wi-Fi
> +
> +maintainers:
> +  - Zhirun Liu <zhirunliu@aicsemi.com>
> +  - Dijia Xu <dijiaxu@aicsemi.com>
> +  - Chunqiu Liu <chunqiuliu@aicsemi.com>
> +
> +description:
> +  The AIC8800D80 and AIC8800D80N are Wi-Fi and Bluetooth combo chips.
> +  Wi-Fi is attached over SDIO and the chip variant is identified through
> +  the SDIO vendor and device IDs. Both chips use the aicsemi,aic8800d80-=
fmac
> +  compatible and the same device tree properties defined here.
> +  The node describes SDIO function 1 and is a child of the MMC host
> +  controller node. The chip supply and enable line are described on the
> +  MMC host controller through vmmc-supply and mmc-pwrseq.
> +
> +allOf:
> +  - $ref: ieee80211.yaml#
> +
> +properties:
> +  compatible:
> +    const: aicsemi,aic8800d80-fmac
> +
> +  reg:
> +    description: SDIO function number of the Wi-Fi function
> +    const: 1
> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    mmc {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +
> +        wifi@1 {
> +            compatible =3D "aicsemi,aic8800d80-fmac";
> +            reg =3D <1>;
> +        };
> +    };
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..0248e8e5f7e4 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^aicsemi,.*":
> +    description: AIC Semiconductor Co., Ltd.
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":

--oIGd8SajwdVuX53u
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRFVgAKCRB4tDGHoIJi
0t8DAQDoYGLlarnptFYPAZyRhckoKJuSk9uMKNH4wm0HYRJHPgD/TA7Bw+V+q3Qu
TfUYjqe6unjJufbNpJmyiOHgTwiydgU=
=7U/f
-----END PGP SIGNATURE-----

--oIGd8SajwdVuX53u--
