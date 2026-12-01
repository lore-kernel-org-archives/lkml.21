Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137355;
	b=TbntV5cgUfucWhwzrLVaIpaimN95JTl7gackb/wk/9CpqFY9Qk7LT/MUj7WnoddO72cU
	 tneMHkWZh4ALGpv/fhRLJ0gZEOqBeqgxUaijlirgMNgGNyHW4y+GWo8LOwg3/DVQdFC4h
	 kT7ItnCzBrlDpc8JUMRaxcdSgihD/7+cTXjNr1IIYxopJ7frt2dBB5CIbAdyynQCRfTV4
	 AMzaSczH3hBp+NSsqx/sc51t9txko6/72oV8dfgKEbDQNMawjCw1/+IZtQPJ8IZwNVZd8
	 Zmc/6NKfPaunVol+eyjw7aJepjZcI4j8DIt/adOrCkf79wC2K1eQSsToUGAgt+R+9nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:Date:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
	b=hA1DE7eTOwPdKAIehT0UE5i7/TShHSLMRXpjlseYQqNP3yd8cOpFvXx26Gl285/+tfn5
	 UoTwLty5ZTSsOmDSvXhz/OFqVoCW0ck7ewVknaP4Gse28ihTh9AoGjNFQFUDea9qyaw/f
	 CGdkPfKTVsvjwkBjrtCQilOqiP1BKjB8ioLK14T8sZWCyMpHP1Qp0JbjVDYZZ0AgjhYY6
	 1FQsIe8+ItyMe8NIRCBvkE+R2vhTf204YkY7WsFjArHrM4OD1VFI9KIBsOkZJbS3qfWDb
	 11oeHFCrpafdVEDPhD3u1HB5VAttNhmJYVia4z4PYROdptkb6q8PgiplUme3TJAnVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--chriswiseman.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NxPnvrJt;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD25D606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD25D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--chriswiseman.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NxPnvrJt
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3869865a304so13633656eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:02:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137354; x=1796742154; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:date:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
        b=NxPnvrJt304kfc89KVSVQRqI+NnS/P+y3dH2/xo3Z7lhYW7ztu9wM3g8EVJvu4Da8N
         /xRs2xvscalA7VmyG0ZbdcVV73tpWPXKSccyltfPBdR+LPcf/pHgPkiV7CUw40Z+Vlbz
         MjLUG5Lxn4/StnscYWYt02delILJn4d3AbNYeJbG0Sf/PMEG8SgNl8aFNRUNJAP+88LI
         1gJ1QeTh+ghxJntqIJko84iMsYss7TyZDQip048LSqecSH4AV3hY9Nz/pEoA+0y035mj
         +lbsv1p04r8wQsroQtl43/xLeTnoEzhsAUbZpfdep/PP/H9dr/YF3ONq5RtmKorheMuS
         UQZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137354; x=1796742154;
        h=content-type:cc:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbRi/I6n16WNg7Ofl0HG3J8ApkO3HohdWH0LxJmMknM=;
        b=qApiDFiXNb2m8xvtNv7O98ZjufgEpzKQG6afZDvpPojmwRPYdM8gQ/VtQfY3Kvaugx
         3QT5fMN8Hh4FJGt7A6dZWz2KnSvatMlA0zCtcF6FalcFcJRvqscq/lN8S5s22HeP6QWQ
         /ZsrWeGfLBksje2KFMDLhX16vSMx7wIATv3+HyCZcizM5Uw8nKPNR8LWFKYNF/5alO7Z
         2P0b4rX3fxdFBnXKN91X7bHWJ6vv9LSnDlswXAJ2ecBIxhXbQFOky8759iGtfzxq5oTH
         vX1NvSPQ5M/2z9KQefMmucdO1ANjR5dq2lvmpVn7ASS+Tyvj2JOukglAWOvbLPEhq4HS
         FYfQ==
