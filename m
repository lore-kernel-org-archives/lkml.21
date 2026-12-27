Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370568;
	b=mL6CioPyTF2T9wRFqjlqoI0glEZIHHaKwI/sjz9geNx/Rpt72jDhB9WL81KBINO8m8fE
	 +btp/ZeWqFrktdyLeSkcgl+alrG/aVH4yTnKORJIgM4BGZCgusmKCbRcVXTGWE4/FZsCZ
	 SaR3+XJR5Htj/HHKgT9qjmCAGhZ/6I7G2tCkwJ604XuRVpGGVBgrDDuU5XswUKVfkJ4r+
	 kYV0neroA1uWy5oGRbhgiXSRVsppNyvsb5b3kUU0SqHvGMuCOAw2SDhS/q7vxsjdhk+zU
	 VYmmAz7z+EusRidb5I2oHJ3e9vEi9oyEPPBt878WXHDIJs6EGnoYXiaNYd8pcv36uBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
	b=bkYIbpUjtKz0ccLoLwDRUarssEGl8CgVi0n1K3Pc+Y+MhjdRhAueY2HMDOELx4wgBSBV
	 hb8vbuagQLbXEqxTqiFvkg7FiExnhDKLDXlGmoAC2nDT8ZDx3VVEUvS82ublNweVm7DqF
	 TylIwCAwAA0GTCsVtped7sgKdJgSm4QvswH97f3PlTNlBgJQnQK3Xx643mc6TIsEtgOKZ
	 Mg3rqP0pHgcI8hN9g3s5he+BS5eeSUCfj5aRWBFXvSZA7wYJNGV8HQ2CtuD33XGZu2p/w
	 kRUhxTBcn4vi20JGqbepFQrVFGF8ZXfVh9NsHqWYCn/0qU9cUEvqEmykR+2SclzHrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0aSGoNw;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E53D606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E53D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0aSGoNw
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1cd844d8719so851383c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370566; x=1798975366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
        b=c0aSGoNwUzeBlkYRn1YWIQlUGIvOcL6WLVARWIcXyHP/H+1KDx6mStLuPoC+hdC+X5
         Jzp9odUgLAN6mH8j0arkKkaSLu2r2Y/kGe9sIHadCpZr9ogLpUMosagxO5Q3Ja3kmJdP
         oac5EbtYrHZSDOUVk3JG9kf0oWHYE7q5TN3bVZYtQfUeqoblLJPgVTT4iQKgAsEDkADU
         oz2iwk0V8js6R9V7avTzP3urnhMuzm/R6hxCXRYVvedmR7COF15Unk1h2+jIWOso9jNF
         w/BGwxRCwp3CDC+f9uo6UQf8ao4g4A6v+yRKwR9xi648fa2BPLp/b1py7lNWdMTCK3Ar
         oaEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370566; x=1798975366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DQnY+msdD1cXT8eiuuwL4jMxX5wznbepAPpAaGlXO0=;
        b=YSGPQ/YfIQSOgEXyMQqkpP/ZEDy+rk2ppjwZnGihf7TovliF8fAH1FV/ZnV5IZYe2w
         xeOIcGMAxVCsc66nMVENhTX+cJWH39KLPYACCN6L8sYMA6xbKGdTXRKiQSbrr3olbdTb
         NzhmBivn/w8BggoUimhpmknsq8q1jFJ0XWNjbowiBVm3HU/HnTZtpwt/hyX9FUaZHRB6
         pxSoEbzQtrEwPIC9HScCrd3HhqcPP1laZ7nkmhHz1lpvtP75praohBEpoggagMe6mHyq
         4JwcTPFidnm15wJF8I6kWav+fXmhSTNGZXASjRCDWcLLziUVR1dAPUyBNHDmY8qx6GLO
         UGFA==
