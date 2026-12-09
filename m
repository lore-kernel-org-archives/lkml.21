Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860303;
	b=hzylPRQfCHOCTkQahKXYF/ftGMZ9D6X83iF/io33zNNVvploIiW0BjYDLC/+qqXQuxIQ
	 DucJbx4x1GrYiLriB/MpeRN0N+NXJStOh7w17MXBnDfC9a3aPh8nuW84aPybvfnM11kkG
	 83LB3jp/D/ExUURTPNvPfpPe0KvghsekNsRmg4KzaJeeoE3r4dEjUlauEykGCKyHql7rD
	 yAnxIhAdOjNCUhWd8VPHXNwzoiacPfBufpwobyFCdOzSq9WIIisLWNOdYhWX2X4h23kqa
	 9kwoI7A6imfTIni3pG1t9zkcFBtLSrKf3rpKkqCsvT9bhCgKhO3C7y3Te6UAws4mAsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860303;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=D4k6bnadTB1iZ+TnSwfbqdoebfYsRjm1sFdYa8/Mfa0=;
	b=i8KE/4va+pPlbubyJFAW4eAR1epe0UVRuimdcR1H5bR+Xjeiqhj6KAPhY1M28i39+i7r
	 xSJeVO0zOJLIYZbO+sF2JXpays5S9UozYBbOe/7Xw/95Fm6X51MvntYGoEcNlS9I9BIMl
	 X8ZfiwdaqODCTYndPUSf8Fs7vQOwBdBROf/iRwe/Mt/09wz0P82IFNH+oGDMUPWTmjLbn
	 6hrJJFF/gU1vAp1FKkLqg9cIucWACiZUD5/3KKwGFH0GzUyxq6ccOiF6P9BJZ/s4qxgtM
	 eFIW2OUhZH6NdcELWd00sUl4YYVzv62K7h8A/eSZ5SdpAqgfgZo+eRm5xIb3OZSmWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=ogT0bZPe;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=Q+h74Q9K;
	arc=none smtp.remote-ip=188.121.53.78
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [188.121.53.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E948B606A6BD
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E948B606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=ogT0bZPe;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=Q+h74Q9K
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRexFYPg; Wed, 09 Dec 2026 23:51:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860296;
	bh=D4k6bnadTB1iZ+TnSwfbqdoebfYsRjm1sFdYa8/Mfa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ogT0bZPetnsFK2tebyV+nZIQwJTVzgQp7BF34kBqiP36fruY0orKdiiSbZDxMA54b
	 ++HybmxbkesfVcwxCRUqNZhkEqVJMuQwVHdHVNMWjNMoB6ubgVXTvQaTY1JubeHQR2
	 N4eaC3FMD2H/Tszsf/GEXFSTR737Ft2lav67w6yBdsPJ3NJBlhEvwAAOAaICXZhjIU
	 sLkIstMXKKJeb2/noH3ord4Sf1zfUl+qzFwIOa7VZQdSFMe/eLzFSbzl7VxePbABe0
	 /U8U7sRzPu8xKRsztjWb7OKcB8zkEQK0RtwX8LPF5f5SxFJk8Cux+NER+s8FZbU9+v
	 OLK5vSrHiLK+A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860296;
	bh=D4k6bnadTB1iZ+TnSwfbqdoebfYsRjm1sFdYa8/Mfa0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+h74Q9KXY1ueGstbkhzLB099CS6iS5Aq4/eFp8n9SjGqZJ3DYsJAdXzv9QPNenTU
	 FV7gwKDUHfxQbRsu4XdB6CrfycY7KfOOiiItYOBJ4bB1E3jL0bfCkjlPlM7vGsyhrf
	 LULoSb1BnecoLI7kKcJ0WgFD8um3Q8CgJm6GZcJwMAVxxh4WSxWQWf1SPdad0cPhfv
	 1RvRAjHqnESn6LKTw10JdbDIHBl9HIX//XjdWiD/SyvnHoQIDagotj09ae3uoL/zLg
	 k5tYfzlTmaWswsGW/nMOcEuHS+LAcoUVAMFU2wy7dA5grHP5OaYhCumBNLm2Dgfa8W
	 /I2jkTxD9dpYg==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e988
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=GqQch618mR9lVTVkZjgA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 5819762c08e946a31bd55dd2beac194e:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 16/23] Squashfs: add more sanity checking to squashfs_block_size()
Date: Wed,  9 Dec 2026 23:50:42 +0000
Message-ID: <20261209235049.821595-17-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfEzstbxW2e6dAYSwk5K6HI1SHn9uSBHKzgb62XyhOYU4e9Z8ss7m+uCSw3Ga+Ih7QnJp0IFzkWcKo4UUkIuCRuHd/+yvoBohed1i5/SsQOs6s7prDnc7
 jRl/Pk/pce5IUMSTu0JM7enqVl1SiXCkEI3hSJ2xJ5CfI8yxq+i41zJN6MAJGjGr2fLl+X26fGT2z0BQfJs44I3G+Y7BXH8j9L+sXYiOfyjDlh1c6idfaOC8
 +a0k4QWyL8UcycfjBhVCL13YOGoRTqZrzuxNjdTDVfdDHhIUahntcHsbPo8Qt7Xf

