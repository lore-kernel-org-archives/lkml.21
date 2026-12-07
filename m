Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654218;
	b=pjZj9SYqGOg7weqUDOjnXsEBfM9yIjOQb5WlOWiFFOD3CpgePriR7xeOsCn5tqn7D+Ek
	 1anetyaeFfCpiJ51+/8cAlFEmsTJJwwaRrDXi9sjNKny61kwrtns80wsagll/EPp6CqV+
	 roa9YLPoTjTmWdQJME/O1ZUSNyxqenSeL/BQU5S3W615SBWqhRfFc7hG6sZldZDnvFUqK
	 8TdznGIuuJuqKDnKQB7JD5kWLin0VQ5k9GgG8MMUSDW9M0jNSVgZwaCUwnch3fu8gU03b
	 uVuhwyK9SaqHgYD3fxzi9l2bX0udMUV8ETo/Cgp6I3pirN6xaQHdc3tGZsHNnJHiQ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=;
	b=AojlpEx1J4cKpHRFeag8wYIjYtAx0ej/V6GA6lT9cBnovaW6mSccxljkBQHj+abGSOeq
	 c5iYV9+NjV6DeXESc0BbASej0QJjBIZGD8JyzW+RGTt0qBqkLnKUtJgUWlQ9ySrvplxPY
	 wo1NwiVtgUpGInM+zcwLaYhp9QH8pi7WS6tdkEucpnGW88PHeyQNqBarC5k4IZunq+Zqp
	 0aZHOhTiCvXS4KbTZSTe/p5GcBl12A+Y6vkj3s98VcgoT+omiK76v8TPeTvXw9sSOd4ux
	 VHGHhjx2fSEiixNrlk5fO1d8/9fXrumqh2UqvOql9wPLWJq/ysLo9o3IfDKmhEukJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dvGl5WNE;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B819606A68C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B819606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dvGl5WNE
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c505ee610feso300142866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654217; x=1797259017; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=;
        b=dvGl5WNEVRWQ1sheXfJKymtT3xXBAso/IQBUPzugOOnK9uFDlOIe60czXqObeiv4KJ
         WYy6Z3uDkUe8dKZq7cmCf+3CDOVZcld0f59aI0mGj5wFsTaHeFo8Ej5K6xikggTaSgH+
         w47qLJKXT1NFb9R8rmdZ9SAEJmzuEqLRu97llBCkDYDfTFESqSai7NImiH/JDdug/V+K
         /AptzYGUSyHZZ00ZR8w5DQLjAyz/Em9GoRcDWYSiZ2qrRqRJg/JeHXjscBZ5izFcrSyq
         tqqzNcbYluli7pWL1t96s3ulxegPHEgFrYbD+Pm7ADqz4q6ageX0OZuuo9IDT6I9tABX
         dZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654217; x=1797259017;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nQ53Kr5CYeec1gqGtIPGZPe9Y/+n0+rh+fE3S7tF/I=;
        b=2loxca7x0fQqdkrnlmdaAzooDbI9woVMflmCHqKkKOSIIlsxCsOZDiRppnoi0jYraG
         khoxomXoUIgc6HdH13tQT/LQho9x2tM4SvTxp4oYf0adK5NFOqE845xwTzphQVg5o1nd
         kEmtQBeyYjT7wtyY+pZWp4OIYbEmRxP/5TzjcPAE0avkDt2Rg0p3/5uPZzBNWiuMCnSG
         60lSOdy9yZncxjNwEgoZo06qlWAFNkv2g0evSnL6mMAf0kLEV7DQGc/zEjiHH9ah+jRv
         /eWoumtFJ7CXIpSyuEk8f4IfydDcN9bo01K92UDs3bf/8vah9OkLLcIs96eAlzS22ZYy
         JzaQ==
X-Forwarded-Encrypted: i=1; AL+hErFNe7luzh6kEOhEz7m494KDdBo9g+XQ1DUI649Z9zM44yyXqHLhRRlVVKBE2alRG33USlVdwbZoqddG4lc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WqB4oRYQO/sKWRslt1chjADr7ggfeWV4u/dFRiddXcj9OTr7s
	90jlxilBMNWNcKDQc6PFtgDCc9cpudAlOcfSEwEWQfjG0G1gqfauR22mBW87gKbFjAechpzeTM8
	i/wVh6VAw7rsfO9yhvjh6oRzl+/iFIw==
X-Received: from ejcom2.prod.google.com ([2002:a17:907:a182:b0:c32:b659:5925])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:73c6:b0:c34:1ed:54d9 with SMTP id a640c23a62f3a-c5261b39698mr638604366b.4.1796654216461;
 Mon, 07 Dec 2026 06:36:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:56 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-4-jprusakowski@google.com>
Subject: [PATCH 3/5] f2fs: commit the in-flight blocks of a bio when it has completed
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a bio that was written to in-flight blocks has completed, make the
node blocks refer to the blocks that were written, or give the blocks up
if the write failed, before the writeback of its folios ends. The folios
are still under writeback then, so their inodes can't go away and their
blocks can't be truncated, and they tell which file offsets the blocks
belong to.

