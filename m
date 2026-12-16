Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436474;
	b=2xbzZGlbJ704H6JajoUdunhFXMkMJCSAK/gjB9ZCoGfEfkdz619xlcmHm8cE+v9V4MmI
	 Nc11GidAnYguIY+Ui8OmuwGbgIt1j+9BFA8RPY6NYK77CO1dsPzPgLuJ1CJEB0BCpHezT
	 f85WTKLeFQIrpy7HLFs+PRSPHKnyUulY7mFiRZJ3yJJxTdn3Sb5Cth1A7DTXMJUSXTfV9
	 ALxxxKzvW+fF/w9r56hblXIf6D0fp1stNAkf5A4CvAXEmHMjmHiSBk+KMmeqNHh3ZWU5+
	 8IgCFe55kGoRZlDlSKmvDQDePLLMInS5RryjkhrWmO+d520bGl0OIOqOVxA8LA6LicA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436474;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=GOxrfg9xkNLft2LcW9BMi7AAYWAHYshK8xg8ibwR6KQ=;
	b=Md2IJSV4QqiF8hB6mtGonjQeFH7k1+yYxYans+5ezAFPN8X9CN9pJ5KUyQRmNCIYr+nL
	 K8RpkmPNws9Ayar6SChwSssNZlLa5jKVnjkP1a34H5d30KR7XVevwGZKGJ/wFql8+HKyp
	 5kmweR8dSJR3TrsyE287CwFQAVZByBYmaBDgmH1ig7c8ReNbo1kPDBUfnEcbh6jNG/HCH
	 w+8+FVmyrBk4vqIelbcKxJksgkZn60dFg0Wh6YGfazB+VcOsDPcAth8vHERC+7Tm3TqOB
	 S+dSB/czvU5h/7pP77D/DziOkwj33dvVCNWzL/Gk2Ru7N1KDhwmNqSSUCySY1Rd46tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kh23Lw/a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08D5606A33B;
	Wed, 16 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kh23Lw/a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25A1F1F01565;
	Wed, 16 Dec 2026 15:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436473;
	bh=GOxrfg9xkNLft2LcW9BMi7AAYWAHYshK8xg8ibwR6KQ=;
	h=Date:From:To:Cc:Subject;
	b=Kh23Lw/afr+NKfy/sovJyvLgcl0r9fgVOiYGTjxXmsfI99n3vQGL/PtusiLKLtUOI
	 BkVDH2ZqciEJ7xKlf9L56zdK7+axf6/6/vee2btEmsRiUTd8jdxINohO9tDeg2yPdc
	 SIIaqbAO2LHbbvHUdGnjCm/lYf/gKDg7ibn2ztCKqIrf4yfKKtTIv4ATLlpEp71BAc
	 7NRfdfBQx08ZadjfMAJwcNI2cSrnPU/rA7groocjaAeilFyhBR3l6X8qeb5jWwlA1X
	 aE2m9YP7qHTgzW+0YtBVnGnhVDJrFCH4QCThcarMd1M78UiG5A6CGm7Lj/WZqqI3sv
	 ld3p41JU3X0DQ==
Date: Wed, 16 Dec 2026 15:54:30 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 16
Message-ID: <ayK0NugVhE9_u9Vt@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="y8lA4qqnWL1LYKth"
Content-Disposition: inline


--y8lA4qqnWL1LYKth
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261215:

The net-next tree acquired a conflict with the mm tree.

The net-next tree acquired a conflict with the net tree.

The sound tree acquired a conflict with the pm tree.

The block tree acquired a conflict with the mm tree.

The libata tree lost it's build failure.

The devicetree tree acquired a conflict with the mm tree.

The liveupdate tree acquired a conflict with the mm tree.

The kvms390 tree acquired a conflict with the s390-fixes tree.

The leds-lj tree acquired a conflict with the origin tree.

The vhost tree acquired a conflict with the origin tree.

The pinctrl-intel tree acquired a conflict with the pinctrl tree.

The ntb tree acquired a conflict with the dmaengine tree.

Non-merge commits (relative to Linus' tree): 20351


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

I am currently merging 435 trees (counting Linus' and 132 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--y8lA4qqnWL1LYKth
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsitDUACgkQJNaLcl1U
h9BsYQf/YcjTJB8Elt6sWgKySuQ8XxhIbpuiSSvjuvSa8OOjxiYTbrvXle1xo7P9
rbmjAevN1kPWdG3pjJVpSR8WGUlfWqhl7yldwgj14RtFKmpXDD4CEBenzt9XlhsR
I1XjndBPL5zuIrHaFMD7+O6h3aou/W+DC7F0gQ95wDcfl4ivdT0wquwI2GfZhGgM
/7fXI7mjWkn2HFnlz/B7vt+/dcpQaBeAWbIncjgTLaJIZS7eqWcHM020M2PodI5I
5zuSJSV2FiwUzzMm9OpEbsprzM9f1iBmQ2xX8z1fmUn+CgmUZV6T6U0BNLUDJb8W
ZqE/01GmCjxNCf4G8COcFlSvaVaMLA==
=PHdz
-----END PGP SIGNATURE-----

--y8lA4qqnWL1LYKth--
