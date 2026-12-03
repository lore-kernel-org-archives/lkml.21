Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292863;
	b=VHem9rVnuwUV76BpiMsTGkhm0mzhCl5t+gjr9HYPeLcDfB3w7jK6YF16PuBvQQZclNsF
	 T4UwJPmvQoSc8fF5fvdx3OMhFnfQOWNVrV6pNrIMFCrlxL0RrnnY0B/H6k8JNiOD6oQDj
	 6rOPID2Q+yFITeaOl2fTDR18vv+K2UJ3vjzN+OpCqFekBoTo4Jt3bu2SxLGi9hRXYUJZd
	 /JKzdCTWWPxrfdVqiw7L8CCMMkcJG1S3I5rJdrulZGO20ZMNBylKg//9fPEwWL+9BFm7b
	 vDeWPeocT6v/H/xDTj3EluilGg4+TtEO3fA83wyo0v3qJQ9VHXh9yikq0u1uFpFNntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=Ofcum9HxA/AGVTBjZg4p7/UlbHLd/HWHZd5d1qKzfRZlO9B3kZpyPgXYzYqmQLTWkPba
	 3iK+DmOs69rAh0UpynLuHRssqEfkH/iLvQOJ4h8BzEE2JBIB0v4uqeHvDdPswn3Ux8nql
	 +0RS0HyBfFZQEKKmFzEdoGdwoGJurXNwWdOA5fGrDunaFnvPS+Kdl2FxJ0yKSqMFnQHJl
	 y41KtyjsEtjeDkbUYfgGCL+Gf0n7zRZiSEBVzJcMPOO1l+LsolyJ/WVZsTY4EFTvYT/Li
	 jChaUMsr8V/bdJoipzHheVir6E56TK0HNplw4e7DGw2UWIc6coYFE0Tv2uTQ1jcDU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LwkOmfad;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCB7606A687
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCB7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LwkOmfad
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso15887050eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292862; x=1796897662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=LwkOmfad0zFGl129WxTLvajAs9T/rq4nnhHqwQgL7DJ6DlfBV2Bt7cJizrxy81zssW
         SPTFoGJsjeGgp4J5KY2oM2pbo3ohYVLPO4e+JKkKx+U6imXFMbrls0n+90/eppUcC8NW
         IvpXBEC3rgQsk3AKTjC04fHFC7qxssiHzEX0s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292862; x=1796897662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=WTGqdy0V1BAJeiAcAeDAnVpMq8yQ+d9DkDYEuDq8bZOHmbMkTB2uatJhrtpGNDlEp+
         gQWr41odxXj/oLzWiZJWW5tW8rP/FRb7CcRlB/SeTb6wPKge2TB7yXZmNbz8kP2VGK9z
         6OnB+fI5Uzoih4B9H+Cn2vaEbsU8rkjxdqJykfz99KwHxyLIE7LjbRlXB3G+YofKJl1v
         pYVJGbgXDfIRdJuIfBmUuZesAW8XjfjTgDRxqsKbyXgVaSKJkLBGEOGrTw/oXcTXO4nf
         DguiInnZl5uPmk2EzlyeMWkOEYYMwfyo3wxe91Ohb6jTbfU5oZ+eCx2qB89wKiNE/UwR
         yMBg==
X-Forwarded-Encrypted: i=1; AL+hErGarysCJvD8dpCpXx8npwGOwJ4UoSCw6ofsnXBccksqqKh7hFjC+QCM13dkKA5x+ly7nmMw6b9/UdjT3T4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UQ2Bd9d7PWq6WSl+yz28ixHO3neWfluJQtXmhJaoPO5TiPPxb
	mDE2X7KmfIoNh7pR6v500vBoD5/JbnYox5Jk+rZ6Uv/rqh7wLcWl6fMnWXE/9DAbNQ==
X-Gm-Gg: AZFdTZfrWoq9GDkDl3/z1y964Ikm3gandqCNZTrr5FFqkOEMM1o8BxsT4zDllUngS7q
	lmdvFb3HFgGPEvUJli6Y7aVIBzm2Z1hq/KmduZLMZDKZOsC7FH6JLWfOE55BoMf/dN+C+vcPqIM
	z0N9RVl0yKOuxPJd9EUpDtOr4ovzc6Dn5O0fDU8fcfS9UWrLrhsWyltPsYq8bgeAExtmIwzGvaH
	8cUrJ2ETT0A50yEvD8WC0OD8U3B40Rb+48+TNMXhCb1iugVwIy68QHYl4RIbS61bbWpjH5j/yKY
	3YC+ZNMLoLftKXJj9h1RCkeCM1lkm6ROm4iF6++svbNtOjnyW6zKGQvbfvQdy0H5fZVNZIycLvY
	ecwK2SH1JT2UNK206OqY0V4NuE21a1DpytpjxzIRgm4wwhlQNnz35tRRGpTfEiFgwKGVz8Zm4oS
	8+D2/NVOeKAAeOx29MFxhLp4+naMQIC28M3wx2wBPYBMF3Mo9YDb0gLR3sWSlMR6ptP+mB7bsSZ
	WRfZw3lWmqtangk92MPu9OWbwmW0PmPhbroE3ju7teM0JaKRLBotKBUflsx1h8jAcC1YwFmK37u
	14XjrFPS/cAbGYFSwbNqo93xZ5eV7wBpEYoYmub+OlCAqRd5tFznY/H+CRF13UARQ4EM+FxYZ+C
	doYwyJWiotvkyUg4NKg==
X-Received: by 2002:a05:7300:d509:b0:385:ac93:91f4 with SMTP id 5a478bee46e88-385ac939fc3mr54662806eec.26.1796292861685;
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:21 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Chris Wiseman <chriswiseman@google.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH 1/4] mm/zsmalloc: remove shrinker
Date: Thu,  3 Dec 2026 19:13:34 +0900
Message-ID: <20261203101411.3609533-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261203101411.3609533-1-senozhatsky@chromium.org>
References: <20261203101411.3609533-1-senozhatsky@chromium.org>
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

From: Chris Wiseman <chriswiseman@google.com>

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
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
Acked-by: Yosry Ahmed <yosry@kernel.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 mm/zsmalloc.c | 76 ---------------------------------------------------
 1 file changed, 76 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..e4a359fcfaa8 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,6 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -264,17 +263,12 @@ struct link_free {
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
@@ -2109,62 +2103,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
@@ -2210,10 +2148,6 @@ struct zs_pool *zs_create_pool(const char *name)
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2225,6 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2311,7 +2237,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2260,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);
-- 
2.56.1.987.g2ec0ab4260-goog

