Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370563;
	b=S8lDpzlUFHr1GZgoUZGh9L+9MI2wWhMoQ4qTg2uZeGquGlv3PNwDJHUsrBwwzHEqHeuv
	 tz99Q7wPS/GriiaideN8r2Xk3pHyeoqWoV4m48hmxrszFUanvumHHtlex5w4TVOnAvg+C
	 lRtRf1tdzWmdIW4N12IXmf3pUY7DW9ksbLVJ5zAyY+acQ3TRrcJMLofm4JaxSIIg4lRtW
	 NtdsPhWrhADSQdqCfrhur+CATqHyKUBrX2Rneuw2kvVy+Rjm7bwKXsdQHz/4J+W0pvIdY
	 ke3XQNS1j39YQPZ9eYruj03VVRH2NBGHEPlKuOcWElUHO4oQ1IyQF/oXYvEECofHY4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
	b=H9H/M8vE9q0t/bpy6sqPzaloGu4941TnFaU0l3x30WnWwRRnALrRZQqO4YDILQDcvZsx
	 2mJ1sNuwJscNbDc1ZD5sd6O4hM2O4ZKurICKrFXPJQKI6JLFxDlikS0OM2iUUYkN4M5zi
	 mxo85RFBe2c0qFvCS1wIjxlUoOpKp6sF8jDaZofmWQmQZVoSgXyR+oio4zRB0Xn7uwmmQ
	 aQfLJdf3CGMkTs7Nl4prEaqmkDRPU26HjwEVCwCejM33RsIxgFuiKHnTisjm9lcSp+EiL
	 lIylANxch4nqebZ4bgIh78XEVEPvL5wtiygqSLVfvlKngt5rOoezuuebbM6XWtHDcPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VMyN/GY9";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAAB606A334
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAAB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMyN/GY9
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso8948305c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370563; x=1798975363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=VMyN/GY9ug63GXB4m81jmBGoLwnImCCWDoYvZeEdj4orn8bcpY1X9O8zBUP2+9WFUx
         EHigMVLwcerxcv8oRo8N6rFG8moMFFkmzVmzbDYm5212l8yUUQCsv/s0n4aba2T0bylp
         iFGBX8S2xoOM78cdHOGfHwjlfTbG+Cstnhn/CmhyG2dy8aZzEVCuJbc80ujZNFqNq7vn
         7sulmxi4qL7IkiI4YqvY+YMfSCVXxTXfKi6pVHu2Y8MoGYoM565IDzp1JfeNFIREqMMH
         R6h7wAnPJm9w/ATJidVQ8NpAmyuWjiAJmbqCOnwGzBZCPeufrZUdBnLLv++SM21FSSsf
         gYYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370563; x=1798975363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3YqimmrJPPyY5DV5FrSLRih4Tvn8zszBTca1pcStU=;
        b=15pSzESYfsMxb34Kt4NfemkQzkeMzlD8aYCMYw/H8KH4/nXdaByfWpNzwzaYPLA82G
         WnCueZt/ER+JxWoU1wbG3k8HM/0e4HUVVpbgjBJYasyblfMYbegluqi9Woo6JbrF/Og7
         32HQcWTCFg6jRziTWK0QmROEkkhwPYWfGhhFRf9Jd5ooSOFmUJuOrkodk8WCtyovyzJd
         KNexgjusH3ruc0CfYR0aYh65PHcfUCg1haLPQQvEHrIuxO1gBprGtbQPloM3DNmkW7Wb
         BHkUe/haN+dj9EzjJJyKe8p2hngi3TLTsdbYUKfXqHpqBW8NSr7OBudkv2ea2TvaS9NZ
         dFBg==
X-Forwarded-Encrypted: i=1; AL+hErHN5ATos/1X9Efncy77Ns8cXIF/PExiokH5IUHqPl9I1dckh7q72Rvz2FDXCTDrxmHm/NdKwoEwzaZN7iA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtYqVSu4OAzth9ubxoOsBUw6e63pYe60tjn79ckdwlzbLsP5fi
	NtnmhjjoGhpE9M+ZovWQ/KJSt5AyymuHzGnpjvS7xBvByxm14QgCUIQH
X-Gm-Gg: AZFdTZc5W3BtGMdmj/B0l4oNTf4aK+Bx29d4qAZGKtTdfpr/oNFItJ8m+SQJBuFbZCi
	uNXAWLDRKmpw5VEghAqGUBuxxgtEa8WHCqUDXCYRJtse1Vc7oKVdq9nuD20HR88NGe4fgRNB8RA
	zR4op3jiGNLnvTMfi49GhkOeWagS2UA0ABy9TQ7QCczSkywOZA6Nc2cmMUn8SEAYcxdswOxBMW1
	UCs2Id+CbIQKG1IglfFsHHwzrLTnBNPpTP7ahOF+LBPxw82/pfX2XwkzjsT08bMfH4jzxg2GRmu
	1e9XpvM2N3p03eMonqIGT2TI6le7M/veb1uKzjrOyOryZ9pR/2GwMRQ39/3Agw2gde6so6YkbYt
	O8gE7L54a+UkmJVfJ0ZBd4C6rCWeyg93wiJAKE461PeJ/HCN1l7uHw9NNbeFR0wegy+P0kR8vIq
	Qh/mAIzxnAaYMw1fhzjLAN5VTSg//LqP1tmSFmTFbsGd1vRbQzXoGl85x1gXHTNpORK+jxe19bL
	NeLsln3XI8xBtrvpq8DND5UFjQaS0+Tk3tnPkMxusG45AX3XbcaV3ephB6NdlO3Y2e0a6jfKXYm
	Vh8oAMtfj/uMkkLbftFymD2+thxjJ18PpnJTi7UnT8+XdDIyxP8f+WOFdqFH7TQ=
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1c9b28bb8c2mr15636648c88.2.1798370562567;
        Sun, 27 Dec 2026 03:22:42 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:41 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 03/10] mm: zswap: Store large folios in batches
