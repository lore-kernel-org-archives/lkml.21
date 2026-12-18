Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613485;
	b=WUzWXpw98bk0Xyp14otwl6JcICpIUnHbJtagwPW0uJXJGUohB0j0ecIe0BfrxdJcBFUo
	 +kfVEj4j8pWB/UuoM3Dwf08rhcXtt2VVu/TO68v9U3qTvpH0lQxeFP0D+8OxfiuN5uFg3
	 LZ6/CnRhgrvb9NN7p3G2mdVC8U/bVRXa8T+hpSMYMpMfxyN8k+lwdaNIDjzkBr29N9VU6
	 bEJL+Xr0zcHaZSDrUZGfDoD/fHnT3y7YyUA2OdgrBHv5kRnyiO0e4xu1tsPSbJj8DTAC0
	 nVk69V2C4P2wgx9mxtaBoyqfS5HbDNMD12L9pCjxbkXTjmQ0ppWyo6Ol+xbF3I5PIBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613485;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=p7wDlI2tI8i9pKF1ioQUbZ0mYBkKribYtrlXRGXu9k4=;
	b=pLS2aC1Q1Rrki350x8v0Z2/dLp28zsadLBXeYdT0GxU4Zo3TI1bf4ShciP1kmVfdbZ61
	 aE0JOSjg4aPgsF+WGhOAwonzax4d+i6h5yVgdGAPFRkhZzCw8K+Ure/h4NlE1PbpvKj6k
	 voNVNJQWUJ+nrUpyJSyGhfkB8JyPF3q41S6LkHTEZBBulinndd/9S0qVWlkK1c7Uv4lGZ
	 B4+wMwqwPtFcXgMeFmUedmS9AI5fxn/NpLDa8SpHdlOBSOC2dhkMrYbIfEv6QiQRO4TI5
	 eJqrWHfJrBRdvDRqsDIbITOlJAPLuI+KIMqYAPuywRnlJ6dW8IJXEiht/0dDA5LXeeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/8+k/K2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A7D606A32D;
	Fri, 18 Dec 2026 17:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/8+k/K2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1E11F000DD;
	Fri, 18 Dec 2026 17:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613485;
	bh=p7wDlI2tI8i9pKF1ioQUbZ0mYBkKribYtrlXRGXu9k4=;
	h=Date:From:To:Cc:Subject;
	b=a/8+k/K2a1zO1wBqZYAWCWR95Y49vZ25Ma1EVC4hiiR64NEsE95Xceia0Kdt23mU3
	 PSoB+FLZVazsrIKXrRZ0DKlTMBzOu5iNQlxVarGn860M+h530SnAvhkQ1bOKBklkzV
	 a3mqa/W8/kx3Eraj/ytDG7lFuabN19Ml1+XcNWi2mzL8mpyY/9/mXX7PhulnxGL7RA
	 MZvh1ch6kbjeUbNXHnzgRsxw9wwKle5wtstlzqkLVKoL08nzl6uS91vEQ+0EV/L9ER
	 xHV12xofM1r2F2eiwyCzM4cQHiBSMf+k4+dpyOLFDgVGIRYhz7ewcmTzXtzKJeZoZ4
	 Rrgzufqb8cwmA==
Date: Fri, 18 Dec 2026 17:04:42 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 18
Message-ID: <ayVnql6otBV7YV9s@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="OSNkQB+TPAEjF3ET"
Content-Disposition: inline


--OSNkQB+TPAEjF3ET
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261217:

The drm-misc tree was dropped.

The mm tree acquired a conflict with the origin tree.

The pci tree acquired a conflict with the origin tree.

The drm-xe tree acquired a conflict with the drm-tip tree.

The drm-tip tree acquired a semantic conflict with the arm-soc tree
which I fixed up.

Non-merge commits (relative to Linus' tree): 21015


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

I am currently merging 434 trees (counting Linus' and 132 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--OSNkQB+TPAEjF3ET
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmslZ6kACgkQJNaLcl1U
h9C+4Qf8CyGIHNF9i3CrdHVW2bRgQMuE85ce47tVlnsRTtvLTvDxig+eGKPhWohc
9iqMwZwPZ5k1GkYHXP3YKNvoEb3B26fU+4dedTtmpk5fRRRkmiyJqoux5GnAt/ur
zlPkUT4CEgG7cNR5KhPNwOx/Oq3NLPY+a/TudcBLUrKz3ww85WmIfOwD91wpSgzU
/mCqph+N7UGceOs7l444h8WgrvxHmteLGdISKEcP+t5FtZ5DDtmM9RI9nxOdxH5T
LVetrI8ZAu+ND5/B4jeHdFgEeUHGiOwqyICXOgtVRUQ/C4HKkwGpvMbnNmbnIWLu
PD52oJO0Ngl2dODvGRbZCfwQ5QeXvQ==
=/L/t
-----END PGP SIGNATURE-----

--OSNkQB+TPAEjF3ET--
