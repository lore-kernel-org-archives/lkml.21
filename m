Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005017;
	b=XrLZyvuYMj9oDlTexu8iykMOKeI6Hw9zykGQLJiGNJ9GRI5gP/9MDYE+adKyvP3PeQRr
	 sx2UNjOe0oErhav0BAsn42Jhpw6a5IrKrzbBGeag3SN/N+mtR7YFpCGuj/YKpiQNNsyy+
	 hlP+vMvAvaE81lRw3PZhRJ9U6F003M80ozD8F7HqNX2Jemes3CdK+zLJWMP8plsbOTEeb
	 5rQ2TURF8dimpp9aFiVmYUj3Ys2xV0fwJuqOxe029ueVJIP9nvooPFkLB1dxXeN3aPXd/
	 lBownong1w28L8sS4qlvB107114KagrnQTBeetexu9W/S1mDCIdjk5yqzK2swSTac/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=0LsyuO/q1947/2zKzbx0Jh8p/Wb09GfEiav+YBTAlsE=;
	b=Nceqvf6q4Q3+fvxpaen89/pjceUjB49Ter1JkvvnNkKt98nBTR7aM6B/hG7gxwMBKomC
	 1wOHs3OxhdGSYkYl12NMKdfAe5A8I61VMeVps+A5R0mnbzezfNnnSI2IyIgmLuM9E3nra
	 u9Af18tQfcYWGIiM0cyvAVzRHXMnldc+GBfhSe/ta7y8IQ3ktjzcMLmRyR+gw8PLcRtLb
	 201Ps4Gu82BgrC5uFE6VtzNfZguO+BXckSFSqgcCYzPasfLv/DESgERk443aLuzO8o7nt
	 XE8vkTD7/+X5PrgphlmqMzKfniVCI2Ju9cskUUuF9HPibi8gFf3Xrwvje2NrY3lWYVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiPskq1r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CC0606A31D;
	Fri, 11 Dec 2026 16:03:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiPskq1r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB0981F01565;
	Fri, 11 Dec 2026 16:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005016;
	bh=0LsyuO/q1947/2zKzbx0Jh8p/Wb09GfEiav+YBTAlsE=;
	h=Date:From:To:Cc:Subject;
	b=GiPskq1rjcHZOOafN6FRCNV/hlJxPg4hOHELQNYBLT9x3/9bPMLbtWz2XPlIKSR11
	 A84WnQpYdTU95dKTjgcCC3rZ8mP67q3o7cK7AiQtmfnmBmVwlQUt511tPvEsaRknrn
	 kC/gaI9swnV+8MDTtt6fw0atdnNpoC/+knmHMxG71lxSoF6AQal9liqFMuy8ras3Rs
	 5rGuoI+DlGLDP8SKjK2LsWrmQk3S9T9D52OZ3NeIIlwxG0XcV4o6YNbTENrWhVyh7s
	 tX+W+jGPMSyhK6LvjqjbPnhO5cV77UcRW62wh65qingYgPd3oHCMTI+N6Ag7IAACKZ
	 gyjasMtXgXSxA==
Date: Fri, 11 Dec 2026 16:03:33 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 11
Message-ID: <axwe1RL2ou-1G-qB@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="Xp17+5xgiBiUSbQq"
Content-Disposition: inline


--Xp17+5xgiBiUSbQq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261210:

The drm tree was dropped.

The spmi tree location was changed.

The btrfs tree acquired multiple conflicts with the btrfs-fixes tree.

The f2fs tree acquired a conflict with the origin tree.

The ntfs tree acquired a conflict with the ntfs tree.

The drm-misc tree acquired a conflict with the wireless-next tree.

The drm-misc tree acquired a conflict with the drm-tip tree.

The regulator tree acquired a conflict with the mfd tree.

The tty tree acquired a conflict with the driver core tree.

The pinctrl tree acquired a conflict with the mips tree.

The cxl tree acquired a conflict with the nvdimm tree.

Non-merge commits (relative to Linus' tree): 18390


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

I am currently merging 438 trees (counting Linus' and 135 trees of bug
fix patches pending for the current release).

Stats about the size of the tree over time can be seen at
http://neuling.org/linux-next-size.html .

Thanks to Paul Gortmaker for triage and bug fixes.

--Xp17+5xgiBiUSbQq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscHtQACgkQJNaLcl1U
h9DPNAf7BbFzpBHaqncwb7u5bFZ8RSRPoLDq8mLONazCO46YzfOWaXuIaZay5Vkg
iuPMwxUuCipAWA1SjHcUcfOQfIZqYV21pp12gZXEsB1YP/5dhLjFyAb/uuSoF+s+
FRnDf3gdbEoDwfGWDDcS94TOuYybXfkUfpKfQByaizDynXLY85NeeAA5Oyw4rEvA
gTCpKnYgP9Uh9eHa7DQvHonLp69tIVwlaU66dofq5r/PcAL1vNJWzDONXv19aoKX
q0l1SBRJQV4wOZHVkb/Tl5huxOTS4SVZNk2+sAkZtcIGt/TOPL7x+SaKrvF5/U+v
AVQRJwOBtGxzTDtINePKk4rvrLyhaQ==
=n2tu
-----END PGP SIGNATURE-----

--Xp17+5xgiBiUSbQq--
