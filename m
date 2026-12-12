Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042164;
	b=RK+y0qBZwTCgRxjATza64fOtfm0QZryTCxCiXRsFJ9Dwa/eH2JTzEsbTrnz6OG7SFej6
	 sPHhY/leZiFnVLKm2Gwn9hD4RE7e5NQUYMUinS8ZB9O9UemWqlwoIu20YwnYvBknnqyaP
	 jAV7rf2R/ZeW9F/O9aPZaoXv5+nsLMTE2cCWVuKohaQnER2thRFp6jwWHIWhQ8I5dpxph
	 4G6uOvmk933bxd11XxOTvuUs1h2NrMlYW4oHb4N4MuYqVLW6xH3c/v89T1QAVQJKdp9IW
	 o6IMlJeWh8NGNALdqoCFpvBjF6RfUSlPhsboGju6iR6gC+WSnfzBNRP0Aks9dCUucVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042164;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zeV5gD9t5AUamwQ8r9muo88RfBISSBag6lZFDmR9o8o=;
	b=yXcG1RzulhhjUycyJ71ZqFWMVFdEc69yjibAPPo6S/oS1UCJUKTydX1GyShDaxivSMmF
	 P12JCTq9S4QGgqsm9v9X8tz8W1RJAq9g2wDQfESzkVgBVF7oxjQXO/kRKR1jznCwCwsc1
	 wVPRXVtJ7u9jVF4ymc2IO/jNza1HeAX8GRI6a9Ql9rnUWCX8jpLmGTJ/e02LHBn1u7Ebl
	 Q0A/jQ7783v/W0fEypkSLqVgX0Om71Tb0uOtxHQaKUCBmLLSoVi/XSR9XWIyiMwsj2VIO
	 4xv8UdiwsF5EXfydIOUwTOpkPWzThLzvq6PXodmlU/d5F1jMqXWr067IEZtlJUCEEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NwrlMf4C;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C17606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NwrlMf4C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ze
	V5gD9t5AUamwQ8r9muo88RfBISSBag6lZFDmR9o8o=; b=NwrlMf4CG9LgFq5Qsh
	IccbV4KmSqttXWS5glhBSckwHS37eUVJ5+L0h78lMs76EOe5oFrWhZAc2PnE4RXk
	jSERkBP6wDlz90K2xa4usL44pJNEpBQ4ww9TmkJEWgO0tb0i9KO4uJ+ptTv8NVM2
	9GPestJpB1JG8lRA0yb8EUcSM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXHyTorxxrvHSqKg--.43196S2;
	Sat, 12 Dec 2026 10:22:32 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: hirofumi@mail.parknet.co.jp
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3] fat: zero the unwritten EOF tail once
Date: Sat, 12 Dec 2026 02:22:32 +0000
Message-Id: <20261212022232.2151934-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <874icjwpt0.fsf@mail.parknet.co.jp>
References: <20261210151312.577309-1-shawnq1@163.com> <87v750mnhh.fsf@mail.parknet.co.jp> <20261211160914.1801645-1-shawnq1@163.com> <874icjwpt0.fsf@mail.parknet.co.jp>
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
X-CM-TRANSID:PSgvCgDXHyTorxxrvHSqKg--.43196S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw13urW7tr4fXw15Wr17Jrb_yoW7AFW5pr
	y5K3ZakrZ7K34a9rs3Xr1qqw1Sk3WkurW7Ja4S9r1rZF98Zwn2gF90vFyakFWUX3s3Jw40
	qF4qkFWUur1UJ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U0Xd8UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gkIFmscr+np5AAA3Z

A short buffered write can extend i_size into an already allocated FAT
block without initializing the bytes between the new EOF and the end of
that block. A later file-size extension can expose those old contents.

fat_write_begin() calls cont_write_begin(), which invokes cont_expand_zero()
to clear a gap from mmu_private to a later write position. In the same-page
case, it returns without zeroing when the write position is at or before
mmu_private.
cont_write_begin() can still round mmu_private up to the block boundary,
while block_write_begin() reads the existing block and preserves its
unwritten tail. generic_write_end() then publishes the larger i_size.

