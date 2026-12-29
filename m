Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552125;
	b=4uBbo/UfsN5gFCosa5qgmCkxqBzOFx0hxS2X/nvwFSla7b03FyjkkCaP5FqImSsS9ii6
	 PB1NJKhjGc5dJIMW0R3+dA0C0k+PEJEarAo6/t/L9MgnX0O3HayNHrn6Pwn8uy2Ro3mUA
	 K3dnVE3zUEC1dWXoH3s/6f+ZFeL3xt2WzcDKvXjvjABu+wfw0KmEKH8hmhXcGhZljU6mI
	 4OJzEAwgsDdqu+o2ZbwfuLWIDxwON5Do3ruLr18JiaS+R51Uw2oics9EiledCzKbaNKDL
	 3DCtW3yyQDr8Z/IZFnCKQ1nnUUVsu08ozExr3+frYRMUo9kn8FN+AH2bWCKZdYKGQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7s/q81G1DC3w+X/UvcgJOlrAWl6TqmyRXG5jK7PHvz0=;
	b=XyUnk1QO/CafXqt/U6HLcBadKsnI7xFRg1vcKMTrLJVXKRle+IIno4WtrnZQ99YRu89Z
	 zcDo1dChf7RiDs0PRZUtAPRbUr9kJq12yfPNerpOiH4smMsY9kFunDodoPahJPzusJFyj
	 PP+lBMdlb7mkyMSOR7iYt0D6P9kEo3pM9GMrsuqZ4u2z8Uvz+JrAmaeE7xoUvmSNqy5h7
	 eN+2IXQZZEBRX918ii0rlTWc8FEa/qO+1Il5hdHWaByq0dwrJjnHSLh+s1+Xzs3apH8LI
	 d+u+48e+d11UL2hLIBkxBRom0SD2mcQS1yT7zsUCgvfDxSFTNXPe4NR1rw8NWXGqwIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMPnxJaW;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31643606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:48:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31643606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMPnxJaW
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38af265f23cso13786274eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:48:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552124; x=1799156924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7s/q81G1DC3w+X/UvcgJOlrAWl6TqmyRXG5jK7PHvz0=;
        b=VMPnxJaW7csaRVA6e1x3Q4kauSXc6bG1H2FP/ukk4iA5OSUbzY2byKHVKeQmw496FW
         lZfsLnvmDUNo/G4Ul+cQEGLXZkRDRKbiNwUCLFnK0a0aLiXv/+j2IMr0pVqDcOpXUqrU
         hBZoZ60VPtFZna4xt+biC1++K4FtrjDLqLDZMFUD/huDgmcaAwAK66ecJRejgFeWG58U
         8GClyUB6qz2WwlVTVnmPWuNFSLO0MUnEpyqlKE4/BJsJDQyS50LbKblpsv3nzEUWSGql
         wYTG8rfeK2kAJig+k3ShgFHTG9fsUu1mATxNfVtCGuw0FBtNo53qRUbhsOsKUa8eWiID
         S8rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552124; x=1799156924;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7s/q81G1DC3w+X/UvcgJOlrAWl6TqmyRXG5jK7PHvz0=;
        b=gupPKMN6bM+ksyBxLU23DZdPlxTvU3pMDggt2q0mKXaHEjj1ZqpwnMoBYLjOC+SgTf
         rTtmEydNbf8KOWbpZMvatwmPcKR434kHeFi+FNsa/rjCZx+r7mjoU38dhmTA5Ip+ONY4
         qf4hrxJLFtCqcu/kGKvSd+ttVgEu5dJXv84cyESLKb5chXmkipYO6/djADDVQL+JdJ3e
         eMSmlzf0+3nqgk08mXftMO9OuY372UHXIITVv5l5ZTYwTXOasRW2gYbTDMB3l5gBtmfD
         X1DRCb/ZqwcBGG/NzKXq0BPR7rKRilIPpu7KDWofLw9GonakH6Xm0OnrcCBC+LyKgteS
         KFVg==
X-Forwarded-Encrypted: i=1; AL+hErFcqM7i9MZc8z0135aZlB7slpnpXZdmeuS7glJM7DbdF6H4uUaoVxHL3sTFMCwThOArfkJymbRJex6Ee80=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0oscv/jzF2PTTUA15un5RBWHorV3LN/KX6PPJZKnRi2SzlDwg
	GHKm6gfJ4DrAgmoZC3ntv99wNEXUPf2FI+n4fIXMMLqOYZw1kslfvbAe
