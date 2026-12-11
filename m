Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007206;
	b=R0rIdDU4gg5Lu4lDYiQ+FQi1MrRfcqEqouv50IzkyQCtJmdXcCfauoWqvLESikCIIv7O
	 zQeQdXhE3+iphL6rHz3jpwpQ7aNRCq6a2ru+Io3wBdL50kgimQJec/AVrtzv3v0i9LqS9
	 iPvem685l5mpguRTGNyScbkbfFwcw0Nvbl1295Z57bKt8JiXH5q04wEYZ/nWn2FzD5A1k
	 NxWNR2t0yCDfKD9D3aPkxWOrKy4neJm5iwNxRiapNoSsiZjO9A47NFEJxMl5TBiD5Mkfw
	 EX7WqdW/Rt6q4kBM/n1mpJbf3lmNjj/wcocbhk7X9/oSQij3zTixWwbcn2IOXnA0ZXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=axYBktgnF30EuV185Y6gyGrPm+WbvuVCiCKP7dFUNp8=;
	b=n4mAxGLn17zheXbhJ84Y8cHwE1GGhKZ51PgkrnFLUZ7tKAVSDTDUzLC3B6Lppvf/K+9o
	 NrSyRwfzTI434uMxetMv5ZSS6Dc1b83kcGSW5CL/+sAxgHrJurOo5rHqQKqByvvlW77Md
	 ENyQqDjbNo6FYhGUtIlQq60OIEyajh1MXvmG3owTMsLiL8SEVn64Y+BRVu2P8lJc85gGd
	 SM03uCw34jPzniAPMlnpX9XPzbQBo6BUn3uRtAgRURLWulkX6gC7oRPfLMeXc5Cp2Z5uE
	 nU35d8qnAumMz78eBlCjX8XLyfq5xXnUuR0HzYpym5qfQP4nnES0Y2YomjvuzAQ9MpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f24TvwD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4A7606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f24TvwD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB2B61F01570;
	Fri, 11 Dec 2026 16:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007206;
	bh=axYBktgnF30EuV185Y6gyGrPm+WbvuVCiCKP7dFUNp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f24TvwD8zrx59KHv1WYL9YGGKyMCGr1oVpzNOwsmAcn9Ajytp08TOW2zEps9wc0GE
	 /aJdR89mVabx3aR5q0EVrKaDukzPKDumANNiB5EE6Pet/65AEO5kHRduyEcEfLaMrh
	 9l75r1hMCZmLa0u6iBB0rU4AqYht0ZZV5FSDmxVpj2RnwkGuGTlzg9LGTxwNXdQpaU
	 /pWOzCaApHSTdsrdKH5VJxZWHAVevh6CncZ1HD824lUdWo8MNNKwDMMUuld4CVlIJZ
	 eICaV+R47zYLFyKnRtRsqCJWqCVb6NDiscXWnGqtpcgnJABMbnQsVFJS81xU4TaYja
	 CoKmK7JzvjouA==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
Date: Fri, 11 Dec 2026 16:39:52 +0000
Message-ID: <20261211163954.2782889-9-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

Extend zs_free() to accept an array of struct zs_handle pointers and a
count @nr, and update existing callers to pass a single handle.

Factor per-handle freeing into __zs_free(), collecting any emptied
zspages onto a local list instead of freeing them immediately. Loop over
@handles in zs_free(), batching __free_zspage_lockless() calls and the
pool->pages_allocated update until after all handles have been freed and
class locks released.

All existing callers still pass a single handle, so no batching takes
place yet.

Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
VM (2 MiB THP, zstd):

