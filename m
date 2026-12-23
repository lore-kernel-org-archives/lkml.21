Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048763;
	b=NhzPlCwJ9ZRLtvkNIhTgopmihZNaDZnC5ggyFG1Oa23vahw9v+/qeot3REOpJD/PrJvB
	 hDOQlPLsdTVfrcLai81lKauX4wQehGARdasLjQ0AoSe6B/9adOAwLeJ7kdIRkLN3PG8LG
	 4u8s3cnw+rgJUWjWpR1xbxxusJgFPyoiln3+BlhSuR6vFUTLgsDl/M0xkepJ8pjze9zUF
	 56eNY20YS4ovUMyw9o8whK97HnKw2L14DXi99bOWUDn/NpHB/XKYzhVG+9/H1gkv30fWh
	 plBMciG/fC87Rj8wfJ3bxqAL8SMmFx+ZTuY3KUkYTxnSYV5YQaJQac9tjRFg3D+QljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
	b=OAEmNBB02kTzWGemF7fdaYMx3aKiCXazJQUkQIrtDYH8v6EmhSeHZqnZu+I43MZBjZuJ
	 3ofuHaF4hNct0WBTtbiMjxnkm0qQb8y3mMRB6B9luSMxq07UYY4vPxlknBGyeV88gy13/
	 WYajIeJvxBBSKqGOdkr/RviPC/95SszH5+keRnjXIM9lXpfycb5Py+J59/ly+bE0PB5ys
	 E2eWcbtZa/eKTRr/hdr56NlEiK18vJTPzYRJoTaAVBjJGBfb5uX0+pDbMP9v21b9FrQDI
	 FITJC58zefW42qAuUok+O0P8BPByLx+e3mPFOCjia5v7IMYQcVtVKgSxroNE/vt998g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/Cb4QEr";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30387606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30387606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/Cb4QEr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2852017c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048762; x=1798653562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=c/Cb4QErGn2KNjAwt53UwArkpBFVZCx1Zw92MacwEQ5GFovxk8LjJd9M/CllhpKKTj
         A75t/WJHDS/UmIc7/iS6741vOC/asp4+ZahnQ/oTE+L8B6JpYEFlq+omogsM6jF89z9T
         Ng6EmvWmYrVMHec1X5Vjh5JU80wqZ8EHxo2fNhI9fqO0MI5snuukdiSgspWAzYBdgJO2
         KsB09oUF4/TK0PzNkICJO1wHKR/iYqh5Z5EbQBMrChH7N7Zr4MLWCL1+vLo4Gj09ido7
         kksTNlXyt9uDbkjxx5PEP+CqIy9DAvBijc5xmdmkg1c4gYrqp6VgtEDFk0XRxD/07Oj/
         8L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048762; x=1798653562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5hrGmANOCZzKGQccthGiKpO2jcxtg2zRYbgh3kxEZfA=;
        b=Qjt4biHGLydC7u+KSPOpe4qKRrXjJ5HkROv3VXMEWv8Q44VyVnwxBDCmGWlmFIEe3m
         gixMCuyvK4nsNjKJl8XomYAseUCzTxWzxEWnkiBuVwmCUXmX8+qmJpdvOToqC0VQgxKT
         fEW59SOEbkxg1G4JKSTWip2QnvRDg6bLJkN1V1UgfMBUL5q4z9wOWfWxtTwuvOJZoMP9
         2m8/cJUlvW96lgbmJ7/6uMohqeuu1PWe1sVYUX72m0e5GR1DOBpz9gEC5WqaIU1ls8HV
         Q+XKBSNa9tFXitn95of/DLc85pp/rxfoL0h661BCjpDzraPN5abfywbHSVbuPdTxuWUN
         Cjxw==
X-Forwarded-Encrypted: i=1; AL+hErFW4nIfrrXx6aGvkKK6k/x9LaeJAe2WfvnIFonwhmNNLYe4/eq2G8+ELLzP5Wx078pD3gNaUnueyiV/D0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uERMbq3TOM1WWwluW722ssBWnlbNDEMbfhUUCasIJzIQjMkYUYC
	QeHGYpI36ff0Yxd+tjsK8+IWkH+K5EY3K9toK+UUYOVRjHIl/BSSWCbrbxFx0hRVCZ20HLSM