Zero and commit the rest of the EOF block in fat_write_end() before
publishing the new size. Remember the highest zeroed byte and invalidate
that boundary after a shorter truncate, so repeated short writes do not
zero the same block repeatedly and later growth clears a newly exposed
tail.

Fixes: d7777a25a07e ("fat: convert to new aops")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
v3:
- Clarify the fat_write_begin() -> cont_write_begin() -> cont_expand_zero()
  path: with pos 196 and mmu_private 200 in one page, offset <= zerofrom,
  so no gap is zeroed; cont_write_begin() still rounds mmu_private to 512.
- The executable fix is unchanged from v2; v2 KVM runs cover the positive,
  control, repeated-short-write, shrink/regrow, and cross-block cases.
- Reproducer: use a FAT16 image with a 200-byte file whose allocated
  512-byte data block contains 0xa5 after EOF. As uid/gid 1000, call
  pwrite(fd, data, 16, 196), then ftruncate(fd, 512), remount, and read
  [212, 512). The baseline returns 300/300 stale 0xa5 bytes; v2 returns
  0/300 nonzero bytes.
- Tested: baseline and the v2 functional patch on Linux
  b3b75d4f18c4fe2f2be3cb718095483d46330808 with x86-64 QEMU/KVM;
  v3's executable diff is unchanged. The v3 FAT objects also build.
- Reproduction material: https://gist.github.com/shaos26/312557b21afd56473b5fa6a020407d76

fs/fat/fat.h   |  1 +
 fs/fat/file.c  |  4 ++++
 fs/fat/inode.c | 25 +++++++++++++++++++++++++
 3 files changed, 30 insertions(+)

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
index 642e690632d83..84d7777d55f04 100644
--- a/fs/fat/inode.c
+++ b/fs/fat/inode.c
@@ -244,7 +244,29 @@ static int fat_write_end(const struct kiocb *iocb,
 			 struct folio *folio, void *fsdata)
 {
 	struct inode *inode = mapping->host;
+	struct msdos_inode_info *ei = MSDOS_I(inode);
+	loff_t new_size = pos + copied;
 	int err;
+
+	/*
+	 * cont_write_begin() calls cont_expand_zero(), but it skips zeroing when
+	 * the write position is at or before mmu_private in the same page. It can
+	 * still round mmu_private to the end of this block, so clear the tail before
+	 * generic_write_end() publishes the new i_size.
+	 */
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
@@ -557,6 +579,7 @@ int fat_fill_inode(struct inode *inode, struct msdos_dir_entry *de)
 		inode->i_mapping->a_ops = &fat_aops;
 		MSDOS_I(inode)->mmu_private = inode->i_size;
 	}
+	MSDOS_I(inode)->eof_zeroed = inode->i_size;
 	if (de->attr & ATTR_SYS) {
 		if (sbi->options.sys_immutable)
 			inode->i_flags |= S_IMMUTABLE;
@@ -793,6 +816,7 @@ static struct inode *fat_alloc_inode(struct super_block *sb)
 	init_rwsem(&ei->truncate_lock);
 	/* Zeroing to allow iput() even if partial initialized inode. */
 	ei->mmu_private = 0;
+	ei->eof_zeroed = 0;
 	ei->i_start = 0;
 	ei->i_logstart = 0;
 	ei->i_attrs = 0;
@@ -1375,6 +1399,7 @@ static int fat_read_root(struct inode *inode)
 			   & ~((loff_t)sbi->cluster_size - 1)) >> 9;
 	MSDOS_I(inode)->i_logstart = 0;
 	MSDOS_I(inode)->mmu_private = inode->i_size;
+	MSDOS_I(inode)->eof_zeroed = inode->i_size;
 
 	fat_save_attrs(inode, ATTR_DIR);
 	inode_set_mtime_to_ts(inode,

