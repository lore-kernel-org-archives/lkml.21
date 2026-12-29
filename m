Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553560;
	b=BgAJ5+8Li/DOWI3Af3OcB+N3R244UFpKeDpNxVLoMCAXpLJ3hOxkf6Kj/NxqB+xBTif2
	 3TP9EuQzn3w9Z4SX21Gi6UMCjZ469OuHkzXJ1WchAnKsAlAjYDazrA0l9r4nLNgxpok1R
	 pqisvuIZVmm0LRgrJBoE3StyA5h49WATWM+hgf+d+EzyAzq/bsqcEenQc4pDvvu+NoJyA
	 wpYbARnDixe6BKv7rIk+4av1xE01GN2olVPrvcRYAjRJmppUQASUiT8EYQQHFWpFoTGt2
	 ZWQF3bQgzR8cMBb8Xu2RN+LufnvrOhqnnT7hhttJVDSszSn+lyH5Zi6NmDAYbpSXwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eaVrpmWqVeo2Ofz+1Pi360l2O7sTSWAGXgZwHSEIab8=;
	b=rOqAgyggrMdJru1yQWOoNZKmfrxfGOH5yNh8KmKRVwcEXluYLSGEy2w59z1LnZituppC
	 GLgLjO6fFwwkNWzKizXdpQ/aXbOPTpCcBO5Q0Zt8SPaZy8DCVJMGAcV5elNnpNi+hYEpU
	 ps08gaLlgUBOJJiuCdcV8asqSGl/2NuLSxt012n8ZGtX5AdaoUGkPrOoGe5Ht1UfE3hrx
	 59MRxNLrfJuvQDmQquYm3HRUCLfrvP8IgqVaMXrmPjujs4/3HJw9k9tQTRLKL7OdVtI7z
	 Ws8DDhw0QSVOlYGoGelAoUfoa+VGh/PsKvjGacl1hryKXRdbmNtCWvB4m5jsL+Gi6hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2KU+bnw;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617E2606A68A
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617E2606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N2KU+bnw
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7470ce351so58096415ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553559; x=1799158359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaVrpmWqVeo2Ofz+1Pi360l2O7sTSWAGXgZwHSEIab8=;
        b=N2KU+bnwfdL7HhJiAVzcznYinW/RTutDvMkh8TJuDZ+thcnwUbQw13kOemHcdryTAC
         ksdd4ocGjiP2EyyHPX0I1j7R5n/yTp8CSqEGDvt5kCJTsC4fqVImR9vPrvbb70qk3Pg6
         mpHlafijbj/bFAdw2CP5rLEaEHU8tlMTcovRfCz8q915uxOpJvITrBAzLQ5Wrv+g/cB7
         NwlUBnWeUKEO0PDtfWZC73P6bsL8mwN3N77UXFZN3IbDLseF7Tjjkp5zA2G0u9fJo5R5
         pBqsHUOR8/HSLA0z2d+uOAjqj5TZrAaMm+o7+EwGb8+X/XfcsiDDiI7SNnZJ5e/Jb/ki
         lr+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553559; x=1799158359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaVrpmWqVeo2Ofz+1Pi360l2O7sTSWAGXgZwHSEIab8=;
        b=xVEF3GbJGDbgU+e85Of644sGg2uEanaB+9ORJX0fEv/EZ+djfD8L587vVNH5mRTAmn
         qVTxrYOrCKZL5G9JYCm8ztZ2SFZno0r6D/abRc/lFSh4EOprs3EeCQ65VX2mwr31piPy
         5W1hWiCZ36wL0RrqctC4VQh2ATUtN/C1Yg1ZLbk0tz5hjSmNOs1xGm0o2XOA0tPC9Wl5
         xRipsI+iDOyj47lLLfed6QB2/s6IPZix5mw9mMqyTlp59iD0rmZFpMqGlOuhmHggqo5X
         jvGAcR9bYvKjc31w4SkuHgJtSRLt3hSj0U8RfVGrepl4We+6T8c6b9YUtKreZl+i3LOl
         pxjA==
