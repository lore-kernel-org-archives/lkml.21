Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385373;
	b=BfPb8FbVzJGzAl7LMVlZ+z7t+r7TvSW/H8LF9enpl6ck5p2wd9WMU1r3GpZwVZ7WkkC1
	 ZfRYZ2cI3S1zQXf7JK387EvgmWaCGgQoefNIdL/qQ8B9qZsnOz8U7pC8miALoI/MciYdm
	 B3cIBDAzBi0owRfN10eGvq1Zbs34flOqP5PqPhMtR7b2g0ieYA7L3lnc0Vhv1f3LsfJZm
	 3q8IR/r9NTHh3NruMmeiOukUgi3noGNLGlAQjsXNEV6oaGhjZZTiGQb0OPrI37jQnKzHG
	 snQirE2OXZ9zzEZqDfMD8+wtbrUoj/LYAKEKw9c9WVkRTZjgzsY66qOh3KGWOWlYiug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385373;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DN9G4kfXO6ZmvbVNq0HHG5Xw484ubPVl8h71Rz1/j1k=;
	b=Qu7WOeB6K3y4jn7XnjtXKzJbjTbRfgfmjfJSN0HNWmS5/+Rxwqr/KyQ1bhUaDdqGcx10
	 NwXVuHxcoPbqJdWdkTfveia/Wwgh4s0Fg54mfGf/SbIpafnTmVnYranisqFfYfw1sAd23
	 LXQbImuAOQ4UG6uLLN5Zcx+gnQB4tyfQayrukGagnyxHPPQCdZb+NVmhM7ww+6FJgXvNg
	 dAu92EoCQh+W0ZNph8x8PpLEV5K9FDobZ0eVuiTUnaENtmnaAkbL1nzn9AJtdf/a4Z7BL
	 twmiiCruLVSq/xUmqwm1IVxXqxbMcysj3jSEH5t+CbA+BDirCv0xP65sKR1MjIV0vKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hQqM2dxy;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tKVHC2NB;
	arc=none smtp.remote-ip=125.209.209.17
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CD0606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:42:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CD0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=hQqM2dxy;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=tKVHC2NB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797385361;
	bh=3k++QY2yzDlZyMi+f8+2GuqRU+BzfoQRbGBQcqJ0MfE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=hQqM2dxyCkwJdbeq4PZ7d42GBmp5ISBEFkVwGaU/6A1Zm64p7bqekolR9LOkZJnE5
	 NVyzkueZF9vqJy99LMSx41GSWvwuhsgmC+zKyVaC4TBT57W2BVQy+qAKkonhBwXh3Q
	 LtoZgId9Nb53Gt14NWsxpJXiPSEEpoWw/g+9avrGLeEq+ejEQ33w6efgCMlj5WnQ9e
	 X3r7NJY51i+p9fRedo7rA5Vfgn0K4WgsWHN4jygK0KC6EZCGCivHH4qMSjTfLYjJAF
	 BnoCmT9f19sAtAwmMCYFCxACR0bwSWFGKbSj5hiRdQLJVpW66vWA7X5E/Cej3Z7v2k
	 jmzDoMFxLaVuw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id egSXCkKBTqyTSXrN3aiY1A
  for <linux-kernel@vger.kernel.org>;
  Wed, 16 Dec 2026 01:42:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797385361; bh=3k++QY2yzDlZyMi+f8+2GuqRU+BzfoQRbGBQcqJ0MfE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tKVHC2NBMtnsyx9fxgeIdLUn0MIeHPwqQ4xlgML/fAr6cOr4FxJ26rrDVw9UWRYwE
	 eXCB612hh+mRWimWROyW+yEie9YnGm8KuRT7z9MSvwdXhf0WV2ahLOIH8sKmdw7Trl
	 xlfdiyQ/ozcww38WuZCLvb5D7O11vOVHXDd7vywBli3+zscIJ8KE6X0wgfKaiHSmPA
	 hmiSsKCxWANkeVBoRfnLfBgnVNj1Yz1W3vlQW0Tq8wTAz+01X1GuBuRc4lg3xFtRY0
	 YtnQlYbSD3JYrZN1Mkv3XWrqG6fzpx9Pos10MLoMGQjh6r5LTRlNLDzzcZCub5JzaK
	 HwZeu9+2ci6Pg==
