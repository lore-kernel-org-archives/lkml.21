Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634380;
	b=NK9+iM8q6G75Cx9bY580ai33CpBGUn8ou5060ojY2hCYECzFbncjEajoEixKtGBe5ihe
	 UHMPlDevGh5shUKuIPchekLT9rBScOkavMvElMBBNThgvH8X0t5hRsbuB6R2xh71lU/2m
	 ftDeakhePi2sZ/R30w3rwavCagFE1Bz4B5QGy/IKxOLnGhb21D26mYrVds/9+azN1X76o
	 AfF5zDq+YDc5K5cXxfNB4AFSdel8S2caXAGhi65TUJ/guhahu4IIP4ozlhJOEY14Ovdew
	 HLr9reAyeXUHYujojZ075VSRbxFTCndHXoq184I4wNXSD8Wf+4JPtZTkCxirWOog8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634380;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0dOcIwOaNzL5miSEP7WHDBJI6H3UoXpeNZyGLH8sSg8=;
	b=2hJbmhAQQqc8KqCOZztOPQu81jDaB+B3v3RL1DVCfbnH3NCEr3Naolvw31GROtj3yA6G
	 AS5OKt9qwd8v1oMl4H4CII41R44ia7uMFeW5GkdaOuTKCWZqFOIuY067zmAUyvWRqufMV
	 NHer588hpoikA2WfxgNthe0qu74oKOOXNsAxe8sdqlwIngnTDmUNZFQLENIl/v3BfWmYz
	 GCKwknYfp4xIe90vwOgStNCg4y3Y5lTiRAb83DXFrIxlkkLTAfFgiyY5ihwqytryfr+Cr
	 Pw+pfeCyMWNS8mXd7f73deNYMKsxpGto/8d8JcagXlmI/np0l/8J6KlvIBGz9wUU8Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=VVCywvXT;
	arc=none smtp.remote-ip=115.124.28.208
Received: from out28-208.mail.aliyun.com (out28-208.mail.aliyun.com [115.124.28.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00029606A68F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00029606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=VVCywvXT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798634372; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=0dOcIwOaNzL5miSEP7WHDBJI6H3UoXpeNZyGLH8sSg8=;
	b=VVCywvXTG99M2rWuIJv/qX6hJM0/CjgauyZeni25QNaSYdUGInk8RvPNpE6RumHg0A1u60Mq2WxbbGByOc9kKeJ2TfTJe2kooKLbWND6UDu91czxPhsdR0vlGpBVK4p4JWU55xsuSv8B5bZ4SzVpdnqh/nsOCU6EwKyrtC2XD4XNnvKr7hu5eZbseLVsDf3oIZYErcHf0vqngO0SRU3lcAPC5RJDPS+CpF5C+ctAQCYem1Wt0IYsV+QQYu/WYwgML7N1VTj5UlEYUw3AxbChY9NxLAX9wph3b4LCcewVlOai5BXLe9nZsG2WvT+RO9tCSU/lG1dH3ZT3cESEBvCAfQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07441936|-1;BR=01201311R761S27rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.510381-0.00773459-0.481885;FP=11383371620207036899|2|1|1|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=ck@hitmux.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kZgDou1_1798634367;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kZgDou1_1798634367 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 20:39:30 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Wed, 30 Dec 2026 20:38:25 +0800
Message-ID: <20261230123826.288731-3-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
References: <20261230123826.288731-1-ck@hitmux.com>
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

fast_isolate_freepages() and fast_find_migrateblock() currently check
!data_race(area->nr_free) before acquiring zone->lock, even though both
functions only scan area->free_list[MIGRATE_MOVABLE]. When free pages at
a given order exist only in other migrate types (such as
MIGRATE_UNMOVABLE or MIGRATE_RECLAIMABLE), area->nr_free is non-zero and
compaction repeatedly acquires and releases zone->lock only to find the
MIGRATE_MOVABLE freelist empty.

Pre-check data_race(free_area_empty(area, MIGRATE_MOVABLE)) instead so
empty MIGRATE_MOVABLE freelists are skipped without taking zone->lock
and without touching area->nr_free, which is updated for all
migratetypes and typically sits in a separate cacheline on 64-bit
systems (verified with pahole on x86_64 with MIGRATE_TYPES == 5:
free_list[MIGRATE_MOVABLE] sits at offset 16 within struct free_area,
while nr_free sits at offset 80, 64 bytes apart and thus in separate
64-byte cachelines).

Keep the data_race() annotation added by commit da6d4940b75e
("mm/compaction: annotate data race for zone->free_area[order].nr_free"):
although free_area_empty() uses READ_ONCE(head->next) via list_empty(),
locked freelist reorderers (list_cut_before(), __list_cut_position(),
and list_rotate_to_front()) update freelist->next with plain stores, so
data_race() remains necessary for KCSAN. Any transient false-empty or
false-non-empty reading remains benign: both helpers are opportunistic
fast paths where skipping an order simply tries other orders or falls
back to linear scanning, while a false non-empty read merely acquires
zone->lock and observes an empty list.

Instrumenting both helpers under fragmented order-9 THP direct
compaction with unmovable/reclaimable slab pressure (1 GB 4-vCPU KVM VM,
linux-next next-20261221) shows substantial lock avoidance where
area->nr_free != 0 while MIGRATE_MOVABLE is empty (skipped / checks):

  Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
    fast_find_migrateblock():   586 /  1,033 (56.7%; 1T 62.3%, 4T 43.9%)
    fast_isolate_freepages():   471 / 10,464 ( 4.5%; 1T  2.4%, 4T 12.7%)
  Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
    fast_find_migrateblock():   965 /  2,504 (38.5%; 1T 31.1%, 4T 47.5%)
    fast_isolate_freepages(): 1,252 / 46,599 ( 2.7%; 1T  1.4%, 4T  4.8%)
  Concurrent THP + slab churn (5 runs):
    fast_find_migrateblock():   227 /    812 (28.0%)
    fast_isolate_freepages():   153 /  8,237 ( 1.9%)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 mm/compaction.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 42e490d36..2a1bffcfd 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1604,11 +1604,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
 		unsigned long high_pfn = 0;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
@@ -2040,11 +2040,11 @@ static unsigned long fast_find_migrateblock(struct compact_control *cc)
 		struct page *freepage;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
-- 
2.47.3

