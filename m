Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347423;
	b=rDBimLkNJ6poE8XHYs3ff73HB9iOeH92Daaa1hx4FeyaP0/wv0CJrRJQWv5z7ztmrcza
	 VSUhXYB2te3ObnEgT3/Hwx8WBK7OroNB72olte4zNipkMS3dGHyiOKI1J6qkAuuZBWoiZ
	 Oy/1UIgMUmgMRZKiZCjgIdvApQg0foM4WGqATxYWO2Heuek5LKuJCUN0rt6HGKyJ+VoPF
	 QKakPW1iuwOX/qOG0r49ytxWZ+XuJwLgmLXbCHc8n79HQRTIbfFQC6lNCJxjv/7RRPP/b
	 ekxXb4/8+9vnSVCtJoNrMWijMgY7Iybdx+m+SttCYShOijnZLkm6wt3U+Jc883CCGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Pij0JHiS/Jh1yOjLnXc1wAAwkRGKV+YV8IEJCuaJx+k=;
	b=Eu1aw7fXFl8DkfB4uXMSM7LKVP1nigby8i8wicft5yj+AHb6NSWjL87MqdHEL3PJXluL
	 RJhNyV43YWHqi/TjzWbwnR2kVV40QGJormAEPY23FmJ75834p2aX1r9aT9tbpay58Ac+X
	 xQ8woWRfPdYeLE5h5lVNsMOSe2Xw2dLxCrpU4Vqj7Kf4vewchREmQyvFdAFJRqUa4pcHn
	 EU1ATm4SmOCNhrudKb13Vp5O2ZHujSStwHvYSgIewcOb51jhCeavnDoxeshOANmeDeSBa
	 lnvwvyxpWf4fixfE4+MEz0YyxtvTIrJR5jYS8+6hrCFzQoJbLo5+EF2p+FbDEKdpUpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkvBHgpt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5EA606A31F;
	Tue, 15 Dec 2026 15:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkvBHgpt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC651F01565;
	Tue, 15 Dec 2026 15:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347423;
	bh=Pij0JHiS/Jh1yOjLnXc1wAAwkRGKV+YV8IEJCuaJx+k=;
	h=Date:From:To:Cc:Subject;
	b=GkvBHgpty8pPC7fSfUFuoU08+mZ+rNyXgN1aBH9F9mpLn23tBwd1L9WZlXRVcekbp
	 9KBgK1tNJvis3D3Q0cZBBNX5EFNsqLRzMPQ9lZJ4Yy+/v23FegV1KaO2C5Ycq5Wqng
	 KxC0P9bZxnNAamZWjNRF3lySISESozW9NsEnf4+zj7Ifign1Tb0dGkspVYaHBDnVk+
	 vuWLTNLCr0tYDhJZB6JdRmIzwXIkVMqntTaTS2BZ2H3Eu7RZwnPb6oHyyhYVCHiAyy
	 qPKSnsAgJ0qJZyVikUSVm1kQ/NQrTNxq25bQkUwm0+CE+gjYRj/gPpXeja9F+ed031
	 S3i0zivzPSWjw==
Date: Tue, 15 Dec 2026 15:10:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 15
Message-ID: <ayFYXMvsjRRE4ujb@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="/d+satLn9f/vp08T"
Content-Disposition: inline


--/d+satLn9f/vp08T
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261214:

The drm-tip-fixes tree replaces drm-misc-fixes, drm-rust-fixes and
drm-intel-fixes.

The hwmon-staging tree acquired a conflict with the broadcom tree.

The net-next tree acquired a conflict with the arm-soc tree.

The libata tree acquired a build failure, I used the version from
next-20261214 instead.

The tty tree acquired a conflict with the sunxi tree.

The char-misc tree acquired a conflict with the scmi tree.

The soundwire tree acquired a conflict with the origin tree.

Non-merge commits (relative to Linus' tree): 19619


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

--/d+satLn9f/vp08T
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshWFsACgkQJNaLcl1U
h9BZ1Qf/evjxpyh19dXoGhVEir8PsV6UES7VWNYHlUtxeiKcBzlJaWN4B8+qOXOg
dR5kFZmwN8BrEMpNEAGvqYW9/w5DYQz6ZzNaMaEDYeoVqObsv/0c2e8TOmL974rr
Mklp4F7Xo8vvm3dL/Rjmp0UTL4MT6p0DVXyTpDkMuIRab0Yp2+OHpq9iD+lSsAup
xSm1tmQLSlOEu2qp1znxC4mODUckDO+jpJPYIOXD6qHQBK6N4qbdYMuubctOyMBP
Nxr8h3F53+pqZEJx/jVr6lNT8yFKXDQ2Za/6letny/uqoMGxdeYHyQj8b38AUmmV
0vIDdfjv8VlzJAnZRDBBvi2rNZkNzQ==
=A5KU
-----END PGP SIGNATURE-----

--/d+satLn9f/vp08T--
