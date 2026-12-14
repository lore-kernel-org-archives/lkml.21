Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276407;
	b=hwr0TRwD7OmnK8MGbxaF0lrHnf/zBytBEHdpAEPe36XTv1WDhT2xmKWFIiAYvtgzO8Lg
	 FSjg6ti7ur5gHGxiluIMnJuCBYAMBWbp175e/ukx6v7fGxvZWnSfhmbRgRdPaX18H2xmH
	 wRkfSrfg01ZB1Sv3OZoEUKnGHW60pnSwGHyXtBgRlSNzvNsrlPEVO2/XixyM5IXEkRVHg
	 biU0fYqOfPOxicDCan6fGzznikxrlis5+oFwimkTNYIJndwFbJQqU3aGFRJuzc53vZRTT
	 nY061dsrjjHLMQkL1a1wXxhldKuq9atLN9cNe9v+1wW3M88dteE+xoxDxDBijBZJLmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=A7eiYd6it9MJiENGJZ9XiDRs3SFWv9juoPa5iUzTAT8=;
	b=jbxt53yqrn7HuhOw55V6lNFCGdqhgT6psEqn596N76EXpbTIj7fDR4DuMW300zXVOAG3
	 6kVN2vz3sLBAkd23EffDK7bBKA0jIxK+8x4MqWbEJ5V60DSaVDVgID3KrhaZmCziOWYU7
	 XSVug+4iqYmkNkDj/nbDI1D0aO7Gf0eD8bJwFEPjW8THYkaZuRq8ellE/Yu65M09nkot6
	 qfEOvNQ1UZOVeYNWgXKz8RtQ9aFDu/XxCJ1dyBHkkSdCRACEUe/jwgVSUiLLEiQSBZ4kM
	 G7TkyeFNIfB4dLFdqeaGGhpLojdPFvkuRHQ+OB8Dz06YD80j766gHIZ+CIM8bjZ9kvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF43Bh2y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49783606A31D;
	Mon, 14 Dec 2026 19:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF43Bh2y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534D91F01564;
	Mon, 14 Dec 2026 19:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797276407;
	bh=A7eiYd6it9MJiENGJZ9XiDRs3SFWv9juoPa5iUzTAT8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LF43Bh2yEzE/VwveHj2snicQnBNY09rpVshJm4WtrOpvIV2EekQkSv5CYjiRDRE6o
	 c/G/SCSGry68bP3zq3SdI8f1+er7x6sViB9DFUxxATSbL9H6YsU2nL8S+Ss9OhsKhL
	 Ogifu5T3AX8UNuRWx6lQkCj4M+xGVRpvMH+VdUsDlamMBxe5QR4FvFPxKw8/gsSSab
	 YPXmF4+pbSCj+X/Y9Z2KlxSyZFwtW1csnFlf87gA6OD2i/G/xpDaDqyGwiQnz36Ewa
	 k11KoAJEuh92Brvv5KPyMIDKfdswftE+OCYtLYObGy2q0zEg8eNXNq/Ijcz3Zmbyxy
	 unWNK2KzZt5Tw==
Date: Mon, 14 Dec 2026 19:26:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the watchdog-fixes tree
Message-ID: <a402b8b8-c442-4db7-a199-deaedd1e350a@sirena.org.uk>
References: <axvqj0RbSsk9Qh9o@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="AbX7UFn+4JPXnL4e"
Content-Disposition: inline
In-Reply-To: <axvqj0RbSsk9Qh9o@sirena.org.uk>
X-Cookie: Keep away from fire or flame.


--AbX7UFn+4JPXnL4e
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:20:31PM +0000, Mark Brown wrote:
> Commit
>=20
>   3ecc88fe847a0 ("watchdog: dw_wdt: Guard shared IRQ handler during syste=
m suspend and resume")
>=20
> is missing a Signed-off-by from its committer

This is still present today.

--AbX7UFn+4JPXnL4e
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgQvMACgkQJNaLcl1U
h9Cl4Qf9HjM9nE+bsfMFuQ2RbXREAzUcCG+xsuWa0Asue6c47WymP4OeUB82Z2S1
gjuMNmsxOLtZy74ybpjO3HOlx2nA+wo3YQ1pWQVHETNijIKHU1274QLZy2SRZ1bj
54VrzxuzOEYtTIeTuV5WZLsdu/hHMo4Zr+NwoEBLecj4xTI5h/L7PYGP7Kr+UPVU
4PXwPb5s0AVjQTjXrLnDL2OawvF/qoKlYTlvvZ5ZpUVicfB/KwK6gufsPIxMWfvZ
5ocRskBFyAxwc8yXMOMCDBQuruQtsvEcYxMyH6GykziZQHfmMu8vtIZSVwKhhUMD
7MpdhIfWXzyVbcYRu/fnI0oe+jVuYA==
=uFPn
-----END PGP SIGNATURE-----

--AbX7UFn+4JPXnL4e--
