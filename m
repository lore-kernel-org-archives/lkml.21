Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653654;
	b=uW9XRoZJmGzMoA11HORlaPyNTS5z89O7dm2o7vyw0IsHNvQELLP+/xqAsvG77mSrhEgK
	 kthoEnPMo4QUEpVLHCpu0YeO6HRBI9EhRPLqdG2zUdIrjUnDTJzqltMyoSWH5BL7RVayB
	 LXjsT3RnVWK5zZwwowpV7lJvyqzVYPL/3Ayh9aN2J4cf4uibp1PuKmLz3lV2WTB9EO2O/
	 t4WHVcmn5lcQAPSjS2yWzecM7sxmw+xX9+OpGH4bdeusP8vR2FAgI8tXXC3z3gpBax/sF
	 Wm5l5+Uyxqf4bKdCsNqzu9xcyizQqVF52/m8PId4vQEeKlp0vKjfessoNsDCTjDkQnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=;
	b=gz7nFjsdCZ7z47I1qYRRLOHUXM6C2nLNdkSRO85MlDIbl529uFjQDuJ/Ms/2YzlwFFVC
	 eMGiTfkLhPYqa9ZakHl6pieiIKaBMwu77UOTkEBwzGd6PZZTuBL/vjQjirjlujO0il2/e
	 udF9qirlw4t/qSWUaECFXBhy35VcBd5SwTZ48RKcpE81jr2Xomn8yp6jxvlFowjJP6+RJ
	 c7VH2+UMWyFjCuszqiHHzdeDb82wkMvOpgrAOoxE35Fcjljev9fsVUTWEEssFyUcVN41t
	 knKOfUngD6x/hyLtPM2aENf8rTYGqYwyT1s+xTEbJLu04NQwQhTSVbPjoosHrTPj0Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=El7QomFm;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A126606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A126606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=El7QomFm
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5276e8e301so276468366b.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796653653; x=1797258453; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=;
        b=El7QomFmZtw9VZXdhBVjD04czXPRWrwBhZnKwUAb0ayOCHtEotfar2C7qQSnln/6fm
         F3CUPgU/0Vp9Lf/MUAzer+WJjal43uikZLBjTbZTYkpczISThFM71Gpkwt3WHEVZiLrO
         NzPv7WBYJvDTOuULxGrBGtGynaGR6LI2hGXOTiPEzXGM9nL7DvWQGZLOPGFZzw9uQ810
         S48LFYqFAtWsh9QC3JCB/Pya9jTB3C+NTVlLxw9mJfyPHgpsd6tpDw8wIU29L1wE/I3J
         QZVCMGGHCZxtT7PUJZ55Knyc+y8PK2BaLxtvmLhR4M0Dydpko2+HA83z2wxUsU3ZdnJW
         pgYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653653; x=1797258453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9Ui6ciK2igcmykDa6wSyZGGKJeSKK6/MK+L+nCt9cs=;
        b=mOtUo+eTQXQIqOe0L/h/LsmLeb/Z1RYzgDWV3O4DxEsilnjsKBR6uaru+tfnHDaG0v
         jj4/as8Q4qJoab3ivCWVK8Ahvb0b1oYZU+iMPsCczNrWjXY72pDN0j7DDzZxgnnYmTzH
         DDJ8ZHgJD4XAoJd+q5LrQEbpvAVagf2VW0zGPCpO41IbS/vxhfeoUd4Ab3G5i0jKh3N3
         IGnuR1gqoakeZy2SH86WZw43p6oYKwWDllvsQ7Fbvv8UsZu2nx3JNnF07+CqAfZAYJlg
         lsHcVZP+DuTDPDs4f5sQ8Qh+0kADEwcwnIQ7K8UwSOxY6iLRqw59KbIZzx47jcip0XXI
         2lsg==
X-Forwarded-Encrypted: i=1; AL+hErHe9P/p3Y+ZwsV0zrmTxaClmUpcvG/KrvN4JuscUvhQBM7uccnpYyiYAgYoTfeYOcHwek5pFeN0So+tOsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EA/T6DwPq9XfuV17MR0i+y+y6WdSdowlCtC6uCHHdIADWb+a2
	2M5SChnE1ctP/l4SBGyTkhSoPCe6TgLIeq2O4aPfNCsCJMkH8lGd2sKEOyGcFpdOf264wzAL7M3
	ELZLvxFBM9JoCUdfDYwvhE4Be9MyALg==
X-Received: from ejeck20-n2.prod.google.com ([2002:a17:907:e1d4:20b0:c55:7279:ea82])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c52622084famr634455366b.25.1796653652567;
 Mon, 07 Dec 2026 06:27:32 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:21 +0000
In-Reply-To: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207142723.4099745-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207142723.4099745-4-jprusakowski@google.com>
Subject: [PATCH 3/5] f2fs: commit the blocks that a direct write reserved when
 it completes
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Prepare for direct writes that only reserve in-flight blocks when the
blocks are mapped, and that update the node blocks once the data was
written.

