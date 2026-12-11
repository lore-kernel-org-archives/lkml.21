Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998692;
	b=wF+3zv33JueNBlx5YqM8E9Dm6PtDDZDTeP87Y+bTa36QT4lun2O+k3ABwX+Bici3ctEt
	 MXgIascjhJXPGeNOsbfWQrFK5NPmQjA3M6aV9/nlNzLLCVAJPnZhJ5/OjbTwvEEVr4ceb
	 SXmWsjpuHpcok00wtB9+42AlaXTWCrQlWtp5Bj3kytN8f9MVmGzQISicjmJ2pkWDSnse3
	 llaKYiJvRwWd9uJL1HZNkpqZyU5IQL7IPCl+LRKG4zfElmMMMQCcW8NXixLCegl3zxGNf
	 +On5v5INBtmB2QrDM1HdCl6mGW1hnywoOINuD74BVkNwEeN3XXf88gK/w75LHEUL68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998692;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=fdEtimMa+wnS05uyzh4/ahNerzUBftSGy5IpPBgw1c0=;
	b=TVxtwTFIY+eIVqIKpDOgr7TJ2qqZIF9twHWjNHx1qYWjrn7nU1TtAVRxdS3geaalaQA0
	 Wqj47f2w3SB4+0AD3NYnmIasFy9JfrE74v8l9z0zlNfNV/FrBy4BVKJdws1B48vyTFcy9
	 rLu3SMZYk7lmN0gwt22o9oS2mAXmSupPXwcLWWewLjhoxylJHp5SqsYbp9hUobsEat0Ae
	 hIq3rrDtNS+4sGGXJihEwHLZDTNpKHm2XtUVNlJ/l+KVT0oAmB9cvKsr/xQuzRd36JgLr
	 gbYY8hpAtiYCV0KHuqmVn/5fE+1l0awC44K9z3xHbsbRrQtBDrv85pgyeBjK8uybraQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.193
Received: from relay1-d.mail.gandi.net (relay1-d.mail.gandi.net [217.70.183.193])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D90A606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D90A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 9CD5F3EE29;
	Fri, 11 Dec 2026 14:18:06 +0000 (UTC)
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
Subject: [RFC PATCH 2/3] mm: workingset: handle refaults after LRU insertion
Date: Fri, 11 Dec 2026 15:15:47 +0100
Message-ID: <20261211141555.1093608-3-alex@ghiti.fr>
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
X-GND-Cause: dmFkZTGuAau1pzDza6tvDGAEs1BweTkyoXemeWyZD4kCaWydsEKvO3ey4CCgSyiEuEhUytC5NsiUZR7nXelCeBjiWA5Nak4AdjidAMzivYuo/h3bMl4i4bpzsvWHAQZJUiQdcHZqHizA/wEHxc3pjHKM3FbBaA2+L/B6pi9xEiFI3lFc8i/zJj3IjOA6XHo42ZiSxTTbiKl3QwvqiclgWwRcmQs9FqBhm3aEQpgvhvgEkzDw8rcs1rOHqIQFUsBUOr+lax3BOTPlfNsLGZQAUX1R2pOhF3QxiOYjB7XRlraWxnPU0iWwjB42rNM1aU3uZEY31LPqz7S6TWw51jbVIct6/vehFHF7Ql9pKbrNjh8wdwdkABXW1dvo9b0ntbiRM6so8XkPV9ol9vA3HPfFRlbDUayYTcpt3ZCU4kasAO9k83oozYH7J6PxLtoybERHkDnGgRnXWdosCarDNWiNO6+cD21osRo2lKWd6IGaEPDi6CWu5F1v52HtT9wH/FkC0d/6kaksfOEQskbHLbE6kpNpZ+/S19PvFHaSlsD6gi3XwdM02Lq7kZ51V3zHncdGzg4cnHsGNw4ycfzV3LeQChLZwAO8ST52mV/iBSqQp/gwNQmy/mgX53poTvw9lahI+cxsJuyOMIaZLa5wGrVl7Qfpog5pF3c+uMWPHTJHVPi57wS3DQ
X-GND-State: clean

A swap-in can find a zswap writeback folio that completion has already
returned to the LRU. Do not set PG_active while it is linked, or try to
restore MGLRU references on a folio that still belongs to a generation.

Isolate the folio first, evaluate its refault and put it back with the
restored state. If it is still queued for insertion or another caller
already isolated it, record the refault and its MGLRU history without
claiming activation or restoration.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/internal.h   |  1 +
 mm/workingset.c | 69 +++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 8942e57744a9..be620bdc7eb6 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -35,6 +35,7 @@ void workingset_age_nonresident(struct lruvec *lruvec, unsigned long nr_pages);
 void *workingset_eviction(struct folio *folio,
 			  struct mem_cgroup *target_memcg);
 void workingset_refault(struct folio *folio, void *shadow);
