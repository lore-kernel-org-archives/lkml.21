Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653653;
	b=pWKT0k4ht7kBlSoyrKuCq6UScdDEYhOfickpoamb8i7XW2t6y5X9HzfpdMXasEBMQybI
	 7KxzZwnAV/Z1qkZN0pwJEWA7x0yB45TSlT4lnHQ3aKMw0s9jKQod+TBEiGbgKSJPdx2Y5
	 tM8NtyKOTolvDBrjNxJW+CWwtHnw0dEh7x2gUe1tR6dFSBtVYIsBPF36ylXLQX4ucsYHQ
	 cKv+Bhx30m2tFnUf3u70XOx70QT9RDqP4vN+1nD2awPuztNsMkwLipUav35EvdXuII9P+
	 cK+BS6x8gzIjx1wEBd+kEGS7cgtbZsrv0SIc1TUzo9TBTPk8ZJZynKHj0m+K4Jv/kbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=;
	b=DkaMbc7sV3cxESawd5UFvGpPTuSHwDvgd1jTIyvLjJlrhAbpw2qXRnwhFtKb+FcDspDx
	 D1sGvJve39zl2eM3MMuxoKUynKYg3f9P2xH4oJFeYilUhP/s7O/6Rdx7nRX9lZsJ1Zg2N
	 +RWUebZ4byY2i1oH3cRMSL1BnY8pdINHgy5Z0O4wOoOSGpkhbTJFGUfP533/lDq5ofG9A
	 +pUqs9Xh48slPLt6tIe2k+SBPEZrw8u2ael+EPfRSb9OO+ExFHAd/vzeeBMJta0Vw2D+y
	 QhyWx2V3v2OURfDkWV7sKwzg2p1wqyz1UuNM18YdzqTA4o1TRXiI6Su4mplEyrt3edg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kdn038m0;
	arc=none smtp.remote-ip=209.85.208.72
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097EB606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kdn038m0
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6babdfe377cso2817139a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796653651; x=1797258451; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=;
        b=kdn038m0LdTSNPyIxFBffV2pbVqpo1FK94pnsofUZYX2McrGhF9m/RWjezt4igBP9u
         Y/GbneJmnhcvtoLWwP/swXpSzbNbHVAt+ZXtzzofuhwJRGQX4scEVzsAjfZFPR6piw+/
         IoR8//WYwLJiEFprFsLGlgoa9KruK8stoLWQafCdT5WxhcNROaKBn2XKtntZoCQ3jF0z
         e+wK3PHHUl3lbQWadPZ8icQVPcXm45wX2tajXFXY9O5eY9zo9EHlYYfvpz5h2WTOg94B
         Fprl3qFVHjXTqQyMTa9m/5v8e5FKaRmVijzbvBxB+5gGI1dVtC4oa8MXE73yyDxn+Yqi
         AAgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653651; x=1797258451;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvUwa/IbH7VZ8Pycvd3WVbTlvnQ+d8ipuAWck+speCU=;
        b=kqlT0TK9RsN41bl+nGh3HgKUU4nHIkEciA6b31zv+eMt3KKWs2Nf/nEPLYubIoKLj+
         wi29kkRGvTDHnBDbjZEQsX60PACueMvxn/u+Q+OqQTFMmkJY2uJO/qDZq5qKwQXL3VuS
         Q1sNwwwSHU7LIG4Cmjz6giIZUE/XapNV+OG8j7UU/huR2MAJNGp0AuS8I5Ic+EjJavLW
         DnWfPeJ9B2wXeQ+bbJidSb59a++WGNGsD5Akz7XQaNh20KIgry6fUD7Icll266OQ6D4T
         F/i/nGJPsbaBeCMgbFcKmSmTnjwH5NJiwGFS7VceDw5B4GpJ8qQ1J7ANfKXIzoQPGS+E
         X4tA==
