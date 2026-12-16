Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387142;
	b=fnUt+eVKImEV9hH7KDl3u4OSj1pS1m4puCwxb05yBu3uGvztn0kYrTfALyCe98Ea4ZW3
	 rwgadvLFiRvsd9Oe+UdOPo4kNuaBAUsD7qzlJc7ioU0/iDwOwB4pQp3ujGXyPQdmtdI2w
	 7qCxrjuEpN63t1plNecvK2mu+s1+H9AOKxswnn9ZQ6MuGBXrul7hdvwcDd5zfHJCNYKnd
	 IkpIyjFsMFh/x3EIiyoIC7AjCLwPrIOTI6E14VeZD/n6ubBN03FsOvfMwgjP2+7kiS/Sh
	 IHxG6rlgG9rMKRYUBf0EfmCffAEpE1ysKozSoss3V4DKpqpOZy5RWCxa7S37AETacAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387142;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7GrnaXYteF2GhBByPWiar+6Pzv/ho3RRhAUwJZ9jOoI=;
	b=iZXBhV8iecf1AyqdcMOUkmXiKDqWEcddlEv9sSZ4zr6zsuTnyJrN8BQ1CTGPIZVQS5Kv
	 8YlTDFbcnAmVDsMYU+ytXt4iO29Epiw58FEKMZi0hAwTKizY9yGdxDhBR4+ezZoTBotHB
	 9OxcTOWaTksRvSfN7HEDQ9smPvYlQr0sB9/Fnl/v5X296inTHk5aws6NYPR2mXM6nXfGa
	 o0acXTzQnOtjOvPUtw0z17Sy16vFzM8XBysnAYq4OgPhGmOtXq7qk3YGKm5g5nsdv0Eel
	 GRyQ3t7KFt9/nKEtYm6LxCsyqlhKnymJds38qjluwfSWEqmhpu0SeF2Ld+A5Dy1pocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=siPqAxxD;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mX0b0ECC;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63419606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63419606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=siPqAxxD;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mX0b0ECC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797387139;
	bh=W75khhIQ2g7bZJI92uGrxTCDqjndk3OSCOWXAVR37mY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=siPqAxxDUvwxiZv4R7hMqR5FdPHEjJCzNRsw2R33yuxS7p8fMijALbTJv9L2YG8GB
	 jy3GJ4DkC76LqkECerxdc6fk1FNcrc9bxUiNcJZsO4ovFVSqX/2xBWLrbUvBSf77ME
	 5QdebdqiHyF3Jaq8hrd8IIOWesVKGOXieOA834t6He4m9U7Hou/xFSElokbQOQQ6l7
	 LSzBrvs+vcr0Jf2mT8eqQ9qGb4dztZT4IqqcLet1y+QeCe+dN/PtF1oa1WElE+1vWV
	 dyq+ACRHuZnUBkIhvH7oN9/IyvWxk5/DqKGUnQyBJa7QAHAKKXJ4SflMy31e4wiMV9
	 tI6d9PGqCDZXA==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id vjCXWRluRLKwBlKwpPD8fQ
  for <linux-kernel@vger.kernel.org>;
  Wed, 16 Dec 2026 02:12:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797387139; bh=W75khhIQ2g7bZJI92uGrxTCDqjndk3OSCOWXAVR37mY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=mX0b0ECCLXHdnD6/74iXc6PCw++zi+n/WRInIWz3fiyiSMDI755v0VHAoJRW8HDrq
	 U/nhztyLW6I4gqWW1h5dKX076w4p2Q7K730QwioW2qrbKg4zwYnA4TGgfjVMlZ+KaG
	 YWi9XRCUjLWyS87pU/Ra8/b/mIwSpoId0zkYkwOOQ5lSKKawptTWGJkhnNh8e4FHx4
	 3lW2qlBrEHjzj7x9aihyjoDH4hpoaUTAsuH+M8vQzYwPrGY8EMaFRFiERB6eYclqhZ
	 Wj4luLTQHdHD7/6XT/FPeOVkLLZsIQ00uXQIE1uz77wmqoRahN8O8nmUSIbzrY/Umh
	 wEUYd7WxTaRRQ==
