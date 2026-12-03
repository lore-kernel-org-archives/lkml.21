Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292869;
	b=m9npN97VEDWQyqWGIH++0x5PjeDtlAevJ3bbFw3lvjoRni8PR7NoJ2BMb0UNALgcJw0C
	 BJ20IWWe4JOBugTSB7DJXTBTTniLc1N8uCXFzDQmIZ57DGEvIn1wCatmmrsWlM+GZKZxN
	 E3g2A/NOuAcafd42olsppndtd3JkB5SQmsgAWQ2Z5RDR0Ltvq6c8qwFHBfzq36Y4+dKiS
	 fAQgmokMeGObgC6mMxeV/HqNndan7M6UDHmBMjvaaT1IAm0aNMBYmFvNc8JjSOxaHNUch
	 mge/sQk9UPvNwZwWsXcCsR0Y5lieuFu9A3X9KmMT1qvTpn+1T2rfPG/dQpgC5Ns3QdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
	b=BdUSBg37zgxhcUH6kREq7pFX746yk97WnU5zHDwzcod8G5y7AEADN7nuP9DLSX5dIik4
	 UR2N3+hHfDKiA5dV5QUhB69Cmv5DqtptgkhnnjZL9fcYn95IjJ91CAWvVat/y+Vae/p0q
	 Nni3Q0PeIM/cZLFl4+8/stLjZ31nfvXcUEHb70bpf4GvdoadSjuNXpqzEh8EPi2QOSBlc
	 1cU8c4qoLTrInPpN5VyDVzXziUMyGWMdrEgO5Fv8kQlJNAmQqToJ0OuAse1RwQK/YnXmH
	 /RWYG385rfVLenHryk+pPpW2ErwK8rkSsmyTE00ASlZMxBi3RHR91qbLif429Kg26xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dbYsDNaS;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0402606A6A6
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0402606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=dbYsDNaS
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso365507eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796292868; x=1796897668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
        b=dbYsDNaSgfG9aziGWLwOkSVg9/CUncwxrmIrF4en77i6W3kJucjCbpCnLeqiNloLYz
         32yHnDoanmETtmdMmGD9sSRiWKJ1rQEtZljlgksOnwX8u7bRi8k98/p50KTO6kZWC95g
         mNjf9wFy+dK9+wtMYSKFCTLfjbizOpJAP0vd8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292868; x=1796897668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gngqIBJj8BvMSf71DDAkh0ByBrw5UFz2PN9rkYewBWE=;
        b=igPY/vea257dQipxASv/J1Ye7HooMmToJesTL3Ax4me1fwC4cEEq5d7j1+S7Z6cQ2J
         NGn5orRL/50rLJM7raMrn5chQLFxGvVo6EyT9avfe4iteccZIgNlAXT3x/neEe2mb6FE
         BtHooKQr9tLa7AielJ4oWb8cipi7t7nKNavS/wxYjz7GvJQXWtDLeCuSS4/KPe5CMhaU
         e8VrG7J5qB37Twt0DnG/lNQtLr5Np0csZjI1V9A0zHIwFM8aX9WkW8kGKwEVxsc5ammQ
         xL5o7QUXhTk52In4l+urs9qv4lsnMb1EwUwXkqG1vCqr/9zvphuyqp9CdrXuLjveBfSI
         LzVA==
X-Forwarded-Encrypted: i=1; AL+hErHldo4ZFEDNldL5xbMBO85ulOyw7/Hu8nxpDb3xdczwD831OregV2PMev6wRLrcx7t6jKZPIqn3f5ingog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LrEVXc/tzRvCdxJoOkgwrF03Ydqrkc3uwYZyyhnzOd6UldJqF
	kqoHC21+5OFosNABqMHcxU9PjM4OWQEdGrmL5ohxtPg9B2MaR4JybmWW/y5Xy6uDNA==
