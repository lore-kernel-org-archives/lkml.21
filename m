Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119668;
	b=JvVVKhHA1Jc5YTHwLDZ+5y/2WuguccswtLEf4tZDAWS/FOVYnZP5TJ+e2mZEXvZp7yRU
	 X1W96yIqUpRzN2OLUF+hDxq371i5riIegbtAECRcG1N+RasBfj6O3UEXsqHZ1IigiKUeT
	 Uj/sGmNHSwXb+WqyIM+R3v+o3l0bvwY27z8V3NhbGcqT81Gy5D9qKkyliTeZ5JKs8Oa1c
	 7hV/rnAUq/Eox+ZLdmqhMxVlNgYhribB8safuRkqaAy60tzZXHY5S81rfK9+2Ng6J4HrE
	 7kqzDG4yFjDsNhCkoaQMoBdFzfLiEKrDg8NJ0OtaF3pC23KpmgahDo7lTQksqnmW9DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119668;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Sip0blHNeX0I87C8Hn0aBYaP7qAhSeXEV690BkD8SJc=;
	b=Ekj5GxjeyuNziOrpD5TbWhkzYmSLztmVIGfrrPZrEtYg1vQPqfc5zhjlA7PSYyyMMLpr
	 AFMRTeT4BsKvwUZn12I2gktsnp0y0PwqwzGdH+09OlKlZ+NYvf96O5H3q15ba4d7IAQ+p
	 TC5k4cGdouu2rME0HdRUrWPuWwLk6NATXWMFk296ezeSeDkVYgTb+1FR6Y+eZsY/Ti89B
	 kwz9DqgjkxDY4Yb7Ml54PsvKXrJG5oHa6xOe0J4t4Tyx9QhQ+oRdZbK1f12niewm7R0EB
	 eHv0R8Fri7xrWNM4oA3yh9CwE1Omjtih03AVKGJXxp459YAbQdwfhl8qG7rG9XYx+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GEzGX4dC;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04C3606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=GEzGX4dC
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796119665; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=Sip0blHNeX0I87C8Hn0aBYaP7qAhSeXEV690BkD8SJc=;
	b=GEzGX4dCj44r59mq42a/wUnKsSe5KLpn3JvDNAOkJ1/C3Yb620ab4cBGhMGQ6Ly0AgAfc5aUO9JIbj8EhNSTq+ZzSzABa+EVH2ydVu8xq0WJCPefp/fUHO0qV5Hao77uJ920g/tZI4gRyAf7sokuCKm/8g8nt3+6e2bDslWrH9M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R651e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFz9d-3_1796119663;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFz9d-3_1796119663 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:07:43 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v14 08/10] ocfs2: keep sub-page overwrites of written blocks on direct I/O
Date: Tue,  1 Dec 2026 18:07:22 +0800
Message-Id: <20261201100724.2909559-9-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261201100724.2909559-1-joseph.qi@linux.alibaba.com>
References: <20261201100724.2909559-1-joseph.qi@linux.alibaba.com>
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

ocfs2_should_use_dio() demotes every non-page-aligned write to buffered
I/O when i_blocksize(inode) < PAGE_SIZE.  The zeroing hazard it guards
against only exists when a partial block at either end is a hole or an
unwritten extent, or the write extends the file; a pure in-place
overwrite of already-written blocks needs no zeroing at all.  On 16K or
64K page kernels every ocfs2 file system has blocksize < PAGE_SIZE, so
all sub-page O_DIRECT overwrites were taking an exclusive rw lock,
failing IOCB_NOWAIT and going through page-cache writeback.

Probe the partial blocks at both ends with a no-create lookup and demote
only when one of them is not already mapped and written, or the write
extends i_size.

Do this only at the second ocfs2_should_use_dio() call site, after
generic_write_checks() has resolved O_APPEND and clamped the length and
ocfs2_prepare_inode_for_write() has refreshed the inode.  At the first
site ki_pos and count are not final, so the range cannot be probed
there; leaving it undemoted is safe because the buffered path upgrades
the rw lock later.

That second call site is added here.  A write demoted after
generic_write_checks() has already been handed a PR rw lock by the first
evaluation, and the buffered write it falls into needs EX, so it goes
through ocfs2_dio_upgrade_rw_lock() like the other fallback paths.

The rw lock is held across the probe, so no other node can punch or
truncate the range underneath it.

Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/aops.c | 52 +++++++++++++++++++++++++++++++++++++
 fs/ocfs2/aops.h |  2 ++
 fs/ocfs2/file.c | 69 ++++++++++++++++++++++++++++++++++++++-----------
 3 files changed, 108 insertions(+), 15 deletions(-)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 491410430f8fd..68f5888757fbc 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -2828,6 +2828,58 @@ int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count)
 	return ret;
 }
 
