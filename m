Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255592;
	b=y3C28ZldBHbm11+6Q2o3FE2nDbxl/K1+y6uABlQy8WHXzct9am31kbmBtUFsUsLOz1Ou
	 iRtrdGQ98tGyJzJWTLenDk0Dl/r8K6t1V2FM+z7RqLC7Ef1dAZmuNF8H4Ri2ycTOCtzwu
	 6QN+ss8TYNXGrSzyXFXnEjNSIDjziGx2Pk0g30X1oy8oSHMKNrjn3kgF0MzVMHh1Y/OqU
	 MRenmyyqn33jY3TFTpL5RLNY5gDrn+Kf1v92ywhF0Qtz7UVdh3xa4roWNOlylKFehxHfM
	 sKb3XOvRh19GvRY3qwOO6ahgKLg20ToyIgtx8Ru2JgyT6N8BAOfihOaACpsXHKA7eAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=UoseSH3QSZgrXozdwRfwx+doJZfsv29BZbHjGlghgf4=;
	b=Q9+PKvdzfj1Zaxd1FbkAE48EiRLzX8jI1GcewIIukEWnahnUWOmkwdq63xCXKYxdjJ7l
	 fd92SntCx7u2GFvUc3lXW/nVw1wyEONmkSDzKjQBH9hAiymozrJpspgpJtjvTtdYAI//C
	 V0FKVbYB1dcCKZSvrYbUKLJc030jlza7aH36DI/JXsERwoo5TyvEI7D0uXdqoKU9TIrZH
	 W5KuulZ2P7Awf4QXPsb/3rEF+vUjrno7nBza6jYAgdooupAZuIfb2aMZlX4YJKNx55q1W
	 VoORx8l/zvW8mwDyw7ucuTJYhqThnTg1UP7xvmORfLMKVmQvj3Hps3iJgtZdy10UOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6GSvmcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB2D606A31D;
	Mon, 14 Dec 2026 13:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6GSvmcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DC471F01563;
	Mon, 14 Dec 2026 13:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255592;
	bh=UoseSH3QSZgrXozdwRfwx+doJZfsv29BZbHjGlghgf4=;
	h=Date:From:To:Cc:Subject;
	b=A6GSvmcvzZKu0lYPdQU1X5lIicsWtqE20QBaMCqEgSDDZ6zz0zUyke5YiIAi8iH6F
	 6zq0dEQU8yiSZzMUClToYftbMOn4m0THb6/ZpN2FM6AIehz27WyVUF88rakx8k9xw0
	 zZ9nv5WYbd1iR3HOUhLPnXQVefU1oQOJJsICCl0EcuAEOK+6G/1SncHDpozdGXE9f1
	 fh1Gtz7izRZja9yeo6xZizS713CPO0lzBgUMxZNLGDH0lUenycYFDFenjr8R6Sk7RP
	 9F2lk6dCVuYhKpWpivz0geSbSDxLSq1Zp1jJSQhs+Kg5zgqvjdt6Pz4YJ1AlFS+SCc
	 OXaXKPZAT2gxw==
Date: Mon, 14 Dec 2026 13:39:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: linux-next: manual merge of the vfs-brauner tree with the origin tree
Message-ID: <ax_xpB6KprsCUrqU@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="0VoJeYdSY4BFkTxz"
Content-Disposition: inline


--0VoJeYdSY4BFkTxz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  tools/testing/selftests/filesystems/fuse/.gitignore

between commit:

  cda267e7df977 ("selftests/fuse: test listing directories with long names")

=66rom the origin tree and commits:

  22a0e8e86c288 ("selftests/filesystems: test walks racing the unlink of co=
vered names")
  a0c7ec6d5a6c1 ("selftests/filesystems: test binds of a revived removed di=
rectory")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/filesystems/fuse/.gitignore
index cd5492659ffcf,557330e3ec5cd..0000000000000
--- a/tools/testing/selftests/filesystems/fuse/.gitignore
+++ b/tools/testing/selftests/filesystems/fuse/.gitignore
@@@ -6,4 -6,5 +6,6 @@@ write_extend_eof_tes
  fuse_acl_cache_test
  fuse_symlink_cache_test
  fuse_readdir_cache_test
 +fuse_readdir_long_name_test
+ unlink_reval_test
+ revive_removed_dir_test

--0VoJeYdSY4BFkTxz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8aQACgkQJNaLcl1U
h9ASSwf/Vn6/JbOwUCV5UBFHT4/vh2dVpfvHbJ188QFENHM7N50wMDDmE0AIqyZj
+r44EIyJmjNphE8BpWPrexFV9W5nJuNV2pgJ55nwCRrLoswxj7LmxGGUNE9PTrJ8
7UWHk6ZjRWBdcYIlD+IC5JwrgNfZz7Sftm0fv4UsVQ+XKlIpj32C+sFy5gB5xfZA
oBw0OGXNChuqT8prs4CvaZekFw5LJqbzMNvlKGHHQ4D8XjkCaO7M1afrIyEkHqsw
i2Q2/IuC4KP7iEWAoR7ZTMXLFpISxAmimZYa6KdToJvQ7ytyKJghPLxLCelzAVBl
ymKjZVbKJkKJ2ksNfjWRpyK3pqw5UQ==
=poHQ
-----END PGP SIGNATURE-----

--0VoJeYdSY4BFkTxz--
