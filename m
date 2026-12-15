Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324148;
	b=GuKR7sC/2mT1G8eY2De634rOrh75+IX12HTmFFjU+QAnDbXHDLrUHM/YlV6UKEXXjfxX
	 LmpoNRt0s+u6DVn5UW2UvznPLVvXmmSUzjw2hbidOcsOO+HlQDU6kZrhUGrYC/zD4wW7f
	 q/yvQYrjHpIGdfJSr9acK+nd5JZE1XRSkRAWSHOeMPQAlpMS25VgzjVArRJp64B6RDaKr
	 I7urn6SiQhOk3BcCRzmkLjgdUQZPWDDJMyfH78Q9GgydOHjqc2eOafUfMBxlHKIKIyVcy
	 j0Pxik8J3stDnzEAQE2ZMrM9FpqqJLtfqlnOLJilv0DVTwYvNPl+8iKGcb3Mm8VySkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
	b=jI4cWQRQbU+nRWjBc5tHtpTLWQ05hYFqixL2fi9WLzOHRCMa7FfBFz882qQ60ro/qTzj
	 bIFeXcX0dAObZSCZj9YqzbaHBdTpu38jxykO0YALkI+b/9yPinRvVGLEEOE9A24TGphMp
	 NmR0HSWB6s4zg7ZFYA8sbXn7x7HL13/OG7X9KoTP9MSy6doYtVqfUBKCWityiEyFUqD/i
	 Y5F5zz/bouMtJN07RJRZmpEUZ8Y43obKUePOw1sGzwW/qnQs2MkHC5EZEhmioHfqB8jHx
	 WZmsNkbG6que0T4ZSj/NSXRD1/55Ri+1/6pwHtne2huMANACs5j4FevqqtUqy6cudAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZXln8C1;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C35606A6A9
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C35606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZXln8C1
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so697780c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324147; x=1797928947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
        b=IZXln8C1uMOfXAporYPOJpfk9Qm2QUMAYVtZdafTQlUrQz3K/Wu/KGEoT0EUmJStre
         xrymNQ4lZaVO6y99rDELdeEgn/VdT/UR/hgbhSP6vPtRgSEyMPZxXB4TS9uKSmJQUJdU
         iHBAR58vscfyXYb5E5O2xMFiDa7ToX8+FIVoZbz8Vjjr/DDEtQSt2wTCH2m7uPKdBK9i
         s+wK0cVjurLRr2e8VP1c03OKSYWOji/TYzaHLrr/31lEccj/B8i1DOOkScwL76hp//1H
         7AGqBOcKmPNCkB/tiGBOwyuh+M0HHx1wFRhMHwwLOM0sB0dxL4VfRIVDwzU/VkD1pATF
         DnQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324147; x=1797928947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D6DhIdsKFjpMthiomMpYQ/HmvyMJkhahHzkQokXe50Y=;
        b=QBplW+fWx2Vr69qNrBuT3sXEtgRdrs4aQYnrMvimgWZROpmoiC9JBryjMehERXqOyN
         GjuGAEcSCcAQ3HkamsGx8D8UW7uQIT3cYiDtqONMP9OuUAFjCSM+A4Gs8925PGJ3hPkO
         6Yeavf086JsGw989xvvsy80AovkWJiNV9bqDYYE4ze1kN0Jxg38Har+6t/RuEj/u32Rw
         nQ4/gbJD4l2iVvVgAB8JgWjBhL9TqcD6PEBqTPJI9VabKH3ZGA0Y64EafRI2fG7WGvNF
         UwmEn3XrDuqcxy9g3Y759hRcWeQ6kvveQWyPezOwcGgyZQYVMwLv9kEIA1BwYn5ulIEO
         N39g==
X-Forwarded-Encrypted: i=1; AL+hErEcmBuCN4UX83oGNnRQvwC5HnQJPc+QC7l2Sx9LrRZUW+mtVLun5CoMhRsB9bCSdZgX/ESQ5HyxRiU+ABk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OR2URPh1hslyEnpLiWHNwuaRVuUkKdG3gWQXOzZUe4JzjX83Y
	SgTolVMZywV7hVQz3XrssaLHlKe2O06cIY8Wmw7Uc/ISnfYZt906cV+3co9yyw==
