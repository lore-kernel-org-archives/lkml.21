Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268528;
	b=R4gJHqC+UNtRlY8kd3OGIRAdm3v+Z0a2rnGI5pabU7FA9jAoSUWuAIk1mR/s0l0XcT6Q
	 8LJ0GRSHeTxmGqbaxKDFQ24CZt8y6eT87vvmEJBanG7SeuLfwUmfO8bDxhISdH2CvYpY+
	 vqgbkYeL90CH3I/uANdRvVVtsnW0PgCs//cFMw1uLMXoQ2LPfiW6wXsBW5hkWOzKljc0L
	 Gj3TTG+28VMXAkb7rxGw15cCJI0Kz8/R2CRiiPDjP2ItPa4bpwlqwPme/5Rvv8LKNxOeO
	 EZ16VBX3HY1m1T4S07opWG/Z+7GJXhtCIl44ztT4WexDFQwG00Q1mzNW6edzni6BZPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iaul1JxTn9vz6wJsRSih5JQ9hHu198ePiq3JEkh45Ak=;
	b=2WY2dAks67iDAWdpyiE09VBKpy5j1xdqcYDZn7to5kPmoMZ37CHrS045D/LT+pTx6B2i
	 cvzRj9FDZheTk3tkMGlh5DsDDWj2tz7a5A+yEOKh5fLja/nmex8kKTZxRW7z+wInkPtCd
	 GKlz3tUOLottvLQuBsR16DzLNVt0dXKD0KHNqOJOQ91WGkZmTWZSAYwS3cFdcg1Zp9yL0
	 Uoi3UVruRtyCGBJd+1uWBvYxCGkemfiS8JZ5LtNi9GAyX0l4ktSllwwFZeOY/UlYd5yr4
	 5uH2lbHmttA+ZaTDF0WldTAbm3wSJcYbEnezWsEOigjTUjusvRx1J7g0OmQ0THCM7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b="hUfgoXZ/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F80606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F80606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=hUfgoXZ/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso6793695e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268526; x=1797873326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iaul1JxTn9vz6wJsRSih5JQ9hHu198ePiq3JEkh45Ak=;
        b=hUfgoXZ/ivfBCvtJFM8AHBVPqDoedT2CKtaeGHViwilcdVH3nGM3p7JXWTdW8eSdQQ
         mS0hEhQBMGLhViZuK802deeW7coqx8ywWSYU/aH87l161vIbnFUNR4iAQsqC50Kjf5uY
         bo0evGJxRnaStB1g1nKPBuQMDorsnkSQAEw6o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268526; x=1797873326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Iaul1JxTn9vz6wJsRSih5JQ9hHu198ePiq3JEkh45Ak=;
        b=wVMuVl2neCmniC6JQokrfajEUCV/V2e6irQEZo4zHrFFQYhd+tYcc5AeW02SJe0tlt
         9C3pd1qIle4tm4O+59e0a3gY2yV2kgqwIyZQWjCQhRCPudBVKSpde41rPRvUB0cJ3Xfl
         hpBaAhUUGNxGQyLRFjWnwVUhU9wPBTX7uygvTyxywB2fUdYUBpWYR8ZNYXpRxmnVge7+
         Xe1mb7OkA/5mf1D6FcN4jtI2cjp/6J+SpGZnKiFeKPdqoXPMSQ+47BsT++sAMm/bHLxB
         /i0QXM45cSvHjmOGBXS3yRSO64rl2Bu2b+LctszCcOH1LMOei+3yGJdT3Txkic/hK01w
         gyXw==
X-Forwarded-Encrypted: i=1; AL+hErG7kmrEKo4FZkpX+bPPunxU2MFq+TRznSeyhlPz/M7Yuvyr94b3yL53AYgs6VxQDSOuVDdX5dbrxI6kVys=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0xvYUGXnyUIffFGOCVrbsIJvGjXEjdu44wo+/zGVlTf46eu3N
	P4RvaeEyKQTArqPKi8ICh21lADl76Tn9CDdGKNa+9EnT5XbNStjz0vmwZjnlwMvZ2EM=