X-Gm-Gg: AZFdTZdl9wVIg9Nt9Ze3a0fy6B7YrEBezvK3l/Sson2+aGMkdNKWRR6pGz/t/oY9Shl
	9qbhLamstxkVEzV9otN//KrEhFMYQofXh3Js8PARjSzVZY75zjavNfaiV4imI2OWFRx6QmgxPlV
	1uQhNCeF1GEkPDIE3agIcS2Wn6dwHCdKrfoiV/A88wz8GHiI1YxqEpgF+K+7DsSlPUy6Zkg152v
	9U9aYbYW7lBjSOrh+YXvJGZn5YRITqhsoePkoEBbWHRXxfPo9i+DFSn6VBtzALapkGi7OHz4F+q
	+YiKHN8edmCjFWGnHHBCe3KawfUktxCsBGDE89BB7O1/mTzfTg1a3VLjCSN/8ngvXn7yCyN1YTh
	YKZdRV1+6qq0vqTI2d2gVyoA4TfuNXDV/j4T0J/Lh8CwZeakLoq6jhlVx5Dcn1NbVwlKgQCKdIl
	S0PBO/RKDcWV5cmArq8kHHNbHilbh2a1B7Ft586vv2yI8I39RCrR2wxsE2BUkoyIrIoOavn89q8
	2AU6jew0/Ef4hYd0+GUAxZvcEMdBfWqWD4u4Q2fZWeGUyNTYtpec4rzTzBsdVvoR5bcYho2X52B
	yA0ZlqwgFdj4Yg5AGL/Lt3xOjBiefwNN2oE4Zo1vAS5eDhdhr75XaFCj6chCw/Vc5I1uzIwvAlO
	G8MZY4bqvQDRzarpovA==
X-Received: by 2002:a05:7300:d508:b0:387:3f07:4869 with SMTP id 5a478bee46e88-3873f075a3dmr3435413eec.37.1796292867818;
        Thu, 03 Dec 2026 02:14:27 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm142897056eec.21.2026.12.03.02.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:14:27 -0800 (PST)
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
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH 3/4] zsmalloc: add deferred threshold compaction
Date: Thu,  3 Dec 2026 19:13:36 +0900
Message-ID: <20261203101411.3609533-4-senozhatsky@chromium.org>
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

Removing the shrinker stops mid-swap compaction stalls, but workloads
that free objects (app exit, large swap-ins) can leave fragmented pools
behind [1] if userspace does not trigger compaction, or when swap-out is
proactive and never hits global memory pressure.

Add a per-pool delayed work queued on system_dfl_long_wq with a 10s
delay.  The idea behind a 10s timeout is to space out zs_free() bursts
(which are common) and compaction.  This, basically, replaces shrinker
compaction, that triggers only under memory pressure and potentially
overlaps compaction with heavy swap-out IO, with a proactive compaction
that keeps pool fragmentation below requested margin (even on a system
that is not under memory pressure).

x86_64 QEMU/KVM (LZ4 zram):

Proactive swap (memory.reclaim, 16 x 20 MiB apps, kill half each round,
4 rounds, 12s settle):
                                    shrinker  removed  deferred (5%)
  Post-settle overhead avg (MiB)        72.2     72.2            3.0
  Post-settle overhead avg (%)        48.86%   48.86%          3.79%
  Total pages_compacted                    0        0         17,886

Without global memory pressure the shrinker never runs and 72 MiB of
holes stay allocated, while deferred compaction frees 17,886 pages once
after the 10s delay and keeps overhead at ~3 MiB (3.8%).

Active swap churn (4 vCPUs, 512M RAM, 4 x 140 MiB, 16s, 3 runs median):
                                    shrinker  removed  deferred (5%)
  Mid-swap mem_used (MiB)              136.1    140.9          140.5
  Total pages_compacted              220,864        0              0
  Access p99 latency (us)              13.89    13.93          13.81

Under active swap churn incoming swap-outs refill holes on their own,
so deferred compaction compacts 0 pages mid-swap, whereas the shrinker
compacted ~221k pages for a ~4 MiB difference.