X-Gm-Gg: AZFdTZcp8XNqJ+uYxpn9Eo461X2DlrvcHQG0gWtpixFB0Wo6RuQlLphNRogk20Ov89m
	VCmg1L5b1q0gxPHpEyqF+L0BMl71kcfEiEJ33yJJPnvJrOcotfPxIXxbUYWDnkPs4vR1ZRrUIri
	CKPto3lgUkh7buqrfbH0Lm9wp080wQq6GUEHSuZ9t60xqAEIF3bPb4oU5b+1coF/+v+4S7D7y4F
	A2f0gW7Xl48SZIOHMk7NTQbnvXohIfd2jhjzM6vTjG4kWI4kQLnk6NR8JAOA+AxNUkFTsdYnpTd
	Uktw09+SJIRUwZ1k+MVSUar2jNQbKO8XM7R5/pr65WOZsV8OIu9O7beY8WjzBhMNNfhzkjdaiPX
	rWxd9AoKY14+Q3ruh9Ki11kKKvi4q13Qn2VEF+MeXquBrgb8iA0w99oqEnSZ8Mqf4bJRWSOaWSZ
	9j9KS0E3C/TrFyz3Dmd41/pKMM2Whe4YDbMZjnNlm26ObbkmMK1eNXIwZyv7T9hIZsMLhh6JeGc
	EzBrmzT4cUn7ZXEXY6vIS9kU0/ePXSzrkEoSTx/oNftqFkuBkgHGNOqDPHka2xUuJ+U2dYfdt0K
	3X5LQnPNgxslbRhkYdVM+a7zugJNLfpY8nX6KIoHJDYuxXfWH98iAqO57IyUOiI=
X-Received: by 2002:a05:7022:b18f:10b0:1b7:7753:28a5 with SMTP id a92af1059eb24-1b777532949mr3756095c88.7.1797324146996;
        Tue, 15 Dec 2026 00:42:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:26 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v7 03/10] mm: zswap: Store large folios in batches
Date: Tue, 15 Dec 2026 00:42:09 -0800
Message-Id: <20261215084216.426-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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

Use batching when storing large folios in zswap. A new constant,
ZSWAP_MAX_BATCH_SIZE is defined as 4U to support processing batches of
up to 4 pages at a time while storing large folios. This commit
modifies the "store single page" approach to "store a batch of pages".

zswap_store_page() is replaced with zswap_store_pages(), which processes
a batch of pages with vectorized loops, and allows for batching
optimizations.

Obtain the nid once to use during each batch store of a large folio. To
facilitate this, a "struct zswap_store_context" is introduced to cache
information that doesn't change across batches, and to keep function
parameter lists and stack sizes concise.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                    mm-unstable      This patch
 ----------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,737.9983      3,725.2198
 CoV Sys time             0.85%           0.85%
 Throughput (KB/s)       63,311          63,329
 CoV Throughput           0.99%           0.88%
 zswap_store()       2,285.2471      2,271.4653
   aggregate
   latency (sec)
 CoV zswap_store()        0.04%           0.04%
   latency

 zswap_store() latency distribution - PMD folios:
 Average (us)        16,006.664      15,925.824
 p50 (us)            16,883.760      16,801.496
 p95 (us)            20,323.428      20,269.154
 p99 (us)            20,689.746      20,591.615
 Calls                  922,601         922,600

 zswap_store() latency distribution - 4K folios:
 Average (us)            29.383          29.155
 p50 (us)                29.310          29.068
 p95 (us)                31.924          31.695
 p99 (us)                33.835          33.533
 Calls              275,147,524     275,130,861

 Note:
   zswap_store() bpftrace latency runs were done separately, so as to
   not allow bpftrace overhead to skew workload level metrics
   (Sys time/Throughput).

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 244 +++++++++++++++++++++++++++++++++++------------------
 1 file changed, 162 insertions(+), 82 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 7e7dc1456337..eff1b4bf1a1a 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -85,6 +85,11 @@ static bool zswap_pool_reached_full;
 
 #define ZSWAP_PARAM_UNSET ""
 
