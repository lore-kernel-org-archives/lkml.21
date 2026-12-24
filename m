Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102182;
	b=ZJuUtm5lsZdh7/LYRturc0qKFJ7rZtYSKimIcAWu3Ks3Quhgl48s9sfRS06ripAKluoF
	 DNflWDc74Lrn2NBxkyJJnZ4F2qCvHMX3RORYc4YxevscpfnWwcACmqjXKOS7J2OKvBZj3
	 DF6DxlV1WLNsw0yyDaUxKRbxrs0XePLFbtNATHmpkpACiN/siMCwe4ufKuf4TirFAYndN
	 3X4R/rW+X71l97QBFakaVlKBmXsYkCrwu9OQKOBR3ZXC2rWF6RIQLXnB2YpsGoN4i6x8f
	 wfukqv8+8ZIznhbIhov6VXR31i07DjPxUYG/s5F49QaFsWV1bgIhHLiG95SFasn78MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ju7rYXvIR0E35Pwg/ZMOsSDkOsBEgDT5jPpv8I+xM+4=;
	b=srNRX5mz35r6m2GgLYOR40RmMDIwrWUdJNS1M2AwVmVeXmh0yHNjLv6BN/7hwHoFeUtk
	 eMof8ftNW37V11vKJZ67YRg4wwcqNZ4sLsjvU0klHCLIHbd36Tp3nOCaaEgut5dwDXZCT
	 QPYujXcXSOk4Skl0KVwP7RUob6PTk8lDQTPQjliIQtDg+i5n/ijpsua3WiS+fkn7Bc65q
	 bh+R3Wf+JDUG4HKvVvOoAXe0KkwHOZXaesoqbFDNvdauvfX7v/CAwFgAI4ShZ/Y9yFvKf
	 7XP7tmwri8Yuf9Q45OmhHfQVG1Z1rvcmvYEbP7vhJSwblKBKVGdvmEtfZZ/5Tczck9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvEr0dr1;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 288E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvEr0dr1
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso4772368c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798102181; x=1798706981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ju7rYXvIR0E35Pwg/ZMOsSDkOsBEgDT5jPpv8I+xM+4=;
        b=vvEr0dr1bXahSMh5pXlQcoVzSiaBXAaPo7IL3jjOLIYJKjR6N9HX78BwTTVFXrPzud
         7BaXH0JHai1AFhaovXTJI8qrNTU2pU4hDxDSCQsxqEd/EXDC3bPEG45SuE8q1L278LIh
         4bfWNIdOuI9rnWnLkShXLWh2TtiWT6Vtgyku+ogR/KX9mzsbMzx4jS3C+Q85wszp4uZt
         W1RCrotpz9h1Uf3UVOOQ9DkdfZwyb7IAKI/fWNitVvoIlZERdss4NGAyMYHOKGCSmF1/
         B06ytWjgEBlvTT6D61deM8d/Qh9+hHUwmfMgU9MiquoFnHyUvLOqLynXegZHmHOMT5Km
         DlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102181; x=1798706981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ju7rYXvIR0E35Pwg/ZMOsSDkOsBEgDT5jPpv8I+xM+4=;
        b=0s3A9OPpZYE45zSL+52onoXf3GwincXSJEuuYWpYQNyM43dRqGS2+fgNUYeD/tQEeJ
         Vx7+MNx12bh9KlRqQ2Ct3FTp/Xzg+BcdkhtBvaBrHkBUknOrlz6Ieoxvj6zUIKueeLuO
         SBNkNIi+TaGEIIf5EnkUk2FPqhDfPqc41gkah+H9KlR3ybjMC91W5La7TOZBt/htlSFN
         Y5mt3NvApq8jD4jga5uftFJSI+3WB13Uq4caO4sfX6PsGheyrtqGm44NUr7vUSYsWMpG
         TQi1NbAWHmyafPTcMbdxQU14MF4pg02QW/NLJD/Xt3GLyKSfQtxaNb45uGJwRiODwkxJ
         E3Zg==
X-Gm-Message-State: AB4q+uFIKYPHQbk48qspzdA7T8Bw2ySAgXiQUcadh11wUBp8c2020e/x
	Ij3wvaMakCoNTnHeQKJbMafoFdFVEzab1XfHRP7/dJNdL8NW3RxOyuKu
