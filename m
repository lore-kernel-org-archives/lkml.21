Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.51.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217211;
	b=Oh4OBS62JOC0sBgVXHbOLZI/AxQVKac2hnKlSpMS29IJx7DxyJSTA/twWCM5xuaw94Qk
	 f5XqZO0sDaEmDVTPyRotXOU9F2QajE1GbtD82uRatsQyl9jFgMT3w2eOHXq4PvDEeAFog
	 pyXQ41LIYT2y3M9D8v/I06h4LcYnqHngfsxQX0Xw4/11A+iWEqnC2GB6MZQK6/mpbCKJB
	 cTOdf4X9cIvCPc5cJLIBYMrF16k7X9OOQCgPoOag/0HtNtMAO/XRGTc1Go+FKOzvCE69A
	 nLIU6+RHzGYyTwLlzg5qjbv+Itx8qwZOrZeGywawZ5mt90lS9oTw//Y83qV/GOsKQig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217211;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:From:
	 To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hHa5UxWDbKnLwhakNkukfG/LyZOthioc8QuJXyNRt/w=;
	b=u/yhS9HEcv13q64f/Bwd3I8J21/ypILwozK7qXV8zfjiDDw5V4pYL64jrxqi68kd9PSv
	 Zn7JZUjYU/ontdvZbvN+PlpiAhf3j2xv1qG9pCFTJr/OtVrwx85L5CSSQLDVbrCnqyMpx
	 IomM86XK/HNwcz+upaYxLTQasXDtLKSdJElTTXpmoLymr990zIXc5PkeSSAePPew4t6ns
	 eFs95akb9SRgGm8MIY1UKff+nRlJH44FAmTVKRNGCjpgqlNrwLXOVrFnutQJeu5txytMc
	 eTLFa/SthQxmcfbqB4b5bUPd7tDSPTdxGHpzTj3hocKAoTz4T/BUmHleeJV+Gjli3XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.51.102
Received: from lgeamrelo03.lge.com (lgeamrelo03.lge.com [156.147.51.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DADD606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DADD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330.lge.net) (10.177.112.156)
	by 156.147.51.102 with ESMTP; 14 Dec 2026 12:00:02 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
From: Youngjun Park <youngjun.park@lge.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Cc: Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	Lian Wang <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v13 1/2] mm: swap: skip swap devices above the memcg max swap priority
Date: Mon, 14 Dec 2026 11:59:55 +0900
Message-Id: <20261214025956.3098618-2-youngjun.park@lge.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214025956.3098618-1-youngjun.park@lge.com>
References: <20261214025956.3098618-1-youngjun.park@lge.com>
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

To allow per-cgroup swap device selection, make the allocation paths
skip swap devices above a per-memcg maximum priority. The per-CPU cached
cluster is shared by all memcgs, so the fast path uses it only if its
device is within the limit.

If no device within the limit has space, a large folio fails with
-ENOMEM instead of -E2BIG, as splitting it would not help.

No limit can be set yet, so there is no functional change. The next
patch adds the interface to set it.

Signed-off-by: Youngjun Park <youngjun.park@lge.com>
---
 mm/swapfile.c | 48 ++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 8 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index bad1e45878cc..2f5674324b68 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1427,11 +1427,19 @@ static bool get_swap_device_info(struct swap_info_struct *si)
 	return true;
 }
 
+/* SWAP_PRIO_MAX, the highest swap priority, means no limit. */
+#define SWAP_PRIO_MAX	SHRT_MAX
+
+static inline short folio_max_swap_prio(struct folio *folio)
+{
+	return SWAP_PRIO_MAX;
+}
+
 /*
  * Fast path try to get swap entries with specified order from current
  * CPU's swap entry pool (a cluster).
  */
