Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798776;
	b=bup/W5Ppp/XKcQ69RDy8go505pOjbrjOM5ZUOg6Kqkk8kGrq2aWjqFxoY05LXVDwVXKu
	 NexPeizSsg2MiMwdYwZRjv6yQJ5sW2Klkn9/aLScju6ZkivxcOs6qjLVq/7OPb+9Em5/I
	 mUEYmkYi536rsUdi38KHymsTVax+3Ga+UaTGrK3r3dhrNat+mnU9/liW3AD2zihSPk1Yw
	 fRzpeSOQ7fGy4rRUhZHXwsfCqX9NlTum4QM/EG1LIrhuxcar97LXPN31jptKwpBRHaA9F
	 qdBBzvwTFcIyTr354aIWkUJjDWfIXyB47t0W+8zp9EPVnVZ7isssPUMePriNpifcGnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
	b=le9d6P2XcIG3vVxqOyTS7mBOU8yPtxo6ETVjTBXi9EMeLOqbkmLevwYsIZKzBjuEwqrH
	 d5PJ8rmwo2uWAMAk67FxDQSuRAbR2ocaBfdKtIBNz2AabATm8HL64sUAFUzTLAkMB2zG1
	 6tT4SF1OGZe3yVmc4mdqWiWgtm6kjiyw3X6yyMzPYOvGRkmHMm2XrrqGYrOsTdLnfFPa/
	 evXeOxmxCa1uU/sbsn0RvX7XpnQxVtau5HzvYN31fCTYeFpP3s/g3YHCSWeH+ZDIGQaVw
	 PE4fgMRsx8mSoK3kwFJwosvPqH/wYi+2zLK3u5Bjrq2CzfjN7a+mpLaL8yP5GdaAprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QM2M70t4;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79759606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79759606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QM2M70t4
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02ee04378so5472085ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798775; x=1797403575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=QM2M70t4KXk+tQ8Ooqrvv42PZsHBJ0hXCPDae7r9dBaGU0+gMsRjI1+wJLBDQ5I7TB
         Q89uuJt4KnmmKxo5tSnZ82Ein3u1bNqPQvqje8JxZRpM9nrjkhRNIggkSHa2uA5tBalp
         Y9kmRmBBTy0kjHoKEU9wkbzdx9BYTHWP+n0iA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798775; x=1797403575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WX7EUaw8lQdy/4hN5wxcy+nl0qYdMvOzWcogvmpUpNM=;
        b=E1oKKLKhTZXWzGYA4ibKs+TbbD9FhmC+bWuz12728t1t7CoGRTysseZzw7kyFlCzEV
         DlqLdejknHoo7i5vBWIQO9oGKbo5bfLKhn6BFSEzGg4GpCPWOINmXiI8sWBtvCSgAhzT
         DQa4Hhq30nSOaUrfPj3PAQqIrFyqmdSewfmy8PH3OFFhA68THSuW5U/BA5mv7fzZfFHp
         AuPe233fPqP6BvsQY0Qk3TFT9QdoYFtss7l8n7e++Cq+9FCkay+CXRf7Ipo1mqtNCwsh
         yP5HknGKpRz9BfuV7/pZWL5HRh3osNOZ3AdjY/9tfzaMRM75WFifSQs0saWm0C8IaMCo
         VWZQ==
X-Forwarded-Encrypted: i=1; AL+hErHjDuoEIGIpFSX+ezRveWCpZBZMn4XodWZ0v/ja1PzBqULpVi0cNMldV7HDHKv0S1EWj/1cZObEiwRuyvo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7dLff07SZ0HBaFfXuFcB+OrD/aLtyP9zfHWMWIVrXJq0QFkPx
	fgb3U8NGae7Rv1nfsCDMwaTbruIBCOV75tFwXuCe3i1t1guEaxWmtsKhDyPBMpIiotmiO9ncp23
	BPJA=
X-Gm-Gg: AZFdTZel7utBe1tKAJz8BccaHeWa01Lw1niSvgfkCUDevDv5zZ8QDY8XDOuXUcNKcuf
	NGrJbXTRNO/8kSML0tsPft9u0OQ/9tor5GIZF2+6C0rNheAD/WivKDuCM2+ilZE5SFm5VxlJalI
	G1gQjV/3/7P5tMy61UjOcTl1JxkCjO0GjIiP6hUp389C5SAYkUis894hIEGkmHZzY76xhWb9w1m
	dcVD2CQnfhdfbFXGyd644nK+Ae3SetgHnOkaUiwCR8aht5r83blVcmyUqlkPu6/dX9d88e/rguy
	PGfTKoiytfOlmNnGn8X2junsjXvZa8s/lOiTX7E3dRaeiZFqsAQnWe7NA4Nzn5KqNRgsvPuxpwM
	f/yiQv+Fj3NneNoLtFc1DeyvP+OklcmyMdmBGQ182m71zPyFprNaDsDph5mxmiBhM+ukv0SnqT9
	d6Y/sQbFDhe/9yAlY0BtVoOqZMoq/GfoYXNyrdHrGPkxFP5I1HWj5q5cw6L9WsVENAf8ZBWXcDw
	n3zLiwL0P5rLNRqYjMTFxORrhqnVouBTrTHAU3Rh2NY6TOMEQ6RCOWQMpJ9CQi0VWWW/3grtH5s
	DylldVHLRX4D6ZUeqLkx7f3dnmzNGltv9IAHHZ0FdxPGTetayjB2qATBERK6fAfgT7rSC8LV7NB
	MNpI4Q0udBXEBQhFb
X-Received: by 2002:a17:903:4690:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f42c418ae3mr19466825ad.22.1796798774840;
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:14 -0800 (PST)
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
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Date: Wed,  9 Dec 2026 15:45:38 +0900
Message-ID: <20261209064551.1637354-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209064551.1637354-1-senozhatsky@chromium.org>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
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

