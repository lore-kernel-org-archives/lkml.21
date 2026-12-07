Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676592;
	b=L4LeKRpF8L7U97WZjIiLjlLOQgHS1vs+2B11Pqz2DVRYwJGdr6/67LaZmwl+1jFxJExU
	 LK8THV38N8uvJDZlHfA4g9vAKq3gJccC5Unsl4B+lknYyH+jrQIfEe3ODG24ZxZM2FAlw
	 eYE5w3QhDngw7xnv409HJct6IOqQtwJ+JRnOxAHfBC+h/6r8c4upyFV8n6Mesh2VgwJgD
	 QJHdhNP1DwFkVyMGdDuKe0mOzILRRL3QCnSedAH+598aqR6gid5tlrmPTi50o807b/erP
	 UjPT9ZoeTWoc7LSEm2XyJMOLBxs9Dm5FgO9BTIe3TvOD7L3PkwDzF9Qa5vYA6b32HqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676592;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yTz5ZF48Ho6At2MP3Rg9EhyiFu23TKslh9+Fu4Y1agE=;
	b=okLepfJS5bi8uVI4Ev2osLGM69xsSRuhZwbBG/icZAXiN4XnmllUyxV37818gXy8Jlik
	 ol76AfhgthGVIFdnmFg8NmNLVCPwlENMzPJpvb+0vQa4ExYMjxrmAhDNyIAGocgPmFwSy
	 NBGgaJiNCqD+o4QkasotRP1YCsCB8AkiHIfDWP3bdWPvVMxpgwQraSN64V/MTHdRnqMQv
	 kx8B6/Oyuij5K1RO1oHLGc2VjZ06uGG6A5rLoJ+kc9Uuq2nR1vbXz51Zety3rnWUidM2n
	 PzH9ayR1agRcd997cZoBEHNyG0q45DKWIEjAYhBOwcu0U3v/jm+wOK8OOIE3BxoBXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eqkKXzJi;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=lq8tcFuM;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4FF606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=eqkKXzJi;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=lq8tcFuM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676589;
	bh=3iih2ZXZ+Bv5Rh+JDZnWBc2xK2MmO33Z36YmLX7YvDY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=eqkKXzJi7/EyxhTG6R3kVtXuzWuD97b7AwFginPUTxzUHmX+EohZC5ULDM7HauLIL
	 Wx8cTs8OUzZlRS+Ndgdaia768f0RMRAocW82qt2ED+ci7KYc9YdzNu9k3O+TLL+T9o
	 mf1JTOLNqB6btSEekIOUBiQWoyW0Iu3D812ZSoOsSoTMhXq6bRsJRSdnfs3+4tO1WK
	 vYRH7UpLIWykeuQWMqorKwkw9UE0GsPL1iVGCuBP26dX7jzs//0gQuZlGw6o2ddje5
	 KHFQAJSYKBNs+OqsMj9+GE/jgsm3JukOwWUi7WqocAUcBJk5zGNvLkOXZ8aKQqfuDK
	 qxr4p4QLcx2Iw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id ivDuJ+IhT8+7r0FzR8eIgw
  for <linux-kernel@vger.kernel.org>;
  Mon, 07 Dec 2026 20:49:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676589; bh=3iih2ZXZ+Bv5Rh+JDZnWBc2xK2MmO33Z36YmLX7YvDY=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=lq8tcFuMgxyGZukj9G7ePzEYtCwZ3ZteYvAl1Do++3kb1f7vu00MTE6XKUnrmeQEO
	 WbwX7tRoqtdhASNpv2Y7e65Lq4JknCM802FqZ/lrpAtrKBpuBwX3cqe967widnXvCt
	 GVlv0OAep+A3i2H1PGo+DHOgjU1eY4nLKlOLXx0ECqnXY6x22ORVVb72KIGBovlgyE
	 5XX2pDtG5GUqiwOCwnd5Bv5UCz05IEi9v0tjsqJ/eygrXBXQXleM+Y2ymS5lmeJRQB
	 aJ1/bOhTxOFYe9T4DCcbzlxkcF/1kgTmc7yeXP9hHIlWEaXlm5dn63ruqmeXIh2YsG
	 vcnUwoP6gxkyA==
X-Session-ID: f0AbIaOkTWe-V4cB7BRd+Q
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IdndFoMlFqJZ+HmlaAud+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id f0AbIaOkTWe-V4cB7BRd+Q
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:49:49 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] udf: free allocated block on extent update failure
Date: Tue,  8 Dec 2026 05:49:47 +0900
Message-ID: <179667007695.285824.10550816143634937135@skku.edu>
In-Reply-To: <179667007695.285824.9843629107973857081@skku.edu>
References: <179667007695.285824.9843629107973857081@skku.edu>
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

Track whether this path allocated the block and release it on any extent
update error. Also restore i_lenExtents when it was advanced for a write
beyond EOF.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/udf/inode.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 8f1f7c3da725..cd0a712346c1 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -750,6 +750,7 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	udf_pblk_t goal = 0, pgoal = 0;
 	int lastblock = 0;
 	bool isBeyondEOF = false;
+	bool newblock_allocated = false;
 	int ret = 0;
 
 	prev_epos.offset = udf_file_entry_alloc_offset(inode);
@@ -916,6 +917,7 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 				goal, &ret);
 		if (!newblocknum)
 			goto out_free;
+		newblock_allocated = true;
 		if (isBeyondEOF)
 			iinfo->i_lenExtents += inode->i_sb->s_blocksize;
 	}
@@ -936,8 +938,20 @@ static int inode_getblk(struct inode *inode, struct udf_map_rq *map)
 	 * of extents is greater than the old number, and deleting extents if
 	 * the new number of extents is less than the old number */
 	ret = udf_update_extents(inode, laarr, startnum, endnum, &prev_epos);
-	if (ret < 0)
+	if (ret < 0) {
+		if (newblock_allocated) {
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
-- 
2.43.0

