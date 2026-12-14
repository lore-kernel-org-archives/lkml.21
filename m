Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250985;
	b=EonTlnMvMK6fgIhs7h9GCRrOjEd4ufMi8Xz2A5SiNrCfou5WpcIRZQuANgZMWoVR8WyF
	 RMas0hKIepZzYMXL2s2ecLHvZe4thhptMtIN7dC18wVSaEwJBNuytbKAFbZjXx9Szisj2
	 9sEXBVtbVe2JrRswGZ8klHZUApk12Cu60yng8YPn7HT9i7Q5cKQyJyUpBIB/JIonoK4C6
	 F37YyMk5HdwJlir49M/alhN7Qg8F7rZLhrHl9nvMMeEqrFwjehBsXexndrhP6fugVOo/W
	 /rRdqfv9tewN8X3aeLilW9nEjuurIUjO5t7Umhq165BPm9c9bbNUeBOQKTPpDmw/phQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250985;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=hoJv4cP1P2lwflS14b9ryqH2bUR9NAr+EeOnr/7v9b4=;
	b=rJlxaoFzyqwuO6wFVK6LcALKN7CS/NOXTSTKNZr1BDGDKQ+b7h5gIw0DC/FOgdSMbSjx
	 nf3tEViQ+z8o20AaOOVv2O9FhCzcWpvdDaYd+f9ip+n0a33rMtjxLBIOG3rA1yjdrLehj
	 Cz9IenAtJDORK+511Q0ymUPXaaaUZb/sUHve8Vltsgf9kZRTqlpz3w+LBVi5Q//GsNfvA
	 tT+bGrzhAQzjKWyrQdWsJ8PW8lZl7HRxhQjHW384Pcj5qgkGF5gSpnBHXZdp8XHPa3yN/
	 maEohs6KLCWAq09c4O1D5lCVeS7p+j8E3JpV9Wfc/v3yWRE+SToXICYwUuvN6lNZwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8MeBKBU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12D5606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8MeBKBU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F0F1F00936;
	Mon, 14 Dec 2026 12:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250984;
	bh=hoJv4cP1P2lwflS14b9ryqH2bUR9NAr+EeOnr/7v9b4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T8MeBKBUoa0XB+VfeXRigeaw9ZGiBgLBn9X9UoUJUG9ZsZ1WwPM1DtHncPB1Wog6v
	 Zpy+zWuR1iGwumzZAXcJ+cZa0u4mKPWmhLn/lAeHktJgIWUyFyBZ7NzX2q3re2eLtL
	 capc9Yrgt/CuA1YyodlAYHWX+HBxOSIGWqCDEOjZXzqQwYDfrRm1Gw3fYfHg7V8akU
	 2/tr+3dZSF/zwn5YbVBR9/oX44wvk3PEmXPy5mNR0qsQkScYC0n8SYins57sJDLAd0
	 +wSN6SJ1p5+BxgNnF4vP2F4lxl5EBvn+x3r/UwEey8HEExOVWvsX1mLjddqbeqwAtR
	 6RK42iYAs3Qkw==
Date: Mon, 14 Dec 2026 12:23:00 +0000
From: Mark Brown <broonie@kernel.org>
To: zy349931@163.com
Cc: andersson@kernel.org, srini@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7] ASoC: qcom: q6apm: wait for SPF without a boot-time
 timeout
Message-ID: <f058924b-b392-4007-9230-ba759b078f22@sirena.org.uk>
References: <20261214-q6apm-silent-v7-1-50ed9c7e7799@163.com>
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
	protocol="application/pgp-signature"; boundary="J4JqFJ0pxCdWE9IV"
Content-Disposition: inline
In-Reply-To: <20261214-q6apm-silent-v7-1-50ed9c7e7799@163.com>
X-Cookie: You buttered your bread, now lie in it.


--J4JqFJ0pxCdWE9IV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:59:26AM +0800, Yong Zhang via B4 Relay wrote:

> Changes in v6:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v5: https://lore.kernel.org/r/20261214-q6apm-silent-v5-1-2cadb0=
6d5ec3@163.com
>=20
> Changes in v5:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v4: https://lore.kernel.org/r/20261214-q6apm-silent-v4-1-c546a2=
390049@163.com
>=20
> Changes in v4:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v3: https://lore.kernel.org/r/20261214-q6apm-silent-v3-1-be8d5c=
abbb68@163.com
> ---
>  sound/soc/qcom/qdsp6/audioreach.c | 31 ++++++++++++++++++++------

You are sending many versions of many serieses in a very short space of
time, not bothering to provide any changelogs, not copying relevant
lists and here you're not referencing what happened prior to v4.  Stop
this.

--J4JqFJ0pxCdWE9IV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf36MACgkQJNaLcl1U
h9CrOAf/W15exQZUOqQp6B2wdyoz2hVM93LELDhjeLQRzPsIQZRhGgvK95cgJISt
ZGNZi2d26qURdclSERO/M/Rmljm0cd5okBhXlEZZlrxUFu4/2fX6RyMB0f2j9WG2
8dveTHDzIIMxJbqazXrcXxfS6dZJbT6+Ewtv3FMXGoxAWhtHkO6JnXll7hytL56Q
4lqQrHtaHIoqlOhkwOem4wvpexKImo/vw/RhA6yK4DMVl5ofXvw4E1Xf1o3Ep/hH
dRO3s6+RneQjKtTYyMQGO0YHAeTK0h8IMbkGcEQmiJ4WdV2HA1zVLrzNmvkhIsFD
Mo5jiQBFrZi5A1CeDj+FjP2onMGjuw==
=u6+h
-----END PGP SIGNATURE-----

--J4JqFJ0pxCdWE9IV--