X-Session-ID: 7UIq6wiMSoy29ymv8q2YdQ
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: gqn9KqblFqJZ+HmwFovZ+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 7UIq6wiMSoy29ymv8q2YdQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 01:42:41 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3] udf: validate partition mapping inode extents
Date: Wed, 16 Dec 2026 10:42:40 +0900
Message-ID: <179733628845.164250.3608357342708101540@skku.edu>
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

VAT and metadata files translate blocks for other partitions. If one of
their own extents points to a virtual or metadata partition, resolving that
extent can recursively map the same inode until the kernel stack is
exhausted.

Mark these inodes in udf_read_inode() based on the file type in their ICB
tag and require their extents to reference a Type 1 or sparable partition.
Mapping a sparable partition only consults the sparing tables read at mount
time, so it cannot recurse. Extents that are not recorded and not allocated
are never mapped and are not checked.

The UDF 1.50 VAT has file type 0, so only hidden inodes are marked. A file
entry without a VAT file type is no longer accepted as the VAT, and a
Metadata or Metadata Mirror File entry with another file type is rejected.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Set i_part_mapping in udf_read_inode() from the file type in the ICB
  tag, before the inode is unlocked, instead of after udf_iget_special()
  returns (Jan Kara). Hidden inodes with file type 0 (UDF 1.50 VAT), 248
  (VAT), 250 (Metadata File) or 251 (Metadata Mirror File) are marked.
  The Metadata Bitmap File maps no blocks and is not marked.
- udf_find_vat_block() skips candidates that do not have a VAT file type,
  and udf_find_metadata_inode_efe() rejects an entry without a Metadata or
  Metadata Mirror File type, so neither can be used unmarked.
- The flag no longer changes after the inode is visible, so the lazily
  loaded metadata mirror inode no longer gets an unlocked bitfield write
  racing with other lookups (Sashiko).
- Also accept extents on a sparable partition: Metadata and Virtual
  partitions can sit on one, and udf_get_pblock_spar15() never maps an
  inode (Sashiko).
- Skip the check for not recorded, not allocated extents, which are never
  mapped (Sashiko).

Changes in v2:
- Mark partition mapping inodes instead of checking only the VAT inode.
- Require extents of both VAT and metadata mapping inodes to reference a
  Type 1 partition.

Based on linux-fs for_next (252f2aa6a113). Tested with crafted UDF 1.50
and 2.00 VAT images and a Metadata Mirror File whose extents loop through
the Metadata partition, with and without a mirror file type: these now
fail to mount instead of exhausting the stack. mkudffs images (UDF 1.02 to
2.60), the util-linux UDF sample images, a UDF 1.50 VAT, a VAT with an
unallocated extent, and Metadata partitions on Type 1 and sparable
partitions still mount and read.

v2: https://lore.kernel.org/all/179667007695.285824.8515013499126626881@skku.edu/
Review of v2: https://lore.kernel.org/all/6nqa24m6v7alclvffwuy2is4g6b5ijho5v5lnzq633ufzk2bja@zzhnwt564fe4/
Sashiko review of v2: https://sashiko.dev/#/patchset/179667007695.285824.8515013499126626881@skku.edu
v1: https://lore.kernel.org/all/179620182404.1864269.501775410872007864@skku.edu/
Review of v1: https://lore.kernel.org/all/szg2ogpqboyirrsojnl7t5jhzhno5jecodnyqugk45ycbtxkfh@jh2dciz2kfk2/

This issue was found by an LLM-guided test generator used in our research prototype.

 fs/udf/inode.c    | 17 +++++++++++++++++
 fs/udf/osta_udf.h |  1 +
 fs/udf/super.c    | 11 ++++++++++-
 fs/udf/udf_i.h    |  3 ++-
 4 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 8f1f7c3da725..ab0a5d2fed71 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -1635,6 +1635,12 @@ static int udf_read_inode(struct inode *inode, bool hidden_inode)
 			goto out;
 	}
 
