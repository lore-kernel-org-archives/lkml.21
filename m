Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998766;
	b=lZMI+LyY09Ap32tEWop7xjHQFcGAsXVW8R19BMpwWUHuv9q6AR+DBdlne/OWH9UPiNEn
	 GD7Rup4tp1ftJrilWJjkVAHicOfspROTYlFlgLHXUQ5obuqsMYq1UDh8MyKrk/D3P3/Xb
	 0kMkhMlsxSFQgKY5XbRblUgZlLzrgvSZPuazUr2ZsWJ88krZu0+QoHMJ+Bw8lWBGPKkcY
	 XGZTotf8POHqO+7PL++q22b2HZpJicABN9TjYjITSOnIFfHGmrz9Q5wBokifY7v7uSfSK
	 pxYQ1vMmQiN6C6kqX8CsEmGz6AyqSYLYnx4I+KzWN4meVh6A4k7kJ9V/o5FD7SYK2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998766;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=irDVWmeaj6FV9xHh5hkHadPDDqlBV0+bQplTsPkTbms=;
	b=Wi6qNd6tAWI5V/N1PGkTSWxwesediU0WajkFCjpenOF11jq1nrOoL1HN2VsEdR2IzbnE
	 KZwU6cbzpyzhgUJq5xHlVsZdPM9yZj+bHt+ZAxW16pYV++Xk4lZVioBCtPnrrwZruHQZY
	 VzgGZuBpuIburUtAk4RAP07MtXcIcac0AwCLgNQQB51Xfk3+BqKusB7gfEpg5kNf2F3ju
	 TBYyHwhN/HEL5yiWiyu5Fa36a1/8b7O48MiXjJzBDgYikc5vny/PMgIzRSoEJgn+dRmmV
	 jXYeaZVu2F3Z1GtWktFXIrtzg0tUsP8aNVY3T76804GrFe6h9PJy1sXO0VaSpNUezBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.201
