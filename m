Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553562;
	b=YsL5orQW+tmFg16AAwmFCH9nUNpZmRdTCM1IiSTCGAiH8tPP0q19waFVUw6UdKEYJ2Qa
	 IAUV6sHXBJOoUgfPSEwJTv2GooMSmTDHTPC1fCIDMbkRy2nfSTAwdAhRMn3mXOfBS5cvJ
	 ZlqGOMIyJ57uPRE2+v8jKd3uG/gukL9PcZmMXbr6Mn1/hqaDrE1BSHw+LaJ/afEKW2WR2
	 RuI1Kw5iuWnpY7UP9+l5Cjd2XSQtUdauhgqlCBqUuE+4xezW7BMpTfgJJ9U1vlgF3RF41
	 ELMjiEfmDsryV9E8mRXNySTvJ6zpgFsPGofn/AZgPaYMidZ16j6UDtV2gSqfvfQCyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
	b=iCaVc9+kZiqBFYz3Gn3aJ52H5YS7zqL+tHQaoZG5fAqTiQMZxgWe2dkqdcDrsyP5ksCk
	 7muezoyxG6vovQ7+Ucf+RZ90Hb3Vqe1ZJ6eQ+SBlqiunLi5v94hc8kCzi7FVKrXCGtEDS
	 VnkauyTe15yorrO/e+bJNkoVpwxeD/LK9/G1xIrC6ERoAWZoli/2ZU/y3Ma5EgGsFW/JU
	 Y88joHjQSOvFdt7UfD1uF0yCYYlOw86IcDIDN6mNlRSYWpGIE9PQXAZJFnNM8feQdPyWV
	 O13XztT9T6bRgqqjiDWBYf3+5FbkkS9N2QlQqM03W1SoJRLkgbnc3BxfBOo4sjR35Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYdPuhuu;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CE8606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CE8606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wYdPuhuu
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7470ce351so58096665ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553561; x=1799158361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=wYdPuhuuhjRsMO8wvQISkQWYZvgbBIHi+xj1OyaCKOa+9ZGNbz1NDZtGKtp+zDyvGX
         JorvCnjJ9FKlGZff/0NvHmgrwkdoP9irP9J1/TSYEbsdkqlDuiz6HisoKzWsLAm9+mB4
         8k6vCeeN4BqVdlrQVLtzkjd4vZpc0CJL9jxEUO9SS8Ix6KEN5Hf7nSQVHSq7o3c5WEKu
         pRrF9w4mzHviwfavr2Qub6YGNfpUmKwOy3KH8BNYgGewlNI2wtnpPASmdEnotqWEE19i
         LDQPE1ev11ZW5NUFZuwy8uPr7Z/m1J8O/t8pGfCI+l7YkJfTbnAc9LiIV2hv3LLtDH7k
         zMXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553561; x=1799158361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=eMT2JF9ShX59/n2qCzRf0lUH/l9FgZ+8Iwyqk6Z5o/PxmDA6Er01538fdn2pYsjlgU
         Q5IXM/ll7rq/9UfvSFkOxM0bDuteMb16t0f9iI797EILlsbU8hlSZ5F/FvpGcO0bnRrv
         V/TOfVnMcINge4olhvrPSU5yXiNq6oZ7bp0lnZ/ZdGCA8uwNyuuFVLDhS6v1+7vl3OLD
         aQrbY1g1vNdQUBHMXmMJE7h/NIHZwkyz9I7ryn69WxUEe/1wjJ+tGYJZHF9kv+pXcGHP
         eXzeaBKwIpedCp61Y0y2IaaXJI+zTp2N2oNJsEphHErYqjRfkgBetjVdDertCLq5tnXD
         85Nw==
X-Forwarded-Encrypted: i=1; AL+hErEhxq3slKZs6kGF6yi5/mTfBqCsvrp5f70KEFnY62Uyjw2i5+p2dfb9TEnQ9IbUiBHFsijQudNXl+eplDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+/ji2UmYBCiiMvdGouHFY5u+PI22twsZgkJwELJ+DdHkkXMzU
	PnwEFuOuzi1O6/5yELxHA5QgxLWalMKCLVWL7nZ7pBLzcapcg0vdLGMYNeehVg==
