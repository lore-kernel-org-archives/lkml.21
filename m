Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835383;
	b=Av88BJa4iO4aR54f0hHERWp3aixHw82Ent8u44ph7/kTN4Ol2UxcZduBYt3MA3SARqpe
	 1CIotJzGGaI0SbBZVie4YZ/8OqtijqalgsqwluPP06F1OKLk1dvhAHq9juZf9L7CoAp7t
	 oOD1XxrEno/PWizv9esqWaWqA5oPxjQw5QG7XE5oEd0WOUoeB0mQfoaLRfTld2k597JQE
	 0tVsl7S6lljhRgWFgusTC14/0tP7Fx+lbYlbPJfY9Mt1Ob9+aW/msPlfmNi1VVO9h+Vf6
	 KRLgyjA4aCJ6+bYxtwuaC5Ry6PCe4xxiIZU5CpvrNJ3XJsMY+KmutPTwwxR3tnoHU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
	b=jdc799u2SHhbpjZn2NsYhhgNAx9/GnPywjc6LGcBBVF5osc3ay2xYauGxXEJyu/GjY61
	 l9QdM2oi1SbBtL7fz6G8QN+5BSIYIsCups05UdrMfFdEl+PlqbBjFqkaWmHsNO3V3wo3x
	 AuPDu7wTlufXvafIjo83uO3G6UVBqlws7DIkxCQNdxlGKb2nqvBPaUemcyWeQsoGrYzUm
	 EdiFSMoSeDMPOBK7UCzrCmyfY4/y5ke14sztIMUZq4z4/xqBWUhfVXzS+AheD3ScUkczH
	 fyeKsxOm9z9BwmES448+RWSrVc5SSjd5OGQgywdOmMJX74w91dDreHkykoOFQooVbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzBn4l4u;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C3D606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C3D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzBn4l4u
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso6967039eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835382; x=1798440182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=xzBn4l4uq5H+7RXmHSuGyaPZJKpZGTMeZ7WaOwBvhhAKTw2kn4j5qIJf/6Lbzdr+3i
         nl4ZgHS32JYo3+d6GTNmfoQOdulFsven+Bbkun1st2lbnBGygzUhmVX1Gn4aXYGWVHiL
         6HwcTHdxZcnyBfuhVJzAx8iQXjYOH3y/Lc9lsH/SN6Y7TYADdHB+GByInrIg7jfAUCla
         zrDkB/zggU+aQveCcDsXmRVSUX9r2xTMU9j/N1Yo/tUolhn7CujmttBH2h1j5gQLYwgN
         wVwgLgghvHl5x9qaJz1O0aNQNZJnVE2NYeN2ba2RzmshaCasUisk0ieXm6QK3hEnH/0D
         jyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835382; x=1798440182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4OGLLSoFgOixMo/H+NbcdTqgdRH7AAGKXAYuOuAXIug=;
        b=MelkML2X+m9J62OyZW9F7atGX/p/QkEvHGWi/azbzJSOMQg2zcdWqBndDysk/lRRPw
         LUUFh2QbrbsS2J6uQpgqJUDcs1K8PPE+F1GhvsD63ZrR1wTYbe9zvUYCjGuM6if5jzCq
         N60B61ZmLJxmI0GB86zx8MQLVpuO7iNouTyfVnfpLjVK4sCBcwdboaa4TdAePiR/w56y
         JCqJaesAHETIzQ3Y8/6/eu7YOFS9bVyrULlLa1HX9LtytfX2+wXv6gBDHSYgIxw+nTIJ
         BIxV1optYt54O445qZsbc6jUUaiI955/vgbKdEYfuJ+cSv1lv3phBYDQdnzC8q2m5axH
         beTw==
X-Forwarded-Encrypted: i=1; AL+hErEj4ozGU9M98IWrBBVleUpWqiVDJUbvOs9dJz5fSmLC3uS4hW8Ru42Uc33VlkbO07SlOlFn75zSun7o2Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9KqicfCUS4qZyr44p0b5uKLSzoVhhdvyDXfgzmYQCQFEcqsRM
	vthmKPYMq+9IgxPtBMPJfZUgY1RfC6hZvl2SYWo2f39/IiWDQn7Kwaon
