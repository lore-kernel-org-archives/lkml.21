Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316624;
	b=BTDbF9lJ9naiybayN6WIqlDL3GrRD0Bsh771igHBdDcnSI9aiFxY/tPSGKC0OGqkTTtI
	 wJ3fOvXIizHMFEYemlrfgpY82+Wz8m1JleIVJuWuVp8DqQW4LaOCm6FLg707/nKB923Am
	 8nwawytpFaLoWtjXL7DSYWyccY2Lp93KLZlszC2NKJTscAVdUHuq05gZY0gHSiZ58MRn5
	 FBydhzUKqukye/CD5+MOnO1L7cL21FXOed2t8Q3npwSTecZg/86HZYahKxEe6OcD8+41K
	 2E6bak0mgRZfr8UQAFI42+hU6IhO8Vj2I9nyZkxcKzpXGEAeszd0G9jqo3cRmMY+5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316624;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j6PO4EiDtcgyDuDtdo+dyZrtqqZIKgfjzoMlmXxyEZw=;
	b=LTvWdhShFZ71bjr3RefXlf42kXSyawF81MAVFSmRSAB0TgPMOZwsq0FpwdTiQtHYlY+k
	 HnGmPM/i2VGmLi+uO3bPzXJquuRMLndRlH3ezsGiWkBA89eQ8AeZc21TKr6Tn4QP1xzMw
	 7tRbGD+ngxdIDe3wBAbYQv607Y3WyPIcv9UjC5qHqeJlPw/TSM6bOyEdv+oO1qK/h3hvp
	 R24UtkP1n7L58Zls+tcafdcbl8wyHvA/UbuxUQWJ0kBYFFOKdsXah2sK61Fg5Q+LrCVVh
	 5ono2hKsoZYGEm0PfEc7bDtUFw7IY/2RuysDhAP4Xf1iBdiID+DsWeBmZmNCJLCq8xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JLljf4Oi;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="L/kZWGJh";
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56B1606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B56B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=JLljf4Oi;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=L/kZWGJh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316622;
	bh=77ZZ5RYub4bnpj31TlzaT2Gtbl3d90N+kspVu525VlQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=JLljf4OiG/J5PFx52VCuPfo2N6KyvOdF3xfWqJrwZG0RnaR0lMNKggeT9+TDVONk/
	 PQYMxHZRMn1LiOEoyx1kJC08G2hdsCy3CGolFU8r+b9Is64D5nVmeTEfENXhFlCVAU
	 qBnB/Kri0Z2DNjZ5xHmapR/wH2llXBn5vX9LMbiIsEPmA5Sg2W6UT2866b6H2tslrZ
	 y6YNMIoMdmSWw+Pe+uc/dlcB1WxJmGiHwqK1w9BAiNvwIkqurHpKdKXxzKKwLDwll3
	 MSJyN/ara0qodB3WLfTlDSc8gv6+HC6qj1G7zHafo67lwpjB3UBtusup93S1pw65+M
	 P8ZUROmJDnbBA==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id uYYmn2vVRI6W7eB2z0iXEw
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:50:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316622; bh=77ZZ5RYub4bnpj31TlzaT2Gtbl3d90N+kspVu525VlQ=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=L/kZWGJh4y0JzG2OP1K/qy7q4X0ee1gcSAzos5AhLkmRhI/hN8xKmDbWAQMYcy9q0
	 C9Ez/sZOSt1jnJdYa1LR+HwoFCFSihwl2qh90YDuVBI11S+Ef+0xVZ0q5D+cYRepcy
	 EOUpEh2nJBeyXep7ggAs+tBzj4xeyemD8S2dH1DjqPRK4qBZyojuoo3mb3XnnTd842
	 t5n6+21H6Dp48B/1v2hlvfu2VeP+6M8OluPglNQiCJ+adG2jTq3dETTiDF4JBC+84a
	 SsIino9fbsJIgi9lhaKAu48PNDjiXZAj3cmfBYNoY98TIByW7oU/IGIEMaGMA51z9L
	 IXVEPaSVc8kbw==