X-Gm-Gg: AZFdTZdJOK9cXWuRwNkYD2ItvUkEgx2lcvRSyrMIfuh+Os/ArYt3rNmUJKf0PEeHijv
	Hh6aX39Q5lnmDj0ifol53ICIbzjrFmq+jZUfPrS/wFnHMoBVy6yUsUPRjDyVyaIPYNhgpPy1u48
	pCKm7d8TbBcx1ivK9fpbeVl9q19/xe6Xr05VReUfm8s5k3u5PQPXXq1Oo4yyLaLNnL5Wcqw6QS0
	ODd1mkpl3Z1j4hNuysmL3GVSLnPUzQVykzrxxvJWRWmyIZsXPdQBZuBEOlQata3c7Z3nhrS+nH7
	UhDlg/+BkQ4oXlOI1kUb4gbo0up8GEA9AMVx5hxfekfdAygxr7QYtomInynmx+4sR0jSvkU6hkC
	gJ3NnGIOE3eE4fRLM9EEdt9qnn+yuaAZPVNuDCcJaL/cFqAtYRT4Y/FiJ/PpKcuUoAqX66x3Ykr
	9ke0JRJdEHS6WtNw8lio75PM1l3fVlyCQGYgLQyP+NwWcCsCeR+/gc+Umni5x5+dTC6jtyHx843
	DLmDErnLQvnIJoxUxlVnIqjshz+PUDMydvtix217UT2qwSZtdnC5d1sCeiV67jRlyx9t3/TyNab
	vNgWtM2UBN8j31hj8U4IThe2fnaCWa/mkru6Gzv0gvQhTjSQP7epZdmg3pwBKmKicusgnEUYLFT
	Ud4eRtMPZFnR5VYg=
X-Received: by 2002:a05:701a:cc05:10b0:1bc:def4:fde0 with SMTP id a92af1059eb24-1c9b98bd919mr5665751c88.24.1798048762208;
        Wed, 23 Dec 2026 09:59:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm43159179c88.1.2026.12.23.09.59.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:21 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:59:19 +0800
Message-ID: <20261223175919.94167-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
checking the bio status, and ext4_iomap_discard_folio() clears it when
the zeroed folio is discarded.  If the write of the zeroed EOF block
fails, i_disksize can subsequently be extended and crash recovery
exposes the stale contents of the block.

Only clear the pending state when the write succeeds, and record a
persistent failure state when it fails or the folio is discarded.
Wake up waiters immediately so deferred ioends and the single-thread
rsv_conversion_wq cannot deadlock, while keeping all i_disksize growth
checks blocked until a later pending zeroed EOF write succeeds or the
pending range is truncated or evicted.

Fixes: 53fe71a6bcad ("ext4: submit and wait for pending disksize-grow I/O on writeback")
Fixes: 2309d96c93ce ("ext4: clear DISKSIZE_GROW_PENDING on truncate or error")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/ext4.h    | 12 +++++++++---
 fs/ext4/inode.c   | 39 ++++++++++++++++++++++++++++++---------
 fs/ext4/page-io.c | 19 ++++++++++++++-----
 3 files changed, 53 insertions(+), 17 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181..5b6ff67 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2072,6 +2072,8 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_DISKSIZE_GROW_FAILED,
+					/* Zeroed EOF block writeback failed */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
@@ -3312,6 +3314,7 @@ extern int ext4_chunk_trans_extent(struct inode *inode, int nrblocks);
 extern int ext4_meta_trans_blocks(struct inode *inode, int lblocks,
 				  int pextents, int alloc_extents);
 void ext4_iomap_clear_disksize_pending(struct inode *inode);
+void ext4_iomap_fail_disksize_pending(struct inode *inode);
 void ext4_iomap_wait_disksize_pending(struct inode *inode);
 unsigned int ext4_iomap_get_disksize_pending_range(struct inode *inode,
 						   loff_t *start);
@@ -3846,7 +3849,8 @@ static inline void ext4_update_i_disksize(struct inode *inode, loff_t newsize)
 		     !inode_is_locked(inode));
 	down_write(&EXT4_I(inode)->i_data_sem);
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 	up_write(&EXT4_I(inode)->i_data_sem);
 }
