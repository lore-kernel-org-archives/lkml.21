Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612390;
	b=CUz+XMPhDbQ82696U3nEYHL1kfJxgGn7yClQb6C5t0Y1kVTa2r/4pLf0NNsHUVk3NpFm
	 QH0GMnZcTMrfs7rf7rBb9BfyeFlE2/MCP5yehj76l8DOh0mhC+Kg44A9Z+pFhgi7wuS4Q
	 tBEGKa0w60tm92QdnQ47hEyLnkhCMDM09s494Uez+BtCuPFTmzTjpgs3aLeqsNcNMa37D
	 T5iWiWsl3MRMlww4zugFE+PCHO8955is1cQIb0oIhYEqWyO1tRVxiH9x/IvshVfZKSAj6
	 D91M9AzEI9/910tQc16qCrtj4vsV8Z/DZRc5apN+TD7hc3YzlNhYh3uwT4bDGU+861Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
	b=A2hBDJZup3+lkClbvMlPEzdAmMj+Jwys8uMhBaCq7cmGTfy7pvferly1bLODT8TQ8Mo6
	 yzR5z8hY2p+TzoaxdN66cCJbAr4obmy2k/iLiFMOcPIt7yrJuY8CFb3SOdfkogDr76gcA
	 r9mRikNFN0H+JtYvNL7HtWT/k2Vzg9CxBOeIU64s5ObEtYe8xEvzdaDyyQ9KPh5/1p5Y/
	 SLnxFslAsFXNgRElyfBCpcG68kdfHWooymp9Xd3tsZdhhPqzuJTW58DnOqmigz/GFMXCf
	 f53At3/6aUiRdHpduUpnX1W4v8Qq1rm8g5z5MaJCaHzV3X/MTOjQtWsKoMiLGvglWSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b="YHEAG/cI";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE02606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE02606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YHEAG/cI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso25030155e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796612388; x=1797217188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
        b=YHEAG/cIDUqQxsumKAn8L2yU20Fqan2UJTvtyo/kkgOprA/3u4Z98OnvqP86WQau0W
         eBzOh4KaVvyoyQF8nqNnNqbNH8faw7MPnDtRLfLG/xBtPaS3dIC3s2OT3s0DQxTIzM3M
         FwS9SRkqaFweLM+mLrS+LkotVZS3tSo+hvIin6jrquQUrHhwQV1iI/XWrdZ1DD9ErnvW
         sJqZzBKohRS5mu9b5IN4LB8ProNRrF6YYn0SH+9aTyBZT9uicP5P0M4QGXaTxNPr13cQ
         5NMVPKJy/GxzbmRmey2i1N8/xkD0WEoEoS1k04bDceobJ03dyE1tDkmlvKp59vbdsq8S
         i/eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612388; x=1797217188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QMZIcfVqNWENJVnipNWjwNRqW9+QI4RVQ2FSbcGLfI=;
        b=kaKoGuo6ya9sSW+hIS+XUvCWjemRjobrNPi0HrTJaG04SYjXHj1iOvABI3Q/ecoRSz
         lUxSnsyWbq59z+0ANLvS3RpQYCspf2SN1uL+tOh4cEv6l0DhucOs9VW0S0311tWpxcPp
         ZZ34zum4NbWmAkBRzYDwfecVzJDERsJkYGj7thc5mMHNyhCPRHhtmrEF5ntANr2R9yaf
         vhDpeN9tWzzdXjbWkqocRclosejZPwFLE/cOBgdh1rwvBHsqatYzqPZMp0jaGtxxFffV
         WPBCf9cwuGQmsmKyTM6Y/jWxXKG0ZxXAdKlVFAfUPeTsleiQQMizFpz5cHppBUxYdGH0
         Gm+w==
X-Gm-Message-State: APuU4Z9wscQt5pEs8FQcxY6dJkrXEJWWZhUvJxeb4cd+VI9V1T1N7uVF
	NFteY8PdapxsF3C7LDPBPp4NrxXxN0DxLvoVCetm4maASldqUINYew4P8w9CWzHWyX4=
X-Gm-Gg: AZFdTZcF6/6N32vOSdW07RHHnLIuKhuB+SRJj9vHEE2v2MpKYTzTU0dqR/fqtSReSS3
	KMo7FlksBJD7/NI+Io7GZyyEiJLwLWfq08DiNI5JmYwVjDbNGf/K7fuSLRKMPKctr8Eypkci2Dv
	XUgHRitda6vZLsMfEJk5o+uPm0mtpeHsiUsUlBWtd9XCFUrvHAvZU1JMOZg0ELHGKeJnitpp5Mp
	Qix/wuS+krgD4dSmOJpmFj7z5gkpKycNdEHS00iADgmgzKkxXoyAQrYTy110IB9sE8NeDAC/eBP
	+JdcJHAOv0ESua+KZc5UXdvBzS4OLfH/bQKdlruY07SbF8miezCXIIVqMK++7qFeniILDfPLYqE
	Odr8klrMrxNoeln1GRj3cYuQPtxpuIBaMTYPQPnv0Mx4igVuxMPOA1tzc7CaYMCvS46ASVeM9Fu
	IAVredd39pGMu+iMSWgebCu3+tSicNVVCYg+UDJFXpl0KIcmgcRZ0Ct3z0g93c3KuKwRZ8hY4M6
	PChe1aKRF24VB+58/qdvC4g18tJNilFJKyQ9CqQcYU+eA0M8IxVp1OTP6phbOrkPMl20ARDxgoK
	H1igUuu4o0wEwXW9sfHKvZ4pZpmMTPB0o3/VNWN67i8U
X-Received: by 2002:a05:600c:45c3:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bbeb8512b3mr167866375e9.11.1796612388361;
        Sun, 06 Dec 2026 18:59:48 -0800 (PST)
