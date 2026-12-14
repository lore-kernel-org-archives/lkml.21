Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255714;
	b=i7RBkb+tsX9zy70QMdO8361Ruh6XOC8QsTutNwqHmY0iQDWkengs9xvJwfzmZbELFZ58
	 aEqacW1K3mBvfsrcltWFzlu7gAijvJCrhzecdSb4snWJsN8Mln4D9twCns1dDrxMUYjUh
	 qjG/Hx1TaToZQ4d8AKpbiSzs2KrHC6DGfZDjEomvVGUdqDeKwT9+3frY2yGPYDkwcZXAp
	 3s/MxjpXUau0JLzOnkX1AiiLUh2yBcPfqmpuCc+sNzNaTqe8p1fPWz7GlxICU+MNlcYbi
	 GTp8gPhvtWHaNJOPoqHIa6FyOsHcogG7usCDRr+vuI+gl1P7/HAeKLiAY+aEs1Q7vyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255714;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=A/wxbHEfZ2Z5V0SgErIdhDrdj3/+eqRW9ZcmUEXbNiw=;
	b=LD20uXwPwAgse2wLItj60GrUVmUp1kYBV2TihCJcBhNcc3l3+nu0mZhpYBiqzg9o2Cmi
	 V6zla9vynQdHZ+i/hY4B4T/aekiuNpk0HkZGmca004eMUpW6gFYqtLSoPiZ7oJ5HdInUU
	 aaycJKsYcJlwkGtJ9IezWejXDql/XN/kzUGycCB7laA4cFVt2rvbp2lzGpJMPXxlmHXgt
	 30U8ULN3DF49QcWU4bzjF9tqvcToZvQMK48MC8wR1r7ImPkx6GmNkJ6vw04gOBT/rzwtx
	 JS8ynTSyeBezLAXJZVY1mWFmNZOlhTHdUSMEy33oRCwL3Dyr284z5Z0yq9m1LYGADSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLWQZpuZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68C7606A31D;
	Mon, 14 Dec 2026 13:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLWQZpuZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF24B1F01565;
	Mon, 14 Dec 2026 13:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255714;
	bh=A/wxbHEfZ2Z5V0SgErIdhDrdj3/+eqRW9ZcmUEXbNiw=;
	h=Date:From:To:Cc:Subject;
	b=BLWQZpuZjwZjYv5lmyq3HRMnXMfqmx3pNKuAUOm0fGMU2dzbMbp1/aD10yHChHyup
	 ktdRzSWVnQidyKJ9HwXwqcY+FsmYUkasq4eXWkq29EH4czX803/06eJ14FJ/GkWWH/
	 XuY8KBhGSwj2FpOW/HRFLM6zFDSQRNNAm1ZmXIipG5jf/Guy0xp6yKJ7NRlKTrwF7k
	 p6HoqQBtcmQ08AdMHl8zehS75vn5nClpIZwcvH7Z1ER2ENuCXTkc4NXa1EKegJ2ejZ
	 z8xoYYf5avOUjgDgtRDNkRLxpMXdntGHiuIDh5ZxwQ9Z9k3wcdQ92a0mAYdPB1Paon
	 Zsjv819lxH9ig==
Date: Mon, 14 Dec 2026 13:41:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: linux-next: manual merge of the vfs-brauner tree with the origin tree
Message-ID: <ax_yH8eMRBMvdweB@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="OERwkZJEZIOKF0tV"
Content-Disposition: inline


--OERwkZJEZIOKF0tV
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/fuse/readdir.c

