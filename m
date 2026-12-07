Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666227;
	b=AkbIULUHhLKU8/vMtj3CdTWh++H6Y3/8+iHFSYpafbwpRzG4CFMvI7cdksgfeqecEQ1Y
	 xinyQVruX/sgF06RP/43v65VgYliSiyna2qINWdM4DzC9Hw8be4r4ZAkSYsuwg32uUJOE
	 CwxQqob5RqTQSp4OeYgBbQuZMztAaQjN/QmL+O8taNRvB20Lut9qg9Qe5i3S3dK5tKY6v
	 vaUwEAdEaOOniRnGegEmuH4IhO9quU+G+ffqVa3cA8kd81qE7bUj7NaGAo9GftvuXgBy5
	 0Rt4YYHtRUHH5VW3o4jpuPDjef10/8kv3BZ7oWdFwZJFY6Mcwcml1BM0e1aFiEdY6mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666227;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=xLfbOaBZrWNxTfK8+ud/70teUaPJfqbc3m9dj6NeyyE=;
	b=WhJcuI5XSBzQfp3eixTGO3L+eQ25nBTUNG7SJ3jbEEKx2ABSTuVuSxB34L2w3eAukzBb
	 AUwxrgPJdwZuNGSsXZYkT0GlnwfXcNpCK+Yy5F2UYPHgFM3J8dVLAyoUjkp5UhxdZR8bY
	 ro5M/venmKjpRDFXyVORWHpXKfssZFEsB9fgdDm8d4J1ZR9VcXz2Mfw9ZCzH8SViCCnHZ
	 GUYrlq9e/w+ZBHHpJulRzyouKjU0qcZIFQaZ4xmi+5irBqdigsAc7dgKoAms4EmOgtU0R
	 k6puRIrUeGFjwvHEnPmNB0gPWDd28k1vZtF80qsLua/BjXC7wYUGespa2AbIzwIAZWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQ4WCTfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BEE606A31D;
	Mon,  7 Dec 2026 17:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQ4WCTfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D950D1F00936;
	Mon,  7 Dec 2026 17:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666226;
	bh=xLfbOaBZrWNxTfK8+ud/70teUaPJfqbc3m9dj6NeyyE=;
	h=Date:From:To:Cc:Subject;
	b=AQ4WCTfb+gcTdo0KA5e2XW7ys5STBfrt+7TqvP13m1mUlpZYBcewMar9X07Kod9t+
	 dzt9AUSyNb2aIbt1fCEQ+e0Ie6FkQhhvj0/DaTRQoZgKLnA74mLXkJ0Wh11FLPbC5D
	 l/o+m4cvQ9r5c8lRJ7RAUMGphdu3X5NnHsKE2vOawpet1zpoM/+6gBZ7LR/5VSg2X+
	 PSr0qfYafiVFGBGUOmb1pZYt59ZP3S6wfcwzXwHIHgq0VPW8wZIVWb6g//ORJGx82h
	 ZwblrrREmMBsucH+qmuubAjr6PqaY9rWSd0yURjHKEGYU4ma7dAuT4GNTSXV7XZn9u
	 /xAd5VoRYb1sw==
Date: Mon, 7 Dec 2026 17:57:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 7
Message-ID: <axbzbym3ZoxD150q@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="hEwTLsHT8pB8mLEM"
Content-Disposition: inline


--hEwTLsHT8pB8mLEM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

Changes since 20261204:

The vfs-brauner tree acquired a conflict with the exfat tree.

The tegra tree acquired a conflict with the origin tree.

The vfs-brauner tree acquired a conflict with the powerpc tree.

The net-next tree acquired a conflict with the net tree.

The net-next tree acquired a conflict with the vfs-brauner tree.

The bluetooth tree acquired a conflict with the thead-dt tree.

The iwlwifi-next tree lost it's build failure.

The drm tree acquired multiple conflicts with the origin tree.

The kvm-x86 tree acquired a conflict with the origin tree.

The usb tree acquired a conflict with the qcom tree.

The pm tree acquired a conflict with the pm tree.

The usb-serial tree lost it's build failure.

The phy tree acquired a conflict with the usb tree.

The scsi-mkp tree acquired a conflict with the scsi tree.

The landlock tree acquired a conflict with the net-next tree.

The tty tree acquried a build failure, I used hte version from
next-20261204 instead.

Non-merge commits (relative to Linus' tree): 16177

 the information provided will be safe.
----------------------------------------------------------------------------

I have created today's linux-next tree at
https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git
(patches at https://www.kernel.org/pub/linux/kethat are being provided
rnel/next/ ).  If you are tracking the linux-next tree using git, you
should not use "git pull" to do so as that will try to merge the
linux-next release with the old one.  You should use "git fetch" and
checkout or reset to the new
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

I am currently merging 438 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--hEwTLsHT8pB8mLEM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW824ACgkQJNaLcl1U
h9CmTwf9GnXai73Lwd7iSQItejV1deh01Yvyuz/F9UqUcEsTNSCms1PghEj2inkd
XcPJmxjT0o+fLbjty9KlGjqGT45LosEUr7MKwaOlZqDIN/SjdpGdqFzob5YuMuMY
Fl1on+X2C9+w1oO6+KDY5BOSiPYfps8H9lT3pRFlaQmdXaUr6oXM6cRfGAh4u+Hs
lypg8r3RuX6sfJ6haJF8Dd03N8rVFjUceCezUM3Q+0msNdW8tBt4B/uphtZhp0r7
m0GbPbYUlrMdFLtqL0erRf3Q9qENbw8fL9pDgnl3tX0I619pi4s3GqlOudRqaEV7
4RWQl7+paNLkNECcGCWhT32fL3aysg==
=MdZ0
-----END PGP SIGNATURE-----

--hEwTLsHT8pB8mLEM--
