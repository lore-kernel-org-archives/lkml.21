Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469381;
	b=dWY8b3oYh0knJf2Fdm/5UzfgQ+F3GRB5B5vdGMJxvWT/X5g7xqhn1JettAzTbkUDcuRT
	 I7Fn/4z+oBWfR88mXVRORml13pDmQ4QxMDeg702R6AxC0kt7ooKJmjn6G68V8dJRJKVoL
	 uKLN7/VfCm0rO7KW1bFNixCIbYbngyKkNXorWho/eSTRdG0EofXko6ZM15+3m6ucnIZDR
	 aTUstY4vKqhPKwe7mcJ30hxT5R0HWQD/GUx+KxT079MvX/MPd+H05rWOz8jmPRhDmYU3K
	 iwgRERMNsZoQy1JlcUo+L9S2CHwYZamKcNWph36KVyZui5N7oq1DybGIYD294dM8T0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469381;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=Pzn30Zsx/i59l2Xm2o/6+QfptyNZ+0LaGvchi412ZaY=;
	b=URgn5EpDjocAWl634KiY49hYMrgiAKL0Mlp8lc1is4K9I7ogdY2vwoXKR6uLAq+mmt4r
	 sdS/nISa66O989wDz3oCcJnPTndNFEQZy9GbVl6qqe04sGBOTKrtFIQLIHFtie4/TGPNx
	 xeRoqMti8XvYWp+QFAisG61W/D1CYV5QYKzJqfDLlXi8hnjbsFOAiDZuEtPHoLH0v0j6z
	 pSdyPIqstsZPUQiKrQCqJous3OGyslnTKqw7sRDYowm6Y9muerK2jM5/PRImjcp5CHeYB
	 qwnKy1ZW8LvWKUYevo3XS2SP+7O+Yq8A3yt2XnoKTkXscb2Wm+7uo8e5FSpuosl34dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSN7NQ6C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A892606A31F;
	Mon, 28 Dec 2026 14:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSN7NQ6C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B3C1F000D9;
	Mon, 28 Dec 2026 14:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469380;
	bh=Pzn30Zsx/i59l2Xm2o/6+QfptyNZ+0LaGvchi412ZaY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iSN7NQ6CkUUxjGVNYay7UNIh2OGbsOv9ptCxRC0h5DaLsoNU/HDvQYSXsyqyOdJBQ
	 dDXPecMe8BBe5eEUQOJtW9FkzjxE4tHK4BYyQk7aqxNDggURdYBsPkgmT4jUM0hfRd
	 tvIndMELMz4ON9k30tYY+J1VFwTCwloMMHfsqz1VCenK5uNrc3NBlFUC20z5+iGN17
	 mn8+NKsIrLhIrTnXnr26o+UCyl7+QLPENRYVet6HpZyYL4taR9uGgVH+EGyZHouWJP
	 0cO7QXNiuUSFjG7Qf92rEFIzfdRzYZBleN15cXYnEoKVHfo2ItUU2cedtfMv8W8ouQ
	 mdjzOuST7BKUw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 8FBE9427A557; Mon, 28 Dec 2026 14:49:27 +0000 (GMT)
Date: Mon, 28 Dec 2026 14:49:27 +0000
From: Mark Brown <broonie@kernel.org>
To: xingjian.du97@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: regulator: add Intersil ISL6271A
Message-ID: <8c1d3532-6fe3-408a-a730-11d44c403ba0@sirena.org.uk>
References: <20261227-b4-series-2-isl6271a-v1-0-5854436b4ab5@gmail.com>
 <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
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
	protocol="application/pgp-signature"; boundary="U8E+KHzIRhII+ok4"
Content-Disposition: inline
In-Reply-To: <20261227-b4-series-2-isl6271a-v1-1-5854436b4ab5@gmail.com>
X-Cookie: Phasers locked on target, Captain.


--U8E+KHzIRhII+ok4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 11:38:52PM -0500, Xingjian Du via B4 Relay wrote:
> From: Xingjian Du <xingjian.du97@gmail.com>
>=20
> Add a YAML Device Tree binding schema for the Intersil ISL6271A I2C
> voltage regulator used with Intel/Marvell PXA27x SoCs.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--U8E+KHzIRhII+ok4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCazJ29wAKCRAv73Ows9A4
ie2uAQDW7HOWcz4UKjO0XvUNHLNcEpGHk3mbumFq1VjtHMBpLQD9GGPxo68R/JNA
/2a3D6fAwaHv6GI3yATyZeIRJZMAdwI=
=uSaD
-----END PGP SIGNATURE-----

--U8E+KHzIRhII+ok4--