Squashfs_block_size() sanity checks the data and fragment block sizes
read from disk.  However, it doesn't do all the sanity checking that
it could do.  This means the results of detectably invalid block sizes
are passed down to squashfs_read_data().

This situation is sub-optimal because in the case of fragment
blocks, a fragment cache buffer has to obtained (with possible
waits for a free buffer etc.) before squashfs_read_data() is called.

In both fragment and data block cases if the buffer is compressed, it
means a free decompressor may be obtained (with possible waits for a
decompressor) by squashfs_read_data(), only to have the decompression
fail.

In both these cases this adds unnecessary overhead which may impact
performance, and this is with values that should have been detected
earlier.

This commit adds extra sanity checking to trap additional incorrect
values.

Reproducer
==========

The reproducer generates a Squashfs filesystem and then corrupts the
block size value for file zero block 0.  If the exploit succeeds this
corrupted value is not detected, and an incorrect data block location is
passed to the decompressor via squashfs_read_data() which then fails at
that point.

====================================================================
#!/bin/bash

ARGS="-quiet -no-progress -no-fragments -noI -no-sparse -comp gzip -b 128K"
ARGS+=" -action uncompressed@name(zero2)"

finish() {
	popd 2>&1 > /dev/null
	rm -rf $DIR
	exit 1
}

DIR=$(mktemp -d)

pushd $DIR 2>&1 > /dev/null

echo Create Squashfs filesystem with two files

truncate -s 256K zero
truncate -s 1M zero2

if ! mksquashfs zero zero2 img.sqsh $ARGS; then
	echo Failed to create Squashfs filesystem
	finish
fi

echo Corrupt the data block size for block 0 in file zero.
echo This starts at byte offset 1049004

echo -en "\x01\x00\x02\x00" | dd of=img.sqsh seek=1049004 bs=1 count=4 conv=notrunc status=none

echo Mount the filesystem to /mnt

if ! mount -t squashfs img.sqsh /mnt; then
	echo Mount of Squashfs filesystem failed
	finish
fi

echo Read the file zero.
echo If the exploit succeeds, dmesg should show the following:
echo "SQUASHFS error: zlib decompression failed, data probably corrupt"
echo "SQUASHFS error: Failed to read block 0x20061: -5"
echo "SQUASHFS error: zlib decompression failed, data probably corrupt"
echo "SQUASHFS error: Failed to read block 0x20061: -5"
echo "SQUASHFS error: Unable to read data cache entry [20061]"
echo "SQUASHFS error: Unable to read page, block 20061, size 95"

dd if=/mnt/zero bs=1024 skip=128 count=1

popd 2>&1> /dev/null

rm -rf $DIR
====================================================================

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
v5:
  - Remove extra sanity check that a block can't be both full size and
    compressed.
  - Rewrite reproducer so that it doesn't rely on the removed sanity
    check to produce the exploit.
v2:
  - Add additional sanity check, a zero size cannot have
    SQUASHFS_COMPRESSED_BIT_BLOCK set.
