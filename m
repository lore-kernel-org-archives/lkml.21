Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860307;
	b=qyjipBnSws6ZqDpHb8t2k9/r5KOJ5bvcpUSVTt4Uc9PDqbN+c9Jw54Aagr8PP4h11VEe
	 0wd9dA12ezwddEIUAk90RRVa3Cj8xAufqs/rrCd8kV1oSwAOJXrTRMLo4a+XAKbsD7Tnv
	 RtX9U+eugioW5X875ihF0PpG+xnHr7GA5g0a5AI3L8iOoUpA5PjcfKvPujfhzlVgERsis
	 q99YlqKKgnmSsIHYN4LXbLy28ZEFk97WOygrTP+ur/lv2JnE5mEvMFHhicPOMVWD2ijCr
	 pdKtOwuZISQjzsJtT/XSsvEFOwMvE4D/8ZpPEqyYSwtU/h+nfkRf7VFosWJuuXGIvRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860307;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=PtZD8GWPUarBl3EuiK+ut5J3BJ/maMHiGOHf1xLTixw=;
	b=kUiV6rIKERE7G/M+nuArGcoRPfTutI/nsDNsExDZLaYPrgmwI3Quw8XcOBeo0ZhMvQqd
	 6pX84G8dXAr4cDHmwqVSHqUNQ0ms8aVHd5MuXd9E76DZHt6DxTnwaZH1jkX2lOTfBASFs
	 Y91TNVFwBNvCIGI+FfV6sf3rWvFnXfSJYwhrhSnrJ1vj/L5wQkCt6U5UoxdMDp8misevf
	 SOduTKbistI2ZHOZAF9M87TYOPqCZGJGr+8WplJPJbiydVmVU9sQ3OIBJqMqQ/D/uhY7y
	 JymCqtaewnKrb0v9gUlU6GAbgkXE+m8dUdv5Lgvg55NVGHRiNLrl+VoD2Yv3Bu2An+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b="V/GihUHe";
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=nFi7iqGu;
	arc=none smtp.remote-ip=188.121.53.88
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA56F606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA56F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=V/GihUHe;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=nFi7iqGu
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRixFYPx; Wed, 09 Dec 2026 23:51:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860300;
	bh=PtZD8GWPUarBl3EuiK+ut5J3BJ/maMHiGOHf1xLTixw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V/GihUHeDepzvlAr0HM5aKJA4NeLQG9Grqx9BswmjrTgIT21B0kNi5ZdoFLTQJXpJ
	 twzmdlPvghJQEHb65BU5NwjR52SFmKFDKDpFz46COFgki0Bk4NqHamrFxlbxNSfoTM
	 iuaFO6SA99TQqxSXpVzHPHGjIsyZ0cV1RCINILPDy8rPL7VLQ2NBUfbD+N+Jf06dtE
	 ZkSaKsmvGDnQiNw9kldUs9a2Uo1+Nn9SYnRTsVDed88wI5gZUzWnlu5PoxoahXOZQn
	 TAhPDp7fAJFgk7yN/hY3nshzflte1i6zLpVOIMp8n8ZhdNwj/sLPG0u90YLJLaEx3c
	 UnDw4BowD942A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860300;
	bh=PtZD8GWPUarBl3EuiK+ut5J3BJ/maMHiGOHf1xLTixw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nFi7iqGudTFsTL873AA/8H6JrkNr6diJv7Qt9CNsH7o0piwKBPWEw+l2+iGQFv7JZ
	 fjj+MVfYVV15ED2pdMm1aKVMzRSWm/XLiXtRm+e9DPcByS1eS5m+xooiEhyWp+Wky/
	 qSfl2RtjUojHENekubk0LakF09/QbHYFfjT8L72PH28S51eJl1t/4MUTK9ia1m3epm
	 6eUdydQWQZ9tZpoJ7ugqb1vjJxEt/rKwma6pOavt4unGSrqgBBApE6/ypjsP+K7QTJ
	 ko9yM8gz8Qz3Lm9GbF3FHDmvSMki7ZsTMDIvfmCnU7wCipqSnZn12/RgjOx7AfA2Yw
	 uzzWLe9cCP5fg==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e98c
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=TSaEOjpj3gRMpAirYekA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: c35db5e4e2ee58f949d029cfd8646304:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 18/23] Squashfs: sanity check block list sizes and range
Date: Wed,  9 Dec 2026 23:50:44 +0000
Message-ID: <20261209235049.821595-19-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfFC/5TSHo+Jg52fCDWfoaUron89Yp9JlDAvs7pvr3H7AOwFqR4lojv+qJtHbgC90pCo5JQeHHMvzCU4aJIrEyMT9yuy49dnb58ktJSOBkajyT7c174fL
 WiHrHm0o6cf4R7QxqvN/bpOZLth9rjMTbFF+acX5srJBc9NkO41Uj4psJ4USinnB1FkOWM+LxlCFrLrBLF5+aeWGq2/erQbiVtC84AzBTmdF7+QAy0L1jWPJ
 5EMIznccZdZkC5asqMmt2ZvOm0pea3ZV1hKdHv2DkhvSo/QEBsAz3fdpvY6GgmOS