X-Forwarded-Encrypted: i=1; AL+hErEItxEaUKZGmnQ0qmcLvf2YH98+8HXnV0GqujCpyccwxcYLZ3m+QIAgRx/9itfGDWL7jk1vOgl2KWyRwKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDCkdXgkuO1NxCxmefhryIVdouHKXEmRr0M5AU4DMV9nz9lMqO
	wQyzxRE/oRnvLFIdggqy7xPEkfBnJSpfgkvMQBWG1YVv/YwNTYJworSR
X-Gm-Gg: AZFdTZeHK3yWO2Ltjiyylh6S2rYuZXHMmx7+EYxULBR6g9Elj8TzXYqrALneGgjswq9
	PUqmMABOgXLpVM5J+1l5uPOr0iJnyavdYI07jELQg9XG2+joC4+lgm/+IIzLwTiSLRVuXNrbFlu
	G8RnCqrpBlGmkwDSo2TGUuFr8YRcH0aYV/M17KJYejlt63YJDctppuHsm+6rub4jVKDeNNDlOEH
	dRMwaxS4vVDQHfTtm2zeI95Hw3jjzgXDj/eZLVvpq30XtPhro6z6O62PtbgfgkQchXZ+WbTpjPz
	QGNLvaXcZrza2/MutTcNFZ0yZhT0mWKblAQePxEyKcPS9unf4KgqXGJxakYS9CTUclQC2MLlGWP
	M6n/KSk740eDVaJA74XOlh7z7TSWeKda97URYuVVeESQGv2BIxFNbVrdWDbN3GjZMxiRpQdW7ao
	K8fkUyEXQwDp1YM6GodQe+iLsSbMxf+LtC6J4wM7Udh0lfMWz5bM8qEmHUu9ArnTS8zguXq9LJU
	DnBd/RKRa9rXxrmTIb36PakrxmfIbC3P82zYMng1ZLVnOniS3/rPo2sXkuK5nEsBru/Mmk+RuFC
	H1lUrIlpZbtSyt1F8L3Um4A2ca4fmfbb2SQniDAOHDYymMpCqOV5Stkyy8PGC+brNGZiardl5Wr
	dfnqWfKXD
