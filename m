Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999780;
	b=U9/YXncj7AN8gJWk+nB3TU0zmXZ7foW08mkYPxclIFyaj6ZmYAhWdFc2Zr+0JKJSB1Rm
	 IJL6JM5BP0MWhiyiqfKt/xxkOOjEEDAVDkzKiqI7+V0DrGWpvP9O/7+CGUMg/0FExWDgx
	 uftpon3r5mEfU3Jv8Y4DrXfT91sWs8ri//3gyeiKzitFBbKvVAIFum1Ks5jXeaw0/GNaZ
	 wuK4vszrLnGhvnZIdV4yzJdrHk3ob6JAX2Lb4QeJ0k+6N7DuJOU/B4rsUvNkpzu2NNdda
	 97jGfPwGWb9kDp1ZgI1J5YMoS2w1xxSgRUeGAARnk2osIJV5svSb9IRX4mwMQIOYImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=52kg6vQun7ZUroJMxBEYHaN3Mg38YlL9mz5vzhEWDHI=;
	b=3OxQLCXhryQIf3bRIHpvj1yrbOuODaVj7bBEvhwzzsxzNA2//sbs/hwiACy4MEPKC5fs
	 zwgG8cHbwzTbd0oohb8aXo5lADUc/VZXpCvFXB62bdAJoYSiYUeAhq+Fn9PgPZCpjUGba
	 +W0saJs1UXAg7nkW43zwKD1Y+LVkCNvxO0q2zUPYO9Q30SG/nncsuWZi42HR9LquNzyHW
	 u5Yt8CHvFvE1oHKLMOqShNkvcOcRzJbzcFvxFLR66TSc2jHPP6fnQ91YgaoFN3J4ParJf
	 REdpjwrgLKdzaRclYDKaBBuB0X2ZGwsXZZza6HWA0GniGqorHF1KzGKxAJqVUnljeHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0Bv0YlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF537606A31D;
	Fri, 11 Dec 2026 14:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0Bv0YlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89791F01562;
	Fri, 11 Dec 2026 14:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999779;
	bh=52kg6vQun7ZUroJMxBEYHaN3Mg38YlL9mz5vzhEWDHI=;
	h=Date:From:To:Cc:Subject;
	b=b0Bv0YlOOWikIbSSiNx8oMJTR7TtokI+y2HnoDycawlpujnW4WIsHqAlLo8uOXr3d
	 bOggHgJq1nnDt2UFxK0NQlYAjcQEaxTQ5erajxVIBO/PquYD/ideM+QnSlW6aBJZ2N
	 a1gyTWwqy6I9dvBZcJPrpH5uj7SH9hHBXbRYK8Fv7M2pJmKsOee/7sPp9FXCgQYnag
	 cNM5bON4SKeO+g+dx+HXdbYkxygMFeSsM9hMrd/QBc5iwi/jfonTkF2tzNPpYfVZHA
	 SskPaVxUv1RqvCvM155bUZiHQQud+8VxhahKz4JfNOcXP2f4z2vpqqtA57ziAp0TCG
	 MtLvcMjIh+XXw==
Date: Fri, 11 Dec 2026 14:36:16 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the ntfs tree
Message-ID: <axwKYH6Muw-TrUXC@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="REu3gJwp/MFK31Jo"
Content-Disposition: inline


--REu3gJwp/MFK31Jo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/ntfs/iomap.c

between commit:

  4c99144c5e44e ("ntfs: fix mrec_lock recursion in resident buffered writes=
")

=66rom the ntfs tree and commit:

  063b7ac0edf80 ("ntfs: don't set SB_RDONLY after filesystem errors")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/ntfs/iomap.c
index 616a40a7925ab,a5da3525b852d..0000000000000
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@@ -777,24 -726,21 +777,26 @@@ static int __ntfs_write_iomap_begin(str
  				    struct iomap *iomap, int ntfs_iomap_flags)
  {
  	struct ntfs_inode *ni =3D NTFS_I(inode);
 -	struct ntfs_inode *mrec_ni;
+ 	int err;
 =20
- 	if (NVolShutdown(ni->vol))
- 		return -EIO;
+ 	err =3D ntfs_emergency_state(ni->vol);
+ 	if (err)
+ 		return err;
 =20
 -	if (!NInoNonResident(ni)) {
 -		mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
 -				ntfs_base_inode(ni) : ni;
 -		mutex_lock(&mrec_ni->mrec_lock);
 -		return ntfs_write_iomap_begin_resident(inode, offset, iomap);
 +	if (NInoNonResident(ni))
 +		return ntfs_write_iomap_begin_non_resident(inode, offset, length,
 +				flags, iomap, ntfs_iomap_flags);
 +
 +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
 +		/* Map the resident data later, in ->get_folio(). */
 +		if (offset >=3D ni->data_size)
 +			return -EIO;
 +		iomap->type =3D IOMAP_INLINE;
 +		iomap->offset =3D 0;
 +		iomap->length =3D ni->data_size;
 +		return 0;
  	}
 -	return  ntfs_write_iomap_begin_non_resident(inode, offset, length, flags,
 -						    iomap, ntfs_iomap_flags);
 +	return ntfs_map_resident_data_for_write(inode, iomap);
  }
 =20
  static int ntfs_write_iomap_begin(struct inode *inode, loff_t offset,

--REu3gJwp/MFK31Jo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCl8ACgkQJNaLcl1U
h9Agegf/fIrpsxkThFxgPSKqQ478/dpPOSCfTk7GdRX48P512TYnmtsWM8yayA/i
f5r/13HpZ/KY2VVKyt0IheelMRcRKuKpM8QcMunxVJT3UcqqGmoAV/0FPkDReexO
3Jwwr+gZ7Wbbq/dVVVsLXkiFLQ1SEJUUIqlD8WeIhKuxY4uEJ1WBnKWE7QLvlQbP
xo7MvTmhW4DGmvXHVT/cYYK7PSRj4YfAtSbSwHXhQCOc2RmxH7ygzvP2watMU1nP
lYSqn5yQjZMh7b9pXqwBJrNVp07CWfMZODrcWtdlKSmku0yuoIfnoLOj6N0wumFq
EYLPtb3UdZ/sDdxQ7ihTpXLchSrdrw==
=7HU2
-----END PGP SIGNATURE-----

--REu3gJwp/MFK31Jo--
