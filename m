Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899711;
	b=2WLnaGGhkvlNgzr6CBTOPKZrZlhb7DmtBRFxhOyYu7XCkcqmTlPWAhyIIldt1Zq1vpvQ
	 H9LiYJxCr36C/pV5XxhudjHvpSH2tq0EM7YHC4E9GIj2MMzdWzE1eeUHG7H+OOFh+X11s
	 loRVjCPQ2bm7rxncnC8Xw7aRqWFZucynunlms0b6xu/M1Vp2nKazBwN/46v2AHplNvNb2
	 mYhGNxUKrFMc25tn0tPwCIYISkt+KFHCVLDQUCve4HvKu9nmnUUl1+UsOQ7lE6z1uQKw5
	 CJY3RdbG0UYqn8P12mvKAHvHnVy16EBDtmim3s1Y26ngYyMyG0LKqIsw9UE/XixAaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899711;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Mime-Version:Subject:Reply-To:Sender:From:To:CC:X-Priority:
	 X-Content-Kind-Code:X-CPGS-Detection:X-Drm-Type:X-Msg-Generator:
	 X-Msg-Type:X-Reply-Demand:Message-ID:Date:X-CMS-MailID:
	 Content-Transfer-Encoding:Content-Type:X-Sendblock-Type:CMS-TYPE:
	 X-CPGSPASS:X-CPGSPASS:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=Eqz+KHdVoZWleCLj+eZgBLfxxn+Xm9mVgECZfEpLHWk=;
	b=QigU06zdIafyBCCso6Ywf8/z7DZKntJIOlJCuwe7yLet4et+WiRJi7beGLoBdl76hArf
	 3mkOiOM1nhgJHdDK4OAGyPwbpt3dv0KFIvPRfNjGzEDIkiViYlV9VyB1PS6oG6eKiKEhg
	 MJvGK4YiicGGgepwDzpmiG0s/AMUD2a4nMykjBMU6dUhkb+N2Vsl3QL5btIBv8nmWItE3
	 rCmIBJJro9B018WV8yrHldpDhD3uU8rzfL5sUp4Y91OE/zrv37kRlRCnSQgVf6STywQgc
	 JyF0Hzz76Bj+Wm8a7lD2dW+T26IibRA5+Q3LMcEZB++mhnxUUnVtYJZUT5JpSFrnJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XyBbtNGr;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D254606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D254606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XyBbtNGr
Received: from epcas2p2.samsung.com (unknown [182.195.41.54])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261210104826epoutp03a1713eef320726cd5a8916ca5edb86cd~v3sNZ0CM_2582625826epoutp03g
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:48:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261210104826epoutp03a1713eef320726cd5a8916ca5edb86cd~v3sNZ0CM_2582625826epoutp03g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796899706;
	bh=Eqz+KHdVoZWleCLj+eZgBLfxxn+Xm9mVgECZfEpLHWk=;
	h=Subject:Reply-To:From:To:CC:Date:References:From;
	b=XyBbtNGrd4ErQ3UBDrShb7lsxktXTd4L0TTu5DlfGgbNfiqAT9tUvYeBJJSbTb9vz
	 8xXpdVnsg8iuPonAhuZ6Sgts/K2BZurYbP0pBIPlhqKWN7fItJ5pKBQPhr6dGq270T
	 XxgLt18LjklvmfhRhSYpZpwSHe8fBGa2EvZsCXNM=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas2p4.samsung.com (KnoxPortal) with ESMTPS id
	20261210104826epcas2p4d1a6b093c4628da423385671a57b8566~v3sMxo7M22530125301epcas2p4x;
	Thu, 10 Dec 2026 10:48:26 +0000 (GMT)
Received: from epcas2p1.samsung.com (unknown [182.195.38.201]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jlTvZ0KSGz6B9m7; Thu, 10 Dec
	2026 10:48:26 +0000 (GMT)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH v2] f2fs: fix to keep m_last_pblk across direct write
 mappings