Such a write keeps the blocks that it reserved in a list of extents,
which is found by its iocb when the I/O has completed.
f2fs_dio_write_end_io() calls f2fs_finish_dio_write() then: under
f2fs_lock_commit(), it makes the node blocks refer to the blocks that
were written, and makes them valid in place of the old blocks. It gives
up the other blocks, and those that were truncated in the meantime.

This sleeps, so it must not run in interrupt context. It doesn't: iomap
completes a write in process context if it failed, and if it got an
unwritten mapping, which is how the reserved blocks are going to be
mapped.

No direct write reserves blocks yet, so nothing changes.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c  | 115 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/f2fs/f2fs.h  |  26 +++++++++++
 fs/f2fs/file.c  |  18 +++++++-
 fs/f2fs/super.c |   3 ++
 4 files changed, 161 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 6a9d68b7ba7b..12d562cfb5b0 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -1983,6 +1983,121 @@ static int __allocate_data_block(struct dnode_of_data *dn, int seg_type)
 	return 0;
 }
 
+/*
+ * Make the node blocks of @inode refer to the @len in-flight blocks from
+ * @blkaddr on, which were written for the file offset @fofs on, and make them
+ * valid in place of the old blocks. A block that was truncated in the
+ * meantime is given up instead, and so are the remaining blocks if a node
+ * block can't be read. The caller holds f2fs_lock_commit().
+ */
+static int f2fs_commit_inflight_blocks(struct inode *inode, pgoff_t fofs,
+					block_t blkaddr, unsigned int len)
+{
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	struct dnode_of_data dn;
+	unsigned int n, i;
+	int err = 0;
+
+	while (len) {
+		set_new_dnode(&dn, inode, NULL, NULL, 0);
+		err = f2fs_get_dnode_of_data(&dn, fofs, LOOKUP_NODE);
+		if (err == -ENOENT) {
+			pgoff_t next = f2fs_get_next_block_offset(&dn, fofs);
+
+			/* The blocks of the node block were truncated. */
+			n = min_t(pgoff_t, len, next - fofs);
+			for (i = 0; i < n; i++)
+				f2fs_abort_inflight_block(sbi, blkaddr + i);
+			err = 0;
+			goto next;
+		} else if (err) {
+			break;
+		}
+
+		n = min_t(unsigned int, len,
+			ADDRS_PER_PAGE(dn.node_entry, inode) - dn.ofs_in_node);
+
+		for (i = 0; i < n; i++, dn.ofs_in_node++) {
+			block_t old_blkaddr = f2fs_data_blkaddr(&dn);
+
+			if (old_blkaddr == NULL_ADDR) {
+				f2fs_abort_inflight_block(sbi, blkaddr + i);
+				continue;
+			}
+			f2fs_commit_inflight_block(sbi, old_blkaddr,
+								blkaddr + i);
+			f2fs_update_data_blkaddr(&dn, blkaddr + i);
+		}
+		f2fs_put_dnode(&dn);
+next:
+		fofs += n;
+		blkaddr += n;
+		len -= n;
+	}
+
+	for (i = 0; i < len; i++)
+		f2fs_abort_inflight_block(sbi, blkaddr + i);
+
+	return err;
+}
+
+/*
+ * A direct write has completed, @written bytes of it successfully: commit the
+ * blocks it reserved that were written, and give up the others. Their node
+ * blocks either still refer to the old blocks, or to NEW_ADDR.
+ */
+int f2fs_finish_dio_write(struct inode *inode, struct kiocb *iocb,
+							ssize_t written)
+{
+	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
+	struct f2fs_dio_write *dw = NULL, *cur;
+	struct f2fs_dio_extent *ext, *tmp;
+	pgoff_t end = 0;
+	bool committed = false;
+	int err = 0;
+
+	spin_lock(&sbi->dio_write_lock);
+	hash_for_each_possible(sbi->dio_writes, cur, node,
+						(unsigned long)iocb) {
+		if (cur->iocb == iocb) {
+			dw = cur;
+			hash_del(&dw->node);
+			break;
+		}
+	}
+	spin_unlock(&sbi->dio_write_lock);
+
+	if (!dw)
+		return 0;
+
+	if (written > 0)
+		end = F2FS_BYTES_TO_BLK(sbi, iocb->ki_pos + written);
+
+	f2fs_lock_commit(sbi);
+	list_for_each_entry_safe(ext, tmp, &dw->extents, list) {
+		unsigned int len = 0, i;
+
+		if (!err && ext->fofs < end) {
+			len = min_t(pgoff_t, ext->len, end - ext->fofs);
+			err = f2fs_commit_inflight_blocks(inode, ext->fofs,
+							ext->blkaddr, len);
+			committed = true;
+		}
+		for (i = len; i < ext->len; i++)
+			f2fs_abort_inflight_block(sbi, ext->blkaddr + i);
+
+		list_del(&ext->list);
+		kfree(ext);
+	}
+	f2fs_unlock_commit(sbi);
+
+	if (committed)
+		set_inode_flag(inode, FI_APPEND_WRITE);
+
+	kfree(dw);
+	return err;
+}
+
 static void f2fs_map_lock(struct f2fs_sb_info *sbi,
 				struct f2fs_lock_context *lc,
 				int flag)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index db289ff67977..4331d460f475 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -25,6 +25,7 @@
 #include <linux/quotaops.h>
 #include <linux/part_stat.h>
 #include <linux/rw_hint.h>
