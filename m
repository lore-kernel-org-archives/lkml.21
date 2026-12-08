Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711848;
	b=Axj6oKkxP8pmkaN6UwRD58OOFXoCWR5P/rNI7sn6EMewhZhToegTyMX7vqK6f24IVRlZ
	 cVr/Lk5ZnkDxSGFuXsnDvPKtJeP06oeu5zNbbbUWfDxDFvPPElBsxnuSW4QaIMKDfnp3L
	 qTlelC0hP6kC814rNgpudStqWG+PiZbCEfQsOUQLbPGUURdI+quS1608EEGmAtyIHELaa
	 1AYXISq9VwYgcAnJAisCD2/b4u0szpRhDh5arUnSHjCtF6gMagO2h+tmhCqO3qKiFwCwm
	 pTCWiE3QUtlFbNjbFQGn0Sg1Ew8hby8NnS64V4Q2dn/bmRc2y0GfV5+GjueB91UXguw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
	b=pVtxAstKR351CGlYRsxYYJplbbr8k2ABTSjMomEddRQmeMDmHlTMzOr+YlhjlpENwvUm
	 AmMmADJl/q6cqA7IAvb5BPC/eXeMJeDtmN7WMmhxMIYC1sPw5H5MH/1UaqrpR2at3EooE
	 M76uIk9t9RO5+5+YCrDVWY8A7W7FNY6YVRKaC8Gn9X3w86iQn4fJOJGDumxnCxNNXO5fD
	 1KwWldbxblm4FR3DeHZwhuSZABli/4DysyLgPqG+uAtFxd5i7k7Z5cmj5hsfDJnhk1Mem
	 YmTXdWQqggegix2mxXWf+60ZoteXGG4IhYN8N4kaJA/VeO8SKTxKsQ31tzpXTi0XKbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rghFnycp;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CA7606A699
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CA7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rghFnycp
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38190551625so5619245eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711847; x=1797316647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
        b=rghFnycp3xJsJkLleBtQeIQZZqxBYafiDzsfrlIZpasRK7U9WnmUMcQH1u3BFn28rE
         H4TTPssPC+5hiHOvou3TqDqTg7K/WeTPcYGw1ACn57a/sJrj5u4Owoxac3Wyzyexfsdd
         S8YRi1wk6HR7PIJuF2JbvyWuyWBvdnG3/3PnZpp2W++h69SgEr9ioLdP7UAWgu5k0Jf4
         xYiZgPziv2H0oRTwBRlnjUpJI0sP/nZm8uySdl9foQcRnligrNC4L/pwEVMkB5uprcnK
         LmnZSllLDtbnf7gwMVn3SUbS1WXJ+hicWcs2iuMAKONZ5koicGtfIA26xM5JRiTIAIWj
         POPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711847; x=1797316647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SEvSI68Ny3iA/dxJXgBhvc7+5A/N5q/RD403PDXdpDg=;
        b=j3oSsYDwooG/gzVCGtPrDF8NcozyD5OztadFK5X9EQXBU16ghk8e7JWxfPDDKUewna
         CnbsZ3W2C6ndcsR+ZUD+hiYlZ8WvaPCccYNB5MGWdfIsAf+vC/ugDq/Uxvbf65G7BBJW
         QxeQw/wdXD7kfmOyDT8HrK9todI6p5SDqOhgqwIqyaeN4cLmapi1jugLJt0cx8P0synD
         mfR8gu6C+j1LM2EWpr1TfrdHehMoGAT0XhMQDQ0+9AH5z0lVk9f8jkGD3l9wPIADMwT0
         TwJP2eq/bDvaOtMLO5ggNig+KhL301D4PSndDHwo8HAzTDtOQrHEmqLerFQdY442k3yM
         r53g==
X-Forwarded-Encrypted: i=1; AL+hErFJih4T0+VBgo7+GQjelfEtoVDy5fvY+pxL4YgClwHaxgLblIKNuIBpose1S4ej/VjH0Q85THePv00sOg0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEorwh+OfyurFrJQE2BA1BRR4A6RtaVQe5lbt9seNXKcVo+Vb+G
	nJP1AoTBTuD8JuF++aQUpWJvCDB5803gM67pLC5x1tmO1FwBZJXfgWJl
X-Gm-Gg: AZFdTZc3GztXh/lT3QWkfxCHMIgZGPARDmriOJXDXwsnlTIOUfypxZPI5T8T/OjHtQ2
	cQQ2Bk/mTQzMby/OCMATHo17F5/f29lRzeAs3+6NVBLjlRnRBIgC5Qqdey3uV7RoaP981N32/ag
	00MGL+HHwqCGe/8OSLVvxejsqpg01qCjBYBvAfsei3Ap3kqCCURw6gHRLGb07s3kyD3h352pH5K
	zjrafQ7pv+GQzFrZpPHpNhwwfN927x/9ONrn4oSH+cLd64YjEpUjrcqpBrS3xeGoMclFOkb3oeP
	sFi6Y4HSsahJRMuhsNhR1Rn+PNURztVPjShuJRh4ovzsJP2EhDOhD2OchRSFbEhWdJM4UQ13rWX
	24vnViWtj3pPQ8uFsrM9roC6DS2U9hKBND0VkZjilCZ3T3p8VxkkmNvLhhnCza09+/t2PcyyyM2
	AFOkg/xHJV9siVjibqrhd/g6O4R4xwxCo5UtXxFiUchCS9FgR5Gtkr0rxMoXl1EehS67NmK4d6B
	Hnb9n+vM1l/vyLoCjv0gxW4B7e0B+1r+uVkZbKrlzHKPgXc5boaXRziVjL/hUInfYNN8uxr5Bzd
	UsEsYYktFBeoruXXdL5GoYd5IEy6fWzGRqIG+8LQWQLsJADqalBqBlvC5KzBF8I=
