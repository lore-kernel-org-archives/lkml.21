Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733140;
	b=4BIQaS8CyJATrK5tpZ1tIkjfBRUn6Fd/pdj48GUOlWe+Cs60L9ArPdkYkOdkfJI4PH4w
	 +WVF/EkYEoOO1QgfVRM6Y31pI8GYJLjGD0/QnaVfUX1nrdTObFfRmTuBdgTsN+8dxt4GY
	 ojInlyu7hmw+tY6DmkFJx36LTyslMRMMD1z/EnjM58UNKyNcLiZ7AAjIx0XIYS37/epsH
	 u/sa8UcB0XtHs/sUHC76ly7CebQZK1rY0qaCP8UgYWGmbf5H60trY0c/VC5NnXM3yw3lV
	 o4aMQSq2fZKsZ1vK53ZCAks3o81nuYjB02pQZxTp3dpD4WRfXA17Y7uOedPz1xvQfdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733140;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fBzUoPhNwJtiqwrspZBhqflLUbmscthOV1b3BLsedq4=;
	b=wEa8uJvv1Nb7r5ScPzEfExqfgTC6eV2QqEoVyEVtP0IUy22XLrS8i1vB7LStR7lV+3wc
	 +70Li/Lk+DfAezMZ8HYGNgiATrFdtLLjPJsXKd3Jp5GqrdxkQEHLNXXugm73qEbo6Rzo+
	 BgEPrOvYCi63Bxv/JKEDsxuB+PIALtE3BX/TlJ8cJIMO3/Qhe41Y9OcC5ZDpsG5gzB8wZ
	 BBAZd6V+5miSwdm847ebfNQd4Q1F/d8hsfu3B+lLwd+Q9g8nVE/ibzqUb3pVGoAEQsAsK
	 xZMR4Gfv4rHEJWEY6YCKUfeKbBqvMvF4V287SfGyyV/yJFVR32hc5v9nOGAscJkeUmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=lDYvlAMy;
	arc=none smtp.remote-ip=115.124.28.59
Received: from out28-59.mail.aliyun.com (out28-59.mail.aliyun.com [115.124.28.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DFF606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DFF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=lDYvlAMy
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798733136; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fBzUoPhNwJtiqwrspZBhqflLUbmscthOV1b3BLsedq4=;
	b=lDYvlAMyBhhVsNQX2OhQOONn90VYjoSw+LU/FfvSoVGJ0mrVhB+efcdFrR25+GrHpht5enFmx37VrX+ZZCGLfNy8y4TTbD9sf+XUE4M8FwqDql5am2X/KEHwMKkHmZjeW58ujAV79AwDfv8DCb493nUf3pk5gTSYp3b6w4qrcb4/KwZJzgSzYMjiGhL4ilXQMtiWqU8vGICAu5S9vq7Hd2APCeUoap0xehxpJFbDpMncEE3g2ugBzrNNbZVMLyT2+0+0cQ12sBm87zc7wHnMu7j2cIpwvOp8MWtIDq40Ewvn/dYwmOLTW4unJ4fJM7LHC7IbhEHouL3hsnXpYAtOYQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0743664|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.510381-0.00773459-0.481885;FP=13686894662839462115|3|1|12|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=ck@hitmux.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kabSu2j_1798733132;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kabSu2j_1798733132 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 01 Jan 2027 00:05:35 +0800
From: Cao Kai <ck@hitmux.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Zi Yan <ziy@nvidia.com>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH v2 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Fri,  1 Jan 2027 00:05:30 +0800
Message-ID: <20261231160531.639079-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231131803.567383-1-ck@hitmux.com>
References: <20261231131803.567383-1-ck@hitmux.com>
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

To measure how often zone->lock acquisitions are avoided, both helpers
were instrumented on linux-next (next-20261221) in a 16-vCPU 3 GiB KVM
VM (single ZONE_DMA32) under order-9 THP direct compaction. Each run
pre-allocates 48,000 tmpfs files and 1,024 pipes, drains high-order
MIGRATE_MOVABLE blocks by touching 2,500 MiB of MADV_NOHUGEPAGE
anonymous memory and punching alternating 4 KiB MADV_DONTNEED holes,
then unlinks half the tmpfs files and closes the pipes so non-movable
and reclaimable freelists remain populated while higher-order
MIGRATE_MOVABLE freelists are mostly empty. Across 5 runs per workload,
each ratio below reports (lockless pre-checks where area->nr_free != 0
and MIGRATE_MOVABLE is empty) / (all pre-checks where area->nr_free != 0),
i.e., the percentage of baseline zone->lock acquisitions skipped:

  12 THP threads (64 MiB each) + 4 concurrent slab/pipe churn threads:
    fast_find_migrateblock(): 1,297 /  4,678 (27.7% skipped)
    fast_isolate_freepages(): 2,611 / 53,953 ( 4.8% skipped)
  16 THP threads (48 MiB each, no background churn):
    fast_find_migrateblock(): 2,552 /  6,846 (37.3% skipped)
    fast_isolate_freepages(): 6,122 / 48,022 (12.7% skipped)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
Changes since v1:
- Rewrite the benchmark/instrumentation description to remove shorthand
  labels ("720 MB frag", "5x 1T") and explicitly explain the workload
  setup and lock-avoidance percentage definition per Dev Jain's review.
- Update instrumentation counts to the 16-vCPU 3 GiB KVM setup.

 mm/compaction.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 6cfc3e063..87966cc7d 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1605,11 +1605,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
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

