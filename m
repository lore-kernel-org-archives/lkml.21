Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860301;
	b=42OjHymUeay6LQbld4T4MOTarU0Vheh+zMB/guWAFSt13M7Jd7iqhFwieN4mD34Wd1PY
	 Scsewqp4N93CKe3h0LzIP0Kgd9Vfqfvyj9rgxjsnMJyvWpRa1DB+rShx6VMtyY1392nHs
	 Abgx7IdGmbtVtOcDyTZC6k6oFUA5DrT6v/7SCV2bQmo7Oxig1XTFSeJK1CWCpmPXsemkZ
	 f5iDFAi30f06r4N/M2M5TlkAdW3Vr68FHeyi7oRrpE4+h5Y7pWUwfEdPekfDn9KqY/joO
	 x1U/EQYzlUKWppAqGMpI/gYu5ud5Qfhj4BAscYSmnMJ+NzTrxUxvAanZjGAMN/t0R6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860301;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=R2s02TB5uXueJbkzIrEgEZ2MvgY0ZQ6DOqpKZDJGF9w=;
	b=YjqHz6x1lFhzDYpl+okmLyW+rkRIAnYAdyHSNfeH9X3jQhlKNZMHpCxRzZ7vKslfKMFu
	 OgzCyReQBPXi4yjUIAhTPr5z9VNSGPFHlQmaAoB5NHAu25slByZEqKNT8moUCN9GIGW2O
	 pNANqPUw6YopfYkONtBWzw1843S8g6ilFX7A7oWatOVIHipsLEC8QRtriPqqulnh+Mf9h
	 x8o/9mFKiIwbyMTegkLUZBA2MxNvI4b7Q3dTmA5Lb4J7A527WXgB54A8iTXNs3FyboI9i
	 lNzpwNU2+6qavB6qifnUlbzI2itNlHi83XTght+JWyGnDc5Ol6ZHeM/D1t72MRbp6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=vQBphmVh;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=jVa4P2Jf;
	arc=none smtp.remote-ip=188.121.53.80
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDA8606A696
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDDA8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=vQBphmVh;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=jVa4P2Jf
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRcxFYPb; Wed, 09 Dec 2026 23:51:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860294;
	bh=R2s02TB5uXueJbkzIrEgEZ2MvgY0ZQ6DOqpKZDJGF9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vQBphmVh7ebL8T7frky5Bbl4lvxwVjGjYgx4I0qDyglnJeTeFKltBzvF64Vu6ZrJB
	 PGMY9VcFMysPjZvMADEZ5Moeo88DtA5kgoG/Htk5i79vAdsGcL79XJ6hpljRQjd0xw
	 jvqn1ZikPTkOxzqGz1Rl056EG0niq7OQi2BNUts2HujIITNOZ0W5eW6X1TIM/pQ2DG
	 JFsd2W3gpPp/ulSX1CHlTr81OivQYSZct/RFdIGnB43payXFSW6dtZp8kCyKHOhv8R
	 VzFCIfatNZEiEF+9nwL7km+vcU1A67ASxXEdkQWF2pvFhdbDdliB5WP2MSP1T6M83h
	 6T7+qxsMnfaNg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860294;
	bh=R2s02TB5uXueJbkzIrEgEZ2MvgY0ZQ6DOqpKZDJGF9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVa4P2Jf0d2xHEerPzJbgpx2IBbCl2TwCMRBO7m6RTNhh3Sg5PWbzsa+XqSHZVZgk
	 5xiGhdjTT/xSLl1Uu/KcWdD96Drqilmly3FFXyHh0sT/7sPU8PC4ku1G6HnIfo17l1
	 o9UJSuVSd9Uk1L1E/UhK1QklOFCcxiNIjlUBcqyxkfRiAyhykWUEEamZGXy5LQkH5h
	 I5bdHomK31o6Oy35t667IhHdZ0XxH1j5QyFbtYxrWVAeNOutw+lyUZqdCjqttPk6xp
	 wGfLMz/fJVj18AGYVlBqoAOfTuex8xfVrcZ92Dm9CbMk96A+Q9g7zWTcNM4ZHmSrYb
	 X2u/4X5ky5uvw==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e986
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=qXISqdIsPb2XvcCjSUQA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 44ebdff85f446662dafecd9d5e05dcf7:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 15/23] Squashfs: very large files can exceed an int or size_t
Date: Wed,  9 Dec 2026 23:50:41 +0000
Message-ID: <20261209235049.821595-16-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfPJ1FaEJpMdeIIJsRnDItPx9rNj8GdTIokWe3jsHFSZjFQNYw9UX4E2YH0TvfsKOdrk3YwTsJB86optUWIV8hRKih8iwN+dTxGsbGCIajlqiqwdq3dOE
 qyOWFusOHP3wrHAWzGYScYjNoR8UAAAm94T1hpnXBJ5sYNS2vBa5GQYfZ5PbAHsXN3AzbLV8LUfAtkFx7JpOJkhesgfBERcxAkrdK4cmoh1IAm0fN49WklVo
 J+lW8XoKgoYaDA3yAgQikpA0C4ZRmopjBatVMd4TLcMGIPKKzE1GEg09fX19DtrB