X-Received: by 2002:a05:7301:4712:b0:386:b351:d5eb with SMTP id 5a478bee46e88-387521608d7mr13370288eec.7.1796711846549;
        Mon, 07 Dec 2026 22:37:26 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:26 -0800 (PST)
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
Subject: [PATCH v6 5/8] mm: zswap: Store the folio's node id in the zswap_entry
Date: Mon,  7 Dec 2026 22:37:11 -0800
Message-Id: <20261208063714.20814-6-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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

When storing a folio in zswap, save the folio's node id in the zswap
entry instead of relying on the zswap_entry being allocated on the same
node. This enables optimizations such as batch allocation of zswap
entries for large folios using kmem_cache_alloc_bulk() that does not
support specifying a node id.

Accordingly, replace the SLUB allocation in zswap_entry_cache_alloc() to
be node-agnostic.

The size of the zswap_entry remains unchanged as 'referenced' is lumped
in with the 'length' (as it doesn't need a full unsigned int anyway).
A build time assertion checks for the zswap_entry's 'length' bitfield
being <= 23 bytes to ensure the correctness of struct zswap_entry's
bitfield packing.

Suggested-by: Nhat Pham <nphamcs@gmail.com>
Suggested-by: Yosry Ahmed <yosry.ahmed@linux.dev>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
Acked-by: Nhat Pham <nphamcs@gmail.com>
---
 mm/zswap.c | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/mm/zswap.c b/mm/zswap.c
index 1def7fdcd800..d8f65a1da60b 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -181,6 +181,7 @@ struct zswap_pool {
  */
 #define ZSWAP_FIRST_POOL_ID 1
 #define ZSWAP_MAX_POOL_ID U8_MAX
+#define ZSWAP_COMPRESSED_LENGTH_BITS (PAGE_SHIFT + 1)
 static DEFINE_XARRAY_FLAGS(zswap_pools, XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 static struct zswap_pool __rcu *zswap_current_pool;
 
@@ -207,20 +208,24 @@ static struct shrinker *zswap_shrinker;
  *              logic if referenced is unset. See comments in the shrinker
  *              section for context.
  * pool_idx - id of the zswap_pool that the entry's data is in.
+ * nid - NUMA node id of the original page of this zswap entry.
  * handle - zsmalloc allocation handle that stores the compressed page data
  * objcg - the obj_cgroup that the compressed memory is charged to
  * lru - handle to the pool's lru used to evict pages.
  */
 struct zswap_entry {
 	swp_entry_t swpentry;
-	unsigned int length;
-	bool referenced;
+	unsigned int length:ZSWAP_COMPRESSED_LENGTH_BITS;
+	bool referenced:1;
 	u8 pool_idx;
+	int nid;
 	struct zs_handle handle;
 	struct obj_cgroup *objcg;
 	struct list_head lru;
 };
 
+static_assert(ZSWAP_COMPRESSED_LENGTH_BITS <= 23);
+
 /*
  * No RCU section is needed around the returned pointer: a stored entry pins
  * its pool via percpu_ref (taken in zswap_store_page()), so the id cannot be
@@ -680,14 +685,8 @@ static int zswap_enabled_param_set(const char *val,
 * lru functions
 **********************************/
 
-static inline int entry_to_nid(struct zswap_entry *entry)
-{
-	return page_to_nid(virt_to_page(entry));
-}
-
 static void zswap_lru_add(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	/*
@@ -704,19 +703,18 @@ static void zswap_lru_add(struct zswap_entry *entry)
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_add(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_add(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
 static void zswap_lru_del(struct zswap_entry *entry)
 {
-	int nid = entry_to_nid(entry);
 	struct mem_cgroup *memcg;
 
 	rcu_read_lock();
 	memcg = obj_cgroup_memcg(entry->objcg);
 	/* will always succeed */
-	list_lru_del(&zswap_list_lru, &entry->lru, nid, memcg);
+	list_lru_del(&zswap_list_lru, &entry->lru, entry->nid, memcg);
 	rcu_read_unlock();
 }
 
@@ -764,10 +762,11 @@ void zswap_memcg_offline_cleanup(struct mem_cgroup *memcg)
 **********************************/
 static struct kmem_cache *zswap_entry_cache;
 
-static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp, int nid)
+static struct zswap_entry *zswap_entry_cache_alloc(gfp_t gfp)
 {
 	struct zswap_entry *entry;
-	entry = kmem_cache_alloc_node(zswap_entry_cache, gfp, nid);
+
+	entry = kmem_cache_alloc(zswap_entry_cache, gfp);
 	if (!entry)
 		return NULL;
 	zs_handle_init(&entry->handle);
@@ -1537,9 +1536,10 @@ static bool zswap_store_page(struct folio *folio, long index,
 {
 	swp_entry_t page_swpentry = folio_swap_entry(folio, index);
 	struct zswap_entry *entry, *old;
+	int nid = folio_nid(folio);
 
 	/* allocate entry */
-	entry = zswap_entry_cache_alloc(GFP_KERNEL, folio_nid(folio));
+	entry = zswap_entry_cache_alloc(GFP_KERNEL);
 	if (!entry) {
 		zswap_reject_kmemcache_fail++;
 		return false;
@@ -1554,6 +1554,7 @@ static bool zswap_store_page(struct folio *folio, long index,
 	 * to an unrelated live pool.
 	 */
 	entry->pool_idx = pool->idx;
+	entry->nid = nid;
 
 	old = xa_store(swap_zswap_tree(page_swpentry),
 		       swp_offset(page_swpentry),
-- 
2.39.5

