Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999734;
	b=RH+Zuc1NVBOtnzwtNbYXNahGZpTpFF5aW8Uza0lkWuzTpDWipOywcGykOwFDoppuNcHD
	 oH+O8vNdtxa5xcH3JM8sDZ59a1sAwP/k+8SZ7TzKMPZIyXU02qDLzFx+3WLSy01V6CHIk
	 7UweYH/ftg5D0li7AAP5jW05NbNu7bZW/0rR4VQiD07Svd0InBeGT0YBuiqPZo7wVZ3fP
	 q9sTlGhCm06RFDkgQA0J0jhg5YWwp91b22M4XFl8RMKTT+H/WTZC4Uxo6QWrfWCeoey2m
	 wI8Qub6AkbGtORby/4/q0oQbx8lxlCLEimQjouKYw83KAi4d0ePQZ5DOo7csKqn+6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999734;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=nPvfbRRe0kYHgAU8brh+D+lvAhi4Z3JsT9VLIQfXd2c=;
	b=gVuhpkljsYNIku+nvmGYJS0kE7Rd9LQURnMeZnCuGbwWKAJPztd8vESpfWLwMrxL7wUB
	 479YqginjXG+QaiKGwy74rs8XHis9xYzSl38u3OOVYJcyk9YOl7dOmD0HBqACyYBipJl+
	 Z5CJEtsRde5d2z/UM4aRsWdYqZ/MMtFGA/h2KS4JqfRhcHt6GPsbRWspcitygmStF33Fu
	 vNwxiSfbvZLuWG5u9Udj4+2jQLfo99MjoksoONL+3MsjB3aITKfh1yQA6+fgp1xHXwzLp
	 HGgQtwsQ2LJu2QxceEaL3VZXXgouIOoCNjfKh7w0uRZ5URiSf0t007CtU9A32b/4WJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bt6nCr/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD6D606A325;
	Fri, 11 Dec 2026 14:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt6nCr/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE041F01564;
	Fri, 11 Dec 2026 14:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999734;
	bh=nPvfbRRe0kYHgAU8brh+D+lvAhi4Z3JsT9VLIQfXd2c=;
	h=Date:From:To:Cc:Subject;
	b=bt6nCr/Ov0qP+pV46BxG/Kr6faiy4RdGheH8bkNGd926YP3wstDPCRWTKZKhK6wqR
	 I59n7RZDgtknAKNo6wYru49xMgj38NRIPuhFrhXhWMvW/I0gq9NOPwDQc2YO3Hz23M
	 tMUKEcgkjZoBjBCsaPgmMmtBW8O1L/veiV7vhG9MqU1GMtu1Pr++EeAXS516hrMVaM
	 yO0vAyeAY3CcxoyhC9S3tm40qBWhZfu9voAZaKZg6L5vdqrl4N3mUNKN54GZKjwulG
	 fOnuOg3okqYQpE1bfCPPY2VhcvfFrE6birxcJ83rJ8bUQiRS7/748YKuamYWB/RCCO
	 xMoGhfeeTRf+Q==
Date: Fri, 11 Dec 2026 14:35:30 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: David Sterba <dsterba@suse.com>, Filipe Manana <fdmanana@suse.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Melon Liu <melon1335@163.com>
Subject: linux-next: manual merge of the btrfs tree with the btrfs-fixes tree
Message-ID: <axwKMt2iLoUlr4yp@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="3/UqmMEe9eaepfrx"
Content-Disposition: inline


--3/UqmMEe9eaepfrx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/reflink.c

