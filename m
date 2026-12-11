Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007206;
	b=3H5R/IX1+GeitF4GWlAceroXUVYO0YihXO3mzeSb88vrER9DslKXE19Y+UEcEmENUWMf
	 TlG98Jfg7j5luADyhk67mvqq8VPmCwvSgpeN6XuCgBZzPFLiRAnqaP5pQKoPNaW/UrBlD
	 rFRHoIm0pdzwb6EvPVFnKg9DOajm0x/ZeZHFlbSNxMU/BiMqPNgYkk8+oGikiObT/dLUP
	 GxT9Y2aSW9SFwdsYQdiVpOcH9lLpM9LX9ULOgjzEJeW4mrltuKYXj4bxYmd+q9D7dkA58
	 wX6LcLlL3V8WhTvHOUHb7aOtEoGAR2ZYz7KcETBkbC7oRrBGPlj650FksVpO579npCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b0HU4dLo1tjVaOn7b8oSzSNfiSmeh1J0AAtN50gwV6I=;
	b=OnFflnSAVicd3ENs2bbezo/6Wo93IKiaMPX8CdO4KKmT0Jh/NLgzvKvqq6u+k1QSRxnJ
	 42uUMyI/9nZS1KnDBQZ3wPsQuN2A46XBP9XG0IKgq/Owr7mSBxDaE5i8ENw9zjkqOMk0+
	 8auB8MbeHd+KIX7Lm0zA32slT8UynKG9TpY5Bvz34CEPNEj/a7TOMSmej/Ofs8YAl9mpL
	 A2DfQ/QY/NaQuFCN8hQl19DjhzSh8Hx4H1PLkuy7EdcKQ/3AF6ARE2PEdK6hOvOH+LVFi
	 6BRyYAcoE1JVmSZUhdK9B4FSFkT0nZHFAtrEUyYP4GYV/AnFVrH+RsEp5/oZdSXQCzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW+zvF2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA606606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JW+zvF2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B5121F0156E;
	Fri, 11 Dec 2026 16:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007206;
	bh=b0HU4dLo1tjVaOn7b8oSzSNfiSmeh1J0AAtN50gwV6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JW+zvF2kte4ygwtOnHb7tqLsTyirUU5ek54CCY0gHn4b/kHCHuqlM75gsVqeIL1nc
	 0zAqxz7h07eTpPykZmcUzXiQjHLjdWjQrKOoOKRrQoLE4xW6BV34dWsw/sCRqmXgpd
	 uR+Q+G1pdRTJ0rR1zgIbhmxCd8g6UjAFR1x8xW6ETLec5BAJP4qRw3hcaEcu/7axGN
	 CXBResib+tFkdoQ4x/3XkHWWbiZs8Drbi41HDy1QvP/4Vx2uhPQ6b9B9j93AUUrWvX
	 oG7leJNHAEGzJciK7eveP6S9IEi9PncDrICTlVy0QJXd7XGd3WiRmBOkpXViyFU4pZ
	 k2l1bA6FAshzQ==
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
Subject: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Fri, 11 Dec 2026 16:39:53 +0000
Message-ID: <20261211163954.2782889-10-yosry@kernel.org>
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

Currently, zs_free() acquires and releases class->lock for every handle
in the batch, even when multiple handles belong to the same size class.

Group handles by size class in zs_free() so handles sharing a class are
freed under a single class->lock acquisition:

1. Resolve each allocated handle's class index into a local array under
   a single zs_class_lookup_lock() / zs_class_lookup_unlock() scope.
2. Sort the array by class index unless it is already non-decreasing.
3. Walk contiguous runs of the same class index, acquiring class->lock
   once per run and freeing each handle via zs_free_obj_locked().

When freeing a single handle, call __zs_free() directly with a single
item. Otherwise, process chunks of ZS_FREE_BATCH_MAX (32) via a new
helper, __zs_free_many(). Mark __zs_free_many() noinline so the 128-byte
batch buffer is kept off the single-handle stack frame, avoiding
unnecessary stack usage and regressions from zero-initializing the
buffer (e.g. under CONFIG_INIT_STACK_ALL_ZERO), and is popped before
__free_zspage_lockless() calls into the page allocator.

Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
VM (2 MiB THP, zstd), comparing against batched zs_free() without
size-class lock batching:

