Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201178;
	b=T1Ys7M1WvGFxn5yt2NCUr+HFeUcecgF6/WIXYeIc1OJWunHFOiQd+v68T5Q0WEquGqw3
	 qkoVQeV4RDzDu2djDXePMUGXaEQHyAQVV3i4hMbSM137D8Ri39/Mdpe05gzB7lAUg7GUo
	 Ndzq7n03vOYlb2nmTl+2mSoudSAqpuQ88eKH8rPKbMb4rdnfY9vzbFQoKJzkRJHdTjlua
	 RQ1LGMSnXpx8r0QPAOK77GHiZHukXtxdsy14WN08NPSuqC6O7j4DQapNZ2ye5YAgXdjxP
	 +IoMTzfDC2OkYp799Eeg+w+ZbyWwS+cm8z2DIVl9/pcxgWwWi7ypqWe3Siksx83Ds9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=;
	b=KqossfqwYy1r3V9ebfafpeYJo0oT3RzPVI0Ra4ulXFWdneSRI/D+4UbMd1bbLumoUTYW
	 WBHlT5FVEaYgk5lfrXDvWPNfBySaSG2TgTOz/JhqmolbRnOl1mjLMhNMWsWtmRLKX8+xe
	 1a1qCcSBekXpombQQsfOpvkspCJHspN6SzBZDjDXI1iYCQKy6uBaJ/uqAWNC3OGlNcsjl
	 pXg+GE9EXxvT6bs4Q2tZkwsR4K3Zqe+TirI9wLmNjGkDThHJWrDYv14BUZt28wKSlgB2D
	 8bdO+uBsEs0/dU+aNfVfCOP1hpD/aIWDKoJExGVZsInTry8IVoEGUI1gFOcUMvMpuzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFLX2nPe;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D4B606A327
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D4B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFLX2nPe
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so2131700a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 04:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201177; x=1798805977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=;
        b=VFLX2nPeho+uSq+RJEsPb+q/okOAtfe9Y0hg1xp5V3QKmVzqU/jaA9bz3WzspnLqUn
         qXRwA7G4fJ0MiB4bW4CwcQAew3yZZEVyd6krAp76ZgbHgTrisDPJL46XNrOtZJZKwa4o
         v81E+yMIphh7UOZtguSqbssLlvcWF6PMLGphkz53n703F5jZiidqWmrILnu3NFq/37fO
         IrddRAZEJbP34875FdiGa8UTJZZ0sCUeyGihr6nRKK4PiX3UbTy1EjN2wjCcp1waiq3T
         IDHc1zSigDt89/q+DSz9dz0UAx6hFtOrUUBasoH4d9WxSZna95dBtT5kGuf/WosjEKyS
         DyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201177; x=1798805977;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzcua8m+0B4RRkLYnocx5w7+fngA/3J4ed7BCgprgLM=;
        b=aDkqEW5/E6Eh9C+tgt1ARi6jDoF67YQOmYXU06Mc7oEp4H7pRK3WMbXMPoqRN5Vogc
         Y7liIF1Iq0TVq+HFtdxTl0Hi5R86zoz2FnSUX6FU6ybgum4TYRx55KpoewipmTpze/xs
         V9ofeh0Kv4bhlTOzw1041fYQzzXehMe7l1hBuJNdKdQIz6XhEcCXuRjhfPivMGOl6Lql
         6CHefofK7m3IFWVoywOkOHacpGa2yIZ2azEHuxqTYM7XY3va6gnGEMrk9j+6mzejH9oc
         2rlcMaKPtKqZ8aAOmQ6xGsjrhfzNxnAiuSk7tdhxXk1jrkmCLxCK5F/WvtsHxJRFipoX
         YUGA==
X-Forwarded-Encrypted: i=1; AL+hErFQGEhyZ5fybclYwP/WW4/k+j+lfWq4CIG8tzQlBQc9M2fL8oKy2W/jAAOaueeimTLLJkF/rY6d65k+FFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg2Y2mIVu30SDrjeScqqcojFgYOtaO8zmUv1OAwzkMbEtqT9qg
	XJDBL+keyBUnhBMCjbQEUZE7H2KscmUfmIzBtIDmWIf0jUPfN9F4cd7x
