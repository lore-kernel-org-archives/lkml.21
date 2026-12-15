Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339901;
	b=C1TZohoYssNVbd5iOFW2HLQinX+ORLmVS/1tDsF+k+7RvKXNWIi+N7ltczss03ezyjeg
	 g8CQlUcx92g7eOOVmjmZt8x87o+cAUD+I3RgUxCRsq+Boyr4MFKFmzosAY/R8SSRb0g06
	 KlBJczkqyM7mun1/wREw+JYpEaKN5Dsv4OwWFbnb3Rw9gBBqBatfkX3mnjFNvIhRwXE8P
	 1k/Bd0MjTNiQZGCB444xcLhEO/EBXi5/IVhvifD5a/khaOBB7F5wvJp5/FKtEHtmQhIRo
	 Cb0eT3aOICoeuTLiglVVD9U5dULcr5qdv9XAerhVGKN9rxzSvz+1lH3FD2JiaWtEUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339901;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Content-Type:To:Cc:From:
	 Message-Id:X-Original-From:X-Lms-Return-Path:X-Mailer:Subject:Date:
	 Content-Transfer-Encoding;
	bh=8qW796IYFqjoC3rPWZd0c4P4oVmSEf0qreeqctu4eh0=;
	b=3DTbx5xp/rUtrSgKdji5hPtH76/CXAG2wzyV04BQhyL2FxTXu3ScbtSElrLxst8VECSc
	 6qbC/owbNxPwRcqqjjUBVDGwxObAmdxywPRiAF/yon9YD0z7AueyoSlGMQxqy5eRWBWCN
	 Yc78BfV4/RgYHHYyHm+hA6Brpf7YPco6zexNz0xOUtzhMXXzOGVhl13DCsH/Fb27z7cyw
	 +l8Arn68sdmBZWAmzx1IjI64ZMGrAP7hbvAQQHafm5yGt4ymcXkUdIiwokwwiA0eRKFV7
	 LFZJOSk1+9FgCJLmh+goORfUUHXqdB0juoYLwU3YW/Y+ghOVkIvsbCoUkEYzNksjHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EmRqFvi9;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB0E606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=EmRqFvi9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797339895; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=8qW796IYFqjoC3rPWZd0c4P4oVmSEf0qreeqctu4eh0=;
 b=EmRqFvi9kNnsMuiDS6hg4+h6rRQL2rMUlWHvibo/aavA6rUL/J7PtKxXLz4YfilMhxBZob
 Q7nVMHo3gZ8lLb4j2SvleK3TkDHAVKSThY13OnIexOvKgLiIUcVYxahtA5fUibRrr5jH5Q
 Pr4aFbF8puPx1HiR8po0x9JSKmXAe5gl093u5bo8jyn/uLwIpn4tz4OgGsCx0J2othx7+p
 TVWfJobCriwJnIFAsFkLKGPB9Rj/QSOmPw6QDwY6ieP5iktpCCvm7Ff/MNAnn2Yjyw6E48
 0kPZsEXmvVWnlESKBNbbl9voQArABz4QtaCcozaOZRmhwvJ4t3ktkQwwEFRlZg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Muchun Song" <muchun.song@linux.dev>
Cc: "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Barry Song" <baohua@kernel.org>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, 
	"Zhongkun He" <hezhongkun.hzk@bytedance.com>
From: "Zhongkun He" <hezhongkun.hzk@bytedance.com>
Message-Id: <20261215130433.41482-1-hezhongkun.hzk@bytedance.com>
X-Original-From: Zhongkun He <hezhongkun.hzk@bytedance.com>
X-Lms-Return-Path: <lba+26b213af5+3385c5+vger.kernel.org+hezhongkun.hzk@bytedance.com>
X-Mailer: git-send-email 2.50.1
Subject: [PATCH] mm/mglru: skip tier lookup for already promoted folios
Date: Tue, 15 Dec 2026 21:04:33 +0800
Content-Transfer-Encoding: 7bit

Page table walks can promote mapped folios without moving them off
the oldest generation's list. When reclaim scans a large, hot mmap
region, sort_folio() can end up computing a tier for nearly every
folio under the LRU lock only to move it based on its generation.

Defer reading the access count and workingset bit and computing the
tier until the folio is known to be evictable and still in the
oldest generation.

In a test, aging promoted a 224 MiB mapped region of a
256 MiB file. Reclaiming 8 MiB then scanned 59,392 pages, of which
57,344 had already been promoted. Time spent scanning under the LRU
lock fell by 12.9% compared with the unmodified kernel (mean of two
per-boot medians per kernel, 12 samples per boot).

Signed-off-by: Zhongkun He <hezhongkun.hzk@bytedance.com>
---
 mm/vmscan.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index a44cdbb30569..341708f508f8 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4831,9 +4831,8 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 	int type = folio_is_file_lru(folio);
 	int zone = folio_zonenum(folio);
 	int delta = folio_nr_pages(folio);
-	int refs = folio_lru_refs(folio);
-	bool workingset = folio_test_workingset(folio);
-	int tier = lru_tier_from_refs(refs, workingset);
+	int refs, tier;
+	bool workingset;
 	struct lru_gen_folio *lrugen = &lruvec->lrugen;
 
 	VM_WARN_ON_ONCE_FOLIO(gen >= MAX_NR_GENS, folio);
@@ -4848,6 +4847,11 @@ static bool sort_folio(struct lruvec *lruvec, struct folio *folio, struct scan_c
 		return true;
 	}
 
+	/* Already-promoted folios do not need the tier decision. */
+	refs = folio_lru_refs(folio);
+	workingset = folio_test_workingset(folio);
+	tier = lru_tier_from_refs(refs, workingset);
+
 	/* protected */
 	if (tier > tier_idx || refs + workingset == BIT(LRU_REFS_WIDTH) + 1) {
 		gen = folio_inc_gen(lruvec, folio);

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.39.5