---
 fs/squashfs/file.c             |  8 +++++---
 fs/squashfs/fragment.c         |  2 +-
 fs/squashfs/squashfs_fs.h      |  6 ------
 fs/squashfs/squashfs_helpers.h | 32 ++++++++++++++++++++++++++++++++
 4 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index a050c2da4d6c..f7a8782bf5a5 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -166,6 +166,7 @@ static long long read_indexes(struct super_block *sb, s64 n,
 {
 	int err, i;
 	long long block = 0;
+	struct squashfs_sb_info *msblk = sb->s_fs_info;
 	__le32 *blist = kmalloc(PAGE_SIZE, GFP_KERNEL);
 
 	if (blist == NULL) {
@@ -185,7 +186,7 @@ static long long read_indexes(struct super_block *sb, s64 n,
 		}
 
 		for (i = 0; i < blocks; i++) {
-			int size = squashfs_block_size(blist[i]);
+			int size = squashfs_data_size(blist[i], msblk->block_size);
 			if (size < 0) {
 				err = size;
 				goto failure;
@@ -333,6 +334,7 @@ static int read_blocklist_ptrs(struct inode *inode, s64 index, u64 *start,
 {
 	long long blks;
 	__le32 size;
+	struct squashfs_sb_info *msblk = inode->i_sb->s_fs_info;
 	s64 res = fill_meta_index(inode, index, start, offset, block);
 
 	TRACE("read_blocklist: res %lld, index %lld, start 0x%llx, offset 0x%x, block 0x%llx\n",
@@ -362,7 +364,7 @@ static int read_blocklist_ptrs(struct inode *inode, s64 index, u64 *start,
 			sizeof(size));
 	if (res < 0)
 		return res;
-	return squashfs_block_size(size);
+	return squashfs_data_size(size, msblk->block_size);
 }
 
 static inline int read_blocklist(struct inode *inode, s64 index, u64 *block)
@@ -722,7 +724,7 @@ static loff_t seek_hole_data(struct file *file, loff_t offset, int whence)
 			goto finished;
 
 		for (i = 0; i < indexes; i++) {
-			length = squashfs_block_size(blist[i]);
+			length = squashfs_data_size(blist[i], msblk->block_size);
 			if (length < 0) {
 				offset = length;
 				goto finished;
diff --git a/fs/squashfs/fragment.c b/fs/squashfs/fragment.c
index d98bf35f9e23..7c0772fe5a8a 100644
--- a/fs/squashfs/fragment.c
+++ b/fs/squashfs/fragment.c
@@ -54,7 +54,7 @@ int squashfs_frag_lookup(struct super_block *sb, unsigned int fragment,
 		return size;
 
 	*fragment_block = le64_to_cpu(fragment_entry.start_block);
-	return squashfs_block_size(fragment_entry.size);
+	return squashfs_frag_size(fragment_entry.size, msblk->block_size);
 }
 
 
diff --git a/fs/squashfs/squashfs_fs.h b/fs/squashfs/squashfs_fs.h
index 3e7d0730b2d9..6ca8d7227a0e 100644
--- a/fs/squashfs/squashfs_fs.h
+++ b/fs/squashfs/squashfs_fs.h
@@ -101,12 +101,6 @@
 #define SQUASHFS_XATTR_VALUE_OOL        256
 #define SQUASHFS_XATTR_PREFIX_MASK      0xff
 
-static inline int squashfs_block_size(__le32 raw)
-{
-	u32 size = le32_to_cpu(raw);
-	return (size >> 25) ? -EIO : size;
-}
-
 /* cached data constants for filesystem */
 #define SQUASHFS_CACHED_BLKS		8
 
diff --git a/fs/squashfs/squashfs_helpers.h b/fs/squashfs/squashfs_helpers.h
index 124ee18ed8c9..ef4ef8d80d62 100644
--- a/fs/squashfs/squashfs_helpers.h
+++ b/fs/squashfs/squashfs_helpers.h
@@ -203,4 +203,36 @@ static inline s16 squashfs_xattr_offset(s64 xattr)
 {
 	return xattr & 0xffff;
 }
+
+static inline int squashfs_block_size(u32 size, s32 block_size)
+{
+	/* reject any size with bits set where they should not be */
+	if ((size & ~SQUASHFS_COMPRESSED_BIT_BLOCK) > block_size)
+		return -EIO;
+
+	/* a zero size block will never have SQUASHFS_COMPRESSED_BIT_BLOCK set */
+	if (size == SQUASHFS_COMPRESSED_BIT_BLOCK)
+		return -EIO;
+
+	return size;
+}
+
+static inline int squashfs_data_size(__le32 raw, s32 block_size)
+{
+	return squashfs_block_size(le32_to_cpu(raw), block_size);
+}
+
+static inline int squashfs_frag_size(__le32 raw, s32 block_size)
+{
+	int size = squashfs_block_size(le32_to_cpu(raw), block_size);
+
+	if (size < 0)
+		return size;
+
+	/* a fragment block can't be zero size */
+	if (size == 0)
+		return -EIO;
+
+	return size;
+}
 #endif
-- 
2.47.3