Squashfs in many places uses a signed int to store the block number and
block count of a file.  If the block size is using the Linux page size
(normally 4 KiB), it means any file larger than 8 TiB (2^43) will
overflow a signed int.

If the block number and block count is in terms of the Squashfs
filesystem block size (which can be between 4 kiB and 1 MiB), it
depends on the block size as to when a signed int will overflow, but a
file larger than 256 TiB (2^48) using 128 KiB blocks will overflow a
signed int.

Additionally on 32-bit architectures, size_t is defined as an unsigned
int, and where variables are being used as a block count (len) or mask,
these can overflow on very large files too.

This commit widens all appropriate variables to avoid overflow.

Reproducer
==========

The following reproducer creates a Squashfs filesystem with a 8 TiB +
4096 byte sparse file.  The filestem is mounted, and the last 4096
bytes are read from the file.  On a 64-bit architecture with 4K pages,
if the reproducer is successful the process will hang.  This is because
signed int overflow occurs in squashfs_copy_cache() with the result that
folio_end_read() is not called.

====================================================================
#!/bin/bash

finish() {
	popd 2>&1 > /dev/null
	rm -rf $DIR
	exit 1
}

DIR=$(mktemp -d)

pushd $DIR 2>&1 > /dev/null

echo "Create an 8 Tib (2^43) + 4096 byte sparse file"

if ! truncate --size 8796093026304 bigfile; then
	echo Create of sparse file failed.
	finish
fi	

echo Generate the Squashfs filesystem containing the sparse file
echo This will be VERY slow on Squashfs-tools older than 4.7.3

mksquashfs bigfile bigfile.sqsh -b 1M -quiet

echo Mount the filesystem to /mnt

if ! mount -t squashfs bigfile.sqsh /mnt; then
	echo Mount of Squashfs filesystem failed
	finish
fi

echo Read the last 4096 bytes from the sparse file.
echo If the exploit succeeds the process will hang

dd if=/mnt/bigfile bs=1 skip=8796093022208

popd 2>&1 > /dev/null
rm -rf $DIR
exit 0
====================================================================

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
v5:
  - Add comment that the reproducer needs a 64-bit architecture using
    4K pages to create the exploit.
v3:
  - Widen some size_t definitions to s64.
v2:
  - Ensure return value of fill_meta_data() is evaluated using 64-bit
    arithmetic
  - Widen int n to s64 in read_indexes()
---
 fs/squashfs/file.c | 37 +++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index d98630cfe303..a050c2da4d6c 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -35,6 +35,7 @@
 #include <linux/string.h>
 #include <linux/pagemap.h>
 #include <linux/mutex.h>
+#include <linux/math64.h>
 
 #include "squashfs_fs.h"
 #include "squashfs_fs_sb.h"
@@ -160,7 +161,7 @@ static void release_meta_index(struct inode *inode, struct meta_index *meta)
  * Read the next n blocks from the block list, starting from
  * metadata block <start_block, offset>.
  */
