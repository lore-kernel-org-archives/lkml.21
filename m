Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067830;
	b=3JoiyhZ7IWv7jVQLHRGamCCeXBjcV5Yldbtd/4GIkCY2NCFvypXCoLHp4GADS2wifxJ/
	 B1pgoEmywPTwUsO3hfGG7QalxWWv/ObGqzw3wgXZ2ODaXVLXqxbQkqM0m7oznSBLEs1UP
	 oWtzBTAL8IyctNWwahkvwoIRmGhBIx/mqd1HoFnRKYX6g+Ytz9+GONfdXkD+cttX5kpsy
	 CHhjh78YoNxi9p+O/MJSpJnollKLqaa0fOKYtx8tBY5arKXbqeTxIrtOkZ3qWVe1ssxS+
	 9IrvZXdpTtegfoU4CetZdyhA9zx1M/jzWiO6HkJqBnd627UKCzRzDVvKnC6AHYTdblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=pe6bhz5fmN/q2dLw3d152qafJC/Pb98QGupZDGpZisA=;
	b=yrLNkn9YPllYL7HK+RVYWPi25Q5p7dAFAltRewlF2/cTYkqesWATiUKYHKQCXsyOzU7Q
	 tcIK3VJnTjrJ1Q+ivRWWxmAzn3zc0LUl931qGEDWAEbjZ/kVCh4gs8XW4LO9dJXfhEr4i
	 4YdZHLGThu9/LO62sZUZJS9SiQi1k0ZziCnsDRBjZltgPr+TxulLenGAzS3fAdzbPQWzi
	 0rqGi9qPCEKyj26Q2l1R5p3tEkXDxRSh00Au3WSNlJev/nGAKyjbOGYQ+5DP631eDHXmR
	 +I/7LkSXN32xdHsrg/o9zwrkyLvNBc9GLhyvn1FwORD5XgNkQ/g3n3qjUXjVQ0gH8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqkdLoTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC4A606A325;
	Mon, 30 Nov 2026 19:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jqkdLoTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 655A41F00898;
	Mon, 30 Nov 2026 19:43:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067830;
	bh=pe6bhz5fmN/q2dLw3d152qafJC/Pb98QGupZDGpZisA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jqkdLoTQjcDA68z30xLfSVGA4dUOuEVUptPx47FHiUeS9Vl3PRa4R4jsYAbvdvoso
	 lhxo7K4dXjS0j6cN+DUh1DK6GOf6QhwQ6GTrRUIANLztuOQ+Nj1KMGy7igdv+/zX+b
	 mOLkz0pCcdOauVj8vEkvAjzBZq/u1cItd7LigB4ieBKK2ClhtkE1FCEaH2ZW2xxyDU
	 X7PAaDBrYjJNU2bi4c2Wuj4fDRxBk+3Vk4Mp9A4QN65MtwNrHsIkru+D08wxPEUucu
	 PTnUmLtcOPdmhQNBvfV7lul1rp4iRqZseE1sLyuTJzJJg+ZBDALQl4mfxDPkK0q2qN
	 qieyeQiiPd2oQ==
Date: Mon, 30 Nov 2026 19:43:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the ntfs3 tree
Message-ID: <fa83c834-52a7-4266-91dd-76abe4a2ebbe@sirena.org.uk>
References: <awmTLWPbE1LXJJJp@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="FB2dWXAs+TgCx8gS"
Content-Disposition: inline
In-Reply-To: <awmTLWPbE1LXJJJp@sirena.org.uk>
X-Cookie: The Moral Majority is neither.


--FB2dWXAs+TgCx8gS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 02:26:53PM +0000, Mark Brown wrote:
> Commit
>=20
>   bb27f0622d946 ("fs/ntfs3: refresh iomap before writeback submission")
>=20
> is missing a Signed-off-by from its author

This issue is still present today.

--FB2dWXAs+TgCx8gS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsN0fIACgkQJNaLcl1U
h9A+Rgf+NQ2k53gvxKLiavtesv3bYHcYnSG7f+jZ7ACTGv5xZfeEeXfOM+IQcm/Z
a2iK/0LttNFT5o9moS/VDD0v0WNPP7+sRMvhGOhyuKdVbje3sL5GGs145sUbW67D
nT4H1/XpBRnU2aPa42WxeRQBWOT568g9CrNbypxjeXjNadinx8VbskAYZm3+oJAi
XcBUXH0ISLZ9pdf5701YRmWBV0DOSR1ROQNdanp+YRv8Wrfdhur6M4kzU9dY0MlY
ujFSlcKMMXgikHoREdK2LaFuS56blFXm38STSPs2rlQ9PhFbM0fw+c2IRnia63ok
VOQdmrifM6w6VhjR8RecRiZ5LRxIOQ==
=S1p1
-----END PGP SIGNATURE-----

--FB2dWXAs+TgCx8gS--
