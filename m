Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005371;
	b=mpDVnmKVlx51Rcqsb7Gb2UniELjDFcUSzj4w2Xe37RPHQEqxSDeS56xbNowHw59cZlQD
	 U9SDMQpf5ZR1QArgTYT8XZMMq/37qLho8jlqT+fL/MggZdlOoFzTj4yWjKL9UlaewERc2
	 SOB66BnopVzg1UJNfY9ONYvVsCN6gruG8GZF0kyMF9l2qCO1qBwhcV1zZD+OwJlLaRUZw
	 GXPk/jmCZ6Xka9Aj0iiiIj4HI1pBUmARr43zaI6OWukAr21W+YwGU3d39z8F+hnnSIb2I
	 VEotIS4nND6M1rHNZGRk6lRr8zR/X+BdCk4yI8XZIWzQwDWY/gYQezzKuZAqtHUQ6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005371;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pcrTVwMZeVs2R4aEXLEGqJiZKJ+yFS437iOgSgOo+7k=;
	b=c7ajwTBnsL+ctbqcWNMOY0x6yvxHSPJ3VQwfYnwnaku1HPpLPEqID1AJJUUhGXqkZksz
	 4sw2CLK8mBQhqNXtiWN+pn2N9eYChMSrSzJz41HgMtMwcA1zak9PWv7qxH/Pl4EWY33kn
	 s9yevb9szUykBkAZm1ksd/SFbXBk9/qnmL2qBTRGScGO3r9j63tCL3CEctNyqYxchgyNk
	 MCybU3qx0sDNbd0sZtEAG77tFPYF8SZvJzSFiO9xzYSnHMic/gGMqV/tbZfKCdHih+mAH
	 +ghRskUdv2eMQCIhn4IUTergKhfcWb2d9OwKCF3uQ9UgghPOw3qB2JCOM8zr2pTzqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJSBCrE+;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD93606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJSBCrE+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=pc
	rTVwMZeVs2R4aEXLEGqJiZKJ+yFS437iOgSgOo+7k=; b=fJSBCrE+YckkT685WO
	21Jep61H4l/yyGlM3Y11T+GsIdTYxEH7ULFdktoLssebU9MXb0fRqMM8rV9idPY1
	C+zFTh9DtqzsYsU0NwqJmko856VNbyT64lE+1TrvrIbp7OfHi0zKi6VHP4mTPwsB
	0iXmLD/kP6TrUK07KLVHrZxHU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBxMqIBxrElcaOA--.32659S2;
	Sat, 12 Dec 2026 00:09:14 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: hirofumi@mail.parknet.co.jp
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2] fat: zero the unwritten EOF tail once
Date: Fri, 11 Dec 2026 16:09:14 +0000
Message-Id: <20261211160914.1801645-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <87v750mnhh.fsf@mail.parknet.co.jp>
References: <20261210151312.577309-1-shawnq1@163.com> <87v750mnhh.fsf@mail.parknet.co.jp>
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
X-CM-TRANSID:_____wAnBxMqIBxrElcaOA--.32659S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF4fCr43XF4UGrW8Xr1xGrg_yoWruF1Upr
	W3K3WSkrZ7G34j9rn2qr1jqw4Ska4DWr47ua40kw1YvFyDX34vgFnYvFyakrW7Aws3Cw4j
	qFZ8KFWUursrJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRuyIbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QvzAmscICtGIgAA3T

A buffered write can extend i_size while mmu_private is rounded up to an
allocated block boundary. If the write starts before the old EOF and ends
inside that block, the existing block tail remains untouched. A later file
size extension can expose those bytes.

Zero and commit the remainder of the EOF block before generic_write_end()
publishes the new i_size. Track the cleared boundary per inode to avoid
repeating the zeroing for short writes, and rewind the boundary after a
truncate so a later extension clears the tail again.

Fixes: d7777a25a07e ("fat: convert to new aops")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
v2:
- Track the cleared-tail boundary per inode, and rewind it after truncate,
  so successive one-byte extensions do not repeatedly zero the same block.
- Explain that cont_expand_zero() clears a gap from mmu_private to the write
  position. Here the old size and mmu_private are 200 and the write starts at
  196, so cont_expand_zero() returns without clearing data;
  block_write_begin() reads the existing block after mmu_private is rounded to
  512. The reproducer seeds 0xa5 bytes in the allocated cluster, writes 16
  bytes at offset 196, calls ftruncate(fd, 512), and reads [212, 512).
