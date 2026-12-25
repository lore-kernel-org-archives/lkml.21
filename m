Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201176;
	b=CMpI46fgXvAUBS8cHO8CtoZt5zBG4IQRRNEFdbxGJnkWWIpwoFZEMl1XLQo62u1uvm4+
	 YgTn8DSC7wYEZ79lCG8kvHfkgi1HZPpzueZS8U9pKzX3oxXDQ1Gb3g95zQ1q3oImvQ1Aj
	 3e6NC8dvv2ClOjrw9vMybMGBJ0SBGNC2N5ENVJ4Xlvad2a4+adTsDvCgE5N6nznM0GzqP
	 ZH6xmcVPy+QzfOEkdxg8MNEG+lbztnP23kLnDi9EK/m6ASaSJCrNM65VCXHOATTLH5krX
	 jIGwOFfuL4IZmZw5R5vBXOi3s0TDOSCfOV5/M5qja5FyhNCZ1mn/+pOVLYu7grmL+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=;
	b=Uy7vI+66jgxyYCxGp8lkq/DOf2tHf982iV42OWUc877o1KiyhfKDPp0/eDpEh0dS0EtM
	 RZG6o+tWVk5nHXcSv7DIMOLNs4RJFMADuEJiovoOmJRrY1+BiY3gKAZ5Vh/lCEyOlnj5J
	 jj0WydmBNLyu/3iJ5yh4J3Dhvun2a7PZrixnMfCsBofp1eymrj07Sj/Z9LJ9ZQhcg7tOP
	 4SG/1XzR8aq3ppsDvIQYoN1+lb4fS/3qphckD4r0c/vJayDb2resvVdTjeFCrmTO8gZ0/
	 LdFNO5hUNitiwbLg7NXKsJa9Ggr5NtRFTBNWOdTn1ctJDeRFYOlV9ovgrhq6yAZJLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MU0PapHK;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B84D606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B84D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MU0PapHK
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f723cd65f8so16755595ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201176; x=1798805976; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=;
        b=MU0PapHKU1Fi+/KdAFBttCDwGIn57yoZOiaWtNZ3jYm+skf3V45L8+BI6VvkxnOFc0
         14YOO8dFwFv5wjV2vj3GtuUXy3uKbwDHTCFtBNhU5NesDXns9oo2SxGbG6i272b/42qK
         kLb14Ox1cvGXpwzn/pxTmRlva49sIHed6FxIx1e/4YcTmSdWZqiHXbdmLt1aQqqsTc7w
         7d7UsuBhQMAL/EBvesQKldfLEusfHBPQfF2bWDW5b+58V0Z3FwSiYKBBDBixIfw/EUER
         HQpnICPNK7xpOqLdMBlKS84bQHt0VKdzjX7lxYln+IXZPS3WTlzR0n4rdqn6vj7rrJXv
         vTag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201176; x=1798805976;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85/ZLWTI7aAzNTsvm+34HuF4MPTMJViF4TUHYIIStJI=;
        b=ajFICnAkfBydRMG1MkkV+XH2+rIvDvEqweHcFi5VUSh7zLdo3RjhSZsGqF6AI0gtD+
         xd0uKu4m96CfG3ytQ2ZdBodO58fp9fWq2jaiA+aOR6oFCsbUAplc3slXiiPai65ZNsqX
         3wAm+/kPrYAvmOXV1poeVmQmKZ/Qnb9yUFpuhamv3Df92ZrxHtEVvr0kFD+i3XsWSX9L
         ZlNhsxYQzaFJWnnAgcesxZneSAiZIoJoQjnhEI1PVEXIFhO2B1Cfy6rI7pVlR3UyNScV
         FkmND6czKIGVo+cmKAHREeFFI5Fx7mqLnbqDJ+QhAmYYXw36XnbeiH6E/4vcWpabwXw1
         csUg==
