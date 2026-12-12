Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066123;
	b=qRb9xcLu0frAr3jb6sU3Yk1iPH7VeCgcupREb5wTt5OulvK3zCx3ADKP3ieR0cFo2H6K
	 5xDx0TdW9UZKnZA0LwWmYeplkCWsgZcBg73X9ouOUhpZenV9WDKSihbfaZJoAD6P+4Nep
	 MG/JMnVFhi7N9dpzSWaItcP8hJbYckG7svkoloeVlmu/MT4swS8QvJ4YfEvB6dXTECweM
	 q4qCcRCFVla+P0e5AWbalNnmMfIWdS/O+E//AxNDH/HeJy0mBv9AKiFWuUJUHLboUL56K
	 vmcBCGe23tHfjpAyV2ciolgN5DJfc3wWyzYa8KMMQu6e++45dWQdfLP2u7QEWCkVZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
	b=lyyygBfGDKfQ92Rwwn5HchMUO3/wRb9wA+4VhwKt5anIlxXcGF5eCRz5NBdBGtIMzsVG
	 dBFOKI081GQvu8OXf90E9m0WHls29gG0X9pIy47wjMNX52fETg+r7/ED1yiPrp+j5Ax/3
	 6Sa/Bsfw7BYiA3u5erseax+KWByCuZuusqRgislzGKDfNdVPlxSN+DN7h+q2V7x3c3lfT
	 YgtwYYUbV8iNPRgpoD76Rd0kBEHvagnO9xAe/PvECw+Bx67bDGh8H8VczJe/mr9tytjDh
	 d0BOK+RXNhPSRZX9y3qa8Q9XpLgCVPXHQZznvt5oxVRXBw/XKxfvZvnhTZig0O2RWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUKN6nNt;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E89E7606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E89E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUKN6nNt
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1025774b3a.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 01:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066122; x=1797670922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
        b=NUKN6nNtwM8S3DdRE7jU+iivs6+fXROh6HRPaNL1qoFiM7DXECNC5XPNKsT4B25BSk
         l1BygRMcbjBFkOV/Ec5lgkiHwXNOyhKD/v9Y2CLAw/LKbzooMNjI7h8+Gyya+JaVn7wg
         pqMTp+DD76a34PvRskOLia4RhbFR5jynPe/qekiVbQ2slJFZlg0XfOeVLJJh8qCJlvPi
         VVDvLd0+ZPNr8RDrDGVQlEQcGLz1nXIF3m/2Ok7uVwo9DJCt2HZG3XXvQIn2sBtJT5dS
         N84tDxDonTPL7nv67wd+FaVu97t1SGY1LYJnJyQUtYsKGGgbxya5Ptb3wlqHWDkI1h3i
         cB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066122; x=1797670922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VCCAlBqBSmUwvRndsmNPNC6tkne47ZZZWDAvDVi0UI=;
        b=IEIjpUIzOdMruSgb9BWGUFNylIAgFDRh5i1X8ZmvbXQzUe9h0WKwdaO72VoYSI/t0p
         RDqZ6qwXlvpkgXnUYxyQb3SDtcJOLzyVEnKaWejlDAEJocpZvytwaAdpPG0XLcr/0b8z
         wtou5PSzKNfpuAVLekkihzBizJauhpqAjIP1umCncoKNvYsK8WQdtuvds6HBqBSjkI83
         4RIltjIpwO38OUMNV5mAhRR9BmITY0LeODD9opRhrGzgEva65FCQn6+ee01TvVis33Ws
         Ma93UGf0yU1NifGIbNyj64ybjVXv52xTUYsLZGSsYNPy0ZfWU6byAW5HFMu7FRypZevX
         9lNg==
X-Forwarded-Encrypted: i=1; AL+hErGcx2BbKuqIZpnu+58riKlAq+0f05BJNYCnlmRXXN1rQHh+KYyP2ul9GZz//RJyucFEof8qfKWchh/+VPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Zm6gakhcIiUVU5862aHwpMDss3Hitja5vdnXseaYDWqZLj3l
	+yT34Ru1pEHJExN3y89Fv9xPoBW6HPcjEVJaweVL01w+79vqysJZRENIqMFJ+w==
X-Gm-Gg: AZFdTZeDb0bvTaDvwep5vwuEBu7zXzr8MbrCX4+VRT9u5FmbxZbcaCKN8FJIzMQLp89
	KXt0mZd5VdSlFEzQkCfn2ktfx+GJqcfZuyFMc8iZ4Rj5KujTRtt8qmATBMJDui/5SlejkgEOEe1
	a7zcoyozC1qRx/UJUYsw/Hq6VYPBpXknIfSJrPiDeXZttQV2SLbvYn5IJBI7ioKbH+4GpWCDU3H
	bX6shMJbpM5J3lzyU9VCR9ZteL/nfKNV6qXib6m7mabhHTvVEJqdlFx2ITudoefwNwu0gXjw0qJ
	ywOfNe3uEzzFmSNfD9MvmFiKpjuwwamhfl+OFIcV+4hnw1azO+POoeVkJU0xUPrytG1VJd8HJml
	+ww47/wZhLh5pouF1Uj3Bi1roQv2HnueHpDs1DsUOGP2lExYoYXBkGGvRrwjt7XSe8+FBGvOJ+8
	oBZK4sWW8PrRmh4jHX4FQAvV4QVE5uKDfYwfCJ1iwXX4Q1S6KqA7Wpt0IftdbwcmY96cMUY+Hcc
	TgnHHBst/J0/bd3GwX0JaUsx7BBE6pqcZHMALZN48mio2+QomsRIpQtnjiOB1rsvf1SplS6jA2R
	RfgoZwjlmr8m3kWmoGty2De7U0nreFLUB1f0uEzhGUA7rQ==
