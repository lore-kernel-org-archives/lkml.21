Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273551;
	b=kKvx0aqvfbOGY4Z35qQmMqOtT+HcA0oNiDUGb47CdTcBjaBH73Cj64JjyvOoDpUJpbMS
	 JhYw94iuoI0/ONLy4sw6eOgD0lz0J4GBR0MV2lHerPzbggL1rq9qkEeOJg3v6W1Fp83Lo
	 4SDzf8jIBOMe/WZ4XudtZUM6OabnSpj/LClqcV6qESgK3czcf7p7TEk8QTnNRG5HFU3Ai
	 KxQZk4iqj7SyzTd8rHCTUGTs5avhsLS8LwtSSOkBpP8eKEx+ez8EN2RMKmUDoMBX9HyBM
	 Gj2wxys4/1wTEA8XfAZWmYWVc+12AIbgVw3sfk9/xqWKZP0Mhy3VdNqUmCD6Y4NCIFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
	b=bAkAUJuZ2QwOERqkrzCteZOCgbDli00eJ1SO1Odm3wYSkdhsVwUI/4meWai5ohjx4ABg
	 aypueTm62HS7mxkz26yG8UtkgbM6cPiX8Q1Iqq5ch9yMz3I2Bmvh8UKmbthxXYNUHCG79
	 Jxz+QSyl6/KpMPLa7FIYELw0CYsnDLQe2iyLR90kAD1iK19JHkkpg1JL57Jf7PZSz1EmO
	 VBmRRn0MQuc9nVbFdom9x1IdInoVgr24GzIcFGRZxa4qmUGWlMWTWzaC0j4fWJxqfYCCC
	 bV1eRT6WKEX3FWrC31cbHtaFxC6Nks/6aR+aVawz560+L6hDqZtTXxQPQwMG9mBvjEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="YOzt/cpM";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADAA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADAA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YOzt/cpM
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3863db981d4so19015497eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:52:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796273550; x=1796878350; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
        b=YOzt/cpMwBkG7vmfJstccg9ZJSB1iFlVcrQ6CygZh+tgo5dZcIquGwoSc2+kbWsp6G
         n3j4wvqRTsKC7uRoEEUcspfp37N+Rivo6yx9ZwOtsG3mX4xx3jR4DqXJaOoldJUq9A9n
         ECvwVCHQ7WOy+tsgysdHVFqA9EWeUS5zm3HcU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273550; x=1796878350;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E3bK25vVUiJq0eJYQz1pSGOEomMplGzP3Hsy4nfFPVw=;
        b=EfHShTqyypus2kD98fSeTTvKvmVtDTnt7zLTfdEGKTmakUdKZuty+wAR8Mw8WpC93W
         cFIwa/q5m+yDt149x7DscdebZlzZWRClDcg7LnULmkwPbybDcFKP8uK/k8faH+93Y7ZR
         0rziWxfVAXarrl2Qy+3/16Mjkbp6E9X5YzScBk41WNRuyFoz1UClcBb/oCPl60fpEU+O
         PooNcYVkLjcSS/v45qklrafRB8FVY+Rh+f7xItFXK+WELEVbn7UphQXo1UrPNxkiKoHs
         Jd0L6OzlA2H+GH0nLX+r29n9FawkwVPYfyydM3cqriEE3/aqUWKw17rqPw1pHEqEXqg6
         hYpA==
X-Forwarded-Encrypted: i=1; AL+hErF1VExDOh6HhlY51BEu9YMrZ+zaJoh/u49Xc4z9deSQ5bzZ3LhCQ2nPDN0W9Ynx4T908p2ou0oyBH8Rckg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n2K6n4MywJ666ZQcMXFWzrF0wDWSVqNGalV473weaWBSqvioq
	a4bwwCOneRvZwA60NgUk80Bz+qnneO8QHiDS27DG2sJtzVocTnNzYmVJrMCba9uUTQ==
X-Gm-Gg: AZFdTZe00bK1LvelLj/xw16UXcS7+joEQe1lVJ2yjWlPSSZshpRwquW8KzJloY94UlY
	2W/v+Fc1W5+G2aXjeK0YBsaECVZiJyP/SUX3ksOM8k7FpPJ8k8Ulza9IPZGUjknioK4BWp0sPtg
	TWmx5vndKqab8uF3HUyll9qXXTDJO1OmYVAFa5c2WpzyA9tmMqnWz/8vbN1uL4aOLPZQm2Ym2fb
	svYTYulZPykp/aSXmWUCM275eVWAwyGWGkd5ugLjdr1sQ88fGGGDu9/eUTwCg39iTjoCs3PAqex
	xdyFMIMu3l4Sf+wyAh3tfSkiVkbU1iGD52J1fhFOUUlpylXVh3fSRr00K6kHmpXlgej87qPuvb7
	ckSyw7+oYDxD4kdLZ6ba8eaKjHG28Qw7CL1m1JHlH1d0U+ldQqtS//S1TczsHOJppFjuZNIzGTg
	xRCY/aeoxufVXQYMyTbjE1qkWLECRw5anRTMSFawHlvt/7PDfWmGWBGJx3XpksTrpdZIsM/btWd
	y+2sPD/L0XV4JEn4A3lon8+G3FzTQE9v+m52WtFwZW87PpqzmseQnqyKKMrOBIK49zwiqlCviCj
	hvmt9q7NhWIkSGl2KJuKnqrWBeObeWONYsUZo7sv0zF41OeVwTCBRIIPOiN7MMf7Z+Mz
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr39690007eec.24.1796273549871;
        Wed, 02 Dec 2026 20:52:29 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38730405b61sm11382122eec.24.2026.12.02.20.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:52:29 -0800 (PST)
