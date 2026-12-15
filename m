Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324151;
	b=C9YibHjyBJPV5sbmSl3OMIU7BT6/atcKdsH/2Fk9o2pLO30v44phAqMbxgCQWOfQAeg4
	 U9Kkt33TzHmiE/wb8uX7i8Gi8gehLMa5u8LgV+V2Pf1T9nTbnERDCSZCOuZx2VEhsbqmo
	 o/zPxlURQUuPdkfGD2pSOGVQ+NnelOjloLHp2FzkkSa19kHWNLpnC2aWPe65Q9izwkQNa
	 uVgcHLktfBjblJgAyzvcvZl6pS9OWsPkL3Rb0Qfk7HcqI6R8bnfsljiyRwqsB5w/vXX7O
	 Or8i6icPvqVgsU0kTsUIymeIftjVGmEkVxpBzhScf6V3Tc+VIrf1Yb/nfCO+AZ4u2Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
	b=0zMA+LTly3Orag945gDhx/fH1EAEUVqvNYcMuFziXNMdjFfTLrfI3R4swYiB4SrcP3Hf
	 dAc8yxVne+4yi3gA7sTStV/vwLGtHo6qxbhrR/4U8MLyCD8XH3IE0NSIrpJydcnQsNHtr
	 m4TC/Qd6CrUpouiQADa3IvbWXLPLx3NRuPxv+JgLtRrq7PwlMVg6gF69WkCgKS828KtT7
	 r1IT1Px6g2KHeGGuQtvmGJU7ZqKqV+p1HpNPZEsNGuJJ/p58eO/L6TTbDdeCO+os5guNQ
	 p0G6mnqmHe7gosq5PHVjYfIT7xJT5bhlh3ZQXOO4TXzEuy6Zz7G9Xhbcl2KGP9pIzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeu6vfMd;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9004C606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9004C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeu6vfMd
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso724664c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324150; x=1797928950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
        b=yeu6vfMd7aCCQ2Mbq+YkrsKCRbRTqiX9OeljdX/bz0o3f2+SF7qoICsGO4K+UDbidd
         cTOdPRQ6lwSdlcgYdtjqDWK4npJ0OIIvGvZycLY4J7d9jCMPub9wKXxVia3Njjq3fUix
         /3Q4UcwntGgJMtg6XG6nr61XOjcTTJnN+lBFO+3dBqGmqZtOKbMeJ5lNI5GMvuGlWKFs
         IYRgvCBR8/wujXh9muOM/UGOFPogEDaqJm/eKp3vkl9xO0RrEi/14RevCRaIecc4k7bB
         EPyDsGlb58zNZnmvF1tEb0B5DLo9rdyFSN8DY28NqbfW37d3VknqrS5MSfvOndLjXfLe
         y5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324150; x=1797928950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlj9stSRPCtskpo2jD1h2d+UebNbMoCRuWKZeK406Go=;
        b=2mKh2U8lM+iMGeYhyBtVd5Y3yES6vf0CRHz6HxdUJ9PzVPDzMj8NZL89qqTpfLJt4a
         W5bAs3RHgPyCdjullChzL4XwqFRqWR3oOZHybKJeVKXh0ZkNLK/B/XRcJsK0cgXAb2bf
         NBY6WGDf8BBxeSnYGeiYhBUegG/0kpZlYyOw7eoQ/ZCMnpet5XUOrrMIN7jtXoTceZSw
         BzP83arerU44cIKmIO7Kgz0bW9Y8ikjuD8R3j5hjjYg1GcqASDHQvW8t3Azl9xmDH3g/
         PVOVC6xhNHAgjzvrdNJOHOXN2WKsk9RNLctNFECEmQHu/xukM3IneVMCeFXC6iLnpU/L
         QC/Q==
X-Forwarded-Encrypted: i=1; AL+hErEwmozHQ+eX8Pc0uze+sAOxSXOu9I/W6g7sDGPaFyGjWgdSzJAcC0b8TAvQAK/plvw6jZUa7uQV82wAVh8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H10NcZtZ9Gw5xdw2eX8xZ51tYX6rXeeRE9jbvVcwskmbch5Ry
	RyD4lYGyjVlvaXyWnmGqTKh5OSCHBcDbkRVADFmEOUF7IsjfhzC/CPNJ