between commit:

  5e41512e1134e ("btrfs: fix zeroing tail of copied inline extent when refl=
inking")

=66rom the btrfs-fixes tree and commits:

  4fa7ebd271300 ("btrfs: fix zeroing tail of copied inline extent when refl=
inking")
  bc826cb393647 ("btrfs: fix deadlocks with transaction commit when cloning=
 inline extents")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/reflink.c
index cc3e9d24a6562,7576107e81284..0000000000000
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@@ -58,7 -58,8 +58,8 @@@ static int copy_inline_to_page(struct b
  			       char *inline_data,
  			       const u64 size,
  			       const u64 datal,
- 			       const u8 comp_type)
+ 			       const u8 comp_type,
+ 			       struct btrfs_trans_handle **trans_out)
  {
  	struct btrfs_fs_info *fs_info =3D inode->root->fs_info;
  	const u32 block_size =3D fs_info->sectorsize;
@@@ -84,6 -85,26 +85,26 @@@
  	if (ret)
  		goto out;
 =20
+ 	/*
+ 	 * Start the transaction before creating and dirtying the folio. Otherwi=
se,
+ 	 * btrfs_start_transaction() could wait for a transaction commit while
+ 	 * flushoncommit writeback waits for the destination range locked by the
+ 	 * caller.
+ 	 *
+ 	 * This ordering also prevents transaction space reservation from trigge=
ring
+ 	 * data async reclaim after the folio has been dirtied. btrfs_clone()
+ 	 * returns after copying the inline extent to a folio, so its caller can
+ 	 * unlock the range and flush the folio before cloning the remaining ran=
ge.
+ 	 *
+ 	 * 1 unit to update the inode item.
+ 	 */
+ 	*trans_out =3D btrfs_start_transaction(inode->root, 1);
+ 	if (IS_ERR(*trans_out)) {
+ 		ret =3D PTR_ERR(*trans_out);
+ 		*trans_out =3D NULL;
+ 		goto out_unlock;
+ 	}
+=20
  	folio =3D __filemap_get_folio(mapping, file_offset >> PAGE_SHIFT,
  					FGP_LOCK | FGP_ACCESSED | FGP_CREAT,
  					btrfs_alloc_write_mask(mapping));
@@@ -101,15 -122,8 +122,8 @@@
  		goto out_unlock;
 =20
  	/*
- 	 * After dirtying the page our caller will need to start a transaction,
- 	 * and if we are low on metadata free space, that can cause flushing of
- 	 * delalloc for all inodes in order to get metadata space released.
- 	 * However we are holding the range locked for the whole duration of
- 	 * the clone/dedupe operation, so we may deadlock if that happens and no
- 	 * other task releases enough space. So mark this inode as not being
- 	 * possible to flush to avoid such deadlock. We will clear that flag
- 	 * when we finish cloning all extents, since a transaction is started
- 	 * after finding each extent to clone.
+ 	 * Prevent data async reclaim from flushing this inode while the destina=
tion
+ 	 * range is locked. The flag is cleared when btrfs_clone() returns.
  	 */
  	set_bit(BTRFS_INODE_NO_DELALLOC_FLUSH, &inode->runtime_flags);
 =20
@@@ -157,16 -171,29 +171,29 @@@
  		folio_zero_range(folio, foffset, zero_len);
  	}
 =20
+ 	/*
+ 	 * A transaction commit may start writeback before all extwriters have
+ 	 * left the transaction. Update i_size while the folio is still locked
+ 	 * and before marking it dirty, so that writeback cannot treat it as
+ 	 * being beyond EOF.
+ 	 */
+ 	if (file_offset + datal > i_size_read(&inode->vfs_inode))
+ 		i_size_write(&inode->vfs_inode, file_offset + datal);
+=20
  	btrfs_folio_set_uptodate(fs_info, folio, file_offset, block_size);
  	btrfs_folio_set_dirty(fs_info, folio, file_offset, block_size);
  out_unlock:
- 	if (!IS_ERR(folio)) {
+ 	if (!IS_ERR_OR_NULL(folio)) {
  		folio_unlock(folio);
  		folio_put(folio);
  	}
  	if (ret)
  		btrfs_delalloc_release_space(inode, data_reserved, file_offset,
  					     block_size, true);
+ 	if (ret && *trans_out) {
+ 		btrfs_end_transaction(*trans_out);
+ 		*trans_out =3D NULL;
+ 	}
  	btrfs_delalloc_release_extents(inode, block_size);
  out:
  	extent_changeset_free(data_reserved);
@@@ -187,7 -214,8 +214,8 @@@ static int clone_copy_inline_extent(str
  				    const u64 size,
  				    const u8 comp_type,
  				    char *inline_data,
- 				    struct btrfs_trans_handle **trans_out)
+ 				    struct btrfs_trans_handle **trans_out,
+ 				    bool *copied_inline_to_page)
  {
  	struct btrfs_root *root =3D inode->root;
  	struct btrfs_fs_info *fs_info =3D root->fs_info;
@@@ -197,12 -225,12 +225,12 @@@
  	struct btrfs_drop_extents_args drop_args =3D { 0 };
  	int ret;
  	struct btrfs_key key;
- 	bool copied_inline_to_page =3D false;
 =20
  	if (new_key->offset > 0) {
  		ret =3D copy_inline_to_page(inode, new_key->offset,
- 					  inline_data, size, datal, comp_type);
- 		copied_inline_to_page =3D (ret =3D=3D 0);
+ 					  inline_data, size, datal, comp_type,
+ 					  &trans);
+ 		*copied_inline_to_page =3D (ret =3D=3D 0);
  		goto out;
  	}
 =20
@@@ -307,73 -335,6 +335,6 @@@ copy_inline_extent
  	if (unlikely(ret))
  		btrfs_abort_transaction(trans, ret);
  out:
- 	if (!ret && !trans) {
- 		if (copied_inline_to_page &&
- 		    new_key->offset + datal > i_size_read(&inode->vfs_inode)) {
- 			/*
- 			 * If we copied the inline extent data to a page/folio
- 			 * beyond the i_size of the destination inode, then we
- 			 * need to increase the i_size before we start a
- 			 * transaction to update the inode item. This is to
- 			 * prevent a deadlock when the flushoncommit mount
- 			 * option is used, which happens like this:
- 			 *
- 			 * 1) Task A clones an inline extent from inode X to an
- 			 *    offset of inode Y that is beyond Y's current
- 			 *    i_size. This means we copied the inline extent's
- 			 *    data to a folio of inode Y that is beyond its EOF,
- 			 *    using the call above to copy_inline_to_page();
- 			 *
- 			 * 2) Task B starts a transaction commit and calls
- 			 *    btrfs_start_delalloc_flush() to flush delalloc;
- 			 *
- 			 * 3) The delalloc flushing sees the new dirty folio of
- 			 *    inode Y and when it attempts to flush it, it ends
- 			 *    up at extent_writepage() and sees that the offset
- 			 *    of the folio is beyond the i_size of inode Y, so
- 			 *    it attempts to invalidate the folio by calling
- 			 *    folio_invalidate(), which ends up at btrfs' folio
- 			 *    invalidate callback - btrfs_invalidate_folio().
- 			 *    There it tries to lock the folio's range in inode
- 			 *    Y's extent io tree, but it blocks since it's
- 			 *    currently locked by task A - during reflink we
- 			 *    lock the inodes and the source and destination
- 			 *    ranges after flushing all delalloc and waiting for
- 			 *    ordered extent completion - after that we don't
- 			 *    expect to have dirty folios in the ranges, the
- 			 *    exception is if we have to copy an inline extent's
- 			 *    data (because the destination offset is not zero);
- 			 *
- 			 * 4) Task A then does the 'goto out' below and attempts
- 			 *    to start a transaction to update the inode item,
- 			 *    and then it's blocked since the current
- 			 *    transaction is in the TRANS_STATE_COMMIT_START
- 			 *    state. Therefore task A has to wait for the
- 			 *    current transaction to become unblocked (its
- 			 *    state >=3D TRANS_STATE_UNBLOCKED).
- 			 *
- 			 * This leads to a deadlock - the task committing the
- 			 * transaction waiting for the delalloc flushing which
- 			 * is blocked during folio invalidation on the inode's
- 			 * extent lock and the reflink task waiting for the
- 			 * current transaction to be unblocked so that it can
- 			 * start a new one to update the inode item (while
- 			 * holding the extent lock).
- 			 */
- 			i_size_write(&inode->vfs_inode, new_key->offset + datal);
- 		}
- 		/*
- 		 * No transaction here means we copied the inline extent into a
- 		 * page of the destination inode.
- 		 *
- 		 * 1 unit to update inode item
- 		 */
- 		trans =3D btrfs_start_transaction(root, 1);
- 		if (IS_ERR(trans)) {
- 			ret =3D PTR_ERR(trans);
- 			trans =3D NULL;
- 		}
- 	}
  	if (ret && trans)
  		btrfs_end_transaction(trans);
  	if (!ret)
@@@ -393,8 -354,8 +354,8 @@@ copy_to_page
  	btrfs_release_path(path);
 =20
  	ret =3D copy_inline_to_page(inode, new_key->offset,
- 				  inline_data, size, datal, comp_type);
- 	copied_inline_to_page =3D (ret =3D=3D 0);
+ 				  inline_data, size, datal, comp_type, &trans);
+ 	*copied_inline_to_page =3D (ret =3D=3D 0);
 =20
  	goto out;
  }