Date: Thu, 3 Dec 2026 13:52:25 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>
Cc: Chris Wiseman <chriswiseman@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Nanzhe Zhao <nzzhao@126.com>, Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axDxrAla_MHEVROJ@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDknU_Jp0asc1nS@google.com>

On (26/12/03 13:24), Sergey Senozhatsky wrote:
[..]
> > I wonder if we should consider some sort of a background compaction
> > triggered by zram instead of shrinker callback.  E.g. when zram observes
> > that mem_used_total to compr_data_size ration goes above some run-time
> 
>                                          ^ ratio.  Every single time!
> 					 Every single time I try to spell
> 					 "ratio" a "ration" comes out.
> 
> So, atop of Chris' patch.  Just a (vibe coded) sketch of an idea.
> Writeback is another case which creates fragmentation, but writeback
> is already called by user-space, so user-space can call compaction
> immediately after writeback.
> 

An alternative idea: do deferred threshold-based compaction on the
zsmalloc side, so that zswap folks also get it.

This basically replaces zsmalloc shrinker (which triggers when things
are bad) with a threshold-based compaction, which keeps zsmalloc memory
waste within a certain limit.  Sort of sounds like a decent improvement,
but there are some tradeoffs.

---

diff --git a/include/linux/zsmalloc.h b/include/linux/zsmalloc.h
index 3232bc9c33b2..7c689135cdc5 100644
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
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold);
 
 unsigned int zs_lookup_class_index(struct zs_pool *pool, unsigned int size);
 
diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index a1b6161fd237..c381ae768375 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -32,7 +32,7 @@
 #include <linux/scatterlist.h>
 #include <linux/spinlock.h>
 #include <linux/sprintf.h>
-#include <linux/shrinker.h>
+#include <linux/jiffies.h>
 #include <linux/types.h>
 #include <linux/debugfs.h>
 #include <linux/zsmalloc.h>
@@ -42,6 +42,7 @@
 #include "zpdesc.h"
 
 #define ZSPAGE_MAGIC	0x58
+#define ZS_COMPACT_DELAY	(10 * HZ)
 
 /*
  * This must be power of 2 and greater than or equal to sizeof(link_free).
@@ -264,21 +265,19 @@ struct link_free {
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
 #endif
+	struct delayed_work compact_work;
+	unsigned int compact_threshold;
+
 	/* protect zspage migration/compaction */
 	rwlock_t lock;
 	atomic_t compaction_in_progress;
@@ -432,6 +431,8 @@ static void init_deferred_free(struct zs_pool *pool) {}
 static void SetZsPageMovable(struct zs_pool *pool, struct zspage *zspage) {}
 #endif
 
+static void kick_deferred_compact(struct zs_pool *pool);
+
 static struct zspage *cache_alloc_zspage(gfp_t gfp)
 {
 	gfp = gfp & ~(__GFP_HIGHMEM | __GFP_MOVABLE);
@@ -541,18 +542,27 @@ static struct size_class *lookup_size_class(struct zs_pool *pool, size_t size)
 static inline void class_stat_add(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] += cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] + cnt);
 }
 
 static inline void class_stat_sub(struct size_class *class, int type,
 				  unsigned long cnt)
 {
-	class->stats.objs[type] -= cnt;
+	WRITE_ONCE(class->stats.objs[type], class->stats.objs[type] - cnt);
 }
 
 static inline unsigned long class_stat_read(struct size_class *class, int type)
 {
-	return class->stats.objs[type];
+	return READ_ONCE(class->stats.objs[type]);
+}
+
+static inline bool zs_class_can_compact(struct size_class *class)
+{
+	unsigned long obj_allocated = class_stat_read(class, ZS_OBJS_ALLOCATED);
+	unsigned long obj_used = class_stat_read(class, ZS_OBJS_INUSE);
+
+	return obj_allocated > obj_used &&
+	       obj_allocated - obj_used >= class->objs_per_zspage;
 }
 
 static void __init zs_stat_init(void)
@@ -1461,6 +1471,7 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	struct size_class *class;
 	int fullness;
 	struct zspage *zspage_to_free = NULL;
+	bool kick_compact = false;
 
 	if (!zs_handle_is_allocated(handle))
 		return;
@@ -1481,6 +1492,10 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 		} else {
 			kick_deferred_free(pool);
 		}
+	} else if (READ_ONCE(pool->compact_threshold) &&
+		   !delayed_work_pending(&pool->compact_work) &&
+		   zs_class_can_compact(class)) {
+		kick_compact = true;
 	}
 
 	spin_unlock(&class->lock);
