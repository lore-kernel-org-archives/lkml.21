Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651246;
	b=J9jOq2aTiQA3ijpE+eZXhJ0BXGUA7W6UIEmY8Fu91IknSqZvX7zoOn8jzAlxtrKoGxSS
	 BSHJZ2LT+hSoluV7A11m7qvfw08Gg9vKO1dkip1Um2In2N19bch2WXl+sDD8h8SM7bRWP
	 /Kq5+gm6JzrulnHGdcsevkGvaP1IcWnhYlBBd0tYx/sk7HjHLEzbW5Sm2c0El+31/yTCO
	 HpbsXW18mrsCcgspjQu71dKzDo3ii26vkmJQpvcA9XBD7UFv3tiGUq2cYO3PV47bRQe3r
	 joTSvKG0YOkbfm6g1ihg4d4PqO83KZ4l54ITgetEcRfKeCJRxHiAMfUiA2fNnna/3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SQFrBGuMZzlWN+KJZQSvfq1UKDP9uaaI/39hVK6DeSw=;
	b=aF1ItSxdqTvegamEwV7MtuQ9v0TSAp+GZj8AQxSCBAhI3AaOk0Tjofy/kQyS9BuCgl2R
	 K0qpEpTTma1MEeGuVSPVTcmNgaL6mJCmbgwoCPdRa/4W+uVo9fH6m/0IQA+uzXJ7Dm3rx
	 8CEdNP+n9L0N/vi5gqR11wyVmZ2JPbghxweB2liSylr/h6a0x9Ffoiagbqa3OD3uFRGVz
	 6zrT6Pri8QMmIqLV8OWb2gdcj+9UGxBawzZxpmTto1UV1Qr65Vt9C1YkZkftpagCbyNi8
	 KYTVDJQ+1We+DSDLg4oApM/76T2fbuja2Wp49IXd2ys6eidizFabES+y3poAkMDZVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoI8HwsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ED7606A31D;
	Mon,  7 Dec 2026 13:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoI8HwsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 383331F0093B;
	Mon,  7 Dec 2026 13:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651246;
	bh=SQFrBGuMZzlWN+KJZQSvfq1UKDP9uaaI/39hVK6DeSw=;
	h=Date:From:To:Cc:Subject;
	b=DoI8HwsSAJuibKBx4Pst+xWi1qJVJYRpG1aUIdAyssYRNKriP/el1bFrBHcXx3bCH
	 hcFPfnz4MKfprePni4dJNgox+yChAP8W3ixAAimrgJQpV5a8+JYYL12ygOdsUeZW6y
	 kodWMlOgDst+rLcdlvCYjH9AoiD7AJ+jS7A7xXqUeqeTFXvGXTq/a6y9l0tuLNxTRQ
	 OW8XMH67uGIWmjcobamWC359eve+iXFMXHYl/qK+6slpeUwrlVCZgqZWq7kZsqR21A
	 t9ND4rRd3HXe58Ay05qy6x+oycMoyAYOUJxH9SfTpIvvgXNH89nPnQkBBADDnRpd3B
	 O9Z7By2ubZFvw==
Date: Mon, 7 Dec 2026 13:47:22 +0000
From: Mark Brown <broonie@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Chi Zhiling <chizhiling@kylinos.cn>, Hengyu Liang <hengyul@cs.unc.edu>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: linux-next: manual merge of the vfs-brauner tree with the exfat tree
Message-ID: <axa46pHWfKaP6KcP@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="FEHNDqfV+pAX9hFL"
Content-Disposition: inline


--FEHNDqfV+pAX9hFL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the vfs-brauner tree got a conflict in:

  fs/exfat/file.c

between commits:

  b043a23f33aba ("exfat: do not change the volume label of a read-only moun=
t")
  b900c61a3f21b ("exfat: drain dirty pages after forced shutdown")
  cfdee4e5f5764 ("exfat: coordinate direct writes with mmap faults")

=66rom the exfat tree and commit:

  788f21d1f1923 ("exfat: don't set SB_RDONLY after filesystem errors")

=66rom the vfs-brauner tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc fs/exfat/file.c
index fa7e234d36104,b985f4e9b314b..0000000000000
--- a/fs/exfat/file.c
+++ b/fs/exfat/file.c
@@@ -687,13 -674,11 +703,17 @@@ static int exfat_ioctl_set_volume_label
 =20
  	uniname.name_len =3D ret;
 =20
+ 	ret =3D exfat_emergency_state(sb);
+ 	if (unlikely(ret))
+ 		return ret;
+=20
 -	return exfat_write_volume_label(sb, &uniname);
 +	ret =3D mnt_want_write_file(file);
 +	if (ret)
 +		return ret;
 +
 +	ret =3D exfat_write_volume_label(sb, &uniname);
 +	mnt_drop_write_file(file);
 +	return ret;
  }
 =20
  long exfat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