X-Forwarded-Encrypted: i=1; AL+hErGR9C8HVn/RXxL9tFWCZnFSlhjNiRi+wJqs/z1YFn6F/sIJdV3JOwPfZxyGh/2gAWFa4XdSBDKWlREh+zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNZBg4jN5Xw4PxF0/a4uNOQD5VAfdJ76CHbPeC03hTt/b15NuD
	Ca8jYON69WauQyUBj6OpooqWkoPj5wiSEaNa2hEJ5uY8N26Y/fxXa1+v
X-Gm-Gg: AZFdTZd02RAPPwL08VFiHERLyiYU752rcY163xCMY7onv1csvluA+Cb9vvrOw0Cjyl5
	Y8Qu2dbvpf9Og/epLKFgjC1xbzVleCnajUF7/SlSYASlwkHyNBro5O6jVYzwlK/3ADj3W5UjcRc
	CWradJbP794RpHsItEdWRd3NYDG4MlS7WUuRLuLgDrSM1eVDVxDHuWtYQ8SPEYbl3fjR1STuLKe
	ndSwBJ3yBsx0bPnUQFLqRdTG7h+wAMPJDtiNNMdQogDEFTFIA+Z39C4JPH6vUq/cLcwF0YRoc0h
	roHMRD8brwELt+XGzbNSYR+gjF/IBf3v29+1LUTm007erO1zBXZ79ix2dCGYySonq/iz1puHS1F
	8AbP31/z2Hf3E9OfqPSj10wXk163t/rmud3vFPLstqte/CKzgx2hGSpkdlHqDiS6IMLmF14NJXT
	YNKkUeHj9pc8n/fDTA4UWSdYvlLbyenAJEB+siP06YGK+oQj+gjBu7x8n5OblCdYaquZDuUF8Uz
	PWdf4pf8byYR1GLS4JVFM/TtFiFw8LfOJFFv5s/cffJiJ+6+eBOB6TaGHLWH7LKNvJ+J20uz3mh
	PjVf1D0tNF/ARmLmWfEsz0qyoISV6XAuxr5txaTyTaMIWoup4T5oSUWs60+rW2Et3z6kqEdM/fM
	jHaG6HavXqHC8D/h4aruQACsXZQM7fW4vVQdktfvx
X-Received: by 2002:a17:90b:3b52:b0:3b9:6f50:ab4b with SMTP id 98e67ed59e1d1-3bbad9d3004mr8506955a91.8.1798201175534;
        Fri, 25 Dec 2026 04:19:35 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm14740529b3a.20.2026.12.25.04.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:19:35 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] f2fs: keep out direct reads while blocks are removed
Date: Fri, 25 Dec 2026 21:19:30 +0900
Message-ID: <20261225121931.2460982-1-holyting07@gmail.com>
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

inode_dio_wait() must be called under a lock that keeps new direct I/O from
starting.  Direct writes start under the inode lock, but
f2fs_dio_read_iter() only takes i_gc_rwsem[READ].  So truncate and
fallocate wait for the direct reads in progress, but another one can start
right after that, look up the blocks, and go on using them after they have
been removed.

Other places don't wait for direct reads at all: f2fs_move_file_range(),
f2fs_defragment_range(), f2fs_migrate_blocks(), f2fs_end_enable_verity(),
and f2fs_file_write_iter() and f2fs_write_failed(), when they remove the
blocks of a failed write past the end of the file.
f2fs_ioc_start_atomic_write() takes both i_gc_rwsem, but doesn't wait for
asynchronous direct I/O.  f2fs_insert_range() removes the blocks past the
end of the file before it takes i_gc_rwsem.

After the next checkpoint, the blocks can be used by another file, and the
direct read returns the data of that file.

Take i_gc_rwsem[READ], too, then call inode_dio_wait(), and hold the lock
until the blocks are removed.  Garbage collection does the same.

An AI assistant was used to find the bug and to write the fix.

Fixes: 96cfeb038953 ("f2fs: fix to wait dio completion")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs with a reproducer that I'll send to the maintainers
privately.  Without the patches, direct reads return blocks of files that
have been written meanwhile.  With them, the reproducer had no effect in 400
attempts.  A stress test with lockdep had no warnings.

