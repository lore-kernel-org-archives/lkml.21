Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543265;
	b=sEQ3Os9Y+We66olTsRx45OuPQLMqUMjtoRJ0dnXRfX3C1TnTa1SYtByLbPsAqdEWyLW7
	 Xb8VWWFBQQy86YMvMPxqHrXTZGQwUd89OdE0OTnH92gF7vjbUOoxn35AtUunUFwPppPah
	 vAMr+fL1PqapFMZwFR6OR2bRtA2hKZMs7LAl9uSCCq6vmIgGaS8qXeQ28Frn+v/7c1Xya
	 IYux9Tw8VTrunzQyURxELgGG2dZQGU4dmMlLMuvOXB6OJFNuFoVxojF4//Z3Ljl0L5qsd
	 Qn+i91wNSIuSuKv/JbYCXGSmoUlJwHAaav6zVGBWpIQK7Zs2gsjEvPU/ndX18jDZF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
	b=sTeGGCmQ0lQAUKQkZKcQEuOOUgysgraQSooHBL828WoLmmuvXY5thGyKQM/s4RbJU4jm
	 U22wyiygL0FASnGsDa8krC6AJZwKNxlBuGZrLaQs/eTyRGbPAEoQ1E91wVDxDug/Ot1hT
	 btNufFaX5LkyWrg6EyJoc8jhjACDUylg9Ta09KwuwjP+TwqUo4luueMX429k+XLvqIZC4
	 mVIOiiPxlcd0NXCqiMIBKQK3mhErMD1OHCwp+HWZflHR9ISMuRIrbbn1N2mRoJAYVeKG/
	 NNJlz/3X9gVyiaXCwh0Wv7cq1nsxm8BtiqkmXX3JKOAtpUvnmeysJRi0+yfMD4+lpAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NGXYUs42;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3DD606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3DD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NGXYUs42
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so5918594c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796543264; x=1797148064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
        b=NGXYUs42lI0oyDt1DZCcrithPpKeV8zQXFIMmSH1RhAbNh+jtMzFOQp5oYO4yo4BCg
         luskJdR+JEgJK6ZTEAL30KyQCeActZaVfhsX6UT8eRdxNgHxLJVuDEwtSeQ5tWvyheiD
         Lb7Mlvdvvqodpf8MfkzswtYKJuRP8nS26gxbQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796543264; x=1797148064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
        b=yM1ERY7terSklVH0laexc4I5lapyWiyfYuI7TEd2ib0zp2AtJi+7cIPeNmcxpQanwi
         6D5jgJ2cgOdK4U5AzFt+CWuCqjoJtGljPFo0rgwQIaxR/aXj8jk8PLaQKWFu38NaFgGi
         URM0x2ie0Rs+x/MhA/2Q74qcak+ttoyPWJd6QzLfKspIRdUf5FCvvFcvmwwll0rNnCU8
         iHMJLijs2AdAEvusC0SvEYen842yA1v/cUCzGlvT5Lt635SRG46IyDITLfwY6G+kLqQd
         2PKY/MXkEw+nKNnynNSP7d9tBgj2icYy7X+erEqlvaoHCjiaDUkKU7PjXjt+yCibJbA5
         U1Zg==
X-Forwarded-Encrypted: i=1; AL+hErGfQYlYRC0ynoPQTvqnA2zsqmi2LqfcNh+c3JT3dR6iXav5xZtwKbh9aPKd0vEZ84xytXBxEmVcIFmThIg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CRKrEgNxh05nXmPzHIPg0a5eQBB9MSkmcSD3qEfn+Oz96UOx6
	ZktQ4ffptId6PkxnhTJAfmMftXngYC5Pp7xbpzOi/9Fri+avkDN3vLfEyxlarBFkdD8J5IkVGsQ
	pdcHgn9p0XQ==
X-Gm-Gg: AZFdTZdn6MkGz9A6brCzxLJquPy8vvia+WN0SW/PRC5lWW5KwNmR+sy+5KpD4otB1bs
	gynBrIO0m9G23jbl7fe3Ap6x4asT8H+9Lp8ruMHvmCQJ9ejeXvPPzKwJ9hEkJ2VsjfDZ46IadOa
	Y2ZTVv+bQR8RQuqi57rzfSVQ9f6+ICjMPN3tDN1f2o4DKwwKJGPHkkGh85/H+0n/Iu2YO2AsS6e
	ArBM12HG5JX6Qi3N8Y7S93iVBssmMBiKBaL0F+SyfTEj228L1CL/wDJW38UFYELoKpJRzGMq4uS
	ZEcmDTHs/pU/Mya/LMQsUmHv0FMOJTqe8FnHP2h9AXMMf/kUsuw3Q4hrTVCfNKGPV+CCKRzVv1r
	RmrZrDSilZe11yy3Ij+bK+/og+Gd4vBL8ePMYeQKKhdkRN5t9+lGQISOI1kXrdXcmIuv2c204tI
	FoIcfnkqwrFa/O/02Ei7ihYJrKxk8t6WaXbzzUNzPAF6CFtKqauXjppbQ3Sf/MWVvIYvlXMXF2V
	bicgmEkjsksNPHLCL9Os4wH0/rk6Fb9KT2jPkKlZOXgU+tyED/cg3626gMcFjHt0SjmPoMXo3Br
	XIj3igm2d5wkty6YRKUJ2BoCgEJUR+WkQ2wl9EBB9DFcq2p/0fMo4mEEO9Fnbcv2yedRQhUbneP
	gsFX6Y+MbJKBbZEqULcSHCNCNvTd58ecD9JadeIV2s6Owx8RtPGNtavF+zpwVrxm4
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr6715851c88.19.1796543264047;
        Sat, 05 Dec 2026 23:47:44 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm23375149c88.2.2026.12.05.23.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:47:43 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: bound the attr node entry count in the other dabtree walkers
