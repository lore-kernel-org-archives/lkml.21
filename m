Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654219;
	b=sme17p2yrhRTnCiTYo3QmH2Lf99N2qFheBILVyVXalG+z6K6Wr1zvC6IQLnkegoOzJD+
	 UdxdwRFThfG+kWrBVTzOixxFE9UwMoQGUfL7bbzom1/8rnmcIi+mTLezI2G2jN9YKKxaX
	 CKSA7km4xskIuqPv8xBBez/QHn11IT1+kT+jTBKvdETNYnw21mkJsgInHmuUgwzZPwpox
	 3xoIx9gfIDdGeaPsra5yhmuXH3XdFPU+r0be4rhINMF/JCDiaX/kkC34kwShQewByqTzZ
	 K4Ezhd+HIIx04Ge6c7B84/KiIHBGdxKWkABoLES42szVUmwubR+H7px1fDDEZJNtFlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=;
	b=c40JWR7TZvNS6CUUJQPxCRtPypZfxZugNIo9+Iazo3vTpP48p8ZUdVNHh53u/K1uVad8
	 Jqtz3q/PHxYRmh5PNDr8ZUuYaKwq1J5hxVFPr0f1Xh9h7nf3xzNJ4CkRZHOuFtnYU3PBq
	 KcRiI3JXyDmfXG3SZIuNAJf3isINp/sTytXXQKj2knh9Fbt4EPYvOHefKZwMp+fTL0eBX
	 27qm3uvDW9x+/BIyDqqQN0R1LMV22mVf+d7dfFwToAZORDwXWLfAtR6M36NX3KJuUThsU
	 VA0Z7Qr8+ys6aLcgAttRuVu1hDfMuXetbKHVJh0/owD1ohuLFkCL9Muo3BvSSjYphQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="WgZyzHD/";
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBFD606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBFD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WgZyzHD/
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5572868505so4016666b.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654216; x=1797259016; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=;
        b=WgZyzHD/tX/Iv5UbjGMVlzKP2qR/SsPg0X3XlKYxuyvwLOxrTHVHtNiBWAk6xMSXwN
         JL8djs2jiJ3dzoy2wS01Rm5iHaR5JQvR+dzniLLpkL/KWFL63M25uW0aRfxs9msowB53
         243tyAWhjkr0lbZAiSbMFBs63LzxshgUwMiB156C7BI4ka6ll+MwAHU/2GZ7ibRQgW1X
         oJ1FRUrcdKI5U+6c7XNLHuW9imt0L0mIMFgzAvuhce3UzB6R0gH0XEAWNAjaG/SxQDkj
         up4u6teD2hCKxGaRgnb1FOYNFd7O2kliTJPumvqW0xbTphX26feUFPWHv5kf2jdmeKHb
         zXPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654216; x=1797259016;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrImH9euLnIrJwgCz/p0gLTbPuZfZGT0UWHgDnEGlyY=;
        b=ymhYoEsZKU1g1bLF+MhHi8BJ/yFCJhQo03PZGBYz+W1WvAex70Ee31rVP7te7WYM5E
         j9obkN23ysvhjDdgI0RPHPbKsjc7gT+svhID5bdg8XUCVAKUQwVsYZOQXRctlzCG7p6A
         bTStinTZU0Qv3urp4BLBx9J3ppIc9pxYHj2N7/06WrP3Dh+eno0JVqsAIzXKKPknoqMS
         MbtXdHq6qBTEFn+zwAVghbP6oXShq+UuaElZl0fpGpVVcKcMKazbPrY463qMfD5uFIQv
         cz535UCrqRRzW0v8ODkmpXEwtYg74Dm5IFIEiTnXkDYBoW32KX+hYIbUoZJWaNe0g3RG
         +Wjw==
X-Forwarded-Encrypted: i=1; AL+hErEHYfUlL6QNg/VMj2YJwIPsDp0VnGcswkLJPvkaXD8wrU/g1NPakRltq89sWuPKr2e67XWtM1OaGYikB/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z87soKPgwrU7GHmfXWIW+PwbKv0frDKSgbeVFEmORE2D5q6Ed+c
	RnUMXJajEB44PV6ZSpnmNiu4oBppKMbg+At+J7phJ4l2WA3fjiBup3orvETYQIw4gnSSiadp1FS
	ff/DiU1SRlWbA3Zlu1wuZA4eIIFAl7Q==