Received: from relay8-d.mail.gandi.net (relay8-d.mail.gandi.net [217.70.183.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5621606A335
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5621606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id B94743ECF4;
	Fri, 11 Dec 2026 14:19:10 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kunwu Chan <kunwu.chan@gmail.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: Kairui Song <ryncsn@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
Date: Fri, 11 Dec 2026 15:15:48 +0100
Message-ID: <20261211141555.1093608-4-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211141555.1093608-1-alex@ghiti.fr>
References: <20261211141555.1093608-1-alex@ghiti.fr>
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
X-GND-Sasl: alex@ghiti.fr
X-GND-Score: -100
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehENBA8vAyMQum3u4b8lyb/IkAFuI8liWh26llwZWgk348VTECu3n0rppyQyUoVvvp9JbAh6XPgBXDi/GLKiF3RxN82by8hxEB/M7BEndwZodMkTqXnp0yzmd134pG+3zlhfkltAU6Q/vPNHzeBIHv0O2OPNbvMpPv6Acj9iCyjrBDfotfvall7kPcW7xbzKeXhmUAEuLjbwTbNREbgDsa519sOuspM8JVTJmO6fvtHipY3mASBn3snkouKM3z6zhaQr4bwwk8pVSoNX0uqQPMFfKWnssaGuEHuLeXS4J9cOwIftsCReeU7+2oaGGvi7pRSVmO+R7cEsmnopw47+dEFQ
X-GND-State: clean

A zswap writeback buffer displaces the swap slot's workingset shadow, and
a new shadow is minted when the buffer is freed, at writeback completion,
or by reclaim if the completion could not free it. The slot then looks
recently evicted while it holds cold data, which is why it was written
back.

Keep the displaced shadow in the buffer's folio->index field, which
nothing uses while the folio sits in the swap cache unmapped: it has no
->mapping, and its swap entry lives in ->swap. When the folio leaves the
swap cache, give that shadow back to the slot instead of minting a new
one.

But folio->index of an unmapped swap cache folio is not always free: a
folio shmem swapped out keeps its file offset there. So use a tag on
bit 63 of folio->index, which a shmem file offset cannot reach on
64-bit. To make room for the tag without reserving a bit of the shadow,
i.e. without requiring that its bit 63 is never set, store the shadow
shifted right by one: as an xarray value, its bit 0 is always set, so
dropping it loses nothing.

On 32-bit, a file offset can use every bit of folio->index, so the
shadow is not kept there. UFFDIO_MOVE can still discard the kept shadow,
and shmem zone replacement still does not transfer the refault state.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Suggested-by: Kairui Song <ryncsn@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/memory.c     |  2 ++
 mm/shmem.c      |  2 ++
 mm/swap.h       | 28 ++++++++++++++++++
 mm/swap_state.c | 76 ++++++++++++++++++++++++++++++++++++++++++++++---
 mm/swapfile.c   |  2 ++
 mm/vmscan.c     |  3 +-
 6 files changed, 108 insertions(+), 5 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 94b0b1921f54..a449856cf31e 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5154,6 +5154,8 @@ vm_fault_t do_swap_page(struct vm_fault *vmf)
 		goto out_page;
 	}
 
+	swap_cache_folio_swapin(folio);
+
 	/*
 	 * KSM sometimes has to copy on read faults, for example, if
 	 * folio->index of non-ksm folios would be nonlinear inside the
diff --git a/mm/shmem.c b/mm/shmem.c
index 2875c90db9aa..1ff345212698 100644
--- a/mm/shmem.c
+++ b/mm/shmem.c
@@ -2656,6 +2656,8 @@ static int shmem_swapin_folio(struct inode *inode, pgoff_t index,
 	 */
 	arch_swap_restore(folio_swap(swap, folio), folio);
 
+	swap_cache_folio_swapin(folio);
+
 	if (shmem_should_replace_folio(folio, gfp)) {
 		error = shmem_replace_folio(&folio, gfp, info, index, vma);
 		if (error)
diff --git a/mm/swap.h b/mm/swap.h
index 778c0b2c10bf..5f85e44ccffc 100644
--- a/mm/swap.h
+++ b/mm/swap.h
@@ -319,6 +319,7 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t target_entry, gfp_t gfp_mask,
 struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
 						 struct mempolicy *mpol,
 						 pgoff_t ilx);
+void swap_cache_folio_swapin(struct folio *folio);
 /* Below helpers require the caller to lock and pass in the swap cluster. */
 void __swap_cache_add_folio(struct swap_cluster_info *ci,
 			    struct folio *folio, swp_entry_t entry);
@@ -358,6 +359,24 @@ static inline bool swap_entry_synchronous(struct swap_info_struct *si,
 	       zswap_is_present(entry, 1);
 }
 
+/*
+ * Tags the shadow kept in folio->index by a swap cache folio not allocated by
+ * a swap-in, such as the zswap writeback buffer.
+ */
+#define SWAP_SHADOW_TAG	BIT(BITS_PER_LONG - 1)
+
+/* Only if a shmem file offset left in folio->index cannot reach the tag. */
+static inline bool swap_cache_keeps_shadow(void)
+{
+	return (MAX_LFS_FILESIZE >> PAGE_SHIFT) < SWAP_SHADOW_TAG;
+}
+
+static inline bool swap_cache_folio_has_shadow(const struct folio *folio)
+{
+	return swap_cache_keeps_shadow() && folio_test_swapcache(folio) &&
+	       !folio->mapping && (folio->index & SWAP_SHADOW_TAG);
+}
+
 #else /* CONFIG_SWAP */
 
 static inline struct swap_cluster_info *swap_cluster_get_and_lock(
@@ -480,6 +499,15 @@ static inline void swap_cache_del_folio(struct folio *folio)
 {
 }
 
+static inline bool swap_cache_folio_has_shadow(const struct folio *folio)
+{
+	return false;
+}
+
+static inline void swap_cache_folio_swapin(struct folio *folio)
+{
+}
+
 static inline void __swap_cache_del_folio(struct swap_cluster_info *ci,
 		struct folio *folio, swp_entry_t entry, void *shadow,
 		bool swapout)
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 5ccd93946132..a95f6c61ff7a 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -269,6 +269,15 @@ void __swap_cache_add_folio(struct swap_cluster_info *ci,
 	lruvec_stat_mod_folio(folio, NR_SWAPCACHE, nr_pages);
 }
 
+static void *swap_cache_folio_take_shadow(struct folio *folio)
+{
+	unsigned long val = folio->index & ~SWAP_SHADOW_TAG;
+
+	folio->index = 0;
+
+	return (void *)((val << 1) | 1);
+}
+
 static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
 				      struct folio *folio,
 				      swp_entry_t entry, void *shadow)
@@ -284,6 +293,10 @@ static void __swap_cache_do_del_folio(struct swap_cluster_info *ci,
 	VM_WARN_ON_ONCE_FOLIO(!folio_test_swapcache(folio), folio);
 	VM_WARN_ON_ONCE_FOLIO(folio_test_writeback(folio), folio);
 
+	/* A writeback folio gives the slot back the shadow it displaced. */
+	if (swap_cache_folio_has_shadow(folio))
+		shadow = swap_cache_folio_take_shadow(folio);
+
 	si = __swap_entry_to_info(entry);
 	ci_start = swp_cluster_offset(entry);
 	ci_end = ci_start + nr_pages;
@@ -469,6 +482,9 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 	if (unlikely(!folio))
 		return ERR_PTR(-ENOMEM);
 
+	/* See swap_cache_folio_has_shadow(): the allocator leaves it as is. */
+	folio->index = 0;
+
 	/* Double check the range is still not in conflict */
 	spin_lock(&ci->lock);
 	err = __swap_cache_add_check(ci, targ_entry, nr_pages, &shadow, &memcg_id);
@@ -581,7 +597,9 @@ struct folio *__swap_cache_alloc_folio(swp_entry_t targ_entry, gfp_t gfp,
  *
  * Like __swap_cache_alloc_folio() for an order-0 folio, but for a folio that
  * is not a swap-in, such as the buffer zswap writeback writes the slot's data
- * out from: its refault is not evaluated.
+ * out from: its refault is not evaluated, and the folio keeps the shadow it
+ * displaced in folio->index, which goes back to the slot when the folio leaves
+ * the swap cache, or to the refault of a swap-in that finds it.
  *
  * Context: Caller must protect the swap device with reference count or locks.
  * Return: Returns the folio if allocation succeeded and folio is in the swap
@@ -591,8 +609,15 @@ struct folio *__swap_cache_alloc_folio_norefault(swp_entry_t entry, gfp_t gfp,
 						 struct mempolicy *mpol,
 						 pgoff_t ilx)
 {
-	return __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
-				  NULL, mpol, ilx, NULL);
+	struct folio *folio;
+	void *shadow;
+
+	folio = __swap_cache_alloc(__swap_entry_to_cluster(entry), entry, gfp, 0,
+				   NULL, mpol, ilx, &shadow);
+	if (!IS_ERR(folio))
+		folio->index = SWAP_SHADOW_TAG | ((unsigned long)shadow >> 1);
+
+	return folio;
 }
 
 /**
@@ -608,6 +633,10 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 
 	folio_lock(folio);
 
+	/* A swapin took the folio over and added it to the LRU itself. */
+	if (!folio_test_dropbehind(folio))
+		goto out;
+
 	/* The folio was allocated off the LRU and nothing re-adds it here. */
 	VM_WARN_ON_ONCE_FOLIO(folio_test_lru(folio), folio);
 
@@ -629,14 +658,53 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 		/* Raced: the folio is now owned by the swapin; put it back. */
 		folio_clear_dropbehind(folio);
 		folio_add_lru(folio);
+		/*
+		 * A swap-in waiting on the folio lock can only isolate the
+		 * folio, to evaluate its refault, once it is out of this
+		 * CPU's LRU batch.
+		 */
+		if (swap_cache_folio_has_shadow(folio))
+			lru_add_drain();
 	}
 
 	mem_cgroup_put(memcg);
-
+out:
 	folio_unlock(folio);
 	folio_put(folio);
 }
 
