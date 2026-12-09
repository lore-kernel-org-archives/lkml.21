Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800284;
	b=zbOyvfKzd01Ru2QXCNcDhJwCLVdTS1n2Hz5hAYI6qk1kk3losVyX385ikp+F5BeVYUiz
	 43qB4ehqVrcZkOELt/KF1Zeqr86lvxJsH6pE+TJ0Uzf0SQ2fJgM1hchBVrjKpetWDHGRL
	 Up5fc0RyTk0EWrjCSeZZgz2dYV9sGYNw2h8M7QthlHo9gF3Lg79DWfWgNgNASxm531UvX
	 z/HsHazpjUEFx1KoALAAgeOF5gaEZbB4IkTDjbCR+Cx8LAVNLoyZ6RcA24h3KgTtGVmfL
	 eXrc/YkalNAddPGvIOkKligghV6tT+m6FOtgc3nH8UYA2TStTGAQzq72KzkCU61PkuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800284;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rFh/LrRwXOFNKdY2UNHzM6BnyMfqb+YQw4q8ecbTby4=;
	b=0Uno7si87RdW/mx/zSYSj82Z8uhZk8W81LN/U41CvLQxeAivLii4WXj6K0Rk2yry3kni
	 hak8QsozaV9L0iHV7pF2RfLfZM2IgByw2AUztuLHKlhgsFkrmFmhB+UVfq6SA+CyCiIeL
	 eKnzXaPOYYswbdsyo6FSoay5GW4djOkjpsJLKFLxC53heRjPC5aT76ue/QMr3S7jkflfp
	 T6bRHpu3I4l9YJL9jVggsOq3ykAyI0q4+yGrMVr778rYHLtaOvyWjcRj5AMhSLRoPy+Cg
	 dpRazf+ZVThQH7Cy8X9QUZixq7VsJ4gWPpAcQaXNgCR/erGs2+C5I3wCYrCRMVm9mSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oV1gcA8R;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0EF606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oV1gcA8R
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796800273; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=rFh/LrRwXOFNKdY2UNHzM6BnyMfqb+YQw4q8ecbTby4=;
	b=oV1gcA8RwHvUtFx0Tt1sn9299tFVlNeUrypgicVSjzQvVNQrRoKcULgospjDTHLm26KJ6YoGdIEZ39esSe08XW7ahgernmFtO06E2kCgjiD5sNsyVNUT+9XvQMtOi/VEM6bg7B+vnjpvfofUM3VQr1O49L9GLJcChgGue5eYItc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R681e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XGsNgNg_1796800271;
Received: from localhost.localdomain(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsNgNg_1796800271 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 15:11:13 +0800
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
Subject: [PATCH v2 4/4] mm: shmem: avoid NULL pointer arithmetic for casefold flag
Date: Wed,  9 Dec 2026 15:10:50 +0800
Message-ID: <929afe91617ca686e3d20e58c6cb4b0c6afa7c98.1796799525.git.baolin.wang@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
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
index 7d12af659f62..b40ab9dd3671 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -4914,16 +4914,18 @@ static int shmem_parse_opt_casefold(struct fs_context *fc, struct fs_parameter *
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