X-Received: from ejys24.prod.google.com ([2002:a17:906:a198:b0:c49:8ffd:7c4b])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:4784:b0:c37:8c7c:a840 with SMTP id a640c23a62f3a-c52625456f6mr667290666b.18.1796654212694;
 Mon, 07 Dec 2026 06:36:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:55 +0000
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
Message-ID: <20261207143458.4107398-3-jprusakowski@google.com>
Subject: [PATCH 2/5] f2fs: let do_write_block() write to an in-flight block
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Prepare for buffered writes that update the node block when the write has
completed.

do_write_block() reserves an in-flight block for a write that asks for it
with fio->defer, and leaves the old block alone. Such a write can't go to
the ATGC log, which is ordered by the age of the old block. The node
block is not updated, and f2fs_outplace_write_data() releases it before
it submits the data with f2fs_outplace_write_inflight(): the I/O
completion of the data that was submitted before is going to lock it,
and this write may have to wait for the bio of that data.

The blocks of a bio are contiguous on disk, so a bio only has to remember
its first block to tell which blocks were written. For that, a bio either
only has in-flight blocks or none: writes of the two kinds are not
merged.

Nothing sets fio->defer yet.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c    |  5 +++++
 fs/f2fs/f2fs.h    |  8 ++++++++
 fs/f2fs/segment.c | 52 +++++++++++++++++++++++++++++++++++++++++++----
 fs/f2fs/segment.h |  4 +++-
 4 files changed, 64 insertions(+), 5 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c9117ade6a54..ad5114e49ab5 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -655,6 +655,8 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 		bio->bi_write_stream = f2fs_io_type_to_write_stream(bdev, fio->type,
 								    fio->temp);
 		F2FS_BIO(bio)->entry_cnt = 0;
+		F2FS_BIO(bio)->inflight_blkaddr = fio->defer ?
+						fio->new_blkaddr : NULL_ADDR;
 	}
 	iostat_alloc_and_bind_ctx(sbi, bio, NULL);
 
@@ -1022,6 +1024,9 @@ static bool io_type_is_mergeable(struct f2fs_bio_info *io,
 		return false;
 	if (io->fio.is_cache != fio->is_cache)
 		return false;
+	/* the block addresses of a bio are updated all at the same time */
+	if (io->fio.defer != fio->defer)
+		return false;
 	return (io->fio.op_flags & mask) == (fio->op_flags & mask);
 }
 
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index f3f1621a8d42..7b01f61d3b37 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1391,6 +1391,7 @@ struct f2fs_io_info {
 	unsigned int is_por:1;		/* indicate IO is from recovery or not */
 	unsigned int meta_gc:1;		/* require meta inode GC */
 	unsigned int is_cache:1;	/* indicate IO is from internal cache */
+	unsigned int defer:1;		/* update node block after the write */
 	enum iostat_type io_type;	/* io type */
 	struct writeback_control *io_wbc; /* writeback control */
 	struct f2fs_cached_block *cache_entry;
@@ -1833,6 +1834,11 @@ struct f2fs_bio {
 	struct work_struct work;
 	struct f2fs_cached_block *entry;
 	unsigned int entry_cnt;
+	/*
+	 * The first block of a write whose blocks are in-flight until it has
+	 * completed, see f2fs_reserve_data_block(), or NULL_ADDR.
+	 */
+	block_t inflight_blkaddr;
 	struct bio bio;
 };
 
@@ -4376,6 +4382,8 @@ void f2fs_do_write_meta_cache(struct f2fs_sb_info *sbi,
 			struct f2fs_cached_block *entry,
 			enum iostat_type io_type);
 void f2fs_do_write_node_cache(unsigned int nid, struct f2fs_io_info *fio);
+void f2fs_outplace_write_inflight(struct inode *inode, nid_t nid,
+			unsigned int ofs_in_node, struct f2fs_io_info *fio);
 void f2fs_outplace_write_data(struct dnode_of_data *dn,
 			struct f2fs_io_info *fio);
 int f2fs_inplace_write_data(struct f2fs_io_info *fio);
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 0c35b24ceda7..49778933d3e2 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4385,8 +4385,22 @@ static void do_write_block(struct f2fs_summary *sum, struct f2fs_io_info *fio)
 	if (keep_order)
 		f2fs_down_read(&fio->sbi->io_order_lock);
 
-	err = f2fs_allocate_data_block(fio->sbi, fio->old_blkaddr,
-			&fio->new_blkaddr, sum, type, fio);
+	/*
+	 * If the node block is only updated once the data was written, the
+	 * new block is an in-flight block, and the old block is left alone,
+	 * until then. It can't go to the ATGC log then, which is ordered by
+	 * the age of the old block, like a compressed page may want to if a
+	 * page of its cluster was migrated.
+	 */
+	if (fio->defer) {
+		if (type == CURSEG_ALL_DATA_ATGC)
+			type = CURSEG_COLD_DATA;
+		err = f2fs_reserve_data_block(fio->sbi, &fio->new_blkaddr,
+							sum, type, fio);
+	} else {
+		err = f2fs_allocate_data_block(fio->sbi, fio->old_blkaddr,
+				&fio->new_blkaddr, sum, type, fio);
+	}
 	if (unlikely(err)) {
 		if (fio->is_cache) {
 			f2fs_err_ratelimited(fio->sbi,
@@ -4415,9 +4429,10 @@ static void do_write_block(struct f2fs_summary *sum, struct f2fs_io_info *fio)
 	}
 
 	f2fs_bug_on(fio->sbi, !f2fs_is_valid_blkaddr_raw(fio->sbi,
-				fio->new_blkaddr, DATA_GENERIC_ENHANCE));
+				fio->new_blkaddr, fio->defer ?
+				DATA_GENERIC : DATA_GENERIC_ENHANCE));
 
-	if (GET_SEGNO(fio->sbi, fio->old_blkaddr) != NULL_SEGNO)
+	if (!fio->defer && GET_SEGNO(fio->sbi, fio->old_blkaddr) != NULL_SEGNO)
 		f2fs_invalidate_internal_cache(fio->sbi, fio->old_blkaddr, 1);
 
 	/* writeout dirty page into bdev */
@@ -4474,6 +4489,26 @@ void f2fs_do_write_node_cache(unsigned int nid, struct f2fs_io_info *fio)
 					F2FS_BLKSIZE(fio->sbi));
 }
 
