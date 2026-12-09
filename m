Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778612;
	b=SvRc5pf/lkJZXBnJvwvSEcHP7arYWzR/CgnJOx1PdNP4COr5aTWYxvx5uL+HhRLgHHOk
	 h1yvnhtABPJuOxbH5EBfwtYAt0i3bpAHOSQjekrYpkHN6n+m8ix9uQjVTp4YNz1ivCc5l
	 W1mmDDBvqGnNcaEBkEP9z6OaP8MgOnHzGTnuwb2MgylwozMyiuMzjC5O4EZK+/JLbEhPL
	 ai3mnPDevJfllPv4yjcm2Qfil1a+LxoXeqVoim3mkcXEyLW5qXeoEPuaGfOTsaxVjg8+4
	 w3baWfDoPK02/K1m7CqUH/w7P2dVygp8co+e3fvFC3sGTOACLhvWA599uU/V+gwdtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
	b=FN2EOgKOGGxE+zuvLzjnJNNSxyupwQ1la2zx0wDbthlHzyJQB6WOyqeBPMwtJ0LEP6AH
	 +BRfJtF3PNChz0+K3mQpC5KXw/Knuu81tK/xUt3LMyjrhMsNCvcG0ouiWB1QlqxsinNiI
	 Cnqa7DUi5pu9XlNy4eaH/ZiXFhJTugCr9N4eJA6cmRJ652BWJOZXYsVMynMzI30hHSRo1
	 B/don7UxclyVki93nTYXT72b5iGKJQZjUO60uZnZN5uU0ZXt6Gv1UduHgesnYggrpjQ0K
	 25jXtZf3jBfnJld+sxnfHCHmkSVjk1HknZZt6qGr4o6EScQwoTNe3VjyxXpD+VO7bCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RilCykkE;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60636606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60636606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=RilCykkE
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5e346b658so5018377b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778610; x=1797383410; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
        b=RilCykkEWXSKpTP8iF2Fyf1eVB6RQwxG94XWL5MT0SfPYj6WhSF57uRUHF3/oigTAY
         iU/+DKEO88b42tj2DgLSnogo4gOqyjXg6+leqA2wjlPjZG5CGB3+YKaMpGxk3jwKKa2H
         s2ilJ54i5v4sy/Ijscwc8ZHQm03rasxC9HOz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778610; x=1797383410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vk71ATPco7ngjSLIKXP9JOrfoyvnIYOqN7lL5nG9QMs=;
        b=PbY1F558l/5ENc4T7HxcWPtBG2wWZ+nEOoQzb2k0hG/WwgD9cJNI8ZoXmxo1UHq+0z
         nM67CvQT6itJwsh2wTcSZ1FsTpa6Z2G0mmgufnRG6CpLPM0lPmI9m/XrwaUZ3BH7OChz
         /Ssa1yyiRbcq9d1/Rv5plYpZQbeVx8ntMPtq07t27GJHq/EfywMhP6hXEUOdU6KDM6ep
         iR+7+7OukW1En2curgNoFGe/XCb1PgJAPlRgTrUN33XZ+UeyTgcspnYW8bGS0N6OWGBa
         +wGXaz8nyQp6yeudaEsI9bkB0whhm78dL3eh/5PaNlpF0DUgfumus3Ue/MPCr3nqR2QD
         JLXQ==
X-Forwarded-Encrypted: i=1; AL+hErGdg0hNRgMVayat79yZLsKohGoWaHnEAJzBUf0Vl9DVNviJZNad1PjVZEl6FtdjdEnDgGHK7U4hNmmOnzY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+L4U+ESAKqDO4Lqz1qvS06GLr7tJVf9Xl1XjRx3XYp+WWf4zG
	BPIlX1N0Hx0m9+1ACE/SBcL24lrCPmhXlH7vWGHMJC4JH50QlLcavZ8OHdE7yNg+HJM=