@@@ -409,10 -370,14 +370,14 @@@
   * @olen_aligned:    Block-aligned value of olen
   * @destoff:         Offset within @inode to start clone
   * @no_time_update:  Whether to update mtime/ctime on the target inode
+  * @inline_end:      Set to the sector-aligned destination end offset if =
inline
+  *                   data was copied to a folio, otherwise set to 0. On s=
uccess,
+  *                   the caller must unlock and flush that range before c=
loning
+  *                   any remaining range.
   */
  static int btrfs_clone(struct btrfs_inode *src, struct btrfs_inode *inode,
  		       const u64 off, const u64 olen, const u64 olen_aligned,
- 		       const u64 destoff, bool no_time_update)
+ 		       const u64 destoff, bool no_time_update, u64 *inline_end)
  {
  	struct btrfs_fs_info *fs_info =3D inode->root->fs_info;
  	BTRFS_PATH_AUTO_FREE(path);
@@@ -427,6 -392,8 +392,8 @@@
  	u64 last_dest_end =3D destoff;
  	u64 prev_extent_end =3D off;
 =20
+ 	*inline_end =3D 0;
+=20
  	ret =3D -ENOMEM;
  	buf =3D kvmalloc(fs_info->nodesize, GFP_KERNEL);
  	if (!buf)
@@@ -452,6 -419,7 +419,7 @@@
  		u64 datao =3D 0, datal =3D 0;
  		u8 comp;
  		u64 drop_start;
+ 		bool copied_inline_to_page =3D false;
 =20
  		/* Note the key will change type as we walk through the tree */
  		ret =3D btrfs_search_slot(NULL, src->root, &key, path, 0, 0);
@@@ -573,10 -541,9 +541,9 @@@ process_slot
  			clone_info.file_offset =3D new_key.offset;
  			clone_info.extent_buf =3D buf;
  			clone_info.is_new_extent =3D false;
- 			clone_info.update_times =3D !no_time_update;
  			ret =3D btrfs_replace_file_extents(inode, path,
  					drop_start, new_key.offset + datal - 1,
- 					&clone_info, &trans);
+ 					&clone_info, !no_time_update, &trans);
  			if (ret)
  				goto out;
  		} else {
@@@ -600,7 -567,8 +567,8 @@@
 =20
  			ret =3D clone_copy_inline_extent(inode, path, &new_key,
  						       drop_start, datal, size,
- 						       comp, buf, &trans);
+ 						       comp, buf, &trans,
+ 						       &copied_inline_to_page);
  			if (ret)
  				goto out;
  		}