With this patch, new direct reads of a file wait until truncate, fallocate,
F2FS_IOC_MOVE_RANGE or defragment are done with it, and also while these
wait for a direct read in progress.  F2FS_IOC_MOVE_RANGE returns -EBUSY if
there is a direct read of the destination file.

f2fs_ioc_release_dev_alias() doesn't wait for direct I/O, either.  It needs
CAP_SYS_ADMIN, so I left it alone.  f2fs_commit_atomic_write() and
finish_preallocate_blocks() don't need it: there is no direct I/O to atomic
files, or before the first open is done.

 fs/f2fs/data.c   |  8 +++---
 fs/f2fs/f2fs.h   | 19 +++++++++++++
 fs/f2fs/file.c   | 69 +++++++++++++++++++++++++-----------------------
 fs/f2fs/verity.c |  5 ++--
 4 files changed, 62 insertions(+), 39 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c952c526a..4862a0cda 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -5208,7 +5208,7 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 
 	/* In the fs-verity case, f2fs_end_enable_verity() does the truncate */
 	if (to > i_size && !f2fs_verity_in_progress(inode)) {
-		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_lock_remove_blocks(inode);
 		filemap_invalidate_lock(inode->i_mapping);
 
 		truncate_pagecache(inode, i_size);
@@ -5220,7 +5220,7 @@ void f2fs_write_failed(struct inode *inode, loff_t to)
 			f2fs_truncate_blocks(inode, i_size, true);
 
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(inode);
 	}
 }
 
@@ -6176,7 +6176,7 @@ static int f2fs_migrate_blocks(struct inode *inode, block_t start_blk,
 		return 0;
 	end_sec = end_blk / blk_per_sec;
 
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(inode->i_mapping);
 
 	set_inode_flag(inode, FI_ALIGNED_WRITE);
@@ -6230,7 +6230,7 @@ static int f2fs_migrate_blocks(struct inode *inode, block_t start_blk,
 	clear_inode_flag(inode, FI_ALIGNED_WRITE);
 
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 
 	return ret;
 }
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index cdc603ff8..98d789f0c 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -3807,6 +3807,25 @@ static inline int f2fs_has_extra_attr(struct inode *inode)
 	return is_inode_flag_set(inode, FI_EXTRA_ATTR);
 }
 
+/*
+ * Blocks must not be freed or moved while direct I/O is using them.  Direct
+ * writes start under the inode lock, which the callers of this hold, but direct
+ * reads only take i_gc_rwsem[READ].  Take it, too, so that none can start after
+ * inode_dio_wait().
+ */
+static inline void f2fs_lock_remove_blocks(struct inode *inode)
+{
+	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[READ]);
+	inode_dio_wait(inode);
+}
+
+static inline void f2fs_unlock_remove_blocks(struct inode *inode)
+{
+	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[READ]);
+	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+}
+
 static inline int f2fs_has_inline_xattr(struct inode *inode)
 {
 	return is_inode_flag_set(inode, FI_INLINE_XATTR);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 6993c3016..cc8918761 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1336,14 +1336,11 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 				return err;
 		}
 
-		/*
-		 * wait for inflight dio, blocks should be removed after
-		 * IO completion.
-		 */
-		if (attr->ia_size < old_size)
-			inode_dio_wait(inode);
-
-		f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
+		/* the same size removes blocks past the end of the file */
+		if (attr->ia_size <= old_size)
+			f2fs_lock_remove_blocks(inode);
+		else
+			f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
 		filemap_invalidate_lock(inode->i_mapping);
 
 		if (attr->ia_size > old_size) {
@@ -1367,7 +1364,10 @@ int f2fs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		 */
 err_out:
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+		if (attr->ia_size <= old_size)
+			f2fs_unlock_remove_blocks(inode);
+		else
+			f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
 		if (err)
 			return err;
 
@@ -1565,7 +1565,7 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 			byte_start = F2FS_BLK_TO_BYTES(sbi, blk_start);
 			byte_end = F2FS_BLK_TO_BYTES(sbi, blk_end);
 
-			f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_lock_remove_blocks(inode);
 			filemap_invalidate_lock(inode->i_mapping);
 
 			f2fs_truncate_pagecache_range(inode, byte_start, byte_end);
@@ -1575,7 +1575,7 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 			f2fs_unlock_op(sbi, &lc);
 
 			filemap_invalidate_unlock(inode->i_mapping);
-			f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_unlock_remove_blocks(inode);
 		}
 	}
 
