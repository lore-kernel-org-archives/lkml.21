Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547340;
	b=mNpFXbeTgnzBzSU7bevf7fzanj+U18kTCmMFKsZiaOMVP0uD1HuqHWqJFnOCQ/CYJcJE
	 fyx/xPExasT06+GSQLfePorxveYVGkPfVY1vm7U1dIFn3WHCfjuNckf9QSFE+z8GIwr9U
	 dKeOVFvK5VDW5meGOYtWNrxVwImCUNOg/3rpHI6KDeG8A2pVyDkwnRTjs8vx9uJZ4udlN
	 XCUud02YXg1V3vxToN1m9tjrE+sFEk0+7KPk6/1KUn7pmntHBH3sG9jviUbAT4EMJer6n
	 71qahuK5ukCZaDflvc8c0+YIeSqoo1IicbdEAhZ7YkeXPYjTmDHJfBGeTrr1P2eYI4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=nszjN/mcpsZq9BwybbSsaFiOixv86VTzAtyuc866FzQ=;
	b=yZG3vcAyGCQ57WTKxInKvRSfibhK6ylmBrcAAtcdOWelKoFpsVWgXG19T9gjQd380rPW
	 L6+naaVcJI6f6Hbve2Q05qG/mzypxRELeFgkM9xjh6z3jfl9iNlkrRjKXwJyK6VJConyY
	 JmuobpgUlVfZV55N7Vym4Qh/O7xV5fYgm2CX2p7BEedpVvSamdPUOc/FQVSdgSRTfAkrV
	 /eOYPZKmNxwYogIy9nijRTXj4YgHNF1wG+iI6Xy1SYvDiRzB+cBR0kl9F9JvEROx6KbY7
	 11J08ACQjl5StGerv88EICK7NecUdeZc6VLWoPYpGmL5rnLKF7od40gXJvRTjHr1C/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhLpGNbp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B78606A31F;
	Tue, 29 Dec 2026 12:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhLpGNbp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8031F000D9;
	Tue, 29 Dec 2026 12:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547340;
	bh=nszjN/mcpsZq9BwybbSsaFiOixv86VTzAtyuc866FzQ=;
	h=Date:From:To:Cc:Subject;
	b=DhLpGNbp2VwDXONE1tBlwnLKVagyk87dgeMGb8o8NtzT7Wutd++tbu9syMQZb4kK/
	 QsqTWDJ3GVwvau+QIUfq7Bc7Nh10ezoghJg6K7emfSJ4XRQ9Ki6nJkkneC0c1fdjN2
	 6vGon9k3ETgJv4JygiYBSizOJ9jDm5ZbBMwJIM4SjAp2RShOG1lSKDs31yNgfASNF5
	 f1ThyZ7hWE0M+OMOU/2rYsZNwDmOHbjKLylNIdyRYVL7mrebffgh6iUNbAMWV1KYL0
	 zAx8IMS+LdxJTFOlXoAl29GSn9EBO8ZQL+qO6FmFuhaVq4MoiIo6Y9hJi92iZYKHbY
	 jsHPb5lNwPQVQ==
Date: Tue, 29 Dec 2026 12:28:57 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 21
Message-ID: <azOniTY40owYmMkg@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="cC/owR5TufT18iTo"
Content-Disposition: inline


--cC/owR5TufT18iTo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261218:

The fuse tree acquired a conflict with the origin tree.

The cifs tree acquired a semantic conflict with the origin tree.

The perf tree acquired a conflict with the origin tree.

The bpf-next tree acquired a conflict with the origin tree.

The drm-tip tree acquired a build failure, I used the version from
next-20261218 instead.

The tip tree acquired a semantic conflict with the perf tree.

The tty tree acquired a conflict with the arm-soc tree.

The char-misc tree acquired a semantic conflict with the mm tree.

Non-merge commits (relative to Linus' tree): 20980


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

--cC/owR5TufT18iTo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszp4gACgkQJNaLcl1U
h9B9MAf/dpO9T7SYjmlsuLiwH42xdhaAiUWG5ifgpNr5gFI6DpVRb2+N7RmQD4tR
JULsaE2+S3xI14zI+v4z7+UTmmvzrG9j+PLzGLGry/gYhg9QcWx7hDgFUzfq0Xhh
k1AxPvfR6JKOAs7QYOoeGw2zDYi5OtrbpeHqVvsI5J0MqD9ZtkP4dgu2s+7X8e8b
qmEZ3WLkzmOJiCmU7pBue7atUkVbYyNBRCFSAHVmajcYDYhmkkRXwOXMfy6LBv9u
UpQyKDgb5Jf2MsouTVJpp2GHiTeFJeK4yakwrTC6EV8xIVOO97GkU5skZJePCWsp
jasvjK7ZS44RU/EhbZtGwgw6qxpwEQ==
=IwFU
-----END PGP SIGNATURE-----

--cC/owR5TufT18iTo--