X-Gm-Gg: AZFdTZcogD1/0BUWNggX+bacCOgGP4UKB+jXvGWOhYaLbePpNwqkQHI61dftrgQHk09
	Ix7PJYxpXiVXOsdqZdEGeKaRORpqhPdT8WXSwQShczn2QBvcGdL3dHLl9t5t4fKd4y3pGNTaB8e
	cqP+NBaecXBR3UeAPBfKkUlgcno2Gy1IhGCe5EroezQWbjufV+8GLbVKkuf0YFnMooGPpKu0f+C
	7eNnw3cPZHuHgjI8it6j8UYgYWs4zdZXcRH01EjQsVppAX3o9WibgSKhOJ1I2ggFrBfGVIWp+LW
	yNTrwcp9zy2Yai+NgIyL3YXD15SJ6D62ViGSEkeovgfq5SuxAADGJsVkuG5hrxyFYfr8KgY31OJ
	ijwn+KK6ifYPEwjjFK4fPrU9krXwiD/YFp5SNXF7ArIxbGKoOBkjhDbqdUFKN67R5S/vISO7u/+
	m2wsGAvWqh2mkf6xcCmcWpK5Bf74kZ3aR5CFya+DDlkVBVKYjrrPb56z3rs/P5dDs7rN5SpH6VV
	3sKrDM6xAFmxOMIKmsHYwUMWFd9/1c7BS1/YZqFk8OGGGIxXiI6p8X4JRabpYRxvvA37RJYvUuw
	NLQdPIWlBFXwe4K2BbnQtCHf2PPYKGcZkfklQrT/GJsV5w62gylRy6lh0bVgAFVFHpNQIjskNqG
	kDfqeADtTVXF6OZ+0wnqAljYpDVnf7G74AroZgQ6i
X-Received: by 2002:a17:90a:ae15:b0:3b9:b9e6:9915 with SMTP id 98e67ed59e1d1-3bbbb7d5402mr7577967a91.54.1798201177194;
        Fri, 25 Dec 2026 04:19:37 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm14740529b3a.20.2026.12.25.04.19.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:19:36 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] f2fs: update blocks in place while direct I/O is using them
Date: Fri, 25 Dec 2026 21:19:31 +0900
Message-ID: <20261225121931.2460982-2-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225121931.2460982-1-holyting07@gmail.com>
References: <20261225121931.2460982-1-holyting07@gmail.com>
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

Direct I/O looks up the blocks of an extent once, and then uses them for
all of its bios.  If pages in the same range get dirty through a mapping
meanwhile, writeback moves the data to new blocks.  After the next
checkpoint, the old blocks can be used by another file.  But the direct I/O
still uses them: a read returns the data of the other file, a write
overwrites it.

Garbage collection takes i_gc_rwsem and calls inode_dio_wait() to avoid
this.  Writeback can't wait for direct I/O: it holds the folio lock, and
the direct I/O may need the same folio for a page fault.

Update the blocks in place while direct I/O is in progress.  Count it in
the inode before __iomap_dio_rw() is called.  inode->i_dio_count can't be
used for this, it's only incremented after the wait for writeback.

__iomap_dio_rw() waits for writeback in the range before it looks up the
blocks, so the data that writeback has moved without seeing the counter is
written by then.  But the new address may not be set yet, because
f2fs_update_data_blkaddr() is called after the I/O has been submitted.  So
remove the old address from the extent cache before that.  The lookup then
has to wait for the lock of the node block.

This doesn't help with mode=lfs and zoned devices, where blocks can't be
updated in place, and after an error has set SBI_NEED_FSCK.

An AI assistant was used to find the bug and to write the fix.

Fixes: eb47b8009dc9 ("f2fs: add address space operations for data")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
This needs a volume of more than 16 GiB to happen, smaller ones are updated
in place by default.  Tested like patch 1.

I only saw direct reads that find the old address in the extent cache with
a delay added before f2fs_update_data_blkaddr(): 3897 of 15000 without the
change in f2fs_outplace_write_data(), none with it.

This updates the extent cache twice for each block, unless it has been given
up for the file.  60000 random 4 KiB overwrites of a 512 MiB file and the
syncfs() after them took 0.201 s without and 0.209 s with the patches (mean
of four boots, 0.198 to 0.205 s and 0.198 to 0.217 s, without the first boot,
which was slower on both).  Most of this ran after the extent cache had been
given up.

 fs/f2fs/data.c         |  7 +++++++
 fs/f2fs/extent_cache.c | 44 ++++++++++++++++++++++++++++++------------
 fs/f2fs/f2fs.h         |  4 ++++
 fs/f2fs/file.c         | 18 +++++++++++++++--
 fs/f2fs/segment.c      |  6 ++++++
 fs/f2fs/super.c        |  1 +
 6 files changed, 66 insertions(+), 14 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 4862a0cda..7af9f3798 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -3961,6 +3961,13 @@ static inline bool need_inplace_update(struct f2fs_io_info *fio)
 	if (f2fs_should_update_outplace(inode, fio))
 		return false;
 
+	/*
+	 * Direct I/O that is in progress uses the old block.  An out-of-place
+	 * update would free it, and it could end up in another file.
+	 */
+	if (atomic_read(&F2FS_I(inode)->i_dio_inplace))
+		return true;
+
 	return f2fs_should_update_inplace(inode, fio);
 }
 