X-Received: by 2002:a05:7023:c9e2:20b0:1b2:46ca:242e with SMTP id a92af1059eb24-1c9b6883f1amr15689907c88.14.1798370566140;
        Sun, 27 Dec 2026 03:22:46 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:44 -0800 (PST)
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
Subject: [PATCH v9 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Sun, 27 Dec 2026 03:22:20 -0800
Message-Id: <20261227112225.32140-6-kanchanapsridhar2026@gmail.com>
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

Two other phases of zswap_store_pages() are broken down into
routines that work on a batch of data when a large folio is being
processed:

 zswap_init_entries()
 zswap_tree_stores()

We thereby keep the working set for each of the core store
functionalities (alloc/initialize zswap entries, pool/objcg reference
increments, objcg charging) to be focused on a batch, thereby minimizing
cache evictions and benefiting from cache locality.

The resulting code is highly simplified and maintainable, where each of
the batching sub-routines of zswap_store() can be optimized modularly.

Performance validation with LZ4 on Intel Sapphire Rapids (96 cores):
====================================================================

 ------------------------------------------------------------------
        Kernel Build, allmodconfig, -j 94, LZ4 zswap compressor
                   mTHP enabled: 32k/64k/128k/2048k
 ------------------------------------------------------------------
                                  before           after
 ------------------------------------------------------------------
 real (s)                        1007.25          989.23
 sys  (s)                       51035.26        49508.66
 user (s)                       35599.85        35467.50
 zswpout                       906676795       893035806
 zswpin                        576897700       562451978
 pgmajfault                    574281084       559643849
 zswpwb                                0               0
 high_events                     6296797         6089240
 mTHP_zswpout:
  32k                            1305489         1316773
  64k                            1012318         1016701
  128k                           1022938         1026630
  2048k                           434497          439133
 2048kB-swpout-fallback           135710          132809
 32k/64k/128k-swpout-fallback          0               0
 mTHP-zswpout-%                   31.08%          31.86%
 ------------------------------------------------------------------

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 128 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 92 insertions(+), 36 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index aa4550207441..98a2a6a52d11 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1553,52 +1553,62 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct folio *folio,
-			      unsigned long start,
-			      unsigned long end,
-			      int nid,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct folio *folio,
+				      unsigned long start,
+				      struct zswap_entry *entries[],
+				      u8 nr_pages,
+				      int nid,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
-	u8 i, nr_pages, store_fail_idx = 0, nr_incomp = 0;
-	size_t total_batch_comp_length = 0;
-	bool ret;
-
-	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
-
-	nr_pages = end - start;
-
-	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
-	if (unlikely(!ret))
-		return false;
+	swp_entry_t swp = folio_swap_entry(folio, start);
+	u8 i, pool_idx = pool->idx;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < nr_pages; ++i) {
+		struct zswap_entry *entry = entries[i];
+
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		entries[i]->pool_idx = pool->idx;
-		entries[i]->swpentry = folio_swap_entry(folio, start + i);
-		entries[i]->objcg = objcg;
-		entries[i]->referenced = true;
-		entries[i]->nid = nid;
-		INIT_LIST_HEAD(&entries[i]->lru);
+		entry->pool_idx = pool_idx;
+		entry->swpentry = swp_entry(swp_type(swp), swp_offset(swp) + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < nr_pages; ++i) {
-		if (!zswap_compress(folio, start + i, entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and locally aggregates
+ * statistics for the batch. Once all entries are stored successfully, it does
+ * objcg zswap charging, objcg/pool referencing and zswap atomic counter
+ * increments for the batch in one bulk operation. Finally, the batch entries
+ * are added to the zswap LRU list. If an error occurs during xa_store(),
+ * localized state unwinding is done to erase prior batch entries from the
+ * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
+ * cleanup in zswap_store().
+ */
+static bool zswap_tree_stores(struct folio *folio,
+			      struct zswap_entry *entries[],
+			      u8 nr_pages,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
 
 	for (i = 0; i < nr_pages; ++i) {
 		struct zswap_entry *old, *entry = entries[i];
@@ -1613,11 +1623,11 @@ static bool zswap_store_pages(struct folio *folio,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. Local cleanup in 'store_pages_failed' needs
+			 * xarray. Local cleanup in 'tree_store_failed' needs
 			 * to unwind entries from [0 to @store_fail_idx).
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1668,7 +1678,7 @@ static bool zswap_store_pages(struct folio *folio,
 
 	return true;
 
-store_pages_failed:
+tree_store_failed:
 	/*
 	 * We only cleanup the current batch here. The cleanup of other
 	 * batches in the folio is deferred to zswap_store().
@@ -1678,6 +1688,52 @@ static bool zswap_store_pages(struct folio *folio,
 			 swp_offset(entries[i]->swpentry));
 	}
 
+	return false;
+}
+
+/*
+ * Store multiple pages in @folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct folio *folio,
+			      unsigned long start,
+			      unsigned long end,
+			      int nid,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	struct zswap_entry *entries[ZSWAP_MAX_BATCH_SIZE];
+	bool ret;
+	u8 i, nr_pages;
+
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
+
+	nr_pages = end - start;
+
+	ret = zswap_entries_cache_alloc_batch(entries, nr_pages);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(folio, start, entries, nr_pages, nid, pool, objcg);
+
+	for (i = 0; i < nr_pages; ++i) {
+		if (!zswap_compress(folio, start + i, entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(folio, entries, nr_pages, pool, objcg);
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
+store_pages_failed:
 	for (i = 0; i < nr_pages; ++i) {
 		if (zs_handle_is_allocated(&entries[i]->handle))
 			zs_free(pool->zs_pool, &entries[i]->handle);
-- 
2.39.5