@@ -1488,6 +1503,8 @@ void zs_free(struct zs_pool *pool, struct zs_handle *handle)
 	if (zspage_to_free) {
 		__free_zspage_lockless(zspage_to_free);
 		atomic_long_sub(class->pages_per_zspage, &pool->pages_allocated);
+	} else if (kick_compact) {
+		kick_deferred_compact(pool);
 	}
 }
 EXPORT_SYMBOL_GPL(zs_free);
@@ -2005,6 +2022,9 @@ static unsigned long zs_can_compact(struct size_class *class)
 		return 0;
 
 	obj_wasted = obj_allocated - obj_used;
+	if (obj_wasted < class->objs_per_zspage)
+		return 0;
+
 	obj_wasted /= class->objs_per_zspage;
 
 	return obj_wasted * class->pages_per_zspage;
@@ -2017,6 +2037,14 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	struct zspage *dst_zspage = NULL;
 	unsigned long pages_freed = 0;
 
+	/*
+	 * Fast lockless check to avoid taking pool->lock and class->lock
+	 * for classes that have no compactable pages.  The exact counts
+	 * are re-checked under locks below.
+	 */
+	if (!zs_class_can_compact(class))
+		return 0;
+
 	/*
 	 * Protect against races between zpage migration and zs_free() /
 	 * zs_rebind_handle() (only when ZS_OBJ_CLASS_BITS does not apply),
@@ -2024,7 +2052,7 @@ static unsigned long __zs_compact(struct zs_pool *pool,
 	 */
 	write_lock(&pool->lock);
 	spin_lock(&class->lock);
-	while (zs_can_compact(class)) {
+	while (zs_class_can_compact(class)) {
 		int fg;
 
 		if (!dst_zspage) {
@@ -2109,29 +2137,11 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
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
+static unsigned long zs_pool_can_compact(struct zs_pool *pool)
 {
 	int i;
 	struct size_class *class;
 	unsigned long pages_to_free = 0;
-	struct zs_pool *pool = shrinker->private_data;
 
 	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
 		class = pool->size_class[i];
@@ -2144,26 +2154,50 @@ static unsigned long zs_shrinker_count(struct shrinker *shrinker,
 	return pages_to_free;
 }
 
-static void zs_unregister_shrinker(struct zs_pool *pool)
+static void async_compact_pool(struct work_struct *work)
 {
-	shrinker_free(pool->shrinker);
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
 }
 
-static int zs_register_shrinker(struct zs_pool *pool)
+static void kick_deferred_compact(struct zs_pool *pool)
 {
-	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
-	if (!pool->shrinker)
-		return -ENOMEM;
+	queue_delayed_work(system_dfl_long_wq, &pool->compact_work,
+			   ZS_COMPACT_DELAY);
+}
 
-	pool->shrinker->scan_objects = zs_shrinker_scan;
-	pool->shrinker->count_objects = zs_shrinker_count;
-	pool->shrinker->batch = 0;
-	pool->shrinker->private_data = pool;
+static void init_deferred_compact(struct zs_pool *pool)
+{
+	INIT_DELAYED_WORK(&pool->compact_work, async_compact_pool);
+	pool->compact_threshold = ZS_DEFAULT_COMPACT_THRESHOLD;
+}
 
-	shrinker_register(pool->shrinker);
+void zs_set_compact_threshold(struct zs_pool *pool, unsigned int threshold)
+{
+	if (threshold >= 100)
+		threshold = 99;
 
-	return 0;
+	WRITE_ONCE(pool->compact_threshold, threshold);
+	if (!threshold)
+		cancel_delayed_work_sync(&pool->compact_work);
 }
+EXPORT_SYMBOL_GPL(zs_set_compact_threshold);
 
 static int calculate_zspage_chain_size(int class_size)
 {
@@ -2207,13 +2241,10 @@ struct zs_pool *zs_create_pool(const char *name)
 		return NULL;
 
 	init_deferred_free(pool);
+	init_deferred_compact(pool);
 	rwlock_init(&pool->lock);
 	atomic_set(&pool->compaction_in_progress, 0);
 
-	pool->name = kstrdup(name, GFP_KERNEL);
-	if (!pool->name)
-		goto err;
-
 	/*
 	 * Iterate reversely, because, size of size_class that we want to use
 	 * for merging should be larger or equal to current size.
@@ -2291,14 +2322,6 @@ struct zs_pool *zs_create_pool(const char *name)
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
@@ -2311,7 +2334,7 @@ void zs_destroy_pool(struct zs_pool *pool)
 {
 	int i;
 
-	zs_unregister_shrinker(pool);
+	cancel_delayed_work_sync(&pool->compact_work);
 	zs_flush_migration(pool);
 	zs_pool_stat_destroy(pool);
 
@@ -2335,7 +2358,6 @@ void zs_destroy_pool(struct zs_pool *pool)
 		kfree(class);
 	}
 
-	kfree(pool->name);
 	kfree(pool);
 }
 EXPORT_SYMBOL_GPL(zs_destroy_pool);
