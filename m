Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557978;
	b=Y+2DO7HLWzhocF0ItgkYhXdUdDywSblsaTtS/ZFKmKOo576P8VxRDoTzvSX7Fvnf/zTp
	 XXBzmhMWcnfR43NjajrM/UV/aTQICFRpQpM/+KuZtWCudczWk1e+hucE0zrY58zAIPBC4
	 ifQPyfEbxvseHhAROd/zn9yEx/eBZMm6jcnwD+Du05NCcrShBekUUb6ikvTrgV8/9pO6d
	 EkV4NIBpx6El0FGV2gZeVItWh2Ll/tsiKgo4axk9EEjDtCMfpCm7qp+qMt35uleAKoPQ7
	 dR6utqmp1GexKIgDERhNKv+FCk2Dt1UwJVELEeDRyZbSzeggK56RQ7mMZyzH2rgDh7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557978;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=OdKGg8U5CyGGrY80C9Qy1IzTEG11etIdGRpNUP0gQLw=;
	b=p5d3nThJQXlX3LMNR/TDgyukhveaKq0ecXhW/lWBXvvBj5NN6ilhMy/Q1RW1MwAQ1b+x
	 mXNc+hUFtYf57ScrQwAkSBAfa0jnYXdScqewkVejGVlvCqCoJTCnu7fmK1cGma9Tct6hZ
	 nm2K84y3MvmIjMlKfM6OAGRP+cheotIzK6VfBrca7nMiXf7C6xVT17fwqIxcLTf5RVN/7
	 xBHUC653zv4KHboZQ4TCDxhdm/DKhmkqzjcED6rTM1/4FzNoofY+pjD5J1lxHrEGDo6Fm
	 hlyAmP6UzS+tvSlYiPUGpmFt65fbAtbfo0+a5cC/poDQ/PQ6CZuljgPNe2DVHZ3bNmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ba0WVz6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5DE606A683;
	Tue, 29 Dec 2026 15:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ba0WVz6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BB41F000D9;
	Tue, 29 Dec 2026 15:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557977;
	bh=OdKGg8U5CyGGrY80C9Qy1IzTEG11etIdGRpNUP0gQLw=;
	h=Date:From:To:Cc:Subject;
	b=ba0WVz6lfcOlyb3yDpiOcmdSCTQ+Eo7GlHm47HzAMC/lUdCIo0QYPCVVhY+Vkj4OE
	 UqKW0ulKnHErKsJgCiYjSn2lm72PvZ3HapQiIXYORVBdAvPX5HeeYJcILmI1/qaplM
	 CrqP8HeAKohKar+vg17hjYWnnXuwq8lrduwpzFjj+uMyt80hwyHUM/TxbwYeGV4IMQ
	 MF8qdHS5uurd2ynGKFf4wuyUz76PxkRvljKtKSSGn5cILGLiqnXF7Lw90qotyfnsDH
	 eUaRYK77WMJwfflToPMEMXZw3wLUwpxG+M9uY3mSy5VkBvQEaAw7b2R9zmW0qd6+SF
	 gK4PgV3fen2GA==
Date: Tue, 29 Dec 2026 15:26:13 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 29
Message-ID: <azPRFd0_MlKnmVB0@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="AgBAv5WS7HjRQIv9"
Content-Disposition: inline


--AgBAv5WS7HjRQIv9
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

I will be on holiday for the last two weeks of the year, I might do some
-next runs if I'm near a suitable computer (I expect things to be quiet)
but there will doubtless be some missing ones.

Changes since 20261221:

The btrfs tree acquired multiple conflicts with the origin tree.

The spi-fixes tree acquired a conflict with the origin tree.

The drm-tip tree lost it's build failure.

The drm-xe tree acquired a conflict with the origin tree.

The pinctrl tree acquired a conflict with the origin tree.

Non-merge commits (relative to Linus' tree): 1733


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

--AgBAv5WS7HjRQIv9
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsz0RUACgkQJNaLcl1U
h9CRUAf/V92zsfNIYkQaSz2brcsG0nGwxtPAnYsKNEDjO8k/nvcMSTGDQl2mh2I+
kMFQCyePbaIF6M1Nwde9fNKKciNimzIHYwpl0sbvzQ0VgOuqa7zt7oPy1zN+l1cT
Q30DmmxKbrKNKTYOlq6eZ/s+YsDeaCXhWpTPd5VfH22J1zt0KCQ3i1DSUi28Eh2z
0msjF9+YmDbhkm8LuAc204aobIDF6AlKYHuxP34hX17bQJ+k9DUz1zH+xFL21Tzf
nhYn2+KR64aY1rodWsaRW2sQZK2LeohRKALYZdh2mCJ9hjnVw2RsUe7m/0KRw+oI
dzAM4jDtcprOgTev5+IvJOmNF7NhfQ==
=qDJF
-----END PGP SIGNATURE-----

--AgBAv5WS7HjRQIv9--
