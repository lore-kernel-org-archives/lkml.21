Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235495;
	b=zdoD3PNHox4rZqrtPoFBnfTtDx0d9zCCqtJMF4sHkHBY+v3cgNMhSil3UHfQr755mD1J
	 2Gg18jq/NiLnTH706Md8UNmuerj8FrogDc3BoqoTlu9IG0z1cTG3g9A6+o/6Si276VfIn
	 Pu4BMtR7yHL5AN3otWcENfqH0YE4NDsegV6VA8dDaB+GXIzNOEuJ4hl69ciNsMZX09Qdf
	 BPmallaFsW3AdFXEJenfckG8YpivyU8yxSuebdoZ/Ou9odQqYhwlNvTje5Gk+D3lDrdMr
	 3hid+iGmLdKwuztqgl7hwtnPXWK0BCYIbBAvutn9fg/EMS9rrnflbJeXhKpiNIgfQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
	b=iGHuE2sNva/d59Xx+y1zKPnqzUEyRbLgvatNbQx8urFQh/dW+jBoHS8uK5loH3Y7d13Y
	 KWV/8VYsy2hjc6kicbHYmeoKb+OTenCGmBtHT5J3UZ7Q7RQATMVdSPscfaQj1XrQ/eYI2
	 MkqxX57+2B53v8qAiEclxAIXZ/PkhhaYHvHq9Oa6tMSv6o3chbzIg3LMVoAt+tDzQwHKz
	 kLeeU04/GohsJBQtge8xrDneUC9CaXF+TqkZYxr6sfSKv5lUzcaDOwm1xvbmsvN1+NS/+
	 QOhJuIxNTwUi/xezC5zLlbgkq3GX9t0Dke+7M6mp8bcDcFxRQvY0U3ZDOiz5k0npauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ezmfpp2+;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E3B606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06E3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ezmfpp2+
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2efe591a1f6so10839775ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235494; x=1797840294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
        b=Ezmfpp2+T88cqdi1dNr3X5Tkz/NVhGyPhT6ywnx6Mwm97+ESJ3LoXVsdnVZ9jEtJ+Y
         V30sE2OCUqKZ+hJOFoguQASv6zkzkxzBvnvsQ/o022NkYaSuqfV4EwXLr8JlPzqB+MeP
         X/mQ+wKg5UTLG8iLmjJ7Z6RonACemmxKY1v7+ZtWOqHFvxDZ1yiKSlraq9hnMN5WXmJA
         S2iHVzoKwMSBVaU/sxNApqGMR5/QFrGXRG9X0getIzyeOJeE6Ze8HcRBMHLfL17x1dNp
         U7yG/RsvC3OezVT4Wmbl4vYiFsO4CqsvlCuUWIhpY1eWdWbj6L/7BXZySj0Fi2UeBvHp
         oAKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235494; x=1797840294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
        b=LLdAKYJO6w5qaFb1p+cufrwIfgU3aOEpJiGLtqstayJL015l/beuqiecfwltlWaO+E
         A6olHnwsUYuDGRNPNranDNtyF48uDoTVQbLqYZWax6ttCXOjhpBSpCIUq63rCY1qZZpc
         VmkSHpIIUspPfxUQmKkwiFPm6vZ1U32gyJKo4Fwv2WYA6MTNiQL11lzHGKTeAxvqDw3F
         OMtp2Cwu5e1lDJ3b3/o5zCEbY3Pd9svYVfPM/+n/GzOkpxBxkwZiltPqeQDPBhyFLgCd
         IWpXoiU5jGbRqIjMydjod69aALf+VHc6HjHtRnKO4405m7MisVjTvV9QAbf41coOWCem
         Sctw==
X-Forwarded-Encrypted: i=1; AL+hErEPS64QsvOI87MInmY+FQYF8+5nz68AZyNv6TY9RO9YwzPPr74VAys4ZtQAEgZy5/iWbcFuderQI7y270c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa3T7y+KpnZQzWp7bMs7a3giyNBo1HA+MLHdIEr/3MB/cLMkC1
	ERwSiJFnbiG+SDzx1OoSwX7ORw+tpHDvu1+Z0rsjIFQj+01N2uS85vhuQcMSZw==
X-Gm-Gg: AZFdTZdDIKJb9ktb6BqhzKN6+3Sxp8FU01BLeJKqbyxd/NitYOEShblqYwK2lkarkGu
	SuIVuBztxp0uoqKRYwLFz2TQOO4IR0Iw9I4NC8GMbVZ9xx0POR20mUSBry2k2cZ3mJDc9Kb4cNw
	TagBNTS2Epqtr+suGqWZN34Lhp7UIv0OsFGJyJFA6E+LXOnOZFvIZxUvh2I7Aa4ehULgpt5K4F5
	EWLtKWRgBlxUggv1UAkME/uGIc/JnivCWHaNfmpjKxqyENSBB2aA5fJUcV9+SINVst7fzOI5Hj6
	Bqwy35y86Ql+xhMDGDTDNkverAJDZIkD/XgZUwkWZwJkyhPux9PfluVjUzNzB8xoOo0Dzw9hnI8
	S+Y46tEiMWuheayfHOVw83qofvM5n7pISuSTG8f6mHWzImfZrTQASN9gS56wSuvNMD0Vd5c/60X
	h/S2qFZOMW8/E6SRaCN4Uqp486ac0BfekjbOu3zCOjkJ9vDELHh6QvbkuCMdjNr9L9vGVdMibNR
	xxQz18IoiWBGVymPKkzNXXE3Xqbiw2YN9EmfF87nzW3NRS/apQNzgJrlYhl/JbXpvidPpISovfC
	VGwavrgE+lpXCuVFZUPn96fmrw+7zbAospiXV1b1z0lLzA==
