Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516919;
	b=Dhvt4MLNR656elAIPpaEp8kDJdhG09QLh0UqO+2a6cLNukBsVEYeJQA2R23DPRXge/ci
	 c0tAsGIJi8xrr+woyp0ycS7UKO4zn6qSrY/DvpeVMvLcqhIigDEkL0kH49d1edFeFfrJ3
	 CIDOl8khbyajIDf+aoUpDKqVjKAKgLQa+7ZwPEUGowW1JGkdqa9K3Kehi3CFwgVnMgnUX
	 gC7T28h5b5G1AbCj54XrAIQYiC9pnx90IhASuUk6ZMAGDk+IptcHz1ywJZSNKRoFZRAmd
	 NK/vY4hrjN+/KgGhO15FGs6LZ7LyZh2KPMOeHMxhhvXkWGjnJ9GkXSHdsnnZCYf2hBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516919;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TnnwCXcngpqU7eT8YCsX/qsrPBqHp5jkHjUVyaTgv0Q=;
	b=E0mfrpq97+zHwNMHguFTYl66tunMLjcutz2QF8g22cGrtF9/p69zQ3LczEj8YUqR4Gmw
	 cApVyy+QOV4/F5jQYyUXxlEigHR9NjjfZ2mLbmlSgHWGxPrDKJPFv0Wc60M0ubDqEhgOK
	 /LPbrP3iFN+WucnYILKp2zkBMJgX0hUGaZXMkL0Ekf4vjDUCgrSD/hHNWdbWN83TWXTf4
	 CjTxSSR420iB4f3NNVBSV/kWAlWcWyC1/FOT4lViy0+gdMHhGQFu2Lja5MASH7BAs/kH4
	 K+MPMBbW6stm1usvMxAMLgiBfy1uqVPbfydVQXxqVXyyc1ygqTB1d+Q8Xe8nEw+S5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XJwnSVdn;
	arc=none smtp.remote-ip=91.218.175.79
Received: from mta0.migadu.com (out-79.mta0.migadu.com [91.218.175.79])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8AF606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8AF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XJwnSVdn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l/rzhajAW6TLfYMLvO208vAxwjymBG4D5bxt8xRXFRU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797516916; v=1; x=1798121716;
 b=XJwnSVdn0TANOuk4KZ6MUoK160Lhztvtc3iYG6zCiZwdipsZpV8aptPee/SIpqwo2ibyCGwq
 q1lOwUVnq/tU2/31VccYC+0i7isBTwuZhqqx6Tzfz56gxyxwLVfZxF8HzzmnfZmHMLxAgxF3cNy
 3lQH1pXNtQoHAvhzdfWsDKiY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3d03c78c89bf221c;
	Thu, 17 Dec 2026 14:15:15 +0000
X-Mizu-Trace-ID: 3d03c78c89bf221c
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Thu, 17 Dec 2026 06:15:11 -0800
Message-ID: <20261217141511.3973653-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
synchronous devices") made the allocator take free clusters before
nonfull ones on non-synchronous devices, so that the slots of a reclaim
batch are contiguous and their writes can be merged.

With zswap, swapout normally doesn't write to the device, so there is
nothing to merge. But slots still pin metadata: a cluster keeps its
swap and memcg tables until all of its slots are free, and the zswap
xarray needs a node for every 64-slot range with an entry. Preferring
free clusters spreads long-lived entries across the device, so the
metadata grows with the device size rather than with the amount of
swapped memory.

On a Meta production host with a 256G swapfile behind zswap, replaying
two hours of swap slot allocations and frees with free-first populates
more than twice as many clusters as nonfull-first, ~180M of extra
metadata, and it is still taking fresh clusters at the end. Left
running, it would populate the whole swapfile, for 640M of swap and
memcg tables alone.

Let's fill nonfull clusters first for folios that swapout is unlikely
to write to the device: zswap is enabled and either writeback is
disabled for the folio's cgroup, or the zswap pool isn't full, the zswap
shrinker is off, and memory.zswap.max isn't 0 for the cgroup or an
ancestor. Checking writeback alone would miss the host above, whose
workload has writeback enabled but writes nothing to the device. With
the shrinker on, most stored pages can end up written back to the slots
allocated at swapout, so keep free-first there. Everything else keeps
free-first too, including cgroups that swap to the device with
memory.zswap.max=0, and hibernation, which has no folio. Discard
devices keep spreading their writes. Pages that zswap rejects, or
writes back when a cgroup hits its memory.zswap.max limit, may merge
less well.

This is best effort: the current cluster is shared by all folios
swapped out on that CPU, or on the device for rotational disks, so the
check only decides where the next cluster comes from.