A Squashfs file has a list of block sizes, storing the compressed size
of each data block.  This block list is scanned to discover the size and
location of block x, where the sizes of previous data blocks are added
to the start of the data blocks to produce the location.

But, when scanning this block list and adding the block sizes, the code
does not check for arithmetic overflow.  This means the data block start
location can be crafted to be close to 2^64, and so the addition of the
block sizes can cause arithmetic overflow and thereby evade any sanity
checks.

Additionally, the range (start and end) of the data block that is to be
read from the filesystem is not checked for correctness before
squasfs_read_data().

This commit adds checks for arithmetic overflow and sanity checks the
range of the data block before attempting to read from disk.

Reproducer
==========

The reproducer generates a Squashfs filesystem with a file with two
data blocks, and then corrupts the location of the start of the data
blocks to 2^64 - 128 KiB.  This added to the size of data block 0 (128
KiB) will overflow, producing a location of 0.  If the exploit succeeds,
when the second block is read, Squashfs will not produce an I/O error
and instead print the Squashfs filesystem superblock starting with hsqs.

====================================================================
#!/bin/bash

ARGS="-quiet -no-progress -noI -noD -no-sparse -no-fragments -comp gzip"

finish() {
	popd 2>&1 > /dev/null
	rm -rf $DIR
	exit 1
}

DIR=$(mktemp -d)

pushd $DIR 2>&1 > /dev/null

echo "Create Squashfs filesystem with one file, with 2 data blocks"
echo "Create a hard link to it, to force Mksquashfs to use an extended inode"
echo "(more than one nlink).  This means the start_block field will"
echo "be 64-bits"

echo "/ d 0777 0 0" > pseudo
echo "zero f 0777 0 0 dd if=/dev/zero bs=1024 count=256 2>/dev/null" >> pseudo
echo "hardlink L zero" >> pseudo

if ! mksquashfs - img.sqsh -pf pseudo $ARGS; then
	echo Failed to create Squashfs filesystem
	finish

fi

echo "Corrupt the start_block field of file zero's inode, which"
echo "points to the start of the file's data blocks."
echo "Alter it to the value 0xFFFFFFFFFFFE0000 (2^64 - 128 KiB)."
echo "That value added to the size of the first data block (128 KiB)"
echo "will overflow"
echo "The inode start_block field is stored at byte offset 262258"

/usr/bin/echo -en "\x00\x00\xfe\xff\xff\xff\xff\xff" > file
dd if=file of=img.sqsh seek=262258 bs=1 count=8 conv=notrunc status=none

echo Mount the filesystem to /mnt

if ! mount -t squashfs img.sqsh /mnt; then
	echo Mount of Squashfs filesystem failed
	finish
fi

echo Read the file zero.
echo If the exploit succeeds, dd will not fail, and it will display the Squashfs
echo superblock, beginning with hsqs
echo

dd if=/mnt/zero bs=1024 skip=128

popd 2>&1> /dev/null

rm -rf $DIR
====================================================================

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
v2:
  - Ensure sparse blocks at the end of the inode table do not trigger
    new sanity checks.
---
 fs/squashfs/cache.c            |  2 +-
 fs/squashfs/file.c             | 27 +++++++++++++++++++++------
 fs/squashfs/squashfs_helpers.h | 20 +++++++++++++++++---
 3 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/fs/squashfs/cache.c b/fs/squashfs/cache.c