+	iinfo->i_part_mapping = hidden_inode &&
+		(fe->icbTag.fileType == ICBTAG_FILE_TYPE_VAT15 ||
+		 fe->icbTag.fileType == ICBTAG_FILE_TYPE_VAT20 ||
+		 fe->icbTag.fileType == ICBTAG_FILE_TYPE_MAIN ||
+		 fe->icbTag.fileType == ICBTAG_FILE_TYPE_MIRROR);
+
 	switch (fe->icbTag.fileType) {
 	case ICBTAG_FILE_TYPE_DIRECTORY:
 		inode->i_op = &udf_dir_inode_operations;
@@ -2373,6 +2379,17 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 			  UDF_SB(inode->i_sb)->s_partitions);
 		return -EFSCORRUPTED;
 	}
+	if (iinfo->i_part_mapping &&
+	    *etype != (EXT_NOT_RECORDED_NOT_ALLOCATED >> 30)) {
+		u16 partition = eloc->partitionReferenceNum;
+		u16 type = UDF_SB(inode->i_sb)->s_partmaps[partition].s_partition_type;
+
+		if (type != UDF_TYPE1_MAP15 && type != UDF_SPARABLE_MAP15) {
+			udf_debug("partition mapping inode extent references partition type %u\n",
+				  type);
+			return -EFSCORRUPTED;
+		}
+	}
 
 	return 1;
 }
diff --git a/fs/udf/osta_udf.h b/fs/udf/osta_udf.h
index 157de0ec0cd5..d152ae6713c2 100644
--- a/fs/udf/osta_udf.h
+++ b/fs/udf/osta_udf.h
@@ -194,6 +194,7 @@ struct virtualAllocationTable20 {
 	/* __le32	vatEntry[]; */
 } __packed;
 
+#define ICBTAG_FILE_TYPE_VAT15		0x00U
 #define ICBTAG_FILE_TYPE_VAT20		0xF8U
 
 /* Sparing Table (UDF 2.60 2.2.12) */
diff --git a/fs/udf/super.c b/fs/udf/super.c
index 42d6aa339ce5..7ee1fc9d9946 100644
--- a/fs/udf/super.c
+++ b/fs/udf/super.c
@@ -162,6 +162,7 @@ static struct inode *udf_alloc_inode(struct super_block *sb)
 	ei->i_strat4096 = 0;
 	ei->i_streamdir = 0;
 	ei->i_hidden = 0;
+	ei->i_part_mapping = 0;
 	init_rwsem(&ei->i_data_sem);
 	ei->cached_extent.lstart = -1;
 	spin_lock_init(&ei->i_extent_cache_lock);
@@ -969,6 +970,11 @@ struct inode *udf_find_metadata_inode_efe(struct super_block *sb,
 		iput(metadata_fe);
 		return ERR_PTR(-EIO);
 	}
+	if (!UDF_I(metadata_fe)->i_part_mapping) {
+		udf_warn(sb, "metadata inode efe has wrong file type\n");
+		iput(metadata_fe);
+		return ERR_PTR(-EIO);
+	}
 
 	return metadata_fe;
 }
@@ -1292,10 +1298,13 @@ static void udf_find_vat_block(struct super_block *sb, int p_index,
 	     vat_block >= start_block - 3; vat_block--) {
 		ino.logicalBlockNum = vat_block - map->s_partition_root;
 		inode = udf_iget_special(sb, &ino);
-		if (!IS_ERR(inode)) {
+		if (IS_ERR(inode))
+			continue;
+		if (UDF_I(inode)->i_part_mapping) {
 			sbi->s_vat_inode = inode;
 			break;
 		}
+		iput(inode);
 	}
 }
 
diff --git a/fs/udf/udf_i.h b/fs/udf/udf_i.h
index fdaa88c49c2b..bc9c8bf22b1d 100644
--- a/fs/udf/udf_i.h
+++ b/fs/udf/udf_i.h
@@ -45,7 +45,8 @@ struct udf_inode_info {
 	unsigned		i_strat4096 : 1;
 	unsigned		i_streamdir : 1;
 	unsigned		i_hidden : 1;	/* hidden system inode */
-	unsigned		reserved : 24;
+	unsigned		i_part_mapping : 1;
+	unsigned		reserved : 23;
 	__u8			*i_data;
 	struct kernel_lb_addr	i_locStreamdir;
 	__u64			i_lenStreams;

base-commit: 252f2aa6a113d1aee1a42bb87981e7e013631b08
-- 
2.43.0

