Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999721;
	b=bWSG4rR+6todZrdwXkubT4+edTeJRK/cihm/PjPl7qXBhhg0NOG6BOnav+71+Z5BCRAz
	 2A0zQ2DT6nPACZvOtRLMarA+SKGy98gtHVNOpdyHQzt0Q+hxf1QZy26emfoewnG37ypn+
	 /pwI222jgNXS/4d2NctCCJStbGtkziTf5HK8TV+kzXlqMYZCVS2ysejMDaYoiY3v272HI
	 iewvhdnEEVFzcX6OvAz4WHJfIH4mjlp27PkTIxIIXgW/tLy9dJ6paDWtmFQ2JqzXnNw1T
	 2/HShyZp8FgRsSionXlA+xlN54Rozp55u7pvv43GiwcOgHueoaIuuTRALEmfWF1jWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999721;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=ctUWrOoeS+K8K2BY7ABm2Reaqt7R2jskqBcxaV/sYuI=;
	b=yQok7DANF30xI3vFBMpRYL8NcBsptj9+17J6rouHRb35do2BiHzTcJdPImG1DOqKhmSn
	 bPziznQdgREfKHpQznEqkpQBJbE9MixAhmHdf1aIaJprSwIRPeJDzDmrwgYkaXKFDZ4qt
	 k43Zp7a3WvdpyUDV/GCAfCyhCNXicTEYFNPfy8x754REwX7re02eloA/SN7uSJuvKvQkQ
	 2E5+d9CzmXbTuKT0hmJFlQNrIFvOJkyqBQwFwfBo0njavAcbWgv8GKQruhrxHyYSOij+a
	 o85RFWzYFwV9aSzb41QxWP2u+fgOQrFNNwOoQinu/RpxcAGd4TuUKb+AytHjoDlPbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVVU6wRF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B34606A334;
	Fri, 11 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVVU6wRF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474C71F0156B;
	Fri, 11 Dec 2026 14:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999720;
	bh=ctUWrOoeS+K8K2BY7ABm2Reaqt7R2jskqBcxaV/sYuI=;
	h=Date:From:To:Cc:Subject;
	b=PVVU6wRFW9kfj3GJNan5fMuham1SmeCYi9ovoDXzI1uddz91OG/qH9b14b5sqv+MB
	 eBnOb1+8TSKJKiq0mv6cuQd/zOAL/ygbwtWJoNEp6jP3Mnvk0dnNpzQVx1XqfZ2SrT
	 g+WFn5GJPhM5vh4LPumMosHzRkZE3RBDOj+P2DmJbB9VQhgjqwap7xdGZDN6kQNA8P
	 CyETVGOrdJupzlpb5740mUVoTGrJN3v7fLobPhIW/WpGWKxQqbUAnWwgPsFo8xmJRh
	 jSKoXG1UEHOyo7qVpD1CO+dMykc5T8uMRb1FwfsTXy1s9YFt8whEQ0+GrpF9eD0Rd/
	 Xilh6sGLuxqDg==
Date: Fri, 11 Dec 2026 14:35:16 +0000
From: Mark Brown <broonie@kernel.org>
To: David Sterba <dsterba@suse.cz>
Cc: David Sterba <dsterba@suse.com>, Filipe Manana <fdmanana@suse.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Mani Tofigh <mt4022@columbia.edu>
Subject: linux-next: manual merge of the btrfs tree with the btrfs-fixes tree
Message-ID: <axwKJDBB39LFIIbn@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="guCMtMPi9mJfD8aD"
Content-Disposition: inline


--guCMtMPi9mJfD8aD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the btrfs tree got a conflict in:

  fs/btrfs/tree-log.c