X-Gm-Gg: AZFdTZdrOEM0OwFcVIZvQxGgUyp6n1/fxmG+q3RaBxA7swNvOz1xQzf/WhFudT/veoI
	F2cMwZeyxsLc5SPmwGVrK/hasPH2I5XT2bGrLnzlDvXddJ5Qxz1S5sjPlsAwJwy4vFcxgFbjcPY
	JCRvLeW0XoOs+TQj62VJFFn3pZQORf0JgAb+c2ANyvdw63g00MJBHr6LvURQ2OV63E1hE1dSovP
	3Mly9/yh4OL9q3nVbHC9Cbk7T8VFmBUYiXyZUHPk5uRS9JZixl/HyaOQ6VUg/D6w5tu3N28urn2
	pJ+/kCB0n/X4w/EbRPNjRJnV8fHZqyhyivocfLjf6xLUMkBLaLO+3dNmh/Cg3qf1SkHcVVOy69H
	V7jI7PxlQwu7b3nJE8jVeHtmMfJPPca+5ahz2fNjxkDZWLlXW4G460MwBreXdKv7XXP3GIeVvZt
	gaKpBUz+QWiSzux/LQCxG3Dbd3g2H8Jdx2zXgcvThBGYpyt/kQ7xiUgbuf0602JkG8//1DcwbZl
	t9+NftvYrksGvI3f0AnmVOaU6x53T2Sw4J0CrCX7MN3xAGfpLr4oeG+LQjiLFTSYz/Ib3iS4+M7
	OWBCC6IVoMqxzmgb+XVbKOgzdyrzG2B+gjibr+D3F3Jrlx2Jcy/NHsozyMq1L8YxzQWIWPMYre3
	NljKdPyF2bz3Xu7ulwuDnzaUzJ5O+91cfn9Vmw8LJ/Jmw5gf+IVvG5jkL7Gr6dNxdAhC0
X-Received: by 2002:a05:600c:3494:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd8168efb1mr81125945e9.2.1797268526094;
        Mon, 14 Dec 2026 09:15:26 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:25 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 2/3] 9p: fix data corruption with writeback caching during concurrent stat
Date: Mon, 14 Dec 2026 17:14:25 +0000
Message-ID: <20261214171426.1490134-3-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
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

From: David Howells <dhowells@redhat.com>

When using writeback caching (cache=mmap), v9fs_vfs_getattr/setattr have
two issues that can cause data corruption:

1. filemap_fdatawrite() initiates writeback but doesn't wait for
   completion.  The subsequent server stat sees stale file size.

2. v9fs_stat2inode()/v9fs_stat2inode_dotl() unconditionally overwrite
   i_size from the server response, even when dirty pages exist locally.
   This causes processes using lseek(SEEK_END) to see incorrect file sizes.

Fix by the following means:

 (1) Make cache_validity a bitmask and use atomic bitops on it.

 (2) Use a flag to keep track of when the mtime is 'uncertain'.  Set this
     upon completion of a write subrequest and clear it when we either
     fetch and update the mtime or do a setattr.

 (3) Alter getattr to make the following choices, in order of preference:

     (a) If in CACHE_META/LOOSE mode, don't care about keeping mtime/i_size
         uptodate.

     (b) If AT_STATX_FORCE_SYNC is supplied, then sync all outstanding
         writes and wait, then fetch the new stats.

     (c) If AT_STATX_DONT_SYNC is supplied, then the user specifically said
         they don't care and we do as LOOSE.

     (d) If the mtime is marked uncertain and STATX_MTIME is specifically
         requested, then do as FORCE_SYNC (stat(2) will do this).

     (e) If in CACHE_WRITEBACK mode, start the writeback, but disregard the
         mtime change on the server for now.  Note there's nothing to
         guarantee the ordering writeback will write to the server versus
         the stat retrieval, so mtime may or may not be seen to be updated.

     (f) Otherwise, writeback is not initiated.

 (4) Make setattr write and wait and clear the uncertain mtime flag.

 (5) Update ->netfs.remote_i_size after a successful Write RPC call that
     appears to move the EOF marker.  Writes are done synchronously, so we
     only have to worry about one at a time and netfslib uses a lock to
     serialise writebacks.

 (6) Fix the updating of i_size in stat2inode by:

     (a) Just set it for a new inode.

     (b) If the retrieved file length matches ->netfs.remote_i_size then
     	 skip updating i_size.  Assume nothing has changed on the server
     	 and the local i_size is correct.

     (c) If they don't match, then assume a third party interfered and
     	 invalidate the local cache and discard any local changes, then
     	 update i_size and remote_i_size.  The invalidation has no effect
     	 if we're doing unbuffered I/O.

