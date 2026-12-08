Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766176;
	b=Xroio1AxNfj+0phxQQHH4TxoLSAEQy4tTUCN76Qmr+3geLxyfdmBnMeIQKmVR7eIu7pt
	 iIGgMoeI9lD1QvNdXEYCHuh7sMN5c3l9zGuvYSVvgdPgbSTT1qZOdfyY8Vt9mH9o9Tp0A
	 Jcccf+wmb+NVFNfzZrjRnyC+PR6XDwfEsnxAUA3InQFu2K5Lsfwpbei60cgBPsp4LZwJV
	 WNWzedduvPFYoxQ7ae+MYrg2DTN7ybzUn5E1D2Tn2RsjYctSwpoy+S3TEQ46hbEeWVZVr
	 i+x4Q9ErAgCLrHlDc6L2pXvaarlnJIAv5XhwC9yocXCdQjQ7LW4E4vBHyrYL4WDqG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766176;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3kYVhBZ+N4JT6SDtKS4NfqdjRn7Z4Mt5/QJIXEWj4vM=;
	b=WqpEVUiAp1wtGKE/+xWlYUBGAfYbDPQF81lXMPoOyOdKq+Q33fvsmQ7qq9GsMmuzhd4E
	 te8s8OPXTeeyfQCXDRJaYEhkkhBFB6+7Ft9zvV/lS8tVJpokHqKhScoe3/0xJojEV9HWW
	 z1clb0VzAhXsLGUbLuvHuawDW+JfFEPJjkhLjaIhQvmk8ec5+enDr5cPcl5pS6YO7LKTC
	 Xm+ULCXaJV4ahS/wItFdQ05JbdjgrZ8CK2XQA41OihQR2XJkomt5D8hOawszskpGbZUBs
	 nAxOxa5jPtSIs3Ii7CVQmLCtatdv/xXmLDbuv65md/QjQmno71U90c8cpn1KEVlP0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="a/WMBjtR";
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B68606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a/WMBjtR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OCuRKrEWe9I7JWWtkLBhijPMb9P/OAHF5UNZVYV2JtQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796766172; v=1; x=1797370972;
 b=a/WMBjtROa/d/vC6ajKS9upHQfGDOqhhA02LpDiyKTWDEpyiXUbrKxhSocUUvUCWm34v9hKa
 HTzLipdybLvSe/0itCl+R17yh4/OUn5KElCxAM4xzF8bS90DD4AnCRhLTAN9ylUOS2tX9zTbMgc
 PVpZefkG/ET6SMT4bwFFVZ3k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 542a2c32f37bf861;
	Tue, 08 Dec 2026 21:42:51 +0000
X-Mizu-Trace-ID: 542a2c32f37bf861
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
Subject: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Tue,  8 Dec 2026 13:42:48 -0800
Message-ID: <20261208214248.2212252-1-usama.arif@linux.dev>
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
disabled for the folio's cgroup, or the zswap pool isn't full and
memory.zswap.max isn't 0 for the cgroup or an ancestor. Checking
writeback alone would miss the host above, whose workload has writeback
enabled but writes nothing to the device. Everything else keeps
free-first, including cgroups that swap to the device with
memory.zswap.max=0, and hibernation, which has no folio. Discard
devices keep spreading their writes. Pages that zswap rejects for other
reasons, or writes back later, may merge less well.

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
v1 -> v2: https://lore.kernel.org/all/20261207210723.703678-1-usama.arif@linux.dev/
- Keep free-first for folios that will likely be written to the device:
  cgroups with memory.zswap.max=0 and swapout while the zswap pool is
  full, unless the cgroup has writeback disabled (Nhat)
- Restore free-first for hibernation, which has no folio
- Drop Nhat's Reviewed-by, since the patch changed enough (hope
  thats ok Nhat and you are ok to put Reviewed-by again if it
  looks good to you).
---
 include/linux/memcontrol.h |  5 +++++
 include/linux/zswap.h      |  6 ++++++
 mm/memcontrol.c            | 19 +++++++++++++++++++
 mm/swapfile.c              | 22 ++++++++++++++++------
 mm/zswap.c                 | 28 ++++++++++++++++++++++++++++
 5 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
index c683b1a15ae5a2..aaed2c5232e182 100644
--- a/include/linux/memcontrol.h
+++ b/include/linux/memcontrol.h
@@ -1971,6 +1971,7 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *objcg);
 void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size);
 void obj_cgroup_uncharge_zswap(struct obj_cgroup *objcg, size_t size);
 bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg);
+bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg);
 #else
 static inline bool obj_cgroup_may_zswap(struct obj_cgroup *objcg)
 {
@@ -1989,6 +1990,10 @@ static inline bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *m
 	/* if zswap is disabled, do not block pages going to the swapping device */
 	return true;
 }
+static inline bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
+{
+	return false;
+}
 #endif
 
 
diff --git a/include/linux/zswap.h b/include/linux/zswap.h
index 94746fb71bb65c..2b2962f42334ac 100644
--- a/include/linux/zswap.h
+++ b/include/linux/zswap.h
@@ -34,6 +34,7 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg);
 void zswap_lruvec_state_init(struct lruvec *lruvec);
 void zswap_folio_swapin(struct folio *folio);
 bool zswap_is_enabled(void);
+bool zswap_folio_skips_device(const struct folio *folio);
 bool zswap_never_enabled(void);
 bool zswap_is_present(swp_entry_t entry, unsigned int nr);
 #else
@@ -69,6 +70,11 @@ static inline bool zswap_is_enabled(void)
 	return false;
 }
 
+static inline bool zswap_folio_skips_device(const struct folio *folio)
+{
+	return false;
+}
+
 static inline bool zswap_never_enabled(void)
 {
 	return true;
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b75a61ddeded58..5891ec6d242b9e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6462,6 +6462,25 @@ bool mem_cgroup_zswap_writeback_enabled(const struct mem_cgroup *memcg)
 	return true;
 }
 
+/**
+ * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
+ * @memcg: memcg to check, or NULL
+ *
+ * Unlike obj_cgroup_may_zswap(), this ignores current usage.
+ *
+ * Context: RCU or a reference must keep @memcg alive.
+ * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
+ */
+bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
+{
+	for (; memcg && !mem_cgroup_is_root(memcg);
+	     memcg = parent_mem_cgroup(memcg))
+		if (!READ_ONCE(memcg->zswap_max))
+			return true;
+
+	return false;
+}
+
 static u64 zswap_current_read(struct cgroup_subsys_state *css,
 			      struct cftype *cft)
 {
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa82208620a..dc0a60c7894686 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -1025,12 +1025,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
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
+	if (folio && zswap_folio_skips_device(folio))
+		return false;
+	return true;
 }
 
 /* Try use a new cluster for current CPU and allocate from it. */
@@ -1174,6 +1182,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	struct swap_cluster_info *ci;
 	unsigned int order = likely(folio) ? folio_order(folio) : 0;
 	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
+	bool prefer_free;
 
 	/*
 	 * Swapfile is not block device so unable
@@ -1203,7 +1212,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 	}
 
 new_cluster:
-	if (swap_prefer_free_cluster(si)) {
+	prefer_free = swap_prefer_free_cluster(si, folio);
+	if (prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
@@ -1215,7 +1225,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
 			goto done;
 	}
 
-	if (!swap_prefer_free_cluster(si)) {
+	if (!prefer_free) {
 		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
 		if (found)
 			goto done;
diff --git a/mm/zswap.c b/mm/zswap.c
index 6a66b898ab4706..70a0504203f439 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -129,6 +129,34 @@ bool zswap_is_enabled(void)
 	return zswap_enabled;
 }
 
+/**
+ * zswap_folio_skips_device - check whether a folio will stay off the device
+ * @folio: folio about to be swapped out
+ *
+ * This is a hint: zswap_store() can still reject the folio for other reasons.
+ *
+ * Context: @folio must be locked. Does not sleep.
+ * Return: true if zswap is enabled and either writeback is disabled for the
+ * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
+ * for the cgroup or an ancestor.
+ */
+bool zswap_folio_skips_device(const struct folio *folio)
+{
+	struct mem_cgroup *memcg;
+	bool ret;
+
+	if (!zswap_enabled)
+		return false;
+
+	rcu_read_lock();
+	memcg = folio_memcg(folio);
+	ret = (!READ_ONCE(zswap_pool_reached_full) &&
+	       !mem_cgroup_zswap_max_is_zero(memcg)) ||
+	      !mem_cgroup_zswap_writeback_enabled(memcg);
+	rcu_read_unlock();
+	return ret;
+}
+
 bool zswap_never_enabled(void)
 {
 	return !static_branch_maybe(CONFIG_ZSWAP_DEFAULT_ON, &zswap_ever_enabled);
-- 
2.53.1-Meta