X-Gm-Gg: AZFdTZesJ0wb9hHEdyWlWh/jGZlhPd/ZlWVxEsUNj9H9SPXs292BNstcokTfKwX+xcG
	0FVa+wscc4fzoPVYfa1PK1JA/wYcq7scbE42089IlSyCXeQsXC5AddW9AnpuNlDQzlQjobPpkxA
	W4PH8RtkjINomNoaIB5GS5e3XTKTpygmAHwvnv96zsg9Rv8meseWgJ1q2hbu+YFQsk8PprVjoa/
	2jlwhaSsMDElxZhiA++kZZk7pnhEMxrrtjVJ/9mmGpQ8lWE1ON2BZSeVPp+JY5uKUXhpDYthHhI
	r7N7n0T/kWS9RPOT4b6+Rwi/+wTHfEFlker/z3RLGTVFNgkO3uf0/Ppt60G+7kB9icWHaDbrpqy
	cxA0nkEo/befvvRTsnBNJbT3Hl1FOv2KHLfjtC2Pf2D8PdxgxaOnqOWlpjVx2VqYroSzaoxc6ii
	TCNbjdLkHaa/lTQIpftqxl/q77Iw/w7qUxnot+M+orMjy9kWSwwxCr2XQicDDv8kk54UlA2SUPF
	nxIuGgtqCt7TAHNH+9M0w1Fm+Jz5MxAdUdeju/Z9mrETRGmhCA335SNBOarW71wU7ycO7MT2m6o
	05IsmWYfyT+HBwCn2H0XfaZB7qbLFjj6BUD3W0pFHk28IM5FwvGkvBWhruFAOndE+R73PwG6VmP
	7WQ2R
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr7692839c88.30.1798102181053;
        Thu, 24 Dec 2026 00:49:41 -0800 (PST)
Received: from LAPTOP-LJ15R92N.localdomain ([152.58.58.183])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm50285030c88.0.2026.12.24.00.49.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:49:40 -0800 (PST)
From: Akshat Rawat <akshatrawat095@gmail.com>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org,
	syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com,
	Akshat Rawat <akshatrawat095@gmail.com>
Subject: [PATCH] udf: validate allocation descriptor length alignment
Date: Thu, 24 Dec 2026 08:49:40 +0000
Message-ID: <20261224084940.412-1-akshatrawat095@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6b2c3ba4.eb87b31e.378437.0014.GAE@google.com>
References: <6b2c3ba4.eb87b31e.378437.0014.GAE@google.com>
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

udf_current_aext() checks that lengthAllocDescs in an Allocation Extent
Descriptor does not overflow or exceed the block size, and
udf_read_inode() checks that i_lenAlloc fits inside the inode buffer.
Neither checks that lengthAllocDescs / i_lenAlloc is a multiple of the
descriptor size (struct short_ad or struct long_ad), nor whether
udf_get_fileshortad() or udf_get_filelongad() stopped early on a
zero-length descriptor before reaching the end of lengthAllocDescs.

On a corrupted image this leaves epos->offset short of the end of the
descriptor region when EOF is reported, causing subsequent extent
updates in __udf_add_aext() to hit WARN_ON() and corrupt metadata:

  WARNING: fs/udf/inode.c:2150 at __udf_add_aext+0x504/0x790

Check i_lenAlloc alignment against the descriptor size in
udf_read_inode() (including TAG_IDENT_USE inodes), validate alignment,
offset bounds, and exact EOF termination in udf_current_aext(), and
bail out with -EFSCORRUPTED in __udf_add_aext() (propagating errors in
udf_setup_indirect_aext()) if these checks still fail.