X-Session-ID: VZqv4+UJQvGXRdsB-ChNsw
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: gdn9KqblFqJZ+Hm/Kqbd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id VZqv4+UJQvGXRdsB-ChNsw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 02:12:18 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] udf: free allocated block on extent update failure
Date: Wed, 16 Dec 2026 11:12:17 +0900
Message-ID: <179738695259.345079.624789450717234091@skku.edu>
In-Reply-To: <179738695259.345079.1648717225738042228@skku.edu>
References: <179738695259.345079.1648717225738042228@skku.edu>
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

inode_getblk() can allocate a data block before udf_update_extents()
updates the allocation descriptors. If that update fails, the new block
remains allocated even though the write fails.

Track whether this path allocated the block and release it when the
extent update fails before changing the extent list. Also restore
i_lenExtents when it was advanced for a write beyond EOF.

A failure after the list was changed, for example when a second insertion
cannot allocate an indirect block, may already have recorded the new block
in the list, so leave it allocated then.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/udf/inode.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index d69079fdf5c7..ef7e6e76aadb 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -61,7 +61,7 @@ static void udf_prealloc_extents(struct inode *, int, int,
 				 struct kernel_long_ad *, int *);
 static void udf_merge_extents(struct inode *, struct kernel_long_ad *, int *);
 static int udf_update_extents(struct inode *, struct kernel_long_ad *, int,
-			      int, struct extent_position *);
+			      int, struct extent_position *, bool *);
 static int udf_get_block_wb(struct inode *inode, sector_t block,
 			    struct buffer_head *bh_result, int create);
 
@@ -750,6 +750,8 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	udf_pblk_t goal = 0, pgoal = 0;
 	int lastblock = 0;
 	bool isBeyondEOF = false;
+	bool newblock_allocated = false;
+	bool changed = false;
 	int ret = 0;
 
 	prev_epos.offset = udf_file_entry_alloc_offset(inode);
@@ -916,6 +918,7 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 				goal, &ret);
 		if (!newblocknum)
 			goto out_free;
+		newblock_allocated = true;
 		if (isBeyondEOF)
 			iinfo->i_lenExtents += inode->i_sb->s_blocksize;
 	}
@@ -935,9 +938,22 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	/* write back the new extents, inserting new extents if the new number
 	 * of extents is greater than the old number, and deleting extents if
 	 * the new number of extents is less than the old number */
-	ret = udf_update_extents(inode, laarr, startnum, endnum, &prev_epos);
-	if (ret < 0)
+	ret = udf_update_extents(inode, laarr, startnum, endnum, &prev_epos,
+				 &changed);
+	if (ret < 0) {
+		if (newblock_allocated && !changed) {
+			struct kernel_lb_addr newblock = {
+				.logicalBlockNum = newblocknum,
+				.partitionReferenceNum =
+					iinfo->i_location.partitionReferenceNum,
+			};
+
+			udf_free_blocks(inode->i_sb, inode, &newblock, 0, 1);
+			if (isBeyondEOF)
+				iinfo->i_lenExtents -= inode->i_sb->s_blocksize;
+		}
 		goto out_free;
+	}
 
 	map->pblk = udf_get_pblock(inode->i_sb, newblocknum,
 				iinfo->i_location.partitionReferenceNum, 0);
@@ -1205,7 +1221,7 @@ static void udf_merge_extents(struct inode *inode, struct kernel_long_ad *laarr,
 
 static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
 			      int startnum, int endnum,
-			      struct extent_position *epos)
+			      struct extent_position *epos, bool *changed)
 {
 	int start = 0, i;
 	struct kernel_lb_addr tmploc;
@@ -1216,6 +1232,7 @@ static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
 	if (startnum > endnum) {
 		for (i = 0; i < (startnum - endnum); i++)
 			udf_delete_aext(inode, *epos, NULL);
+		*changed = true;
 	} else if (startnum < endnum) {
 		for (i = 0; i < (endnum - startnum); i++) {
 			err = udf_insert_aext(inode, *epos,
@@ -1228,6 +1245,7 @@ static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
 			 */
 			if (err < 0)
 				return err;
+			*changed = true;
 			err = udf_next_aext(inode, epos, &laarr[i].extLocation,
 				      &laarr[i].extLength, &tmpetype, 1);
 			if (err < 0)
@@ -1243,6 +1261,7 @@ static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
 
 		udf_write_aext(inode, epos, &laarr[i].extLocation,
 			       laarr[i].extLength, 1);
+		*changed = true;
 	}
 	return 0;
 }
-- 
2.43.0