X-Gm-Gg: AZFdTZfetZvocMecjjLGGlrxoye5FpDbtMtqN0yblfkqJK3m0ApbufSJEqeGBpSCC+O
	U7J9YaNMduv0jACfCEzvAwAwO0iX3Y7r9QpMVmXed4uRMOAB/OV16JHGYtKaMsjO5hxtRR8zWTv
	kU2MTdea2gPeN8qxq/a0lsfKUGZC2tB5GnQEcTyYEXlffjdIeDudM/JfjqCU6TTvZn0/3LWDeBt
	jt+ghydmRNWAuCJbvik9UXGACzwWeLco3x5wVMCHiocd8IwCS6FlsP3Ax3Hq0Ha3oEaIeMxugyP
	o5OJ9JCYZ89an9QVzRIDkhAwww/ccGCXLufO9ZNAPzV/Uv0l7Ah0SO0soBiLF+d2MX533lim0SP
	LZe4kzQpCpW91nOp9X4cVSfVY1XFC2WqFlcy/SCkwm3TSzxipzC6BkU4X18NgB5+EmJAqr8kVlE
	ymaDuk+rE5mCqmHHdDTFnIMaMHxpqQMoufGHu/WnAsbJKwpG2vzQJNHlf3An17UpR9oCKDojObO
	AWEq25OOYtHtcRVHHiJKTQDsZ1pMSaD0pRNY1OD+p4q6hSJHmYrtvhrZODCVeRDR7Cm8loSy8Mi
	JgM+o4EuS5blv4Wraw7XkIdrLPDUMGfG6Pyizpl04HLXcRAVMDxZc7lMcTZGv2s=
