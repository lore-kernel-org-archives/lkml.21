Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099377;
	b=3JeWtyiXueoIgyKQU5IC8DII9TiaUlyy94XpHpHNvxYVTVM3vU4REhc6psnEfQkPEF5Y
	 MH9VT1v4VgZ/bpcftdFOWDQzzcBooQCH41d6mCtbEz8WxR48bh+5OEQeBTigvcYlR14mQ
	 DuScNcfN/Hc2xamZ7FRpebFRhGZnlw7wPFNpM2+nHTiaF6GB34HwKXP0nBoXLasN2DySv
	 TE6GRt3lWcsBRgk/19snsuexsOXW3OqtKmCoMEgqpmNbQAyDSGBw6FtmerSha+5LbR4Y0
	 q58sZoLedTxb5qRKLPtg8u4OOpmDjjss1OIISj4ivB3UO4H0g5pHspxAjs/cAKdal5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099377;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=nCQRDDJQtzhs5SKRN5PfAFAOngod9rmyxdppHbdvuNo7GYpJDv7fstm6cncpn2Avr59G
	 Z878rv4xvT6pwoaJrcuvew4jaBDpVmWOV9jwJ8sKvcjRyjKnVbewLU45EyHXXDdwHwoya
	 ZW4yfxvKU1BeQd7HnvL7oKk9BdTGQwi6CqAUZX5j8U/YwGH/H1S4B1DyDY7qM72Qwex/+
	 u4dZoDELWcLU0XpupdQOVXtwh/K4Tadwr/SHubuWVW/Xo5KsMN+6SgVDrzyqFpBkPkbA2
	 mBD1I+p9PD/NTZHpBo/ZbD0DERYwWddymvjkXVwUnTizfq6AyTXw+KD9PyelJJMnA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UK93n21B;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A855606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=UK93n21B
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Nvlwc9/dKTztCXMKvQep9aiEXygAO2MzmbMY3fpTyhg=;
	b=UK93n21BeLKQzdGXHcL4C21KGH/TPJvE7pmDzRIcwGH/XXHVPgYM1yJbvEJ22macwAc8eiNct
	zWG3h6/inuYGy+suJM5le7BhAWsJLQCh1mpqLyGWOMvCVdmD+Jtimv42WQM3RtcmsdiTiBKn01J
	zJjZIL8dhlZ7kEKQzEJRiY4=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jw1XB06Q1z1K97w;
	Thu, 24 Dec 2026 16:01:14 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 3EE3340561;
	Thu, 24 Dec 2026 16:02:51 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 16:02:50 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <akpm@linux-foundation.org>, <kasong@tencent.com>, <baohua@kernel.org>,
	<qi.zheng@linux.dev>, <shakeel.butt@linux.dev>, <axelrasmussen@google.com>,
	<baoquan.he@linux.dev>, <baolin.wang@linux.alibaba.com>,
	<hannes@cmpxchg.org>, <mhocko@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH -next v2 1/3] mm: expose vmscan reclaim helpers for multi-gen LRU
Date: Thu, 24 Dec 2026 16:03:06 +0800
Message-ID: <20261224080308.2694585-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224080308.2694585-1-ruanjinjie@huawei.com>
References: <20261224080308.2694585-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemk200008.china.huawei.com (7.202.194.74)

In preparation for moving the multi-gen LRU (MGLRU) implementation out
of mm/vmscan.c into its own translation unit, expose the reclaim
helpers that both implementations need.

mm/vmscan.h already holds struct scan_control; extend it with the
declarations of the helpers called across the boundary and drop the
static keyword from their definitions in mm/vmscan.c, including
folio_inc_lru_refs_isolated(). Move the is_exec_file_folio() and
prefetchw_{prev,next}_lru_folio() inline helpers to the header so both
files share them.

No functional change; the multi-gen LRU code still lives in vmscan.c.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 mm/vmscan.c | 113 ++++++++++++----------------------------------------
 mm/vmscan.h | 100 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 126 insertions(+), 87 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index bd966d911f04..7b61e06d96b0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -70,50 +70,17 @@
 #include "memory-failure.h"
 #include "page_alloc.h"
 #include "swap.h"
