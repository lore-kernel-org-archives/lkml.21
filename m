Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834064;
	b=vJ0DLau2Q5/I5VvDHirXAckJT+GXwqnYCryXL7GbpC97/tkJmpnu4bIxenr63+VxmB4u
	 D1fBDpCnr6tGp7MtPXcuIhGX6O+rHj5TkxPFpwCy3N9xeNzFMotqwAamW5W6g7WSH8iW5
	 dTcGc1CwuRD7CrfhFrZJiMyIAcPpQmiIaGHnC6dFnES6f6Re1Y25uVS720Z9lDRa1LGD0
	 4QvSbEIfkMrJ+pv2ZDzyNsENOdn/L1hfREkoaZIpGl4j1r9jPH3GUW9a/cl5cxCgufDoU
	 Rx28YELkpgm2/bYbuIKu7fQGo1l6rYHy7Rg2OLWfdz1kOIJ9T1pP6BquXMoWHkO80ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834064;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=zWeJ6bB3pqVOuBhbod4+9r87XFK2qUKqYQ6KtKIS0Pg=;
	b=miOdDQnCxqMx7b52UKSXS1TYgjSC8TnaNqftxIc02b5dgmieAppB4kzNCxNVHNi2tZx6
	 O5BXRXq2OOPx7c6A7l8QdaKcosccH6BNLpZoLJlykYSXq48GRYNPc6Z9FjwDB6s+RzX9h
	 rHFXZBF6TevCG0XUNxnKh+8jnJ7nemnfb0NU/dRbVal4ViapTPjCxJWZM57XmcAaJBRjJ
	 rmR2WRavcr/EaoGcGNjm483a/nNZ9yFWZ2brHM/MDyrPZ2w6EIKc3uYOy/EsuR7CxaPLr
	 X6eZ58oUbMcwOcEDaDOiqGjli6a1YHUMfMkEjY+2ba3FqkgX6/FkC/wECtV2/SQjINA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAOuC90P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877B4606A690;
	Wed,  9 Dec 2026 16:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAOuC90P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84A761F00A11;
	Wed,  9 Dec 2026 16:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796834064;
	bh=zWeJ6bB3pqVOuBhbod4+9r87XFK2qUKqYQ6KtKIS0Pg=;
	h=Date:From:To:Cc:Subject;
	b=LAOuC90PRsbg8cyJVyCVo0o+awGxSZ9R2xOi545rS8m4hINxZ01tBNfLAffQzYSDS
	 Pzr0kf1J0CWbeYXARcGA8Byr695z+xmLwS0ci+L07wdYyIDJTOTwySTHPZ/hYdlt7I
	 vB9MxhyjVNKhCDM+R963dN3LyBDRsiGxedbQRPLrkTlbypeZC5uUGGih/mjGqU44zk
	 Kyl/VHG+ko1tY8iDRnPjZML4pYc75AFaOmhLIzdxugjubesq0Ntn0C1rS+nOx4t9tn
	 wMQa02J4I9lQO6LEqbcrJlhuSmCFYHmuB4FfB/ujwiS679c5m9h8fPWFHBzlE/RCRp
	 T6ztqtCmEJyLA==
Date: Wed, 9 Dec 2026 16:34:21 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 9
Message-ID: <axmDDVcVhs1Fvv6B@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Ag9ISBkPeMwkgXQr"
Content-Disposition: inline


--Ag9ISBkPeMwkgXQr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261208:

The drivers-memory tree acquired a conflict with the origin tree.

The hwmon-staging tree acquired a conflict with the broadcom tree.

The jc_docs tree acquired a conflict with the mm-nonmm-unstable tree.

The mfd tree acquired multiple conflicts with the origin tree.

The kvm-riscv tree acquired a conflict with the origin tree.

The tty tree acquired a conflict with the kbuild tree.

The tty tree lost it's build failure.

Non-merge commits (relative to Linus' tree): 17540


----------------------------------------------------------------------------

I have created today's linux-next tree at
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
(patches at https://www.kernel.org/pub/linux/kernel/next/ ).  If you
are tracking the linux-next tree using git, you should not use "git pull"
to do so as that will try to merge the new linux-next release with the
old one.  You should use "git fetch" and checkout or reset to the new
master.

You can see which trees have been included by looking in the Next/Trees
file in the source.  There is also the merge.log file in the Next
directory.  Between each merge, the tree was built with a defconfig
for arm64, an allmodconfig for x86_64, a multi_v7_defconfig for arm,
an arm64 build of various kselftests, a KUnit build and run on arm64,
and a native build of tools/perf.  After the final fixups (if any), I do
an x86_64 modules_install followed by builds for x86_64 allnoconfig,
arm64 allyesconfig, powerpc allnoconfig (32 and 64 bit),
ppc44x_defconfig and pseries_le_defconfig and i386, s390, sparc and
sparc64 defconfig and htmldocs.

Below is a summary of the state of the merge.

I am currently merging 439 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--Ag9ISBkPeMwkgXQr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsZgwwACgkQJNaLcl1U
h9CSDwf+NLeJiAmVNlkjnC1o2zQnRpViKSoRe07orL+qrl2nX4+Y1rz/sZWDK1Yy
2O5zO1EaNofCZotRV9nZFmAnnkwgE2kajZNFs6QlUIcyjO1yLxBOwzJi3tapWKeU
Fl7DyK/rgVx17mYqMOeaVONYIdkq/AMq661Gq0X2X+tVPfVr84xN8SwuKexUQM5A
qBwq7bxRDJJLz1QnqRz5g6B8GHqyqQpxOtAjtSiwj5OREMrmZZIYWeCHQu2ihDvC
3LqPEDw+jfnPsJvNCFc3YmA+T4yhJhkrHfiELc8u6u7zBPYLOYZSgXIkFrQbhbVP
VHi0umVWPHwyVT4+Gw6uEP/B5n06Lw==
=jSoi
-----END PGP SIGNATURE-----

--Ag9ISBkPeMwkgXQr--