between commit:

  3c8dc614fb628 ("fuse: make readdir requests big enough for the largest di=
rent")

=66rom the origin tree and commit:

  8bc8fdf3bb1f1 ("readdir: don't truncate getdents to a page")

=66rom the vfs-brauner tree.  This one is a bit fiddly.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/fuse/readdir.c
index c94c58114a811,739697b7da22c..0000000000000
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@@ -334,19 -338,24 +340,26 @@@ static ssize_t parse_dirplusfile(char *
  		buf +=3D reclen;
  		nbytes -=3D reclen;
 =20
- 		ret =3D fuse_direntplus_link(file, direntplus, attr_version, evict_ctr);
- 		if (ret)
- 			fuse_force_forget(file, direntplus->entry_out.nodeid);
+ 		if (link) {
+ 			ret =3D fuse_direntplus_link(file, direntplus,
+ 						   attr_version, evict_ctr);
+ 			if (ret)
+ 				fuse_force_forget(file,
+ 						  direntplus->entry_out.nodeid);
+ 		} else if (over) {
+ 			/* Kept from an earlier pass, linked back then. */
+ 			break;
+ 		}
  	}
 =20
- 	return 0;
+ 	return emitted;
  }
 =20
 -static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, s=
ize_t *bufsize)
 +static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, s=
ize_t *bufsize,
 +					    size_t minsize)
  {
  	unsigned int i, nr_alloc, nr_pages =3D DIV_ROUND_UP(*bufsize, PAGE_SIZE);
 +	unsigned int nr_min =3D DIV_ROUND_UP(minsize, PAGE_SIZE);
  	struct page **pages =3D kzalloc_objs(*pages, nr_pages);
 =20
  	if (!pages)
@@@ -394,14 -475,23 +482,26 @@@ static int fuse_readdir_uncached(struc
  	struct fuse_io_args ia =3D {};
  	struct fuse_args_pages *ap =3D &ia.ap;
  	void *buf;
 +	/* Room for the largest entry the server may send, a direntplus. */
 +	size_t minsize =3D max(PAGE_SIZE,
 +			     FUSE_DIRENT_ALIGN(FUSE_NAME_OFFSET_DIRENTPLUS + fc->name_max));
- 	size_t bufsize =3D clamp((unsigned int) ctx->count, minsize, fc->max_pag=
es << PAGE_SHIFT);
+ 	size_t bufsize;
  	u64 attr_version =3D 0, evict_ctr =3D 0;
  	bool locked;
- 	struct page **pages =3D fuse_readdir_alloc_buf(ap, &bufsize, minsize);
+ 	struct page **pages;
 =20
+ 	if (ctx->done =3D=3D fuse_readdir_done) {
+ 		struct fuse_readdir_rest *rest =3D ctx->private;
+=20
+ 		if (rest->pos =3D=3D ctx->pos)
+ 			return fuse_emit_rest(file, ctx);
+ 		fuse_readdir_done(ctx);
+ 	}
+=20
+ 	/* Ask for all the caller reads in this call, not just this pass. */
 -	bufsize =3D clamp((unsigned int) max(ctx->count, ctx->total), PAGE_SIZE,
++	bufsize =3D clamp((unsigned int) max(ctx->count, ctx->total), minsize,
+ 			fc->max_pages << PAGE_SHIFT);
 -	pages =3D fuse_readdir_alloc_buf(ap, &bufsize);
++	pages =3D fuse_readdir_alloc_buf(ap, &bufsize, minsize);
  	if (!pages)
  		return -ENOMEM;
 =20

--OERwkZJEZIOKF0tV
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8h4ACgkQJNaLcl1U
h9ByQQf+IgRCu3p0uNMhINQANDw30ZIRvQHK03jkwHa+GFuLWODCleCM1YLQGH/h
I2MnFMJIj52BbQwJXT/Tf49xtBZQmmPeAqi5Mv+5Xq3UUJN6sNegnwDj+zsA4YpD
mlyy+YWPPxFRuVbJJ4MX95uovtMc8qyPXWSFQvv2fWRCBRlRoN9sTzUAvpPHdTfb
Horpgv3Sd+M25QmHU8v2P0KXaiRK7JgA6N0yzPeLebJHzHsk2FXvEFcz9itl//ln
sfhY9qVORQR0ZMkM823bFkTfqO7wqGeqw0INN3Lq2sJV+ZsdQvL2Ke5jMAMxxRro
iBHJr0bWYa1iHBWGuGf6U7obZ6DCqA==
=+0iX
-----END PGP SIGNATURE-----

--OERwkZJEZIOKF0tV--