+/* Store batch size for large folios. */
+#define ZSWAP_MAX_BATCH_SIZE 4U
+
+static_assert(ZSWAP_MAX_BATCH_SIZE <= U8_MAX);
+
 static int zswap_setup(void);
 
 /* Enable/disable zswap */
@@ -225,6 +230,14 @@ struct zswap_entry {
 
 static_assert(MAX_NUMNODES <= S16_MAX);
 
+struct zswap_store_context {
+	struct folio *folio;
+	unsigned long folio_start;
+	int nid;
+	u8 nr_pages;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+};
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -761,20 +774,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
+static void zswap_entry_cache_free(struct zswap_entry *entry)
 {
-	struct zswap_entry *entry;
+	kmem_cache_free(zswap_entry_cache, entry);
+}
 
-	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
-	if (!entry)
-		return NULL;
-	zs_handle_init(&entry->handle);
-	return entry;
+static inline void zswap_entries_cache_free_batch(struct zswap_entry **entries, u8 nr_entries)
+{
+	u8 i;
+
+	for (i = 0; i < nr_entries; ++i)
+		kmem_cache_free(zswap_entry_cache, entries[i]);
 }
 
-static void zswap_entry_cache_free(struct zswap_entry *entry)
+static bool zswap_entries_cache_alloc_batch(struct zswap_store_context *zc)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		zc->entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!zc->entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(zc->entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < zc->nr_pages; ++i)
+		zs_handle_init(&zc->entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1520,100 +1550,141 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	u8 i, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
 
 	/*
-	 * Set pool_idx before the xa_store() below publishes the entry, or a
-	 * concurrent reader could resolve a stale pool_idx left by slab reuse
-	 * to an unrelated live pool.
+	 * Co-locate entry initialization as much as possible here to
+	 * minimize potential cache misses.
 	 */
-	entry->pool_idx = pool->idx;
-	entry->nid = folio_nid(folio);
-
-	old = xa_store(swap_zswap_tree(page_swpentry),
-		       swp_offset(page_swpentry),
-		       entry, GFP_KERNEL);
-	if (xa_is_err(old)) {
-		int err = xa_err(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		zc->entries[i]->pool_idx = pool->idx;
+		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
+							zc->folio_start + i);
+		zc->entries[i]->objcg = objcg;
+		zc->entries[i]->referenced = true;
+		zc->entries[i]->nid = zc->nid;
+		INIT_LIST_HEAD(&zc->entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < zc->nr_pages; ++i) {
+		struct zswap_entry *old, *entry = zc->entries[i];
+
+		old = xa_store(swap_zswap_tree(entry->swpentry),
+			       swp_offset(entry->swpentry),
+			       entry, GFP_KERNEL);
+		if (unlikely(xa_is_err(old))) {
+			int err = xa_err(old);
+
+			WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
+			zswap_reject_alloc_fail++;
+			/*
+			 * Entries up to this point have been stored in the
+			 * xarray. zswap_store() will erase them from the xarray
+			 * and call zswap_entry_free(). Local cleanup in
+			 * 'store_pages_failed' only needs to happen for
+			 * entries from [@i to @nr_pages).
+			 */
+			store_fail_idx = i;
+			goto store_pages_failed;
+		}
 
-	/*
-	 * The entry is successfully compressed and stored in the tree, there is
-	 * no further possibility of failure. Grab refs to the pool and objcg,
-	 * charge zswap memory, and increment zswap_stored_pages.
-	 * The opposite actions will be performed by zswap_entry_free()
-	 * when the entry is removed from the tree.
-	 */
-	zswap_pool_get(pool);
-	if (objcg) {
-		obj_cgroup_get(objcg);
-		obj_cgroup_charge_zswap(objcg, entry->length);
-	}
-	atomic_long_inc(&zswap_stored_pages);
-	if (entry->length == PAGE_SIZE)
-		atomic_long_inc(&zswap_stored_incompressible_pages);
+		/*
+		 * We may have had an existing entry that became stale when
+		 * the folio was redirtied and now the new version is being
+		 * swapped out. Get rid of the old.
+		 */
+		if (unlikely(old))
+			zswap_entry_free(old);
 
-	/*
-	 * We finish initializing the entry while it's already in xarray.
-	 * This is safe because:
-	 *
-	 * 1. Concurrent stores and invalidations are excluded by folio lock.
-	 *
-	 * 2. Writeback is excluded by the entry not being on the LRU yet.
-	 *    The publishing order matters to prevent writeback from seeing
-	 *    an incoherent entry.
-	 */
-	entry->swpentry = page_swpentry;
-	entry->objcg = objcg;
-	entry->referenced = true;
-	INIT_LIST_HEAD(&entry->lru);
-	zswap_lru_add(entry);
+		/*
+		 * The entry is successfully compressed and stored in the tree,
+		 * and further failures will be cleaned up in zswap_store().
+		 * Grab refs to the pool and objcg, charge zswap memory, and
+		 * increment zswap_stored_pages. The opposite actions will be
+		 * performed by zswap_entry_free() when the entry is removed
+		 * from the tree.
+		 */
+		zswap_pool_get(pool);
+		if (objcg) {
+			obj_cgroup_get(objcg);
+			obj_cgroup_charge_zswap(objcg, entry->length);
+		}
+		atomic_long_inc(&zswap_stored_pages);
+		if (unlikely(entry->length == PAGE_SIZE))
+			atomic_long_inc(&zswap_stored_incompressible_pages);
+
+		/*
+		 * We finish by adding the entry to the LRU while it's already
+		 * in xarray. This is safe because:
+		 *
+		 * 1. Concurrent stores and invalidations are excluded by folio lock.
+		 *
+		 * 2. Writeback is excluded by the entry not being on the LRU yet.
+		 *    The publishing order matters to prevent writeback from seeing
+		 *    an incoherent entry.
+		 */
+		zswap_lru_add(entry);
+	}
 
 	return true;
 
-store_failed:
-	zs_free(pool->zs_pool, &entry->handle);
-compress_failed:
-	zswap_entry_cache_free(entry);
+store_pages_failed:
+	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+		if (zs_handle_is_allocated(&zc->entries[i]->handle))
+			zs_free(pool->zs_pool, &zc->entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
+				       zc->nr_pages - store_fail_idx);
+
 	return false;
 }
 
 bool zswap_store(struct folio *folio)
 {
-	long nr_pages = folio_nr_pages(folio);
+	unsigned long nr_pages = folio_nr_pages(folio);
 	swp_entry_t swp = folio->swap;
 	struct obj_cgroup *objcg = NULL;
 	struct mem_cgroup *memcg = NULL;
-	struct zswap_pool *pool;
+	int nid = folio_nid(folio);
 	bool ret = false;
-	long index;
+	struct zswap_pool *pool;
+	unsigned long start, end;
+	struct zswap_store_context zc = {
+		.folio = folio,
+		.nid = nid,
+	};
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1647,8 +1718,17 @@ bool zswap_store(struct folio *folio)
 		mem_cgroup_put(memcg);
 	}
 
-	for (index = 0; index < nr_pages; ++index) {
-		if (!zswap_store_page(folio, index, objcg, pool))
+	/*
+	 * Store the folio in batches of ZSWAP_MAX_BATCH_SIZE. This gives better
+	 * performance than invoking zswap_store_pages() per-page, due to cache
+	 * locality of working set structures.
+	 */
+	for (start = 0; start < nr_pages; start += ZSWAP_MAX_BATCH_SIZE) {
+		end = min(start + ZSWAP_MAX_BATCH_SIZE, nr_pages);
+
+		ret = zswap_store_pages(&zc, start, end, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5

