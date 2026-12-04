Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366126;
	b=tKAdlNR2hr7EqQFG1B2qH1GLP6JKuS3JFVgpxmsfJiRnuDHGXHTUMuJ/vcqgZHbC1j2/
	 eJFyoBtAJ0cTaW265tPC/6+rrAH9DmkeJDpdgGFO4/dVkHFcZj+CtsdHPmJEvfB8oD3dY
	 WClh0wLMadBLGiqn6L9HkHKA/vIlEXXUL9K7zBHITAWXTmJzZ4b4j7X0lV4t59zIs7Uls
	 e/HnH88G24AcwmxZZsCbSREWeNbFAqAK0p9cRlfKgxn9u5weFmJfeIErTY4JEtXXt7xKb
	 wt17bL5aclZ8A4Ftsl82nGq97G/Zp8FuPIvN70qISF347VYK5hQuCHacNHhuOCtu8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366126;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yoLpX5Z58k55sZN5NB78TI4f5UqaMtjl8VXd7ljhYIc=;
	b=PaZ+XIkXQtu/zMx2phresi+lMFaRcRiVyG/OE7V9o0J6D9CE3SnXUMpiHxuQT8L+Rz1s
	 gLRwpbPIDK/zvlIYmFox/axc9ZUiBrpMRnsG2Bslswugw4Sw6TSUk6P+8/qQjDDwNfWtT
	 jJrRPBO/WqPXIgdkJb3WAYZXv0f6fgNpxPj2vADnwpRdnmHWevZckcz5Hbdqg3p8+xHrA
	 A8gPmQMv40wL7J1PCmzNqbU03hIwD0wWWjDJAEQTpd1KzDFmSuVeRlq/XdvYB/r2Zo2Gu
	 dN//pBTWVpiuGsMKAV0sPS48A+E7/NdOE4ZqMVDaIFPH0lY3Cnqx11dPc69ZLK/7JUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SvP+CJut;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=BhPySS3D;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E75606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5E75606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SvP+CJut;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=BhPySS3D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366124;
	bh=dZUmUDBYD1wqvfn4NL3RF42YpZfEldWwG4tTZhcrzvI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SvP+CJutnSlrs8W42ZBhtjzF8q6W/aMWrlATP+H8SPV5tT226+lmDOhZmHV/xuE8O
	 ZPCZ/QskjB4sDWG9bIiFL5KxDOFZ/DpsyEQjZE1zDIN1d+U6kb/G9pBq9WGLg7p9er
	 0NXFh3M09KOJTrA3C6RYdD0qpu2sGUN00mYCbqtkJ1pvqKhJVOco2tzgB9j0PvezbL
	 4ld48iJmHh8Im2/PHLoJ20OczMiPae0s71a/0VQghfHKdyN0Vqai3uGbpSecb8wrgc
	 KR8jqdLqaIw6eE8tu37Lw8pnUmXlvhr8A9qTTQ+zop1/E3CqCaRD3NxQzMm2Eg6kcM
	 3ULk3b/RujMVA==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id 5bC4g1ATSlyYTQLuh6UsaA
  for <linux-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 06:35:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366124; bh=dZUmUDBYD1wqvfn4NL3RF42YpZfEldWwG4tTZhcrzvI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=BhPySS3DE3ZjyxKCNhOxULI5ief4JEpWyEYuK8KowM3NEmARH3wDWVJ/zlAvMiaE2
	 kJcnBioeDPlo/6eVRCcrXFpFoJIXHhZBEx5l+soBeYrJSKqGgeAfeKztXYKWGQvBk9
	 8Lo5l4mEtyOG6DzL709CRM4BiGepllj/xony8yzIjuSbdtsIwAQSejNVU3UFUahuBq
	 idMW8VU/4ZiuMZSu883F9qxc5srUsHvSeAXIlvVif2oJLwtZRAyGj4c6oTe4ElN9ra
	 hKUE+SE1P7A+a+nk2HIONNQy/e66UKfjaCsrZJa5a8dOhe3wUT1hrQEFuuT5i/sKRL
	 9YuxrwWXH0BQA==
X-Session-ID: fg8hD4rITVG6ywudoc4UPA
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eZYqKqMlFqJZ+HmqKobq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id fg8hD4rITVG6ywudoc4UPA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:35:23 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hfs: clamp catalog key name lengths during comparison
Date: Fri,  4 Dec 2026 15:35:23 +0900
Message-ID: <179636379461.1106205.15423253231491526241@skku.edu>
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

The catalog key comparison trusts the embedded Pascal string lengths.
A corrupt length can make hfs_strcmp() read beyond the fixed-size name
arrays, including on paths that copy keys through hfs_bnode_read_key()
without calling hfs_brec_keylen().

Clamp both operands at the format's HFS_NAMELEN limit at the comparison
boundary. This also preserves valid fixed-size catalog index keys, whose
outer key length does not describe the embedded name length exactly.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Replace the record-size equality check with Viacheslav Dubeyko's
  suggested comparison-boundary fix.
- Clamp both embedded name lengths to HFS_NAMELEN, covering keys read
  through hfs_bnode_read_key() while preserving fixed-size index keys.

v1: https://lore.kernel.org/all/179619831256.1663618.8521911735854986516@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

Tested with a multi-leaf catalog created by hformat; mounting, listing,
and looking up files continue to work.

The reproducer is attached to my reply in the v1 thread.

 fs/hfs/catalog.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
index 76924783b136..ef9787d92f5d 100644
--- a/fs/hfs/catalog.c
+++ b/fs/hfs/catalog.c
@@ -171,6 +171,7 @@ int hfs_cat_create(u32 cnid, struct inode *dir, const struct qstr *str, struct i
 int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
 {
 	__be32 k1p, k2p;
+	unsigned int len1, len2;
 
 	k1p = key1->cat.ParID;
 	k2p = key2->cat.ParID;
@@ -178,8 +179,10 @@ int hfs_cat_keycmp(const btree_key *key1, const btree_key *key2)
 	if (k1p != k2p)
 		return be32_to_cpu(k1p) < be32_to_cpu(k2p) ? -1 : 1;
 
-	return hfs_strcmp(key1->cat.CName.name, key1->cat.CName.len,
-			  key2->cat.CName.name, key2->cat.CName.len);
+	len1 = min_t(unsigned int, key1->cat.CName.len, HFS_NAMELEN);
+	len2 = min_t(unsigned int, key2->cat.CName.len, HFS_NAMELEN);
+	return hfs_strcmp(key1->cat.CName.name, len1,
+			  key2->cat.CName.name, len2);
 }
 
 static int hfs_cat_validate_found_cnid(struct hfs_find_data *fd, u32 cnid)
-- 
2.43.0