X-Received: by 2002:a17:90b:2e03:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b8e9d2bd4bmr227944a91.7.1797066122068;
        Sat, 12 Dec 2026 01:02:02 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf343cfesm7354360a91.3.2026.12.12.01.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:02:01 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v7] ntfs: zero up to a page that a shared mapping makes writable
Date: Sat, 12 Dec 2026 17:01:57 +0800
Message-ID: <20261212090157.2034968-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault on a page of a shared mapping moves the initialized size
to the end of that page.  If the page starts past the initialized size,
nothing zeroes the range in between.  With clusters larger than a page,
the allocated tail of the old last cluster then reads back whatever the
disk held.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M.
After msync() and a remount, [4K, 64K) holds old disk contents.

Zero the gap with ntfs_extend_initialized_size() before the fault, as a
write does.  The fault does not hold i_rwsem, so an O_DIRECT read could
read the gap from disk once the initialized size covers it.  Write the
zeroes back first, and check the writeback error sequence taken before
the zeroing, since a direct read that writes them back and fails clears
AS_EIO.  mmap() of a shared writable range extends the initialized size
without i_rwsem too, so do the same there.

A truncate can lower the file size after the fault looked at it, so
check the size again under the invalidate lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v7, on Sashiko's review of v6:
- Report a write-back error that nobody has seen yet to the fault or
  mmap() that writes the zeroes back, and mark it seen there.  v6
  marked it seen first and dropped it: after a failed background
  write-back, fsync() on a file opened later returned 0.  Now that
  mmap() fails with -EIO and a later store goes through.
- Keep the page of the fault in the page cache.  v6 dropped it, so
  each store past the gap faulted twice.  63 stores 1M apart into a
  64M file: 774 and 813 ms with v6, 296 and 385 ms with v7, on 4K and
  64K clusters, with 63 and 0 major faults.  This also removes the
  addition of PAGE_SIZE that could overflow.
- Rebased on Ernest's end-of-file folio patches, now in ntfs-next.
  Their two calls pass false.
- Not changed:
  - The read of the initialized size can still tear on 32-bit, as
    most stores to it do not take size_lock.  A torn read can only
    skip the zeroing, which is what happens without this patch.
    Hongling's size_lock series puts the stores under the lock.
  - mmap() still writes the zeroes back under mmap_lock.  Without
    the extension in mmap(), the write-back moves into the faults.
  - Capping a direct read at the initialized size it saw first would
    cover the direct read, but not a failed write-back of the zeroes,
    Baolin's case on v3.

v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next d885b1f17f38 with the free space filled
with a pattern first.  With 64K clusters, 0 old bytes for the example,
for a direct read racing the store or mmap(), and for Baolin's failed
write-back, where the store gets SIGBUS.  The truncate race leaves
65536, and 200 gapped writes do no write I/O.  mmap, fsx, insert and
collapse range, aio, partial O_DIRECT and the short write cases match
the base.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 26 +++++++++++++++++++++---
 fs/ntfs/inode.c | 53 ++++++++++++++++++++++++++++++++++++++++++-------
 fs/ntfs/inode.h |  4 ++--
 3 files changed, 71 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf8..af8acebff8b41 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1164,13 +1164,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ret = ntfs_expand_for_write(ni, end);
 		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
 		    end > old_init_size)
-			ret = __ntfs_extend_initialized_size(vi, pos, end);
+			ret = __ntfs_extend_initialized_size(vi, pos, end, false);
 		filemap_invalidate_unlock(vi->i_mapping);
 		if (ret < 0)
 			goto out;
 	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 		   end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1211,6 +1211,8 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos, init_size;
+	unsigned long flags;
 	int err;
 	vm_fault_t ret;
 
@@ -1229,6 +1231,24 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
+	init_size = NTFS_I(inode)->initialized_size;
+	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
+	if (NInoNonResident(NTFS_I(inode)) && pos > init_size) {
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
@@ -1271,7 +1291,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe06..250a61c095f1c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2608,7 +2608,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
  * The caller must hold @vi's mapping invalidate lock.
  */
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size)
+				   const loff_t new_size, bool flush)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2633,20 +2633,53 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Another flush of the range, such as a direct read, can
+		 * clear AS_EIO before this one checks it, so check against
+		 * the error sequence.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+		bool did_zero = false;
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = flush ? new_size :
+			     max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
+					       &did_zero, ntfs_seek_iomap_next,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush && did_zero) {
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				filemap_fdatawait_range_keep_errors(vi->i_mapping,
+						old_init_size, offset - 1);
+				/*
+				 * This reports an earlier error nobody has seen
+				 * yet as well, and marks it seen, so that the
+				 * next fault does not fail on it again.
+				 */
+				if (!err)
+					err = errseq_check_and_advance(
+						&vi->i_mapping->wb_err, &since);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2658,12 +2691,18 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 }
 
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				 const loff_t new_size)
+				 const loff_t new_size, bool flush)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size,
+						     flush);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4189,7 +4228,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846d..8930a0f3fb10d 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,9 +381,9 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size);
+				   const loff_t new_size, bool flush);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool flush);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);

base-commit: d885b1f17f3892fc1a065ddb7399d70e71b3c85e
-- 
2.43.0