zswap's state and the cgroup settings can change at runtime, so
evaluate the policy once per allocation attempt. Otherwise, a change
between the two checks in cluster_alloc_swap_entry() could skip the
free list entirely.

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
v2 -> v3: https://lore.kernel.org/all/20261208214248.2212252-1-usama.arif@linux.dev/
- Rename mem_cgroup_zswap_max_is_zero() to mem_cgroup_zswap_enabled()
  and zswap_folio_skips_device() to folio_swap_to_device_likely(),
  inverting both (Yosry)
- Keep free-first while the zswap shrinker is enabled, since most stored
  pages may then be written back to the device (Alexandre)

v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@linux.dev/
- Keep free-first for folios that will likely be written to the device:
  cgroups with memory.zswap.max=0 and swapout while the zswap pool is
  full, unless the cgroup has writeback disabled (Nhat)
- Restore free-first for hibernation, which has no folio
- Drop Nhat's Reviewed-by, since the patch changed significantly
---
 include/linux/memcontrol.h |  5 +++++
 include/linux/zswap.h      |  6 ++++++
 mm/memcontrol.c            | 21 +++++++++++++++++++++
 mm/swapfile.c              | 20 ++++++++++++++------
 mm/zswap.c                 | 30 ++++++++++++++++++++++++++++++
 5 files changed, 76 insertions(+), 6 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c683b1a15ae5a2..72b049473e7d70 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *m
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+static inline bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	return true;
+}
 #endif
 
 
diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb65c..24a8c68946f64c 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
 void zswap_lruvec_state_init(struct lruvec *lruvec);
 void zswap_folio_swapin(struct folio *folio);
 bool zswap_is_enabled(void);
+bool folio_swap_to_device_likely(const struct folio *folio);
 bool zswap_never_enabled(void);
 bool zswap_is_present(swp_entry_t entry, unsigned int nr);
 #else
@@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
 	return false;
 }
 
+static inline bool folio_swap_to_device_likely(const struct folio *folio)
+{
+	return true;
+}
+
 static inline bool zswap_never_enabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b75a61ddeded58..63ed5ea7eb4c03 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6462,6 +6462,27 @@ bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+/**
+ * mem_cgroup_zswap_enabled - check whether memory.zswap.max allows zswap
+ * @memcg: memcg to check, or NULL
+ *
+ * Unlike obj_cgroup_may_zswap(), this ignores current usage. It also doesn't
+ * check whether zswap itself is enabled.
+ *
+ * Context: RCU or a reference must keep @memcg alive.
+ * Return: false if memory.zswap.max is 0 for @memcg or one of its ancestors,
+ * true otherwise.
+ */
+bool mem_cgroup_zswap_enabled(const struct mem_cgroup *memcg)
+{
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return false;
+
+	return true;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..37a05fc58c7bfb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1025,12 +1025,18 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
 /*
  * Prefer a new cluster over a nonfull one if the device needs discard, to
  * spread out the writes, or if it is not synchronous, to keep the slots
- * of a swapout batch contiguous so that its writes can be merged.
+ * of a swapout batch contiguous so that its writes can be merged. Folios
+ * that zswap keeps off the device don't need that, so fill nonfull
+ * clusters first for them to keep the swap metadata compact.
  */
-static bool swap_prefer_free_cluster(struct swap_info_struct *si)
+static bool swap_prefer_free_cluster(struct swap_info_struct *si,
+				     struct folio *folio)
 {
-	return (si->flags & SWP_PAGE_DISCARD) ||
-	       !(si->flags & SWP_SYNCHRONOUS_IO);
+	if (si->flags & SWP_PAGE_DISCARD)
+		return true;
+	if (si->flags & SWP_SYNCHRONOUS_IO)
+		return false;
+	return !folio || folio_swap_to_device_likely(folio);
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1180,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1210,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si, folio);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1223,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab4706..1159f364887506 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -129,6 +129,36 @@ bool zswap_is_enabled(void)
 	return zswap_enabled;
 }
 
+/**
+ * folio_swap_to_device_likely - check if a folio likely goes to the swap device
+ * @folio: folio about to be swapped out
+ *
+ * This is a hint: zswap_store() can still store or reject the folio for
+ * other reasons.
+ *
+ * Context: @folio must be locked. Does not sleep.
+ * Return: true if zswap is disabled, or if writeback is enabled for the
+ * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
+ * or memory.zswap.max is 0 for the cgroup or an ancestor.
+ */
+bool folio_swap_to_device_likely(const struct folio *folio)
+{
+	struct mem_cgroup *memcg;
+	bool ret;
+
+	if (!zswap_enabled)
+		return true;
+
+	rcu_read_lock();
+	memcg = folio_memcg(folio);
+	ret = (READ_ONCE(zswap_pool_reached_full) ||
+	       READ_ONCE(zswap_shrinker_enabled) ||
+	       !mem_cgroup_zswap_enabled(memcg)) &&
+	      mem_cgroup_zswap_writeback_enabled(memcg);
+	rcu_read_unlock();
+	return ret;
+}
+
 bool zswap_never_enabled(void)
 {
 	return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_enabled);
-- 
2.53.1-Meta

