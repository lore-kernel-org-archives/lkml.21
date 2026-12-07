Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676563;
	b=p/R1WEBWK8ZOEt7UBguycNHzHvB7fL1xbSQ2YXrNPV/UGaRvbewbNLx3z26O/cudjpXZ
	 1a/e9aqcwY2DptZdHjQ7uTnJ28iM+xteUw0k7zt4n30SVg41/1/83pY7dkeXzryYng0fA
	 YgE2iXOWE6X958I38cP8SkIMxinCf6GO7jjhFvbTq8p3YoOHx368Xgjs1ku3YXycgGh2M
	 O5tM6vI6RU6CEYMZxo4hYjtx/Q4ezyc9LzVu/okQG93RP50zhOj//tVwKFMBYgqFb77u8
	 6tnrSzrXYoIB3n3WlQJj3+wvtSuy9GcH36yfqeOgpys0aVh6YWbOV5KxO1HqhZrFdUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676563;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Wgv+zJ1UBltDwOXh+2VduTbDd7kFD83pXf02jvC3gg=;
	b=Rn5JAcZrqMkjF2qH7tHNTTtBTXWPfUSw8kUKO10bIDndRDO93XZR96buMhXijkX1QjJi
	 NONnh26paTMV0x4UwVWodV6s/aDL3ggcSyvlIKk6pErJTEVPEALrGd7mzEK/Wl5hYq5NO
	 oViQh9XQgBSHYXkhEPKU33opyhoA0uM0v7jhtVAufDVICVzwAQ1lLm9L4AF2lg5svNM6y
	 ABCqPVwyYbPeglBiPIDbTUXQKkfURP8M+r6k9I9qqDO2CDOUMOlL8Xnt8p84M+8SBENXU
	 M9m6qjALk+Z09GyeJlpuV+euHsfCi7NpZ8wISvrgmDRsXw4mm+M+xDBzSnKv/j1MNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=VmV3GsXX;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=VjoWcjXo;
	arc=none smtp.remote-ip=125.209.209.19
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9490606A69E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9490606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=VmV3GsXX;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=VjoWcjXo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676558;
	bh=bVAkwopn01aBCLJANI7KMq1xlk7tvJx34ASoL5D6dSg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=VmV3GsXX+T5qrhtCKkLTJWBhM/GsdG1COASx0ribLUIPBYXZVZlKz0Ju4lXz555u/
	 ed6/s32l0DJ7o9Lg3ultAgO49sXGGS32hcttLa56UiVszPNTIrhnYIPp1bhMfUnQi9
	 rjxmFtKzQRWH1zt94D4EOggPz21Xu/Q+g3qmbXge9Uy6FCoUFjqGAVAhEuMMDLsxXR
	 3nj8PYHTIDVK6UEj1BrvUvJDIgeFo43C+Kn/U3ur0vYTzSxnfpVi0fJLL/NLFmh51K
	 EOooQGRW+xyh5vnpU4rVHIMqrGrwOBYuhHJJvp3svAn0vozIQ7YrLOcZj+RnLlGA0/
	 0pL2WkvWQVZ+Q==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id b4i-DW+uRluL3mo0Lnlyig
  for <linux-kernel@vger.kernel.org>;
  Mon, 07 Dec 2026 20:49:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676558; bh=bVAkwopn01aBCLJANI7KMq1xlk7tvJx34ASoL5D6dSg=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=VjoWcjXoKwrJCkZJPYTzAxtG9ctO9G7yviquO8PrPFlWtaouaN+dQtHjLFdV+3aK0
	 QPMTNpG0C/e9hXfKBbKrrqcqLt8BB9oS+ZdkoCKEm9jnANULm2lF5AlxUX6Y6Tfyey
	 zxRqiTCVXbwPDUirxKv59cLAjmaGGMDAc7YJIMb5V8zbuxVcPX3rbRuTuusBYGxhHf
	 UfE2SI5WR/2vmqwTZAnySMsJZhJFyDopShD8p4SZNeNvYrDZpEBI52aTzq4HtH9ZRc
	 Bv4yIEr41CDFUMRJApUr3qwTz+epGOAZbm88gaTXLgBF3wqPQqSGcXfObh6fmN1YeU
	 lCLl5n/b0VaMQ==
X-Session-ID: mWsVNHJrQranwcm8heV96Q
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqndFoMlFqJZ+Hm/Fxud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id mWsVNHJrQranwcm8heV96Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:49:18 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2] udf: validate partition mapping inode extents
Date: Tue,  8 Dec 2026 05:49:18 +0900
Message-ID: <179667007695.285824.8515013499126626881@skku.edu>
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

Mark inodes used for partition mapping and require their extents to
reference a Type 1 partition. This covers both VAT and metadata mapping
inodes.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Mark partition mapping inodes instead of checking only the VAT inode.
- Require extents of both VAT and metadata mapping inodes to reference a
  Type 1 partition.

v1: https://lore.kernel.org/all/179620182404.1864269.501775410872007864@skku.edu/

This issue was found by an LLM-guided test generator used in our research prototype.

 fs/udf/inode.c | 10 ++++++++++
 fs/udf/super.c |  3 +++
 fs/udf/udf_i.h |  3 ++-
 3 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 8f1f7c3da725..b9c58aaa8cc5 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -2373,6 +2373,16 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 			  UDF_SB(inode->i_sb)->s_partitions);
 		return -EFSCORRUPTED;
 	}
+	if (iinfo->i_part_mapping) {
+		u16 partition = eloc->partitionReferenceNum;
+		u16 type = UDF_SB(inode->i_sb)->s_partmaps[partition].s_partition_type;
+
+		if (type != UDF_TYPE1_MAP15) {
+			udf_debug("partition mapping inode extent references partition type %u\n",
+				  type);
+			return -EFSCORRUPTED;
+		}
+	}
 
 	return 1;
 }
diff --git a/fs/udf/super.c b/fs/udf/super.c
index 42d6aa339ce5..310e167147ba 100644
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
@@ -969,6 +970,7 @@ struct inode *udf_find_metadata_inode_efe(struct super_block *sb,
 		iput(metadata_fe);
 		return ERR_PTR(-EIO);
 	}
+	UDF_I(metadata_fe)->i_part_mapping = 1;
 
 	return metadata_fe;
 }
@@ -1293,6 +1295,7 @@ static void udf_find_vat_block(struct super_block *sb, int p_index,
 		ino.logicalBlockNum = vat_block - map->s_partition_root;
 		inode = udf_iget_special(sb, &ino);
 		if (!IS_ERR(inode)) {
+			UDF_I(inode)->i_part_mapping = 1;
 			sbi->s_vat_inode = inode;
 			break;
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
-- 
2.43.0