X-Forwarded-Encrypted: i=1; AL+hErHfPbiAc/a0cM0frEhsCuyk3OKa+ZOP5qAlNMeqpue33krRLjTJ3hdx1hNXHnstwzTBSQpMO6hXSiypToQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5eNMlI6cWpCpy2vo+aTkB+Q8LKgX+s5CJxB9GYTk/ZYcHZLOp
	rVvYHgjmYI9aAcaxaFXqeWifbYOWlfgwlgvjqCSF537lC45ZrrlvlkQO
X-Gm-Gg: AZFdTZdtYaa0WJjCmJR18B45KXTReMekQHqpZ9mK0Lxvv4Lis7YaF6M8tp/0FLuHexT
	VPoFPn5gILO6F1t2c5ltocvjXV+5x99oDFInvclzWdV1+iRpgvPjUBY/a0xdeszeGDKS8V1xbmS
	CLeBFHhbiZ7FWoisu6xT37K19T98lMOpLSkqN1Avlng39R9WUrCzZEjFFsW23LBUgKEYC+USpz4
	88EhVDQiZthS2J8/pMr7//6tge0yv304PiXnXJ8hjYZCDATD7t3X0a/iqdvVwhXIhZdnSeCWFp/
	vbsDzquBAVQaXUQL9cf8t3gR8JTwDNwvAnIb8VOcpy41K+NaxG3t/CkaUejBk8LjXAb9OJ88sWb
	xxWWQHvr97JNLhTfkijjiRD/xd+EXI/YWqec++D8ZnMAoEk8pdO3WnhsQ0W6ULeSvcdDqiHHTHj
	vvVbfVtpldLXWycs0Ap3L1CMH5EL17P/msySwiG1yZqyTjMwt+P2l94Z6qaYf3khJLzxeEfV4Nb
	Hj/2qezRHqOnAFbegTPt06gEAIrvAbKMtxwO7RlTauqB1SLZ8RgHa18SsZHHaHpRy/5YCvBIEQk
	/1gmvOuX6a34/ZDsI91iLOXEDAJAbYP9fS7YURIQYPHIOqjLcQuiWbFj7vbd8FD+rBz9HHZNVW/
	gzXkWZBkR2Pzr
X-Received: by 2002:a17:902:fc85:b0:2ef:cf8a:622f with SMTP id d9443c01a7336-2f7722ff482mr229050945ad.17.1798553558616;
        Tue, 29 Dec 2026 06:12:38 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:38 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 1/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 29 Dec 2026 22:12:29 +0800
Message-ID: <20261229141230.1692015-2-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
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

A write fault on a shared mapping moves the initialized size to the end
of the page without zeroing the gap before it.  With 64K clusters, write
4K to a new file, map it 4M, ftruncate() it to 4M and store at 2M: after
a remount, [4K, 64K) holds old disk contents.

Zero the gap first, as a write does, but stop short of a cluster that is
not allocated yet: the fault allocates and zeroes that one itself.

The fault that allocates a cluster does not always zero all of it.  With
clusters larger than a page, a concurrent fault on a later page of the
cluster could move the initialized size over pages that nobody zeroed,
so take the invalidate lock exclusively for such a fault.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 83 ++++++++++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 68 ++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |  5 +--
 3 files changed, 143 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index ab3cf142a005..0e68214b8af4 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1182,13 +1182,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
@@ -1224,11 +1224,25 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	return ret;
 }
 