X-Gm-Gg: AZFdTZeRn0ZWkcbkgYqLlKRwjzVNRdPrDcBXMO39iVeUDobU4ibR7V1IYw74/JkAakR
	mI1VID74F22SEn6ZhHlExNa4j2g0VTWlxhGd3caEKb/F31VvkNpy5IViExjM1vx3MnTSDwb8/lA
	DhOJTkS6P1aEioGPd1KWrZcmWb7V9bRn6GhPXlwkL+GYaFEn5VkKv2D3yGTB2Y5hTxQel+7iXCf
	LEO9WONc1R/KDouMoN0K5ehY+wxU5NtFqzmMxQ9eFCpEisLBsnKmTzH/Z/cksABiQynGnzgFL0a
	O+jtgDDw5fjkUPKy8L/Z0Xj4RsE/mYDnSHdlV7RzcTeOjkyC3e0xKmIOfOt05ZOFS8qIVlQi990
	KQ792M7++LleXlRAnxPA6TnyapmLTFixjHp97awCHS6/3d2bJ/R+bx2ce2zIhuYxe+P4ZEUM+T+
	Yn1wlaR/ahUCvRTFRaRBtdvLUd5sTbWIEmP/UpgmNGI6n36MxfqcI66FFbI8Pxn3sHVl1w6OyfU
	rl4MzXNSy0IRZOzcwleOycXDfhP1a+PSJUPS+R5wsKJL4f/p1hyhrOruIIVaaCHNtWrRWsHlKVn
	idx0hzK0GRbwMBJglScV4ehEIfYvZy3Uqyh+ugLv1W2OxgJWqM51F2bAz8WreMTEH4oq
X-Received: by 2002:a17:902:ec86:b0:2f8:4ac2:ef7 with SMTP id d9443c01a7336-2f84ac20f9dmr20810575ad.59.1798553561142;
        Tue, 29 Dec 2026 06:12:41 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:40 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 2/2] ntfs: write back the zeroes before a fault initializes them
Date: Tue, 29 Dec 2026 22:12:30 +0800
Message-ID: <20261229141230.1692015-3-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A fault does not hold i_rwsem, so an O_DIRECT read that flushed the page
cache before the fault zeroed the gap reads it from disk once the
initialized size covers it.  The initialized size can also reach the
disk while the write-back of the zeroes fails.  With 64K clusters, map a
4K file 48M, fallocate() it to 48M and store at 32M while O_DIRECT reads
of [0, 64K) fail: after a remount, [4K, 64K) holds old disk contents in
2 of 4 runs.

Write the zeroes back before raising the initialized size, in mmap() as
well, and fail if that fails.  An earlier write-back error that nobody
has seen yet is reported there too.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 12 ++++++++++--
 fs/ntfs/inode.c | 47 +++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 51 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e68214b8af4..e639187276cb 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1367,8 +1367,16 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to, false);
+		/*
+		 * This writes to the disk like a write fault does, so take the
+		 * same freeze protection, which nests inside mmap_lock.  On a
+		 * read-only volume leave the range to the write faults.
+		 */
+		if (NTFS_I(inode)->initialized_size < to &&
+		    !sb_rdonly(inode->i_sb) && !ntfs_emergency_state(vol)) {
+			sb_start_pagefault(inode->i_sb);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
+			sb_end_pagefault(inode->i_sb);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index a6357f675a6d..8a10cb7d3152 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2712,11 +2712,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Another flush of the range, such as a direct read, can
+		 * clear AS_EIO before this one checks it, so check against
+		 * the error sequence.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+		bool did_zero = false;
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
-		 * A fault makes nothing past @new_size visible, and its own
-		 * page holds zeroes, so keep it.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
 		clear_size = fault ? new_size :
 			     max_t(loff_t, i_size_read(vi), new_size);
@@ -2725,10 +2733,37 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		if (old_init_size < offset) {
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
+					       &did_zero, ntfs_seek_iomap_next,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (fault && did_zero) {
+				int err2;
+
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				/*
+				 * Report the error through the error sequence,
+				 * which also catches an earlier one that nobody
+				 * has seen yet, and mark it seen.  Clear AS_EIO
+				 * and AS_ENOSPC as well, as fsync() does, or the
+				 * next flush of the file fails on them again.
+				 */
+				filemap_fdatawait_range(vi->i_mapping,
+							old_init_size, offset - 1);
+				err2 = errseq_check_and_advance(&vi->i_mapping->wb_err,
+								&since);
+				if (!err)
+					err = err2;
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2746,9 +2781,9 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 
 	filemap_invalidate_lock(vi->i_mapping);
 	/*
-	 * A write fault looks at the file without this lock, so a truncate
-	 * may have shrunk it since, or made it resident: don't initialize
-	 * past the end or a resident attribute.
+	 * A page fault or mmap() looks at the file without the lock, so a
+	 * truncate may have shrunk it since, or made it resident: don't
+	 * initialize past the end or a resident attribute.
 	 */
 	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
 		loff_t size = new_size;
-- 
2.43.0

