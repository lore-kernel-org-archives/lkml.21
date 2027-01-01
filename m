Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803677;
	b=UQJ/IFZ0dFfxaE/Gi/qcX+v1bA8N8GCbkV+p5yO0GHN6VszwuCy/Y0r2SVJo0Mg11dUR
	 FjK+ULhBqpQSEqMokGWmtUvVPpsSacwczCBtnlAjjmRkv6RHe4t1mXTiNW69MXKPVquGY
	 WwWOtmzBCg90U4c2U4BXHZh4bJtbZy5E2SRW4+H8SqwjcHBQqNs9lndX4YpRsJY3BIrPv
	 lKViQtjVmfshUx5cKM5Es0feWhbCPdNXrZc3knvrkjtQtI4HTDvSac/xDZV6q+c8AsWXU
	 kAy1J9YZpC2wDKbvskgqualA19GUKhQj2nTs4ztXH6ak4LfsyOEpydHSXWDDNAuHTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
	b=Q0Vy4fpnArty7eJKxsRAgqFkjvx8/BqmTjN/6yypDE4FFjX3znwp/iXnyBCTmRI2G+Vd
	 T4mnXKalcn/BRi+YaTEElxv4Lk+OksgiUSjlpFj2uX5fus5C9c3h/xSyj4bsB/jSQT97e
	 i9TSgJ7kh3drjIHwDouazxeyZ6wc17oflr8sWV/9fdl3ACKyfILbAVo1iAgNBVH6zn+BN
	 aHqY/FHo2OZZAC5ZcuZ2bJalaJa6QqOXIMvrV5r53NAtZdqISqHrwJsoFV420R+NaGIns
	 zv6IOJck44LebfQWvsAosbnEtq/HXkj3KlqYGFx042Bm8bNkexXk/B0FC5VkvU9lk1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwQ6b4Gh;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D963A606A687
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 11:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D963A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cwQ6b4Gh
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso61283765e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 03:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803674; x=1799408474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
        b=cwQ6b4GhHdmt/9HJGvqoN8iOc1aCiBSTrNPQcLDrP70Jz8ExhbZTJHaQVzpGNRu5S+
         pY6dKHYOvAEdpc6leJDre4benLNx8IkrIcpaUXSXuSO66twiImMdTs1lASR2tV5e38lP
         4EfvpCgDWgPkvMAg+mHXKCvFu3Stfw/+UDDvqH8xNAGM471Ft3qu2F/e/NDgcAncxH3B
         MfoVf4oZCJeQZQeHgexVL0RmxdJqG8hqiripIuUt1Vs7THo+93ZWsIjiEoUw1bg3zra+
         IoroPwDXw9vYR+RMRxsr+jhyUYD7fSjGy6VNAk87X686D0TcH3KC7k/231gr1Hb5qvuq
         GOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803674; x=1799408474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2IhtFi+Z2SQ1q3QwicmSUk6zlL3zc7L5WEVGsSebyZ0=;
        b=VeYjBWHFfH1MH+Na8Gg3ByEV1dPecKkrgUe0MxW70Zr0vfAByhbnnPoooRKseYNod8
         pbe30O4Hb3ufZXPEsXoAfo/9uTBMFnC+8MADP72XwsAOlE9SmfGaKQbbYRricsOmOfaX
         rr34noxPlj2QjPoE1HkJd69oSTnDFru9642sd082fFzmlob8KTGWeqTvHgBXvhBoFBqL
         B76ele9HMH5yWqP+7NLJVsFPFP6shdCnootFhhMHVfRQhyXPwOfXGvXSWvq2I9eJzP3l
         wcUTRbb6bNwickhFF/IRgkONNI5tVxtJiHwFsQiz2WIH+5c9RBppwI7H9bCYCqCj6nOO
         6kuQ==
X-Forwarded-Encrypted: i=1; AL+hErFn8JEoq+G6UX6VFp21wPd8lTSGxLoE403UBKxCn4ef4ONJ1PEy3aoCv3zkfyAZpcjUw+MGCc4sDcw6x04=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvaNE21/0SBsB90V9TovbLkj1gs88AzR2+63wI3drYXs6wUaY
	siX0/TiituNKyfkGg4x7cFUqAFbkzXeMrx102LP9di+2hysOe273AgcceOiTgpJZ