+#include "vmscan.h"
 
 #define CREATE_TRACE_POINTS
 #include "trace_vmscan.h"
 
-#ifdef ARCH_HAS_PREFETCHW
-static inline void prefetchw_prev_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-	if (folio->lru.prev != base) {
-		struct folio *prev;
-
-		prev = lru_to_folio(&folio->lru);
-		prefetchw(&prev->flags);
-	}
-}
-
-static inline void prefetchw_next_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-	if (folio->lru.next != base) {
-		struct folio *next;
-
-		next = list_entry(folio->lru.next, struct folio, lru);
-		prefetchw(&next->flags);
-	}
-}
-#else
-static inline void prefetchw_prev_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-}
-
-static inline void prefetchw_next_lru_folio(struct folio *folio,
-		struct list_head *base)
-{
-}
-#endif
-
 /*
  * From 0 .. MAX_SWAPPINESS.  Higher means more swappy.
  */
 int vm_swappiness = 60;
 
-static int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg)
+int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg)
 {
 	if (sc->proactive && sc->proactive_swappiness)
 		return *sc->proactive_swappiness;
@@ -132,7 +99,7 @@ static bool cgroup_reclaim(struct scan_control *sc)
  * Returns true for reclaim on the root cgroup. This is true for direct
  * allocator reclaim and reclaim through cgroup interfaces on the root cgroup.
  */
-static bool root_reclaim(struct scan_control *sc)
+bool root_reclaim(struct scan_control *sc)
 {
 	return !sc->target_mem_cgroup || mem_cgroup_is_root(sc->target_mem_cgroup);
 }
@@ -166,7 +133,7 @@ static bool cgroup_reclaim(struct scan_control *sc)
 	return false;
 }
 
-static bool root_reclaim(struct scan_control *sc)
+bool root_reclaim(struct scan_control *sc)
 {
 	return true;
 }
@@ -177,14 +144,8 @@ static bool writeback_throttling_sane(struct scan_control *sc)
 }
 #endif
 