Signed-off-by: David Howells <dhowells@redhat.com>
cc: Pierre Barre <pierre@barre.sh>
Link: https://lore.kernel.org/v9fs/1667424.1771432276@warthog.procyon.org.uk/
[mike@method-b.uk: rebased onto v7.4-rc6; dropped step 5, already
 upstream as c60ae98c5aa6; moved review remarks out of the changelog]
Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
[mike] Rebased onto v7.4-rc6 and applied on top of Pierre's v2.  Step (5)
is already upstream as commit c60ae98c5aa6 ("9p: Fix v9fs_issue_write()
to update i_size and remote_i_size") and is dropped here, keeping only
the MTIME_UNCERTAIN set_bit.  The stat2inode size blocks are re-applied
against v7.4's i_lock/netfs_{read,write}_remote_i_size() accessors.
Patch 1's V9FS_STAT2INODE_KEEP_ISIZE is still passed by the callers but
is no longer tested after this patch; the size handling is replaced by
the remote_i_size comparison in (6).  The three "missing a blank line
after declarations" checkpatch warnings are in David's code as posted.

 fs/9p/v9fs.h           |  5 ++-
 fs/9p/v9fs_vfs.h       |  3 +-
 fs/9p/vfs_addr.c       |  1 +
 fs/9p/vfs_dentry.c     |  4 +-
 fs/9p/vfs_inode.c      | 84 ++++++++++++++++++++++++------------
 fs/9p/vfs_inode_dotl.c | 96 ++++++++++++++++++++++++++++++------------
 6 files changed, 134 insertions(+), 59 deletions(-)

diff --git a/fs/9p/v9fs.h b/fs/9p/v9fs.h
index 7603d0960689..dccbbba183b2 100644
--- a/fs/9p/v9fs.h
+++ b/fs/9p/v9fs.h
@@ -153,12 +153,13 @@ struct v9fs_session_info {
 #define NDENTRY_TIMEOUT_NEVER (-1U)
 
 /* cache_validity flags */
-#define V9FS_INO_INVALID_ATTR 0x01
+#define V9FS_INO_INVALID_ATTR		0
+#define V9FS_INO_MTIME_UNCERTAIN	1
 
 struct v9fs_inode {
 	struct netfs_inode netfs; /* Netfslib context and vfs inode */
 	struct p9_qid qid;
-	unsigned int cache_validity;
+	unsigned long cache_validity;
 	struct mutex v_mutex;
 };
 
diff --git a/fs/9p/v9fs_vfs.h b/fs/9p/v9fs_vfs.h
index 5e7b60042498..8c68e1d05851 100644
--- a/fs/9p/v9fs_vfs.h
+++ b/fs/9p/v9fs_vfs.h
@@ -27,6 +27,7 @@
 
 /* flags for v9fs_stat2inode() & v9fs_stat2inode_dotl() */
 #define V9FS_STAT2INODE_KEEP_ISIZE 1
+#define V9FS_STAT2INODE_NEW_INODE 2
 
 /**
  * struct v9fs_dentry - v9fs specific dentry data
@@ -85,7 +86,7 @@ static inline void v9fs_invalidate_inode_attr(struct inode *inode)
 	struct v9fs_inode *v9inode;
 
 	v9inode = V9FS_I(inode);
-	v9inode->cache_validity |= V9FS_INO_INVALID_ATTR;
+	set_bit(V9FS_INO_INVALID_ATTR, &v9inode->cache_validity);
 }
 
 int v9fs_open_to_dotl_flags(int flags);
diff --git a/fs/9p/vfs_addr.c b/fs/9p/vfs_addr.c
index 90756b2c3fdd..dd7bf736da38 100644
--- a/fs/9p/vfs_addr.c
+++ b/fs/9p/vfs_addr.c
@@ -81,6 +81,7 @@ static void v9fs_issue_write(struct netfs_io_subrequest *subreq)
 
 		if (set)
 			netfs_write_sizes(inode, i_size, remote, zp);
+		set_bit(V9FS_INO_MTIME_UNCERTAIN, &V9FS_I(inode)->cache_validity);
 		spin_unlock(&inode->i_lock);
 
 		__set_bit(NETFS_SREQ_MADE_PROGRESS, &subreq->flags);
diff --git a/fs/9p/vfs_dentry.c b/fs/9p/vfs_dentry.c
index 5b05fa7bbc06..dd06d4763a07 100644
--- a/fs/9p/vfs_dentry.c
+++ b/fs/9p/vfs_dentry.c
@@ -150,7 +150,7 @@ static int __v9fs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
 		return !v9fs_ndentry_is_expired(dentry);
 
 	v9inode = V9FS_I(inode);
-	if (v9inode->cache_validity & V9FS_INO_INVALID_ATTR) {
+	if (test_bit(V9FS_INO_INVALID_ATTR, &v9inode->cache_validity)) {
 		int retval;
 		struct v9fs_session_info *v9ses;
 
@@ -175,7 +175,7 @@ static int __v9fs_lookup_revalidate(struct dentry *dentry, unsigned int flags)
 				 dentry, dentry);
 			return 0;
 		}
-		if (v9inode->cache_validity & V9FS_INO_INVALID_ATTR) {
+		if (test_bit(V9FS_INO_INVALID_ATTR, &v9inode->cache_validity)) {
 			p9_debug(P9_DEBUG_VFS, "dentry: %pd (%p) invalidated due to type change\n",
 				 dentry, dentry);
 			return 0;
diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index d9207b8c2308..f33f07bce218 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -437,7 +437,7 @@ static struct inode *v9fs_qid_iget(struct super_block *sb,
 	if (retval)
 		goto error;
 
-	v9fs_stat2inode(st, inode, sb, 0);
+	v9fs_stat2inode(st, inode, sb, V9FS_STAT2INODE_NEW_INODE);
 	v9fs_set_netfs_context(inode);
 	v9fs_cache_inode_get_cookie(inode);
 	unlock_new_inode(inode);
@@ -989,23 +989,33 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 {
 	struct dentry *dentry = path->dentry;
 	struct inode *inode = d_inode(dentry);
-	struct v9fs_session_info *v9ses;
+	struct v9fs_session_info *v9ses = v9fs_dentry2v9ses(dentry);
+	struct v9fs_inode *v9inode = V9FS_I(inode);
 	struct p9_fid *fid;
-	struct p9_wstat *st;
+	struct p9_wstat *st = NULL;
+	bool force_sync = flags & AT_STATX_FORCE_SYNC;
+	int retval;
 
 	p9_debug(P9_DEBUG_VFS, "dentry: %p\n", dentry);
-	v9ses = v9fs_dentry2v9ses(dentry);
-	if (v9ses->cache & (CACHE_META|CACHE_LOOSE)) {
-		generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
-		return 0;
-	} else if (v9ses->cache & CACHE_WRITEBACK) {
-		if (S_ISREG(inode->i_mode)) {
-			int retval = filemap_fdatawrite(inode->i_mapping);
 
-			if (retval)
-				p9_debug(P9_DEBUG_ERROR,
-				    "flushing writeback during getattr returned %d\n", retval);
-		}
+	if (v9ses->cache & (CACHE_META|CACHE_LOOSE))
+		goto fill;
+	if ((flags & AT_STATX_DONT_SYNC) && !force_sync)
+		goto fill;
+	if (test_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity) &&
+	    (request_mask & STATX_MTIME))
+		force_sync = true;
+
+	if (S_ISREG(inode->i_mode)) {
+		if (force_sync)
+			retval = filemap_write_and_wait(inode->i_mapping);
+		else if (v9ses->cache & CACHE_WRITEBACK)
+			retval = filemap_fdatawrite(inode->i_mapping);
+		else
+			retval = 0;
+		if (retval)
+			p9_debug(P9_DEBUG_ERROR,
+				 "flushing writeback during getattr returned %d\n", retval);
 	}
 	fid = v9fs_fid_lookup(dentry);
 	if (IS_ERR(fid))
@@ -1020,12 +1030,16 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	 * With writeback caching, the client is authoritative for i_size.
 	 * Don't let the server overwrite it with a potentially stale value.
 	 */
-	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb,
-		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
-	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
+	v9fs_stat2inode(st, inode, dentry->d_sb,
+			(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 
-	p9stat_free(st);
-	kfree(st);
+fill:
+	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+
+	if (st) {
+		p9stat_free(st);
+		kfree(st);
+	}
 	return 0;
 }
 
@@ -1042,6 +1056,7 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
 {
 	int retval, use_dentry = 0;
 	struct inode *inode = d_inode(dentry);
+	struct v9fs_inode *v9inode = V9FS_I(inode);
 	struct v9fs_session_info *v9ses;
 	struct p9_fid *fid = NULL;
 	struct p9_wstat wstat;
@@ -1089,7 +1104,7 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
 
 	/* Write all dirty data */
 	if (d_is_reg(dentry)) {
-		retval = filemap_fdatawrite(inode->i_mapping);
+		retval = filemap_write_and_wait(inode->i_mapping);
 		if (retval)
 			p9_debug(P9_DEBUG_ERROR,
 			    "flushing writeback during setattr returned %d\n", retval);
@@ -1103,6 +1118,8 @@ static int v9fs_vfs_setattr(const struct mnt_idmap *idmap,
 	if (retval < 0)
 		return retval;
 
+	if (iattr->ia_valid & ATTR_MTIME)
+		clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);
 	if ((iattr->ia_valid & ATTR_SIZE) &&
 		 iattr->ia_size != i_size_read(inode)) {
 		truncate_setsize(inode, iattr->ia_size);
@@ -1145,6 +1162,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	inode_set_atime(inode, stat->atime, 0);
 	inode_set_mtime(inode, stat->mtime, 0);
 	inode_set_ctime(inode, stat->mtime, 0);
+	clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);
 
 	inode->i_uid = v9ses->dfltuid;
 	inode->i_gid = v9ses->dfltgid;
@@ -1173,14 +1191,26 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 	mode |= inode->i_mode & ~S_IALLUGO;
 	inode->i_mode = mode;
 
-	spin_lock(&inode->i_lock);
-	netfs_write_remote_i_size(inode, stat->length);
-	if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
+	bool set_size;
+	if (flags & V9FS_STAT2INODE_NEW_INODE) {
+		set_size = true;
+	} else if (stat->length == netfs_read_remote_i_size(inode)) {
+		set_size = false;
+	} else {
+		/* Uh oh - the server copy appears to have changed. */
+		filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
+		set_size = true;
+	}
+	if (set_size) {
+		spin_lock(&inode->i_lock);
+		netfs_write_remote_i_size(inode, stat->length);
 		i_size_write(inode, stat->length);
-	/* not real number of blocks, but 512 byte ones ... */
-	inode->i_blocks = (stat->length + 512 - 1) >> 9;
-	spin_unlock(&inode->i_lock);
-	v9inode->cache_validity &= ~V9FS_INO_INVALID_ATTR;
+		/* not real number of blocks, but 512 byte ones ... */
+		inode->i_blocks = (stat->length + 512 - 1) >> 9;
+		spin_unlock(&inode->i_lock);
+	}
+
+	clear_bit(V9FS_INO_INVALID_ATTR, &v9inode->cache_validity);
 }
 
 /**
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index 2cef6af94df2..e7b7053c82f2 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -125,7 +125,7 @@ static struct inode *v9fs_qid_iget_dotl(struct super_block *sb,
 	if (retval)
 		goto error;
 
-	v9fs_stat2inode_dotl(st, inode, 0);
+	v9fs_stat2inode_dotl(st, inode, V9FS_STAT2INODE_NEW_INODE);
 	v9fs_set_netfs_context(inode);
 	v9fs_cache_inode_get_cookie(inode);
 	retval = v9fs_get_acl(inode, fid);
@@ -439,25 +439,36 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 		      u32 request_mask, unsigned int flags)
 {
 	struct dentry *dentry = path->dentry;
-	struct v9fs_session_info *v9ses;
-	struct p9_fid *fid;
 	struct inode *inode = d_inode(dentry);
-	struct p9_stat_dotl *st;
+	struct v9fs_session_info *v9ses = v9fs_dentry2v9ses(dentry);
+	struct v9fs_inode *v9inode = V9FS_I(inode);
+	struct p9_fid *fid;
+	struct p9_stat_dotl *st = NULL;
+	bool force_sync = flags & AT_STATX_FORCE_SYNC;
+	int retval;
 
 	p9_debug(P9_DEBUG_VFS, "dentry: %p\n", dentry);
-	v9ses = v9fs_dentry2v9ses(dentry);
-	if (v9ses->cache & (CACHE_META|CACHE_LOOSE)) {
-		generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
-		return 0;
-	} else if (v9ses->cache) {
-		if (S_ISREG(inode->i_mode)) {
-			int retval = filemap_fdatawrite(inode->i_mapping);
 
-			if (retval)
-				p9_debug(P9_DEBUG_ERROR,
-				    "flushing writeback during getattr returned %d\n", retval);
-		}
+	if (v9ses->cache & (CACHE_META|CACHE_LOOSE))
+		goto fill;
+	if ((flags & AT_STATX_DONT_SYNC) && !force_sync)
+		goto fill;
+	if (test_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity) &&
+	    (request_mask & STATX_MTIME))
+		force_sync = true;
+
+	if (S_ISREG(inode->i_mode)) {
+		if (force_sync)
+			retval = filemap_write_and_wait(inode->i_mapping);
+		else if (v9ses->cache & CACHE_WRITEBACK)
+			retval = filemap_fdatawrite(inode->i_mapping);
+		else
+			retval = 0;
+		if (retval)
+			p9_debug(P9_DEBUG_ERROR,
+				 "flushing writeback during getattr returned %d\n", retval);
 	}
+
 	fid = v9fs_fid_lookup(dentry);
 	if (IS_ERR(fid))
 		return PTR_ERR(fid);
@@ -475,9 +486,11 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	 * With writeback caching, the client is authoritative for i_size.
 	 * Don't let the server overwrite it with a potentially stale value.
 	 */
-	v9fs_stat2inode_dotl(st, d_inode(dentry),
-		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
-	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
+	v9fs_stat2inode_dotl(st, inode,
+			     (v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
+
+fill:
+	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
 	/* Change block size to what the server returned */
 	stat->blksize = st->st_blksize;
 
@@ -539,6 +552,7 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 	int retval, use_dentry = 0;
 	struct inode *inode = d_inode(dentry);
 	struct v9fs_session_info __maybe_unused *v9ses;
+	struct v9fs_inode *v9inode = V9FS_I(inode);
 	struct p9_fid *fid = NULL;
 	struct p9_iattr_dotl p9attr = {
 		.uid = INVALID_UID,
@@ -587,7 +601,7 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 
 	/* Write all dirty data */
 	if (S_ISREG(inode->i_mode)) {
-		retval = filemap_fdatawrite(inode->i_mapping);
+		retval = filemap_write_and_wait(inode->i_mapping);
 		if (retval < 0)
 			p9_debug(P9_DEBUG_ERROR,
 			    "Flushing file prior to setattr failed: %d\n", retval);
@@ -600,6 +614,8 @@ int v9fs_vfs_setattr_dotl(const struct mnt_idmap *idmap,
 		return retval;
 	}
 
+	if (iattr->ia_valid & ATTR_MTIME)
+		clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);
 	if ((iattr->ia_valid & ATTR_SIZE) && iattr->ia_size !=
 		 i_size_read(inode)) {
 		truncate_setsize(inode, iattr->ia_size);
@@ -650,6 +666,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 				stat->st_atime_nsec);
 		inode_set_mtime(inode, stat->st_mtime_sec,
 				stat->st_mtime_nsec);
+		clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);
 		inode_set_ctime(inode, stat->st_ctime_sec,
 				stat->st_ctime_nsec);
 		inode->i_uid = stat->st_uid;
@@ -660,10 +677,21 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 		mode |= inode->i_mode & ~S_IALLUGO;
 		inode->i_mode = mode;
 
+		bool set_size;
+		if (flags & V9FS_STAT2INODE_NEW_INODE) {
+			set_size = true;
+		} else if (stat->st_size == netfs_read_remote_i_size(inode)) {
+			set_size = false;
+		} else {
+			/* Uh oh - the server copy appears to have changed. */
+			filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
+			set_size = true;
+		}
 		spin_lock(&inode->i_lock);
-		netfs_write_remote_i_size(inode, stat->st_size);
-		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE))
+		if (set_size) {
+			netfs_write_remote_i_size(inode, stat->st_size);
 			i_size_write(inode, stat->st_size);
+		}
 		inode->i_blocks = stat->st_blocks;
 		spin_unlock(&inode->i_lock);
 	} else {
@@ -675,6 +703,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 			inode_set_mtime(inode, stat->st_mtime_sec,
 					stat->st_mtime_nsec);
 		}
+		clear_bit(V9FS_INO_MTIME_UNCERTAIN, &v9inode->cache_validity);
 		if (stat->st_result_mask & P9_STATS_CTIME) {
 			inode_set_ctime(inode, stat->st_ctime_sec,
 					stat->st_ctime_nsec);
@@ -690,12 +719,25 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 			mode |= inode->i_mode & ~S_IALLUGO;
 			inode->i_mode = mode;
 		}
-		spin_lock(&inode->i_lock);
-		if (!(flags & V9FS_STAT2INODE_KEEP_ISIZE) &&
-		    stat->st_result_mask & P9_STATS_SIZE) {
-			netfs_write_remote_i_size(inode, stat->st_size);
-			i_size_write(inode, stat->st_size);
+		if (stat->st_result_mask & P9_STATS_SIZE) {
+			bool set_size;
+			if (flags & V9FS_STAT2INODE_NEW_INODE) {
+				set_size = true;
+			} else if (stat->st_size == netfs_read_remote_i_size(inode)) {
+				set_size = false;
+			} else {
+				/* Uh oh - the server copy appears to have changed. */
+				filemap_invalidate_inode(inode, false, 0, LLONG_MAX);
+				set_size = true;
+			}
+			if (set_size) {
+				spin_lock(&inode->i_lock);
+				netfs_write_remote_i_size(inode, stat->st_size);
+				i_size_write(inode, stat->st_size);
+				spin_unlock(&inode->i_lock);
+			}
 		}
+		spin_lock(&inode->i_lock);
 		if (stat->st_result_mask & P9_STATS_BLOCKS)
 			inode->i_blocks = stat->st_blocks;
 		spin_unlock(&inode->i_lock);
@@ -706,7 +748,7 @@ v9fs_stat2inode_dotl(struct p9_stat_dotl *stat, struct inode *inode,
 	/* Currently we don't support P9_STATS_BTIME and P9_STATS_DATA_VERSION
 	 * because the inode structure does not have fields for them.
 	 */
-	v9inode->cache_validity &= ~V9FS_INO_INVALID_ATTR;
+	clear_bit(V9FS_INO_INVALID_ATTR, &v9inode->cache_validity);
 }
 
 static int
-- 
2.53.0