@@@ -631,6 -599,11 +599,11 @@@
  						destoff, olen, no_time_update);
  		if (ret)
  			goto out;
+ 		/* Do not start another transaction with the dirty range locked. */
+ 		if (copied_inline_to_page) {
+ 			*inline_end =3D last_dest_end;
+ 			goto out;
+ 		}
  		if (new_key.offset + datal >=3D destoff + len)
  			break;
 =20
@@@ -673,7 -646,8 +646,8 @@@
  			btrfs_set_inode_full_sync(inode);
 =20
  		ret =3D btrfs_replace_file_extents(inode, path,
- 				last_dest_end, destoff + len - 1, NULL, &trans);
+ 				last_dest_end, destoff + len - 1, NULL,
+ 				!no_time_update, &trans);
  		if (ret)
  			goto out;
 =20
@@@ -687,6 -661,60 +661,60 @@@ out
  	return ret;
  }
 =20
+ static int btrfs_clone_range(struct btrfs_inode *src, struct btrfs_inode =
*inode,
+ 			     u64 off, u64 olen, u64 olen_aligned, u64 destoff,
+ 			     bool no_time_update)
+ {
+ 	struct extent_state *cached_state =3D NULL;
+ 	const u32 bs =3D inode->root->fs_info->sectorsize;
+ 	const u64 end =3D round_up(destoff + olen_aligned, bs) - 1;
+=20
+ 	while (1) {
+ 		u64 inline_end;
+ 		u64 cloned;
+ 		int ret;
+=20
+ 		/*
+ 		 * Lock destination range to serialize with concurrent readahead(), and
+ 		 * we are safe from concurrency with relocation of source extents
+ 		 * because we have already locked the inode's i_mmap_lock in exclusive
+ 		 * mode.
+ 		 */
+ 		btrfs_lock_extent(&inode->io_tree, destoff, end, &cached_state);
+ 		ret =3D btrfs_clone(src, inode, off, olen, olen_aligned, destoff,
+ 				  no_time_update, &inline_end);
+ 		btrfs_unlock_extent(&inode->io_tree, destoff, end, &cached_state);
+ 		if (ret || inline_end =3D=3D 0 || inline_end =3D=3D end + 1)
+ 			return ret;
+=20
+ 		/*
+ 		 * Flush the folio containing the cloned inline data and wait for
+ 		 * ordered extent completion before processing later extents or holes.
+ 		 * Otherwise a transaction commit could persist those extents beyond
+ 		 * a gap in the file extent tree.
+ 		 *
+ 		 * Writeback needs to lock the dirty folio's range, so release the enti=
re
+ 		 * destination range lock before flushing it. The inode and i_mmap locks
+ 		 * remain held while we flush and clone the rest.
+ 		 *
+ 		 * Unlocking the range and flushing the dirty folio also avoids
+ 		 * deadlocks with flushoncommit or data async reclaim when starting
+ 		 * transactions to clone the remaining range.
+ 		 */
+ 		cloned =3D inline_end - destoff;
+ 		ret =3D btrfs_wait_ordered_range(inode, destoff, cloned);
+ 		if (ret)
+ 			return ret;
+ 		if (fatal_signal_pending(current))
+ 			return -EINTR;
+=20
+ 		off +=3D cloned;
+ 		olen -=3D cloned;
+ 		olen_aligned -=3D cloned;
+ 		destoff =3D inline_end;
+ 	}
+ }
+=20
  static void btrfs_double_mmap_lock(struct btrfs_inode *inode1, struct btr=
fs_inode *inode2)
  {
  	if (inode1 < inode2)
@@@ -704,21 -732,11 +732,11 @@@ static void btrfs_double_mmap_unlock(st
  static int btrfs_extent_same_range(struct btrfs_inode *src, u64 loff, u64=
 len,
  				   struct btrfs_inode *dst, u64 dst_loff)
  {
- 	struct extent_state *cached_state =3D NULL;
  	struct btrfs_fs_info *fs_info =3D src->root->fs_info;
  	const u32 bs =3D fs_info->sectorsize;
- 	const u64 end =3D round_up(dst_loff + len, bs) - 1;
  	int ret;
 =20
- 	/*
- 	 * Lock destination range to serialize with concurrent readahead(), and
- 	 * we are safe from concurrency with relocation of source extents
- 	 * because we have already locked the inode's i_mmap_lock in exclusive
- 	 * mode.
- 	 */
- 	btrfs_lock_extent(&dst->io_tree, dst_loff, end, &cached_state);
- 	ret =3D btrfs_clone(src, dst, loff, len, ALIGN(len, bs), dst_loff, true);
- 	btrfs_unlock_extent(&dst->io_tree, dst_loff, end, &cached_state);
+ 	ret =3D btrfs_clone_range(src, dst, loff, len, ALIGN(len, bs), dst_loff,=
 true);
 =20
  	btrfs_btree_balance_dirty(fs_info);
 =20
@@@ -770,7 -788,6 +788,6 @@@ out
  static noinline int btrfs_clone_files(struct file *file, struct file *fil=
e_src,
  					u64 off, u64 olen, u64 destoff)
  {
- 	struct extent_state *cached_state =3D NULL;
  	struct btrfs_inode *inode =3D BTRFS_I(file_inode(file));
  	struct btrfs_inode *src =3D BTRFS_I(file_inode(file_src));
  	struct btrfs_fs_info *fs_info =3D inode->root->fs_info;
@@@ -810,16 -827,8 +827,8 @@@
  			return ret;
  	}
 =20
- 	/*
- 	 * Lock destination range to serialize with concurrent readahead(), and
- 	 * we are safe from concurrency with relocation of source extents
- 	 * because we have already locked the inode's i_mmap_lock in exclusive
- 	 * mode.
- 	 */
- 	end =3D round_up(destoff + len, bs) - 1;
- 	btrfs_lock_extent(&inode->io_tree, destoff, end, &cached_state);
- 	ret =3D btrfs_clone(src, inode, off, olen, len, destoff, false);
- 	btrfs_unlock_extent(&inode->io_tree, destoff, end, &cached_state);
+ 	ret =3D btrfs_clone_range(src, inode, off, olen, len, destoff,
+ 				!btrfs_should_update_cmtime(file));
  	if (ret < 0)
  		return ret;
 =20
@@@ -841,6 -850,7 +850,7 @@@
  	 * Invalidate page cache so that future reads will see the cloned data
  	 * immediately and not the previous data.
  	 */
+ 	end =3D round_up(destoff + len, bs) - 1;
  	ret =3D filemap_invalidate_inode(&inode->vfs_inode, false, destoff, end);
  	if (ret < 0)
  		return ret;

--3/UqmMEe9eaepfrx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCjEACgkQJNaLcl1U
h9BJFQf/TpVencEFVXuklojkrUTiKmls/dccDdyTv6ZmW9XcGXmgPcbo2Xsnx3jl
Ez70MBS7GPTU4GgHjBLxsdDW5y2YWQRgZSv59eUpAdN6F0qRnXqjHY7YYBFaAsZU
9UCDDcxtOnxmyJowh5taj4Kd+IwdfPJODqH4jX4yAdZvsx93Ip2yir6J8n7oCvwM
OxfFARqYVaDPL6209x4qBdYPvbl8hhAV5s1I3hUQwvlCukHtQz+M+LrNLuAWOxT3
f+aDl6CRH82AYtEBv/SVkit7PvsHyj5p9LDzq8PqOHVlZMedXB4fO6n/9wstvBgX
UCCiiwnm2lg+oAjS5cqteNTTNdFJ3g==
=eGOz
-----END PGP SIGNATURE-----

--3/UqmMEe9eaepfrx--