Parallel munmap (8 vCPUs, 8 x 64 MiB swapped out, 10 rounds):
  shrinker removed:           median 8.84 ms (mean 9.09 +/- 1.62 ms)
  deferred (threshold=0):     median 8.59 ms (mean 9.03 +/- 2.13 ms)
  deferred (threshold=5):     median 9.16 ms (mean 9.70 +/- 2.12 ms)

All three are within noise, with no measurable zs_free() regression
from fast zs_class_can_compact() check.

Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [1]
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 include/linux/zsmalloc.h |  3 ++
 mm/zsmalloc.c            | 84 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..a90079bb00ad 100644
--- a/include/linux/zsmalloc.h
+++ b/include/linux/zsmalloc.h
@@ -12,6 +12,8 @@
 #include <linux/compiler.h>
 #include <linux/types.h>
 
+#define ZS_DEFAULT_COMPACT_THRESHOLD	5
+
 struct zs_pool_stats {
 	/* How many pages were migrated (freed) */
 	atomic_long_t pages_compacted;
@@ -54,6 +56,7 @@ size_t zs_huge_class_size(struct zs_pool *pool);
 
 unsigned long zs_get_total_pages(struct zs_pool *pool);
 unsigned long zs_compact(struct zs_pool *pool);
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index 6e4caf264330..920ac07443ae 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,6 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -41,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(10 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -270,6 +272,8 @@ struct zs_pool {
 	struct zs_pool_stats stats;
 
 	struct dentry *stat_dentry;
+	unsigned int compact_threshold;
+	struct delayed_work compact_work;
 #ifdef CONFIG_COMPACTION
 	struct work_struct free_work;
 #endif
@@ -426,6 +430,9 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -1492,6 +1499,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
 	}
+
+	/* Created a hole in a partial zspage, check if compaction is needed */
+	if (fullness != ZS_INUSE_RATIO_0)
+		maybe_schedule_compact(pool, class);
 }
 EXPORT_SYMBOL_GPL(zs_free);
 
@@ -2123,6 +2134,77 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
 }
 EXPORT_SYMBOL_GPL(zs_pool_stats);
 
+static unsigned long zs_pool_can_compact(struct zs_pool *pool)
+{
+	int i;
+	struct size_class *class;
+	unsigned long pages_to_free = 0;
+
+	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
+		class = pool->size_class[i];
+		if (class->index != i)
+			continue;
+
+		pages_to_free += zs_can_compact(class);
+	}
+
+	return pages_to_free;
+}
+
+static void async_compact_pool(struct work_struct *work)
+{
+	struct zs_pool *pool = container_of(work, struct zs_pool,
+					    compact_work.work);
+	unsigned int threshold = READ_ONCE(pool->compact_threshold);
+	unsigned long total_pages;
+	unsigned long pages_to_free;
+
+	if (!threshold || atomic_read(&pool->compaction_in_progress))
+		return;
+
+	total_pages = zs_get_total_pages(pool);
+	if (!total_pages)
+		return;
+
+	pages_to_free = zs_pool_can_compact(pool);
+	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
+		return;
+
+	zs_compact(pool);
+}
+
+static void maybe_schedule_compact(struct zs_pool *pool,
+				   struct size_class *class)
+{
+	if (!READ_ONCE(pool->compact_threshold))
+		return;
+	if (delayed_work_pending(&pool->compact_work))
+		return;
+	if (!zs_class_can_compact(class))
+		return;
+
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
+}
+
+static void init_deferred_compact(struct zs_pool *pool)
+{
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
+}
+
+int zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (WARN_ON_ONCE(threshold >= 100))
+		return -EINVAL;
+
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	if (!threshold)
+		cancel_delayed_work_sync(&pool->compact_work);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
+
 static int calculate_zspage_chain_size(int class_size)
 {
 	int i, min_waste = INT_MAX;
@@ -2165,6 +2247,7 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
@@ -2257,6 +2340,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
-- 
2.56.1.987.g2ec0ab4260-goog