-static bool swap_alloc_fast(struct folio *folio)
+static bool swap_alloc_fast(struct folio *folio, short max_prio)
 {
 	unsigned int order = folio_order(folio);
 	struct swap_cluster_info *ci;
@@ -1441,10 +1449,11 @@ static bool swap_alloc_fast(struct folio *folio)
 	/*
 	 * Once allocated, swap_info_struct will never be completely freed,
 	 * so checking it's liveness by get_swap_device_info is enough.
+	 * The cluster is shared by all memcgs, so check the limit as well.
 	 */
 	si = this_cpu_read(percpu_swap_cluster.si[order]);
 	offset = this_cpu_read(percpu_swap_cluster.offset[order]);
-	if (!si || !offset || !get_swap_device_info(si))
+	if (!si || !offset || si->prio > max_prio || !get_swap_device_info(si))
 		return false;
 
 	ci = swap_cluster_lock(si, offset);
@@ -1461,13 +1470,15 @@ static bool swap_alloc_fast(struct folio *folio)
 }
 
 /* Rotate the device and switch to a new cluster */
-static void swap_alloc_slow(struct folio *folio)
+static void swap_alloc_slow(struct folio *folio, short max_prio)
 {
 	struct swap_info_struct *si, *next;
 
 	spin_lock(&swap_avail_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_avail_head, avail_list) {
+		if (si->prio > max_prio)
+			continue;
 		/* Rotate the device and switch to a new cluster */
 		plist_requeue(&si->avail_list, &swap_avail_head);
 		spin_unlock(&swap_avail_lock);
@@ -1497,11 +1508,28 @@ static void swap_alloc_slow(struct folio *folio)
 	spin_unlock(&swap_avail_lock);
 }
 
+static bool swap_avail_within(short max_prio)
+{
+	struct swap_info_struct *si;
+	bool ret = false;
+
+	spin_lock(&swap_avail_lock);
+	if (!plist_head_empty(&swap_avail_head)) {
+		/* The last device has the lowest priority */
+		si = plist_last_entry(&swap_avail_head, struct swap_info_struct,
+				      avail_list);
+		ret = si->prio <= max_prio;
+	}
+	spin_unlock(&swap_avail_lock);
+
+	return ret;
+}
+
 /*
  * Discard pending clusters in a synchronized way when under high pressure.
  * Return: true if any cluster is discarded.
  */
-static bool swap_sync_discard(void)
+static bool swap_sync_discard(short max_prio)
 {
 	bool ret = false;
 	struct swap_info_struct *si, *next;
@@ -1509,7 +1537,7 @@ static bool swap_sync_discard(void)
 	spin_lock(&swap_lock);
 start_over:
 	plist_for_each_entry_safe(si, next, &swap_active_head, list) {
-		if (!(si->flags & SWP_PAGE_DISCARD))
+		if (!(si->flags & SWP_PAGE_DISCARD) || si->prio > max_prio)
 			continue;
 		spin_unlock(&swap_lock);
 		if (get_swap_device_info(si)) {
@@ -1807,6 +1835,7 @@ int folio_alloc_swap(struct folio *folio)
 {
 	unsigned int order = folio_order(folio);
 	unsigned int size = 1 << order;
+	short max_prio = folio_max_swap_prio(folio);
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_FOLIO(!folio_test_uptodate(folio), folio);
@@ -1831,12 +1860,12 @@ int folio_alloc_swap(struct folio *folio)
 
 again:
 	local_lock(&percpu_swap_cluster.lock);
-	if (!swap_alloc_fast(folio))
-		swap_alloc_slow(folio);
+	if (!swap_alloc_fast(folio, max_prio))
+		swap_alloc_slow(folio, max_prio);
 	local_unlock(&percpu_swap_cluster.lock);
 
 	if (!order && unlikely(!folio_test_swapcache(folio))) {
-		if (swap_sync_discard())
+		if (swap_sync_discard(max_prio))
 			goto again;
 	}
 
@@ -1856,6 +1885,9 @@ int folio_alloc_swap(struct folio *folio)
 		return -ENOSPC;
 	if (mem_cgroup_get_folio_swap_margin(folio) <= 0)
 		return -ENOMEM;
+	/* Splitting does not help if no device within the limit has space */
+	if (order && max_prio != SWAP_PRIO_MAX && !swap_avail_within(max_prio))
+		return -ENOMEM;
 
 	return order ? -E2BIG : -ENOMEM;
 }
-- 
2.48.1