- 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
  variant placing each process in a separate memcg:
  - shared memcg:
    - 1 proc wall time: +8.5% (13.39 -> 14.53 ms)
    - 16 procs wall time: -10.0% (109.23 -> 98.28 ms)
    - 16 procs sys time: -15.6% (1441.6 -> 1216.8 ms)
    - 32 procs wall time: -8.4% (207.34 -> 189.92 ms)
    - 32 procs sys time: -10.8% (5921.0 -> 5282.3 ms)
    - 48 procs wall time: -3.8% (301.45 -> 290.00 ms)
    - 48 procs sys time: -4.2% (13422.4 -> 12859.5 ms)
  - per-process memcgs:
    - 1 proc wall time: +8.5% (14.77 -> 16.03 ms)
    - 16 procs wall time: -19.6% (80.41 -> 64.66 ms)
    - 16 procs sys time: -31.4% (1116.7 -> 766.0 ms)
    - 32 procs wall time: -34.9% (152.81 -> 99.51 ms)
    - 32 procs sys time: -44.9% (4511.9 -> 2487.5 ms)
    - 48 procs wall time: -37.8% (226.28 -> 140.84 ms)
    - 48 procs sys time: -44.9% (10178.5 -> 5610.1 ms)

- vm-scalability usemem with the Silesia corpus [2] (shared memcg):
  - free time: -3.4% (1.33 -> 1.28 s)
  - sys time: -0.4% (471.3 -> 469.7 s)
  - wall time: -0.3% (28.63 -> 28.54 s)

- 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
  - free time: -86.9% (20.34 -> 2.66 s)
  - sys time: -31.7% (1637.5 -> 1118.0 s)
  - wall time: -25.8% (68.67 -> 50.98 s)

On an uncontended single process with 16 interleaved size classes,
sorting adds +8.5% overhead, trading part of the single-process batched
zspage freeing gain for the multi-process contention wins above. Write
throughput in both usemem variants is unchanged (usemem only measures
throughput during the write phase, before munmap).

[1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengchen@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNphUQnE9Bse-P5tHpQ@mail.gmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.git

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 128 +++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 105 insertions(+), 23 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 9eca58ec0f414..b602aa248ad10 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -37,6 +37,7 @@
 #include <linux/slab.h>
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
+#include <linux/sort.h>
 #include <linux/sprintf.h>
 #include <linux/shrinker.h>
 #include <linux/types.h>
@@ -1490,6 +1491,54 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	obj_get_locked(pool, *classp, handle, objp, zspagep);
 }
 
+#define ZS_FREE_BATCH_MAX	32
+
+struct zs_free_item {
+	u16 handle_idx;
+	u16 class_idx;
+} __aligned(4);
+
+static int zs_free_item_cmp(const void *a, const void *b)
+{
+	const struct zs_free_item *ia = a;
+	const struct zs_free_item *ib = b;
+
+	return (int)ia->class_idx - (int)ib->class_idx;
+}
+
+static __always_inline unsigned int
+zs_free_prepare_items(struct zs_pool *pool, struct zs_handle **handles,
+		      unsigned int nr, struct zs_free_item *items)
+{
+	unsigned int i, nr_valid = 0;
+	bool sorted = true;
+	unsigned long obj;
+	u16 class_idx;
+
+	BUILD_BUG_ON(ZS_FREE_BATCH_MAX - 1 > U16_MAX);
+	BUILD_BUG_ON(ZS_SIZE_CLASSES - 1 > U16_MAX);
+
+	zs_class_lookup_lock(pool);
+	for (i = 0; i < nr; i++) {
+		if (!zs_handle_is_allocated(handles[i]))
+			continue;
+
+		obj = handle_to_obj(handles[i]);
+		class_idx = zs_obj_class_idx(obj);
+		items[nr_valid].handle_idx = i;
+		items[nr_valid].class_idx = class_idx;
+		if (nr_valid && class_idx < items[nr_valid - 1].class_idx)
+			sorted = false;
+		nr_valid++;
+	}
+	zs_class_lookup_unlock(pool);
+
+	if (!sorted)
+		sort(items, nr_valid, sizeof(*items), zs_free_item_cmp, NULL);
+
+	return nr_valid;
+}
+
 static struct zspage *zs_free_obj_locked(struct zs_pool *pool,
 					 struct size_class *class,
 					 struct zs_handle *handle)
@@ -1518,31 +1567,60 @@ static struct zspage *zs_free_obj_locked(struct zs_pool *pool,
 	return NULL;
 }
 