diff --git a/fs/f2fs/extent_cache.c b/fs/f2fs/extent_cache.c
index 5a944428a..336e0e795 100644
--- a/fs/f2fs/extent_cache.c
+++ b/fs/f2fs/extent_cache.c
@@ -660,8 +660,10 @@ static unsigned int __destroy_extent_node(struct inode *inode,
 	return node_cnt;
 }
 
+/* @moving: the blocks get a new address right after this */
 static void __update_extent_tree_range(struct inode *inode,
-			struct extent_info *tei, enum extent_type type)
+			struct extent_info *tei, enum extent_type type,
+			bool moving)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct extent_tree *et = F2FS_I(inode)->extent_tree[type];
@@ -798,15 +800,15 @@ static void __update_extent_tree_range(struct inode *inode,
 		if (!__try_merge_extent_node(sbi, et, &ei, prev_en, next_en))
 			__insert_extent_tree(sbi, et, &ei,
 					insert_p, insert_parent, leftmost);
+	}
 
-		/* give up extent_cache, if split and small updates happen */
-		if (dei.len >= 1 &&
-				prev.len < F2FS_MIN_EXTENT_LEN &&
-				et->largest.len < F2FS_MIN_EXTENT_LEN) {
-			et->largest.len = 0;
-			et->largest_updated = true;
-			set_inode_flag(inode, FI_NO_EXTENT);
-		}
+	/* give up extent_cache, if split and small updates happen */
+	if ((tei->blk || moving) && dei.len >= 1 &&
+			prev.len < F2FS_MIN_EXTENT_LEN &&
+			et->largest.len < F2FS_MIN_EXTENT_LEN) {
+		et->largest.len = 0;
+		et->largest_updated = true;
+		set_inode_flag(inode, FI_NO_EXTENT);
 	}
 
 	if (et->largest_updated) {
@@ -970,7 +972,7 @@ static void __update_extent_cache(struct dnode_of_data *dn, enum extent_type typ
 		if (__get_new_block_age(dn->inode, &ei, dn->data_blkaddr))
 			return;
 	}
-	__update_extent_tree_range(dn->inode, &ei, type);
+	__update_extent_tree_range(dn->inode, &ei, type, false);
 }
 
 static unsigned int __shrink_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink,
@@ -1078,6 +1080,24 @@ void f2fs_update_read_extent_cache(struct dnode_of_data *dn)
 	return __update_extent_cache(dn, EX_READ);
 }
 