-static inline bool is_exec_file_folio(const struct folio *folio,
-		const vma_flags_t *vma_flags)
-{
-	return vma_flags_test(vma_flags, VMA_EXEC_BIT) && folio_is_file_lru(folio);
-}
-
-static void set_task_reclaim_state(struct task_struct *task,
-				   struct reclaim_state *rs)
+void set_task_reclaim_state(struct task_struct *task,
+			    struct reclaim_state *rs)
 {
 	/* Check for an overwrite */
 	WARN_ON_ONCE(rs && task->reclaim_state);
@@ -199,7 +160,7 @@ static void set_task_reclaim_state(struct task_struct *task,
  * flush_reclaim_state(): add pages reclaimed outside of LRU-based reclaim to
  * scan_control->nr_reclaimed.
  */
-static void flush_reclaim_state(struct scan_control *sc)
+void flush_reclaim_state(struct scan_control *sc)
 {
 	/*
 	 * Currently, reclaim_state->reclaimed includes three types of pages
@@ -235,8 +196,8 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
-static bool can_demote(int nid, struct scan_control *sc,
-		       struct mem_cgroup *memcg)
+bool can_demote(int nid, struct scan_control *sc,
+		struct mem_cgroup *memcg)
 {
 	struct pglist_data *pgdat = NODE_DATA(nid);
 	nodemask_t allowed_mask;
@@ -294,9 +255,8 @@ static inline bool reclaimable_anon_is_low(struct mem_cgroup *memcg,
 }
 #endif /* CONFIG_SWAP */
 
-static inline bool can_reclaim_anon_pages(struct mem_cgroup *memcg,
-					  int nid,
-					  struct scan_control *sc)
+bool can_reclaim_anon_pages(struct mem_cgroup *memcg, int nid,
+			     struct scan_control *sc)
 {
 	if (memcg == NULL) {
 		/*
@@ -402,7 +362,7 @@ void drop_slab(void)
 			     PGSCAN_##type - PGSCAN_KSWAPD);		\
 	} while (0)
 
-static int reclaimer_offset(struct scan_control *sc)
+int reclaimer_offset(struct scan_control *sc)
 {
 	CHECK_RECLAIMER_OFFSET(DIRECT);
 	CHECK_RECLAIMER_OFFSET(KHUGEPAGED);
@@ -1092,7 +1052,7 @@ static int folio_inc_lru_refs_walk(struct folio *folio, struct lruvec *lruvec,
  * Return: true if the caller should activate the folio, false to put it
  * back in an older gen and wait for a second chance.
  */
-static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
+bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
 {
 	unsigned long new_flags, old_flags = READ_ONCE(*folio_flags(folio, 0));
 	unsigned int refs;
@@ -1105,11 +1065,6 @@ static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *
 	/* Promote second page table access or executable */
 	return lru_refs_is_workingset(refs) || is_exec_file_folio(folio, vma_flags);
 }
-#else
-static bool folio_inc_lru_refs_isolated(struct folio *folio, const vma_flags_t *vma_flags)
-{
-	return false;
-}
 #endif /* CONFIG_LRU_GEN */
 
 static enum folio_references folio_check_references(struct folio *folio,
@@ -1451,7 +1406,7 @@ static void memcg_wait_writeback(struct folio *folio)
 /*
  * shrink_folio_list() returns the number of reclaimed pages
  */
-static unsigned int shrink_folio_list(struct list_head *folio_list,
+unsigned int shrink_folio_list(struct list_head *folio_list,
 		struct pglist_data *pgdat, struct scan_control *sc,
 		struct reclaim_stat *stat, bool ignore_references,
 		struct mem_cgroup *memcg)
@@ -2323,8 +2278,8 @@ static bool too_many_isolated(struct pglist_data *pgdat, int file,
  *
  * Note: The caller must not hold any lruvec lock.
  */
-static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
-		bool do_rotate)
+unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
+				bool do_rotate)
 {
 	int nr_pages, nr_moved = 0;
 	struct lruvec *lruvec = NULL;
@@ -2413,10 +2368,10 @@ static int current_may_throttle(void)
 	return !(current->flags & PF_LOCAL_THROTTLE);
 }
 
-static void handle_reclaim_writeback(unsigned long nr_taken,
-				     struct pglist_data *pgdat,
-				     struct scan_control *sc,
-				     struct reclaim_stat *stat)
+void handle_reclaim_writeback(unsigned long nr_taken,
+			      struct pglist_data *pgdat,
+			      struct scan_control *sc,
+			      struct reclaim_stat *stat)
 {
 	/*
 	 * If dirty folios are scanned that are not queued for IO, it
@@ -2953,8 +2908,9 @@ static inline void calculate_pressure_balance(struct scan_control *sc,
 	*denominator = ap + fp;
 }
 
-static unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
-		struct scan_control *sc, unsigned long scan)
+unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
+					     struct scan_control *sc,
+					     unsigned long scan)
 {
 	unsigned long min, low, usage;
 
@@ -4700,7 +4656,7 @@ static bool lruvec_is_reclaimable(struct lruvec *lruvec, struct scan_control *sc
 /* to protect the working set of the last N jiffies */
 static unsigned long lru_gen_min_ttl __read_mostly;
 
-static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
+void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct mem_cgroup *memcg;
 	unsigned long min_ttl = READ_ONCE(lru_gen_min_ttl);
@@ -5849,7 +5805,7 @@ static void shrink_many(struct pglist_data *pgdat, struct scan_control *sc)
 		goto restart;
 }
 
-static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
+void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
 {
 	struct blk_plug plug;
 
@@ -5870,7 +5826,7 @@ static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc
 	blk_finish_plug(&plug);
 }
 
-static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
+void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct blk_plug plug;
 	unsigned long scanned = sc->nr_scanned;
@@ -6618,23 +6574,6 @@ static int __init init_lru_gen(void)
 };
 late_initcall(init_lru_gen);
 
-#else /* !CONFIG_LRU_GEN */
-
-static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
-static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
-static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
-{
-	BUILD_BUG();
-}
-
 #endif /* CONFIG_LRU_GEN */
 
 static void shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
diff --git a/mm/vmscan.h b/mm/vmscan.h
index a2c7e5446f97..b64b3f93e1aa 100644
--- a/mm/vmscan.h
+++ b/mm/vmscan.h
@@ -1,12 +1,20 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Shared declarations between the core vmscan machinery in mm/vmscan.c and
+ * the multi-gen LRU implementation in mm/lru_gen.c.
+ */
 #ifndef _MM_VMSCAN_H
 #define _MM_VMSCAN_H
 
 #include <linux/gfp_types.h>
 #include <linux/mm_inline.h>
+#include <linux/mm_types.h>
+#include <linux/mmzone.h>
 #include <linux/nodemask.h>
+#include <linux/prefetch.h>
 #include <linux/swap.h>
 #include <linux/types.h>
+#include <linux/vmstat.h>
 
 struct scan_control {
 	/* How many pages shrink_list() should reclaim */
@@ -119,6 +127,71 @@ struct scan_control {
 	struct reclaim_state reclaim_state;
 };
 
+int sc_swappiness(struct scan_control *sc, struct mem_cgroup *memcg);
+bool root_reclaim(struct scan_control *sc);
+void set_task_reclaim_state(struct task_struct *task,
+			    struct reclaim_state *rs);
+void flush_reclaim_state(struct scan_control *sc);
+bool can_demote(int nid, struct scan_control *sc, struct mem_cgroup *memcg);
+bool can_reclaim_anon_pages(struct mem_cgroup *memcg, int nid,
+			    struct scan_control *sc);
+int reclaimer_offset(struct scan_control *sc);
+unsigned long apply_proportional_protection(struct mem_cgroup *memcg,
+					    struct scan_control *sc,
+					    unsigned long scan);
+unsigned int shrink_folio_list(struct list_head *folio_list,
+				struct pglist_data *pgdat,
+				struct scan_control *sc,
+				struct reclaim_stat *stat,
+				bool ignore_references,
+				struct mem_cgroup *memcg);
+unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq,
+				bool do_rotate);
+void handle_reclaim_writeback(unsigned long nr_taken,
+			      struct pglist_data *pgdat,
+			      struct scan_control *sc,
+			      struct reclaim_stat *stat);
+
+static inline bool is_exec_file_folio(const struct folio *folio,
+		const vma_flags_t *vma_flags)
+{
+	return vma_flags_test(vma_flags, VMA_EXEC_BIT) && folio_is_file_lru(folio);
+}
+
+#ifdef ARCH_HAS_PREFETCHW
+static inline void prefetchw_prev_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+	if (folio->lru.prev != base) {
+		struct folio *prev;
+
+		prev = lru_to_folio(&folio->lru);
+		prefetchw(&prev->flags);
+	}
+}
+
+static inline void prefetchw_next_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+	if (folio->lru.next != base) {
+		struct folio *next;
+
+		next = list_entry(folio->lru.next, struct folio, lru);
+		prefetchw(&next->flags);
+	}
+}
+#else
+static inline void prefetchw_prev_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+}
+
+static inline void prefetchw_next_lru_folio(struct folio *folio,
+		struct list_head *base)
+{
+}
+#endif
+
 #ifdef CONFIG_LRU_GEN
 /* Number of pages of @type in generation @seq below @max_zone */
 static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
@@ -133,6 +206,33 @@ static inline unsigned long lruvec_gen_size(struct lru_gen_folio *lrugen,
 
 	return size;
 }
+
+void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc);
+void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc);
+void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc);
+bool folio_inc_lru_refs_isolated(struct folio *folio,
+				 const vma_flags_t *vma_flags);
+#else
+static inline void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
+{
+	BUILD_BUG();
+}
+
+static inline bool folio_inc_lru_refs_isolated(struct folio *folio,
+					       const vma_flags_t *vma_flags)
+{
+	return false;
+}
 #endif /* CONFIG_LRU_GEN */
 
 #endif /* _MM_VMSCAN_H */
-- 
2.34.1

