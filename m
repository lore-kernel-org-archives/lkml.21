Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826747;
	b=Fl3fmcggPJGy830hIpEh9y0hjvLneWBqCpW7RVHZJav3KqzM0du6bzj2b1m0cRekC7QA
	 kFjXwRiCKNcYcgkz01SlDDnbFnhhdNeex+NdUSsZbvL8SQSKRGvfLxRzwEgzoiWWCja/f
	 s7ivg25BP73y5IIR5SHwB99o7QKo0K7tY28XRN5EulYooCJvHMrNMs/s1nSWIGoT3oU34
	 NBQC0jj5FcFmIWb0QkzSGc0tDSjJw8IqPoj0VRW6pyvSt8jSooshEJVUceW2HJd2vK8vV
	 4IT5Q9c2TJljd/UgUkNAHfUh7ga6tzcOewQDmqIVvremAGcq0Wo7/ELJfaVMHjRfHUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826747;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Date:Message-Id:Cc:From:
	 Mime-Version:X-Original-From:In-Reply-To:References:X-Mailer:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Content-Type;
	bh=BlqMpiptDd8sUdkaLl0Wy9z64yKZ5aoHQP8ilHAApvg=;
	b=Iajh+gPHVNFREzvVCMXEZ9NGTqlJh0TjjzYHkhmTnboIwmaCr6gytf1f5GlZ4714QkJS
	 8v5is33ReLQ7ofPvpJ6of7VEW29Miu7TLb6kJPidtUGCCImg9lIyLWnRwi6OfvtRarf7L
	 yxN81c4xpBH/5CA4/F69DYXdsfSQlxIxSZwmyfG2eMQmmLdw+u/LoHu158Xt0p0JdIv2v
	 7HUHTQmKHsFUJvEyq1lCYHUHpRdv9sJqN8o1hG4K3GLzeCeVZwzEaCcvGXg/SnnUcbOA+
	 1lSdEwj3/Oj9Z+1w1iYMXf4lG+iUqumzTdbZ3M6j0qG6mFxSY3B556xiXs7yILy6Fww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NAL7zB2E;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E860B606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E860B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NAL7zB2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826742; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=BlqMpiptDd8sUdkaLl0Wy9z64yKZ5aoHQP8ilHAApvg=;
 b=NAL7zB2EfsP12OcLo4Bv7J20caLyoTnmt6v/Tj1ReO/a+RpzhkOfFDN7ol77nQ+IvEqBsF
 AXN5adnw8YR1V8KopUKvSsuetnxWFyZDld9JaazZxXZ2uYtqnhl1H3n33Jumt/D9ymccS7
 OgKk1M0vANl/BZGroerxs8kbp0qjOU1naTKcdVbz5U2WL8uzAl7dpMeQD7uIZS3+F+RjTr
 +iR09T5h3ZaNmSOst07kNw+dMYICq5wMFzQVSWXv2zkaPa6Z/jK3ubkiY+iwYjcx1YR0/j
 ndmRY7syQClGtHR+go20dhVu1uOGPvjt+WgqqhzQmVbb2Ab8Hjiazreyc2/mqA==
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Subject: [PATCH 2/3] mm/mglru: decouple min_ttl OOM check from per-memcg size threshold
Date: Wed,  9 Dec 2026 22:31:32 +0800
Message-Id: <20261209143133.4163015-3-liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b196674+c004a3+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8

lruvec_is_reclaimable() currently checks per-memcg lruvec_is_sizable()
(total >> sc->priority) when evaluating min_ttl_ms.  At DEF_PRIORITY
(12), a single memcg must hold at least 4,096 evictable pages (16 MiB
with 4 KiB pages) to be considered sizable.

While per-memcg (total >> sc->priority) works progressively in
shrink_one() -- skipping small memcgs first and scanning them later as
balance_pgdat() lowers sc->priority -- reusing it in lru_gen_age_node()
turns it into an irreversible first-pass OOM gate.  On a system with
many small memcgs (for example, 100 memcgs each holding fewer than
16 MiB of expired cold page cache), every memcg fails
lruvec_is_sizable() on the first pass and kswapd triggers a premature
OOM even though hundreds of megabytes of expired cache are available to
reclaim.