Date: Sun,  6 Dec 2026 13:17:39 +0530
Message-Id: <20261206074739.958022-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-attr-node-count.20261206@iiitd.ac.in>
References: <xfs-attr-node-count.20261206@iiitd.ac.in>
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

xfs_da3_node_verify() bounds a da node's entry count only by the larger
of the directory and attr node_ents, since a buffer verifier cannot tell
which tree a node belongs to.  When directory blocks are larger than fs
blocks, an attr node, one fs block, can claim more entries than it holds
and still pass: with "mkfs.xfs -b size=1024 -n size=65536" an attr node
holds 120 entries and the verifier accepts up to 8184.

Commit 3df5e5aaa3bc ("xfs: bound da-node entry count against the correct
geometry") bounds the count by args->geo->node_ents in
xfs_da3_node_lookup_int(), but three other walkers index an attr node's
btree[] by that count without going through it:

 - xfs_attr_node_list_lookup() compares the list cursor's hash with
   btree[i].hashval for every i below the count, so a cursor hash above
   the node's hashes (XFS_IOC_ATTRLIST_BY_HANDLE takes the cursor from
   the caller) reads past the node:

     BUG: KASAN: slab-out-of-bounds in xfs_attr_node_list_lookup+0x2ef/0x760
     Read of size 4 at addr ffff888000a63c00 by task poc/9453
      xfs_attr_node_list_lookup (fs/xfs/xfs_attr_list.c:271)
      xfs_attr_node_list (fs/xfs/xfs_attr_list.c:399)
      xfs_attr_list_ilocked (fs/xfs/xfs_attr_list.c:579)
      xfs_attr_list (fs/xfs/xfs_attr_list.c:596)
      xfs_ioc_attr_list (fs/xfs/xfs_handle.c:456)
      xfs_attrlist_by_handle (fs/xfs/xfs_handle.c:486)

 - xfs_attr3_node_inactive() drops btree[0] with
   xfs_attr3_node_entry_remove(), whose memmove() moves count - 1
   entries down and whose memset() then clears btree[count - 1]:

     BUG: KASAN: slab-out-of-bounds in __xfs_da3_node_remove.isra.0+0x12d/0x270
     Read of size 960 at addr ffff88805432b048 by task kworker/0:1/11
     Workqueue: xfs-inodegc/loop0 xfs_inodegc_worker
      __xfs_da3_node_remove (fs/xfs/libxfs/xfs_da_btree.c:1537)
      xfs_attr3_node_entry_remove (fs/xfs/libxfs/xfs_da_btree.c:1585)
      xfs_attr3_node_inactive (fs/xfs/xfs_attr_inactive.c:229)
      xfs_attr3_root_inactive (fs/xfs/xfs_attr_inactive.c:285) (inlined)
      xfs_attr_inactive (fs/xfs/xfs_attr_inactive.c:371)
      xfs_inactive (fs/xfs/xfs_inode.c:1484)

   and, with kasan_multi_shot, a write of size 8 just past the buffer
   from the memset() (xfs_da_btree.c:1542).

 - xfs_da3_path_shift(), coming down into a node it has not walked
   before, reads btree[count - 1] and may leave blk->index there.  A
   removexattr(2) whose leaf join shifts the path into such a node reads
   past it, and the join's xfs_da3_node_remove() then does the same
   memmove() and memset() on it:

     BUG: KASAN: slab-out-of-bounds in xfs_da3_path_shift+0x801/0x8a0
     Read of size 4 at addr ffff888052db0400 by task poc/9461
      xfs_da3_path_shift (fs/xfs/libxfs/xfs_da_btree.c:2245)
      xfs_attr3_leaf_toosmall (fs/xfs/libxfs/xfs_attr_leaf.c:2275)
      xfs_da3_join (fs/xfs/libxfs/xfs_da_btree.c:1158)
      xfs_attr_node_remove_attr (fs/xfs/libxfs/xfs_attr.c:1552)

