Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548985;
	b=u9kRYc1JKhAPNKhE0neJSRXYGgqRGRqKV8sjQIuBtNnz9W/hRtPL/QQJQ9+gM+Q3jcQD
	 ofx9ImV4Vl/GfvVdJcCFkXxrA6dDEcp/EQNoD4fpu90YwiSRGDs+KNX3ybZRUUedqnlhA
	 dYf9gDeFhCxlC7B7G8iveuoL996xJGVbOr+yD5egZIn+juKHLHt3pgSGZqSmkroGl4hgK
	 OPB5P3GCBRLvXUaC60vTQGeR5CiWzPq03O9zqvEhXjv9vgZ88ztBZxX4wDx9ZA+emV7J7
	 G9PH7pQRgO4HoIgLW/IuPuVyaC9sA7w6MRLBFy582Vb8Kt9hxWWNHY/CJG0lXBtcdyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RLV8enYIIZZJo+yiYBCcv3DyjmvpPAG/rRxraR9QTnE=;
	b=CQ9s8kaOF/iv2UB1OpMEg7+n4xOJwHdXdQfuD5GKYqfjnvnB07ObmjE+qmB1Hdppy3bj
	 bdt7P6N3eKoWgSlteHosDxwj6JVeVQ63QQzfNT411sVBVA0KTANXf6HJIDOHA/o46wy0X
	 g7pTgb6ZxbhQtn+9gGvrLTAr9LCeQNcpoHnYdVjMh18LZr5Cw2hOLYoyYq0PobJDS/gq6
	 vbCRPaEwcY5XitXzHm1eFbDSdpdE3xiIczKHbh/PzkUo2Wti0SC70Xa9fzH7zNGbl8eKQ
	 deTlLfitsUk9J1XXNrkhQRhfsWnTVbOKinMM4cuiqWlU9bzL9FxocuS4HSQ5cjm09iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=X+SnPkY3;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75F8606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 09:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=X+SnPkY3
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so1545119eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796548984; x=1797153784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLV8enYIIZZJo+yiYBCcv3DyjmvpPAG/rRxraR9QTnE=;
        b=X+SnPkY3q1/kA0JYmeBPQ0O5Q4YXfxC2WYEt6X9N6tuUC92e7g4yAi1OP8JNxOfyi0
         Ndaj8Robnn8R5EtCU8ZCYhgTRGsE97oaDWKdOkVsa+mafhqDY2BPNL4w9ipaWniF/Ef1
         pzTwVzt1ogwnIy2gozcnDEd9x5Uy4qrzvBE+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548984; x=1797153784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLV8enYIIZZJo+yiYBCcv3DyjmvpPAG/rRxraR9QTnE=;
        b=nb0iS78IAO767NTQvkh/oxiJTAArC1ZmbYR0cr6zrkLOAITRtdw4C+GH4P0evdOEig
         TnTzGU4/r2rB9pdF2UHSTxxdBefiKVK6HnCWtYqfx+LdejDpYZtTa5/e2TE121stNWb7
         XNqh5Eb2U0Fs7StW/8wJWcOx3V2uc4N4i/7IG/kwyeosWubfSWdMpp8IckjiAQ6HqpE/
         aA9WY1TiV9BzlgahDKT63kPeQNgnQtQ8vFKtSnf8ORhmqaDl0C0vQ5v2yLQqwXNDuy+b
         yDD/9/2VZYdVZ8aTvbdIYS+H1HoYyM2uWB/AEVktrppHoI91VtZ6V2Dv9kHZxvWjTvIP
         pIyg==
X-Forwarded-Encrypted: i=1; AL+hErHqK2+kpv1jJAwaU8co9jZHOFwrcXk3uuzi+2z7Pt5XSAGGkCDveaALSfD1I9wbCzI6SeBBRoruj0i0mKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAbT9MX/494HvM3CHKChjtFJea0bqiACj87QHE6dwhc46Z23kO
	+XFJIkIdc6Xx+S4jRzB1Kqc2l1TJgnnMi5WWSNQojLorgDHadFO9FLtXTd8v/bYkXZU=