+/*
+ * A direct write which does not cover whole pages leaves the rest of the
+ * page untouched, and iomap only zeroes the padding up to the file system
+ * block size.  That is safe only when the partial blocks at both ends are
+ * already allocated and written; a hole or an unwritten extent there would
+ * expose stale data once the cluster is marked written.  Let buffered I/O
+ * handle those.
+ *
+ * Called with the rw lock held, so no other node can punch or truncate the
+ * range underneath us.
+ */
+bool ocfs2_dio_subpage_needs_buffered(struct inode *inode, loff_t pos,
+				      size_t count, bool nowait)
+{
+	unsigned int blkbits = inode->i_blkbits;
+	struct ocfs2_map_block map;
+	int ret;
+
+	if (i_blocksize(inode) >= PAGE_SIZE)
+		return false;
+	if (IS_ALIGNED(pos, PAGE_SIZE) && IS_ALIGNED(pos + count, PAGE_SIZE))
+		return false;
+	if (pos + count > i_size_read(inode))
+		return true;
+
+	/*
+	 * A page-aligned end is block-aligned and fully covered, so it leaves
+	 * no partial block to check.  Only probe the ends the write does not
+	 * cover whole, and skip the tail when it shares the head's block.
+	 */
+	if (!IS_ALIGNED(pos, PAGE_SIZE)) {
+		map.lblk = pos >> blkbits;
+		map.len = 1;
+		map.flags = 0;
+		ret = ocfs2_lock_map_blocks(inode, &map, 0, nowait);
+		if (ret || !(map.flags & OCFS2_MAP_MAPPED))
+			return true;
+	}
+
+	if (!IS_ALIGNED(pos + count, PAGE_SIZE) &&
+	    ((pos + count - 1) >> blkbits) != (pos >> blkbits)) {
+		map.lblk = (pos + count - 1) >> blkbits;
+		map.len = 1;
+		map.flags = 0;
+		ret = ocfs2_lock_map_blocks(inode, &map, 0, nowait);
+		if (ret || !(map.flags & OCFS2_MAP_MAPPED))
+			return true;
+	}
+
+	return false;
+}
+
 /*
  * The most a single mapping handed out for a direct write spans.
  * It bounds the memory of the write context, one descriptor per
diff --git a/fs/ocfs2/aops.h b/fs/ocfs2/aops.h
index 7336df15ca3a0..38a977938223a 100644
--- a/fs/ocfs2/aops.h
+++ b/fs/ocfs2/aops.h
@@ -51,6 +51,8 @@ int ocfs2_size_fits_inline_data(struct buffer_head *di_bh, u64 new_size);
 int ocfs2_get_block(struct inode *inode, sector_t iblock,
 		    struct buffer_head *bh_result, int create);
 int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count);
+bool ocfs2_dio_subpage_needs_buffered(struct inode *inode, loff_t pos,
+				      size_t count, bool nowait);
 void ocfs2_dio_clear_orphan(struct inode *inode, loff_t end);
 int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
 		    int flags);
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index a96fb831b8a98..03d24e71645f1 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2425,21 +2425,6 @@ static bool ocfs2_should_use_dio(struct kiocb *iocb, struct iov_iter *iter,
 	    !ocfs2_supports_append_dio(osb))
 		return false;
 
-	/*
-	 * A direct write which does not cover whole pages leaves the rest of
-	 * the page untouched. iomap only zeroes the padding up to the file
-	 * system block size, so on a file system with a block size smaller
-	 * than the page size the untouched blocks would expose stale data
-	 * once the cluster is marked written. Let buffered I/O handle it.
-	 *
-	 * TODO: Avoid unnecessarily demoting in-place sub-page overwrites
-	 * to buffered I/O when i_blocksize(inode) < PAGE_SIZE.
-	 */
-	if (iov_iter_rw(iter) == WRITE && i_blocksize(inode) < PAGE_SIZE &&
-	    (!IS_ALIGNED(iocb->ki_pos, PAGE_SIZE) ||
-	     !IS_ALIGNED(iocb->ki_pos + iter->count, PAGE_SIZE)))
-		return false;
-
 	return true;
 }
 
@@ -2583,6 +2568,60 @@ static ssize_t ocfs2_file_write_iter(struct kiocb *iocb,
 		goto out;
 	}
 
+	/*
+	 * generic_write_checks() has moved ki_pos to i_size for O_APPEND and
+	 * clamped the length, and ocfs2_prepare_inode_for_write() has
+	 * refreshed i_size and the inode flags under the cluster lock.  The
+	 * decisions taken before them can be stale, take them again with what
+	 * the I/O is actually going to use.
+	 */
+	if (direct_io) {
+		use_dio = ocfs2_should_use_dio(iocb, from, inode);
+
+		/*
+		 * Only now are ki_pos and the length final, so this is where
+		 * a sub-page write can be checked against the blocks it will
+		 * actually touch.  A pure overwrite of written blocks stays
+		 * direct; anything needing zeroing goes buffered.
+		 */
+		if (use_dio && iov_iter_rw(from) == WRITE &&
+		    ocfs2_dio_subpage_needs_buffered(inode, iocb->ki_pos,
+						     iov_iter_count(from),
+						     nowait))
+			use_dio = false;
+
+		/*
+		 * A demoted NOWAIT write cannot fall back to buffered I/O;
+		 * reject it here, before kiocb_modified() dirties the inode.
+		 */
+		if (nowait && !use_dio) {
+			ret = -EAGAIN;
+			goto out;
+		}
+
+		/* An extending write has to hold the rw lock EX */
+		if (use_dio && rw_level == 0 && !nowait &&
+		    iocb->ki_pos + count > i_size_read(inode)) {
+			ret = ocfs2_dio_upgrade_rw_lock(inode, &rw_level);
+			if (ret)
+				goto out;
+			/*
+			 * The upgrade dropped the rw lock, so another node may
+			 * have reflinked, punched or extended the range since
+			 * ocfs2_prepare_inode_for_write() ran.  Refresh the
+			 * inode and extent cache and redo any CoW before the
+			 * direct write maps blocks without the inode lock.
+			 */
+			ret = ocfs2_prepare_inode_for_write(file, iocb->ki_pos,
+							    count, 1);
+			if (ret < 0) {
+				if (ret != -EAGAIN)
+					mlog_errno(ret);
+				goto out;
+			}
+		}
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
-- 
2.39.3