X-Gm-Gg: AZFdTZf/Rcaf0vG1BOiXGCNsIoUDSN7EoMMKpXwWr+0rocPXF7Pf148oewiBdxBsteY
	0mnPRDQ8On1h2SyeyUZQcp1DD6ZbGPGDhatNEdRmHdSkHILuDsKE7PtJRGSXlORq4qS9D8sA5eB
	IBe2otMXSjLpLUdUxTg7HUb0J/Ok9Fes24VcoxwXAuwBiI4VOCUXANMhMIiux+Blkh5sJWViyXE
	A4Gk2fumnUb3RA4Efmj4JODZllBdAsiUFqzKMfGoNBQWS+oSbBiYhvl5Pvyrv/cz+QiYBpEkFM9
	oAdIC2sNyZKSd8XOAXtiKBva33NmbeO6PUXIoroKURtRP86JO26jvPR4ppkx13jJwvQU/Q9x4Su
	2iiVhtBW2o/Vakrg08cbMIB8NWaKEijqfdHGg2fUQU6Hd5c0iDK/0AF/FcE6h6NwR/f9xgsYyu+
	ZMneGE7nCJY6944P9q9q7BMdkUMFx+g5IWSF6JippoPUpqTY/xXtaf2WhnOwc6wBmYPkHlE13Po
	CBYds8TTj9b+B6lwKpamzGh2i++6VzqaDOWuXKWrx4s9hhZ3k23I1Cx5i4leajHSwoom/sQcxCm
	/Qh9eG3GCPFTSq+EZT90+iuJ0F5cKD19ESY=
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id 5b1f17b1804b1-4bdd2beca89mr426336505e9.0.1798803674207;
        Fri, 01 Jan 2027 03:41:14 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:41:13 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] f2fs: don't reserve a block beyond i_size when punching a hole
Date: Fri,  1 Jan 2027 13:41:09 +0200
Message-ID: <20270101114111.455182-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101114111.455182-1-karimjobeily@gmail.com>
References: <20270101114111.455182-1-karimjobeily@gmail.com>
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

fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) must not change
the file size.  On f2fs the file is larger after a power cut when the
hole starts inside the file and ends, not block aligned, in a block
that lies beyond i_size:

  # mkfs.f2fs -q -f /dev/vdb; mount /dev/vdb /mnt
  # xfs_io -f -c "pwrite -q 0 500000" -c fsync /mnt/f
  # sync
  # xfs_io -c "fpunch 0 1000000" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  500000 bytes, 8 sectors
  # xfs_io -x -c shutdown /mnt; umount /mnt; mount /dev/vdb /mnt
  # stat -c "%s bytes, %b sectors" /mnt/f
  1003520 bytes, 8 sectors

The hole ends in block 244, which lies beyond i_size.
f2fs_punch_hole() calls fill_zero() to zero the first 576 bytes of that
block, and fill_zero() reserves the block to do so.  fsync writes the
node block with the reserved block, and do_recover_data() extends
i_size to the end of that block, because the inode does not have
FADVISE_KEEP_SIZE_BIT set.  With a hole that ends 16G further, the
file is 16G large after recovery.  Without a power cut, the reserved
block stays allocated beyond i_size: these are the 8 sectors above.

Commit e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross
EOF") stopped setting the bit for every FALLOC_FL_KEEP_SIZE request
and set it where blocks are preallocated.  Commit 17cd07ae9507 ("f2fs:
fix to set KEEP_SIZE bit in f2fs_zero_range") set it again for zero
range.  Punch hole was left out.

A block that lies entirely beyond i_size has no data to zero, so do
not call fill_zero() for it.  Nothing is reserved then, and the size
stays as it is.  Today only the last block of a hole can be such a
block, because f2fs_fallocate() returns early for a hole that starts
at or beyond i_size.  The helper checks all three callers, so that it
stays correct when that early return goes away.

An AI coding assistant (Claude) was used to write the power-cut test
that found this, to find the cause, and to write this patch and its
description.

Fixes: e8ed90a6d9a4 ("f2fs: keep isize once block is reserved cross EOF")
Cc: stable@vger.kernel.org
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
 fs/f2fs/file.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 52d645c3a..23a77ddf2 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1517,6 +1517,20 @@ static void f2fs_truncate_pagecache_range(struct inode *inode,
 	truncate_inode_pages_range(mapping, start, end - 1);
 }
 
+/*
+ * Zero the part of a block that a hole covers.  A block that lies entirely
+ * beyond i_size has no data to zero.  fill_zero() would reserve it, and
+ * roll-forward recovery would then extend i_size to cover it.
+ */
+static int punch_fill_zero(struct inode *inode, pgoff_t bidx,
+					loff_t start, loff_t len)
+{
+	if (F2FS_BLK_TO_BYTES(F2FS_I_SB(inode), bidx) >= i_size_read(inode))
+		return 0;
+
+	return fill_zero(inode, bidx, start, len);
+}
+
 static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 {
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
@@ -1539,19 +1553,19 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	off_end = (offset + len) & F2FS_BLKSIZE_MASK(sbi);
 
 	if (blk_start == blk_end) {
-		ret = fill_zero(inode, blk_start, off_start,
+		ret = punch_fill_zero(inode, blk_start, off_start,
 						off_end - off_start);
 		if (ret)
 			return ret;
 	} else {
 		if (off_start) {
-			ret = fill_zero(inode, blk_start++, off_start,
+			ret = punch_fill_zero(inode, blk_start++, off_start,
 						F2FS_BLKSIZE(sbi) - off_start);
 			if (ret)
 				return ret;
 		}
 		if (off_end) {
-			ret = fill_zero(inode, blk_end, 0, off_end);
+			ret = punch_fill_zero(inode, blk_end, 0, off_end);
 			if (ret)
 				return ret;
 		}
-- 
2.43.0