@@ -1897,7 +1897,7 @@ static int f2fs_collapse_range(struct inode *inode, loff_t offset, loff_t len)
 	 * then, it holds the old data of the source blocks, which neither
 	 * page_mkwrite nor GC may write back.
 	 */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(inode->i_mapping);
 
 	ret = f2fs_do_collapse(inode, offset, len);
@@ -1917,7 +1917,7 @@ static int f2fs_collapse_range(struct inode *inode, loff_t offset, loff_t len)
 		f2fs_i_size_write(inode, new_size);
 out_unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	return ret;
 }
 
@@ -2038,7 +2038,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 			unsigned int end_offset;
 			pgoff_t end;
 
-			f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_lock_remove_blocks(inode);
 			filemap_invalidate_lock(mapping);
 
 			f2fs_truncate_pagecache_range(inode,
@@ -2052,7 +2052,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 			if (ret) {
 				f2fs_unlock_op(sbi, &lc);
 				filemap_invalidate_unlock(mapping);
-				f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+				f2fs_unlock_remove_blocks(inode);
 				goto out;
 			}
 
@@ -2064,7 +2064,7 @@ static int f2fs_zero_range(struct inode *inode, loff_t offset, loff_t len,
 
 			f2fs_unlock_op(sbi, &lc);
 			filemap_invalidate_unlock(mapping);
-			f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+			f2fs_unlock_remove_blocks(inode);
 
 			f2fs_balance_fs(sbi, dn.node_changed);
 
@@ -2126,21 +2126,19 @@ static int f2fs_insert_range(struct inode *inode, loff_t offset, loff_t len)
 
 	f2fs_balance_fs(sbi, true);
 
-	filemap_invalidate_lock(mapping);
-	ret = f2fs_truncate_blocks(inode, i_size_read(inode), true);
-	filemap_invalidate_unlock(mapping);
-	if (ret)
-		return ret;
-
 	blk_start = F2FS_BYTES_TO_BLK(sbi, offset);
 	blk_end = F2FS_BYTES_TO_BLK(sbi, offset + len);
 	delta = blk_end - blk_start;
 	idx = F2FS_BLK_ALIGN(sbi, i_size_read(inode));
 
 	/* avoid gc operation during block exchange */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	filemap_invalidate_lock(mapping);
 
+	ret = f2fs_truncate_blocks(inode, i_size_read(inode), true);
+	if (ret)
+		goto out_unlock;
+
 	/*
 	 * Write back under invalidate_lock, which blocks page_mkwrite, so
 	 * that truncate_pagecache() below cannot drop a racing mmap store to
@@ -2187,7 +2185,7 @@ static int f2fs_insert_range(struct inode *inode, loff_t offset, loff_t len)
 		f2fs_i_size_write(inode, new_size);
 out_unlock:
 	filemap_invalidate_unlock(mapping);
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	return ret;
 }
 
@@ -2669,8 +2667,7 @@ static int f2fs_ioc_start_atomic_write(struct file *filp, bool truncate)
 	if (ret)
 		goto out;
 
-	f2fs_down_write(&fi->i_gc_rwsem[WRITE]);
-	f2fs_down_write(&fi->i_gc_rwsem[READ]);
+	f2fs_lock_remove_blocks(inode);
 	/* serialize with f2fs_vm_page_mkwrite(), see the comment there */
 	filemap_invalidate_lock(inode->i_mapping);
 
@@ -2729,8 +2726,7 @@ static int f2fs_ioc_start_atomic_write(struct file *filp, bool truncate)
 
 out_unlock:
 	filemap_invalidate_unlock(inode->i_mapping);
-	f2fs_up_write(&fi->i_gc_rwsem[READ]);
-	f2fs_up_write(&fi->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	if (ret)
 		goto out;
 
@@ -3329,6 +3325,7 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 	f2fs_balance_fs(sbi, true);
 
 	inode_lock(inode);
+	f2fs_lock_remove_blocks(inode);
 	pg_start = F2FS_BYTES_TO_BLK(sbi, range->start);
 	pg_end = min_t(pgoff_t,
 				F2FS_BYTES_TO_BLK(sbi, range->start + range->len),
@@ -3472,6 +3469,7 @@ static int f2fs_defragment_range(struct f2fs_sb_info *sbi,
 out:
 	clear_inode_flag(inode, FI_OPU_WRITE);
 unlock_out:
+	f2fs_unlock_remove_blocks(inode);
 	inode_unlock(inode);
 	if (!err) {
 		range->len = F2FS_BLK_TO_BYTES(sbi, total);
@@ -3630,11 +3628,16 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 
 	f2fs_balance_fs(sbi, true);
 
-	f2fs_down_write(&F2FS_I(src)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(src);
 	if (src != dst) {
 		ret = -EBUSY;
 		if (!f2fs_down_write_trylock(&F2FS_I(dst)->i_gc_rwsem[WRITE]))
 			goto out_src;
+		if (!f2fs_down_write_trylock(&F2FS_I(dst)->i_gc_rwsem[READ])) {
+			f2fs_up_write(&F2FS_I(dst)->i_gc_rwsem[WRITE]);
+			goto out_src;
+		}
+		inode_dio_wait(dst);
 	}
 
 	/*
@@ -3709,9 +3712,9 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 	filemap_invalidate_unlock_two(src->i_mapping, dst->i_mapping);
 
 	if (src != dst)
-		f2fs_up_write(&F2FS_I(dst)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(dst);
 out_src:
-	f2fs_up_write(&F2FS_I(src)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(src);
 	if (ret)
 		goto out_unlock;
 
@@ -6184,12 +6187,12 @@ static ssize_t f2fs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	/* Don't leave any preallocated blocks around past i_size. */
 	if (preallocated && i_size_read(inode) < target_size) {
-		f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_lock_remove_blocks(inode);
 		filemap_invalidate_lock(inode->i_mapping);
 		if (!f2fs_truncate(inode))
 			file_dont_truncate(inode);
 		filemap_invalidate_unlock(inode->i_mapping);
-		f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+		f2fs_unlock_remove_blocks(inode);
 	} else {
 		file_dont_truncate(inode);
 	}
diff --git a/fs/f2fs/verity.c b/fs/f2fs/verity.c
index 5f579d0b9..1409ced3e 100644
--- a/fs/f2fs/verity.c
+++ b/fs/f2fs/verity.c
@@ -171,8 +171,9 @@ static int f2fs_end_enable_verity(struct file *filp, const void *desc,
 	 * Taking i_gc_rwsem[WRITE] is needed to stop f2fs garbage collection
 	 * from re-instantiating cached pages we are truncating (since unlike
 	 * normal file accesses, garbage collection isn't limited by i_size).
+	 * Direct reads aren't either.
 	 */
-	f2fs_down_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_lock_remove_blocks(inode);
 	truncate_inode_pages(inode->i_mapping, inode->i_size);
 	err2 = f2fs_truncate(inode);
 	if (err2) {
@@ -180,7 +181,7 @@ static int f2fs_end_enable_verity(struct file *filp, const void *desc,
 			 err2);
 		set_sbi_flag(sbi, SBI_NEED_FSCK);
 	}
-	f2fs_up_write(&F2FS_I(inode)->i_gc_rwsem[WRITE]);
+	f2fs_unlock_remove_blocks(inode);
 	clear_inode_flag(inode, FI_VERITY_IN_PROGRESS);
 	return err ?: err2;
 }

base-commit: 7b9e3243d8c3b553e14c283d111f274308f8975a
-- 
2.43.0

