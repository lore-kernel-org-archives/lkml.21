Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999760;
	b=2phz0ZDtZzikX08AXRnF01Pzr94tPFEX7Vw6bsZuAPWlruiCaYKFmFTGrYX8VDCKf5O0
	 whVB+K852TX3xdPEysv5NUQcofxW+l1kA27onbXFnnfxHcPJ6Y/ZRplzJvmWE5CQyvQFz
	 1hExAmPlMZWIoB5V4cWQPjJtP1++n6xi7CE3/bChgos9z+r2UiGKtOFtsYxcFuD9k11Ru
	 1hYDGwjvdYcLkLzJGd7vSfHLfSw9ZcUXhsaD7uIEUsnvaplt9aF9+O9EJb5jQ3jr4l6C0
	 VyCQztv2tn6YOcbrkH4QfGBBiSQa4n9lBH9M3DJDDYBiP8E8FQ52WOh2nt56ihRyl9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=FaW5+NxdPcaHuRCcAqXhMliZDeIOz0ec4+HaIRaJqIc=;
	b=GIXmk43rAfbq9X6auY+UBeGVRhmoojpADMVUoIHn0vifW0vISD9wOPfyxv0+T0ilKppj
	 uDJcQ6m9p93VIe8ScJv6kTOnnW8hLKeQrw31YcKT+0vW23uKXvJv53k5DWWxxbQ6dA333
	 FsR+f474bvPQ9/J6svV4Xnfzgons6Kp0ShmNF5Os1mwKvAyaluEdrdVrO+pBxa6qRaxZD
	 y943Y4CjB1k6tOl9+EfOxz699Qx6/sYDX20KoSHWSMDBV9zma8NqssBRuQN3/8uso842O
	 6Y7GpY0ABbH2faJJNsozbMw2KyJ9v6/guRC/JIkOrY0XPJvgFtf5LQi7J/bGSac78Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHWGjKr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069E0606A32E;
	Fri, 11 Dec 2026 14:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHWGjKr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255301F01562;
	Fri, 11 Dec 2026 14:35:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999759;
	bh=FaW5+NxdPcaHuRCcAqXhMliZDeIOz0ec4+HaIRaJqIc=;
	h=Date:From:To:Cc:Subject;
	b=KHWGjKr8y2C+W2hxk+AOEj0N4qexCcRvaL0wuAvJuWhae92fnycZLhHYutjV+J2z9
	 K/JBbWNFDyydTdmJ6TphqGehHYGzd26t5UgS4rYub79jOBfTfSuKB5n8faIN0277gd
	 3+VgXZspF53Ekyk5cISNpr76ZWvAJSkubA3peMuuUeZ7E04B1KaBKFkREYrrG25ea2
	 pQ+QeaKxHQGKZ4u9v2p9vgst1Y8viAICtXKvtS94hqLWIcbWIWEGkeDwvw10u/Ca8E
	 G+oeXwN/2lcyDOtOAd5pHJK6pg2oRwlXjwC2uFXiDxA0lqBNJZ/0nI7ZVb6WiXlzAJ
	 kNzETHOXZcIXw==
Date: Fri, 11 Dec 2026 14:35:55 +0000
From: Mark Brown <broonie@kernel.org>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	Keoseong Park <keosung.park@samsung.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the f2fs tree with the origin tree
Message-ID: <axwKS-qGZB9xlhnc@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="6S6PCaVDvNxAJb4I"
Content-Disposition: inline


--6S6PCaVDvNxAJb4I
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the f2fs tree got a conflict in:

  fs/f2fs/file.c

between commit:

  9e8fc16dc6b47 ("iomap: pass iomap_iter_next_fn directly instead of struct=
 iomap_ops")

=66rom the origin tree and commit:

  93967fb7245c4 ("f2fs: fix to keep m_last_pblk across direct write mapping=
s")

=66rom the f2fs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/f2fs/file.c
index cf095978fad45,6993c3016235e..0000000000000
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@@ -5584,8 -6054,8 +6054,8 @@@ static ssize_t f2fs_dio_write_iter(stru
  	dio_flags =3D 0;
  	if (pos + count > inode->i_size)
  		dio_flags |=3D IOMAP_DIO_FORCE_WAIT;
 -	dio =3D __iomap_dio_rw(iocb, from, &f2fs_iomap_ops,
 +	dio =3D __iomap_dio_rw(iocb, from, f2fs_iomap_next,
- 			     &f2fs_iomap_dio_write_ops, dio_flags, iocb, 0);
+ 			     &f2fs_iomap_dio_write_ops, dio_flags, &dio_write, 0);
  	if (IS_ERR_OR_NULL(dio)) {
  		ret =3D PTR_ERR_OR_ZERO(dio);
  		if (ret =3D=3D -ENOTBLK)

--6S6PCaVDvNxAJb4I
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCkoACgkQJNaLcl1U
h9DxOwf/SxHLj0TK9ppaL/RtgNQt3D9c2xx2HL4yqezf6osnlHDnb+/jg5HsgsnN
l+avLSc4PuAvSNi3e9TwUymx/eUfTYcSqaiDXLMREo3395YLlSC+YQlpw9nV+oA0
3DZPgV5Ef9u0e28P4gMFh38WYqgFvcONG6BV95RReM3O4FJ1qPb1DPPdz+i9Ji6t
a3RwOvmaNDCp8yrWAwX5E8DlbLodjLa4UhTWahNHcet8HgA35lf7b4b/gJo43T0x
UWQVvrYz/NVFnIy/4ZQHUEzDqGJb1gIjqtrGaFkOAmJxT7rtkZZhgKxPcJKPsZAE
LcDFJYfn7ugEPh9kW/qu6I0qmIfzCA==
=v/nA
-----END PGP SIGNATURE-----

--6S6PCaVDvNxAJb4I--
