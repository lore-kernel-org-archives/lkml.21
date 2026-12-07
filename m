Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669350;
	b=H6mBBiRZ0BEhV+AQb5lEKW6Gv/uAyV+PRVA650YMAmByyd/5aarIHNyn5uFIC5g5i1zu
	 OA6wUpTmluQ1L9YjIhCue7mKAbZdJHgoXvLe750pC/xp8qM8M6PEjWru/Ac+sNyBNQI1v
	 tdQnKSP/pT1r2wA8/HL80AkY0bWT4eZ5EvQXhFP9gDdUbmDq95us9AN5ypt30ZUcAcnWn
	 67gjs1EkjDvxxcoQNPJzNpODIKcpkhVDUeiEdfKFAHNSdMSea5K3eGsq6H4etf3e43v/t
	 qwJCB3XIJcTeXe1grv6BSxnRWCVgogw71MQRXcsRHbdIZcit0h9cuxLHuC1gruB9eiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=zBp8QTaTyp59Nco++kvvaYeJFEJUhnHaLts8CwSySM4=;
	b=HN/mSFcaoKsfw0K1JOOJ3eJHOvyfeOQMTkzqavrDh9ZTK/Z1/s6Ec7XYcG2WHFQmjUsa
	 Q8VMC8q0eVkp/8r/1tmfoon2JrAVRCwqhBRcUL99OcpERLsMByLt1NTKXNXQN2q5UnJ9G
	 4tzcH1o4Nboj8hh3PFkUo+Ws3dPl5TDHfiN8OKqUIiQxn/VZ7OZ52OwncHsT9yleeRmYm
	 Hn37+SCXHvn2AHwNg2sxmqbD57HubrxDPa525rn+V3QTagIRJqikbfdlKc0XYqOHcaEX7
	 sUBPITHB170V+cumn1wpTwsjN4tOefvS76jI9tukQM1eY0jNFcZ5QArGnaPRs2JblHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7b1wBFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945B5606A31D;
	Mon,  7 Dec 2026 18:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7b1wBFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4283A1F0093B;
	Mon,  7 Dec 2026 18:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669350;
	bh=zBp8QTaTyp59Nco++kvvaYeJFEJUhnHaLts8CwSySM4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q7b1wBFr2MFZKDtXhmi7sT/Dc9nJsTlv3255nouwDvId95g+FHO7wetQFeCuym6Qz
	 BpPl9rXALr6fjh+SxDADN0IYLA7/qT/vL4EMGzihO38zr7j3FQwCrPeEc+RXpTqmoA
	 nHCROZpw0mx3s1aSjRQxcIEHSXGvSLW7ujHm24xGolIYMVzYq7gCRrrHtD2tb2I5JG
	 OX2NL/RNvIfmAbzYfbFuZkQ1A+zecHFABOqyT6Z5a6nuWjnyF7i8+TS+d7SkXgcqUG
	 vltqKREmUM+3JwgLHchFf+RHflrb/sxneoUnffEjyJskEtM454qq2B/69Pz5uUorBT
	 sRPHr8o+QwJIQ==
Date: Mon, 7 Dec 2026 18:49:06 +0000
From: Mark Brown <broonie@kernel.org>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, linux-next@vger.kernel.org
Subject: Re: Missing signoff in the vhost tree
Message-ID: <60b5b67a-34fc-4c63-91d3-3d005930a95f@sirena.org.uk>
References: <axLbKbYtJsIw8iis@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="R9VCr1BRXg3+Q5F9"
Content-Disposition: inline
In-Reply-To: <axLbKbYtJsIw8iis@sirena.org.uk>
X-Cookie: You can't get there from here.


--R9VCr1BRXg3+Q5F9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 04, 2026 at 03:24:25PM +0000, Mark Brown wrote:
> Commit
>=20
>   d849109353abb ("nvdimm: virtio_pmem: reset the device if nvdimm_bus_reg=
ister() fails")
>=20
> is missing a Signed-off-by from its committer

This is still present today.

--R9VCr1BRXg3+Q5F9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW/6IACgkQJNaLcl1U
h9Azdgf5Aar0dZ7E2NFz3DYDVEPVcMF4lOv0LKeSvtwY/wwEfoWMq+RW/y3OwI/V
bTkRhrIVcLeLiOd/GPT3TAwnweMJgeNOpaUN8DM+jHUf0yAGY08glY9ayOMBlVse
XJcwLgZyCFk4H9fGb+aNMWKcIfLtv9YIgqGljR/PRYI1y/2a692CEcNbQwWKL1LU
bJ8MZpKBKxG2F67kjEzniBYHjV3VsgsvUSQAy5tjvBSVPfS5J3CVen8Mm3vWTAL/
Lz36evSgOS5uj8F56JfaeuFptmEGY2EgPVwxzYj0iq0jZwLwpjLuo/49s83wrI/h
2Y5A+6RRDhmRQLYUTgQWuRwi8B8+rQ==
=1lvW
-----END PGP SIGNATURE-----

--R9VCr1BRXg3+Q5F9--