This sleeps, so such a bio is always completed by a workqueue, which
umount flushes, as the last work may still be running after the last
writeback has ended. It also locks the node blocks, and it may have to
read them first. So that these bios are always freed eventually, they
are allocated from a bio set of their own: the I/O that is submitted
with a node block locked, and the read of a node block, don't have to
wait for a bio that is only freed once a node block was updated.

No bio is written to in-flight blocks yet.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c  | 135 ++++++++++++++++++++++++++++++++++++++++++++++--
 fs/f2fs/f2fs.h  |   1 +
 fs/f2fs/super.c |   6 +++
 3 files changed, 138 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index ad5114e49ab5..9c82367ac470 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -34,6 +34,12 @@ static struct kmem_cache *bio_post_read_ctx_cache;
 static struct kmem_cache *bio_entry_slab;
 static mempool_t *bio_post_read_ctx_pool;
 static struct bio_set f2fs_bioset;
+/*
+ * For the writes to in-flight blocks: their bios are only freed once the I/O
+ * completion has updated the node blocks, which it may have to read first, and
+ * which it has to lock. The other I/O must not wait for that.
+ */
+static struct bio_set f2fs_inflight_bioset;
 
 static unsigned int max_write_bio_folio_cnt = UINT_MAX;
 module_param(max_write_bio_folio_cnt, uint, 0444);
@@ -49,12 +55,23 @@ MODULE_PARM_DESC(max_write_bio_entry_cnt,
 
 int __init f2fs_init_bioset(void)
 {
-	return bioset_init(&f2fs_bioset, F2FS_BIO_POOL_SIZE,
-			   offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	int err;
+
+	err = bioset_init(&f2fs_bioset, F2FS_BIO_POOL_SIZE,
+			  offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	if (err)
+		return err;
+
+	err = bioset_init(&f2fs_inflight_bioset, F2FS_BIO_POOL_SIZE,
+			  offsetof(struct f2fs_bio, bio), BIOSET_NEED_BVECS);
+	if (err)
+		bioset_exit(&f2fs_bioset);
+	return err;
 }
 
 void f2fs_destroy_bioset(void)
 {
+	bioset_exit(&f2fs_inflight_bioset);
 	bioset_exit(&f2fs_bioset);
 }
 
@@ -424,9 +441,85 @@ void f2fs_ffs_put_write_pending(struct folio *folio, unsigned int nr)
 	if (folio_test_writeback(folio))
 		folio_end_writeback(folio);
 }
+
+static int f2fs_commit_inflight_blocks(struct inode *inode, pgoff_t fofs,
+					block_t blkaddr, unsigned int len);
+
+/*
+ * The write to the @len in-flight blocks from @blkaddr on, for the file offset
+ * @fofs on, has completed: make the node blocks refer to them if they were
+ * written, and give them up otherwise.
+ */
+static void f2fs_finish_inflight_blocks(struct bio *bio, struct inode *inode,
+			pgoff_t fofs, block_t blkaddr, unsigned int len)
+{
+	unsigned int i;
+	int err;
+
+	if (unlikely(bio->bi_status != BLK_STS_OK)) {
+		for (i = 0; i < len; i++)
+			f2fs_abort_inflight_block(F2FS_I_SB(inode),
+							blkaddr + i);
+		return;
+	}
+
+	err = f2fs_commit_inflight_blocks(inode, fofs, blkaddr, len);
+	if (unlikely(err))
+		mapping_set_error(inode->i_mapping, err);
+	set_inode_flag(inode, FI_APPEND_WRITE);
+}
+
+/*
+ * The blocks that the bio was written to are in-flight blocks: the node
+ * blocks don't refer to them, and they are not valid in SIT, until now that
+ * the write has completed. The folios are still under writeback, so their
+ * inodes can't go away, and their blocks can't be truncated.
+ *
+ * The blocks of the bio are contiguous on disk, so only the first block is
+ * recorded in it.
+ */
+static void f2fs_finish_inflight_bio(struct bio *bio)
+{
+	struct f2fs_sb_info *sbi = bio->bi_private;
+	block_t blkaddr = F2FS_BIO(bio)->inflight_blkaddr;
+	struct inode *inode = NULL;
+	struct folio_iter fi;
+	pgoff_t fofs = 0;
+	block_t start = 0;
+	unsigned int len = 0;
+
+	bio_for_each_folio_all(fi, bio) {
+		struct folio *folio = fi.folio;
+		unsigned int nr_blks = F2FS_BYTES_TO_BLK(sbi, fi.length);
+		pgoff_t index;
+
+		index = f2fs_folio_lblk(sbi, folio) +
+					F2FS_BYTES_TO_BLK(sbi, fi.offset);
+
+		if (len && (folio->mapping->host != inode ||
+				index != fofs + len || blkaddr != start + len)) {
+			f2fs_finish_inflight_blocks(bio, inode, fofs, start,
+									len);
+			len = 0;
+		}
+		if (!len) {
+			inode = folio->mapping->host;
+			fofs = index;
+			start = blkaddr;
+		}
+		len += nr_blks;
+		blkaddr += nr_blks;
+	}
+
+	if (len)
+		f2fs_finish_inflight_blocks(bio, inode, fofs, start, len);
+}
+
 static void f2fs_write_end_bio(struct bio *bio)
 {
 	struct f2fs_sb_info *sbi = bio->bi_private;
+	bool inflight = F2FS_BIO(bio)->inflight_blkaddr != NULL_ADDR;
+	unsigned int nofs_flags = 0;
 	struct folio_iter fi;
 
 	if (time_to_inject(sbi, FAULT_WRITE_IO))
@@ -437,6 +530,13 @@ static void f2fs_write_end_bio(struct bio *bio)
 		return;
 	}
 
+	if (inflight) {
+		/* The writeback of the folios must not wait for itself. */
+		nofs_flags = memalloc_nofs_save();
+		f2fs_lock_commit(sbi);
+		f2fs_finish_inflight_bio(bio);
+	}
+
 	bio_for_each_folio_all(fi, bio) {
 		struct folio *folio = fi.folio;
 		unsigned int nr_blocks = F2FS_BYTES_TO_BLK(sbi, fi.length);
@@ -472,6 +572,11 @@ static void f2fs_write_end_bio(struct bio *bio)
 		f2fs_ffs_put_write_pending(folio, nr_blocks);
 	}
 
+	if (inflight) {
+		f2fs_unlock_commit(sbi);
+		memalloc_nofs_restore(nofs_flags);
+	}
+
 	bio_put(bio);
 }
 
@@ -496,7 +601,16 @@ static void f2fs_write_end_io(struct bio *bio)
 
 	sbi = bio->bi_private;
 
-	if (bio_in_atomic() &&
+	if (F2FS_BIO(bio)->inflight_blkaddr != NULL_ADDR) {
+		struct work_struct *w = &F2FS_BIO(bio)->work;
+
+		/*
+		 * The node blocks are updated in process context, and not in
+		 * the context of the submitter, which may hold their locks.
+		 */
+		INIT_WORK(w, f2fs_write_end_io_work);
+		queue_work(sbi->commit_wq, w);
+	} else if (bio_in_atomic() &&
 		F2FS_BIO(bio)->entry_cnt > f2fs_max_write_bio_cnt(bio)) {
 		struct work_struct *w;
 
@@ -638,7 +752,8 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 		npages = min_t(int, npages, bdev_max_segments(bdev));
 	bio = bio_alloc_bioset(bdev, npages,
 				fio->op | fio->op_flags | f2fs_io_flags(fio),
-				GFP_NOIO, &f2fs_bioset);
+				GFP_NOIO, fio->defer ? &f2fs_inflight_bioset :
+							&f2fs_bioset);
 	bio->bi_iter.bi_sector = sector;
 	F2FS_BIO(bio)->entry = NULL;
 	bio->bi_private = NULL;
@@ -6724,6 +6839,16 @@ int f2fs_init_wq(struct f2fs_sb_info *sbi)
 		destroy_workqueue(sbi->wq);
 		return -ENOMEM;
 	}
+
+	/* the writeback of a folio only ends once its work was done */
+	sbi->commit_wq = alloc_workqueue("f2fs_commit_wq",
+			WQ_UNBOUND | WQ_HIGHPRI | WQ_MEM_RECLAIM,
+			num_online_cpus());
+	if (!sbi->commit_wq) {
+		destroy_workqueue(sbi->evict_wq);
+		destroy_workqueue(sbi->wq);
+		return -ENOMEM;
+	}
 	return 0;
 }
 