Bound the count by the attr geometry in xfs_attr_node_list_lookup() and
xfs_attr3_node_inactive(), and by args->geo in xfs_da3_path_shift(), as
xfs_da3_node_lookup_int() does.  The other readers of node entries
bound the count already (xchk_da_btree_block()), read only btree[0] of
a node whose count is not 0 (xchk_xattr_find_leftmost_leaf(),
xfs_da3_root_join()), use a sibling's count only to see whether it fits
(xfs_da3_node_toosmall()), or work on nodes that
xfs_da3_node_lookup_int() or xfs_da3_path_shift() put in the path.  A
directory node fits the verifier's bound already, since the directory
node_ents is the larger one.

The walkers have trusted the on-disk count since before git.  The
verifier had no bound on it at all until
commit f5ea110044fa ("xfs: add CRCs to dir2/da node blocks"),
which added the one above.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-attr-node-count.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6), with KASAN, the same config and image
before and after.  The three files are the same in xfs/for-next
(ab1a77ab136c), where this applies as is.  Filesystems made with
"mkfs.xfs -b size=1024 -n size=65536", the count of one attr node
raised to 121:

  before   listing with cursor hash 0xffffffff: KASAN in 4 of 4 runs;
           unlink: KASAN in 5 of 5; removexattr(2) as uid 65534 on a
           three-level attr tree: KASAN in 3 of 3
  after    no report in 5, 5 and 4 runs with kasan_multi_shot: listing
           fails with EUCLEAN, and the inactivation and the attr removal
           shut the filesystem down, as other attr fork corruption does
  control  the counts as built (6 and 99): both kernels list, unlink and
           remove as usual, no report

 fs/xfs/libxfs/xfs_da_btree.c |  9 +++++++++
 fs/xfs/xfs_attr_inactive.c   | 13 +++++++++++++
 fs/xfs/xfs_attr_list.c       |  7 +++++++
 3 files changed, 29 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_da_btree.c b/fs/xfs/libxfs/xfs_da_btree.c
index faf88488265c..b7da8130fafb 100644
--- a/fs/xfs/libxfs/xfs_da_btree.c
+++ b/fs/xfs/libxfs/xfs_da_btree.c
@@ -2241,6 +2241,15 @@ xfs_da3_path_shift(
 			blk->magic = XFS_DA_NODE_MAGIC;
 			xfs_da3_node_hdr_from_disk(dp->i_mount, &nodehdr,
 						   bp->b_addr);
+			/*
+			 * As in xfs_da3_node_lookup_int(), bound the count by
+			 * the geometry of the fork we are walking.
+			 */
+			if (nodehdr.count > args->geo->node_ents) {
+				xfs_buf_mark_corrupt(blk->bp);
+				xfs_da_mark_sick(args);
+				return -EFSCORRUPTED;
+			}
 			btree = nodehdr.btree;
 			blk->hashval = be32_to_cpu(btree[nodehdr.count - 1].hashval);
 			if (forward)
diff --git a/fs/xfs/xfs_attr_inactive.c b/fs/xfs/xfs_attr_inactive.c
index a5b69c0fbfd0..c060c4163f05 100644
--- a/fs/xfs/xfs_attr_inactive.c
+++ b/fs/xfs/xfs_attr_inactive.c
@@ -153,6 +153,19 @@ xfs_attr3_node_inactive(
 	}
 
 	xfs_da3_node_hdr_from_disk(mp, &ichdr, bp->b_addr);
+
+	/*
+	 * The node verifier only bounds the count by the larger of the
+	 * directory and attr geometries, and each entry removal below moves
+	 * count - 1 entries; make sure they all fit in this node.
+	 */
+	if (ichdr.count > mp->m_attr_geo->node_ents) {
+		xfs_buf_mark_corrupt(bp);
+		xfs_trans_brelse(*trans, bp);
+		xfs_dirattr_mark_sick(dp, XFS_ATTR_FORK);
+		return -EFSCORRUPTED;
+	}
+
 	parent_blkno = xfs_buf_daddr(bp);
 	if (!ichdr.count) {
 		xfs_trans_brelse(*trans, bp);
diff --git a/fs/xfs/xfs_attr_list.c b/fs/xfs/xfs_attr_list.c
index f751edb930b6..348a0c587ea1 100644
--- a/fs/xfs/xfs_attr_list.c
+++ b/fs/xfs/xfs_attr_list.c
@@ -258,6 +258,13 @@ xfs_attr_node_list_lookup(
 		if (nodehdr.level >= XFS_DA_NODE_MAXDEPTH)
 			goto out_corruptbuf;
 
+		/*
+		 * The node verifier only bounds the count by the larger of the
+		 * directory and attr geometries; don't walk off this node.
+		 */
+		if (nodehdr.count > mp->m_attr_geo->node_ents)
+			goto out_corruptbuf;
+
 		/* Check the level from the root node. */
 		if (cursor->blkno == 0)
 			expected_level = nodehdr.level - 1;
-- 
2.34.1

