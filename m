Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397831;
	b=uxMwrZDSSpUBZdqi502W2z5drVzcCHaPNd2RKnpoJxlb05vq4fkKaFjet4fApsXis5GT
	 L7A4FWY3J0mohS4e8QFtwGtfiNv+hzkb11ZhoxDdliaVQYSRsUHGODymZ3sxPjGBmAtbJ
	 SbvrzWvdTpC3Bd9o4c6WbISLjScYZFwnqfyFUY41gCPsXBvQq7IX5DB4XtzHq9gWcAE04
	 VI9aI6bzUsxIs1aT1ERmZrcz8iV/0JKphYWQPFUAKcEg41lY6Hk3YqQjBBaOFv2cguP5Z
	 jboToZqLDXAtPgcPUZ1deJ0TbQJ7ADFYIUHZ7YQ2Z/WGJkBES8kaiz1NMiwCVA1FObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397831;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=R+A5WRLSMFX2QZywfyLQSntnOBezOO0FczN7BHT8e/w=;
	b=F7XM3Aug4fDQssSoNryd3UkEILYEWdTXc8GtRX8mYqP9THpFR1jnGR2OgmdrKCFoMWsP
	 oy8aqRwNK5j6it+T/Ypfa9B+KcVvkgX2UsykfjtqviWXhJzn+6qjEQRT3zgpsawA9ak8m
	 JxhdHLagyXQq5R2TdG4hn/hSe1JEaQkoKAdR42KeEWgN1nUull4EUp/hkbIHA12yQ/1fv
	 DgWdxeZ8ofyE7ox6uSX0mJZH/sET+t1700ytfheHqF8NWm4Sv1ZxRG7bkKhGvqe+KrTDz
	 KsZS0+Gh0v8TaBvj+H01C03Sp+dWW7ktb6eULeaIVzgS0GaGBDEoe5POrmIl74/VrRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJBQGy5d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03BE4606A332;
	Fri,  4 Dec 2026 15:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJBQGy5d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA62D1F000CE;
	Fri,  4 Dec 2026 15:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397830;
	bh=R+A5WRLSMFX2QZywfyLQSntnOBezOO0FczN7BHT8e/w=;
	h=Date:From:To:Cc:Subject;
	b=FJBQGy5dlUdQxnj5+CotKXnh1RI0/H1SPNYRzQ2Q15JGI2kvlS5LI/eAccCBflwki
	 AlUH+hlgpjJK7Sax7fbjfLITtQPPnk450x1oIjb1597EzXoPZfIROrmIB8GEsEugnu
	 sRKTCehcM0t41H+zjgUAVsIAQDhRbv8NkSVW7FWg7JMKVjC8/k2Lx+G08+uKYBmctc
	 jFztQgsm8vXmwnj5k8CI8kj6YVZAtutGKmUMTmS3GJpdHJ0LM48c5BO4lil4Qh3Baz
	 aSSknLku2as17HsCx1bGAeEx+hhe08JLhx6yQdQlN4Dhd17w9O3FypyDMauFNuGSlV
	 gR4YB+MKAabNw==
Date: Fri, 4 Dec 2026 15:23:46 +0000
From: Mark Brown <broonie@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leonro@nvidia.com>
Cc: Leon Romanovsky <leon@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the rdma tree with the origin tree
Message-ID: <axLbAqZuydIcRJgj@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="nJ9ENA5LEUtLLenS"
Content-Disposition: inline


--nJ9ENA5LEUtLLenS
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the rdma tree got a conflict in:

  MAINTAINERS

between commit:

  19c729c9be549 ("RDMA: Clean up the INFINIBAND subsystem entry")

=66rom the origin tree and commit:

  f05ad59fd619c ("RDMA: Add a maintainer profile and document branch workfl=
ow")

=66rom the rdma tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc MAINTAINERS
index 1c6d8650231c1,b0793bdcfbc1c..0000000000000
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -13132,7 -13123,8 +13132,8 @@@ L:	linux-rdma@vger.kernel.or
  S:	Supported
  W:	https://github.com/linux-rdma/rdma-core
  Q:	http://patchwork.kernel.org/project/linux-rdma/list/
 +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-ne=
xt
+ P:	Documentation/infiniband/maintainer-profile.rst
 -T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git
  F:	Documentation/devicetree/bindings/infiniband/
  F:	Documentation/infiniband/
  F:	drivers/infiniband/

--nJ9ENA5LEUtLLenS
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsS2wIACgkQJNaLcl1U
h9De8wf9Ec436HJCKkxXYec/t5cHx6DTnM2jPlCqHESNrHsK56VAKFT7X0Fbf/if
NZ52Z5U9NpthcDSmzzEUhURgwr4xi+pLlxZdefrJudVMubh1vHVThVPKzZmsy4we
pPRS31hJ4iK1UsJWuHNqZBmyZye5e1YRCcrKGrSOnEErhIVuUQMKF3VCe1/dc1Ap
dbXqmiRAvWXrjAuTlzLWtvfPjGlzq6esofzvJRI5rhnjg7IbY4F6TVzZeLz+6EHU
IUs70lwbcC2Ba+h3JT34cHjEpksVlxp63WsfuZsj3VFCzsgmOFREMF52qawDGPyA
7Urkr81sK1LHw5nTfjMeu4YC9Ay0mA==
=+MQh
-----END PGP SIGNATURE-----

--nJ9ENA5LEUtLLenS--