+void workingset_refault_lru_managed(struct folio *folio, void *shadow);
 void workingset_activation(struct folio *folio);
 
 /* mm/folio.c */
diff --git a/mm/workingset.c b/mm/workingset.c
index 79cfaefad772..34a976d51ead 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -236,6 +236,11 @@ static void unpack_shadow(void *shadow, int *memcgidp, pg_data_t **pgdat,
 	*workingsetp = workingset;
 }
 
+enum refault_mode {
+	REFAULT_RESTORE,
+	REFAULT_COUNT_ONLY,
+};
+
 #ifdef CONFIG_LRU_GEN
 
 static void *lru_gen_eviction(struct folio *folio)
@@ -294,7 +299,8 @@ static bool lru_gen_test_recent(void *shadow, struct lruvec **lruvec,
 	return abs_diff(max_seq, *token >> LRU_REFS_BITS) < MAX_NR_GENS;
 }
 
-static void lru_gen_refault(struct folio *folio, void *shadow)
+static void lru_gen_refault(struct folio *folio, void *shadow,
+			    enum refault_mode mode)
 {
 	bool recent;
 	int hist, tier, refs;
@@ -324,6 +330,9 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 
 	atomic_long_add(delta, &lrugen->refaulted[hist][type][tier]);
 
+	if (mode == REFAULT_COUNT_ONLY)
+		goto unlock;
+
 	/*
 	 * Activate a fault-driven refault folio, which would have been
 	 * promoted had it stayed in memory.
@@ -356,7 +365,8 @@ static bool lru_gen_test_recent(void *shadow, struct lruvec **lruvec,
 	return false;
 }
 
-static void lru_gen_refault(struct folio *folio, void *shadow)
+static void lru_gen_refault(struct folio *folio, void *shadow,
+			    enum refault_mode mode)
 {
 }
 
@@ -545,16 +555,8 @@ bool workingset_test_recent(void *shadow, bool file, bool *workingset,
 	return refault_distance <= workingset_size;
 }
 
-/**
- * workingset_refault - Evaluate the refault of a previously evicted folio.
- * @folio: The freshly allocated replacement folio.
- * @shadow: Shadow entry of the evicted folio.
- *
- * Calculates and evaluates the refault distance of the previously
- * evicted folio in the context of the node and the memcg whose memory
- * pressure caused the eviction.
- */
-void workingset_refault(struct folio *folio, void *shadow)
+static void __workingset_refault(struct folio *folio, void *shadow,
+				enum refault_mode mode)
 {
 	bool file = folio_is_file_lru(folio);
 	struct mem_cgroup *memcg;
@@ -565,7 +567,7 @@ void workingset_refault(struct folio *folio, void *shadow)
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 
 	if (lru_gen_enabled()) {
-		lru_gen_refault(folio, shadow);
+		lru_gen_refault(folio, shadow, mode);
 		return;
 	}
 
@@ -583,7 +585,8 @@ void workingset_refault(struct folio *folio, void *shadow)
 	lruvec = mem_cgroup_lruvec(memcg, folio_pgdat(folio));
 	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + file, nr);
 
-	if (!workingset_test_recent(shadow, file, &workingset, true))
+	if (mode == REFAULT_COUNT_ONLY ||
+	    !workingset_test_recent(shadow, file, &workingset, true))
 		goto out;
 
 	folio_set_active(folio);
@@ -599,6 +602,44 @@ void workingset_refault(struct folio *folio, void *shadow)
 	mem_cgroup_put(memcg);
 }
 
+/**
+ * workingset_refault - Evaluate the refault of a previously evicted folio.
+ * @folio: The freshly allocated replacement folio.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Calculates and evaluates the refault distance of the previously
+ * evicted folio in the context of the node and the memcg whose memory
+ * pressure caused the eviction.
+ *
+ * Context: @folio must be locked and not yet queued for LRU insertion.
+ */
+void workingset_refault(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, REFAULT_RESTORE);
+}
+
+/**
+ * workingset_refault_lru_managed - Evaluate a refault after LRU insertion.
+ * @folio: The folio the evicted folio is refaulted into.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Isolate @folio before changing its activation and reference state, then
+ * put it back so the LRU can use the restored state. If @folio is still
+ * queued for insertion or another caller owns its isolation, account for
+ * the refault without changing its state.
+ *
+ * Context: @folio must be locked and referenced; IRQs must be enabled.
+ */
+void workingset_refault_lru_managed(struct folio *folio, void *shadow)
+{
+	if (folio_isolate_lru(folio)) {
+		workingset_refault(folio, shadow);
+		folio_putback_lru(folio);
+	} else {
+		__workingset_refault(folio, shadow, REFAULT_COUNT_ONLY);
+	}
+}
+
 /**
  * workingset_activation - note a page activation
  * @folio: Folio that is being activated.
-- 
2.53.1-Meta

