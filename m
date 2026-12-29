Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549708;
	b=44BUjMqkbmOE+Lpp6/TBOi42WHqIKqFnMU8wrF+DH9Whdg+18NHcNz+1w6lbcLKT+Ztm
	 u4OU377FHPctUCPcjPluY381F6EKrs8mo+jsqXBOKhnmuGtvk5KAB4sctk5WwNJmn9SOG
	 2mxtWMKH0v4PfNweVb4pZY8PL0NU0ha1WvFN6kOVQnOadlvlHFqqtZjFI/pE6/Y5mJ0xT
	 XJKm5n3BkLRKjFebMFsB+JfGn/xzCmOApFbpo/7qVMRvj528d0VnYJ6hG7Tz8GCFQAt9p
	 gCd+UWvqLBPrvXcB4jAPI7h3lHjxTkSMMu4GId53TQVnJNZE6o56lNG+2gFdylG0UxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549708;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=PZ0pzhOjZEbcIo5LO9vhMf6mYypZG5UlByVCSSIBwSs=;
	b=p8rbG7K41uraJ9rxjr7rvgDKUIKCw2Pw08wQUMfYtHW5P9NNrNQGcncPLofpSWQJ5GqM
	 +CZNov6XwjF0TYflwdQbA8TzFfJdlvrlSbdwcVoKm72psDGh30gzbarTEgSbCveJT8tRc
	 YJH5bd9g9SZnLWi+BN6CIjlGKVzTh8Vb67TRyCWjDHiBPUDT2n2iJOxgHnTBQQ9MnloCP
	 j9xevn8mHZ/6BkvhrrSIIgmZpmjTnYEKxU1+JBV7ni1WFA4izHoVNLLOFY0W0blnufnFE
	 INRLLhAh0MHUPtue+xwtc5lfxjKW+qRq9mdjJ5+5LI9ebiguiZcX6OtN5To3f7M8bBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozlz8TRG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC6A3606A31F;
	Tue, 29 Dec 2026 13:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozlz8TRG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5FB1F000DA;
	Tue, 29 Dec 2026 13:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549708;
	bh=PZ0pzhOjZEbcIo5LO9vhMf6mYypZG5UlByVCSSIBwSs=;
	h=Date:From:To:Cc:Subject;
	b=ozlz8TRGnY4X5YjYFRkZ9H86g5Z5WpBj3+9o0hbHvtaL/IFNmk93d8wHWGq91eurD
	 B5gMxORO8yoDghOBCFQu7N+cjg68cFbuPR2+rrkKnzIcg1nOCZSyfI+EfZGrD2c5Sr
	 mU3/5pNRAYr5/A3obkNoN4f16k3rEZ45+Goyad59deyyIzVFJVWzOcvzpMQhExAA0m
	 MisGq757G6rb7dYmgSz5aIj1uIsL49D/ho4O+CWzbzT5Bo8k3Cx/H3ltHiPssq36aM
	 dad3/wakDCVHomrtLaiiFYjwV/rlf8Om2xM3rG0uefo5J1NKqOh1/GFhTs+j/ARfK5
	 KBEiyChBvtyeQ==
Date: Tue, 29 Dec 2026 13:08:23 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: =?iso-8859-1?Q?Adri=E1n_Garc=EDa?= Casado <adriangarciacasado42@gmail.com>,
	David Sterba <dsterba@suse.com>, Filipe Manana <fdmanana@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Josef Bacik <josef@bacik.io>, Josef Bacik <josef@toxicpanda.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mani Tofigh <mt4022@columbia.edu>,
	Miroslav Cimerman <mc@raidlab.org>
Subject: linux-next: manual merge of the btrfs tree with the origin tree
Message-ID: <azOwx76rFByLcD7W@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="bFfVAxrdaKlCWjOn"
Content-Disposition: inline


--bFfVAxrdaKlCWjOn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/tree-log.c