X-Forwarded-Encrypted: i=1; AL+hErEq2PqFXDwKrzZ53E1btR1wvIdUxbaWx6vVSD3etFZGlL9nXLHsrZrFUxtfE7TU/iGBFQeo5ZMcx1MBqjI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjlTcQtRw8e3j5dIJZmU1apKSgeBIUGBxiQ8jwi6psGWKfR1HB
	4sB9y8K/sJVy2OB262rxMViaHrcFUo9IN/oNLvmXWc0qd4dTMgSZS1soJ8cwLfDXKtM/9DfEisO
	tcGBc4XnY0l9fthCvyzkdwaH4Rn+hAA==
X-Received: from edcps7.prod.google.com ([2002:a05:6402:c207:b0:6b8:91b6:d640])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4594:b0:6bb:579a:c53f with SMTP id 4fb4d7f45d1cf-6bcc1641b23mr4990288a12.18.1796653651199;
 Mon, 07 Dec 2026 06:27:31 -0800 (PST)
Date: Mon,  7 Dec 2026 14:27:19 +0000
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
Message-ID: <20261207142723.4099745-2-jprusakowski@google.com>
Subject: [PATCH 1/5] f2fs: add in-flight blocks to the segment manager
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When data is written out of place, f2fs_allocate_data_block() makes the
new block valid in SIT and invalidates the old one, and the caller makes
the node block refer to the new block, all before the data is written. If
the write then fails, or if a checkpoint is written and the system goes
down before the data reached the device, the file refers to a block that
was never written, and exposes its stale content.

To be able to update the node block only once the data was written, add
in-flight blocks. f2fs_reserve_data_block() allocates a block in a
current segment like f2fs_allocate_data_block() does, but it doesn't
update SIT, and it doesn't invalidate the old block. The block is only
tracked in memory, in a bitmap per segment that keeps SSR and the discard
away from it. Once the data was written, f2fs_commit_inflight_block()
makes the block valid in place of the old block. Otherwise
f2fs_abort_inflight_block() gives it up. A checkpoint doesn't know about
the in-flight blocks, so after a sudden power-off they are simply free
blocks.

A block is reserved under f2fs_lock_op(). It can't be committed under it
when the I/O has completed, though: a task may wait for I/O while it
holds f2fs_lock_op(), so a checkpoint that waits for this task would
block the I/O completion, and with it the task, forever. Add
f2fs_lock_commit() for that. It takes node_change and node_write for
read, like the block reservation of buffered writes and the quota writes
do, which excludes the commit from the point where the checkpoint makes
sure that no inode metadata, and no node block, is dirty anymore.

Nothing uses the in-flight blocks yet, and the next patch keeps the
segments that have them from being freed.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/checkpoint.c |  21 +++++
 fs/f2fs/f2fs.h       |   8 ++
 fs/f2fs/segment.c    | 197 ++++++++++++++++++++++++++++++++++++++++++-
 fs/f2fs/segment.h    |  27 ++++++
 4 files changed, 250 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index a8c98a2acc53..42c70b0c8d06 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -218,6 +218,27 @@ void f2fs_unlock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc)
 	f2fs_up_read_trace(&sbi->cp_rwsem, lc);
 }
 
+/*
+ * A block address that is updated when the I/O to the new block has completed
+ * can't be updated under f2fs_lock_op(): a task may hold it while it waits for
+ * that I/O, e.g. for the writeback of a folio, and a checkpoint that waits for
+ * this task then blocks f2fs_lock_op() in the I/O completion. Such updates are
+ * excluded from the checkpoint like quota writes and the block reservation of
+ * buffered writes are instead: from the point where block_operations() makes
+ * sure that no inode metadata, and then no node block, is dirty anymore.
+ */
+void f2fs_lock_commit(struct f2fs_sb_info *sbi)
+{
+	f2fs_down_read(&sbi->node_change);
+	f2fs_down_read(&sbi->node_write);
+}
+
+void f2fs_unlock_commit(struct f2fs_sb_info *sbi)
+{
+	f2fs_up_read(&sbi->node_write);
+	f2fs_up_read(&sbi->node_change);
+}
+
 static inline void f2fs_lock_all(struct f2fs_sb_info *sbi)
 {
 	f2fs_down_write(&sbi->cp_rwsem);
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869e..66d448627cb3 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -4363,6 +4363,12 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 			block_t old_blkaddr, block_t *new_blkaddr,
 			struct f2fs_summary *sum, int type,
 			struct f2fs_io_info *fio);