X-Forwarded-Encrypted: i=1; AL+hErEy+HYzxNjensR107G8F6irI2Os2NFmTK7qBg+8jNsNcJXvyd1WHxa2NFsUhPFdEZIkjgskaiRooEtzkOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gBUohorv0yylOT+Lalby0tj+HAFGUtvFBYzLIhAU0is05ZXLr
	bT0Z4V5S51DlhCwsqFfMViUF+7X1L7RxONGXG8FbPit4qufHjYIPKIB5sPsuimDkiLn8BwANeLP
	O3TRezcOuoiWwvmT1il8uydOc4YZvXg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from dyb11.prod.google.com ([2002:a05:693c:630b:b0:384:5243:f41d])
 (user=chriswiseman job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:339a:b0:36a:18e2:64c with SMTP id 5a478bee46e88-3856fd5bf6bmr36694409eec.11.1796137352958;
 Tue, 01 Dec 2026 07:02:32 -0800 (PST)
Date: Tue, 01 Dec 2026 15:02:30 +0000
Message-ID: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
Subject: [PATCH] mm/zsmalloc: remove shrinker
From: Chris Wiseman <chriswiseman@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Chris Wiseman <chriswiseman@google.com>
Content-Type: text/plain; charset="UTF-8"

zsmalloc registers a shrinker to run automatic pool compaction under
memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
ignores sc->nr_to_scan and compacts every size class, taking
write_lock(&pool->lock) and per-class locks (dropping them only when a
destination zspage fills or pool->lock is contended).  During active
memory pressure, swap-out allocates concurrently from the same size
classes, so physical pages freed by mid-swap compaction are immediately
reallocated.  Incoming swap-out refills free slots on its own, while
shrinker compaction contends with page faults and swap-out.

In the RFC discussion, Xueyuan Chen reported compaction stalls up to
269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
QEMU shows that removing the shrinker eliminates mid-swap compaction
churn without increasing active pool memory usage for either zram or
zswap, and cuts zswap page-fault latency under active swap-out:

ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):

                                       Before      After
  Pages compacted mid-swap              2,218          0
  zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
  zram mem_used_total (post-compact) 111.2 MB   110.9 MB

ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):

                                       Before      After
  Active swap-out pool size           95.9 MB    95.1 MB
  Active swap-out p50 fault          3,262 us   2,414 us (-26%)
  After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)

For zram, userspace can still trigger compaction explicitly via
/sys/block/zram<id>/compact (zs_compact()), and mm_stat's
pages_compacted now reflects manual compaction only.  For zswap, the
shrinker only reduced pool size after new swap-outs stopped; as
discussed on the RFC thread, reclaim-time compaction hurts active fault
latency without reducing active pool size, and any proactive compaction
interface for zswap can be evaluated separately.

Remove the zsmalloc shrinker callbacks, registration, and header
include.  Because zs_register_shrinker() was the only remaining reader
of pool->name (zs_pool_stat_create() passes the name parameter directly
to debugfs), also remove pool->name and its kstrdup()/kfree()
allocation.

On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):

  arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
  x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)

Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Suggested-by: Yosry Ahmed <yosry@kernel.org>
Signed-off-by: Chris Wiseman <chriswiseman@google.com>
---
 mm/zsmalloc.c | 76 ---------------------------------------------------
 1 file changed, 76 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d46..17ef924f748b 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -38,7 +38,6 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -270,17 +269,12 @@ struct link_free {
 static struct kmem_cache *zspage_cachep;
 
 struct zs_pool {
-	const char *name;
-
 	struct size_class *size_class[ZS_SIZE_CLASSES];
 
 	atomic_long_t pages_allocated;
 
 	struct zs_pool_stats stats;
 
-	/* Compact classes */
-	struct shrinker *shrinker;
-
 	struct dentry *stat_dentry;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
@@ -2115,62 +2109,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
-static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	unsigned long pages_freed;
-	struct zs_pool *pool = shrinker->private_data;
-
-	/*
-	 * Compact classes and calculate compaction delta.
-	 * Can run concurrently with a manually triggered
-	 * (by user) compaction.
-	 */
-	pages_freed = zs_compact(pool);
-
-	return pages_freed ? pages_freed : SHRINK_STOP;
-}
-
-static unsigned long zs_shrinker_count(struct shrinker *shrinker,
-		struct shrink_control *sc)
-{
-	int i;
-	struct size_class *class;
-	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
-
-	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
-		class = pool->size_class[i];
-		if (class->index != i)
-			continue;
-
-		pages_to_free += zs_can_compact(class);
-	}
-
-	return pages_to_free;
-}
-
-static void zs_unregister_shrinker(struct zs_pool *pool)
-{
-	shrinker_free(pool->shrinker);
-}
-
-static int zs_register_shrinker(struct zs_pool *pool)
-{
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
-
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
-
-	shrinker_register(pool->shrinker);
-
-	return 0;
-}
-
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2216,10 +2154,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2297,14 +2231,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	/* debug only, don't abort if it fails */
 	zs_pool_stat_create(pool, name);
 
-	/*
-	 * Not critical since shrinker is only used to trigger internal
-	 * defragmentation of the pool which is pretty optional thing.  If
-	 * registration fails we still can use the pool normally and user can
-	 * trigger compaction manually. Thus, ignore return code.
-	 */
-	zs_register_shrinker(pool);
-
 	return pool;
 
 err:
@@ -2317,7 +2243,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2341,7 +2266,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);

base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
-- 
2.47.0

