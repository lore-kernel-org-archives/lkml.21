Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387147;
	b=mxJg0QZuWEjZTSLvdJBltD0A0zW+iz8f9Mq7TtxylpziUnzm7fK7Kk/+Gw+C8/g/wjXj
	 w/O3DJ7kdAHC04SPcqVH7dqWGgmRx+dBJ5v1le0KRiBSjC/CnpVbDtGL9eHEbqBF9lazX
	 YekfkuVBx1oFk//f2UkOlWCAnPm7MC/quZ3Co7Zh/oY8uzIQ5L6cKQLsTcIC7h+XwS/lX
	 mMAckHvCgJHped6Qw6n/pNp00SidGRkfOVQ4yhQt3sju9Bff0Ht+Y4guGtLCGG93ccMsz
	 kpr7FBdMenCX8NAJ+bCQmzFQYLGx/ylb0C6b+P0yGI5rQf1OytBpJkqvk/EZpUG4phg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387147;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Ahnef68bxSJ6c08jWV/5217NYERBClcqfHGgpFOoCo=;
	b=Hzgu8vF4M8k7HLA51vvFwfwfpy7OlSyeNcWNx44c8s+b9eBmdQt5z+V/7SJTp8H1Ye/f
	 Gow160q5Mc8uqGRIYJitDsvrbhZwWyqXiAyPgsiIg9sHf+Jpxa83cINJGztIOa71tZYnL
	 uESWCgfqagBDApyqhadJC9co7W40Y0TQXbtwH2+umgysTxth+L0d1IHHoKEMg32W5Hi3U
	 +q8AlkiqZZUXs+Pw/VHxGgqdAzJ01uUwkONPJn1gn9cI2ogJYSTe2I0E2rNkpinX0s1OS
	 Ch+PlEFynNxOj66i3V/6GnszQvodTcJkD6xizeT0xaOeeVLrYqBn7RJZvUevQx3qVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=vOIbJNst;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=HwQXr5fZ;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81971606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81971606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=vOIbJNst;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=HwQXr5fZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797387138;
	bh=CEDv2lEFxafFF5DPeMLfeQ1N9npySE+DPdRSH/A8FA8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=vOIbJNste6k4cV5vfCyjIKrzUTYCc9f3wlFBjhtBIf4xPvm+sqqr3WFo4LyXMVmFV
	 Sy28uxp40nrepkaLc9Epp3EO8NL5+uHf/8Y+tNgBZFk2Fftz1ciGfMjeIHrgIKiWmj
	 xp/Bil+XbqPk1lo7YFgCk7NYn89+VFDRd22ZYMzo097amTHfgtMgfLWQxPL1MpGiG/
	 MbX+YTqxhQxARlZQakiHhqkEKPGBMbus8c6cyoi6dsBeN60ktYrQnmcV8/S1hcYKc4
	 +KjVrAaytKnhNMDES6G3aWLDc+of1QsKd9YxAYVLVJIeIxW9YkgjIbPC+61ihhxGxA
	 X1qSax3sMxwoA==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id r+yhiiNeQ6mPWUrrSgDvJA
  for <linux-kernel@vger.kernel.org>;
  Wed, 16 Dec 2026 02:12:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797387138; bh=CEDv2lEFxafFF5DPeMLfeQ1N9npySE+DPdRSH/A8FA8=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=HwQXr5fZ85Asrd4dlZhuqnYtUmVbpR2xaVWfhdqmoPJpcxrATwP2O/rbnpzV9cIf0
	 gjoaTk/lbR9mxjJXM3Lf5ede/N8aAHBf3Qu1a/7KbuqDxDGNhwJAT2DfMz7feV8+qO
	 gprtFtWRYjve955QytZZDPZ593QHRywfxfkyO6HGzN/ynziECI45p2XEmHAnfN/V+B
	 d1kgyQ6LEeoKUjBz17gVftA61dfFOYo5Fa74MOQeE5g84P2rFWCHSTJWsjqyng0HOx
	 fMmsFVdZIKdfYxeQoQK56xJCn5ZhA5MoXMwgZyA+VWdOciMsH8/wYf48GvDHhfN3Qg
	 cEq2wtgFJZoXQ==
X-Session-ID: NFTxbZQCQ8+8RlB6tj54yw
X-Works-Send-Opt: wXYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAiYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: gdn9KqblFqJZ+Hm/Kqbd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id NFTxbZQCQ8+8RlB6tj54yw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 16 Dec 2026 02:12:18 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Jan Kara <jack@suse.cz>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] udf: reserve an extent slot before insertion
Date: Wed, 16 Dec 2026 11:12:16 +0900
Message-ID: <179738695259.345079.8259155716146068808@skku.edu>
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

udf_insert_aext() shifts allocation descriptors before it asks
udf_add_aext() to append the displaced final extent. If allocating an
indirect allocation extent fails, the existing list has already been
changed and loses its tail.

Walk to the end first and append a copy of the final extent to reserve one
descriptor slot. Once that succeeds, walk from the insertion point again
and shift each extent into the already reserved space.

Remember the final extent while walking: the call that ends the walk can
step through a pointer to an empty indirect block, which truncation may
leave behind, and overwrite the returned extent with that pointer.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 fs/udf/inode.c | 40 +++++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index 8f1f7c3da725..d69079fdf5c7 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -2380,24 +2380,46 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 static int udf_insert_aext(struct inode *inode, struct extent_position epos,
 			   struct kernel_lb_addr neloc, uint32_t nelen)
 {
-	struct kernel_lb_addr oeloc;
-	uint32_t oelen;
+	struct extent_position end = epos;
+	struct kernel_lb_addr eloc, oeloc = neloc;
+	u32 elen, oelen = nelen;
+	unsigned int nr_extents = 0;
+	unsigned int i;
 	int8_t etype;
 	int ret;
 
-	if (epos.bh)
+	if (epos.bh) {
 		get_bh(epos.bh);
+		get_bh(end.bh);
+	}
 
-	while (1) {
+	while ((ret = udf_next_aext(inode, &end, &eloc, &elen,
+				    &etype, 1)) > 0) {
+		oeloc = eloc;
+		oelen = ((uint32_t)etype << 30) | elen;
+		nr_extents++;
+	}
+	if (ret < 0)
+		goto out;
+
+	ret = udf_add_aext(inode, &end, &oeloc, oelen, 1);
+	if (ret < 0 || !nr_extents)
+		goto out;
+
+	for (i = 0; i < nr_extents; i++) {
 		ret = udf_next_aext(inode, &epos, &oeloc, &oelen, &etype, 0);
-		if (ret <= 0)
-			break;
+		if (ret <= 0) {
+			if (!ret)
+				ret = -EFSCORRUPTED;
+			goto out;
+		}
 		udf_write_aext(inode, &epos, &neloc, nelen, 1);
 		neloc = oeloc;
-		nelen = (etype << 30) | oelen;
+		nelen = ((uint32_t)etype << 30) | oelen;
 	}
-	if (ret == 0)
-		ret = udf_add_aext(inode, &epos, &neloc, nelen, 1);
+	ret = 0;
+out:
+	brelse(end.bh);
 	brelse(epos.bh);
 
 	return ret;
-- 
2.43.0

