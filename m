Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007202;
	b=Tr9vJJdCno64csSRaaGdNryqGDBfgCtb094a63JSjWFpP4LhfV628me9e5+No3ADLNJw
	 83azQk+fmZke4sfTE0GIHivKNEBM5I1w4M/rHainoETLEYuIn/9cXgKcAKS1Xv3WD/fve
	 MQ1DodoVEMx0qHgkPuzAUaJnQPWGI2FGUTfH87rcx2O0apGsApwV+48+D9m0jsRzWkVRe
	 AvoKSXEGiKBb8//cDcse3coaEEs/ERnr8ftnwsefdmc+03YyipKt1JK9Lv0zdABMUTVEA
	 GFx5xPMFrAPywH6nQbESGsB1oFnYdxfk8EDZYZd3DHC02Xqb3SIsi4zxqNhI3G0UA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ztyTQ/Vdmu5ATYOiSA7Z3wgxcBet9RtVZuGu5WPToZg=;
	b=hjPPPwp7g5YoX15X/KhDVfTyt7lGXTVpqkYumNPXxe7kw7I9N3UELWGRKG+cjZe+g2Nn
	 IVVV77CQBj2L83qULMwLsmEULWNS7rBTM11obUHU8JBe045ze4VeaFDvaFFNHGe22RCQf
	 uffSM9NzDZxJFGLv80O/QPP57z4e6brK1XkAXAL3n5jzI1x9RnyEKYJiJ22QJIB8Eryau
	 VDN64heOowgD6ohjsl8iBsGdC3ZOcWcltjogvge7PTGb7EZvUFh8pFiID7tqR7lF9/98n
	 L2EvdzE6KiLMSx7pJoUblBgOp8Xfv1DvmDqru+WVoU4vU7ehzw29mEcrHm0SNeuUNkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzRNuoBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FB0606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzRNuoBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680901F01563;
	Fri, 11 Dec 2026 16:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007201;
	bh=ztyTQ/Vdmu5ATYOiSA7Z3wgxcBet9RtVZuGu5WPToZg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bzRNuoBR08vN7A1ax7ehv5WOMR/q5At5k7F5QBfoBtjlXTCwX6hVDWKrLLv1vBtuR
	 zMnH/LnU0bhXiZG3vozvPnYeN9JNwZAv4C2paca/7/jyXvroVBpYcGbllvlCdxvaLj
	 v+iix/8TxsAIWbchOa2IZg6qRekI+3hk3+YwFWtVXW239k+520Dd+ca1sTzw7GnGJX
	 9BPHTdyG7ViXSiSH+alWz1o6Xrf0nv+jPHPyC/jqqmGpZP01No7SW6oDbUOnDD2FBg
	 spNXQaZaoLwNcLrzC6sihADIGfPMONFi5Qyvv62ILUUcA6cIsyErBxqkcsqRIgH5zA
	 19csNarbT2ERQ==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
Date: Fri, 11 Dec 2026 16:39:45 +0000
Message-ID: <20261211163954.2782889-2-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

Add __zswap_entry_free() to free an array of entries belonging to the
same zswap_pool, batching pool percpu_ref puts via percpu_ref_put_many()
and atomic updates to zswap_stored_pages and
zswap_stored_incompressible_pages.

Accept an array of struct zs_handle pointers, not struct zswap_entry
pointers, as it will be reused later for zsmalloc batched freeing.
Preserve the existing !pool handling of unlinking entries from the LRU
and leaking them.

Express zswap_entry_free() in terms of __zswap_entry_free(). Since
zswap_entry_free() is currently the only caller and passes a single
entry, no batching takes place yet.

No functional change intended.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zswap.c | 65 +++++++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 50 insertions(+), 15 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8e..18d159be92c5e 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -231,6 +231,12 @@ static struct zswap_pool *zswap_entry_pool(struct zswap_entry *entry)
 	return xa_load(&zswap_pools, entry->pool_idx);
 }
 
+static inline struct zswap_entry *
+zswap_entry_from_handle(struct zs_handle *handle)
+{
+	return container_of(handle, struct zswap_entry, handle);
+}
+
 static struct xarray *zswap_trees[MAX_SWAPFILES];
 static unsigned int nr_zswap_trees[MAX_SWAPFILES];
 
@@ -469,9 +475,14 @@ static void zswap_pool_get(struct zswap_pool *pool)
 	percpu_ref_get(&pool->ref);
 }
 
+static void zswap_pool_put_many(struct zswap_pool *pool, unsigned long nr)
+{
+	percpu_ref_put_many(&pool->ref, nr);
+}
+
 static void zswap_pool_put(struct zswap_pool *pool)
 {
-	percpu_ref_put(&pool->ref);
+	zswap_pool_put_many(pool, 1);
 }
 
 static struct zswap_pool *__zswap_pool_current(void)
@@ -780,27 +791,51 @@ static void zswap_entry_cache_free(struct zswap_entry *entry)
 }
 
 /*
- * Carries out the common pattern of freeing an entry's zsmalloc allocation,
- * freeing the entry itself, and decrementing the number of stored pages.
+ * Carries out the common pattern of freeing entries' zsmalloc allocations,
+ * freeing the entries themselves, and decrementing the number of stored pages.
+ * All entries in @handles must belong to @pool.
  */
-static void zswap_entry_free(struct zswap_entry *entry)
+static void __zswap_entry_free(struct zswap_pool *pool,
+			       struct zs_handle **handles, unsigned int nr)
 {
-	struct zswap_pool *pool = zswap_entry_pool(entry);
+	struct zswap_entry *entry;
+	unsigned long nr_incomp = 0;
+	unsigned int i;
 
-	zswap_lru_del(entry);
+	for (i = 0; i < nr; i++)
+		zswap_lru_del(zswap_entry_from_handle(handles[i]));
+
+	/*
+	 * Entries are unlinked from LRU, but leaked: zsmalloc may still
+	 * reference entry->handle.
+	 */
 	if (WARN_ON_ONCE(!pool))
 		return;
 
-	zs_free(pool->zs_pool, &entry->handle);
-	zswap_pool_put(pool);
-	if (entry->objcg) {
-		obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
-		obj_cgroup_put(entry->objcg);
+	for (i = 0; i < nr; i++) {
+		entry = zswap_entry_from_handle(handles[i]);
+
+		zs_free(pool->zs_pool, handles[i]);
+		if (entry->objcg) {
+			obj_cgroup_uncharge_zswap(entry->objcg, entry->length);
+			obj_cgroup_put(entry->objcg);
+		}
+		if (entry->length == PAGE_SIZE)
+			nr_incomp++;
+		zswap_entry_cache_free(entry);
 	}
-	if (entry->length == PAGE_SIZE)
-		atomic_long_dec(&zswap_stored_incompressible_pages);
-	zswap_entry_cache_free(entry);
-	atomic_long_dec(&zswap_stored_pages);
+
+	zswap_pool_put_many(pool, nr);
+	if (nr_incomp)
+		atomic_long_sub(nr_incomp, &zswap_stored_incompressible_pages);
+	atomic_long_sub(nr, &zswap_stored_pages);
+}
+
+static void zswap_entry_free(struct zswap_entry *entry)
+{
+	struct zs_handle *handle = &entry->handle;
+
+	__zswap_entry_free(zswap_entry_pool(entry), &handle, 1);
 }
 
 /*********************************
-- 
2.56.1.987.g2ec0ab4260-goog

