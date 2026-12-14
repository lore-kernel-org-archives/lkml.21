Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255684;
	b=Uk0m2Ty/tVeRFDajlz2fdymTSShL9Kk7/6lwrPewHwciIvpSy5FwG1uHgllNHo1cFsbV
	 S7xTxrjGFoHojHf0wKtS83RgW+nm7mRSV6Q8PQ/YWaIPJdwoAZghToZlMcRnMKT8yPhFs
	 owuuN/W/L9OeqpmbiR+6C6YXHUlANWQp34GbVVX4QYuzXKqYQF4RidUgvhzi5kMVe5696
	 qn75/YF22ftAatRhhv9J51cSmQBu8/sbikHDJgZPUN9yigQRFZbnz3fCMA1Q87M0YBmrS
	 BqDOmkU9yNDsJF0u3cXBF8sPU5rohf+wNgAynrBcGUu+p0qrhqZTJTH4+3sR4mvyFiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255684;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:Farom;
	bh=jt8pjbgZ8nYKduZKb8JW9xVTaChL7fTCxlg9HFxvRbw=;
	b=e2p2qvUuCj6MIaDgRet1sdLcXThZO0irOsH9MdL7JGXuOhP/36c1zJ5CpZNba+spWag9
	 Y/VxJ1Yap9K0PxeBaFknHs7hLL/ZbEn5LiZ92vckXH9droJPxfY4fSo3bNo1s/q94S7FY
	 B1BarollQhvf2sga2CYHKeM7Ql/wIuHw268+lTt5aZ9IFG+f8tY0qfGtqFZo85s/3y/j+
	 sdzN7FEFVcHc1S3PGwdNogOoBmpGzHuIK8ysg08VPGOWefI0jMzhNHGspmREE+uqeQdud
	 AcDdDAkJVgA+iJT9WhAAK5CXMNAzyr2q00ZIK7fw1Y5ay6MyKVBMCwVmiS15qptS6dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld4RN5kT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927BC606A31D;
	Mon, 14 Dec 2026 13:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ld4RN5kT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A341F00936;
	Mon, 14 Dec 2026 13:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255684;
	bh=jt8pjbgZ8nYKduZKb8JW9xVTaChL7fTCxlg9HFxvRbw=;
	h=Date:From:To:Cc:Subject;
	b=ld4RN5kTgwYEfxEQVRUNhnz+7+5+NlGZ4xB2XItg/NTxGEE472xf2FT/xzLKPG7Ak
	 ykeEYMrJR0nBpCWFABfzbO5mMqOCS5sk3HTZqjUYnCsO3ZKTzCep0tr9xnUC1U/0Yx
	 gRXicMROl/49xwyRZLgh6xe7wg8KEXOuVdHvxnczTUeoFIbUWk+hDj3nF/B4ieoUP5
	 4m3z08fmAxpiCCHI83+PL3LIxA1XUyS9sNAbx76TeAO+xh6nS3YSo0i5aZeWZ3ncE6
	 keMc1g8cBClcBrBr0m+jHOVRxOA8ORK4pLm66Ctu0WNoF+PwtTl9bJFsPrlvlwfydA
	 hmGbqO12REwow==
Date: Mon, 14 Dec 2026 13:41:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Gao Xiang <xiang.gao@docker.com>, Gao Xiang <xiang@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the erofs tree
Message-ID: <ax_xuQWM6Wetgrqw@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="QghCAUgLBUL+U6tX"
Content-Disposition: inline
Farom: Mark Brown <broonie@kernel.org>


--QghCAUgLBUL+U6tX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/erofs/super.c

between commit:

  69c0ecb8d3d9b ("erofs: open extra devices when parsing mount options")

=66rom the erofs tree and commit:

  8a424a87b31fd ("erofs: refuse files on pseudo filesystems as backing file=
s")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/erofs/super.c
index cb8fbdb1dbd1a,8e589b3059084..0000000000000
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@@ -145,30 -145,37 +145,31 @@@ static int erofs_init_device(struct ero
  	if (IS_ERR(dis))
  		return PTR_ERR(dis);
 =20
 -	if (!sbi->devs->flatdev && !dif->path) {
 -		if (!dis->tag[0]) {
 -			erofs_err(sb, "empty device tag @ pos %llu", *pos);
 -			return -EINVAL;
 -		}
 -		dif->path =3D kmemdup_nul(dis->tag, sizeof(dis->tag), GFP_KERNEL);
 -		if (!dif->path)
 -			return -ENOMEM;
 -	}
 -
  	if (!sbi->devs->flatdev) {
 -		file =3D erofs_is_fileio_mode(sbi) ?
 -				filp_open(dif->path, O_RDONLY | O_LARGEFILE, 0) :
 -				fs_bdev_file_open_by_path(dif->path,
 -						BLK_OPEN_READ, sb->s_type, sb);
 -		if (IS_ERR(file)) {
 -			if (file =3D=3D ERR_PTR(-ENOTBLK))
 -				return -EINVAL;
 -			return PTR_ERR(file);
 -		}
 -
  		if (!erofs_is_fileio_mode(sbi)) {
 -			dif->dax_dev =3D fs_dax_get_by_bdev(file_bdev(file),
 +			struct block_device *bdev;
 +
 +			if (!S_ISBLK(file_inode(file)->i_mode))
 +				return -EINVAL;
 +			bdev =3D file_bdev(file);
 +			file =3D fs_bdev_file_open_by_dev(bdev->bd_dev,
 +						BLK_OPEN_READ, sb->s_type, sb);
 +			if (IS_ERR(file))
 +				return PTR_ERR(file);
 +			if (file_bdev(file) !=3D bdev) {
 +				fs_bdev_file_release(file, sb);
 +				return -ENXIO;
 +			}
 +			fput(dif->file);
 +			dif->file =3D file;
 +			dif->dax_dev =3D fs_dax_get_by_bdev(bdev,
  					&dif->dax_part_off, NULL, NULL);
- 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
+ 		} else if (file_check_backing(file, FMODE_READ, 0)) {
+ 			fput(file);
  			return -EINVAL;
  		} else if (erofs_is_stacked_file(file)) {
 -			erofs_err(sb, "%s: file-backed devices cannot be on stacked fses",
 -				  dif->path);
 -			fput(file);
 +			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",
 +				  file);
  			return -EINVAL;
  		}
  		if (!dif->dax_dev && test_opt(&sbi->opt, DAX_ALWAYS)) {

--QghCAUgLBUL+U6tX
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf8f8ACgkQJNaLcl1U
h9CkYwf+OboV1X6Ons2xiiW2LaRaCkeVwrgsNDKeX5XwzAgM4RxL9Nah3DO2NnHJ
F+kPBL5I2rX6IeNQJxNOyQ4lwf8LRTiyl7iupKAvmBs9PW/opYxDHhjiusajedqF
ne+/uEw5/wjXGJJ4vsJI+BAnBcrx7eF2/YBOVsH0JHcuBqWeHTqrRGQTbbIS0KnX
APsdCMzk1UuGpEXcK4g8vdzRgMGJYh3KTDuKz5tNCIWsUHsuQoH3Pp//rEn+AfrZ
K7C3HTOoVx79wJ9aOKRFJshOGbBwCojnZPdAjrW0T8gHF7mBuPJnsNBjoUsqsfEr
AfpMcCEBct2W3uwYV/RZu80P+JTzBQ==
=XqDn
-----END PGP SIGNATURE-----

--QghCAUgLBUL+U6tX--
