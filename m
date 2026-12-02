Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224096;
	b=BYBjxMYZu8uNquF3gm1XNUIDTApaWYCF5qCmjkrIjzHwBl6IR+HDleW6GCog7jRIw6V1
	 Dk1ftYVNTSqhxQGc3UsX9yCVn5rm2EoeqVYoA+dKK+x19Zx5qFPcfeC/SjrXKIil4/gC9
	 bTR4tLgukO5Xy6zhULJpE4/4N4iJaD0VqkWfZtmv/req4MjcJ3GevKwLtCmzIc4P8y0jG
	 yEJ1xVinqa81FRKbbj+af6zG6gy2NTcC/FR4hnmhLOe8MCr4Jc07+m41ZSptcbeVhBVb5
	 SPenKFPD2WDiukG9E4CUWK/HhHVCkz5oIlK9N1tDkaJPEjw2UIiAjENAvhIaOHqY7Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224096;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=kW9iDUE0aOOiBgcv2PlzQjftQzMKlF2PgAIKiXhict0=;
	b=LOb1e7NeojFS73AB4vGLE1l8+tlziu55iKhSRXb7yMLknHkuAgTeuAOB2EN6dQoOD03c
	 vQwY7bRDmWnUfLyx+t9iizy94Og4OXyONTyIUB+S5DO5oWzk7nCBcSknzm1nUejr7wera
	 /da3MzWDdslnkH/p+3OHtf0o006gFy6mKkL9V7+eYyOYJxxHfr13lmjWrRM3z151bqGqQ
	 ZS37WgWhdwAAumlP3+kE+5wUkXN6fvdS/jbDg+YK3zTXvpvc33aEXtsH90l1T9MPo5d6V
	 kKUe65oiXKIM8KUE9fQF5IKkPn8qmi9AYDYWnd8syNYj/d8t8heNc4zGfTgNrKz2pIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEOtF4dQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADD1606A31A;
	Wed,  2 Dec 2026 15:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEOtF4dQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445AA1F00897;
	Wed,  2 Dec 2026 15:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224095;
	bh=kW9iDUE0aOOiBgcv2PlzQjftQzMKlF2PgAIKiXhict0=;
	h=Date:From:To:Cc:Subject;
	b=iEOtF4dQh+55ijQiPyY7AhkrJ+/U/XJNEs9NodfGncWHk8VzeiYbR0K4urGu6tt/M
	 1VSnNy6ydQcqT2IqeltdzM+iZtKIU3B4nEZUp/rXbviVOn1KhJ+hVl5FjfGFmsFStW
	 1mor632GMzXP3Yk5NzWsXvncxBIwkhcJvMPPyo1RB2aL2xCYHj1avkBZtrhL71M13T
	 USy53+ou2Q7lwPOpXygfxH8SAwLbObStvSVcgR4v5TJdLk2FNWbW2TYYnXqnEIX0Oh
	 cH5jQINuca6t7SobMJGDnbMvybho5ecArVESP+SKB1ZMKanG3AfyXTMpYsW14z5eQE
	 6aydE9rX7sZsw==
Date: Wed, 2 Dec 2026 15:08:12 +0000
From: Mark Brown <broonie@kernel.org>
To: Linux Next Mailing List <linux-next@vger.kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Subject: linux-next: Tree for Dec 2
Message-ID: <axA0XHUmE7I8PUEA@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="M0arPTC+fArutQPZ"
Content-Disposition: inline


--M0arPTC+fArutQPZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

-next releases will be spotty at best during the last two weeks of the
year due to holidays.

Changes since 20261201:

The vfs-brauner tree acquired multiple conflicts with the
vfs-brauner-fixes tree.

The arm64 tree lost it's build failure.

The vfs-brauner tree acquired a conflict with the mm tree.

The drm tree acquired a conflict with the drm-misc-fixes tree.

The drm-rust tree acquired a conflict with the rust tree.

The driver-core tree acquired a conflict with the drm-rust tree.

The nvmem tree acquired a conflict with the origin tree.

The efi tree acquired a conflict with the arm64-fixes tree.

Non-merge commits (relative to Linus' tree): 12784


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

--M0arPTC+fArutQPZ
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsQNFsACgkQJNaLcl1U
h9AgyQf7BUW6+DQBwZXCGD96tsWENKwoy2aeE7NHiI7s+ZcSdlPO9lcZqqlt15bb
Gqoc2g18P8eLQDrHZcCcMWYWenLmyKK/qy6EuM4gIMNzTIEIPiyAy7vDy2nGitMp
cQvXg4r+pAOp7sbeHnlmfYFunpf0KFJoJhR4b+ZatnI30yO7+B6KI3UR8xfg1hAi
qB9g1nl89DdVC6GUv85viLJXexz3JYtu847kN3LnWXz55/XVR7b+lefBihQJnx4/
0JUcuVUIjdK6WP28r800SxdNnSO9kroIhLwyKw5b1ugfdynDEWBoI2JuW5Saof58
/S+rxyy/GWU9v/Oxurc15hI5hFI33g==
=TRdZ
-----END PGP SIGNATURE-----

--M0arPTC+fArutQPZ--
