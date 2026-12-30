Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658414;
	b=ocvN+eWHfeaCyCwFPmOCIBg0oHixV7/s1guRv5aVQavORjHyRmAVWE9E49J9ajR2Q8Z3
	 IVd2fzvw++rMUfKoHFcnFkfzsmCc9bzoPGtfNdjvsDYqrSD22Bm2YBqaRPJpeHRTEASKm
	 Rnxf4hd7mJSguBb7QI4qUgOZRMRweJIktvV8e34xW1ZLGqn5Q5zkGvauh8TcAIz6g6t34
	 Y3kCGZAAu1RBr4J9RpJl7w4gPVUjq9M775dSCAwVmUgGYt9wPV406gvslgmHeLNkUWdG4
	 b0nb0YXZEo1kzbb5YzjKWbTSYhgkdArVsUypZlSq+eJoj1aODl7MzN7Q9njeN86f1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uyj7Lcnrm9uD8ZL5a/h360Tdh+UQRj9U9yrpGYNrEZo=;
	b=FGmFKLCwMpL9HU7/pOaiDlptc77Fnc3HhriqUnP+g+A+ILd6PnlNkHmUNeEC/QBVhyoE
	 mUrBnhYShcMQ4khuWiPgYHT/yTaMnw53NE5YhBtzKmCVaVPNtt2cjCw1NMmJ9kT1SF2Xz
	 +oZyrKsD7FWGaCrvr62rshvAZNuaUbkWOs06s+rposC+aSac4dIo+E7RnKBNPuBpZ7zpO
	 DuVyFMVd6W/agx5VajBJVUtVI3HA/rkWxfJoswfEQCTz3DoMaphadNqkwV00Eo46fnoQB
	 bTUPGEOC7afQvTkrFK4Qv0EQQoVh79aPaP8EH/XyqDbjWjVUQYAFBj4ZzrVU59tDmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuaKFjar;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0159D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GuaKFjar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF541F000DA;
	Wed, 30 Dec 2026 19:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658413;
	bh=uyj7Lcnrm9uD8ZL5a/h360Tdh+UQRj9U9yrpGYNrEZo=;
	h=From:To:Cc:Subject:Date;
	b=GuaKFjarm54zNbebgUNh+/LomEBcNRl1BXnr1CyMm4ER0RFho9nwIgu3x+G7t9Mj0
	 Ui/+oHN5ybTqk3W5NtC9g/+pgwIWh16r3VjOXOIoNAild9qF9E7qE0Tcxv+c9WTDEw
	 IWLaZwNsBEcsEqCsDtI2gYvuMZe1q8GPRIaHuN0zTNo2Aw5V5rUUKr6++VWEeqEpgl
	 yzFtr4gI50Djkv6Tym4uyzeK9t6Q+Tb5aNceTh1QB0GoU4Mg86fW6iyQ3Vt1HsjsoE
	 HqFujQIZ+QwSFXLK7Um5rvoqulXYXdPNAXpmIQwC8noJmvFyJ1NjxcbgETsSoCEa8Q
	 45BRpsZPXyCTw==
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>
Subject: [PATCH] f2fs: unify bio crypt context setup and merge checks
Date: Wed, 30 Dec 2026 19:20:04 +0000
Message-ID: <20261230192004.2433114-1-jaegeuk@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

Currently, f2fs_set_bio_crypt_ctx() is duplicated right after every
__bio_alloc() call in the page I/O paths (f2fs_submit_page_bio(),
f2fs_merge_page_bio(), and f2fs_submit_page_write()), while
f2fs_crypt_mergeable_bio() is checked alongside io_is_mergeable() in
f2fs_submit_page_write(). Meanwhile, the cache I/O paths
(f2fs_submit_cache_read() and f2fs_submit_cache_write()) bypass both
helpers even for GC data I/O where fio->folio is populated.

Move f2fs_set_bio_crypt_ctx() into __bio_alloc() and
f2fs_crypt_mergeable_bio() into io_is_mergeable(), guarded by
fio->folio so that metadata and node cache I/O are unaffected while
all folio-backed I/O (including cache-based GC data I/O) goes through
the same crypto context and mergeability helpers.

Also simplify io_is_mergeable() to check !io->bio internally, drop the
now-unused fio_lblk local variables, and use folio_inode() in
add_ipu_page().

No functional change.