@@ -6733,6 +6858,8 @@ void f2fs_destroy_wq(struct f2fs_sb_info *sbi)
 		destroy_workqueue(sbi->wq);
 	if (sbi->evict_wq)
 		destroy_workqueue(sbi->evict_wq);
+	if (sbi->commit_wq)
+		destroy_workqueue(sbi->commit_wq);
 }
 
 int __init f2fs_init_bio_entry_cache(void)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 7b01f61d3b37..a77c1dbe0769 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -2086,6 +2086,7 @@ struct f2fs_sb_info {
 	__u32 s_chksum_seed;
 
 	struct workqueue_struct *wq;		/* bio completion workqueue */
+	struct workqueue_struct *commit_wq;	/* for writes w/ in-flight blocks */
 
 	struct workqueue_struct *evict_wq;	/* inode eviction workqueue */
 
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index dba5ee86db4c..bb34a26bdfe4 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -2020,6 +2020,12 @@ static void f2fs_put_super(struct super_block *sb)
 	/* unregister procfs/sysfs entries in advance to avoid race case */
 	f2fs_unregister_sysfs(sbi);
 
+	/*
+	 * No folio is under writeback anymore, but the work that ended the
+	 * last writeback may not be done yet with its bio.
+	 */
+	flush_workqueue(sbi->commit_wq);
+
 	f2fs_quota_off_umount(sb);
 
 	/* prevent remaining shrinker jobs */
-- 
2.56.1.915.g69d5ec7298-goog