+#include <linux/hashtable.h>
 
 #include <linux/fscrypt.h>
 #include <linux/fsverity.h>
@@ -830,6 +831,25 @@ struct extent_tree_info {
 #define F2FS_MAP_FLAGS		(F2FS_MAP_NEW | F2FS_MAP_MAPPED |\
 				F2FS_MAP_DELALLOC)
 
+/*
+ * The node blocks don't refer to the blocks allocated by a direct write until
+ * the data was written to them. f2fs_map_blocks() only reserves the blocks,
+ * and keeps them here until f2fs_finish_dio_write() makes those that were
+ * written valid, and gives up the rest, when the I/O has completed.
+ */
+struct f2fs_dio_extent {
+	struct list_head list;
+	pgoff_t fofs;			/* start file offset in blocks */
+	block_t blkaddr;		/* start block address */
+	unsigned int len;		/* number of blocks */
+};
+
+struct f2fs_dio_write {
+	struct hlist_node node;		/* in sbi->dio_writes */
+	struct kiocb *iocb;
+	struct list_head extents;	/* in ascending file offset order */
+};
+
 struct f2fs_map_blocks {
 	struct block_device *m_bdev;	/* for multi-device dio */
 	block_t m_pblk;
@@ -1869,6 +1889,10 @@ struct f2fs_sb_info {
 	spinlock_t inode_lock[NR_INODE_TYPE];	/* for dirty inode list lock */
 	struct mutex flush_lock;		/* for flush exclusion */
 
+	/* direct writes with reserved blocks, see struct f2fs_dio_write */
+	spinlock_t dio_write_lock;
+	DECLARE_HASHTABLE(dio_writes, 6);
+
 	/* for extent tree cache */
 	struct extent_tree_info extent_tree[NR_EXTENT_CACHES];
 	atomic64_t allocated_data_blocks;	/* for block age extent_cache */
@@ -4562,6 +4586,8 @@ void f2fs_write_failed(struct inode *inode, loff_t to);
 void f2fs_invalidate_folio(struct folio *folio, size_t offset, size_t length);
 bool f2fs_release_folio(struct folio *folio, gfp_t wait);
 bool f2fs_overwrite_io(struct inode *inode, loff_t pos, size_t len);
+int f2fs_finish_dio_write(struct inode *inode, struct kiocb *iocb,
+			ssize_t written);
 void f2fs_clear_page_cache_dirty_tag(struct folio *folio);
 int f2fs_init_post_read_processing(void);
 void f2fs_destroy_post_read_processing(void);
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index d624ed10c464..17749b6c0384 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5842,6 +5842,19 @@ static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 	loff_t end = iocb->ki_pos + size;
 	loff_t old_size = i_size_read(inode);
 
+	/*
+	 * Make the node blocks refer to the blocks that the write reserved, now
+	 * that they were written, or give them up if the write failed. A write
+	 * with reserved blocks is never completed in interrupt context: either
+	 * it failed, or it got an unwritten mapping for them.
+	 */
+	if (error || (flags & IOMAP_DIO_UNWRITTEN)) {
+		int err = f2fs_finish_dio_write(inode, iocb, error ? 0 : size);
+
+		if (!error)
+			error = err;
+	}
+
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
 	if (error)
 		return error;
@@ -5990,8 +6003,11 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
 			ret = 0;
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
+			/* f2fs_dio_write_end_io() is not called. */
+			f2fs_finish_dio_write(inode, iocb, 0);
 			dec_cache_count(sbi, F2FS_DIO_WRITE);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 659b646284b9..dba5ee86db4c 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4597,6 +4597,9 @@ static void init_sb_info(struct f2fs_sb_info *sbi)
 	sbi->dirty_device = 0;
 	spin_lock_init(&sbi->dev_lock);
 
+	spin_lock_init(&sbi->dio_write_lock);
+	hash_init(sbi->dio_writes);
+
 	init_f2fs_rwsem(&sbi->sb_lock);
 	init_f2fs_rwsem(&sbi->pin_sem);
 }
-- 
2.56.1.915.g69d5ec7298-goog