X-Gm-Gg: AZFdTZeDpC8IQnuAa99oJUC82yXK0S7OZUvZPNa4f1M25bR4C2awJfhgtO48FzG6kuG
	qMuJh9q0YjjENRVcq8Owe4Ys769XQh4d4rbPLdW0z3C6vA8e2/pn7k90FmphrYcsYbr35LOBXMh
	QDSzRMSMIfZW/eu+qbaDCjK85LXs3GDOfHEYEQqbIqjg9PALJ1zr22UYLlQv8AcBZUz2JGn1QKO
	DVe59KE2AO0Ej5WO/SAMahtRfInFvvlrNPo0IU22yVCW6RmVvvaQJO3vYZXTwQro53z2M87/m3b
	gc0LNbEwWB7GsU3ZZrDhrNEqnEdRBhPfuYAHv4hXiBDDwMBls5imynj7AD3edjxLcieEB/t5AAP
	i2PU0/DhFhyns+1B+GWy6GbwbQ9SC6KOXlQgQuBxagQPi73tFZV5mEzurTr/IXPIX1iD+spLdLp
	trBQJRB8sxEavgvUVUKySnBuBWMXbhUYnxymDIeUyJcNnShWXbZYWlikepnwWJvIDURTh39uspW
	Cubmsq1WxqPfZnzPiVpakx+v0rnc3n47nhi6kS119gZs09OD83vt7oK06vs3h/VXAKKQfc9S082
	nJFkJ7lY+P3iE9jy+jDfzMoKhGoTOWAI0zZcoFisxL168fHj3qboTtHIwGfVFJo0/OEocMu37Vb
	ek4Xl8kmZgGqB5BHOndVsqOaedzmxvIjksXYI3UQs
X-Received: by 2002:a05:7300:d709:b0:389:cc82:330b with SMTP id 5a478bee46e88-38b2782e54emr30513797eec.24.1798552124036;
        Tue, 29 Dec 2026 05:48:44 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm58515679eec.11.2026.12.29.05.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:48:43 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: check the source mapping of a reflink again under the ILOCK
Date: Tue, 29 Dec 2026 22:48:40 +0900
Message-ID: <20261229134840.562-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xfs_reflink_remap_blocks() reads an extent of the source file, drops the
ILOCK, and adds the extent to the destination file in a transaction after
that.  It relies on the source extents not changing in between, because
the caller holds the IOLOCK and the MMAPLOCK, and has flushed the dirty
pages.

But writeback doesn't take these locks, and a page can still get dirty,
if it was pinned with FOLL_WRITE before the flush, and is released with
unpin_user_pages_dirty_lock().  If the source file has blocks for this
range in the COW fork, writeback then replaces the old blocks, and frees
them.  The reflink increases the refcount of free space, and maps it into
the destination file.  Another file can get the same blocks.  With
rmapbt=1, XFS notices this in some cases, and shuts down:

  XFS (vdc): Internal error LEFT.rm_startblock + LEFT.rm_blockcount > bno (-117) at line 1299 of file fs/xfs/libxfs/xfs_rmap.c.  Caller xfs_rmap_convert+0x7e2/0x11a0
  XFS (vdc): Corruption of in-memory data (0x8) detected at xfs_defer_finish_noroll+0x309/0x470 (fs/xfs/libxfs/xfs_defer.c:735).  Shutting down filesystem.

This is one more case of the pattern that is described in the link below.

Lock the source and the destination in the transaction, and read the
source mapping again.  xfs_reflink_end_cow() needs the ILOCK to replace
blocks.  If the mapping has changed, start again with the current one.  A
dedupe returns -EBADE instead, because it has compared the old extent.
Join both inodes to the transaction, because it's rolled with the locks
held.

An AI assistant was used to find the bug and to write the fix.

Link: https://lore.kernel.org/linux-xfs/20260819001442.1451892-1-dgc@kernel.org/
Fixes: 862bb360ef56 ("xfs: reflink extents from one file to another")
Cc: stable@vger.kernel.org # 4.9+
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
v2:
- Return -EBADE for a dedupe if the source mapping has changed, instead of
  looking it up again.  The new extent hasn't been compared. (Sashiko)

v1: https://lore.kernel.org/linux-xfs/20261225074416.2028101-1-holyting07@gmail.com/

Tested on mainline in VMs with a reproducer that I've sent to the
maintainer privately.  With the patch, 400 attempts didn't hit the race,
and 200 more with lockdep didn't either.  For the dedupe, I added a delay
after the lookup of the source mapping: the data of the destination changed
in 29 of 60 attempts with v1, in none with v2 or without the patch.

Writeback of pinned pages can also change a source extent in place after
the comparison of a dedupe.  This patch doesn't change that.