X-Received: by 2002:a17:903:1207:b0:2ef:de2a:3bae with SMTP id d9443c01a7336-2f4a92b7c31mr42443685ad.30.1797235494183;
        Mon, 14 Dec 2026 00:04:54 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba964sm34861465ad.75.2026.12.14.00.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:04:53 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v8] ntfs: zero up to a page that a shared mapping makes writable
Date: Mon, 14 Dec 2026 16:04:49 +0800
Message-ID: <20261214080449.2666374-1-zhanxusheng1024@gmail.com>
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

A truncate can lower the file size, and the rollback of a failed write
the initialized size, after the fault looked at them, so check both
under the invalidate lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v8:
- Wait for the write-back of the zeroes with filemap_fdatawait_range(),
  which clears AS_EIO and AS_ENOSPC, and take the error from the error
  sequence (Baolin).  v7 kept those bits, so after a failed write-back
  the next O_DIRECT read or hole punch of the file failed once with
  -EIO.  With v8 neither does, and an fd opened before the failure
  still gets -EIO from its next fsync().
- Advance the error sequence also when filemap_fdatawrite_range()
  fails (Sashiko).  v7 skipped it then, so the next fault reported the
  same error again.
- Check the initialized size under the invalidate lock and check it
  again after extending it (Sashiko).  The rollback of a failed write
  can lower it between an unlocked check and iomap_page_mkwrite(),
  which then moved it over the dropped range.  If it was lowered again
  after the extension, return VM_FAULT_NOPAGE so the fault is retried
  instead of looping.  I have no reproducer for the race; forcing that
  retry after every extension gives the same test results below.
- Skip compressed files in the fault, as the write path does, and have
  ntfs_extend_initialized_size() skip an attribute that a truncate made
  resident after the unlocked check.
- Clearing AS_EIO here can hide it from a concurrent
  filemap_write_and_wait_range() caller, as fsync() can.  fsync() on
  an fd opened before the failure still reports it through wb_err.
- Not changed, as answered on v6: the 32-bit torn read, and the
  write-back under mmap_lock in mmap().

v7: https://lore.kernel.org/all/20261212090157.2034968-1-zhanxusheng1024@gmail.com/
v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next b327e561ac1e with the free space filled
with a pattern first.  With 64K clusters, 0 old bytes for the example,
for a direct read racing the store or mmap(), and for Baolin's failed
write-back, where the store gets SIGBUS.  After that failure, with I/O
working again, in six orders: a direct read, a hole punch, fsync() on
a new fd and a second store succeed, fsync() on an older fd fails once.
The truncate race leaves 65536, and 200 gapped writes do no write I/O.
mmap, fsx, insert and collapse range, aio, partial O_DIRECT and the
short write cases match the base.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 41 +++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 59 +++++++++++++++++++++++++++++++++++++++++++------
 fs/ntfs/inode.h |  4 ++--
 3 files changed, 92 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf8..599d2cd30ce13 100644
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
@@ -1211,6 +1211,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos, init_size;
+	unsigned long flags;
+	bool extended = false;
 	int err;
 	vm_fault_t ret;
 
@@ -1229,11 +1232,43 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+retry:
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
+
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.  Check under
+	 * the lock: the rollback of a failed write can lower the initialized
+	 * size.  Past the end of the file, iomap_page_mkwrite() fails the
+	 * fault.
+	 */
+	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
+	init_size = NTFS_I(inode)->initialized_size;
+	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
+	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
+	    pos > init_size && pos <= i_size_read(inode)) {
+		filemap_invalidate_unlock_shared(mapping);
+		/* lowered again meanwhile: let the fault be retried */
+		if (extended) {
+			sb_end_pagefault(inode->i_sb);
+			return VM_FAULT_NOPAGE;
+		}
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+		extended = true;
+		goto retry;
+	}
+
 	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
@@ -1271,7 +1306,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe06..eb3e2e6d7b968 100644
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
@@ -2633,20 +2633,58 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
+				int err2;
+
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				/*
+				 * Report the error through the error sequence,
+				 * which also catches an earlier one that nobody
+				 * has seen yet, and mark it seen.  Clear AS_EIO
+				 * and AS_ENOSPC as well, as fsync() does, or the
+				 * next flush of the file fails on them again.
+				 */
+				filemap_fdatawait_range(vi->i_mapping,
+							old_init_size, offset - 1);
+				err2 = errseq_check_and_advance(&vi->i_mapping->wb_err,
+								&since);
+				if (!err)
+					err = err2;
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2658,12 +2696,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
+	 * A page fault or mmap() looks at the file without the lock, so a
+	 * truncate may have shrunk it since, or made it resident: don't
+	 * initialize past the end or a resident attribute.
+	 */
+	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size,
+						     flush);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4189,7 +4234,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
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

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.43.0