+static void ntfs_page_mkwrite_unlock(struct address_space *mapping,
+				     bool exclusive)
+{
+	if (exclusive)
+		filemap_invalidate_unlock(mapping);
+	else
+		filemap_invalidate_unlock_shared(mapping);
+}
+
 static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 {
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+	loff_t pos, init_size, limit;
+	unsigned long flags;
+	bool extended = false, exclusive = false;
+	int unallocated;
 	int err;
 	vm_fault_t ret;
 
@@ -1247,16 +1261,75 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+retry:
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
-	filemap_invalidate_lock_shared(mapping);
+	if (exclusive)
+		filemap_invalidate_lock(mapping);
+	else
+		filemap_invalidate_lock_shared(mapping);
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
+	limit = 0;
+	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
+	    pos + PAGE_SIZE > init_size && pos < i_size_read(inode)) {
+		unallocated = ntfs_cluster_unallocated(inode, pos);
+		if (unallocated < 0) {
+			err = unallocated;
+			goto out_unlock;
+		}
+		/* see ntfs_init_size_limit() */
+		limit = unallocated ? round_down(pos, vol->cluster_size) : pos;
+
+		/*
+		 * A fault that allocates a cluster does not zero it if its page
+		 * is the first of the cluster and past the initialized size.  A
+		 * concurrent fault on a later page would then move the
+		 * initialized size over the pages between, so keep it out.
+		 */
+		if (unallocated && vol->cluster_size > PAGE_SIZE && !exclusive) {
+			filemap_invalidate_unlock_shared(mapping);
+			exclusive = true;
+			goto retry;
+		}
+	}
+	if (limit > init_size) {
+		ntfs_page_mkwrite_unlock(mapping, exclusive);
+		/* lowered again meanwhile: let the fault be retried */
+		if (extended) {
+			sb_end_pagefault(inode->i_sb);
+			return VM_FAULT_NOPAGE;
+		}
+		err = ntfs_emergency_state(vol);
+		if (!err)
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+		extended = true;
+		goto retry;
+	}
+
 	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
-	filemap_invalidate_unlock_shared(mapping);
+	ntfs_page_mkwrite_unlock(mapping, exclusive);
 	sb_end_pagefault(inode->i_sb);
 	return ret;
 
+out_unlock:
+	ntfs_page_mkwrite_unlock(mapping, exclusive);
 out_error:
 	sb_end_pagefault(inode->i_sb);
 	return vmf_error(err);
@@ -1295,7 +1368,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, false);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 33b23d66a99b..a6357f675a6d 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2646,11 +2646,48 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
 	return 0;
 }
 
+/*
+ * Is the cluster that holds @pos still without clusters on disk, a hole or a
+ * delayed allocation?  Return 1 if so, 0 if not, or a negative error.
+ */
+int ntfs_cluster_unallocated(struct inode *vi, loff_t pos)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+	struct runlist_element *rl;
+	s64 lcn;
+
+	down_write(&ni->runlist.lock);
+	rl = ntfs_attr_vcn_to_rl(ni, ntfs_bytes_to_cluster(ni->vol, pos), &lcn);
+	up_write(&ni->runlist.lock);
+	if (IS_ERR(rl))
+		return PTR_ERR(rl);
+	return lcn < 0;
+}
+
+/*
+ * How far a write fault may initialize: a fault allocates a cluster and
+ * zeroes it only after the runlist shows it, so no part of an unallocated
+ * cluster may be below the initialized size by then.
+ */
+static loff_t ntfs_init_size_limit(struct inode *vi, loff_t size)
+{
+	struct ntfs_volume *vol = NTFS_I(vi)->vol;
+	int ret;
+
+	if (!ntfs_bytes_to_cluster_off(vol, size))
+		return size;
+
+	ret = ntfs_cluster_unallocated(vi, size);
+	if (ret < 0)
+		return ret;
+	return ret ? round_down(size, vol->cluster_size) : size;
+}
+
 /*
  * The caller must hold @vi's mapping invalidate lock.
  */
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size)
+				   const loff_t new_size, bool fault)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2678,8 +2715,11 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * A fault makes nothing past @new_size visible, and its own
+		 * page holds zeroes, so keep it.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = fault ? new_size :
+			     max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
@@ -2700,12 +2740,28 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 }
 
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				 const loff_t new_size)
+				 const loff_t new_size, bool fault)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A write fault looks at the file without this lock, so a truncate
+	 * may have shrunk it since, or made it resident: don't initialize
+	 * past the end or a resident attribute.
+	 */
+	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
+		loff_t size = new_size;
+
+		/* see ntfs_init_size_limit() */
+		if (fault)
+			size = ntfs_init_size_limit(vi, new_size);
+		if (size < 0)
+			err = size;
+		else
+			err = __ntfs_extend_initialized_size(vi,
+					min(offset, size), size, fault);
+	}
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4246,7 +4302,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846..a18b2afd7c34 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,9 +381,10 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size);
+				   const loff_t new_size, bool fault);
+int ntfs_cluster_unallocated(struct inode *vi, loff_t pos);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool fault);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);
-- 
2.43.0