X-Session-ID: 1wOptZkCQrmZb9QUILRGqA
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Iwb/KoMlFqJZ+HmwKoUd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 1wOptZkCQrmZb9QUILRGqA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:50:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] udf: reserve extent slots before insertion
Date: Fri,  4 Dec 2026 01:50:21 +0900
Message-ID: <179614474316.1073625.8098996749392452258@skku.edu>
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

udf_insert_aext() shifts allocation descriptors in place and only then
calls udf_add_aext() for the displaced tail.  If the file entry is full
and allocating an indirect allocation extent fails, the old tail has
already been overwritten.  inode_getblk() returns -ENOSPC with a
partially shifted extent list and also leaks the data block allocated for
the failed write.  A later truncate observes the broken list:

  WARNING: fs/udf/truncate.c:225 at udf_truncate_extents
  RIP: udf_truncate_extents (fs/udf/truncate.c:225)
  Call Trace:
   udf_setsize (fs/udf/inode.c:1326)
   udf_setattr (fs/udf/file.c:238)
   notify_change (fs/attr.c:556)
   do_truncate (fs/open.c:68)
   do_ftruncate (fs/open.c:194)
   ksys_ftruncate (fs/open.c:206)

Reserve all descriptor slots at the end of the list before changing
existing descriptors.  Roll back any partial reservation on failure,
then rotate the new descriptors into place only after the reservation
succeeds.  Also release a newly allocated data block when the reservation
fails with -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer formats and mounts a
small UDF image, fills its allocation descriptors, and leaves one free
block before a write needs both a data block and an indirect allocation
extent.  With the patch the write returns -ENOSPC without changing the
extent list or leaking the data block, and truncation completes cleanly.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against mainline 19cc08c1a6a6.

 fs/udf/inode.c | 128 ++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 101 insertions(+), 27 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 29900065673c..2c83c3be714d 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -53,8 +53,8 @@ struct udf_map_rq;
 static umode_t udf_convert_permissions(struct fileEntry *);
 static int udf_alloc_i_data(struct inode *inode, size_t size);
 static int inode_getblk(struct inode *inode, struct udf_map_rq *map);
-static int udf_insert_aext(struct inode *, struct extent_position,
-			   struct kernel_lb_addr, uint32_t);
+static int udf_insert_aexts(struct inode *, struct extent_position,
+			     struct kernel_long_ad *, unsigned int);
 static void udf_split_extents(struct inode *, int *, int, udf_pblk_t,
 			      struct kernel_long_ad *, int *);
 static void udf_prealloc_extents(struct inode *, int, int,
@@ -743,6 +743,7 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	udf_pblk_t goal = 0, pgoal = 0;
 	int lastblock = 0;
 	bool isBeyondEOF = false;
+	bool newblock_allocated = false;
 	int ret = 0;
 
 	prev_epos.offset = udf_file_entry_alloc_offset(inode);
@@ -909,6 +910,7 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 				goal, &ret);
 		if (!newblocknum)
 			goto out_free;
+		newblock_allocated = true;
 		if (isBeyondEOF)
 			iinfo->i_lenExtents += inode->i_sb->s_blocksize;
 	}
@@ -929,8 +931,20 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	 * of extents is greater than the old number, and deleting extents if
 	 * the new number of extents is less than the old number */
 	ret = udf_update_extents(inode, laarr, startnum, endnum, &prev_epos);