X-Gm-Gg: AZFdTZctuAD9S6/LedU1hVgrYqozDVwgk/kFqeMrnz46x9/MmJn7MHjTrEhigur9F6p
	wlvrV2w1uVUadHeNTPGMNWwr5IDFFrL9RNTf7IJ3+ZvNg7Qf703y31549FT9x5iqPxOupAdtPsp
	WpHC3lZjetvBucEZX2p1nM8ajeGnffgluNvxaALmyFkvYIZJnGKOFjYDWBia215o6sL67FIAeRh
	+DzscLwbo0ttW+va2hx4/d74ulmRj+pudQxCK2h5369rLskPzZQLnMg5yshS0r5+KwKFdNpJFlZ
	K6lNRsOG3Hd+uK2fIcUxrJfRjoTZezzqzull5BHKcU9+llMeBL7Dd/n0fM717t0jUhSvV16Xu+a
	2kVU0x5N7A3dvHmM/1Yov8oiLYod4bg2fJ7HEWf/+xW3mMwvGDuxRW+yyF6gnXrxu8XQlSog0jt
	wUO64oSeMJgfyznFa8VsQ1uQu+PQakPV+KCZBt2mDZ+ly+YwUGZ0RpfBRt1kHjDC2PnlBqZXTgo
	URcepxbMOBIA33/GThyew5VgHG1VUpaGsADEgWmHnOn6AlkrtS1im3CNEx/PL8sLe5Q67YqvMJA
	2xBD7MOBxOHm3spQHIGvQgB1wOveBeSe8v3+aSXgp4+VIsn4N1j3oux8Xq+tUw7suDsMzs6nfOX
	2SHhM7k249+S1VefnxWap2ubSJftMtuDoMI6iaQcuPgYY7b7ry4bQ0JIdE9ssHRLsIL/vLZH995
	kxlevNZ6rwXg==
X-Received: by 2002:a05:7300:dd04:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-38752199c01mr6833772eec.37.1796548983884;
        Sun, 06 Dec 2026 01:23:03 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm31792059eec.2.2026.12.06.01.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:23:03 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: bound logged inode fork roots and the fork offset in log recovery
Date: Sun,  6 Dec 2026 14:52:58 +0530
Message-Id: <20261206092258.1077498-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-fork-root.20261206@iiitd.ac.in>
References: <xfs-log-fork-root.20261206@iiitd.ac.in>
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

xlog_recover_inode_commit_pass2() replays a logged fork root
(XFS_ILOG_DBROOT, XFS_ILOG_ABROOT) with xfs_bmbt_to_bmdr(), or for a
metadata btree file with xfs_rtrmapbt_to_disk() or
xfs_rtrefcountbt_to_disk().  These copy as many keys and pointers, or
records, as the logged root's bb_numrecs says, from the log region into
the inode fork:

	dmxr = be16_to_cpu(dblock->bb_numrecs);
	memcpy(tkp, fkp, sizeof(*fkp) * dmxr);
	memcpy(tpp, fpp, sizeof(*fpp) * dmxr);

Nothing compares that count with the length of the region or with the
size of the fork.  A crafted image whose dirty log holds a data fork
root of 88 bytes (one record) that claims 200 records reads past the
region at mount time:

  BUG: KASAN: slab-out-of-bounds in xfs_bmbt_to_bmdr (fs/xfs/libxfs/xfs_bmap_btree.c:176)
  Read of size 1600 at addr ffff88804ad9a6c8 by task x/9442
   xfs_bmbt_to_bmdr (fs/xfs/libxfs/xfs_bmap_btree.c:176)
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:284 fs/xfs/xfs_inode_item_recover.c:536)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
   xfs_mountfs (fs/xfs/xfs_mount.c:1051)

and the copies write as many bytes past the fork, over the inodes that
follow it in the inode buffer and, for the last inode of a buffer, past
the buffer.

