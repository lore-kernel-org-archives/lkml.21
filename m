Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343405;
	b=bM7yU2i2v6K2/OHc17Rl5UGHMIyBSwSvS1iVAz3U9N5YTEAA/XHcpuNyy8HMb8sH5v42
	 1UJC5cVoMcVqREvpDUcKf0St1f4TuBiUhT76VjbQFPxCiaSs2Yq+KeakZEAjK44tpaoeG
	 TcXixPBO0tlGXr0ijCJsKjSGay50Vc3A+7m230dokqrGwo+dDyoiNfn5IDeMkMpNbFCVF
	 uldAs92zdhKPvF4wGSylt2p55KQDBPz1IQ4EZUP+N2oRcmvup7hAd+omyWWXe6I1cltKm
	 LBbl1BAtpYl2QiBQsORDMnaOBQPIelPp0M9HwwMJ1lNy7hSvUB/+v4F2R42ygxhiH3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=EgatiR0EumKVquYmJ2ZZVhKtTN9+Xv8s7voSEcTUQwU=;
	b=De7QB+BP2gNbwMIvO3lZTNdVbNu7FQTHoj1sUHRW4/9O17g79R2fnGlGrFe74uP9FeJl
	 k1jlOZdPAxE39TS7VKruwK4+CppiY7ZW05iNYicvniFjeBHqe2my7bW3sJT21IIvojF7e
	 hr3e8OMuR9KXEajzoEPOiVOeqDT/0FQy43+U/4FT8rs4M9WAWCcJC88kHL5chpgJShADM
	 OSIyPfOOD/G8ae0xvK/IJhGUtbUx3/J6IW/1tM3VEuxmFnaX9zWbZTBDIN5Rf3tecpSGj
	 dMeDTm0GyGPl1zuzvoWDCXsApyK8Q+2qb/j71CxrgQfHTlmFtXweC2iPCiiAbBjIZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZqpTY/v";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E422606A31D;
	Tue, 15 Dec 2026 14:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZqpTY/v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0CB1F00936;
	Tue, 15 Dec 2026 14:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343404;
	bh=EgatiR0EumKVquYmJ2ZZVhKtTN9+Xv8s7voSEcTUQwU=;
	h=Date:From:To:Cc:Subject;
	b=BZqpTY/vJzzbhuupJvjMj+A0Ul3j9aH2xNzNHgCw4RNAe6EmUfxULU7OGzSs5PxsC
	 caghh4BW+SmgADAW/Cc4LrF2vFfuHoVHeP3ASvud02N8NI0QnySISIRtqrLVUtwiQC
	 j6dOBUljy879tNJFlnhjH4D7ESGF5hyR63mua/10FdvyYLT6LMbMw+ZKQ+LCmUEFhF
	 ZZ2rycp7u20RvDWypdJnojdkF//3YKtwnkFk32FDF8xptefKGpxMwHAbaAUBwRFizT
	 Ge5WmTHJnmie50N24nglrwGgzYCPuj8VMgJ6o3ndh7HmpwWXwGlx0VEd0IpOoxmJGM
	 rUdmQGE/Nt9sA==
Date: Tue, 15 Dec 2026 14:03:20 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>, soc@lists.linux.dev
Subject: linux-next: manual merge of the net-next tree with the arm-soc tree
Message-ID: <ayFIqFBEUi3CuW-j@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="zf3DZJ83UWOVoQ1k"
Content-Disposition: inline


--zf3DZJ83UWOVoQ1k
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got conflicts in:

  arch/arm/configs/footbridge_defconfig
  arch/arm/configs/h3600_defconfig
  arch/arm/configs/spitz_defconfig

between commits:

  71a0ba7b39ad4 ("ARM: remove legacy pxa board files")
  e6f3817ff3caf ("ARM: remove footbridge")
  aed54038a668c ("ARM: remove sa1100 platform")

=66rom the arm-soc tree and commit:

  8bfefbc8a6569 ("ppp: retire BSD-Compress")

=66rom the net-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

[Removed the files.]

--zf3DZJ83UWOVoQ1k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshSKcACgkQJNaLcl1U
h9D/Egf/aVfe92eGUoIXIuIpp+0nqMUH6HiAhED+XPfMUnWJrSjbPjWdg2AzIuxX
3XVrRj5bDKKuT4RlWKIiWKaCevMAoOQuRILrCfwztq2Lgg31c/+iEzX3hGA1vEXF
ry6gyngCgm8bRvoRcPm8id6HtlesM2zPFMlvYbVNFlYsmTu7A07DXnQ0tFLpG3Dc
EXJHE6C6DkQLgQEEedCDPvepg0l1Mx4QtDm3YqiQamRusdAi80exC74MXL2ud3WA
M8uATRhstahmeVajj1ncrcrDwbecCqN5DOo4vgbnpVc2Jo7zM1xjrHSO10dEBJPz
cmntLFFWw0RnfoOj0aUyEm6WCwiG0A==
=R/2n
-----END PGP SIGNATURE-----

--zf3DZJ83UWOVoQ1k--