-	if (ret < 0)
+	if (ret < 0) {
+		if (ret == -ENOSPC && newblock_allocated) {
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
@@ -1210,17 +1224,11 @@ static int udf_update_extents(struct inode *inode, struct kernel_long_ad *laarr,
 		for (i = 0; i < (startnum - endnum); i++)
 			udf_delete_aext(inode, *epos, NULL);
 	} else if (startnum < endnum) {
+		err = udf_insert_aexts(inode, *epos, laarr,
+					 endnum - startnum);
+		if (err < 0)
+			return err;
 		for (i = 0; i < (endnum - startnum); i++) {
-			err = udf_insert_aext(inode, *epos,
-					      laarr[i].extLocation,
-					      laarr[i].extLength);
-			/*
-			 * If we fail here, we are likely corrupting the extent
-			 * list and leaking blocks. At least stop early to
-			 * limit the damage.
-			 */
-			if (err < 0)
-				return err;
 			err = udf_next_aext(inode, epos, &laarr[i].extLocation,
 				      &laarr[i].extLength, &tmpetype, 1);
 			if (err < 0)
@@ -2367,27 +2375,93 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 	return 1;
 }
 
-static int udf_insert_aext(struct inode *inode, struct extent_position epos,
-			   struct kernel_lb_addr neloc, uint32_t nelen)
+static int udf_insert_aexts(struct inode *inode, struct extent_position epos,
+			    struct kernel_long_ad *extents,
+			    unsigned int nr_insertions)
 {
-	struct kernel_lb_addr oeloc;
-	uint32_t oelen;
+	struct extent_position end = epos;
+	struct extent_position reserved_pos = {};
+	struct kernel_long_ad carry[EXTENT_MERGE_SIZE];
+	struct kernel_long_ad old;
+	struct kernel_lb_addr tail_loc;
+	uint32_t tail_len;
+	unsigned int nr_extents = 0;
+	unsigned int reserved = 0;
+	unsigned int i;
+	int adsize;
 	int8_t etype;
 	int ret;
 
-	if (epos.bh)
+	if (UDF_I(inode)->i_alloc_type == ICBTAG_FLAG_AD_SHORT)
+		adsize = sizeof(struct short_ad);
+	else if (UDF_I(inode)->i_alloc_type == ICBTAG_FLAG_AD_LONG)
+		adsize = sizeof(struct long_ad);
+	else
+		return -EIO;
+
+	if (epos.bh) {
 		get_bh(epos.bh);
+		get_bh(end.bh);
+	}
 
-	while (1) {
-		ret = udf_next_aext(inode, &epos, &oeloc, &oelen, &etype, 0);
-		if (ret <= 0)
-			break;
-		udf_write_aext(inode, &epos, &neloc, nelen, 1);
-		neloc = oeloc;
-		nelen = (etype << 30) | oelen;
+	while ((ret = udf_next_aext(inode, &end, &tail_loc, &tail_len,
+				    &etype, 1)) > 0) {
+		tail_len |= (uint32_t)etype << 30;
+		nr_extents++;
+	}
+	if (ret < 0)
+		goto out;
+
+	for (i = 0; i < nr_insertions; i++) {
+		struct kernel_long_ad *append = nr_extents ? NULL : &extents[i];
+
+		ret = udf_add_aext(inode, &end,
+				    append ? &append->extLocation : &tail_loc,
+				    append ? append->extLength : tail_len, 1);
+		if (ret < 0)
+			goto rollback;
+		if (!reserved) {
+			reserved_pos = end;
+			reserved_pos.offset -= adsize;
+			if (reserved_pos.bh)
+				get_bh(reserved_pos.bh);
+		}
+		reserved++;
 	}
-	if (ret == 0)
-		ret = udf_add_aext(inode, &epos, &neloc, nelen, 1);
+	if (!nr_extents)
+		goto out;
+
+	memcpy(carry, extents, nr_insertions * sizeof(*carry));
+	for (i = 0; i < nr_extents; i++) {
+		ret = udf_next_aext(inode, &epos, &old.extLocation,
+				    &old.extLength, &etype, 0);
+		if (ret <= 0) {
+			if (!ret)
+				ret = -EFSCORRUPTED;
+			goto out;
+		}
+		old.extLength |= (uint32_t)etype << 30;
+		udf_write_aext(inode, &epos, &carry[0].extLocation,
+				 carry[0].extLength, 1);
+		if (nr_insertions > 1)
+			memmove(&carry[0], &carry[1],
+				(nr_insertions - 1) * sizeof(*carry));
+		carry[nr_insertions - 1] = old;
+	}
+	for (i = 0; i < nr_insertions; i++)
+		udf_write_aext(inode, &epos, &carry[i].extLocation,
+				 carry[i].extLength, 1);
+	ret = 0;
+	goto out;
+
+rollback:
+	while (reserved) {
+		reserved--;
+		udf_delete_aext(inode, reserved_pos, NULL);
+	}
+out:
+	brelse(reserved_pos.bh);
+	brelse(end.bh);
 	brelse(epos.bh);
 
 	return ret;
-- 
2.43.0