@@ -3856,7 +3860,8 @@ static inline void __ext4_set_i_disksize(struct inode *inode, loff_t newsize)
 	WARN_ON_ONCE(!rwsem_is_locked(&EXT4_I(inode)->i_data_sem));
 
 	if (newsize < EXT4_I(inode)->i_disksize ||
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING))
+	    (!ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	     !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)))
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 }
 
@@ -3887,7 +3892,8 @@ static inline int ext4_update_inode_size(struct inode *inode, loff_t newsize)
 		changed = 1;
 	}
 	if (newsize > EXT4_I(inode)->i_disksize &&
-	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING)) {
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_PENDING) &&
+	    !ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
 		WRITE_ONCE(EXT4_I(inode)->i_disksize, newsize);
 		changed |= 2;
 	}
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..998e623 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -128,12 +128,7 @@ void ext4_inode_csum_set(struct inode *inode, struct ext4_inode *raw,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_inode_csum_set);
 
-/*
- * Clear the disksize-grow-pending state and wake up all waiters.
- * Called when the pending zeroed EOF block which straddles i_disksize
- * has completed writeback or its folio is discarded.
- */
-void ext4_iomap_clear_disksize_pending(struct inode *inode)
+static void __ext4_iomap_clear_disksize_pending(struct inode *inode)
 {
 	if (!test_and_clear_wake_up_bit(
 		ext4_inode_state_wait_bit(EXT4_STATE_DISKSIZE_GROW_PENDING),
@@ -143,6 +138,28 @@ void ext4_iomap_clear_disksize_pending(struct inode *inode)
 	trace_ext4_iomap_clear_disksize_pending(inode);
 }
 
+/*
+ * Clear the disksize-grow-pending state and wake up all waiters.
+ * Called when the pending zeroed EOF block which straddles i_disksize
+ * has completed writeback successfully or its range is discarded.
+ */
+void ext4_iomap_clear_disksize_pending(struct inode *inode)
+{
+	ext4_clear_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
+/*
+ * Record that the pending zeroed EOF block failed to persist and wake
+ * up waiters.  Keep the failed state until the block is zeroed and
+ * written again or the pending range is truncated/evicted.
+ */
+void ext4_iomap_fail_disksize_pending(struct inode *inode)
+{
+	ext4_set_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED);
+	__ext4_iomap_clear_disksize_pending(inode);
+}
+
 /*
  * Wait for the disksize-grow-pending zeroed EOF block which straddles
  * i_disksize to be written back or cleared.
@@ -4453,12 +4470,13 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
 
 	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
+	 * The zeroed EOF block failed to write back and was discarded:
+	 * keep disksize growth blocked until it is zeroed and written
+	 * again.
 	 */
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+		ext4_iomap_fail_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -5053,6 +5071,9 @@ int ext4_iomap_sync_zeroed_eof(struct inode *inode, loff_t offset, loff_t end)
 	if (!ext4_inode_buffered_iomap(inode))
 		return 0;
 
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED))
+		return -EIO;
+
 	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
 	if (!plen || offset > pstart || end < pstart + plen)
 		return 0;
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..b9a4e02 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -605,6 +605,10 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	 * i_data_sem.
 	 */
 	down_write(&ei->i_data_sem);
+	if (ext4_test_inode_state(inode, EXT4_STATE_DISKSIZE_GROW_FAILED)) {
+		up_write(&ei->i_data_sem);
+		return -EIO;
+	}
 	i_size = i_size_read(inode);
 
 	/*
@@ -747,12 +751,17 @@ void ext4_iomap_end_bio(struct bio *bio)
 	unsigned long flags;
 
 	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
+	 * This is a disksize-pending I/O.  On success, clear the
+	 * disksize-pending state and wake up all waiters; on failure,
+	 * remember the failure and keep i_disksize growth blocked until
+	 * the zeroed EOF block is written again.
 	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO) {
+		if (ioend->io_bio.bi_status)
+			ext4_iomap_fail_disksize_pending(ioend->io_inode);
+		else
+			ext4_iomap_clear_disksize_pending(ioend->io_inode);
+	}
 
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
-- 
2.50.1 (Apple Git-155)