X-Gm-Gg: AZFdTZc3cVI59u1IYYrVwOwUxLG7plS4GikbWGfxXxvFVaq6FMesM/K38jgwdAWN4Fh
	bcNIrElDF0dnWcDsn+Iv/mCQma3vFOjW+nCfbhUTPeU31OOD+pGaLpjB8IhsvWkMbfl3ejtJ9vg
	AavETd2IyQtPOVTr1MGM+PSCj0IX0QQPoA++F9nEFU0v13DLZs2EhmbwElg5vHfL3/AiJxziHN+
	fKWZ1SN+ceDJTfmtNUfjW9ttlcBUDBnUXYB9mdYvUvRWcaPpO6qsAEg+M41art4X9RBSeY5cHz0
	qPHDeGOfHtopMTnnop1vqJ8ZxoS3wKrS+OlBHs3tNvCUgHnXIPi0cDGwhidS2FIdKCwx9cIJBD/
	FBA+5sSamkfKZPyTVPhwRviPgpm5e8gKgLGwn85Awqn5JlvKHFrSIIezIooVE2af/0ZDl04u5MU
	RzQwNlnGlhSqOEHiXZi643LRIwkS6KDoXsdVLi0MzSEgOJZtP7p05vaYYglBzBhOtjEzBTckxiT
	kLQjGo43/K+NBwpBCTLNhsdpkUJXqvuY2L8MWqNZ97Mtsa2DufA5OESW9j/xNN/GSnDfcS7Koxl
	lMXMMhi4bbjAXFM1yPaSEwu7lJmvmCyThtWPRs3L8vH872zPCf7aq7JdP83uMtjTQ3QmxLc46JH
	6MSVPX1LjSI1PjmvoOOIHrrYwwsOHRgF+kIyUeUyL1WcsWks+A9etxr2f4pVxaGPBxl2jxY50EK
	k6RgIdzPZj8+aSfxX6t0Gz8vJOPlf7iHbdpBsqDg4q8rKs+Rtpf6dGMhja/SINcxhvdFv2yF7KJ
	g2lP7H+cAdnYkEWXzY=
X-Received: by 2002:a05:690c:e3cb:b0:8b3:3caf:11a with SMTP id 00721157ae682-8b7358b29b7mr5912927b3.4.1796778610215;
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm3508837b3.42.2026.12.08.17.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:09 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:07 -0500
Message-ID: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg stock
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

The per-CPU objcg stock holds less than a page of charge per slot. When
a slot is short, kmalloc() charges a page and leaves the unused charge
in the slot, and kfree() can then push it over the limit and uncharge
the page again. A loop can therefore unfortunately hit both slow paths
on every iteration. The same limit also unfortunately makes whole kmem
page charges bypass the stock.

To improve this, let's let slots keep whole pages and drop
allow_uncharge, and trim to 16 pages when a slot goes over 32. That
would constitute half the charge stock's per-slot limit, and be enough
to cycle all 16 pages of a default pipe through one slot once the next
patch uses the stock for kmem pages. Cached pages then stay charged and
count towards MEMCG_KMEM.

Offlining a memcg reparents its objcgs before draining the stocks, so
obj_cgroup_memcg() returns the parent by then and the descendant check
in the drain scan never selects their slots. Let's have the drain scan
also flush slots with whole pages on dying objcgs, so the offline drain
releases pages cached before offlining. __refill_obj_stock() checks
percpu_ref_is_dying() under the stock lock and uncharges whole pages for
dying objcgs, so a refill after the drain does not leave pages charged
to the parent.

The drain scan runs without the stock lock. If a refill sees the objcg
as live before offlining kills its percpu ref, the scan can then pass
that CPU before the refill updates nr_pages[]. This can leave up to 32
pages per slot charged to the parent until a later drain picks them up
through the same dying check.