Commit 9232301894a0 ("xfs: bound inode fork length against the fork size
during log recovery") bounded the DDATA/DEXT/ADATA/AEXT copies and left
these two, as "the XFS_ILOG_DBROOT sibling already passes
XFS_DFORK_DSIZE as a bound".  The fork size only tells the helper where
the pointers go; the length copied is the root's count.

The fork sizes come from the logged di_forkoff, which is checked against
sb_inodesize; but di_forkoff counts 8-byte units, so with 512-byte
inodes every value passes.  With di_forkoff 255 the data fork is taken
to be 2040 bytes, and the pointer of a one-record root that fits both
the region and the real fork is written 1020 bytes into it, past the
inode:

  BUG: KASAN: vmalloc-out-of-bounds in xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:284 fs/xfs/xfs_inode_item_recover.c:536)
  Write of size 8 at addr ffffc900031142ac by task poc/9483

The attr fork then starts 2040 bytes in, with a negative size that the
ADATA/AEXT check added by that commit compares as unsigned, so an ADATA
region is copied there as well (xfs_inode_item_recover.c:568).

Check di_forkoff against the space in the inode, as
xfs_dinode_verify_forkoff() does for the recovered inode, and check a
logged root's record count against both the region and the fork before
anything is copied, failing recovery with -EFSCORRUPTED and a corruption
report.

The copy has trusted the logged count since before git, and the
di_forkoff check has compared 8-byte units with bytes as long.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-fork-root.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6), with KASAN, the same config and images
before and after.  The file is the same in xfs/for-next (ab1a77ab136c),
where this applies as is.  A 4 KiB-block V5 filesystem with 512-byte
inodes, a file whose fork root is logged, the log edited, then mount:

  before   data fork root claiming 200 (or 20) records: KASAN read in
           xfs_bmbt_to_bmdr() in 6 of 6 boots; attr fork root: 2 of 2;
           di_forkoff 255: KASAN write past the inode buffer from the
           root's pointer (2 of 2) and from the ADATA copy (2 of 2)
  after    no report in 5 boots (kasan_multi_shot) running all of
           these: recovery fails with EUCLEAN and "Bad log dinode fork
           root" or "Bad log dinode fork offset"
  control  the log as written: both kernels recover and mount

Not tested: the rtrmap and rtrefcount roots (no metadir mkfs.xfs here).
Stable trees without xlog_recover_inode_dbroot() (before v6.14) need
the bmbt and di_forkoff parts adapted.

 fs/xfs/xfs_inode_item_recover.c | 82 +++++++++++++++++++++++++++++++--
 1 file changed, 79 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_inode_item_recover.c b/fs/xfs/xfs_inode_item_recover.c
index 8da95131ab55..6d5df24592dc 100644
--- a/fs/xfs/xfs_inode_item_recover.c
+++ b/fs/xfs/xfs_inode_item_recover.c
@@ -269,6 +269,64 @@ xlog_dinode_verify_extent_counts(
 	return 0;
 }
 