between commit:

  c0c1d820ec648 ("btrfs: fix loss of fsynced file after link into new dir a=
nd unlink")

=66rom the btrfs-fixes tree and commit:

  f9f7c816f6a60 ("btrfs: fix loss of fsynced file after link into new dir a=
nd unlink")

=66rom the btrfs tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined fs/btrfs/tree-log.c
index a209d5e153c74,4c7cd9059ee8f..0000000000000
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@@ -30,6 -30,8 +30,8 @@@
  #include "print-tree.h"
  #include "tree-checker.h"
  #include "delayed-inode.h"
+ #include "volumes.h"
+ #include "raid-stripe-tree.h"
 =20
  #define MAX_CONFLICT_INODES 10
 =20
@@@ -158,6 -160,7 +160,7 @@@ struct walk_control=20
  	struct btrfs_path *subvol_path;
  };
 =20
+ __printf(5, 6) __cold
  static void do_abort_log_replay(struct walk_control *wc, const char *func=
tion,
  				unsigned int line, int error, const char *fmt, ...)
  {
@@@ -431,7 -434,7 +434,7 @@@ static int process_one_buffer(struct ex
 =20
  		if (btrfs_buffer_uptodate(eb, gen, NULL) && level =3D=3D 0) {
  			ret =3D btrfs_exclude_logged_extents(eb);
- 			if (ret)
+ 			if (unlikely(ret))
  				btrfs_abort_transaction(trans, ret);
  		}
  	}
@@@ -2940,7 -2943,7 +2943,7 @@@ static int clean_log_buffer(struct btrf
  		int ret;
 =20
  		ret =3D btrfs_pin_reserved_extent(trans, eb);
- 		if (ret)
+ 		if (unlikely(ret))
  			btrfs_abort_transaction(trans, ret);
  		return ret;
  	}
@@@ -3016,7 -3019,7 +3019,7 @@@ static noinline int walk_down_log_tree(
  			path->slots[*level]++;
  			if (wc->free) {
  				ret =3D btrfs_read_extent_buffer(next, &check);
- 				if (ret) {
+ 				if (unlikely(ret)) {
  					free_extent_buffer(next);
  					if (trans)
  						btrfs_abort_transaction(trans, ret);
@@@ -3035,7 -3038,7 +3038,7 @@@
  			continue;
  		}
  		ret =3D btrfs_read_extent_buffer(next, &check);
- 		if (ret) {
+ 		if (unlikely(ret)) {
  			free_extent_buffer(next);
  			if (trans)
  				btrfs_abort_transaction(trans, ret);
@@@ -3437,11 -3440,20 +3440,20 @@@ int btrfs_sync_log(struct btrfs_trans_h
  		goto out;
  	}
 =20
- 	if (log_root_tree->log_transid_committed >=3D root_log_ctx.log_transid) {
+ 	/*
+ 	 * A commit of the log root tree moves log_transid on even when it
+ 	 * gives up, so the log transaction we just joined can't be done.
+ 	 */
+ 	if (unlikely(log_root_tree->log_transid_committed >=3D
+ 		     root_log_ctx.log_transid)) {
+ 		DEBUG_WARN("log_transid_committed=3D%d log_transid=3D%d",
+ 			   log_root_tree->log_transid_committed,
+ 			   root_log_ctx.log_transid);
  		blk_finish_plug(&plug);
  		list_del_init(&root_log_ctx.list);
+ 		btrfs_wait_tree_log_extents(log, mark);
  		mutex_unlock(&log_root_tree->log_mutex);
- 		ret =3D root_log_ctx.log_ret;
+ 		ret =3D BTRFS_LOG_FORCE_COMMIT;
  		trace_btrfs_sync_log_exit(trans, root, ctx, ret);
  		goto out;
  	}
@@@ -3563,10 -3575,9 +3575,9 @@@
  	 * root->log_commit[index1] to false and any task attempting to sync the
  	 * log must wait for the previous log transaction to commit if it's
  	 * still in progress or wait for the current log transaction commit if
- 	 * someone else already started it. We use <=3D and not < because the
- 	 * first log transaction has an ID of 0.
+ 	 * someone else already started it.
  	 */
- 	ASSERT(btrfs_get_root_last_log_commit(root) <=3D log_transid,
+ 	ASSERT(btrfs_get_root_last_log_commit(root) < log_transid,
  	       "last_log_commit(root)=3D%d log_transid=3D%d",
  	       btrfs_get_root_last_log_commit(root), log_transid);
  	btrfs_set_root_last_log_commit(root, log_transid);
@@@ -3575,6 -3586,13 +3586,13 @@@ out_wake_log_root
  	mutex_lock(&log_root_tree->log_mutex);
  	btrfs_remove_all_log_ctxs(log_root_tree, index2, ret);
 =20
+ 	/*
+ 	 * If the commit gave up, log_transid still names the log transaction
+ 	 * we are retiring. Move it on, so that nobody joins a log transaction
+ 	 * whose result has already been handed out.
+ 	 */
+ 	if (log_root_tree->log_transid =3D=3D root_log_ctx.log_transid)
+ 		log_root_tree->log_transid++;
  	log_root_tree->log_transid_committed++;
  	log_root_tree->log_commit[index2] =3D false;
  	mutex_unlock(&log_root_tree->log_mutex);
@@@ -3614,7 -3632,7 +3632,7 @@@ static void free_log_tree(struct btrfs_
 =20
  	if (log->node) {
  		ret =3D walk_log_tree(&wc);
- 		if (ret) {
+ 		if (unlikely(ret)) {
  			/*
  			 * We weren't able to traverse the entire log tree, the
  			 * typical scenario is getting an -EIO when reading an
@@@ -4741,6 -4759,24 +4759,24 @@@ static int log_csums(struct btrfs_trans
  	return ret;
  }
 =20
+ static bool log_extent_needs_stripe_tree(struct btrfs_fs_info *fs_info,
+ 					 u64 disk_bytenr)
+ {
+ 	struct btrfs_chunk_map *map __free(btrfs_free_chunk_map) =3D NULL;
+=20
+ 	if (!btrfs_fs_incompat(fs_info, RAID_STRIPE_TREE))
+ 		return false;
+=20
+ 	if (disk_bytenr =3D=3D 0 || disk_bytenr >=3D EXTENT_MAP_LAST_BYTE)
+ 		return false;
+=20
+ 	map =3D btrfs_find_chunk_map(fs_info, disk_bytenr, 1);
+ 	if (!map)
+ 		return false;
+=20
+ 	return btrfs_need_stripe_tree_update(fs_info, map->type);
+ }
+=20
  static noinline int copy_items(struct btrfs_trans_handle *trans,
  			       struct btrfs_inode *inode,
  			       struct btrfs_path *dst_path,
@@@ -4847,6 -4883,14 +4883,14 @@@
  		    inode->last_reflink_trans < trans->transid)
  			continue;
 =20
+ 		if (!is_old_extent &&
+ 		    btrfs_file_extent_type(src, extent) !=3D BTRFS_FILE_EXTENT_INLINE) {
+ 			u64 bytenr =3D btrfs_file_extent_disk_bytenr(src, extent);
+=20
+ 			if (log_extent_needs_stripe_tree(trans->fs_info, bytenr))
+ 				return BTRFS_LOG_FORCE_COMMIT;
+ 		}
+=20
  		if (skip_csum)
  			goto add_to_batch;
 =20
@@@ -5124,6 -5168,9 +5168,9 @@@ static int log_one_extent(struct btrfs_
  	u64 block_len;
  	int ret;
 =20
+ 	if (log_extent_needs_stripe_tree(inode->root->fs_info, em->disk_bytenr))
+ 		return BTRFS_LOG_FORCE_COMMIT;
+=20
  	btrfs_set_stack_file_extent_generation(&fi, trans->transid);
  	if (em->flags & EXTENT_FLAG_PREALLOC)
  		btrfs_set_stack_file_extent_type(&fi, BTRFS_FILE_EXTENT_PREALLOC);
@@@ -7223,8 -7270,10 +7270,10 @@@ log_extents
  	 *    a power failure unless the log was synced as part of an fsync
  	 *    against any other unrelated inode.
  	 */
- 	if (!ctx->logging_new_name && log_mode !=3D LOG_INODE_EXISTS)
+ 	if (!ctx->logging_new_name && log_mode !=3D LOG_INODE_EXISTS) {
+ 		inode->last_sub_trans =3D ctx->log_transid;
  		inode->last_log_commit =3D inode->last_sub_trans;
+ 	}
  	spin_unlock(&inode->lock);
 =20
  	/*
@@@ -7520,7 -7569,8 +7569,8 @@@ static int log_all_new_ancestors(struc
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

--guCMtMPi9mJfD8aD
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscCiQACgkQJNaLcl1U
h9BX7gf8DBXQ7gBprjWcDx9QPV1H6vLb1i8p2abrfA2f5HDnomnva6yEbSJAxukJ
Rq757HN1XHAzJtI8PESfDaxoB3hdmlWflPw6iYkHyn9aGF+5ZM6AIwhrhqKjAB0Y
+DFaWrTziokrHZ4AlR9lwVAmtdQAHmzpq9LxQ7XI+Ltt3WRRogyXYBeplY7AbPZb
0mXZXAnRjOx/WbXrEkwiH3oTvhaUzsnIOTdET1IwwiRu1dqO04O8YXO5kGCOMxir
qm4XuZII9Ea90rP5zWup57u85+MKD6C+1NDqmNeQxDv3GVLPzIEOLMXa8hXlQADq
oog+enQ3Pucv5q6tuyzam67q/3w8Bg==
=7R0r
-----END PGP SIGNATURE-----

--guCMtMPi9mJfD8aD--