- Tested: KASAN x86-64 build; QEMU/KVM positive and control cases, 100
  one-byte extensions with shrink/regrow, and 400 one-byte extensions across
  a filesystem-block boundary.
- Reproduction material: https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76

diff --git a/fs/fat/fat.h b/fs/fat/fat.h
index a8a3ca4f465bf..0dbc27df5a219 100644
--- a/fs/fat/fat.h
+++ b/fs/fat/fat.h
@@ -123,6 +123,7 @@ struct msdos_inode_info {
 
 	/* NOTE: mmu_private is 64bits, so must hold ->i_mutex to access */
 	loff_t mmu_private;	/* physically allocated size */
+	loff_t eof_zeroed;	/* end of the zeroed EOF tail */
 
 	int i_start;		/* first cluster or 0 */
 	int i_logstart;		/* logical first cluster */
diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc7..373a5919642e4 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -416,6 +416,10 @@ void fat_truncate_blocks(struct inode *inode, loff_t offset)
 	const unsigned int cluster_size = sbi->cluster_size;
 	int nr_clusters;
 
+	/* A shorter EOF invalidates the recorded zeroed tail. */
+	if (MSDOS_I(inode)->eof_zeroed > offset)
+		MSDOS_I(inode)->eof_zeroed = offset;
+
 	/*
 	 * This protects against truncating a file bigger than it was then
 	 * trying to write into the hole.
diff --git a/fs/fat/inode.c b/fs/fat/inode.c
index 642e690632d83..d8c90bac35220 100644
--- a/fs/fat/inode.c
+++ b/fs/fat/inode.c
@@ -244,7 +244,24 @@ static int fat_write_end(const struct kiocb *iocb,
 			 struct folio *folio, void *fsdata)
 {
 	struct inode *inode = mapping->host;
+	struct msdos_inode_info *ei = MSDOS_I(inode);
+	loff_t new_size = pos + copied;
 	int err;
+
+	/* Avoid zeroing the same block tail for each short EOF extension. */
+	if (copied && new_size > i_size_read(inode) &&
+	    new_size > ei->eof_zeroed) {
+		loff_t zeroed_end = round_up(new_size, i_blocksize(inode));
+		size_t tail_start = offset_in_folio(folio, new_size);
+		size_t tail_end = tail_start + zeroed_end - new_size;
+
+		if (tail_end > tail_start) {
+			folio_zero_range(folio, tail_start, tail_end - tail_start);
+			block_commit_write(folio, tail_start, tail_end);
+		}
+		ei->eof_zeroed = max(ei->eof_zeroed, zeroed_end);
+	}
+
 	err = generic_write_end(iocb, mapping, pos, len, copied, folio, fsdata);
 	if (err < len)
 		fat_write_failed(mapping, pos + len);
@@ -557,6 +574,7 @@ int fat_fill_inode(struct inode *inode, struct msdos_dir_entry *de)
 		inode->i_mapping->a_ops = &fat_aops;
 		MSDOS_I(inode)->mmu_private = inode->i_size;
 	}
+	MSDOS_I(inode)->eof_zeroed = inode->i_size;
 	if (de->attr & ATTR_SYS) {
 		if (sbi->options.sys_immutable)
 			inode->i_flags |= S_IMMUTABLE;
@@ -793,6 +811,7 @@ static struct inode *fat_alloc_inode(struct super_block *sb)
 	init_rwsem(&ei->truncate_lock);
 	/* Zeroing to allow iput() even if partial initialized inode. */
 	ei->mmu_private = 0;
+	ei->eof_zeroed = 0;
 	ei->i_start = 0;
 	ei->i_logstart = 0;
 	ei->i_attrs = 0;
@@ -1375,6 +1394,7 @@ static int fat_read_root(struct inode *inode)
 			   & ~((loff_t)sbi->cluster_size - 1)) >> 9;
 	MSDOS_I(inode)->i_logstart = 0;
 	MSDOS_I(inode)->mmu_private = inode->i_size;
+	MSDOS_I(inode)->eof_zeroed = inode->i_size;
 
 	fat_save_attrs(inode, ATTR_DIR);
 	inode_set_mtime_to_ts(inode,