@@@ -1108,13 -899,10 +1129,14 @@@ static ssize_t exfat_file_write_iter(st
  	loff_t pos, valid_size, end;
  	int err;
 =20
- 	if (unlikely(exfat_forced_shutdown(inode->i_sb)))
- 		return -EIO;
+ 	err =3D exfat_emergency_state(inode->i_sb);
+ 	if (unlikely(err))
+ 		return err;
 =20
 +	/* Gap initialization and source faults require blocking operations. */
 +	if (iocb->ki_flags & IOCB_NOWAIT)
 +		return -EAGAIN;
 +
  	inode_lock(inode);
 =20
  	ret =3D generic_write_checks(iocb, iter);
@@@ -1213,51 -993,58 +1235,55 @@@ static ssize_t exfat_file_read_iter(str
  static vm_fault_t exfat_page_mkwrite(struct vm_fault *vmf)
  {
  	struct inode *inode =3D file_inode(vmf->vma->vm_file);
 +	struct address_space *mapping =3D inode->i_mapping;
  	struct exfat_inode_info *ei =3D EXFAT_I(inode);
 +	struct folio *folio =3D page_folio(vmf->page);
 +	loff_t fault_start =3D folio_pos(folio);
 +	loff_t new_valid_size, gap_start;
  	vm_fault_t ret;
 -	loff_t new_valid_size, mmap_valid_size, fault_page_start;
 -	int err;
 +	int error;
 =20
 -	err =3D exfat_emergency_state(inode->i_sb);
 -	if (unlikely(err))
 -		return vmf_fs_error(err);
++	error =3D exfat_emergency_state(inode->i_sb);
++	if (unlikely(error))
++		return vmf_fs_error(error);
+=20
 -	if (!inode_trylock(inode))
 -		return VM_FAULT_RETRY;
 -
 -	mmap_valid_size =3D ((loff_t)vmf->pgoff + 1) << PAGE_SHIFT;
 -	fault_page_start =3D ((loff_t)vmf->pgoff) << PAGE_SHIFT;
 -	new_valid_size =3D min(mmap_valid_size, i_size_read(inode));
 -
 -	if (exfat_get_valid_size(ei) < new_valid_size) {
 -		loff_t zeroed_size =3D exfat_get_zeroed_size(ei);
 -
 -		if (zeroed_size < fault_page_start) {
 -			/*
 -			 * Zero only the gap below the faulting page. The read
 -			 * fault populated its folio and iomap_page_mkwrite()
 -			 * will dirty it.
 -			 */
 -			err =3D exfat_prepare_valid_range(inode, zeroed_size,
 -					fault_page_start);
 -			if (err < 0) {
 -				inode_unlock(inode);
 -				return vmf_fs_error(err);
 -			}
 -		}
 -
 -		/*
 -		 * Track zeroed_size by block, not page, because writeback stops
 -		 * at i_size recording blocks wholly beyond it could skip a
 -		 * later required zeroing.
 -		 */
 -		exfat_advance_zeroed_size(ei,
 -				round_up(new_valid_size, i_blocksize(inode)));
 -		exfat_set_valid_size(ei, new_valid_size);
 -		mark_inode_dirty(inode);
 -	}
 +	if (unlikely(exfat_forced_shutdown(inode->i_sb)))
 +		return VM_FAULT_SIGBUS;
 =20
  	sb_start_pagefault(inode->i_sb);
 -	file_update_time(vmf->vma->vm_file);
 +	error =3D file_update_time(vmf->vma->vm_file);
 +	if (error) {
 +		ret =3D vmf_fs_error(error);
 +		goto out_pagefault;
 +	}
 +	filemap_invalidate_lock_shared(mapping);
 +
 +	if (folio->mapping !=3D mapping || fault_start >=3D i_size_read(inode)) {
 +		ret =3D VM_FAULT_NOPAGE;
 +		goto out_unlock;
 +	}
 +
 +	/* The faulting folio is already populated; initialize only its gap. */
 +	gap_start =3D max(exfat_get_valid_size(ei), exfat_get_zeroed_size(ei));
 +	error =3D exfat_prepare_range(inode, gap_start, fault_start, true);
 +	if (error) {
 +		ret =3D vmf_fs_error(error);
 +		goto out_unlock;
 +	}
 =20
 -	filemap_invalidate_lock_shared(inode->i_mapping);
  	ret =3D iomap_page_mkwrite(vmf, exfat_iomap_next, NULL);
 -	filemap_invalidate_unlock_shared(inode->i_mapping);
 +	if (ret =3D=3D VM_FAULT_LOCKED) {
 +		/* Buffered write may have grown EOF before we locked the folio. */
 +		new_valid_size =3D min(folio_next_pos(folio), i_size_read(inode));
 +		exfat_advance_zeroed_size(ei,
 +				round_up(new_valid_size, i_blocksize(inode)));
 +		if (exfat_advance_valid_size(ei, new_valid_size))
 +			mark_inode_dirty(inode);
 +	}
 +out_unlock:
 +	filemap_invalidate_unlock_shared(mapping);
 +out_pagefault:
  	sb_end_pagefault(inode->i_sb);
 -	inode_unlock(inode);
 =20
  	return ret;
  }

--FEHNDqfV+pAX9hFL
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWuOkACgkQJNaLcl1U
h9ABVwf/dldHatmeaAn8a/CRTnj5XJ6yQVhWmfmZoeBMUSSwQqjiWxHuHF4csZsD
n/3Qy32TRPiTjk0QPymEwVpr/RfdTJ8tDkXUsBWNnt8R3EtrFmNK7pD4GjlZeJvF
+a6c5OpM+D13hXJPGITFn9bY2KiDR4WkF233B8IqYYXXX+DhADNBuNZgfXtHWEDt
eVum0RY2gndgAoNhBHjFjeypLfBdP8FlDzWsXz4lf2vO0IlyZcmR7Uf/l5GvAR8t
G2C7Q8iXg35J67ftquUvUiEIzwqLpo09DKHIVTjfF8/Qdyzx3VD8SlPaGiQHV5Ey
wQiYuvqzC3Y/m/a2pchpm2TeX2s/Kg==
=mFwe
-----END PGP SIGNATURE-----

--FEHNDqfV+pAX9hFL--