In the same setup as in the previous patch, kmalloc() and kfree() pairs
take the following times in ns:

                                             before   after
    2048 bytes, straddling a page             82-98   40-44
    2048 bytes, other runs                    40-47   40-44
    256 bytes, not straddling                  40.8    40.9

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 102 +++++++++++++++++++++++++++++-------------------
 1 file changed, 61 insertions(+), 41 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index b2bbc1c0fef8..770153e99a48 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2125,15 +2125,19 @@ static DEFINE_PER_CPU_ALIGNED(struct memcg_stock_pcp, memcg_stock) = {
 
 /*
  * NR_OBJ_STOCK is sized so the entire hot path of obj_stock_pcp
- * (lock, accounting metadata, nr_bytes[] and cached[]) fits within a
- * single 64-byte cache line on non-debug 64-bit builds. With 5 slots:
+ * (lock, accounting metadata, nr_bytes[], nr_pages[] and cached[]) fits
+ * within a single 64-byte cache line on non-debug 64-bit builds. With 5
+ * slots:
  *   lock(1) + index(1) + node_id(2) + slab stats(4) + nr_bytes(10)
- *   + pad(6) + cached(40) == 64 bytes.
+ *   + nr_pages(5) + pad(1) + cached(40) == 64 bytes.
  * A CPU can thus consume/refill/account against five different objcgs
  * (typically per-node variants of the same memcg) while incurring at
  * most one cache miss on the stock.
  */
 #define NR_OBJ_STOCK 5
+
+#define OBJ_STOCK_PAGES_LOW	(MEMCG_CHARGE_BATCH / 4)
+#define OBJ_STOCK_PAGES_HIGH	(MEMCG_CHARGE_BATCH / 2)
 struct obj_stock_pcp {
 	local_trylock_t lock;
 	int8_t index;
@@ -2150,6 +2154,7 @@ struct obj_stock_pcp {
 #else
 	uint16_t nr_bytes[NR_OBJ_STOCK];
 #endif
+	uint8_t nr_pages[NR_OBJ_STOCK];
 	struct obj_cgroup *cached[NR_OBJ_STOCK];
 
 	struct work_struct work;
@@ -3462,6 +3467,7 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 				struct obj_stock_pcp *stock,
 				unsigned int nr_bytes)
 {
+	unsigned int nr_pages;
 	int i;
 
 	for (i = 0; i < NR_OBJ_STOCK; ++i) {
@@ -3471,7 +3477,15 @@ static bool __consume_obj_stock(struct obj_cgroup *objcg,
 			stock->nr_bytes[i] -= nr_bytes;
 			return true;
 		}
-		return false;
+
+		nr_pages = DIV_ROUND_UP(nr_bytes - stock->nr_bytes[i], PAGE_SIZE);
+		if (stock->nr_pages[i] < nr_pages)
+			return false;
+
+		WRITE_ONCE(stock->nr_pages[i], stock->nr_pages[i] - nr_pages);
+		stock->nr_bytes[i] = stock->nr_bytes[i] +
+				     (nr_pages << PAGE_SHIFT) - nr_bytes;
+		return true;
 	}
 
 	return false;
@@ -3525,20 +3539,18 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 	if (!old)
 		return;
 
-	if (stock->nr_bytes[i]) {
-		unsigned int nr_pages = stock->nr_bytes[i] >> PAGE_SHIFT;
-		unsigned int nr_bytes = stock->nr_bytes[i] & (PAGE_SIZE - 1);
-
-		if (nr_pages) {
-			struct mem_cgroup *memcg;
+	if (stock->nr_pages[i]) {
+		struct mem_cgroup *memcg;
 
-			memcg = get_mem_cgroup_from_objcg(old);
+		memcg = get_mem_cgroup_from_objcg(old);
 
-			memcg_uncharge_kmem(memcg, nr_pages);
+		memcg_uncharge_kmem(memcg, stock->nr_pages[i]);
 
-			css_put(&memcg->css);
-		}
+		css_put(&memcg->css);
+		WRITE_ONCE(stock->nr_pages[i], 0);
+	}
 
+	if (stock->nr_bytes[i]) {
 		/*
 		 * The leftover is flushed to the centralized per-memcg value.
 		 * On the next attempt to refill obj stock it will be moved
@@ -3549,7 +3561,7 @@ static void drain_obj_stock_slot(struct obj_stock_pcp *stock, int i)
 		 * limit enforcement accuracy and potential CPU contention,
 		 * so it might be changed in the future.
 		 */
-		atomic_add(nr_bytes, &old->nr_charged_bytes);
+		atomic_add(stock->nr_bytes[i], &old->nr_charged_bytes);
 		stock->nr_bytes[i] = 0;
 	}
 
@@ -3582,6 +3594,15 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 		objcg = READ_ONCE(stock->cached[i]);
 		if (!objcg)
 			continue;
+		/*
+		 * Offlining reparents objcgs before draining, so the memcg
+		 * check below cannot find pages cached for a dying one.
+		 */
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    percpu_ref_is_dying(&objcg->refcnt)) {
+			flush = true;
+			break;
+		}
 		memcg = obj_cgroup_memcg(objcg);
 		if (memcg && mem_cgroup_is_descendant(memcg, root_memcg)) {
 			flush = true;
@@ -3595,8 +3616,7 @@ static bool obj_stock_flush_required(struct obj_stock_pcp *stock,
 
 static void __refill_obj_stock(struct obj_cgroup *objcg,
 			       struct obj_stock_pcp *stock,
-			       unsigned int nr_bytes,
-			       bool allow_uncharge)
+			       unsigned int nr_bytes)
 {
 	unsigned int nr_pages = 0;
 	unsigned int stock_nr_bytes;
@@ -3635,26 +3655,34 @@ static void __refill_obj_stock(struct obj_cgroup *objcg,
 		}
 		obj_cgroup_get(objcg);
 		/*
-		 * Keep the xchg result in the unsigned int local; storing
-		 * it directly into stock->nr_bytes[slot] (uint16_t) would
-		 * silently truncate values >= U16_MAX and bypass the flush
-		 * guard below, leaking page-counter charges.
+		 * Keep the xchg result in the unsigned int local, since
+		 * stock->nr_bytes[slot] only has room for what is left of it
+		 * once the whole pages are taken out below.
 		 */
 		stock_nr_bytes = atomic_read(&objcg->nr_charged_bytes)
 				? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		WRITE_ONCE(stock->cached[slot], objcg);
-
-		allow_uncharge = true;	/* Allow uncharge when objcg changes */
 	} else {
 		stock_nr_bytes = stock->nr_bytes[slot];
 	}
 
 	stock_nr_bytes += nr_bytes;
 
-	if ((allow_uncharge && (stock_nr_bytes > PAGE_SIZE)) ||
-	    stock_nr_bytes > U16_MAX) {
-		nr_pages = stock_nr_bytes >> PAGE_SHIFT;
+	if (stock_nr_bytes >= PAGE_SIZE) {
+		unsigned int stock_nr_pages = stock->nr_pages[slot] +
+					      (stock_nr_bytes >> PAGE_SHIFT);
+
+		BUILD_BUG_ON(OBJ_STOCK_PAGES_HIGH > U8_MAX);
+
 		stock_nr_bytes &= (PAGE_SIZE - 1);
+		if (unlikely(percpu_ref_is_dying(&objcg->refcnt))) {
+			nr_pages = stock_nr_pages;
+			stock_nr_pages = 0;
+		} else if (unlikely(stock_nr_pages > OBJ_STOCK_PAGES_HIGH)) {
+			nr_pages = stock_nr_pages - OBJ_STOCK_PAGES_LOW;
+			stock_nr_pages = OBJ_STOCK_PAGES_LOW;
+		}
+		WRITE_ONCE(stock->nr_pages[slot], stock_nr_pages);
 	}
 	stock->nr_bytes[slot] = stock_nr_bytes;
 
@@ -3663,12 +3691,10 @@ out:
 		obj_cgroup_uncharge_pages(objcg, nr_pages);
 }
 
-static void refill_obj_stock(struct obj_cgroup *objcg,
-			     unsigned int nr_bytes,
-			     bool allow_uncharge)
+static void refill_obj_stock(struct obj_cgroup *objcg, unsigned int nr_bytes)
 {
 	struct obj_stock_pcp *stock = trylock_stock();
-	__refill_obj_stock(objcg, stock, nr_bytes, allow_uncharge);
+	__refill_obj_stock(objcg, stock, nr_bytes);
 	unlock_stock(stock);
 }
 
@@ -3709,24 +3735,18 @@ int obj_cgroup_charge(struct obj_cgroup *objcg, gfp_t gfp, size_t size)
 	 * to allow one less page from being charged, but we can't rely
 	 * on the pre-charged bytes not being changed outside of
 	 * consume_obj_stock() or refill_obj_stock(). So ignore those
-	 * pre-charged bytes as well when charging pages. To avoid a
-	 * page uncharge right after a page charge, we set the
-	 * allow_uncharge flag to false when calling refill_obj_stock()
-	 * to temporarily allow the pre-charged bytes to exceed the page
-	 * size limit. The maximum reachable value of the pre-charged
-	 * bytes is (sizeof(object) + PAGE_SIZE - 2) if there is no data
-	 * race.
+	 * pre-charged bytes as well when charging pages.
 	 */
 	ret = __obj_cgroup_charge(objcg, gfp, size, &remainder);
 	if (!ret && remainder)
-		refill_obj_stock(objcg, remainder, false);
+		refill_obj_stock(objcg, remainder);
 
 	return ret;
 }
 
 void obj_cgroup_uncharge(struct obj_cgroup *objcg, size_t size)
 {
-	refill_obj_stock(objcg, size, true);
+	refill_obj_stock(objcg, size);
 }
 
 static inline size_t obj_full_size(struct kmem_cache *s)
@@ -3813,7 +3833,7 @@ bool __memcg_slab_post_alloc_hook(struct kmem_cache *s, struct list_lru *lru,
 				return false;
 			stock = trylock_stock();
 			if (remainder)
-				__refill_obj_stock(objcg, stock, remainder, false);
+				__refill_obj_stock(objcg, stock, remainder);
 		}
 		__account_obj_stock(objcg, stock, obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
@@ -3850,7 +3870,7 @@ void __memcg_slab_free_hook(struct kmem_cache *s, struct slab *slab,
 		slab_obj_ext_set_objcg(slab, obj_ext, NULL);
 
 		stock = trylock_stock();
-		__refill_obj_stock(objcg, stock, obj_size, true);
+		__refill_obj_stock(objcg, stock, obj_size);
 		__account_obj_stock(objcg, stock, -obj_size,
 				    slab_pgdat(slab), cache_vmstat_idx(s));
 		unlock_stock(stock);
-- 
2.56.1