X-Gm-Gg: AZFdTZfhB8Nq3PAcZokpU7LOa1WLXKWdqsll7mVnc2aMDKDHcCNl0fFuQAL36jyqFWy
	jcrjfRTKsCnF8TBeamP080aU6X/+Yj8p1cBEJl+/VEpxPLBgnCLU3aVA0uMSy1wG/e2HmcedWL8
	O5bwgkBabz5G/e4m0GpU3GTMa4Vj/Rv648wBXpEW0hxixzKaOuGKzeIgjTNunZwthjc1Oa1WWjL
	xwFgEdz1dwiPiTCIr/pvDbl08L0qiXiCJdofbWaTdhIaDYTwBRgAmCW6Y6RwNkhrDRRb0Ltajl0
	W528CO4ZzdVP1dG3oI8aV8ghjJQZi9EfLKLhh51oO9sZbAVL4S88qyPqeIn9gYVGOVu7TY29gkB
	Qew+xw0fv4w055X4Ye+uBP4sTZCyA/ydbfEZY1CWKei1N4GIxQoHsikLFuXzH5OIU7JrPZpWZ8J
	ZkGmzS4cf20MykIVS7H32/1NfKf7J4bwxN/pWaegniWzMIEhUjebIubsZw8Oy653GE8agscjCgT
	MqktTJSSIscJJ/RiCDCTmsvaLIlWyRc/u3kge5DMYt59MM9YYuW8V9xHrDWLHnKyj1Al3hnHdZN
	TRvx2G/pYjYVnMowcwrKSczYwhXRHBCPYIw/MccXXSn1FDmRkOFl+yHQTm3y/2A=
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id 5a478bee46e88-38aac630ac2mr3708567eec.30.1797835382492;
        Sun, 20 Dec 2026 22:43:02 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm23283106eec.6.2026.12.20.22.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:43:01 -0800 (PST)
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
Subject: [PATCH v8 05/10] mm: zswap: Batched entry initialization and xarray stores
Date: Sun, 20 Dec 2026 22:42:33 -0800
Message-Id: <20261221064238.7333-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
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

 -------------------------------------------------
                         before          after
 -------------------------------------------------
 Workload metrics (Average across 10 iterations):

 Sys time (sec)      3,731.5372     3,710.4901
 CoV Sys time             0.63%	         0.69%
 Throughput (KB/s)       63,260	        63,705
 CoV Throughput           0.71%	         0.86%
 -------------------------------------------------

 CoV (Variance):
   Coefficient of variation (relative standard deviation) measures
   spread relative to the mean rather than statistical variance.

Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 mm/zswap.c | 126 +++++++++++++++++++++++++++++++++++++----------------
 1 file changed, 88 insertions(+), 38 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index e16a1dec7c1b..69faa4dfa81d 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -1561,56 +1561,60 @@ static void shrink_worker(struct work_struct *w)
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
-	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
-
-	zc->nr_pages = end - start;
-	zc->folio_start = start;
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
+ * zswap_tree_stores() stores the batch entries in xarray and locally aggregates
+ * statistics for the batch. Once all entries are stored successfully, it does
+ * objcg zswap charging, objcg/pool referencing and zswap atomic counter
+ * increments for the batch in one bulk operation. Finally, the batch entries
+ * are added to the zswap LRU list. If an error occurs during xa_store(),
+ * localized state unwinding is done to erase prior batch entries from the
+ * xarray. Remaining batch cleanup occurs in zswap_store_pages(), and folio
+ * cleanup in zswap_store().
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
@@ -1622,11 +1626,11 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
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
@@ -1677,7 +1681,7 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 
 	return true;
 
-store_pages_failed:
+tree_store_failed:
 	/*
 	 * We only cleanup the current batch here. The cleanup of other
 	 * batches in the folio is deferred to zswap_store().
@@ -1687,6 +1691,52 @@ static bool zswap_store_pages(struct zswap_store_context *zc,
 			 swp_offset(zc->entries[i]->swpentry));
 	}
 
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
+	VM_WARN_ON_ONCE(start >= end || (end - start) > ZSWAP_MAX_BATCH_SIZE);
+
+	zc->nr_pages = end - start;
+	zc->folio_start = start;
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
+	if (unlikely(!ret))
+		goto store_pages_failed;
+
+	return true;
+
+store_pages_failed:
 	for (i = 0; i < zc->nr_pages; ++i) {
 		if (zs_handle_is_allocated(&zc->entries[i]->handle))
 			zs_free(pool->zs_pool, &zc->entries[i]->handle);
-- 
2.39.5

