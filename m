Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357337;
	b=1txY0EIOREpSLgtqIrFY5UzIt07HVwwkSfvXbpAICRpRJVZJGovBM0cEd5EMfRoIBGn+
	 sSKHKK8RCEUp4+ov9mjvhh5KlZfR8wViuQh0qx88Z/C3FPoc9wV8A4/oj+bYPIFiNZ37m
	 yq2/Z7jXIDG+oUjQkwyTpByLQ2N04yjJKVv7meLuhou78HOahjKeXlHqmAjGAK2waWazV
	 foW5+ypC2GNNYGxHCMyrAPnD6LTS4ifxfIjd9PQb/mlb4GCk5MzacUcFiD4reSHe5DaGl
	 ahAu+Q3bYRpg8B18II0iUdAePVE65Su3XBlSYGv6gTNP6jyGZrV/z9a3+fjFb0D4SOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357337;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=iOW3dv2ehDMtbIIMdChwHUSCz7TxVTt7bluAxgJyE74=;
	b=Rx4ROH8z7S8uBU95Nfx/WwGCaeAsJx/f2XEM4CceiqZ/MpK9cYA1RgxLb2RmAUKFHtn8
	 dJONX4J/V/VybBWJti4Uh6c6US0e5edJo5Sd7t1sXS4j8L4jxKtEmzgYJ92M9T8t7qSsU
	 tIb2tadDhGTW/GtKj//kW0WlIQoPONlh27Iw8jUKrLe2TSCZsCbMIWAdnpY8N5FXYUI+H
	 IijDeq4yxpqee0Gx57lofAyYhS2THn0K9H9huGQJ7THHG8XTiVSIB7eZRY6hnVxYH/41I
	 +gp5NUTuAF0ipeEJKFPbggfnD3wvIyRhOueqMq2/XJkg4by/OxLIAr9DTeGcWcD8ShA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=It7zfoo6;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFDB606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 07:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FFDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=It7zfoo6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798357329; bh=iOW3dv2ehDMtbIIMdChwHUSCz7TxVTt7bluAxgJyE74=;
	h=From:To:Cc:Subject:Date;
	b=It7zfoo6o7FCRVxsr8WOjGCDaeVXorVCRrqxeV6zS93oE88AMBNqbRFtqyjOOQG5X
	 eiPRsKnf6oFNiGjya4U8qjBEEef9BWEi2qrLOQ+woGuysdZWQTwOARX70rVZ9deFj6
	 Pusse7TzX4TZUF+hRAxOjgBrGmWfgttn83FUctjE=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id A87AC60D; Sun, 27 Dec 2026 15:42:07 +0800
X-QQ-mid: xmsmtpt1798357327tbwyekp78
Message-ID: <tencent_B26E8398C4C49DFB9F7410CBBABC74531D06@qq.com>
X-QQ-XMAILINFO: NwU6Bou9okj/9lXLDsNWNeebbIKafstg+DNZUIjkV+CSa25dFeG3HaMRQudGXh
	 xeJs444DrcFn+NXQdkro/WCinaxgCgQaeEsGD3G/4tJDRQfyfYi6dKua4TuIPCFKFkCGD/hFQnnp
	 Tq+NxJxjqR4H3G2N8jITevA0R0s8F8Id61GrH4ABzHPoCWHeAgAVRfx7ISuJeLcES4SWhFXrl0IU
	 0wS5EcXohiwzPf3jdMk134wSi1yC2HhPAiK66ChmZxylAW962q3ugboLA/5bYhFS2BBXiQfVAdUL
	 3+kMJmrLxLEVc/Qo4REamtroyDyI749gLxBoOTgi/N1KVFm8vHDsmMbDX15/OIAfil/UQ/pdzdGh
	 DAVirwpbKYwGJF2Jv/3qsFHk7/l2URmTOS0cn40SC9H2Q6l8WXOe1jFVxHY04ql6ttCAtYVKNmxy
	 x/1VqHCqH+IYAlQLwVHjosuf6o4regxVFZHDYQq8M8KfZuoULmhzXsqE4oVXKFOhI5rxlQn0TuN5
	 sz1j/8KzOflWhuKO1dvaJRd7U/A2t5q9/ZPLJzGdAgGXgW7IAo1QIY2AOa437l8sWVHLj2Qf7rYt
	 0QPcMnLGARSUPcOqmQJnbjgs9wkzBohaY/6I4pE2jtcCIqt+BHvrfWCjPFMwJNs5uUtPvlCXQ6A4
	 AqXYa52mfQDc7zQ0ZQ+OAsnfkxL/l53o4la596CybtGFIRtEG9oMvzx2lifgya1qnW0r7PWKIuOW
	 CB8cuIcmYf3HO1kDUN/BRXIcLlHnoUf9sPNvav2gGkF63SLYNOgT4b6U+PsGiO2GOLkg4NPfBlVd
	 spPCHwZDlDK/Myn4juWMTiksQ0IhpnGa+yTNFW9Br9cAMROg6irq13DdyoK7X2MSvEnDuqcU8pRa
	 Yt2owy5+07lHYdDAIcwrxHUreRINYpSfXNjDEaY3Kzefp2Bdg259E5fqzRbdi+xEPh4ytjLgsybQ
	 PXHX/Qmn/0DQDKnaqp2LNxHtsGjFP0pBzkJ8dJmZCp6/LaCX1UWhmPRFbb0cxiiJzvZgiIgVD5sz
	 RwLb9OzMAdn9JSFhmr6QoLH3POziGhvI14eLErm0sGowXIArdvmxqBDp2jfI4SWA94I3XUTw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Shuai Liu <847807867@qq.com>