Signed-off-by: Jaegeuk Kim <jaegeuk@kernel.org>
---
 fs/f2fs/data.c | 76 ++++++++++++++++++++++++--------------------------
 1 file changed, 36 insertions(+), 40 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index c5957a149cfd..b60560e8f7ba 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -624,6 +624,21 @@ static blk_opf_t f2fs_io_flags(struct f2fs_io_info *fio)
 	return op_flags;
 }
 
+static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
+				  pgoff_t first_idx,
+				  const struct f2fs_io_info *fio,
+				  gfp_t gfp_mask)
+{
+	/*
+	 * The f2fs garbage collector sets ->encrypted_page when it wants to
+	 * read/write raw data without encryption.
+	 */
+	if (!fio || (!fio->encrypted_page && !fio->is_cache))
+		fscrypt_set_bio_crypt_ctx(bio, inode,
+				(loff_t)first_idx << inode->i_blkbits,
+				gfp_mask);
+}
+
 static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 {
 	struct f2fs_sb_info *sbi = fio->sbi;
@@ -661,24 +676,13 @@ static struct bio *__bio_alloc(struct f2fs_io_info *fio, int npages)
 	if (fio->io_wbc)
 		wbc_init_bio(fio->io_wbc, bio);
 
+	if (fio->folio)
+		f2fs_set_bio_crypt_ctx(bio, fio_inode(fio),
+			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio),
+			fio, GFP_NOIO);
 	return bio;
 }
 
-static void f2fs_set_bio_crypt_ctx(struct bio *bio, const struct inode *inode,
-				  pgoff_t first_idx,
-				  const struct f2fs_io_info *fio,
-				  gfp_t gfp_mask)
-{
-	/*
-	 * The f2fs garbage collector sets ->encrypted_page when it wants to
-	 * read/write raw data without encryption.
-	 */
-	if (!fio || (!fio->encrypted_page && !fio->is_cache))
-		fscrypt_set_bio_crypt_ctx(bio, inode,
-				(loff_t)first_idx << inode->i_blkbits,
-				gfp_mask);
-}
-
 static bool f2fs_crypt_mergeable_bio(struct bio *bio, const struct inode *inode,
 				     pgoff_t next_idx,
 				     const struct f2fs_io_info *fio)