X-Received: by 2002:a05:701b:4651:10b0:1b6:2f33:5380 with SMTP id a92af1059eb24-1b783bef22cmr1268842c88.11.1797324149556;
        Tue, 15 Dec 2026 00:42:29 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:29 -0800 (PST)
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
Subject: [PATCH v7 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Tue, 15 Dec 2026 00:42:11 -0800
Message-Id: <20261215084216.426-6-kanchanapsridhar2026@gmail.com>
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

Two other phases of zswap_store_pages() are broken down into
routines that work on a batch of data when a large folio is being
processed:

 zswap_init_entries()
 zswap_tree_stores()

We thereby keep the working set for each of the core store
functionalities (alloc/initialize zswap entries, pool/objcg reference
increments, objcg charging) to be focused on a batch, thereby minimizing
cache evictions and benefiting from cache locality.

The struct zswap_store_context is used to pass constraints and data
among these batching components. The resulting code is highly simplified
and maintainable, where each of the batching sub-routines of
zswap_store() can be optimized modularly.

Performance validation with ZSTD on Intel Sapphire Rapids:
==========================================================
usemem30 with Silesia dataset at 100% over-commit:
  usemem -w --read-silesia -O -b 5 -s 10 -n 30 6g
  Cgroup memory.high: 90G
  zswap max_pool_percent: 50%
  zswap compressor: ZSTD
  mTHP enabled: 2048kB

                         before          after
 ------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,731.5372     3,710.4901
 CoV Sys time             0.63%	         0.69%
 Throughput (KB/s)       63,260	        63,705
 CoV Throughput           0.71%	         0.86%
 ------------------------------------------------

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 143 ++++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 99 insertions(+), 44 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 434bf0a63448..e74e7d72c8b6 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1550,56 +1550,58 @@ static void shrink_worker(struct work_struct *w)
 * main API
 **********************************/
 
+/* Functions called by zswap_store(), that operate on batches of pages. */
+
 /*
- * Store multiple pages in @zc->folio, starting from the page at index @start up
- * to the page at index @end-1.
+ * zswap_init_entries() co-locates most of the zswap entry fields' setup under
+ * the assumption that all phases of store processing will succeed.
  */
-static bool zswap_store_pages(struct zswap_store_context *zc,
-			      unsigned long start,
-			      unsigned long end,
-			      struct zswap_pool *pool,
-			      struct obj_cgroup *objcg)
+static inline void zswap_init_entries(struct zswap_store_context *zc,
+				      struct zswap_pool *pool,
+				      struct obj_cgroup *objcg)
 {
-	u8 i, store_fail_idx = 0, nr_incomp = 0;
-	size_t total_batch_comp_length = 0;
-	bool ret;
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
-
-	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
-
-	ret = zswap_entries_cache_alloc_batch(zc);
-	if (unlikely(!ret))
-		return false;
+	struct zswap_entry *entry;
+	u8 i;
 
 	/*
 	 * Co-locate entry initialization as much as possible here to
 	 * minimize potential cache misses.
 	 */
 	for (i = 0; i < zc->nr_pages; ++i) {
+		entry = zc->entries[i];
 		/*
-		 * Set pool_idx before the xa_store() below publishes the entry, or a
-		 * concurrent reader could resolve a stale pool_idx left by slab reuse
-		 * to an unrelated live pool.
+		 * Set pool_idx before the xa_store() in zswap_tree_stores()
+		 * publishes the entry, or a concurrent reader could resolve a
+		 * stale pool_idx left by slab reuse to an unrelated live pool.
 		 */
-		zc->entries[i]->pool_idx = pool->idx;
-		zc->entries[i]->swpentry = folio_swap_entry(zc->folio,
-							zc->folio_start + i);
-		zc->entries[i]->objcg = objcg;
-		zc->entries[i]->referenced = true;
-		zc->entries[i]->nid = zc->nid;
-		INIT_LIST_HEAD(&zc->entries[i]->lru);
+		entry->pool_idx = pool->idx;
+		entry->swpentry = folio_swap_entry(zc->folio,
+						   zc->folio_start + i);
+		entry->objcg = objcg;
+		entry->referenced = true;
+		entry->nid = zc->nid;
+		INIT_LIST_HEAD(&entry->lru);
 	}
+}
 
-	for (i = 0; i < zc->nr_pages; ++i) {
-		if (!zswap_compress(zc->folio, zc->folio_start + i,
-				    zc->entries[i], pool))
-			goto store_pages_failed;
-	}
+/*
+ * zswap_tree_stores() stores the batch entries in xarray and adds them to the
+ * zswap LRU list. If an error occurs during xa_store(), localized state
+ * unwinding is done to erase prior batch entries from the xarray and delete
+ * them from the zswap LRU list. Remaining batch cleanup occurs in
+ * zswap_store_pages(). As batch entries are processed, we maintain aggregate
+ * statistics to do the accounting in one bulk operation.
+ */
+static bool zswap_tree_stores(struct zswap_store_context *zc,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	u8 i, store_fail_idx = 0, nr_incomp = 0;
+	size_t total_batch_comp_length = 0;
+	struct zswap_entry *old, *entry;
 
 	for (i = 0; i < zc->nr_pages; ++i) {
-		struct zswap_entry *old, *entry = zc->entries[i];
+		entry = zc->entries[i];
 
 		old = xa_store(swap_zswap_tree(entry->swpentry),
 			       swp_offset(entry->swpentry),
@@ -1611,13 +1613,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			zswap_reject_alloc_fail++;
 			/*
 			 * Entries up to this point have been stored in the
-			 * xarray. zswap_store() will erase them from the xarray
-			 * and call zswap_entry_free(). Local cleanup in
-			 * 'store_pages_failed' only needs to happen for
-			 * entries from [@i to @nr_pages).
+			 * xarray. Local cleanup in 'tree_store_failed' needs to
+			 * erase entries up until now.
 			 */
 			store_fail_idx = i;
-			goto store_pages_failed;
+			goto tree_store_failed;
 		}
 
 		/*
@@ -1667,15 +1667,70 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	return true;
 
+tree_store_failed:
+	/*
+	 * We only cleanup the current batch here. The cleanup of other
+	 * batches in the folio is deferred to zswap_store().
+	 */
+	for (i = 0; i < store_fail_idx; ++i) {
+		xa_erase(swap_zswap_tree(zc->entries[i]->swpentry),
+			 swp_offset(zc->entries[i]->swpentry));
+		zswap_lru_del(zc->entries[i]);
+	}
+
+	return false;
+}
+
+/*
+ * Store multiple pages in @zc->folio, starting from the page at index @start up
+ * to the page at index @end-1, i.e. @zc->nr_pages. Each phase of
+ * zswap_store_pages() does batch processing of @zc->nr_pages in the folio.
+ * State unwinding is kept to a minimum as a result of the batch processing: a
+ * batch proceeds to the next phase of store processing only if it passes this
+ * stage. The batch cleanup is consolidated under the @store_pages_failed
+ * label. Errors in storing a batch result in folio level cleanup occurring in
+ * zswap_store().
+ */
+static bool zswap_store_pages(struct zswap_store_context *zc,
+			      unsigned long start,
+			      unsigned long end,
+			      struct zswap_pool *pool,
+			      struct obj_cgroup *objcg)
+{
+	bool ret;
+	u8 i;
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
+
+	VM_WARN_ON_ONCE(zc->nr_pages <= 0 || zc->nr_pages > ZSWAP_MAX_BATCH_SIZE);
+
+	ret = zswap_entries_cache_alloc_batch(zc);
+	if (unlikely(!ret))
+		return false;
+
+	zswap_init_entries(zc, pool, objcg);
+
+	for (i = 0; i < zc->nr_pages; ++i) {
+		if (!zswap_compress(zc->folio, zc->folio_start + i,
+				    zc->entries[i], pool))
+			goto store_pages_failed;
+	}
+
+	ret = zswap_tree_stores(zc, pool, objcg);
+
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
 store_pages_failed:
-	for (i = store_fail_idx; i < zc->nr_pages; ++i) {
+	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
 	}
 
-	zswap_entries_cache_free_batch(&zc->entries[store_fail_idx],
-				       zc->nr_pages - store_fail_idx);
-
+	zswap_entries_cache_free_batch(zc->entries, zc->nr_pages);
 	return false;
 }
 
-- 
2.39.5