Received: from F7R9GP321C ([212.144.246.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426825csm19672138f8f.46.2026.12.06.18.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:59:47 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	YanXin Li <fadouse@pm.me>,
	stable@vger.kernel.org,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH v3] erofs: validate fsoffset alignment and fix metadata reads
Date: Mon,  7 Dec 2026 03:59:43 +0100
Message-ID: <20261207025943.46870-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

From: YanXin Li <fadouse@pm.me>

For block-backed mounts, fsoffset is validated too late, allowing
out-of-bounds reads of the superblock, its checksum and compression
configurations.  Metadata copies also ignore the backing offset.

On a 4 KiB-page kernel with Generic KASAN, reproduce by placing a
1 KiB-block image after a 3072-byte prefix in a loop backing file.
With /dev/loopN exposing the whole file, run:

  mount -t erofs -o fsoffset=3072 /dev/loopN /mnt

The superblock falls in the next page, past the mapped page:

  BUG: KASAN: use-after-free in erofs_fc_fill_super+0x2b04/0x36c0
  Read of size 4 at addr ffff88800f8c1000 by task test_erofs_fsof/102
  ...
  erofs_fc_fill_super
  get_tree_bdev_flags
  erofs_fc_get_tree
  vfs_get_tree
  fc_mount
  path_mount
  __x64_sys_mount

Fix this by validating sector alignment upfront, mapping the superblock
at its actual offset, checking block alignment before checksumming and
including the backing offset when bounding metadata copies.

Reject fsoffset=4095 and fsoffset=2048 for 4 KiB-block images with -EINVAL
before unsafe accesses.  Keep supporting fsoffset=3072 for 1 KiB-block
images and fsoffset=2048 for 2 KiB-block images with compression configs.

Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
Cc: stable@vger.kernel.org
Signed-off-by: YanXin Li <fadouse@pm.me>
[ Gao Xiang: adjust the logic a bit and refine the commit message. ]
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
v3:
 - don't use PAGE_SIZE since erofs_bread() can handle it correctly

 fs/erofs/super.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index ce05557bd998..8b292ce1299e 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -38,9 +38,9 @@ void _erofs_printk(struct super_block *sb, const char *fmt, ...)
 	va_end(args);
 }
 
-static int erofs_superblock_csum_verify(struct super_block *sb, void *sbdata)
+static int erofs_superblock_csum_verify(struct super_block *sb,
+					struct erofs_super_block *dsb)
 {
-	struct erofs_super_block *dsb = sbdata + EROFS_SUPER_OFFSET;
 	u32 len = 1 << EROFS_SB(sb)->blkszbits, crc;
 
 	if (len > EROFS_SUPER_OFFSET)
@@ -109,8 +109,8 @@ void *erofs_read_metadata(struct super_block *sb, struct erofs_buf *buf,
 	*lengthp = len;
 
 	for (i = 0; i < len; i += cnt) {
-		cnt = min_t(int, sb->s_blocksize - erofs_blkoff(sb, *offset),
-			    len - i);
+		cnt = min_t(int, len - i, sb->s_blocksize -
+				erofs_blkoff(sb, buf->off + *offset));
 		ptr = erofs_bread(buf, *offset, true);
 		if (IS_ERR(ptr)) {
 			kfree(buffer);
@@ -252,16 +252,14 @@ static int erofs_read_superblock(struct super_block *sb)
 	struct erofs_sb_info *sbi = EROFS_SB(sb);
 	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
 	struct erofs_super_block *dsb;
-	void *data;
 	int ret;
 
-	data = erofs_read_metabuf(&buf, sb, 0, false);
-	if (IS_ERR(data)) {
+	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
+	if (IS_ERR(dsb)) {
 		erofs_err(sb, "cannot read erofs superblock");
-		return PTR_ERR(data);
+		return PTR_ERR(dsb);
 	}
 
-	dsb = (struct erofs_super_block *)(data + EROFS_SUPER_OFFSET);
 	ret = -EINVAL;
 	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
 		erofs_err(sb, "cannot find valid erofs superblock");
@@ -273,6 +271,11 @@ static int erofs_read_superblock(struct super_block *sb)
 		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
 		goto out;
 	}
+	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
+		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
+			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
+		goto out;
+	}
 	if (dsb->dirblkbits) {
 		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
 		goto out;
@@ -280,7 +283,7 @@ static int erofs_read_superblock(struct super_block *sb)
 
 	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
 	if (erofs_sb_has_sb_chksum(sbi)) {
-		ret = erofs_superblock_csum_verify(sb, data);
+		ret = erofs_superblock_csum_verify(sb, dsb);
 		if (ret)
 			goto out;
 	}
@@ -553,6 +556,9 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 			clear_opt(&sbi->opt, DIRECT_IO);
 		break;
 	case Opt_fsoffset:
+		if (result.uint_64 & (SECTOR_SIZE - 1))
+			return invalfc(fc, "fsoffset %llu is not " __stringify(SECTOR_SIZE) "-byte aligned",
+				       result.uint_64);
 		sbi->dif0.fsoff = result.uint_64;
 		break;
 	case Opt_inode_share:
@@ -741,9 +747,6 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 			return -EINVAL;
 		}
 	}
-	if (sbi->dif0.fsoff & (sb->s_blocksize - 1))
-		return invalfc(fc, "fsoffset %llu is not aligned to block size %lu",
-			       sbi->dif0.fsoff, sb->s_blocksize);
 
 	if (test_opt(&sbi->opt, DAX_ALWAYS) && sbi->blkszbits != PAGE_SHIFT) {
 		erofs_info(sb, "unsupported blocksize for DAX");
-- 
2.54.0 (Apple Git-157)

