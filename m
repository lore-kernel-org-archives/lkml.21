Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517166;
	b=uGJWti0FTeKu22evTs2HWb6ZRhZGAysdJrdTDIRQO/iks227Xa1nR71OmfXaZy+XTc8B
	 VoGQrRHneuDcL3rcjh7nDHR67xr2u5DP511go/km8JE41mWmg6l5H8QMIX9qxmZoQBvF4
	 KtJG9LwAKMhTODy6GWwY/FU9wTL9uBtnu1BKZYc1GNExk+SiYkBd8RK2Rtiko2hVzWYkZ
	 5IBoSJtRgvgDTJSWaNuvGBDOJDWkGyqlUaZcUFbxyt30KDSHgFYTBN6pC2lcLRWvDxDPp
	 SrURRdD8ZOFXokhnSAw34yjOiwp16tdnpIp9IdRh+EUFj676ZGnMVxnRN35lHTkjANg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517166;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=+A1HzX8KaT9wdDyjsUaBKwboMUnwJBgiLwr8xsTzRGg=;
	b=d3d1AI8HyarK9AsQ0/7N554Aie/aeZTjpWj+xO3jJaKJsHnBO28Bdb244NTaauq16lyB
	 eSE+nLw5yiFTk7++cvw2IA/Gec9loSBzyBuHpjrIZpaRE9SXiQ0XsIuYLViHs7yH4tuTy
	 kb3yGhUp71vgQLgaA0YYtZIhv3FR7wF3BU2HMN4sp9Gmvk+UbtimrGVwzuCa3zlwKCciL
	 exQfNWaeV/gofJgYQsUxgnyMxBTib7TTI18dirA70GA1ksC2+VZSVphtiEor8tfn8SmRJ
	 GF2JgWQiffcyNeSqrP69mLlXNpyYVTFCmSOq9QxL1pQUhv/xTl6y/c7Y5ctQiCHvvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giQNewAT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E46606A31D;
	Thu, 17 Dec 2026 14:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giQNewAT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DA841F01564;
	Thu, 17 Dec 2026 14:19:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517166;
	bh=+A1HzX8KaT9wdDyjsUaBKwboMUnwJBgiLwr8xsTzRGg=;
	h=Date:From:To:Cc:Subject;
	b=giQNewATNMmIul+1QgJNm228JqiWe9dMEryuXDIu/hW5ytmXJ5GBRPuHt4bsZeHvw
	 CIqRYulIqaJ3MJ2T34Vx2ce0ZB//GLFGz1P/UobF6Mru4hxhi60GFtJBrc/yqU8b9p
	 V8RmPlqCovSKlXK0NQl3qRyecNsHXyOJb0Flt6TIZuLivh07fH4qxnxae6i979gW1k
	 L4IjUi0gbXEXlJgLKNC+7QuQYlOebN0zOfjyJxEu5aK4si04pwIBoL1857+4Z+gkJQ
	 alRph9iVh6cv1dNKLRolAMk7482f1TtliFxJyJdZuQw4luGFqeTx7VEknDRWLfisjl
	 Vk1PSZ/zNx9eQ==
Date: Thu, 17 Dec 2026 14:19:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the block tree
Message-ID: <ayPvap44K7SVmgDO@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="aFLXIhXWvvISxEFa"
Content-Disposition: inline


--aFLXIhXWvvISxEFa
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  a8a5057be6f46 ("md/raid5: grow stripe hash table with the size of stripe cache")

is missing a Signed-off-by from its committer

--aFLXIhXWvvISxEFa
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj72kACgkQJNaLcl1U
h9ANAgf/Sk1FHxZDvS4obWrOBJr6V4AqnmajTngeCdMlzur46O6YVZzFafUpg1FC
m3YiFwIUSGfv7mCx4WoK+s5pbviRipkmAArLRZHSHfhdf77v/6V5Q5yiOd07u0ct
hNMbw6Z9uLWb6K1nvLjWlLDEnNsJ4Px3KzCwu8SlWhcBpYtPwPBMsmN2FaNkCpJ/
3MRpn6Cp7eH/9uwXXxY2jSX7L6xMgOf2wYGhrfJogok4HVLI64E9SWnpEGRVqZwb
CZT/9lI83NdP15DUfsBIp3HmpCUJhftIGB5AyvZxpOB1cBz0ia3mrnlLibm/6D9Z
najKIVqCGHYDl7O9shkfpMfbTF3kJQ==
=DRyP
-----END PGP SIGNATURE-----

--aFLXIhXWvvISxEFa--