+int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
+			struct f2fs_summary *sum, int type,
+			struct f2fs_io_info *fio);
+void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
+			block_t new_blkaddr);
+void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr);
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt);
 void f2fs_folio_wait_writeback(struct folio *folio, bool ordered, bool locked);
@@ -4428,6 +4434,8 @@ static inline bool f2fs_need_rand_seg_blk(struct f2fs_sb_info *sbi,
 void f2fs_lock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
 int f2fs_trylock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
 void f2fs_unlock_op(struct f2fs_sb_info *sbi, struct f2fs_lock_context *lc);
+void f2fs_lock_commit(struct f2fs_sb_info *sbi);
+void f2fs_unlock_commit(struct f2fs_sb_info *sbi);
 void f2fs_stop_checkpoint(struct f2fs_sb_info *sbi, bool end_io,
 							unsigned char reason);
 void f2fs_flush_ckpt_thread(struct f2fs_sb_info *sbi);
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 60b5316d40e2..f967947568e9 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -2744,6 +2744,125 @@ void f2fs_invalidate_blocks(struct f2fs_sb_info *sbi, block_t addr,
 	up_write(&sit_i->sentry_lock);
 }
 
+/*
+ * In-flight blocks: blocks that were allocated in a current segment to write
+ * data to, but that only become valid once the write has completed, so that a
+ * node block never refers to a block that was not written. Until then, they
+ * are only tracked in memory: a checkpoint doesn't know about them, so they
+ * are just free blocks after a sudden power-off.
+ *
+ * They are protected by sentry_lock. They are allocated with f2fs_lock_op()
+ * held, and become valid or are given up with f2fs_lock_op() or
+ * f2fs_lock_commit() held, so that they don't change while a checkpoint
+ * flushes SIT and frees the segments without valid blocks.
+ */
+static void __set_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr,
+					struct f2fs_inflight_seg **new)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	unsigned int segno = GET_SEGNO(sbi, blkaddr);
+	unsigned int offset = GET_BLKOFF_FROM_SEG0(sbi, blkaddr);
+	struct seg_entry *se = get_seg_entry(sbi, segno);
+	struct f2fs_inflight_seg *ifs;
+
+	ifs = xa_load(&sit_i->inflight_segs, segno);
+	if (!ifs) {
+		/* It is only missing if the current segment just changed. */
+		ifs = *new;
+		if (!ifs)
+			ifs = kzalloc_obj(*ifs, GFP_NOFS | __GFP_NOFAIL);
+		*new = NULL;
+		xa_store(&sit_i->inflight_segs, segno, ifs,
+					GFP_NOFS | __GFP_NOFAIL);
+	}
+
+	if (unlikely(f2fs_test_and_set_bit(offset, (char *)ifs->map))) {
+		f2fs_err(sbi, "In-flight bitmap was wrongly set, blk:%u",
+								blkaddr);
+		f2fs_bug_on(sbi, 1);
+		return;
+	}
+	ifs->count++;
+
+	/* Don't discard the block while it is being written. */
+	if (f2fs_block_unit_discard(sbi) &&
+			!f2fs_test_and_set_bit(offset, se->discard_map))
+		sbi->discard_blks--;
+}
+
+static void __clear_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr,
+								bool valid)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+	unsigned int segno = GET_SEGNO(sbi, blkaddr);
+	unsigned int offset = GET_BLKOFF_FROM_SEG0(sbi, blkaddr);
+	struct seg_entry *se = get_seg_entry(sbi, segno);
+	struct f2fs_inflight_seg *ifs;
+
+	ifs = xa_load(&sit_i->inflight_segs, segno);
+	if (unlikely(!ifs ||
+			!f2fs_test_and_clear_bit(offset, (char *)ifs->map))) {
+		f2fs_err(sbi, "In-flight bitmap was wrongly cleared, blk:%u",
+								blkaddr);
+		f2fs_bug_on(sbi, 1);
+		return;
+	}
+
+	if (!--ifs->count) {
+		xa_erase(&sit_i->inflight_segs, segno);
+		kfree_rcu(ifs, rcu);
+	}
+
+	/* The block is free again, and it may have been written. */
+	if (!valid && f2fs_block_unit_discard(sbi) &&
+			f2fs_test_and_clear_bit(offset, se->discard_map))
+		sbi->discard_blks++;
+}
+
+/*
+ * The in-flight block @new_blkaddr was written: make it valid in place of
+ * @old_blkaddr. The caller holds f2fs_lock_commit() or f2fs_lock_op(), and
+ * updates the node block.
+ */
+void f2fs_commit_inflight_block(struct f2fs_sb_info *sbi, block_t old_blkaddr,
+							block_t new_blkaddr)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+
+	if (GET_SEGNO(sbi, old_blkaddr) != NULL_SEGNO)
+		f2fs_invalidate_internal_cache(sbi, old_blkaddr, 1);
+
+	down_write(&sit_i->sentry_lock);
+
+	__clear_inflight_block(sbi, new_blkaddr, true);
+
+	update_segment_mtime(sbi, old_blkaddr, 0);
+	update_segment_mtime(sbi, new_blkaddr, 0);
+
+	update_sit_entry(sbi, new_blkaddr, 1);
+	update_sit_entry(sbi, old_blkaddr, -1);
+
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, old_blkaddr));
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, new_blkaddr));
+
+	up_write(&sit_i->sentry_lock);
+}
+
+/*
+ * Give up the in-flight block @blkaddr, e.g. because it failed to be written.
+ * No node block refers to it, so it is simply free again. The caller holds
+ * f2fs_lock_commit() or f2fs_lock_op().
+ */
+void f2fs_abort_inflight_block(struct f2fs_sb_info *sbi, block_t blkaddr)
+{
+	struct sit_info *sit_i = SIT_I(sbi);
+
+	down_write(&sit_i->sentry_lock);
+	__clear_inflight_block(sbi, blkaddr, false);
+	locate_dirty_segment(sbi, GET_SEGNO(sbi, blkaddr));
+	up_write(&sit_i->sentry_lock);
+}
+
 void f2fs_reserve_device_alias(struct f2fs_sb_info *sbi, block_t addr,
 				unsigned int len)
 {
@@ -3199,10 +3318,16 @@ static int __next_free_blkoff(struct f2fs_sb_info *sbi,
 	unsigned long *target_map = SIT_I(sbi)->tmp_map;
 	unsigned long *ckpt_map = (unsigned long *)se->ckpt_valid_map;
 	unsigned long *cur_map = (unsigned long *)se->cur_valid_map;
+	struct f2fs_inflight_seg *ifs;
 	int i;
 
-	for (i = 0; i < entries; i++)
+	ifs = xa_load(&SIT_I(sbi)->inflight_segs, segno);
+
+	for (i = 0; i < entries; i++) {
 		target_map[i] = ckpt_map[i] | cur_map[i];
+		if (ifs)
+			target_map[i] |= ifs->map[i];
+	}
 
 	return __find_rev_next_zero_bit(target_map, BLKS_PER_SEG(sbi), start);
 }
@@ -3977,19 +4102,28 @@ static void f2fs_randomize_chunk(struct f2fs_sb_info *sbi,
 		get_random_u32_inclusive(1, sbi->max_fragment_hole);
 }
 
-int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
+static int __f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 		block_t old_blkaddr, block_t *new_blkaddr,
 		struct f2fs_summary *sum, int type,
-		struct f2fs_io_info *fio)
+		struct f2fs_io_info *fio, bool inflight)
 {
 	struct sit_info *sit_i = SIT_I(sbi);
 	struct curseg_info *curseg = CURSEG_I(sbi, type);
 	unsigned long long old_mtime;
 	bool from_gc = (type == CURSEG_ALL_DATA_ATGC);
 	struct seg_entry *se = NULL;
+	struct f2fs_inflight_seg *new_ifs = NULL;
+	block_t inflight_blkaddr = NULL_ADDR;
 	bool segment_full = false;
 	int ret = 0;
 
+	/*
+	 * Don't fail the write for it, and preferably don't allocate it with
+	 * the locks held: do it here if the current segment needs it.
+	 */
+	if (inflight && !f2fs_inflight_blocks(sbi, READ_ONCE(curseg->segno)))
+		new_ifs = kzalloc_obj(*new_ifs, GFP_NOFS | __GFP_NOFAIL);
+
 	f2fs_down_read(&SM_I(sbi)->curseg_lock);
 
 	mutex_lock(&curseg->curseg_mutex);
@@ -4024,6 +4158,16 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 		segment_full = true;
 	stat_inc_block_count(sbi, curseg);
 
+	if (inflight) {
+		/*
+		 * SIT is updated by f2fs_commit_inflight_block() once the
+		 * block was written. SSR must not reuse it until then.
+		 */
+		__set_inflight_block(sbi, *new_blkaddr, &new_ifs);
+		inflight_blkaddr = *new_blkaddr;
+		goto skip_sit_update;
+	}
+
 	if (from_gc) {
 		old_mtime = get_segment_mtime(sbi, old_blkaddr);
 	} else {
@@ -4039,6 +4183,8 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 	update_sit_entry(sbi, *new_blkaddr, 1);
 	update_sit_entry(sbi, old_blkaddr, -1);
 
+skip_sit_update:
+
 	/*
 	 * If the current segment is full, flush it out and replace it with a
 	 * new segment.
@@ -4104,16 +4250,46 @@ int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
 
 	mutex_unlock(&curseg->curseg_mutex);
 	f2fs_up_read(&SM_I(sbi)->curseg_lock);
+	kfree(new_ifs);
 	return 0;
 
 out_err:
+	/* The block is not returned, so nobody would commit or abort it. */
+	if (inflight_blkaddr != NULL_ADDR) {
+		__clear_inflight_block(sbi, inflight_blkaddr, false);
+		locate_dirty_segment(sbi, GET_SEGNO(sbi, inflight_blkaddr));
+	}
 	*new_blkaddr = NULL_ADDR;
 	up_write(&sit_i->sentry_lock);
 	mutex_unlock(&curseg->curseg_mutex);
 	f2fs_up_read(&SM_I(sbi)->curseg_lock);
+	kfree(new_ifs);
 	return ret;
 }
 
+int f2fs_allocate_data_block(struct f2fs_sb_info *sbi,
+		block_t old_blkaddr, block_t *new_blkaddr,
+		struct f2fs_summary *sum, int type,
+		struct f2fs_io_info *fio)
+{
+	return __f2fs_allocate_data_block(sbi, old_blkaddr, new_blkaddr,
+						sum, type, fio, false);
+}
+
+/*
+ * Allocate a block to write data to, like f2fs_allocate_data_block(), but
+ * only as an in-flight block: SIT is not updated, and the old block, if any,
+ * stays valid. Once the block was written, it is either made valid with
+ * f2fs_commit_inflight_block(), and the node block is updated, or it is given
+ * up with f2fs_abort_inflight_block(). The caller holds f2fs_lock_op().
+ */
+int f2fs_reserve_data_block(struct f2fs_sb_info *sbi, block_t *new_blkaddr,
+		struct f2fs_summary *sum, int type, struct f2fs_io_info *fio)
+{
+	return __f2fs_allocate_data_block(sbi, NULL_ADDR, new_blkaddr,
+						sum, type, fio, true);
+}
+
 void f2fs_update_device_state(struct f2fs_sb_info *sbi, nid_t ino,
 					block_t blkaddr, unsigned int blkcnt)
 {
@@ -5122,6 +5298,7 @@ static int build_sit_info(struct f2fs_sb_info *sbi)
 	sit_i->elapsed_time = le64_to_cpu(sbi->ckpt->elapsed_time);
 	sit_i->mounted_time = ktime_get_boottime_seconds();
 	init_rwsem(&sit_i->sentry_lock);
+	xa_init(&sit_i->inflight_segs);
 	return 0;
 }
 
@@ -6056,6 +6233,20 @@ static void destroy_sit_info(struct f2fs_sb_info *sbi)
 	if (!sit_i)
 		return;
 
+	/* All writes have completed, so no block should be in-flight. */
+	if (!xa_empty(&sit_i->inflight_segs)) {
+		struct f2fs_inflight_seg *ifs;
+		unsigned long segno;
+
+		xa_for_each(&sit_i->inflight_segs, segno, ifs) {
+			f2fs_err(sbi, "segment %lu still has %u in-flight blocks",
+							segno, ifs->count);
+			kfree(ifs);
+		}
+		xa_destroy(&sit_i->inflight_segs);
+		f2fs_bug_on(sbi, 1);
+	}
+
 	if (sit_i->sentries)
 		kvfree(sit_i->bitmap);
 	kfree(sit_i->tmp_map);
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index 918bc4452ad0..c33e420f3ff0 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -208,6 +208,17 @@ struct sec_entry {
 	unsigned int ckpt_valid_blocks; /* # of valid blocks last cp in a section */
 };
 
+/*
+ * Blocks of a segment that are being written, but that are not valid yet:
+ * they are not referenced by a node block and not valid in SIT until the
+ * write has completed, see f2fs_reserve_data_block().
+ */
+struct f2fs_inflight_seg {
+	struct rcu_head rcu;
+	unsigned int count;		/* # of in-flight blocks */
+	unsigned long map[SIT_VBLOCK_MAP_SIZE / sizeof(unsigned long)];
+};
+
 #define MAX_SKIP_GC_COUNT			16
 
 struct revoke_entry {
@@ -235,6 +246,7 @@ struct sit_info {
 	struct rw_semaphore sentry_lock;	/* to protect SIT cache */
 	struct seg_entry *sentries;		/* SIT segment-level cache */
 	struct sec_entry *sec_entries;		/* SIT section-level cache */
+	struct xarray inflight_segs;		/* segments w/ in-flight blocks */
 
 	/* for cost-benefit algorithm in cleaning procedure */
 	unsigned long long elapsed_time;	/* elapsed time after mount */
@@ -368,6 +380,21 @@ static inline unsigned int get_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		return get_seg_entry(sbi, segno)->ckpt_valid_blocks;
 }
 
+/* # of blocks of the segment that are being written */
+static inline unsigned int f2fs_inflight_blocks(struct f2fs_sb_info *sbi,
+						unsigned int segno)
+{
+	struct f2fs_inflight_seg *ifs;
+	unsigned int count;
+
+	rcu_read_lock();
+	ifs = xa_load(&SIT_I(sbi)->inflight_segs, segno);
+	count = ifs ? READ_ONCE(ifs->count) : 0;
+	rcu_read_unlock();
+
+	return count;
+}
+
 static inline void set_ckpt_valid_blocks(struct f2fs_sb_info *sbi,
 		unsigned int segno)
 {
-- 
2.56.1.915.g69d5ec7298-goog