Dropping the size check altogether is not safe either, because empty
memcgs are never aged and can retain arbitrarily old generation
timestamps.  Instead, replace lruvec_is_reclaimable() with
lruvec_reclaimable_size(), which returns 0 for memcgs that are below
memory.min or whose oldest evictable generation is still within min_ttl,
and otherwise returns the lruvec's evictable size across MAX_NR_ZONES.
In lru_gen_age_node(), accumulate this size across memcgs and only
trigger OOM when min_ttl is enabled and the node-wide expired total is
below the priority-independent MIN_LRU_BATCH threshold.  The loop
continues calling mem_cgroup_calculate_protection() for all memcgs even
after reclaimable reaches MIN_LRU_BATCH.

Verified in a 512 MiB QEMU VM with MGLRU enabled:
- Many small memcgs (72 prefilled + up to 176 total memcgs, <= 4 MiB
  clean ext4 file cache each, min_ttl_ms=1000): baseline OOM-killed the
  reader at group 110 (oom_kill=1), while patched completed all 176
  groups and reclaimed 63,671 pages via kswapd (oom_kill=0).
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000): both baseline and patched triggered kswapd OOM on
  the unprotected memcg while keeping the 160 MiB protected cache
  completely intact.
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000): kswapd still triggered OOM on the young pressure
  memcg, confirming empty and sub-MIN_LRU_BATCH memcgs do not suppress
  min_ttl protection.

Fixes: 7348cc91821b ("mm: multi-gen LRU: remove aging fairness safeguard")
Reported-by: Barry Song <baohua@kernel.org>
Closes: https://patch.msgid.link/20261114200803.23129-13-baohua@kernel.org
Suggested-by: Barry Song <baohua@kernel.org>
Suggested-by: Bo Zhang <zhangbo56@xiaomi.com>
Link: https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
Note: the now-redundant set_initial_priority() call in lru_gen_age_node()
and the max_zone parameter of lruvec_is_sizable() are cleaned up in
patch 3/3.

 mm/vmscan.c | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..35fc2d5e0593 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4524,26 +4524,28 @@ static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
 	return total >> sc->priority;
 }
 
-static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc,
-				  unsigned long min_ttl)
+static unsigned long lruvec_reclaimable_size(struct lruvec *lruvec,
+					     struct scan_control *sc,
+					     unsigned long min_ttl)
 {
 	int gen;
 	unsigned long birth;
+	unsigned long sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
 	struct mem_cgroup *memcg = lruvec_memcg(lruvec);
 	DEFINE_MIN_SEQ(lruvec);
 
 	if (mem_cgroup_below_min(NULL, memcg))
-		return false;
-
-	/* counting all zones to avoid premature OOM */
-	if (!lruvec_is_sizable(lruvec, sc, MAX_NR_ZONES))
-		return false;
+		return 0;
 
 	gen = lru_gen_from_seq(evictable_min_seq(min_seq, swappiness));
 	birth = READ_ONCE(lruvec->lrugen.timestamps[gen]);
+	if (!time_is_before_jiffies(birth + min_ttl))
+		return 0;
 
-	return time_is_before_jiffies(birth + min_ttl);
+	/* counting all zones to avoid premature OOM */
+	lruvec_evictable_size(lruvec, sc, swappiness, sizes, MAX_NR_ZONES);
+	return sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 }
 
 /* to protect the working set of the last N jiffies */
@@ -4553,7 +4555,7 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg;
 	unsigned long min_ttl = READ_ONCE(lru_gen_min_ttl);
-	bool reclaimable = !min_ttl;
+	unsigned long reclaimable = 0;
 
 	VM_WARN_ON_ONCE(!current_is_kswapd());
 
@@ -4572,16 +4574,16 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 
 		mem_cgroup_calculate_protection(NULL, memcg);
 
-		if (!reclaimable)
-			reclaimable = lruvec_is_reclaimable(lruvec, sc, min_ttl);
+		if (min_ttl && reclaimable < MIN_LRU_BATCH)
+			reclaimable += lruvec_reclaimable_size(lruvec, sc, min_ttl);
 	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)));
 
 	/*
 	 * The main goal is to OOM kill if every generation from all memcgs is
 	 * younger than min_ttl. However, another possibility is all memcgs are
-	 * either too small or below min.
+	 * either below min or too small in total.
 	 */
-	if (!reclaimable && mutex_trylock(&oom_lock)) {
+	if (min_ttl && reclaimable < MIN_LRU_BATCH && mutex_trylock(&oom_lock)) {
 		struct oom_control oc = {
 			.gfp_mask = sc->gfp_mask,
 		};
-- 
2.20.1