@@ -687,7 +691,7 @@ static bool f2fs_crypt_mergeable_bio(struct bio *bio, const struct inode *inode,
 	 * The f2fs garbage collector sets ->encrypted_page when it wants to
 	 * read/write raw data without encryption.
 	 */
-	if (fio && fio->encrypted_page)
+	if (fio && (fio->encrypted_page || fio->is_cache))
 		return !bio_has_crypt_ctx(bio);
 
 	return fscrypt_mergeable_bio(bio, inode,
@@ -952,7 +956,6 @@ int f2fs_submit_page_bio(struct f2fs_io_info *fio)
 	struct folio *fio_folio = fio->folio;
 	struct folio *data_folio = fio->encrypted_page ?
 			page_folio(fio->encrypted_page) : fio_folio;
-	pgoff_t fio_lblk = F2FS_FIO_LBLK(fio);
 	size_t bio_offset;
 	size_t bio_len;
 
@@ -969,9 +972,6 @@ int f2fs_submit_page_bio(struct f2fs_io_info *fio)
 
 	/* Allocate a new bio */
 	bio = __bio_alloc(fio, 1);
-
-	f2fs_set_bio_crypt_ctx(bio, fio_folio->mapping->host,
-			fio_lblk, fio, GFP_NOIO);
 	bio_add_folio_nofail(bio, data_folio, bio_len, bio_offset);
 
 	if (!is_read_io(fio->op))
@@ -1025,15 +1025,23 @@ static bool io_type_is_mergeable(struct f2fs_bio_info *io,
 	return (io->fio.op_flags & mask) == (fio->op_flags & mask);
 }
 
-static bool io_is_mergeable(struct f2fs_sb_info *sbi, struct bio *bio,
+static bool io_is_mergeable(struct f2fs_sb_info *sbi,
 					struct f2fs_bio_info *io,
 					struct f2fs_io_info *fio,
 					block_t last_blkaddr,
 					block_t cur_blkaddr)
 {
-	if (!page_is_mergeable(sbi, bio, last_blkaddr, cur_blkaddr))
+	if (!io->bio)
+		return true;
+	if (!page_is_mergeable(sbi, io->bio, last_blkaddr, cur_blkaddr))
+		return false;
+	if (!io_type_is_mergeable(io, fio))
 		return false;
-	return io_type_is_mergeable(io, fio);
+	if (fio->folio &&
+	    !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
+			fio->is_cache ? 0 : F2FS_FIO_LBLK(fio), fio))
+		return false;
+	return true;
 }
 
 static void add_bio_entry(struct f2fs_sb_info *sbi, struct bio *bio,
@@ -1093,7 +1101,7 @@ static int add_ipu_page(struct f2fs_io_info *fio, struct bio **bio,
 							    *fio->last_block,
 							    fio->new_blkaddr));
 			if (f2fs_crypt_mergeable_bio(*bio,
-					fio_folio->mapping->host,
+					folio_inode(fio_folio),
 					fio_lblk, fio) &&
 			    bio_add_folio(*bio, folio, bio_len, bio_offset)) {
 				F2FS_BIO(*bio)->entry_cnt++;
@@ -1251,7 +1259,6 @@ int f2fs_merge_page_bio(struct f2fs_io_info *fio)
 	struct folio *data_folio = fio->encrypted_page ?
 			page_folio(fio->encrypted_page) : fio->folio;
 	struct folio *folio = fio->folio;
-	pgoff_t fio_lblk = F2FS_FIO_LBLK(fio);
 	unsigned int fio_cnt = F2FS_FIO_BLKCNT(fio);
 	size_t bio_offset;
 	size_t bio_len;
@@ -1272,9 +1279,6 @@ int f2fs_merge_page_bio(struct f2fs_io_info *fio)
 alloc_new:
 	if (!bio) {
 		bio = __bio_alloc(fio, BIO_MAX_VECS);
-		f2fs_set_bio_crypt_ctx(bio, folio->mapping->host,
-				fio_lblk, fio, GFP_NOIO);
-
 		add_bio_entry(fio->sbi, bio, data_folio, bio_len,
 			     bio_offset, fio->temp);
 	} else {
@@ -1350,7 +1354,6 @@ void f2fs_submit_page_write(struct f2fs_io_info *fio)
 	struct folio *bio_folio;
 	struct f2fs_lock_context lc;
 	enum count_type type;
-	pgoff_t fio_lblk;
 	unsigned int fio_cnt;
 	size_t bio_offset;
 	size_t bio_len;
@@ -1386,24 +1389,18 @@ void f2fs_submit_page_write(struct f2fs_io_info *fio)
 	/* set submitted = true as a return value */
 	fio->submitted = 1;
 
-	fio_lblk = F2FS_FIO_LBLK(fio);
 	fio_cnt = F2FS_FIO_BLKCNT(fio);
 
 	type = WB_DATA_TYPE(bio_folio, fio->compressed_page);
 	for (unsigned int i = 0; i < fio_cnt; i++)
 		inc_cache_count(sbi, type);
 
-	if (io->bio &&
-	    (!io_is_mergeable(sbi, io->bio, io, fio, io->last_block_in_bio,
-			      fio->new_blkaddr) ||
-	     !f2fs_crypt_mergeable_bio(io->bio, fio_inode(fio),
-				fio_lblk, fio)))
+	if (!io_is_mergeable(sbi, io, fio, io->last_block_in_bio,
+			      fio->new_blkaddr))
 		__submit_merged_bio(io);
 alloc_new:
 	if (io->bio == NULL) {
 		io->bio = __bio_alloc(fio, BIO_MAX_VECS);
-		f2fs_set_bio_crypt_ctx(io->bio, fio_inode(fio),
-				fio_lblk, fio, GFP_NOIO);
 		io->fio = *fio;
 	}
 
@@ -1507,9 +1504,8 @@ void f2fs_submit_cache_write(struct f2fs_io_info *fio)
 	fio->submitted = 1;
 	inc_cache_count(sbi, F2FS_WB_CP_DATA);
 
-	if (io->bio &&
-	    (!io_is_mergeable(sbi, io->bio, io, fio, io->last_block_in_bio,
-			      fio->new_blkaddr)))
+	if (!io_is_mergeable(sbi, io, fio, io->last_block_in_bio,
+			      fio->new_blkaddr))
 		__submit_merged_bio(io);
 alloc_new:
 	if (io->bio == NULL) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

