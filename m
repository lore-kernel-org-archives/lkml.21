Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875857;
	b=SVlVfeOHLFZWn6pIPOoYmSQSpU9O0nyaAg7OKxd3Pyun5FS4iFLC32ocqEClohPTFqoZ
	 SGLpdAoBBeg34JuYCCeDNnNrganFzArkm6bkXAIsEw+Db61mEzXxUJqhS7wjDRwSReLrN
	 aTLelhPqixhWZdJCd2zF7YrZ80hGKWCXH8Z1IrJSnhaKPFIITuQcBZJwEieL2j/F2IyIG
	 4ZwON4WL9oXOizKRP5ygjweIRC2L12iMavrcJCVD1TIN8fE/+VGPvEeaeLgpctRzni3Jp
	 3nmk2wLk77iD+XVU8+d7lEJu6XBurjEnXc4x8b0qoPmIPDCiYiI+AJ7QzVCYBHey3eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875857;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=MzydD49R6jH+Pe5qssxfWk4qHGASju/k2NWDV0XPOsc=;
	b=H6GhVYT/dnM2T/Ac0q9yjimZqFW+fdTJ+WbEHbAn8II9j2x3kcWpaqe9DDDdIuWS5twZ
	 dkgnPn97eifiFg7hQ7t7sxTj2F+slvnoKbgkaBjhC+7uZX+uer1v47BMfBOUpbOHiDtoU
	 VMd1abMJl3OlpX6pJJeUEzE0rY3lcBxg/CZTwPGyUvlkBOiWkdn9iupHASsDpcJ/UtU4m
	 ZGqGusxJtI7ZJuzV6uCnmi71o0ush4h48xjd3sMe+AF5in33i0kTlGaHoha/uCo8e6nnx
	 hw8QN9V8MPmj40KD134G0WT1Kg611O4iP3rHY3fe/gaFgLWOdx4/sbW7/ip/OmetqjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6I80EP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B2F606CBA5;
	Mon, 21 Dec 2026 17:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv6I80EP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BB81F000D9;
	Mon, 21 Dec 2026 17:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875856;
	bh=MzydD49R6jH+Pe5qssxfWk4qHGASju/k2NWDV0XPOsc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nv6I80EPhNMCFUL48SPKoTZLpmM6Caf9vh0TnqIIvIixPbXpk5tdOxEcqHY+zYHB8
	 +w90YLqNAp+udm48fOkXByoxRVlITqBG09kmH7h1lLnR+7/KKfbOW5NwGLAGeqh16e
	 85cxVqyeWIaPEoZF9XRVlbMSx20jyUl5COPN3kxT2x6Ku7eLQDE75BfCwzbdw/uXTV
	 sH6+e/IGmzXDy0WQ/ZzFYG9dx+O3GXyCHVguEgAD34Df6j0R4XINJ/w5ByPrYJwh2z
	 PgIxxbtRvQ25I+4XLBO4/4Q7mCBmPSLN6L6lqkU7y/RM7pArrURLAj1hh0dQebF0io
	 0xvLfefkgTweg==
Date: Mon, 21 Dec 2026 17:57:33 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the block tree
Message-ID: <459f02ef-cecb-461e-9ef8-1fd0cbb1cbda@sirena.org.uk>
References: <ayPvap44K7SVmgDO@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="QdQOWv/7SVl9IngY"
Content-Disposition: inline
In-Reply-To: <ayPvap44K7SVmgDO@sirena.org.uk>
X-Cookie: Love IS what it's cracked up to be.


--QdQOWv/7SVl9IngY
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 02:19:22PM +0000, Mark Brown wrote:
> Commit
>=20
>   a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of strip=
e cache")
>=20
> is missing a Signed-off-by from its committer

This is still present today.

--QdQOWv/7SVl9IngY
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspaIwACgkQJNaLcl1U
h9BkcQf8CSG6EN6qR1vjznCa6GdCzXXDByfLLvP/d+GzMaCqlZ5SMNrKfYxgoNQ3
cyaFFHHPIlfrFmyysOLymG15q82mQdjjQFTwsuIGlXJqmsYIcKIRO2D2x4YU9l/8
LIUhHV9M4qtYtueVUpUEyqfjkXdiq12ji05YHQ4tshLAlmhJzZW8qawVvIK000e5
DMcOKAoaiH0/VgybKMpOehK+9j6ck6gp9A37lfI9b/DjrRIzuWvDDyjFfZEE4J97
wcS98iJUal95ZIOpmiaHpuWcn38JHNzogWVCtKeOiBUs2mbYSqPJxhD66Fs2FBAd
BjNIN17GNc/kGd92WzQRc9tpcq7qHw==
=CQRx
-----END PGP SIGNATURE-----

--QdQOWv/7SVl9IngY--