Reported-by: syzbot+ef4f93af2ebe8e099af3@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ef4f93af2ebe8e099af3
Signed-off-by: Akshat Rawat <akshatrawat095@gmail.com>
---
 fs/udf/inode.c | 91 ++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 66 insertions(+), 25 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index e9de5560d..4a013d72c 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -65,6 +65,15 @@ static int udf_update_extents(struct inode *, struct kernel_long_ad *, int,
 static int udf_get_block_wb(struct inode *inode, sector_t block,
 			    struct buffer_head *bh_result, int create);
 
+static unsigned int udf_ad_size(const struct udf_inode_info *iinfo)
+{
+	if (iinfo->i_alloc_type == ICBTAG_FLAG_AD_SHORT)
+		return sizeof(struct short_ad);
+	if (iinfo->i_alloc_type == ICBTAG_FLAG_AD_LONG)
+		return sizeof(struct long_ad);
+	return 0;
+}
+
 static void __udf_clear_extent_cache(struct inode *inode)
 {
 	struct udf_inode_info *iinfo = UDF_I(inode);
@@ -1498,12 +1507,15 @@ static int udf_read_inode(struct inode *inode, bool hidden_inode)
 		       bh->b_data + sizeof(struct fileEntry),
 		       bs - sizeof(struct fileEntry));
 	} else if (fe->descTag.tagIdent == cpu_to_le16(TAG_IDENT_USE)) {
+		unsigned int adsize = udf_ad_size(iinfo);
+
 		iinfo->i_efe = 0;
 		iinfo->i_use = 1;
 		iinfo->i_lenAlloc = le32_to_cpu(
 				((struct unallocSpaceEntry *)bh->b_data)->
 				 lengthAllocDescs);
-		if (iinfo->i_lenAlloc > bs - sizeof(struct unallocSpaceEntry)) {
+		if (!adsize || iinfo->i_lenAlloc % adsize ||
+		    iinfo->i_lenAlloc > bs - sizeof(struct unallocSpaceEntry)) {
 			ret = -EFSCORRUPTED;
 			goto out;
 		}
@@ -1631,6 +1643,13 @@ static int udf_read_inode(struct inode *inode, bool hidden_inode)
 		/* File in ICB has to fit in there... */
 		if (inode->i_size > bs - udf_file_entry_alloc_offset(inode))
 			goto out;
+	} else {
+		unsigned int adsize = udf_ad_size(iinfo);
+
+		if (!adsize || iinfo->i_lenAlloc % adsize) {
+			ret = -EFSCORRUPTED;
+			goto out;
+		}
 	}
 
 	switch (fe->icbTag.fileType) {
@@ -2106,12 +2125,17 @@ int udf_setup_indirect_aext(struct inode *inode, udf_pblk_t block,
 			goto err_out;
 		cp_len |= ((uint32_t)cp_type) << 30;
 
-		__udf_add_aext(inode, &nepos, &cp_loc, cp_len, 1);
+		err = __udf_add_aext(inode, &nepos, &cp_loc, cp_len, 1);
+		if (err)
+			goto err_out;
 		udf_write_aext(inode, epos, &nepos.block,
 			       sb->s_blocksize | EXT_NEXT_EXTENT_ALLOCDESCS, 0);
 	} else {
-		__udf_add_aext(inode, epos, &nepos.block,
-			       sb->s_blocksize | EXT_NEXT_EXTENT_ALLOCDESCS, 0);
+		err = __udf_add_aext(inode, epos, &nepos.block,
+				     sb->s_blocksize | EXT_NEXT_EXTENT_ALLOCDESCS,
+				     0);
+		if (err)
+			goto err_out;
 	}
 
 	brelse(epos->bh);
@@ -2133,23 +2157,25 @@ int __udf_add_aext(struct inode *inode, struct extent_position *epos,
 {
 	struct udf_inode_info *iinfo = UDF_I(inode);
 	struct allocExtDesc *aed;
-	int adsize;
+	unsigned int adsize = udf_ad_size(iinfo);
 
-	if (iinfo->i_alloc_type == ICBTAG_FLAG_AD_SHORT)
-		adsize = sizeof(struct short_ad);
-	else if (iinfo->i_alloc_type == ICBTAG_FLAG_AD_LONG)
-		adsize = sizeof(struct long_ad);
-	else
+	if (!adsize)
 		return -EIO;
 
 	if (!epos->bh) {
-		WARN_ON(iinfo->i_lenAlloc !=
-			epos->offset - udf_file_entry_alloc_offset(inode));
+		size_t base = udf_file_entry_alloc_offset(inode);
+
+		if (WARN_ON_ONCE(epos->offset < base) ||
+		    WARN_ON_ONCE(iinfo->i_lenAlloc != epos->offset - base) ||
+		    WARN_ON_ONCE(epos->offset + adsize > inode->i_sb->s_blocksize))
+			return -EFSCORRUPTED;
 	} else {
 		aed = (struct allocExtDesc *)epos->bh->b_data;
-		WARN_ON(le32_to_cpu(aed->lengthAllocDescs) !=
-			epos->offset - sizeof(struct allocExtDesc));
-		WARN_ON(epos->offset + adsize > inode->i_sb->s_blocksize);
+		if (WARN_ON_ONCE(epos->offset < sizeof(struct allocExtDesc)) ||
+		    WARN_ON_ONCE(le32_to_cpu(aed->lengthAllocDescs) !=
+				 epos->offset - sizeof(struct allocExtDesc)) ||
+		    WARN_ON_ONCE(epos->offset + adsize > inode->i_sb->s_blocksize))
+			return -EFSCORRUPTED;
 	}
 
 	udf_write_aext(inode, epos, eloc, elen, inc);
@@ -2316,35 +2342,50 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 	struct short_ad *sad;
 	struct long_ad *lad;
 	struct udf_inode_info *iinfo = UDF_I(inode);
+	unsigned int adsize = udf_ad_size(iinfo);
+
+	if (!adsize) {
+		udf_debug("alloc_type = %u unsupported\n", iinfo->i_alloc_type);
+		return -EINVAL;
+	}
 
 	if (!epos->bh) {
+		size_t base = udf_file_entry_alloc_offset(inode);
+
 		if (!epos->offset)
-			epos->offset = udf_file_entry_alloc_offset(inode);
-		ptr = iinfo->i_data + epos->offset -
-			udf_file_entry_alloc_offset(inode) +
-			iinfo->i_lenEAttr;
-		alen = udf_file_entry_alloc_offset(inode) +
-							iinfo->i_lenAlloc;
+			epos->offset = base;
+		if (iinfo->i_lenAlloc % adsize)
+			return -EFSCORRUPTED;
+		alen = base + iinfo->i_lenAlloc;
+		if (epos->offset < base || epos->offset > alen)
+			return -EFSCORRUPTED;
+		ptr = iinfo->i_data + epos->offset - base + iinfo->i_lenEAttr;
 	} else {
 		struct allocExtDesc *header =
 			(struct allocExtDesc *)epos->bh->b_data;
+		u32 len_alloc = le32_to_cpu(header->lengthAllocDescs);
 
 		if (!epos->offset)
 			epos->offset = sizeof(struct allocExtDesc);
-		ptr = epos->bh->b_data + epos->offset;
+		if (len_alloc % adsize)
+			return -EFSCORRUPTED;
 		if (check_add_overflow(sizeof(struct allocExtDesc),
-				le32_to_cpu(header->lengthAllocDescs), &alen))
+				       len_alloc, &alen))
 			return -EFSCORRUPTED;
 
 		if (alen > epos->bh->b_size)
 			return -EFSCORRUPTED;
+		if (epos->offset < sizeof(struct allocExtDesc) ||
+		    epos->offset > alen)
+			return -EFSCORRUPTED;
+		ptr = epos->bh->b_data + epos->offset;
 	}
 
 	switch (iinfo->i_alloc_type) {
 	case ICBTAG_FLAG_AD_SHORT:
 		sad = udf_get_fileshortad(ptr, alen, &epos->offset, inc);
 		if (!sad)
-			return 0;
+			return epos->offset == alen ? 0 : -EFSCORRUPTED;
 		*etype = le32_to_cpu(sad->extLength) >> 30;
 		eloc->logicalBlockNum = le32_to_cpu(sad->extPosition);
 		eloc->partitionReferenceNum =
@@ -2354,7 +2395,7 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 	case ICBTAG_FLAG_AD_LONG:
 		lad = udf_get_filelongad(ptr, alen, &epos->offset, inc);
 		if (!lad)
-			return 0;
+			return epos->offset == alen ? 0 : -EFSCORRUPTED;
 		*etype = le32_to_cpu(lad->extLength) >> 30;
 		*eloc = lelb_to_cpu(lad->extLocation);
 		*elen = le32_to_cpu(lad->extLength) & UDF_EXTENT_LENGTH_MASK;
-- 
2.53.0