-static long long read_indexes(struct super_block *sb, int n,
+static long long read_indexes(struct super_block *sb, s64 n,
 				u64 *start_block, int *offset)
 {
 	int err, i;
@@ -173,7 +174,7 @@ static long long read_indexes(struct super_block *sb, int n,
 	}
 
 	while (n) {
-		int blocks = min_t(int, n, PAGE_SIZE >> 2);
+		int blocks = min_t(s64, n, PAGE_SIZE >> 2);
 
 		err = squashfs_read_metadata(sb, blist, start_block,
 				offset, blocks << 2);
@@ -216,7 +217,7 @@ static long long read_indexes(struct super_block *sb, int n,
  */
 static inline int calculate_skip(u64 blocks)
 {
-	u64 skip = blocks / ((SQUASHFS_META_ENTRIES + 1)
+	u64 skip = div_u64(blocks, (SQUASHFS_META_ENTRIES + 1)
 		 * SQUASHFS_META_INDEXES);
 	return min((u64) SQUASHFS_CACHED_BLKS - 1, skip + 1);
 }
@@ -227,7 +228,7 @@ static inline int calculate_skip(u64 blocks)
  * on-disk locations of the datablock and block list metadata block
  * <index_block, index_offset> for index (scaled to nearest cache index).
  */
-static int fill_meta_index(struct inode *inode, int index,
+static s64 fill_meta_index(struct inode *inode, s64 index,
 		u64 *index_block, int *index_offset, u64 *data_block)
 {
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
@@ -243,7 +244,7 @@ static int fill_meta_index(struct inode *inode, int index,
 	/*
 	 * Scale index to cache index (cache slot entry)
 	 */
-	index /= SQUASHFS_META_INDEXES * skip;
+	index = div_u64(index, SQUASHFS_META_INDEXES * skip);
 
 	while (offset < index) {
 		meta = locate_meta_index(inode, offset + 1, index);
@@ -315,7 +316,7 @@ static int fill_meta_index(struct inode *inode, int index,
 	/*
 	 * Scale cache index (cache slot entry) to index
 	 */
-	return offset * SQUASHFS_META_INDEXES * skip;
+	return (s64)offset * SQUASHFS_META_INDEXES * skip;
 
 failed:
 	release_meta_index(inode, meta);
@@ -327,14 +328,14 @@ static int fill_meta_index(struct inode *inode, int index,
  * Get the on-disk location and compressed size of the datablock
  * specified by index.  Fill_meta_index() does most of the work.
  */
-static int read_blocklist_ptrs(struct inode *inode, int index, u64 *start,
+static int read_blocklist_ptrs(struct inode *inode, s64 index, u64 *start,
 	int *offset, u64 *block)
 {
 	long long blks;
 	__le32 size;
-	int res = fill_meta_index(inode, index, start, offset, block);
+	s64 res = fill_meta_index(inode, index, start, offset, block);
 
-	TRACE("read_blocklist: res %d, index %d, start 0x%llx, offset 0x%x, block 0x%llx\n",
+	TRACE("read_blocklist: res %lld, index %lld, start 0x%llx, offset 0x%x, block 0x%llx\n",
 				res, index, *start, *offset, block ? *block : 0);
 
 	if (res < 0)
@@ -364,7 +365,7 @@ static int read_blocklist_ptrs(struct inode *inode, int index, u64 *start,
 	return squashfs_block_size(size);
 }
 
-static inline int read_blocklist(struct inode *inode, int index, u64 *block)
+static inline int read_blocklist(struct inode *inode, s64 index, u64 *block)
 {
 	u64 start;
 	int offset;
@@ -397,8 +398,8 @@ void squashfs_copy_cache(struct folio *folio,
 	struct address_space *mapping = folio->mapping;
 	struct inode *inode = mapping->host;
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
-	int i, mask = (1 << (msblk->block_log - PAGE_SHIFT)) - 1;
-	int start_index = folio->index & ~mask, end_index = start_index | mask;
+	s64 i, mask = (1 << (msblk->block_log - PAGE_SHIFT)) - 1;
+	s64 start_index = folio->index & ~mask, end_index = start_index | mask;
 	size_t avail;
 
 	/*
@@ -414,7 +415,7 @@ void squashfs_copy_cache(struct folio *folio,
 
 		avail = min(bytes, PAGE_SIZE);
 
-		TRACE("bytes %zu, i %d, available_bytes %zu\n", bytes, i, avail);
+		TRACE("bytes %zu, i %lld, available_bytes %zu\n", bytes, i, avail);
 
 		push_folio = (i == folio->index) ? folio :
 			__filemap_get_folio(mapping, i,
@@ -466,8 +467,8 @@ static int squashfs_read_folio(struct file *file, struct folio *folio)
 {
 	struct inode *inode = folio->mapping->host;
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
-	int index = folio->index >> (msblk->block_log - PAGE_SHIFT);
-	int file_end = i_size_read(inode) >> msblk->block_log;
+	s64 index = folio->index >> (msblk->block_log - PAGE_SHIFT);
+	s64 file_end = i_size_read(inode) >> msblk->block_log;
 	int expected = index == file_end ?
 			(i_size_read(inode) & (msblk->block_size - 1)) :
 			 msblk->block_size;
@@ -578,15 +579,15 @@ static void squashfs_readahead(struct readahead_control *ractl)
 {
 	struct inode *inode = ractl->mapping->host;
 	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
-	size_t mask = (1UL << msblk->block_log) - 1;
+	s64 mask = (1UL << msblk->block_log) - 1;
 	unsigned short shift = msblk->block_log - PAGE_SHIFT;
 	loff_t start = readahead_pos(ractl) & ~mask;
-	size_t len = readahead_length(ractl) + readahead_pos(ractl) - start;
+	s64 len = readahead_length(ractl) + readahead_pos(ractl) - start;
 	struct squashfs_page_actor *actor;
 	unsigned int nr_pages = 0;
 	struct page **pages;
 	int i;
-	loff_t file_end = i_size_read(inode) >> msblk->block_log;
+	s64 file_end = i_size_read(inode) >> msblk->block_log;
 	unsigned int max_pages = 1UL << shift;
 
 	readahead_expand(ractl, start, (len | mask) + 1);
-- 
2.47.3