+/*
+ * Write the data out-of-place to an in-flight block, see
+ * f2fs_reserve_data_block(): the node block @nid, which refers to the data at
+ * @ofs_in_node, is only updated once the data was written. The caller must
+ * not keep it locked: the I/O completion of the data that was submitted before
+ * has to lock it, and this write may have to wait for the bio of that data to
+ * be freed.
+ */
+void f2fs_outplace_write_inflight(struct inode *inode, nid_t nid,
+			unsigned int ofs_in_node, struct f2fs_io_info *fio)
+{
+	struct f2fs_summary sum;
+
+	set_summary(&sum, nid, ofs_in_node, fio->version);
+	do_write_block(&sum, fio);
+
+	f2fs_update_iostat(fio->sbi, inode, fio->io_type,
+					F2FS_BLKSIZE(fio->sbi));
+}
+
 void f2fs_outplace_write_data(struct dnode_of_data *dn,
 					struct f2fs_io_info *fio)
 {
@@ -4483,6 +4518,15 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 	f2fs_bug_on(sbi, dn->data_blkaddr == NULL_ADDR);
 	if (fio->io_type == FS_DATA_IO || fio->io_type == FS_CP_DATA_IO)
 		f2fs_update_age_extent_cache(dn);
+
+	/* The node block is updated once the data was written. */
+	if (fio->defer) {
+		f2fs_put_dnode(dn);
+		f2fs_outplace_write_inflight(dn->inode, dn->nid,
+						dn->ofs_in_node, fio);
+		return;
+	}
+
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
 	do_write_block(&sum, fio);
 	/*
diff --git a/fs/f2fs/segment.h b/fs/f2fs/segment.h
index a491e8e42599..4981b6adafd1 100644
--- a/fs/f2fs/segment.h
+++ b/fs/f2fs/segment.h
@@ -863,8 +863,10 @@ static inline void verify_fio_blkaddr(struct f2fs_io_info *fio)
 	if (__is_valid_data_blkaddr(fio->old_blkaddr))
 		verify_blkaddr(sbi, fio->old_blkaddr, __is_meta_io(fio) ?
 					META_GENERIC : DATA_GENERIC);
+	/* an in-flight block is not valid in SIT yet */
 	verify_blkaddr(sbi, fio->new_blkaddr, __is_meta_io(fio) ?
-					META_GENERIC : DATA_GENERIC_ENHANCE);
+			META_GENERIC : (fio->defer ? DATA_GENERIC :
+						DATA_GENERIC_ENHANCE));
 }
 
 /*
-- 
2.56.1.915.g69d5ec7298-goog