between commits:

  bc609aaa4af67 ("btrfs: warn when we don't find all the csums we need to l=
og in an ordered extent")
  5ca52e0195533 ("btrfs: warn when we don't find all the csums we need to l=
og in the csum root")
  a41f25c877c16 ("btrfs: simplify ordered extent iteration when logging csu=
ms")
  0a1e3044b5360 ("btrfs: factor out code to log csums from ordered extent i=
nto a helper")
  86da140bf83a1 ("btrfs: remove redundant log_root parameter from log_csums=
()")
  dc51c98998c7b ("btrfs: factor out code to log csums from csum root into a=
 helper")
  1dc49a72e4375 ("btrfs: fix fsync returning before the log is committed")
  5e6bc6250f7f1 ("btrfs: don't report success for a skipped log sync")
  3efc10b70219c ("btrfs: add missing unlikely tag to branches leading to tr=
ansaction aborts")
  cd5e8cf878f0d ("btrfs: add __printf and __cold attributes to do_abort_log=
_replay()")
  f2f4336e8a1cc ("btrfs: force a transaction commit when fsyncing stripe-tr=
ee extents")
  c0c1d820ec648 ("btrfs: fix loss of fsynced file after link into new dir a=
nd unlink")

=66rom the origin tree and commits:

  0bd4731455e90 ("btrfs: fix fsync returning before the log is committed")
  b250233981384 ("btrfs: don't report success for a skipped log sync")
  f9f7c816f6a60 ("btrfs: fix loss of fsynced file after link into new dir a=
nd unlink")
  5a11709566208 ("btrfs: add missing unlikely tag to branches leading to tr=
ansaction aborts")
  e450fc388293a ("btrfs: add __printf and __cold attributes to do_abort_log=
_replay()")
  7b735b3f53ccf ("btrfs: force a transaction commit when fsyncing stripe-tr=
ee extents")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/tree-log.c
index a27fbee6c9105,4c7cd9059ee8f..0000000000000
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@@ -4715,10 -4715,10 +4715,10 @@@ static int log_inode_item(struct btrfs_
 =20
  static int log_csums(struct btrfs_trans_handle *trans,
  		     struct btrfs_inode *inode,
 -		     struct btrfs_root *log_root,
  		     struct btrfs_ordered_sum *sums)
  {
  	const u64 lock_end =3D sums->logical + sums->len - 1;
 +	struct btrfs_root *log_root =3D inode->root->log_root;
  	struct extent_state *cached_state =3D NULL;
  	int ret;
 =20
@@@ -4777,54 -4777,6 +4777,54 @@@ static bool log_extent_needs_stripe_tre
  	return btrfs_need_stripe_tree_update(fs_info, map->type);
  }
 =20
 +static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
 +				    struct btrfs_inode *inode,
 +				    u64 start, u64 len)
 +{
 +	struct btrfs_root *csum_root;
 +	LIST_HEAD(ordered_sums);
 +	u64 logged_len =3D 0;
 +	int ret;
 +
 +	csum_root =3D btrfs_csum_root(trans->fs_info, start);
 +	if (unlikely(!csum_root)) {
 +		btrfs_err(trans->fs_info,
 +			  "missing csum root for extent at bytenr %llu",
 +			  start);
 +		return -EUCLEAN;
 +	}
 +
 +	ret =3D btrfs_lookup_csums_list(csum_root, start, start + len - 1,
 +				      &ordered_sums, false);
 +	if (ret < 0)
 +		return ret;
 +	ret =3D 0;
 +
 +	while (!list_empty(&ordered_sums)) {
 +		struct btrfs_ordered_sum *sums;
 +
 +		sums =3D list_first_entry(&ordered_sums, struct btrfs_ordered_sum, list=
);
 +		if (!ret) {
 +			logged_len +=3D sums->len;
 +			ret =3D log_csums(trans, inode, sums);
 +		}
 +		list_del(&sums->list);
 +		kfree(sums);
 +	}
 +
 +	if (unlikely(!ret && logged_len < len)) {
 +		/* Be noisy so fstests reports failure if it triggers this. */
 +		DEBUG_WARN();
 +		btrfs_warn(trans->fs_info,
 +"did not find all csums for inode %llu (root %llu), wanted %llu bytes fou=
nd %llu bytes, falling back to transaction commit",
 +			   btrfs_ino(inode), btrfs_root_id(inode->root),
 +			   len, logged_len);
 +		return BTRFS_LOG_FORCE_COMMIT;
 +	}
 +
 +	return ret;
 +}
 +
  static noinline int copy_items(struct btrfs_trans_handle *trans,
  			       struct btrfs_inode *inode,
  			       struct btrfs_path *dst_path,
@@@ -4892,6 -4844,10 +4892,6 @@@
  	dst_index =3D 0;
  	for (int i =3D 0; i < nr; i++) {
  		const int src_slot =3D start_slot + i;
 -		struct btrfs_root *csum_root;
 -		struct btrfs_ordered_sum *sums;
 -		struct btrfs_ordered_sum *sums_next;
 -		LIST_HEAD(ordered_sums);
  		u64 disk_bytenr;
  		u64 disk_num_bytes;
  		u64 extent_offset;
@@@ -4965,9 -4921,28 +4965,9 @@@
  			extent_num_bytes =3D btrfs_file_extent_num_bytes(src, extent);
  		}
 =20
 -		csum_root =3D btrfs_csum_root(trans->fs_info, disk_bytenr);
 -		if (unlikely(!csum_root)) {
 -			btrfs_err(trans->fs_info,
 -				  "missing csum root for extent at bytenr %llu",
 -				  disk_bytenr);
 -			return -EUCLEAN;
 -		}
 -
  		disk_bytenr +=3D extent_offset;
 -		ret =3D btrfs_lookup_csums_list(csum_root, disk_bytenr,
 -					      disk_bytenr + extent_num_bytes - 1,
 -					      &ordered_sums, false);
 -		if (ret < 0)
 -			return ret;
 -		ret =3D 0;
 -
 -		list_for_each_entry_safe(sums, sums_next, &ordered_sums, list) {
 -			if (!ret)
 -				ret =3D log_csums(trans, inode, log, sums);
 -			list_del(&sums->list);
 -			kfree(sums);
 -		}
 +		ret =3D log_csums_from_csum_root(trans, inode, disk_bytenr,
 +					       extent_num_bytes);
  		if (ret)
  			return ret;
 =20
@@@ -5058,47 -5033,21 +5058,47 @@@ static int extent_cmp(void *priv, cons
  	return 0;
  }
 =20
 +static int log_csums_from_ordered_extent(struct btrfs_trans_handle *trans,
 +					 struct btrfs_inode *inode,
 +					 struct btrfs_ordered_extent *ordered)
 +{
 +	struct btrfs_ordered_sum *sums;
 +	u64 logged_len =3D 0;
 +
 +	list_for_each_entry(sums, &ordered->csum_list, list) {
 +		int ret;
 +
 +		ret =3D log_csums(trans, inode, sums);
 +		if (ret)
 +			return ret;
 +		logged_len +=3D sums->len;
 +	}
 +
 +	if (unlikely(logged_len < ordered->disk_num_bytes)) {
 +		/* Be noisy so fstests reports failure if it triggers this. */
 +		DEBUG_WARN();
 +		btrfs_warn(trans->fs_info,
 +"did not find all csums for inode %llu (root %llu), wanted %llu bytes fou=
nd %llu bytes, falling back to transaction commit",
 +			   btrfs_ino(inode), btrfs_root_id(inode->root),
 +			   ordered->disk_num_bytes, logged_len);
 +		return BTRFS_LOG_FORCE_COMMIT;
 +	}
 +
 +	return 0;
 +}
 +
  static int log_extent_csums(struct btrfs_trans_handle *trans,
  			    struct btrfs_inode *inode,
 -			    struct btrfs_root *log_root,
  			    const struct extent_map *em,
  			    struct btrfs_log_ctx *ctx)
  {
  	struct btrfs_ordered_extent *ordered;
 -	struct btrfs_root *csum_root;
 -	u64 block_start;
 +	const u64 em_end =3D btrfs_extent_map_end(em);
 +	/* block_start is already adjusted for the file extent offset. */
 +	const u64 block_start =3D btrfs_extent_map_block_start(em);
  	u64 csum_offset;
  	u64 csum_len;
  	u64 mod_start =3D em->start;
 -	u64 mod_len =3D em->len;
 -	LIST_HEAD(ordered_sums);
 -	int ret =3D 0;
 =20
  	if (inode->flags & BTRFS_INODE_NODATASUM ||
  	    (em->flags & EXTENT_FLAG_PREALLOC) ||
@@@ -5107,54 -5056,99 +5107,54 @@@
 =20
  	list_for_each_entry(ordered, &ctx->ordered_extents, log_list) {
  		const u64 ordered_end =3D ordered->file_offset + ordered->num_bytes;
 -		const u64 mod_end =3D mod_start + mod_len;
 -		struct btrfs_ordered_sum *sums;
 -
 -		if (mod_len =3D=3D 0)
 -			break;
 +		int ret;
 =20
  		if (ordered_end <=3D mod_start)
  			continue;
 -		if (mod_end <=3D ordered->file_offset)
 +		if (em_end <=3D ordered->file_offset)
  			break;
 =20
  		/*
 -		 * We are going to copy all the csums on this ordered extent, so
 -		 * go ahead and adjust mod_start and mod_len in case this ordered
 -		 * extent has already been logged.
 +		 * Log csums from the csum root for any subrange before this
 +		 * ordered extent. This avoids double-counting or masking
 +		 * missing csums if an interior ordered extent hasn't completed
 +		 * yet or completes concurrently.
  		 */
  		if (ordered->file_offset > mod_start) {
 -			if (ordered_end >=3D mod_end)
 -				mod_len =3D ordered->file_offset - mod_start;
 -			/*
 -			 * If we have this case
 -			 *
 -			 * |--------- logged extent ---------|
 -			 *       |----- ordered extent ----|
 -			 *
 -			 * Just don't mess with mod_start and mod_len, we'll
 -			 * just end up logging more csums than we need and it
 -			 * will be ok.
 -			 */
 -		} else {
 -			if (ordered_end < mod_end) {
 -				mod_len =3D mod_end - ordered_end;
 -				mod_start =3D ordered_end;
 -			} else {
 -				mod_len =3D 0;
 -			}
 -		}
 +			const u64 gap_len =3D ordered->file_offset - mod_start;
 =20
 -		/*
 -		 * To keep us from looping for the above case of an ordered
 -		 * extent that falls inside of the logged extent.
 -		 */
 -		if (test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags))
 -			continue;
 -
 -		list_for_each_entry(sums, &ordered->csum_list, list) {
 -			ret =3D log_csums(trans, inode, log_root, sums);
 +			csum_offset =3D mod_start - em->start;
 +			ASSERT(!btrfs_extent_map_is_compressed(em));
 +			ret =3D log_csums_from_csum_root(trans, inode,
 +						       block_start + csum_offset,
 +						       gap_len);
  			if (ret)
  				return ret;
  		}
 -	}
 =20
 -	/* We're done, found all csums in the ordered extents. */
 -	if (mod_len =3D=3D 0)
 -		return 0;
 +		if (!test_and_set_bit(BTRFS_ORDERED_LOGGED_CSUM, &ordered->flags)) {
 +			ret =3D log_csums_from_ordered_extent(trans, inode, ordered);
 +			if (ret)
 +				return ret;
 +		}
 +
 +		if (ordered_end >=3D em_end)
 +			return 0;
 +
 +		mod_start =3D ordered_end;
 +	}
 =20
  	/* If we're compressed we have to save the entire range of csums. */
  	if (btrfs_extent_map_is_compressed(em)) {
 +		ASSERT(mod_start =3D=3D em->start);
  		csum_offset =3D 0;
  		csum_len =3D em->disk_num_bytes;
  	} else {
  		csum_offset =3D mod_start - em->start;
 -		csum_len =3D mod_len;
 +		csum_len =3D em_end - mod_start;
  	}
 =20
 -	/* block start is already adjusted for the file extent offset. */
 -	block_start =3D btrfs_extent_map_block_start(em);
 -	csum_root =3D btrfs_csum_root(trans->fs_info, block_start);
 -	if (unlikely(!csum_root)) {
 -		btrfs_err(trans->fs_info,
 -			  "missing csum root for extent at bytenr %llu",
 -			  block_start);
 -		return -EUCLEAN;
 -	}
 -
 -	ret =3D btrfs_lookup_csums_list(csum_root, block_start + csum_offset,
 -				      block_start + csum_offset + csum_len - 1,
 -				      &ordered_sums, false);
 -	if (ret < 0)
 -		return ret;
 -	ret =3D 0;
 -
 -	while (!list_empty(&ordered_sums)) {
 -		struct btrfs_ordered_sum *sums =3D list_first_entry(&ordered_sums,
 -								  struct btrfs_ordered_sum,
 -								  list);
 -		if (!ret)
 -			ret =3D log_csums(trans, inode, log_root, sums);
 -		list_del(&sums->list);
 -		kfree(sums);
 -	}
 -
 -	return ret;
 +	return log_csums_from_csum_root(trans, inode, block_start + csum_offset,=
 csum_len);
  }
 =20
  static int log_one_extent(struct btrfs_trans_handle *trans,
@@@ -5198,7 -5192,7 +5198,7 @@@
  	btrfs_set_stack_file_extent_ram_bytes(&fi, em->ram_bytes);
  	btrfs_set_stack_file_extent_compression(&fi, compress_type);
 =20
 -	ret =3D log_extent_csums(trans, inode, log, em, ctx);
 +	ret =3D log_extent_csums(trans, inode, em, ctx);
  	if (ret)
  		return ret;
 =20
@@@ -7575,7 -7569,8 +7575,8 @@@ static int log_all_new_ancestors(struc
  	 * link, unlink or rename in the current transaction, since the dentry
  	 * used for the fsync may then be an unlinked one.
  	 */
- 	if (inode->vfs_inode.i_nlink < 2 && inode->last_unlink_trans < trans->tr=
ansid) {
+ 	if (inode->vfs_inode.i_nlink < 2 &&
+ 	    inode->last_unlink_trans < trans->transid) {
  		ret =3D log_new_ancestors_fast(trans, inode, parent, ctx);
  		goto out;
  	}

--bFfVAxrdaKlCWjOn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszsMcACgkQJNaLcl1U
h9CTHgf+JYK9B6uWkBcx7mirnfsurZZeeoTMLRtpcBzyYTDakVVChas8DGV/wRAM
eMgW4J6Yoy96utZ2+wy2nnlJvyAte4hauRUM6kc9uo45u0RFEknNJnnuksb1XUMg
DzsT3auhd6UMO5dNEozqZl/Ye/YIHEEnPz103+u3jF+VxHGDQeebbLjllXKTyrmG
3RIgdvGiXwsTlwLhncFgr36akeRVFUCLl0TR9xDktrKEA4WW8k4gf/Q8Wf/b08NJ
p/uSX071qPBffxCjO+UwvO1nBEF1NvSGMXhkfuk826jtMqRUGYCmbkW4u6kHHwlq
YJYhgQR+MSFi2qaN9mfEFtsD83NiWA==
=yiwd
-----END PGP SIGNATURE-----

--bFfVAxrdaKlCWjOn--
