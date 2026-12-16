Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426975;
	b=upO+BpMO5qOMkWSPCpxlIiCFf+vODR8wCQP+Yz2fAEVHrN6TcxOEO/0sq/iym+mEme6m
	 VG4mGB4R9SZ/YKXmKP4sygN6gHbYeqYmEE+yqjiepHIJYT3i9Q1CtLKiDJLNEcr8gxUjZ
	 WjKoEIEFsBlvRo1CX3mPGmhPxqD7QRZvhC8Q+dS0iopiUjKotp2EPWeqCP3JSOF3eILD6
	 mfjQchnrk6tKiMKM+BixThDAIaV1I/HjAFEvAC/ZYh5va1g2fOQSGQqlEFghhrWwcRGS8
	 phnde2f/7ElncDezcf/mhGZtzF10e4aJ4dTTFbl6ZeVVj9LnNU8qZAPps0X2Mbdx4ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xa+JeJ4bihuS+47hi6kTxIBoaUilquAjwFRmosXm1Dk=;
	b=KVmgaU33RtYN2X/SH0KupY/MgK1G/psoV1CND0BbR8jCVKtFBmlrR1hfkQodTRSgU44/
	 gcb7IGTQCX9anJXD2OCxdZJoMDwKtW4i4tDya89XnxrAR0l4RSzcADXhJTrcKPbYj+at1
	 DjA7Qg590x0nsS39UOH43NewY39aC86u5VgDzY4Ik0jojdbF9y7p5LaEKzLra+mX0LzR+
	 RWHCqqwSc1hPhSbzXMl66nT3J6dn7SlQT7O9y9C7B+O4rYgCYe2B7bOcebAatquiksPOL
	 nf+I4txjZBse325vlcQQW/gZ1If77bScFdj8uV0HwWmK2dIWcDgI6maH08NpeoUr7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6byxTFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87109606A322;
	Wed, 16 Dec 2026 13:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6byxTFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93601F00936;
	Wed, 16 Dec 2026 13:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426975;
	bh=xa+JeJ4bihuS+47hi6kTxIBoaUilquAjwFRmosXm1Dk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G6byxTFB8sAIEIm160L0H44syNvhN+w+B9jUYvI6P8XU2mV7nPmjtd36fgHGjH5X5
	 h7i+3kUB1hsurWrChSoLlMo9KmothLw9Iw/rVlu9JTk19mCwbg6nN/0HNavzpsUKje
	 8x6kWeqVvqseL5TeTBDG8fDE+BAedKw6/4VKxTjEc8Q9Fh38Y0sO/5uN5VqIF/jkB8
	 R2irAcTxDYn3ftdAhNmiKvrOwtrLuJfAES8N9ZV63aqxJuqPC2iAKv6bIeSiGpMJxT
	 mmGpyFvVXhB4H/7u+ZwEp55ij3TuTAjH58O7lhdgaN+l1TyZ9SnztKdkAbRJ6y/4n7
	 EJNfJrHVnoz/w==
Date: Wed, 16 Dec 2026 14:16:13 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: airoha: npu: add clock
 and OPP property
Message-ID: <ayKPHdcx9i9Vc-PT@lore-desk>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-2-ansuelsmth@gmail.com>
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
	protocol="application/pgp-signature"; boundary="dyKp46Al8h+Hv+YI"
Content-Disposition: inline
In-Reply-To: <20261216063717.1771359-2-ansuelsmth@gmail.com>

--dyKp46Al8h+Hv+YI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Permit to attach the NPU clock and OPP table to the NPU node to permit
> scaling it with the 3 state of idle, nominal and turbo mode.
>=20
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml=
 b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> index aefa19c5b424..da47bb58ecfa 100644
> --- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> +++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
> @@ -23,6 +23,9 @@ properties:
>    reg:
>      maxItems: 1
> =20
> +  clocks:
> +    maxItems: 1
> +
>    interrupts:
>      items:
>        - description: mbox host irq line
> @@ -64,6 +67,8 @@ properties:
>        - description: Firmware name of RiscV core
>        - description: Firmware name of Data section
> =20
> +  operating-points-v2: true
> +
>  required:
>    - compatible
>    - reg
> --=20
> 2.55.0
>=20

--dyKp46Al8h+Hv+YI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKPHQAKCRA6cBh0uS2t
rPu5AQCHzfsGIqr539E5SdH9S0Tid5VcpuwgrN07TA3it+NLggD/b5e+I06JUfiK
Q+t9O5m+giQ6PzJ+n/SFFgO0j/D7qA0=
=r5DE
-----END PGP SIGNATURE-----

--dyKp46Al8h+Hv+YI--
