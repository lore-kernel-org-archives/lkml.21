Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547248;
	b=zfjW1EKvjdpgMTjpOXNoJnKU/V821uEmLHQV410yMw7p/vDLipMr6H/8dkgyq9uvvOyp
	 Sphf4lorH7BKvrHPdYA3wwHaolGOj8oFdDSAI+12HpmxpWyJVfkvqzc7XsF8JH761Zlr8
	 9dRkS4CdLAJKIm1NdsCcLCn2Y6Wm7GRVTc5dElP5VDa8Y5F8Veda+RiPsMKoq0cDyoUze
	 VG6sikGddD3INxjES3VMFXREvCX3CAsTOC4XpD6hoBZ7PO6LqJwxcKHuIyGI+H82TsZ0h
	 9wlyWby4+zw7uz0QFtDvTGDm3nqsDa5EimKJVWvNGWDPxwHWSmVelIM9DKjoSDmoVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547248;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=1/3LMbbxJIPf7E7DFQbt57C+NA6hF7oDfWTCmtBCGPI=;
	b=cEqfKl5peYRFqaldF6DNBXMpCoUABmCS9tnRy7uID07PARpBysUx4WE0zYxyS+Ac6eIs
	 p3d7+ZsZ0PP99UmU7zBES1XM9mhsSWdat6PHrv6Q4iqMkww1HLURqDs/0i7Qlt2L2Vp0h
	 uRleWDvHMLl/B2VIaNcOCTd+gLm9IwaSCfZTc1NouNeiiVmvnq3h+pzrjF8yVn0RESxi6
	 TyF68WsCreo2z/pCSNulIZZyepkc2KFXrgjdyYOG8rdEyEJQYbrp7CnN0ZKuvUQOiGzPw
	 T6CB/+D8b3fe5M7lndIfcT+KKe6zDMkbEv29Caz7Hu6laGxvfEjzjd8cdxA4vH2yhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fniX0vae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF2C606A31F;
	Tue, 29 Dec 2026 12:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fniX0vae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92BD61F000D9;
	Tue, 29 Dec 2026 12:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547248;
	bh=1/3LMbbxJIPf7E7DFQbt57C+NA6hF7oDfWTCmtBCGPI=;
	h=Date:From:To:Cc:Subject;
	b=fniX0vae6UWWYxTcLA/UgzNa03yJN/xossLfMCJba7qeOpXnqtuVpO+zW57I4vmno
	 RVbrNvAQV6cnEnaAKLijlB+Ca/lQnVEMSuwC0xTthHUPkSz3MUW0jUMalx7OQxg25N
	 iec1hcSC3hqu2G6fVgs9LQuMydg8iIL0YEJqJtBK6ZErphPB6bqIjUrio+DETlDbvh
	 qXil/qdbRynYnPBz41yjhkw6U3sA8nNOla0bsL+Ed0XaH+dQozAHLW3+/YcjQreXDg
	 zWvELxpP9crqUxzaT/2teNxY6JwZWA4nw3643I7vpmD8AFVvQgNe1diPf00CfzVHFq
	 yMJALado99AKQ==
Date: Tue, 29 Dec 2026 12:27:24 +0000
From: Mark Brown <broonie@kernel.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Missing signoff in the block tree
Message-ID: <azOnLG6sTPud5bDM@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="TILOfkC2qyvuNqmp"
Content-Disposition: inline


--TILOfkC2qyvuNqmp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Commit

  053203ff7e4de ("io_uring/kbuf: add consumption alignment for incremental buffers")

is missing a Signed-off-by from its author

--TILOfkC2qyvuNqmp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszpysACgkQJNaLcl1U
h9Dragf9HzHBtY21nyZXynDa66lrMuhlHeWTBK+fOmjiO9ySxVSvLE4md4965PHU
+r46JxldPsgv+zIUfW99BNtJ2uRVfzvpxtVje0NI/G+SMp3X3qFsqmCZvEQrm9K7
gpFI/EPLfa8f0fnsP2tEKPpw6Kc03HV6rceYNXx+HFQCp5eOpGqNUKkVHjLAIA3E
YSCaPaEKJ714G5UDiu5v4L6PdzF0N1YG6NDTBmHb2Oa/K6WCGRjzlIVXi3qeKdYs
mJYSLIw8cJJS9bV24ViV/pt9KMzoEWzDrKIbiBeIGy7Qu8GnvJ25+/qEbMT2Cip0
uESTpkXEPb5mD42EqXwLJRs/u3ifrw==
=qHV4
-----END PGP SIGNATURE-----

--TILOfkC2qyvuNqmp--