To: jack@suse.cz
Cc: linux-kernel@vger.kernel.org,
	syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com,
	madhavansahu@gmail.com
Subject: [PATCH v2] udf: Fix WARN_ON in udf_truncate_extents() when extents end before i_size
Date: Sun, 27 Dec 2026 15:42:07 +0800
X-OQ-MSGID: <20261227074207.1041437-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

A crafted UDF image can carry an inode whose informationLength is not
covered by its allocation descriptors (e.g. i_size = 0x2000 with zero
extents). When such an inode is truncated to a size which is still
beyond the end of its extents, inode_bmap() walks to the end of the
extent list and returns 0 together with a non-zero block offset.
udf_truncate_extents() then computes a non-zero byte_offset and hits:

  WARNING: fs/udf/truncate.c:225 at udf_truncate_extents
  ...
  RIP: 0010:udf_truncate_extents+0xd79/0xef0
  Call Trace:
   udf_setsize+0xa6d/0x1090
   udf_setattr+0x412/0x6f0
   notify_change+0xd76/0x10a0
   do_truncate+0x1c2/0x250
   vfs_truncate+0x4b7/0x540
   ksys_truncate+0xf3/0x1c0

Extents ending exactly at the truncation point are however fine and
leave byte_offset == 0: when a write past EOF fails, udf_write_failed()
truncates the file back to i_size, and if i_size is block aligned the
extents end exactly there with nothing left to do. Only a non-zero
byte_offset means the extents do not cover the truncation point, which
can only happen with corrupted on-disk metadata. Report that with
udf_err() and fail the operation with -EFSCORRUPTED, consistent with
udf_extend_file() rejecting extents past EOF, while keeping silent
success for the aligned case.

Both of these early exits also leave the buffer head held by
inode_bmap() behind. The leak is reachable without a crafted image:
appending to a fragmented file whose extents spill into an allocation
extent block leaks one reference to that block for every append that
fails with ENOSPC.

Verified with QEMU: the syzbot reproducer triggers the WARN_ON on the
unpatched kernel (twice), and on the patched kernel reports

  UDF-fs: error (device loop0): udf_truncate_extents: (ino 303)
  truncation beyond EOF (i_size 4100, extents end 0)

with truncate() returning -EFSCORRUPTED and no WARNING/Oops/BUG. An
append write failing with ENOSPC when the extents end exactly at the
block-aligned i_size (udf_write_failed() truncating back after a failed
write past EOF) stays silent with the fix.

Reported-by: syzbot+0969bfaa0d6994c4c43a@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0969bfaa0d6994c4c43a
Fixes: 7e49b6f2480c ("udf: Convert UDF to new truncate calling sequence")
Suggested-by: Madhavan Sahu <madhavansahu@gmail.com>
Signed-off-by: Shuai Liu <847807867@qq.com>
---
Changes since v1:
 - Only report -EFSCORRUPTED when byte_offset is non-zero. Extents
   ending exactly at a block-aligned i_size is a healthy state reached
   via udf_write_failed() after a failed write past EOF; v1 reported
   bogus corruption there (Madhavan Sahu).
 - Describe the ENOSPC buffer head reference leak scenario in the
   changelog.

Link: https://lore.kernel.org/all/20261226045418.563-1-madhavansahu@gmail.com/
Base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
 fs/udf/truncate.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/fs/udf/truncate.c b/fs/udf/truncate.c
index 75151a59f0da..98572dfce694 100644
--- a/fs/udf/truncate.c
+++ b/fs/udf/truncate.c
@@ -217,13 +217,16 @@ int udf_truncate_extents(struct inode *inode)
 
 	ret = inode_bmap(inode, first_block, &epos, &eloc, &elen, &offset, &etype);
 	if (ret < 0)
-		return ret;
+		goto out;
 	byte_offset = (offset << sb->s_blocksize_bits) +
 		(inode->i_size & (sb->s_blocksize - 1));
 	if (ret == 0) {
-		/* We should extend the file? */
-		WARN_ON(byte_offset);
-		return 0;
+		if (byte_offset) {
+			udf_err(sb, "(ino %llu) truncation beyond EOF (i_size %llu, extents end %llu)\n",
+				inode->i_ino, inode->i_size, iinfo->i_lenExtents);
+			ret = -EFSCORRUPTED;
+		}
+		goto out;
 	}
 	epos.offset -= adsize;
 	extent_trunc(inode, &epos, &eloc, etype, elen, byte_offset);
@@ -260,8 +263,10 @@ int udf_truncate_extents(struct inode *inode)
 			epos.bh = sb_bread(sb,
 					udf_get_lb_pblock(sb, &eloc, 0));
 			/* Error reading indirect block? */
-			if (!epos.bh)
-				return -EIO;
+			if (!epos.bh) {
+				ret = -EIO;
+				goto out;
+			}
 			if (elen)
 				indirect_ext_len =
 					(elen + sb->s_blocksize - 1) >>
@@ -274,10 +279,8 @@ int udf_truncate_extents(struct inode *inode)
 		}
 	}
 
-	if (ret < 0) {
-		brelse(epos.bh);
-		return ret;
-	}
+	if (ret < 0)
+		goto out;
 
 	if (indirect_ext_len) {
 		BUG_ON(!epos.bh);
@@ -288,7 +291,7 @@ int udf_truncate_extents(struct inode *inode)
 	} else
 		udf_update_alloc_ext_desc(inode, &epos, lenalloc);
 	iinfo->i_lenExtents = inode->i_size;
-
+out:
 	brelse(epos.bh);
-	return 0;
+	return ret;
 }
-- 
2.43.0

