Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866626;
	b=n0ctDRJWDKCB63uosKDtseehznXLwWOzUAODM0scObk4pm1arX/nMP71eHwzfuHabXrp
	 7qalOmwestBFV/iiHJkG2Iqni9cp0tPy0Jsbik8qC5nRblndsv6f6+/WEA6+tAKkfkSZz
	 bVkHqY+D+GzBCNdxMaXbjwrTDSH9iFSz+bbvtQim0t3YuqXAz8gmi2DWdb29S4AuPRiIp
	 040cOTvICfaIgSNoQZmpsdaG2KQJn/MLpo+f5ZFUHWkockmi7nm0jcXEhqB4XwDngXgh9
	 2zD3EeGwBxW7QsWwGEwICBLycc6tLQVsuhmdPthrLIv6v/nqOvr41h217KSyCT5VdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866626;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+Fq5fRCFa0gJ6f0LOhYNfmVViDDJSrbcjal+J+dfJE=;
	b=pihanhxQ5v/Z7n5ST1CnuVOOw2BtYGYLOvBMxPRo7AqK3CLZO3CdaOYdylFD9lloLbZE
	 7MPnGFZ4TcyUTLLAPTLEvk/QPfcb2zPtzCnkL2GuVeLC6Qh94wOuR9/sTI7ctxPKa2X+T
	 QPzHttGTUZ5rzjeSNFfitVG+E5p8H3UYpiXO2MeBhHUn1SshgQntzhPBrPfiku45IHhJP
	 wd7BGu1HSG0I65YxxhrqoNzNVmH4TNjJ09oMvXXwmwSuJVwmJPqreCjQCE9KyxI65Nmfz
	 ls3bQLwuUCLt2PkLe6HMlFTqewLe4wOgsC607a5oOrIFqwyDLszLobm0YLZiDISwMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XBXT1kbz;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDEF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECDEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XBXT1kbz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796866618; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=n+Fq5fRCFa0gJ6f0LOhYNfmVViDDJSrbcjal+J+dfJE=;
	b=XBXT1kbzSZ7J72xfuknJzp8sYguvPE2ZtUUEkRHmjRkfLSxPomqCRRyL0TKbEdXAVJFtHelBhNeOSQtKOBymLB902I2g0WIGjsvIQO+mhAE4LKH/2Y1WUBIG7wPnmKVT7ljOiR69PD1oaENcgVCHQgLnDyzl3bTREB3tidyBzhE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGuxuqa_1796866615;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGuxuqa_1796866615 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:36:57 +0800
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
	azpijr@gmail.com,
	baolin.wang@linux.alibaba.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Thu, 10 Dec 2026 09:36:37 +0800
Message-ID: <cd088ce7ce71bd97cda5b81aea6d3a730b127220.1796866196.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
References: <cover.1796866196.git.baolin.wang@linux.alibaba.com>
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
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
---
 mm/shmem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/mm/shmem.c b/mm/shmem.c
index e469ead6f860..61e95d32b769 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4925,16 +4925,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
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