Reply-To: keosung.park@samsung.com
Sender: Keoseong Park <keosung.park@samsung.com>
From: Keoseong Park <keosung.park@samsung.com>
To: "jaegeuk@kernel.org" <jaegeuk@kernel.org>, "chao@kernel.org"
	<chao@kernel.org>
CC: "linux-f2fs-devel@lists.sourceforge.net"
	<linux-f2fs-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Jinyoung Choi <j-young.choi@samsung.com>
X-Priority: 3
X-Content-Kind-Code: NORMAL
X-CPGS-Detection: blocking_info_exchange
X-Drm-Type: N,general
X-Msg-Generator: Mail
X-Msg-Type: PERSONAL
X-Reply-Demand: N
Message-ID: <20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>
Date: Thu, 10 Dec 2026 19:48:25 +0900
X-CMS-MailID: 20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: AUTO_CONFIDENTIAL
CMS-TYPE: 102P
X-CPGSPASS: Y
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-223,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400
References: <CGME20261210104825epcms2p82dc362b3bde4743c2f09e7387870b400@epcms2p8>

Since commit f0a7adfedcc8 ("f2fs: don't break allocation when crossing
contiguous sections"), a direct write in LFS mode that allocates a
block which is not contiguous with the current mapping ends the mapping
and remembers the block in m_last_pblk, so that the next mapping starts
with it instead of allocating again.

The value is carried over in iomap->private, but iomap clears the iomap
between two mappings, so the next call never sees it. It allocates a
second block and the first one is left unwritten in the log.

Keep the value in the private data of the iterator instead, which
lives as long as the write.

alloc_mode=reuse below is only used to get a non-contiguous section
with a single writer on a fresh filesystem. Concurrent direct writers
lose blocks the same way with any alloc_mode.

Testcase:
- mkfs.f2fs -f /dev/vda
- mount -o mode=lfs,alloc_mode=reuse /dev/vda /mnt/f2fs
- for i in 0 1 2 3 4 5 6 7 8 9; do
      dd if=/dev/zero of=/mnt/f2fs/k$i bs=2M count=1 conv=fsync; done
- rm /mnt/f2fs/k1 /mnt/f2fs/k3 /mnt/f2fs/k5 /mnt/f2fs/k7; sync
- echo 1 > /sys/kernel/tracing/events/f2fs/f2fs_map_blocks/enable
- dd if=/dev/zero of=/mnt/f2fs/dio bs=8M count=1 oflag=direct; sync
- cat /sys/kernel/tracing/trace
- cat /sys/fs/f2fs/vda/dirty_segments

Before, the f2fs_map_blocks trace events of the direct write show that
the first block of each section it moves on to is lost, and
dirty_segments reads 3:
  file offset = 512,  start blkaddr = 0x1c01, len = 0x1ff
  file offset = 1023, start blkaddr = 0x2001, len = 0x1ff
  file offset = 1534, start blkaddr = 0x2401, len = 0x1ff

After, no block is lost and dirty_segments reads 0:
  file offset = 512,  start blkaddr = 0x1c00, len = 0x200
  file offset = 1024, start blkaddr = 0x2000, len = 0x200
  file offset = 1536, start blkaddr = 0x2400, len = 0x200

Fixes: f0a7adfedcc8 ("f2fs: don't break allocation when crossing contiguous sections")
Signed-off-by: Keoseong Park <keosung.park@samsung.com>
---
v2:
- Take the private data only for direct writes (IOMAP_WRITE | IOMAP_DIRECT),
  as a guard for other users of f2fs_iomap_ops. (Chao)
- Change m_last_pblk from unsigned long to block_t. (Chao)
- v1 is in dev-test. This one is based on dev and replaces it.

 fs/f2fs/data.c | 15 ++++++++++-----
 fs/f2fs/f2fs.h |  7 ++++++-
 fs/f2fs/file.c |  6 ++++--
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a429..8dbce639d47 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -6514,18 +6514,23 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	struct f2fs_map_blocks map = { NULL, };
+	const unsigned int dio_write_flags = IOMAP_WRITE | IOMAP_DIRECT;
+	struct f2fs_dio_write *dio_write = NULL;
 	pgoff_t next_blkofs = 0;
 	int err;
 
+	if ((flags & dio_write_flags) == dio_write_flags)
+		dio_write = container_of(iomap, struct iomap_iter, iomap)->private;
+
 	map.m_lblk = F2FS_BYTES_TO_BLK(sbi, offset);
 	map.m_len = F2FS_BYTES_TO_BLK(sbi, offset + length - 1) -
 							map.m_lblk + 1;
 	map.m_next_blkofs = &next_blkofs;
 	map.m_seg_type = f2fs_rw_hint_to_seg_type(F2FS_I_SB(inode),
 						inode->i_write_hint);
-	if (flags & IOMAP_WRITE && iomap->private) {
-		map.m_last_pblk = (unsigned long)iomap->private;
-		iomap->private = NULL;
+	if (dio_write) {
+		map.m_last_pblk = dio_write->last_pblk;
+		dio_write->last_pblk = NULL_ADDR;
 	}
 
 	/*
@@ -6566,8 +6571,8 @@ static int f2fs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		iomap->bdev = map.m_bdev;
 		iomap->addr = F2FS_BLK_TO_BYTES(sbi, map.m_pblk);
 
-		if (flags & IOMAP_WRITE && map.m_last_pblk)
-			iomap->private = (void *)map.m_last_pblk;
+		if (dio_write)
+			dio_write->last_pblk = map.m_last_pblk;
 	} else {
 		if (flags & IOMAP_WRITE)
 			return -ENOTBLK;
diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index e9ef37be869..3aea5e444fe 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -830,13 +830,18 @@ struct extent_tree_info {
 #define F2FS_MAP_FLAGS		(F2FS_MAP_NEW | F2FS_MAP_MAPPED |\
 				F2FS_MAP_DELALLOC)
 
+struct f2fs_dio_write {
+	struct kiocb *iocb;
+	block_t last_pblk;	/* block allocated ahead for the next mapping */
+};
+
 struct f2fs_map_blocks {
 	struct block_device *m_bdev;	/* for multi-device dio */
 	block_t m_pblk;
 	block_t m_lblk;
 	unsigned int m_len;
 	unsigned int m_flags;
-	unsigned long m_last_pblk;	/* last allocated block, only used for DIO in LFS mode */
+	block_t m_last_pblk;		/* last allocated block, only used for DIO in LFS mode */
 	pgoff_t *m_next_blkofs;		/* point next possible non-hole blkofs */
 	pgoff_t *m_next_extent;		/* point to next possible extent */
 	int m_seg_type;
diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 2f36869a7cd..7496c28e2a1 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -5882,7 +5882,8 @@ static void f2fs_dio_write_submit_io(const struct iomap_iter *iter,
 {
 	struct inode *inode = iter->inode;
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
-	struct kiocb *iocb = iter->private;
+	struct f2fs_dio_write *dio_write = iter->private;
+	struct kiocb *iocb = dio_write->iocb;
 	enum log_type type = f2fs_rw_hint_to_seg_type(sbi, inode->i_write_hint);
 	enum temp_type temp = f2fs_get_segment_temp(sbi, type);
 
@@ -5920,6 +5921,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
 	const bool do_opu = f2fs_lfs_mode(sbi);
+	struct f2fs_dio_write dio_write = { .iocb = iocb };
 	const loff_t pos = iocb->ki_pos;
 	const ssize_t count = iov_iter_count(from);
 	unsigned int dio_flags;
@@ -5970,7 +5972,7 @@ static ssize_t f2fs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 	if (pos + count > inode->i_size)
 		dio_flags |= IOMAP_DIO_FORCE_WAIT;
 	dio = __iomap_dio_rw(iocb, from, &f2fs_iomap_ops,
-			     &f2fs_iomap_dio_write_ops, dio_flags, iocb, 0);
+			     &f2fs_iomap_dio_write_ops, dio_flags, &dio_write, 0);
 	if (IS_ERR_OR_NULL(dio)) {
 		ret = PTR_ERR_OR_ZERO(dio);
 		if (ret == -ENOTBLK)
-- 
2.43.0