-static unsigned long __zs_free(struct zs_pool *pool,
-			       struct zs_handle *handle,
-			       struct list_head *zspages)
+static __always_inline unsigned long
+__zs_free(struct zs_pool *pool, struct zs_handle **handles, unsigned int nr,
+	  struct zs_free_item *items, struct list_head *zspages)
 {
 	struct zspage *zspage_to_free;
+	unsigned long nr_freed = 0;
 	struct size_class *class;
-	unsigned long obj;
+	struct zs_handle *handle;
+	unsigned int nr_valid;
+	unsigned int i = 0;
+	u16 class_idx;
 
-	if (!zs_handle_is_allocated(handle))
-		return 0;
+	nr_valid = zs_free_prepare_items(pool, handles, nr, items);
 
-	zs_class_lookup_lock(pool);
-	obj = handle_to_obj(handle);
-	class = pool->size_class[zs_obj_class_idx(obj)];
-	zs_class_lookup_unlock(pool);
+	while (i < nr_valid) {
+		class_idx = items[i].class_idx;
+		class = pool->size_class[class_idx];
+		spin_lock(&class->lock);
+		do {
+			handle = handles[items[i].handle_idx];
+			zspage_to_free = zs_free_obj_locked(pool, class,
+							    handle);
+			if (!zspage_to_free)
+				continue;
 
-	spin_lock(&class->lock);
-	zspage_to_free = zs_free_obj_locked(pool, class, handle);
-	spin_unlock(&class->lock);
+			nr_freed += class->pages_per_zspage;
+			list_add(&zspage_to_free->list, zspages);
+		} while (++i < nr_valid && items[i].class_idx == class_idx);
+		spin_unlock(&class->lock);
+	}
 
-	if (!zspage_to_free)
-		return 0;
+	return nr_freed;
+}
+
+/*
+ * Keep noinline so items[] stays off the nr == 1 path and is popped
+ * before __free_zspage_lockless().
+ */
+static noinline unsigned long
+__zs_free_many(struct zs_pool *pool, struct zs_handle **handles,
+	       unsigned int nr, struct list_head *zspages)
+{
+	struct zs_free_item items[ZS_FREE_BATCH_MAX];
+	unsigned long nr_freed = 0;
+	unsigned int chunk;
+
+	while (nr) {
+		chunk = min(nr, ZS_FREE_BATCH_MAX);
+		nr_freed += __zs_free(pool, handles, chunk, items, zspages);
+		handles += chunk;
+		nr -= chunk;
+	}
 
-	list_add(&zspage_to_free->list, zspages);
-	return class->pages_per_zspage;
+	return nr_freed;
 }
 
 /**
@@ -1552,9 +1630,10 @@ static unsigned long __zs_free(struct zs_pool *pool,
  * @nr: number of handles in @handles
  *
  * Frees each allocated handle in @handles and resets it to unallocated,
- * skipping any unallocated handles.  Defers returning freed zspages to the
- * page allocator and batches the @pool->pages_allocated update until after
- * releasing class locks.
+ * skipping any unallocated handles.  When @nr > 1, groups handles by size
+ * class to free each group under a single class->lock acquisition.  Defers
+ * returning freed zspages to the page allocator and batches the
+ * @pool->pages_allocated update until after releasing class locks.
  *
  * The caller must guarantee that all handles belong to @pool, that no
  * concurrent zs_free() or zs_rebind_handle() operates on any handle in
@@ -1565,10 +1644,13 @@ void zs_free(struct zs_pool *pool, struct zs_handle **handles, unsigned int nr)
 	LIST_HEAD(zspages);
 	unsigned long nr_freed = 0;
 	struct zspage *zspage, *tmp;
-	unsigned int i;
+	struct zs_free_item item;
 
-	for (i = 0; i < nr; i++)
-		nr_freed += __zs_free(pool, handles[i], &zspages);
+	/* Avoid the stack batch buffer (and sorting) for nr == 1. */
+	if (nr == 1)
+		nr_freed = __zs_free(pool, handles, 1, &item, &zspages);
+	else if (nr)
+		nr_freed = __zs_free_many(pool, handles, nr, &zspages);
 
 	list_for_each_entry_safe(zspage, tmp, &zspages, list)
 		__free_zspage_lockless(zspage);
-- 
2.56.1.987.g2ec0ab4260-goog