index 4b6ef8838bc6..a81a1d396074 100644
--- a/fs/squashfs/cache.c
+++ b/fs/squashfs/cache.c
@@ -490,7 +490,7 @@ struct squashfs_cache_entry *squashfs_get_fragment(struct super_block *sb,
 				u64 start_block, int length)
 {
 	struct squashfs_sb_info *msblk = sb->s_fs_info;
-	int res = squashfs_check_range(start_block, length, msblk);
+	int res = squashfs_check_range(start_block, squashfs_frag_size(length, msblk->block_size), msblk);
 
 	if (res < 0)
 		return ERR_PTR(res);
diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index 4164dff4f43a..f969d7b204d5 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -281,6 +281,9 @@ static s64 fill_meta_index(struct inode *inode, s64 index,
 			long long res = read_indexes(inode->i_sb, blocks,
 					&cur_index_block, &cur_offset);
 
+			if (res >= 0)
+				res = squashfs_add_indexes(cur_data_block, res, msblk);
+
 			if (res < 0) {
 				if (meta->entries == 0)
 					/*
@@ -292,7 +295,7 @@ static s64 fill_meta_index(struct inode *inode, s64 index,
 				goto failed;
 			}
 
-			cur_data_block += res;
+			cur_data_block = res;
 			meta_entry = &meta->meta_entry[i - meta->offset];
 			meta_entry->index_block = cur_index_block -
 				msblk->inode_table;
@@ -353,8 +356,13 @@ static int read_blocklist_ptrs(struct inode *inode, s64 index, u64 *start,
 		blks = read_indexes(inode->i_sb, index - res, start, offset);
 		if (blks < 0)
 			return (int) blks;
-		if (block)
-			*block += blks;
+		if (block) {
+			res = squashfs_add_indexes(*block, blks, msblk);
+			if (res < 0)
+				return (int) res;
+
+			*block = res;
+		}
 	}
 
 	/*
@@ -493,8 +501,11 @@ static int squashfs_read_folio(struct file *file, struct folio *folio)
 
 		if (res == 0)
 			res = squashfs_readpage_sparse(folio, expected);
-		else
-			res = squashfs_readpage_block(folio, block, res, expected);
+		else {
+			res = squashfs_check_range(block, res, msblk);
+			if (res >= 0)
+				res = squashfs_readpage_block(folio, block, res, expected);
+		}
 	} else
 		res = squashfs_readpage_fragment(folio, expected);
 
@@ -630,7 +641,11 @@ static void squashfs_readahead(struct readahead_control *ractl)
 		}
 
 		bsize = read_blocklist(inode, start >> msblk->block_log, &block);
-		if (bsize == 0)
+		if (bsize <= 0)
+			goto skip_pages;
+
+		bsize = squashfs_check_range(block, bsize, msblk);
+		if (bsize < 0)
 			goto skip_pages;
 
 		actor = squashfs_page_actor_init_special(msblk, pages, nr_pages,
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index 852c8ccf8113..cf86af823228 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -236,10 +236,8 @@ static inline int squashfs_frag_size(u32 disk_size, s32 block_size)
 	return size;
 }
 
-static inline int squashfs_check_range(u64 start_block, s32 disk_size, struct squashfs_sb_info *msblk)
+static inline int squashfs_check_range(u64 start_block, s32 size, struct squashfs_sb_info *msblk)
 {
-	int size = squashfs_frag_size(disk_size, msblk->block_size);
-
 	if (size < 0)
 		return size;
 
@@ -255,4 +253,20 @@ static inline int squashfs_check_range(u64 start_block, s32 disk_size, struct sq
 
 	return size;
 }
+
+static inline s64 squashfs_add_indexes(u64 block, s64 blks, struct squashfs_sb_info *msblk)
+{
+
+	if (block > S64_MAX)
+		return -EIO;
+
+	/*
+	 * the above check ensured block is not 2^63 or larger, and so
+	 * this addition will not overflow
+	 */
+	if (block + blks > msblk->inode_table)
+		return -EIO;
+
+	return block + blks;
+}
 #endif
-- 
2.47.3