Date: Sun, 27 Dec 2026 03:22:18 -0800
Message-Id: <20261227112225.32140-4-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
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

Obtain the nid once to use during each batch store of a large folio.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1010.40         1035.82
 sys  (s)                       51518.24        53686.77
 user (s)                       35403.20        35630.33
 zswpout                       906990011       925089094
 zswpin                        576299863       594526209
 pgmajfault                    573592856       591823594
 zswpwb                                0               0
 high_events                     6238493         6464675
 mTHP_zswpout:
  32k                            1299684         1302661
  64k                            1008865         1009753
  128k                           1015152         1019156
  2048k                           450040          440404
 2048kB-swpout-fallback           124260          134138
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.91%          30.77%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 231 ++++++++++++++++++++++++++++++++++-------------------
 1 file changed, 149 insertions(+), 82 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 8b1ec698b894..bea3775e2489 100644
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
@@ -227,7 +232,7 @@ static_assert(MAX_NUMNODES <= S16_MAX);
 
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
- * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
+ * its pool via percpu_ref (taken in zswap_store_pages()), so the id cannot be
  * reused under us.  Callers WARN and handle a NULL from a corrupt pool_idx.
  */
 static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
@@ -761,20 +766,37 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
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
+static bool zswap_entries_cache_alloc_batch(struct zswap_entry *entries[], u8 nr_pages)
 {
-	kmem_cache_free(zswap_entry_cache, entry);
+	u8 i;
+
+	for (i = 0; i < nr_pages; ++i) {
+		entries[i] = kmem_cache_alloc(zswap_entry_cache, GFP_KERNEL);
+
+		if (unlikely(!entries[i])) {
+			zswap_reject_kmemcache_fail++;
+			zswap_entries_cache_free_batch(entries, i);
+			return false;
+		}
+	}
+
+	for (i = 0; i < nr_pages; ++i)
+		zs_handle_init(&entries[i]->handle);
+
+	return true;
 }
 
 /*
@@ -1531,100 +1553,136 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
-static bool zswap_store_page(struct folio *folio, long index,
-			     struct obj_cgroup *objcg,
-			     struct zswap_pool *pool)
+/*
+ * Store multiple pages in @folio, starting from the page at index @start up
+ * to the page at index @end-1.
+ */
+static bool zswap_store_pages(struct folio *folio,
+			      unsigned long start,
+			      unsigned long end,
+			      int nid,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
 {
-	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
-	struct zswap_entry *entry, *old;
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+	u8 i, nr_pages, store_fail_idx = 0;
+	bool ret;
 
-	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL);
-	if (!entry) {
-		zswap_reject_kmemcache_fail++;
-		return false;
-	}
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
 
-	if (!zswap_compress(folio, index, entry, pool))
-		goto compress_failed;
+	nr_pages = end - start;
+
+	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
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
+	for (i = 0; i < nr_pages; ++i) {
+		/*
+		 * Set pool_idx before the xa_store() below publishes the entry, or a
+		 * concurrent reader could resolve a stale pool_idx left by slab reuse
+		 * to an unrelated live pool.
+		 */
+		entries[i]->pool_idx = pool->idx;
+		entries[i]->swpentry = folio_swap_entry(folio, start + i);
+		entries[i]->objcg = objcg;
+		entries[i]->referenced = true;
+		entries[i]->nid = nid;
+		INIT_LIST_HEAD(&entries[i]->lru);
+	}
 
-		WARN_ONCE(err != -ENOMEM, "unexpected xarray error: %d\n", err);
-		zswap_reject_alloc_fail++;
-		goto store_failed;
+	for (i = 0; i < nr_pages; ++i) {
+		if (!zswap_compress(folio, start + i, entries[i], pool))
+			goto store_pages_failed;
 	}
 
-	/*
-	 * We may have had an existing entry that became stale when
-	 * the folio was redirtied and now the new version is being
-	 * swapped out. Get rid of the old.
-	 */
-	if (old)
-		zswap_entry_free(old);
+	for (i = 0; i < nr_pages; ++i) {
+		struct zswap_entry *old, *entry = entries[i];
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
+		if (entry->length == PAGE_SIZE)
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
+	for (i = store_fail_idx; i < nr_pages; ++i) {
+		if (zs_handle_is_allocated(&entries[i]->handle))
+			zs_free(pool->zs_pool, &entries[i]->handle);
+	}
+
+	zswap_entries_cache_free_batch(&entries[store_fail_idx],
+				       nr_pages - store_fail_idx);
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
+	int nid = folio_nid(folio);
+	unsigned long start, end;
 	struct zswap_pool *pool;
 	bool ret = false;
-	long index;
 
 	VM_WARN_ON_ONCE(!folio_test_locked(folio));
 	VM_WARN_ON_ONCE(!folio_test_swapcache(folio));
@@ -1658,8 +1716,17 @@ bool zswap_store(struct folio *folio)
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
+		ret = zswap_store_pages(folio, start, end, nid, pool, objcg);
+
+		if (unlikely(!ret))
 			goto put_pool;
 	}
 
-- 
2.39.5