- 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
  variant placing each process in a separate memcg:
  - shared memcg:
    - 1 proc wall time: -29.1% (18.70 -> 13.26 ms)
    - 16 procs wall time: -13.1% (113.98 -> 99.11 ms)
    - 16 procs sys time: -15.1% (1470.0 -> 1247.6 ms)
    - 48 procs wall time: -6.3% (320.78 -> 300.67 ms)
    - 48 procs sys time: -5.9% (14263.9 -> 13428.7 ms)
  - per-process memcgs:
    - 1 proc wall time: -25.9% (20.15 -> 14.93 ms)
    - 16 procs wall time: -10.5% (89.28 -> 79.92 ms)
    - 16 procs sys time: -9.3% (1227.0 -> 1112.6 ms)
    - 48 procs wall time: -2.9% (231.44 -> 224.64 ms)
    - 48 procs sys time: -1.7% (10299.9 -> 10122.5 ms)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: +2.6% (1.35 -> 1.39 s)
  - sys time: +0.4% (471.3 -> 473.0 s)
  - wall time: +0.3% (28.66 -> 28.75 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -6.0% (22.27 -> 20.93 s)
  - sys time: -2.0% (1692.5 -> 1658.8 s)
  - wall time: -1.4% (70.38 -> 69.41 s)

Write throughput in both usemem variants is unchanged (usemem only
measures throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 drivers/block/zram/zram_drv.c |  6 +++--
 include/linux/zsmalloc.h      |  2 +-
 mm/zsmalloc.c                 | 46 ++++++++++++++++++++++++++++++-----
 mm/zswap.c                    |  6 +++--
 4 files changed, 49 insertions(+), 11 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6c..e7d36e7895f7c 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -960,6 +960,7 @@ static void zram_account_writeback_submit(struct zram *zram)
 static int zram_writeback_complete(struct zram *zram, struct zram_wb_req *req)
 {
 	unsigned long index = req->pps->index;
+	struct zs_handle *handle;
 	int err;
 
 	err = blk_status_to_errno(req->bio.bi_status);
@@ -992,7 +993,8 @@ static int zram_writeback_complete(struct zram *zram, struct zram_wb_req *req)
 		zram_stat_sub(zram, ZRAM_STAT_HUGE_PAGES, 1);
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
-	zs_free(zram->mem_pool, &zram->table[index].handle);
+	handle = &zram->table[index].handle;
+	zs_free(zram->mem_pool, &handle, 1);
 	zram->table[index].blk_idx = req->blk_idx;
 	set_slot_flag(zram, index, ZRAM_WB);
 
@@ -2131,7 +2133,7 @@ static void slot_free(struct zram *zram, unsigned long index)
 	if (!zs_handle_is_allocated(handle))
 		return;
 
-	zs_free(zram->mem_pool, handle);
+	zs_free(zram->mem_pool, &handle, 1);
 
 	zram_stat_sub(zram, ZRAM_STAT_COMPR_DATA_SIZE,
 		      get_slot_size(zram, index));
diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 8971eef333ba8..a214190edee82 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -51,7 +51,7 @@ void zs_destroy_pool(struct zs_pool *pool);
 
 int zs_store(struct zs_pool *pool, struct zs_handle *handle, const void *src,
 	     size_t size, gfp_t flags, const int nid);
-void zs_free(struct zs_pool *pool, struct zs_handle *handle);
+void zs_free(struct zs_pool *pool, struct zs_handle **handles, unsigned int nr);
 void zs_rebind_handle(struct zs_pool *pool, struct zs_handle *dst,
 		      struct zs_handle *src);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 533df6d38e37a..9eca58ec0f414 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1518,14 +1518,16 @@ static struct zspage *zs_free_obj_locked(struct zs_pool *pool,
 	return NULL;
 }
 
-void zs_free(struct zs_pool *pool, struct zs_handle *handle)
+static unsigned long __zs_free(struct zs_pool *pool,
+			       struct zs_handle *handle,
+			       struct list_head *zspages)
 {
 	struct zspage *zspage_to_free;
 	struct size_class *class;
 	unsigned long obj;
 
 	if (!zs_handle_is_allocated(handle))
-		return;
+		return 0;
 
 	zs_class_lookup_lock(pool);
 	obj = handle_to_obj(handle);
@@ -1536,10 +1538,42 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	zspage_to_free = zs_free_obj_locked(pool, class, handle);
 	spin_unlock(&class->lock);
 
-	if (zspage_to_free) {
-		__free_zspage_lockless(zspage_to_free);
-		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
-	}
+	if (!zspage_to_free)
+		return 0;
+
+	list_add(&zspage_to_free->list, zspages);
+	return class->pages_per_zspage;
+}
+
+/**
+ * zs_free() - Free one or more allocated objects from a pool.
+ * @pool: pool the objects belong to
+ * @handles: array of @nr handles to free
+ * @nr: number of handles in @handles
+ *
+ * Frees each allocated handle in @handles and resets it to unallocated,
+ * skipping any unallocated handles.  Defers returning freed zspages to the
+ * page allocator and batches the @pool->pages_allocated update until after
+ * releasing class locks.
+ *
+ * The caller must guarantee that all handles belong to @pool, that no
+ * concurrent zs_free() or zs_rebind_handle() operates on any handle in
+ * @handles, and that @handles contains no duplicate allocated handles.
+ */
+void zs_free(struct zs_pool *pool, struct zs_handle **handles, unsigned int nr)
+{
+	LIST_HEAD(zspages);
+	unsigned long nr_freed = 0;
+	struct zspage *zspage, *tmp;
+	unsigned int i;
+
+	for (i = 0; i < nr; i++)
+		nr_freed += __zs_free(pool, handles[i], &zspages);
+
+	list_for_each_entry_safe(zspage, tmp, &zspages, list)
+		__free_zspage_lockless(zspage);
+	if (nr_freed)
+		atomic_long_sub(nr_freed, &pool->pages_allocated);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
diff --git a/mm/zswap.c b/mm/zswap.c
index 246296c5baec6..aeca5af0ef5a2 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -837,7 +837,7 @@ static void __zswap_entry_free(struct zswap_pool *pool,
 	for (i = 0; i < nr; i++) {
 		entry = zswap_entry_from_handle(handles[i]);
 
-		zs_free(pool->zs_pool, handles[i]);
+		zs_free(pool->zs_pool, &handles[i], 1);
 		if (entry->objcg) {
 			obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
 			obj_cgroup_put(entry->objcg);
@@ -1588,6 +1588,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
+	struct zs_handle *handle;
 
 	/* allocate entry */
 	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
@@ -1660,7 +1661,8 @@ static bool zswap_store_page(struct folio *folio, long index,
 	return true;
 
 store_failed:
-	zs_free(pool->zs_pool, &entry->handle);
+	handle = &entry->handle;
+	zs_free(pool->zs_pool, &handle, 1);
 compress_failed:
 	zswap_entry_cache_free(entry);
 	return false;
-- 
2.56.1.987.g2ec0ab4260-goog

