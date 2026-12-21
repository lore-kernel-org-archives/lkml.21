Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857198;
	b=XBppKpIwrqDXpfoOlN3XXz+71lhfX6/IsH9pg8xpSR1kApX1T+CRHyp+hD1wr+l57QTC
	 T+qYJapw7Wh013mtjVi51xQ5jSnFltbwWi6GMBrWRL0AeYHCYciZFg5+Jgm2pevAvbCtI
	 IVNj8Yy1jvGtNInW19UGR7CQ8SpWL0LZwVbXBDgdOzHrYH+mgFvIh+w/rSR5yUlMPO6n3
	 B/n1+WYXoJ68Zya6eGRvl/4TGjjB9G0PSDImIMpFewuPy5v8ruStXB6ySDzrKR9JWinbJ
	 sBAh6O7ncDsTJPVo/pi8xKdJBRzq/oMrJAi3RZ7+ii8Jel7b5tkz9gy4kivQOaXaB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857198;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=DzvW7ytZwUOZ8gk2bc7W+8MuObYqEpHOepRI78bVlIs=;
	b=dI7iTBSTLJg6bdBTBwORZLXp6Cr+5CL7aDWPb6VhvenMezRVmZ3qYRsR8tBTgTaWr7Xs
	 KeafKBgY2LETsI6OfgTQjNG2w8Y9p2P/hDrMuhumL8dWgRCvhWWvBi1sOZfI3JC6govEj
	 JLmkO5Ijk4xkiXn6jzem1YUh5jlSFFs0ssK+yPRZwZ0C8/OQgzGaK/A/8FpmJZ+ja0bz3
	 BA7R/IrTzX8SsFFeL73qqLstLovYipbGDSZUC77PH4t/AWtzcHjHyudGXoAzyGn/DpHtm
	 5C5NTC5W28lqnDrrH3XPzk9Ty5scH9BuJas/h8o0g+b/mKJZdaxKxHdUauOIdi/hKCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fXHY/9CG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B454E606A31A;
	Mon, 21 Dec 2026 12:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXHY/9CG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E051F000D9;
	Mon, 21 Dec 2026 12:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857198;
	bh=DzvW7ytZwUOZ8gk2bc7W+8MuObYqEpHOepRI78bVlIs=;
	h=Date:From:To:Cc:Subject;
	b=fXHY/9CG3ctdqOJhTQfgJVWuVOAktgtOsasKx5NqbdH37H8pM0suN2WZlS1pev8Lo
	 GgKL31Oh9GQeSiFvghOwKEkLLvcb4qvjMVxjSEla/cB9ZloitZQD91A9McFnn/W7sp
	 KSg5PtQ42Ye6B4EJJLgcj8HpEnh4lZOo3FN7rsABksGBHnlTegRC4OEBILbMtXO9pV
	 4KfJm40bfBOSVH5aHe9YrAmUSTLNws3FqX3Z+H6BiMQqGZvRBtBkN1xzRktWS+p2p4
	 hfJlmbLQ7Fqmbi1u2Tz6r5/ibHzNG2/ePVki9nh8vkTRuwKKvlkZV7v1cYuAqyyHwm
	 VtdrXtHabq2cg==
Date: Mon, 21 Dec 2026 12:46:34 +0000
From: Mark Brown <broonie@kernel.org>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>, Jimmy Zuber <jamz@amazon.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: linux-next: manual merge of the fuse tree with the origin tree
Message-ID: <aykfqpJCJICu-Tig@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="fjcXEtq804SfKyZT"
Content-Disposition: inline


--fjcXEtq804SfKyZT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the fuse tree got a conflict in:

  tools/testing/selftests/filesystems/fuse/Makefile

between commits:

  09c204a5345a7 ("selftests/filesystems: test walks racing d_invalidate()")
  a0c7ec6d5a6c1 ("selftests/filesystems: test binds of a revived removed di=
rectory")
  22a0e8e86c288 ("selftests/filesystems: test walks racing the unlink of co=
vered names")

=66rom the origin tree and commits:

  ab098912d03a2 ("selftests/fuse: add test for FUSE_OPEN_ATOMIC")
  0625ec0978601 ("selftests/fuse: test short FUSE_WRITE replies on the writ=
eback path")

=66rom the fuse tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/filesystems/fuse/Makefile
index d5865f1ca1a45,66690a32e24c1..0000000000000
--- a/tools/testing/selftests/filesystems/fuse/Makefile
+++ b/tools/testing/selftests/filesystems/fuse/Makefile
@@@ -4,9 -4,8 +4,11 @@@ CFLAGS +=3D -Wall -O2 -g $(KHDR_INCLUDES
 =20
  TEST_GEN_PROGS :=3D fusectl_test test_syncfs
  TEST_GEN_PROGS +=3D write_extend_eof_test
 +TEST_GEN_PROGS +=3D unlink_reval_test
 +TEST_GEN_PROGS +=3D revive_removed_dir_test
 +TEST_GEN_PROGS +=3D invalidate_reval_test
+ TEST_GEN_PROGS +=3D atomic_open_test
+ TEST_GEN_PROGS +=3D writeback_short_write_test
  TEST_GEN_PROGS +=3D fuse_acl_cache_test
  TEST_GEN_PROGS +=3D fuse_symlink_cache_test
  TEST_GEN_PROGS +=3D fuse_readdir_cache_test
@@@ -14,11 -13,10 +16,13 @@@ TEST_GEN_PROGS +=3D fuse_readdir_long_nam
  TEST_GEN_FILES :=3D fuse_mnt
 =20
  include ../../lib.mk
+ $(OUTPUT)/atomic_open_test: LDLIBS +=3D -lpthread
 =20
  $(OUTPUT)/write_extend_eof_test: LDLIBS +=3D -lpthread
 +$(OUTPUT)/unlink_reval_test: LDLIBS +=3D -lpthread
 +$(OUTPUT)/revive_removed_dir_test: LDLIBS +=3D -lpthread
 +$(OUTPUT)/invalidate_reval_test: LDLIBS +=3D -lpthread
+ $(OUTPUT)/writeback_short_write_test: LDLIBS +=3D -lpthread
 =20
  VAR_CFLAGS :=3D $(shell pkg-config fuse3 --cflags 2>/dev/null)
  ifeq ($(VAR_CFLAGS),)

--fjcXEtq804SfKyZT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspH6kACgkQJNaLcl1U
h9BYHQf/UJ9PEu5rsUDKAvRweNC8rVHh/y4OnDHQ+7sGfsQYgZYmlzGNu2v+Mukw
s6lCLrcBZ++bcSzi8FI2AvYBPseKuFxRUHlGhTuI5YaeHviJnl+IEenXwD5AJtgr
sDDIR6p5Ygk4XiUZojZQL/nGoBvCgow+vzZlk0eYBwm9LIvPnURpn0hZHWgkY/GW
yd1nowgtUJ3qn85DT4Hh7uQN7JzkCo9nYT+RKZNBMHL73IC1+OfPpQdVxZGHBeA5
ylms3evyjpgL/Hj1liT6F2F3YRiSoGuJ8XU/WhcvQ0U8XcDIb+rekytWlhcA0cDu
aScEdkIv9RC4LXm+94oKmGyn9OfMmA==
=Hdnc
-----END PGP SIGNATURE-----

--fjcXEtq804SfKyZT--
