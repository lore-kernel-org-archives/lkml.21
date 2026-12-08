Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707814;
	b=nBDbglR8sei4UVM62UhrfbI4hIGZ/QtOt1+kskw8V/fzeifiZbuexNFHr2zQD2+sVDTe
	 PUUzGtrcvIECy3cUWoYz8SKl3+3oa3Y3qDdfuO4IsO8yOWDWCAFecZ36bxHiLksqZOfpl
	 NSL5+S+/cpved2L20+7bulla3m7EpXlc9KrRVoMMA6aCwXHa4KPeDQzTtQQ3Cojr+1KOV
	 6WYq7tQXenqYp8CE20oVYKsYZCGam3CmZZ6DFcjXrmzvGvAWZPCVUZmmheEqfnJ0FsFuh
	 sGo764DsU9yJZ/BNoOf6dbd0N07ONS/A7zm/dGVTdiWR5jgFkgjcmFbL8RDMrxayS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707814;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oH71n1TvA/TBLjArQLVyJotYxJCalD+LBn/tbXQSo9s=;
	b=ExNYoGjOo7una6hw5pxWDfnG8je6EDL5eFzI040EIFmLZoDPZKfAm0ZiFnlfA2a0BVwT
	 2XPXKcuPkVYCKHFtfXUFr1KGO/B75CtBhQ7Ivxr1mIi6HU7j+X4Ncu9gej/IJd6LoSk66
	 GXcXq/F1SLlBkAanGPALnp+hvzMWyRqi2XOk+AZU0SK/yEN/ROaw6Bfb3iBaFoh6yRRiN
	 ZWpS8z1gx+nSTnnFD4TiLgO09SJ9N5fbYo9v+UsgCOZBxMu6kjw+400QMYr2izLbCNdJm
	 8xKg7acB8d8KeVGmsSGTr6RAVNCU2LXycHsJ8rlj6lGWt39rB7vAhW9tGV5g+8LC2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E2ZFnPuA;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA329606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA329606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E2ZFnPuA
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796707806; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=oH71n1TvA/TBLjArQLVyJotYxJCalD+LBn/tbXQSo9s=;
	b=E2ZFnPuAEHL/w6M2p5eH/lt5Ukl2bg5Z836UfoOQ4eUFTnNIpXOSxDfQ1A/df4Jyyn1iGDHkcDdf1Ln1Ntj8TgCPGk+I5l31KnIN6ZLmHapbsuWnu69014Kt4PIuvDF4uOSQZefw8zrvzPV28FkV+apkUez7TOrd5lcXpB8SjcY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XGfixPy_1796707803;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGfixPy_1796707803 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:30:05 +0800
From: Baolin Wang <baolin.wang@linux.alibaba.com>
To: akpm@linux-foundation.org,
	david@kernel.org,
	hughd@google.com
Cc: chrisl@kernel.org,
	kasong@tencent.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Tue,  8 Dec 2026 13:29:44 +0800
Message-ID: <cf7255740274034ac3617e42b4636fd6d01ef263.1796703590.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
References: <cover.1796703590.git.baolin.wang@linux.alibaba.com>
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

A bare casefold mount option leaves param->string NULL. Computing
param->string + 5 is undefined even though latest_version skips parsing
and the resulting pointer is never dereferenced.

Compute version_str only for explicit versions, after validating the
utf8- prefix. This also avoids forming an out-of-bounds pointer for short
invalid strings. Keep the default version and error handling unchanged.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-ed476476-bdd1-4542-9007-787ae8acfd65
Fixes: 58e55efd6c72 ("tmpfs: Add casefold lookup support")
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index 074f2ef36281..319683321e2b 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4882,16 +4882,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
 	struct shmem_options *ctx = fc->fs_private;
 	int version = UTF8_LATEST;
 	struct unicode_map *encoding;
-	char *version_str = param->string + 5;
 
 	if (ctx->encoding)
 		return invalfc(fc, "casefold parameter cannot be specified twice\n");
 
 	if (!latest_version) {
+		char *version_str;
+
 		if (strncmp(param->string, "utf8-", 5))
 			return invalfc(fc, "Only UTF-8 encodings are supported "
 				       "in the format: utf8-<version number>");
 
+		version_str = param->string + 5;
 		version = utf8_parse_version(version_str);
 		if (version < 0)
 			return invalfc(fc, "Invalid UTF-8 version: %s", version_str);
-- 
2.47.3

