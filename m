Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447318;
	b=303fGQu82ZOLZvyAyvArK+lOqYrgmIygE/odgDnNFPQECUD/ATMJLBtA2EPvUeRQ5VwB
	 ebZnc09vmcMNtmT5NJNpiEkh8XXKlZHogqLIdbQtveYjzaYSI6jZKLLZYLuPub3F+QFus
	 JrlXY9i0OLx2+hFuIXvX9d09kRH2nfqM09qdL1Wpo7S0pZIZnqLa1epKJkM4eTcZIiSit
	 HzKezrloAubW4FLbdlGcNwWHWKtnCe1tpciMbsfD0PLrjOwOJEfdbeXiuTqS9J+2xwKUQ
	 /jVgF8isDPXzgOblzEAnGMGKEqMBRjNpRgiPPtbIRB+OomNGV0pIIhZUePdbwiLi81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447318;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Phfb4rb7XZYmrWCSk8E16I8Zk7pn/GfYBSD6+hkjOdE=;
	b=gz+Q+JOuQjnXf+SGa9kyKts6uJiL5BwQV8QjjP2mB8eQu9ZTgybJ1yi7JZN10EEDyAHs
	 oQ0hUO2lvu9nlnJvfnunW8oOEnYbmHXvzserBn0pihQ5OiLT/OqTijxUohESfFxqP1r/4
	 Z9mTJi2Osht2VskAkUFjvga10JnLtdJfn2u3wejZyWcoxpuse+zYK1ri38C2Xh1Hn3S+R
	 wCNvSVHduMUoT8FdWfVSYSxdpXgSMV2B4KbK+Hlj1x9KptoRqnJJ1i+yD4/qTqSxL5OlO
	 oZzQll0BPaDh/a3qcBMlg8LnViNGzIhDYGHAi9wZujOT5cv1BLbQMiezctkOqM+73dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RllgQ1D4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76865606A321;
	Wed, 16 Dec 2026 18:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RllgQ1D4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526FA1F01562;
	Wed, 16 Dec 2026 18:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447318;
	bh=Phfb4rb7XZYmrWCSk8E16I8Zk7pn/GfYBSD6+hkjOdE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RllgQ1D482HUqW6w/6dr2gPiY7QzJx31XueMPDykPIcjiCnRazm5uwziiSVKedhon
	 6gCxcxzTFoWwut4fRAlXW5hkoRokkdSc6LtuywHlNKaeOjvA3etYFdxPKOSzhM1U+U
	 C1z0TwkmvxIKm1HKX42wcdGxpD6Z2/nUVE4B7gIPqGIC+CJlIw7OFcBO8sVYsDE3JH
	 6xPksv67UrRIuFyEWY0n3jpU+pHApDBDUPAwyHE10NiwLBn78AeGahA62pmQ2G1YCU
	 rpBlxfnm6HhcuVP9wtY5Pal9SXOXToimSddfJWMK239511klwT5/CZwSx5UsMTL06E
	 zR3VFHGooVwng==
Date: Wed, 16 Dec 2026 18:55:13 +0000
From: Conor Dooley <conor@kernel.org>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH 01/13] dt-bindings: npu: rockchip,rk3588-rknn-core: Add
 RK3568
Message-ID: <20261216-prankster-citrus-f1612b98d4b7@spud>
References: <20261216095343.2504526-2-midgy971@gmail.com>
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
	protocol="application/pgp-signature"; boundary="Hq4vCbKlErcLEA51"
Content-Disposition: inline
In-Reply-To: <20261216095343.2504526-2-midgy971@gmail.com>

--Hq4vCbKlErcLEA51
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:53:31AM +0100, Midgy BALON wrote:
> The RK3568 carries a single core of the same NVDLA-derived NPU IP as
> the RK3588.  Add its compatible.
>=20
> The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
> only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
> bus-idle are already handled by the RK3568_PD_NPU power domain, so no
> rockchip,pmu phandle is added to the binding.
>=20
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

Please fix your threading.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-c=
ore.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.=
yaml
> index caca2a490..e5d093dad 100644
> --- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> +++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
> @@ -21,6 +21,7 @@ properties:
> =20
>    compatible:
>      enum:
> +      - rockchip,rk3568-rknn-core
>        - rockchip,rk3588-rknn-core
> =20
>    reg:
> @@ -75,7 +76,19 @@ required:
>    - resets
>    - reset-names
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      required:
> +        - sram-supply
> +    else:
> +      properties:
> +        sram-supply: false
> =20
>  additionalProperties: false
> =20
> --=20
> 2.39.5
>=20
>=20

--Hq4vCbKlErcLEA51
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLekQAKCRB4tDGHoIJi
0g7LAPoCGMKIWAuBDlZG2kUeP8lNOVS5DZo5sRhBU2gyB+QHLwEApr9OFKhViDqn
i3eOvzNFT69o3w7DInKoOT2MT2rKUww=
=PuBR
-----END PGP SIGNATURE-----

--Hq4vCbKlErcLEA51--