+/**
+ * swap_cache_folio_swapin - handle a swap cache folio found by a swap-in
+ * @folio: the swap cache folio the swap-in found
+ *
+ * A folio that was not allocated by a swap-in, such as the one zswap
+ * writeback writes a slot out from, can keep the shadow it displaced from the
+ * slot in folio->index, see swap_cache_folio_has_shadow(). A swap-in that finds
+ * such a folio takes the shadow and evaluates the refault from it, as it would
+ * have for a folio it allocated. A folio still kept off the LRU as dropbehind
+ * is then added to the LRU, after the refault is evaluated, as any swap-in
+ * does. The refault of a folio already on the LRU goes through
+ * workingset_refault_lru_managed() instead.
+ *
+ * Context: @folio must be locked.
+ */
+void swap_cache_folio_swapin(struct folio *folio)
+{
+	void *shadow = NULL;
+
+	if (swap_cache_folio_has_shadow(folio))
+		shadow = swap_cache_folio_take_shadow(folio);
+
+	if (folio_test_dropbehind(folio)) {
+		folio_clear_dropbehind(folio);
+		if (shadow)
+			workingset_refault(folio, shadow);
+		folio_add_lru(folio);
+	} else if (shadow) {
+		workingset_refault_lru_managed(folio, shadow);
+	}
+}
+
 /*
  * If we are the only user, then try to free up the swap cache.
  *
diff --git a/mm/swapfile.c b/mm/swapfile.c
index d59fa8220862..b778b375d955 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2574,6 +2574,8 @@ static int unuse_pte(struct vm_area_struct *vma, pmd_t *pmd,
 		return 0;
 	}
 
+	swap_cache_folio_swapin(folio);
+
 	swapcache = folio;
 	folio = ksm_might_need_to_copy(folio,
 				       folio_file_page(folio, swp_offset(entry)), vma, addr);
diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..2ded41f9c92f 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -692,7 +692,8 @@ static int __remove_mapping(struct address_space *mapping, struct folio *folio,
 	if (folio_test_swapcache(folio)) {
 		swp_entry_t swap = folio->swap;
 
-		if (reclaimed && !mapping_exiting(mapping))
+		if (reclaimed && !mapping_exiting(mapping) &&
+		    !swap_cache_folio_has_shadow(folio))
 			shadow = workingset_eviction(folio, target_memcg);
 		__swap_cache_del_folio(ci, folio, swap, shadow, true);
 		swap_cluster_unlock_irq(ci);
-- 
2.53.1-Meta

