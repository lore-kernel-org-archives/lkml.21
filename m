Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447905;
	b=T2limyyz8rJ/seRlh5oPnB4Yal+7EC966w3BqqiZf8yp4XZ3OaxvqqQ3EdatEmQmhNhU
	 ICjIrVVTiobCaUUS1ffx15Hd2yH/H6+2vMe6Q+wiaFfiHrYUvL0eMx/zuR5DXrGfc5f0R
	 3jFa7nzWPkUHzRP50YirKOvujxxOANoD5zRjbU+m94pyu5cNxquI8YdEZkclR3VoIsuKV
	 R35hcxMtSNg6NsknL8Eefv2aRGPBaQe/URU3g4Pp4mf/ZQHlUj1qpzavtKJIzZ/Pq7uYi
	 pTPRxfxhsYg+JxXGN20kkqlrIxBxyd5MSPV9rO7d9vtJmvhsGN27YHbmPqdlTIMTGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FWax8aXWZuC6u5BEjmF2fggnrv5ANtiNOUE6Y78b0M0=;
	b=ia0p/dTDFw8ao6aVKrJo6cvwkm5WUDFGvjviXS5bGgpb/ZZnkam6EjWo/3+loBrL+hqG
	 B1LwJltsnxiMeRAFwzL2ipIlAedp8yjzlNs9Nq+Q2YzRyUKxc8m10H3+A1JcmzC0I7Rar
	 r3wF24D6ykKrkTjS5MyxbdLg4feWIyZdPwYziLk0i5Tm6o3n7uJB8CYNlE1z5QJbT4yNa
	 qwlEKZvjPItu42mR4tgfcys3FuNK+0anM0Iq+5BjFDCNuhqWPrVdwI2gnCIcB9PxMDnmb
	 9IelzlPQZellUJi4Wb4+ZN9/M+1fzSNjElOkLmgC8ZDpy/CXfMai/PNA8Y3sQqXR11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0wvWCi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AAF606A31D;
	Wed, 16 Dec 2026 19:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ll0wvWCi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EEF01F00936;
	Wed, 16 Dec 2026 19:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447905;
	bh=FWax8aXWZuC6u5BEjmF2fggnrv5ANtiNOUE6Y78b0M0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ll0wvWCi8QnRg/T/Mhgb3jKWR3WH5YqtciyuoZ40icoTRkI2GfLW5GwUU7KkiSJ6N
	 UQxOvE90rDPkQb1a/B5N9A1WKlKYM1sRShrf63USh18GgtPZkGTzbIw3/L485M1HVe
	 STDHS8P2rLdqxe0OPrQfj65D0C7MT+xcM79PJNA6UUy/2gQgFwdW4WTXbLH5AjmZIr
	 kD/n7OxfF25dICNzsctU2a7se4ITJQ/41OG6dNkJ/KVCJI99/1nGKPkkVD0BlcYhRa
	 XdZu4RELrbhml+WxeRezTX7rEtoG3D0OHVsSJaElOqivh2gsZYCRbkGrHb/9f6S8gz
	 aM6f/7OEt8tZw==
Date: Wed, 16 Dec 2026 19:05:01 +0000
From: Conor Dooley <conor@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <20261216-unusual-revisit-2c76647bf789@spud>
References: <010001a27e0e3481-db7b50b1-4620-4934-834c-39d8da0356c8-000000@email.amazonses.com>
 <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>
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
	protocol="application/pgp-signature"; boundary="oPPE2MfjhZYFdalE"
Content-Disposition: inline
In-Reply-To: <010001a27e0efdd3-0af7a4ce-fcf9-4c1d-b38b-863add0dfdd3-000000@email.amazonses.com>

--oPPE2MfjhZYFdalE
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 08:54:01AM +0000, Arthur Saylor wrote:
> Register the vendor prefix used by the NLnet XiGuaPi V3 board.

Where does "NLnet" come from?

Gemini came up with "Shenzhen Nuli Wuxian Technology Co., Ltd" as the
name of the vendor, but that is not verifiable cos the citation is
chinese and I don't speak that at all, and googling it gave nothing
useful.

>=20
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06..de58f84 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -1214,6 +1214,8 @@ patternProperties:
>      description: Nippon Ceramic Co., Ltd.
>    "^nintendo,.*":
>      description: Nintendo
> +  "^nlnet,.*":
> +    description: NLnet
>    "^nlt,.*":
>      description: NLT Technologies, Ltd.
>    "^nokia,.*":

--oPPE2MfjhZYFdalE
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLg3QAKCRB4tDGHoIJi
0kphAP4gmetNLAvYBhpN2gxQcTL55SgdmWVzvEro19pgBs3i+AEA9qo8MN6q/Gis
G3jfFpd2cI7Af8TXr1U+fhftqSHx5w0=
=0XYX
-----END PGP SIGNATURE-----

--oPPE2MfjhZYFdalE--