+/*
+ * A fork root logged with XFS_ILOG_[DA]BROOT is an incore btree root.  The
+ * helpers that convert it to the ondisk format copy as many records, or keys
+ * and pointers, as its bb_numrecs says from the log region into the inode
+ * fork, so make sure that the region holds that many and that the fork has
+ * room for them.
+ */
+static int
+xlog_recover_verify_broot(
+	struct xfs_mount		*mp,
+	struct xfs_inode_log_format	*in_f,
+	struct xfs_dinode		*dip,
+	int				whichfork,
+	struct kvec			*region)
+{
+	struct xfs_btree_block		*rblock = region->iov_base;
+	size_t				fsize = XFS_DFORK_SIZE(dip, mp, whichfork);
+	unsigned int			level, numrecs = 0;
+	size_t				incore, ondisk;
+
+	if (region->iov_len < xfs_bmbt_block_len(mp))
+		goto bad;
+	level = be16_to_cpu(rblock->bb_level);
+	numrecs = be16_to_cpu(rblock->bb_numrecs);
+
+	if (whichfork == XFS_DATA_FORK &&
+	    dip->di_format == XFS_DINODE_FMT_META_BTREE) {
+		switch (be16_to_cpu(dip->di_metatype)) {
+		case XFS_METAFILE_RTRMAP:
+			incore = xfs_rtrmap_broot_space_calc(level, numrecs);
+			ondisk = xfs_rtrmap_droot_space_calc(level, numrecs);
+			break;
+		case XFS_METAFILE_RTREFCOUNT:
+			incore = xfs_rtrefcount_broot_space_calc(level, numrecs);
+			ondisk = xfs_rtrefcount_droot_space_calc(level, numrecs);
+			break;
+		default:
+			/* xlog_recover_inode_dbroot() rejects it */
+			return 0;
+		}
+	} else {
+		incore = xfs_bmap_broot_space_calc(mp, numrecs);
+		ondisk = xfs_bmdr_space_calc(numrecs);
+	}
+	if (incore <= region->iov_len && ondisk <= fsize)
+		return 0;
+bad:
+	XFS_CORRUPTION_ERROR("Bad log dinode fork root", XFS_ERRLEVEL_LOW, mp,
+			     region->iov_base,
+			     min_t(size_t, region->iov_len,
+				   xfs_bmbt_block_len(mp)));
+	xfs_alert(mp,
+		  "Bad inode 0x%llx, %s fork root of %zu bytes with %u records, fork size %zu",
+		  in_f->ilf_ino, whichfork == XFS_DATA_FORK ? "data" : "attr",
+		  region->iov_len, numrecs, fsize);
+	return -EFSCORRUPTED;
+}
+
 static inline int
 xlog_recover_inode_dbroot(
 	struct xfs_mount	*mp,
@@ -462,7 +520,12 @@ xlog_recover_inode_commit_pass2(
 	if (error)
 		goto out_release;
 
-	if (unlikely(ldip->di_forkoff > mp->m_sb.sb_inodesize)) {
+	/*
+	 * di_forkoff is in units of 8 bytes and sizes and places both forks
+	 * below, so it has to leave room for both inside the inode, as
+	 * xfs_dinode_verify_forkoff() requires of the recovered inode.
+	 */
+	if (unlikely(ldip->di_forkoff >= XFS_B_TO_FORKOFFT(XFS_LITINO(mp)))) {
 		XFS_CORRUPTION_ERROR("Bad log dinode fork offset",
 				XFS_ERRLEVEL_LOW, mp, ldip, sizeof(*ldip));
 		xfs_alert(mp,
@@ -511,8 +574,8 @@ xlog_recover_inode_commit_pass2(
 	 * The recovered inode is verified only after the fork data has been
 	 * copied into it, so bound each logged fork region against the size of
 	 * its fork now, before the memcpy below can overrun the on-disk inode.
-	 * The DBROOT/ABROOT cases already bound their copies against the fork
-	 * size.
+	 * A logged btree root is copied as many records as it says it has, so
+	 * that count is checked against both the region and the fork.
 	 */
 	if ((fields & (XFS_ILOG_DDATA | XFS_ILOG_DEXT)) &&
 	    item->ri_buf[2].iov_len > XFS_DFORK_DSIZE(dip, mp)) {
@@ -525,6 +588,19 @@ xlog_recover_inode_commit_pass2(
 		error = -EFSCORRUPTED;
 		goto out_release;
 	}
+	if ((fields & XFS_ILOG_DFORK) == XFS_ILOG_DBROOT) {
+		error = xlog_recover_verify_broot(mp, in_f, dip, XFS_DATA_FORK,
+						  &item->ri_buf[2]);
+		if (error)
+			goto out_release;
+	}
+	if ((fields & XFS_ILOG_AFORK) == XFS_ILOG_ABROOT) {
+		attr_index = (fields & XFS_ILOG_DFORK) ? 3 : 2;
+		error = xlog_recover_verify_broot(mp, in_f, dip, XFS_ATTR_FORK,
+						  &item->ri_buf[attr_index]);
+		if (error)
+			goto out_release;
+	}
 
 	switch (fields & XFS_ILOG_DFORK) {
 	case XFS_ILOG_DDATA:
-- 
2.34.1