+/*
+ * Remove the block of @dn, before f2fs_update_read_extent_cache() is called with
+ * its new address.
+ */
+void f2fs_remove_read_extent_cache(struct dnode_of_data *dn)
+{
+	struct extent_info ei = {
+		.fofs = f2fs_start_bidx_of_node(ofs_of_node(F2FS_I_SB(dn->inode),
+				dn->node_entry), dn->inode) + dn->ofs_in_node,
+		.len = 1,
+	};
+
+	if (!__may_extent_tree(dn->inode, EX_READ))
+		return;
+
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, true);
+}
+
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 				pgoff_t fofs, block_t blkaddr, unsigned int len)
 {
@@ -1090,7 +1110,7 @@ void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_READ))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_READ);
+	__update_extent_tree_range(dn->inode, &ei, EX_READ, false);
 }
 
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
@@ -1128,7 +1148,7 @@ void f2fs_update_age_extent_cache_range(struct dnode_of_data *dn,
 	if (!__may_extent_tree(dn->inode, EX_BLOCK_AGE))
 		return;
 
-	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE);
+	__update_extent_tree_range(dn->inode, &ei, EX_BLOCK_AGE, false);
 }
 
 unsigned int f2fs_shrink_age_extent_tree(struct f2fs_sb_info *sbi, int nr_shrink)
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 98d789f0c..6f3fb952b 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1011,6 +1011,9 @@ struct f2fs_inode_info {
 
 	/* avoid racing between foreground op and gc */
 	struct f2fs_rwsem i_gc_rwsem[2];
+
+	/* direct I/O in progress, writeback must not free the old blocks */
+	atomic_t i_dio_inplace;
 	struct f2fs_rwsem i_xattr_sem; /* avoid racing between reading and changing EAs */
 
 	int i_extra_isize;		/* size of extra space located in i_addr */
@@ -4939,6 +4942,7 @@ bool f2fs_lookup_read_extent_cache(struct inode *inode, pgoff_t pgofs,
 bool f2fs_lookup_read_extent_cache_block(struct inode *inode, pgoff_t index,
 			block_t *blkaddr);
 void f2fs_update_read_extent_cache(struct dnode_of_data *dn);
+void f2fs_remove_read_extent_cache(struct dnode_of_data *dn);
 void f2fs_update_read_extent_cache_range(struct dnode_of_data *dn,
 			pgoff_t fofs, block_t blkaddr, unsigned int len);
 unsigned int f2fs_shrink_read_extent_tree(struct f2fs_sb_info *sbi,
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cc8918761..a95eca0fd 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5617,6 +5617,7 @@ static int f2fs_dio_read_end_io(struct kiocb *iocb, ssize_t size, int error,
 	struct f2fs_sb_info *sbi = F2FS_I_SB(file_inode(iocb->ki_filp));
 
 	dec_cache_count(sbi, F2FS_DIO_READ);
+	atomic_dec(&F2FS_I(file_inode(iocb->ki_filp))->i_dio_inplace);
 	if (error)
 		return error;
 	f2fs_update_iostat(sbi, NULL, APP_DIRECT_READ_IO, size);
@@ -5673,14 +5674,21 @@ static ssize_t f2fs_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	 * We have to use __iomap_dio_rw() and iomap_dio_complete() instead of
 	 * the higher-level function iomap_dio_rw() in order to ensure that the
 	 * F2FS_DIO_READ counter will be decremented correctly in all cases.
+	 *
+	 * i_dio_inplace has to be incremented first.  __iomap_dio_rw() then
+	 * waits for writeback, before it looks up the blocks.
 	 */
+	atomic_inc(&fi->i_dio_inplace);
+	smp_mb__after_atomic();	/* see above */
 	inc_cache_count(sbi, F2FS_DIO_READ);
 	dio = __iomap_dio_rw(iocb, to, &f2fs_iomap_ops,
 			     &f2fs_iomap_dio_read_ops, 0, NULL, 0);
 	if (IS_ERR_OR_NULL(dio)) {
 		ret = PTR_ERR_OR_ZERO(dio);
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
 			dec_cache_count(sbi, F2FS_DIO_READ);
+			atomic_dec(&fi->i_dio_inplace);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
@@ -5929,6 +5937,7 @@ static int f2fs_dio_write_end_io(struct kiocb *iocb, ssize_t size, int error,
 	loff_t old_size = i_size_read(inode);
 
 	dec_cache_count(sbi, F2FS_DIO_WRITE);
+	atomic_dec(&F2FS_I(inode)->i_dio_inplace);
 	if (error)
 		return error;
 
@@ -6052,7 +6061,10 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	 * We have to use __iomap_dio_rw() and iomap_dio_complete() instead of
 	 * the higher-level function iomap_dio_rw() in order to ensure that the
 	 * F2FS_DIO_WRITE counter will be decremented correctly in all cases.
+	 * See f2fs_dio_read_iter() for i_dio_inplace.
 	 */
+	atomic_inc(&fi->i_dio_inplace);
+	smp_mb__after_atomic();	/* see above */
 	inc_cache_count(sbi, F2FS_DIO_WRITE);
 	dio_flags = 0;
 	if (pos + count > inode->i_size)
@@ -6063,8 +6075,10 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
 			ret = 0;
-		if (ret != -EIOCBQUEUED)
+		if (ret != -EIOCBQUEUED) {
 			dec_cache_count(sbi, F2FS_DIO_WRITE);
+			atomic_dec(&fi->i_dio_inplace);
+		}
 	} else {
 		ret = iomap_dio_complete(dio);
 	}
diff --git a/fs/f2fs/segment.c b/fs/f2fs/segment.c
index 6f4bdaec2..5d50f6fbf 100644
--- a/fs/f2fs/segment.c
+++ b/fs/f2fs/segment.c
@@ -4277,6 +4277,12 @@ void f2fs_outplace_write_data(struct dnode_of_data *dn,
 	if (fio->io_type == FS_DATA_IO || fio->io_type == FS_CP_DATA_IO)
 		f2fs_update_age_extent_cache(dn);
 	set_summary(&sum, dn->nid, dn->ofs_in_node, fio->version);
+	/*
+	 * The writeback can end before the new address is set below.  Don't let
+	 * direct I/O find the old one in the extent cache.  Without it, the
+	 * lookup waits for the lock of the node block.
+	 */
+	f2fs_remove_read_extent_cache(dn);
 	do_write_block(&sum, fio);
 	f2fs_update_data_blkaddr(dn, fio->new_blkaddr);
 
diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed..62ced3c70 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -1865,6 +1865,7 @@ static struct inode *f2fs_alloc_inode(struct super_block *sb)
 	atomic_set(&fi->i_compr_blocks, 0);
 	atomic_set(&fi->open_count, 0);
 	atomic_set(&fi->writeback, 0);
+	atomic_set(&fi->i_dio_inplace, 0);
 	init_f2fs_rwsem(&fi->i_sem);
 	spin_lock_init(&fi->i_size_lock);
 	INIT_LIST_HEAD(&fi->dirty_list);
-- 
2.43.0