The source has to be joined, too.  With only XFS_ILOCK_SHARED on it, the
roll can deadlock: if a writer waits for the ILOCK, xfs_iflush_cluster()
can't get it, so the source can pin the tail of the log while the roll
waits for log space.  The costs are that cloning the same file many times in
parallel gets slower, and that the i_version of the source goes up by three
for each extent.  I don't know a way to avoid that.

 fs/xfs/xfs_file.c    |   2 +-
 fs/xfs/xfs_reflink.c | 139 +++++++++++++++++++++++++++++++++++++++----
 fs/xfs/xfs_reflink.h |   3 +-
 3 files changed, 131 insertions(+), 13 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de845..51e9d54141 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1802,7 +1802,7 @@ xfs_file_remap_range(
 	trace_xfs_reflink_remap_range(src, pos_in, len, dest, pos_out);
 
 	ret = xfs_reflink_remap_blocks(src, pos_in, dest, pos_out, len,
-			&remapped);
+			&remapped, remap_flags);
 	if (ret)
 		goto out_unlock;
 
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fe..791db3f5a0 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -33,6 +33,7 @@
 #include "xfs_rtrefcount_btree.h"
 #include "xfs_rtalloc.h"
 #include "xfs_rtgroup.h"
+#include "xfs_rtbitmap.h"
 #include "xfs_metafile.h"
 #include "xfs_errortag.h"
 #include "xfs_error.h"
@@ -995,7 +996,8 @@ xfs_reflink_end_cow(
 	 * remapping and truncate.  Reflink remapping prevents races with
 	 * writeback by taking the iolock and mmaplock before flushing
 	 * the folios and remapping, which means there won't be any further
-	 * writeback or page cache dirtying until the reflink completes.
+	 * page cache dirtying until the reflink completes, except through GUP
+	 * pins.  So it checks the source mapping again under the ILOCK.
 	 *
 	 * We should never have two threads issuing writeback for the same file
 	 * region.  There are also have post-eof checks in the writeback
@@ -1346,12 +1348,99 @@ xfs_reflink_ag_has_free_space(
 	return error;
 }
 
+/*
+ * Is this still the mapping of the source file?  The caller must hold its
+ * ILOCK.
+ */
+static int
+xfs_reflink_check_src(
+	struct xfs_inode		*src,
+	xfs_fileoff_t			srcoff,
+	const struct xfs_bmbt_irec	*dmap)
+{
+	struct xfs_bmbt_irec		imap;
+	int				nimaps = 1;
+	int				error;
+
+	error = xfs_bmapi_read(src, srcoff, dmap->br_blockcount, &imap, &nimaps,
+			0);
+	if (error)
+		return error;
+	if (imap.br_startblock != dmap->br_startblock ||
+	    imap.br_blockcount != dmap->br_blockcount ||
+	    imap.br_state != dmap->br_state)
+		return -EAGAIN;
+	return 0;
+}
+
+/*
+ * Like xfs_trans_alloc_inode() for the destination of a reflink, but also lock
+ * the source.  Both are joined to the transaction, because it will be rolled.
+ */
+static int
+xfs_reflink_remap_trans_alloc(
+	struct xfs_inode	*src,
+	struct xfs_inode	*ip,
+	unsigned int		dblocks,
+	unsigned int		rblocks,
+	struct xfs_trans	**tpp)
+{
+	struct xfs_mount	*mp = ip->i_mount;
+	struct xfs_trans	*tp;
+	bool			retried = false;
+	int			error;
+
+	if (src == ip)
+		return xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
+				rblocks, false, tpp);
+
+retry:
+	error = xfs_trans_alloc(mp, &M_RES(mp)->tr_write, dblocks,
+			xfs_extlen_to_rtxlen(mp, rblocks), 0, &tp);
+	if (error)
+		return error;
+
+	xfs_lock_two_inodes(src, XFS_ILOCK_EXCL, ip, XFS_ILOCK_EXCL);
+	xfs_trans_ijoin(tp, src, 0);
+	xfs_trans_ijoin(tp, ip, 0);
+
+	error = xfs_qm_dqattach_locked(ip, false);
+	if (error) {
+		/* Caller should have allocated the dquots! */
+		ASSERT(error != -ENOENT);
+		goto out_cancel;
+	}
+
+	error = xfs_trans_reserve_quota_nblks(tp, ip, dblocks, rblocks, false);
+	if ((error == -EDQUOT || error == -ENOSPC) && !retried) {
+		xfs_trans_cancel(tp);
+		xfs_iunlock(ip, XFS_ILOCK_EXCL);
+		xfs_iunlock(src, XFS_ILOCK_EXCL);
+		xfs_blockgc_free_quota(ip, 0);
+		retried = true;
+		goto retry;
+	}
+	if (error)
+		goto out_cancel;
+
+	*tpp = tp;
+	return 0;
+
+out_cancel:
+	xfs_trans_cancel(tp);
+	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	xfs_iunlock(src, XFS_ILOCK_EXCL);
+	return error;
+}
+
 /*
  * Remap the given extent into the file.  The dmap blockcount will be set to
  * the number of blocks that were actually remapped.
  */
 STATIC int
 xfs_reflink_remap_extent(
+	struct xfs_inode	*src,
+	xfs_fileoff_t		srcoff,
 	struct xfs_inode	*ip,
 	struct xfs_bmbt_irec	*dmap,
 	xfs_off_t		new_isize)
