Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315981;
	b=p6xgZb6TcgO0zdOXmW6GgmzKtXwLeji2rPHONh9wCsrlY5fnegKl00W4aHkmsp6HKKrC
	 HPpo3uK8sGJ2QYJ3xs/kPN8DxtC99CYBsmQRRAVAdGw0Lcf2q2IRnL2H7UVU8iph7/cCZ
	 zaBzWS2o55Oa3UEazPkAQRsYgI5Yl+aa3CiR91nY/qfenWkf1Q7AOJ82oCjTTeA+6pkSr
	 XVXh+6ug+a6/336SQzMS2vMp9zXzJ7E8K54Cb5I9b5vJ1/YanTnS4btQ43ZFgtfuh3UX2
	 nQZb+00bEuatJYX1YfE11G4mHtJk7ne5DDao7YbsCj3htlRvI3CQdVRzaIbxi0QKZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315981;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cD058g3sJqn/kBmHKLAAMyCzOrkX4p3EoDBnAUulrao=;
	b=vpVO0tdMIVooj0vkNv2w9h+ujM1e559BboD9gr1T4kqOgNxP23uv3jh2u+/dp47z+R+C
	 0kOOjxsUCM6xYyaHLzs2YpkhrMbxNf0FUrkx12RhgyTE6VwUmFsynW9pk2Q8/2wpPhVPH
	 OUBWwwpYiWgLL989L14n8z2/qb5LkVna8GWl78vGc4hlrs5un7Fc+vuN8zqrNdRlvKj3D
	 yy91UteHXBZCeqXaYrv8TLUleaZ3hJSVYnfVAFbqeh68n9g/D+H9BYs3aGBlpCBrVcVVC
	 xHqsionTEbBuuMumVtlHEAJnPxl3AiZyZHDc5eoSWB3AIbdzcrZIRLJRxT67+fzmSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=M8lZn0oH;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gUZ0otZd;
	arc=none smtp.remote-ip=125.209.209.18
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158DA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=M8lZn0oH;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=gUZ0otZd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796315979;
	bh=yfRhqQhRI+Z+Z10q92zivONyxlXnqfqw0IgcFQDZ9m4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=M8lZn0oHieLsvtPT6/8NUhTVAoEQVSoUVsuSNdPiMNn2pifLWtX+I7Tn6nuGgUT8G
	 hROYyttUWColGGPdLplYlRPXmVyzq+XqCV3ZAOmqCjyc9CWwz2iz+89zesRjQviMgK
	 wDzNuE7OV0pylfKgFSS0IAr3tUxFftvFZp2e5MLf7h+A8gR0HwqLfLsAJvEg4SAiJ3
	 EDpHzhFf6S+0jmnNt3mv642llc5tJKAt1dRgshJq+aYMS5OrCWb7ZM4G1bcrvDGBTp
	 sFVoFdBBsGhnoojJJzQXjIZEgKuuRGIxG1N9uPani0sWfI2ftA226yhDWEbW60eKgF
	 7fcqEyBLdtWmg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id FdneApSeQ++L1ubjy1hE5Q
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 16:39:39 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796315979; bh=yfRhqQhRI+Z+Z10q92zivONyxlXnqfqw0IgcFQDZ9m4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=gUZ0otZdeZ6i5S8uSbDxUFtpSKHfxAPik62jlNPJ+dVocGTkSKyvH5A7Yg5GTpCev
	 F+6ZLnFM1EeIB2LOgbJ7dXLg2NVEI1rhLYiuGxpxcuwMjFSOttah6wg9tqgDxDTwu0
	 aFqSrkM7AvAeR8Lg0a8Rzhp3+FCd1ryCuVK04TH5l08cfLvMzz16IVdHG0YdvoNqsS
	 3nSpb6Y49989khg/QV2Pkj10bUh5lG3qzYmI1SpggglvuQaID8MWywTqGywgS9l7sU
	 ObI9adF85amZrhM8TvsfuS9yzQZD12c5wtYms+7i4w77l/b8Ldx22PIf4YqisCvX8B
	 1ZeizGP09uVxQ==
X-Session-ID: nYd4qNDJSVqHMpVpWX5JYQ
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: I9K/KoMlFqJZ+HmlFqEq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id nYd4qNDJSVqHMpVpWX5JYQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:39:39 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] udf: reject VAT extents on virtual partitions
Date: Fri,  4 Dec 2026 01:39:38 +0900
Message-ID: <179620182404.1864269.501775410872007864@skku.edu>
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

A VAT inode is addressed through a physical partition. Its recorded data
extents can still name a virtual partition, however. Translating such an
extent reads the VAT itself and recursively re-enters udf_map_block() until
the kernel stack overflows.

Reject virtual-partition extents while mapping the VAT inode.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducers create and mount crafted UDF images whose VAT inode has
a recorded extent on its own virtual partition. Mounting either image
requires root in the initial namespace. Both the UDF 1.50 and UDF 2.00
translation paths recurse until the kernel stack is exhausted.

The decoded UDF 1.50 trace is:

  BUG: TASK stack guard page was hit at ffa0000000e87f68
  RIP: udf_map_block (fs/udf/inode.c:349)
  Call Trace:
   udf_bread (fs/udf/inode.c:1252)
   udf_get_pblock_virt15 (fs/udf/partition.c:79)
   udf_map_block (fs/udf/inode.c:370)
   udf_bread (fs/udf/inode.c:1252)
   udf_get_pblock_virt15 (fs/udf/partition.c:79)
   udf_map_block (fs/udf/inode.c:370)
   udf_read_ptagged (fs/udf/misc.c:256)
   udf_fill_super (fs/udf/super.c:2392)
   get_tree_bdev_flags (fs/super.c:1821)

The patch was tested on v7.4-rc5 and rebased onto linux-fs commit
ffe1e23e5036 ("Pull udf partition freeing fix.").

 fs/udf/inode.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 8f1f7c3da725..c3a54f32847c 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -369,6 +369,21 @@ static int udf_map_block(struct inode *inode, struct udf_map_rq *map)
 		if (ret < 0)
 			goto out_read;
 		if (ret > 0 && etype == (EXT_RECORDED_ALLOCATED >> 30)) {
+			struct udf_sb_info *sbi = UDF_SB(inode->i_sb);
+			u16 partition = eloc.partitionReferenceNum;
+
+			if (inode == sbi->s_vat_inode &&
+			    partition < sbi->s_partitions &&
+			    (sbi->s_partmaps[partition].s_partition_type ==
+							UDF_VIRTUAL_MAP15 ||
+			     sbi->s_partmaps[partition].s_partition_type ==
+							UDF_VIRTUAL_MAP20)) {
+				udf_err(inode->i_sb,
+					"VAT data extent uses virtual partition %u\n",
+					partition);
+				ret = -EFSCORRUPTED;
+				goto out_read;
+			}
 			map->pblk = udf_get_lb_pblock(inode->i_sb, &eloc,
 							offset);
 			map->oflags |= UDF_BLK_MAPPED;
-- 
2.43.0