@@ -1399,12 +1488,10 @@ xfs_reflink_remap_extent(
 		dblocks = resblks + dmap->br_blockcount;
 		rblocks = 0;
 	}
-	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write,
-			dblocks, rblocks, false, &tp);
+	error = xfs_reflink_remap_trans_alloc(src, ip, dblocks, rblocks, &tp);
 	if (error == -EDQUOT || error == -ENOSPC) {
 		quota_reserved = false;
-		error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write,
-				resblks, 0, false, &tp);
+		error = xfs_reflink_remap_trans_alloc(src, ip, resblks, 0, &tp);
 	}
 	if (error)
 		goto out;
@@ -1431,6 +1518,17 @@ xfs_reflink_remap_extent(
 
 	trace_xfs_reflink_remap_extent_dest(ip, &smap);
 
+	/*
+	 * The source mapping can have changed since the caller has read it.
+	 * The IOLOCK and MMAPLOCK don't keep out writeback of folios that were
+	 * dirtied through a GUP pin, and if that is a copy-on-write, the old
+	 * blocks are free now.  Check it again.  The ILOCK is held until the new
+	 * reference is committed.
+	 */
+	error = xfs_reflink_check_src(src, srcoff, dmap);
+	if (error)
+		goto out_cancel;
+
 	/*
 	 * Two extents mapped to the same physical block must not have
 	 * different states; that's filesystem corruption.  Move on to the next
@@ -1474,8 +1572,8 @@ xfs_reflink_remap_extent(
 	 * before we started.  That should have removed all the delalloc
 	 * reservations, but we code defensively.
 	 *
-	 * xfs_trans_alloc_inode above already tried to grab an even larger
-	 * quota reservation, and kicked off a blockgc scan if it couldn't.
+	 * xfs_reflink_remap_trans_alloc above already tried to grab an even
+	 * larger quota reservation, and kicked off a blockgc scan if it couldn't.
 	 * If we can't get a potentially smaller quota reservation now, we're
 	 * done.
 	 */
@@ -1557,8 +1655,10 @@ xfs_reflink_remap_extent(
 	xfs_trans_cancel(tp);
 out_unlock:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	if (src != ip)
+		xfs_iunlock(src, XFS_ILOCK_EXCL);
 out:
-	if (error)
+	if (error && error != -EAGAIN)
 		trace_xfs_reflink_remap_extent_error(ip, error, _RET_IP_);
 	return error;
 }
@@ -1571,7 +1671,8 @@ xfs_reflink_remap_blocks(
 	struct xfs_inode	*dest,
 	loff_t			pos_out,
 	loff_t			remap_len,
-	loff_t			*remapped)
+	loff_t			*remapped,
+	unsigned int		remap_flags)
 {
 	struct xfs_bmbt_irec	imap;
 	struct xfs_mount	*mp = src->i_mount;
@@ -1617,8 +1718,9 @@ xfs_reflink_remap_blocks(
 
 		/* Remap into the destination file at the given offset. */
 		imap.br_startoff = destoff;
-		error = xfs_reflink_remap_extent(dest, &imap, new_isize);
-		if (error)
+		error = xfs_reflink_remap_extent(src, srcoff, dest, &imap,
+				new_isize);
+		if (error && error != -EAGAIN)
 			break;
 
 		if (fatal_signal_pending(current)) {
@@ -1626,6 +1728,21 @@ xfs_reflink_remap_blocks(
 			break;
 		}
 
+		/*
+		 * The source mapping has changed, look at it again.  But a
+		 * dedupe has compared the old data, so it must not share the
+		 * new extent.
+		 */
+		if (error == -EAGAIN) {
+			if (remap_flags & REMAP_FILE_DEDUP) {
+				error = -EBADE;
+				break;
+			}
+			error = 0;
+			cond_resched();
+			continue;
+		}
+
 		/* Advance drange/srange */
 		srcoff += imap.br_blockcount;
 		destoff += imap.br_blockcount;
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 1310cc9fe8..5aea59f7f0 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -58,7 +58,8 @@ extern int xfs_reflink_remap_prep(struct file *file_in, loff_t pos_in,
 		unsigned int remap_flags);
 extern int xfs_reflink_remap_blocks(struct xfs_inode *src, loff_t pos_in,
 		struct xfs_inode *dest, loff_t pos_out, loff_t remap_len,
-		loff_t *remapped);
+		loff_t *remapped,
+		unsigned int remap_flags);
 extern int xfs_reflink_update_dest(struct xfs_inode *dest, xfs_off_t newlen,
 		xfs_extlen_t cowextsize, unsigned int remap_flags);
 

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.43.0

