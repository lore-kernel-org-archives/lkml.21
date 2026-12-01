Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147995;
	b=AYf5TEgWhMiO5y+itukQHY79dHxU97GlES3eJHxcx+Ui6h3A+NGiEfplSEnrksb/HZtw
	 h+vtvORKhIySt61RBk9AwI4ocfJBEUMqhyzKIKeiemO0mZ6iPCV51ykI1JAro7kyYuCt6
	 GFqaH75/W4rbSbucGnzCZA3eOEk87tpKxBLVPUo+hwQFQg9Y6Ej+tY3dNxMN7Z3Qbxu13
	 kwBkFSrSj42xqAH/zl6EDoUaoNxx0dzm8iwBfpOxOM0c6/G/tzrZkApjhH12dM71I4Mmp
	 6p1H+pCJA2ZCIrjLYteGflTwpK5eu2lm5qGDWok710kmr0NA9dHloaxfKhKN1SQzWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147995;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-GND-Sasl:X-GND-Score:X-GND-Cause:X-GND-State;
	bh=miuvilEWhQFqGG0K6ab05qAtKmlxS5SgxPERcr2K7mE=;
	b=sdf0EDqWXPn1RN+FQc1w/3l08at24EPn+3mp6wcFPfc3pKQfS3z/vlMSQqfRwFJBqvQJ
	 83xbxBxr3UQO6sJknb4fjQGvEwotzGvrZdsilMnu6Yfm/FgNgJa9yOH/RZrmUi7D6gKoc
	 sO356zHI3kWZabONFj/cSwKA37Tzm7ozDh1f6zWecx93WvjmJZ4WerBsfd0nk92QRZ9SR
	 HfRG0s35dlJfAt0DwAEzov18ZwAKYwGYrZ71qROT4QyaVw0gk7ApxUlAnFdN1zD6dhnES
	 Hghhqo3Vrbu/xAHwEb8V+LbVTqP9cHZy+eSax2XM+KJPklNHSOvYI1crqZqan05bR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghiti.fr;
	spf=pass smtp.mailfrom=ghiti.fr;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEB8606A339
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEB8606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ghiti.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghiti.fr
Received: by mail.gandi.net (Postfix) with ESMTPSA id 1DC7521FE3;
	Tue,  1 Dec 2026 17:59:39 +0000 (UTC)
From: Alexandre Ghiti <alex@ghiti.fr>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Joonsoo Kim <iamjoonsoo.kim@lge.com>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Alexandre Ghiti <alex@ghiti.fr>
Subject: [PATCH v5 2/3] mm: workingset: add workingset_refault_lru_managed()
Date: Tue,  1 Dec 2026 18:57:22 +0100
Message-ID: <20261201175729.790028-3-alex@ghiti.fr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
References: <20261201175729.790028-1-alex@ghiti.fr>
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
X-GND-Cause: dmFkZTFq0QCTm0XbCP7Wm0RhE0WG5lRQl+XR2Yvs0G4m7bz7RXufRfpx5pNvculpEWfNi+mo/mZP3I+e096lH2hoHFugjGL7H1zK4cXDct6+r1cf4uMIdSXy57elL+T5XVLvdmyARGKaUjW3KY3XApfbNUgR3M4hZXSLxXWYC8iRMqX4/vlBbqART8pj0Cm5ymJ8ta0lsmObr5gWc800j9MNYMwNWxs8UFrGiQ9UzP6H/UoUC69lWM0rCJvo75OB7sWaVfnkDzmskWTPhxAMzZGNq6nyfaavfC487OR1pRF0XH0+/2CVqIyjeOzYxIA+S/5I59gL35/TSB15ZlNDfYomkaZopFUEgBRmy5KdtH6yfYMdx1/eoCPPxOwFoR/cCQ934ZXWofBd4iJI/jupSyVZgXcgAD0howJqv7lljVjAFq3auVVrd598YmdVFH3kRAO8zj9y9kY4B0wHuFR0cNGuuPo3r4NDNw6o17ejE25bn+Cn2r6nki/G/i0Iv82Cl9pcxTYPOdYTr9e+M3iFNNOygcOkrvOlAwZGVyoMr+Rv6oR2t3jnbVrfVZg7vy7xrEmiyaXbRXLDpkmzT5xOXZegPXgEi3ZYDVVJj3/4ZvhCxhQID+T88Hs7h5kKfqwECbb5mScilPZ4LF7v0lg37Z6c7M6EHpESJYQXA5YwBDMlYq2I3A
X-GND-State: clean

workingset_refault() evaluates the refault of a folio that is not on the
LRU yet. On the classic LRU, it activates it by setting PG_active, which
the folio_add_lru() that follows honours. With MGLRU, lru_gen_refault()
only marks a workingset folio, and relies on folio_add_lru() being called
in the fault to activate it.

Neither works for a folio that is already on the LRU, such as a zswap
writeback buffer that its writeback completion put back on the LRU before
a swap-in found it: setting PG_active would leave the flag disagreeing
with the list the folio is on, and no folio_add_lru() follows.

Add workingset_refault_lru_managed() for such a folio. It activates the
folio with folio_activate() instead, which moves it to the active list,
or to the youngest generation with MGLRU, under the same conditions as
workingset_refault() and folio_add_lru(). folio_activate() cannot move a
folio still in a per-CPU LRU batch, where a buffer put back by its
writeback completion nearly always is when the swap-in finds it, so the
completion now drains its batch after putting a buffer back.

Fixes: aae466b0052e ("mm/swap: implement workingset detection for anonymous LRU")
Co-developed-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
---
 mm/internal.h   |  1 +
 mm/swap_state.c |  7 ++++++
 mm/workingset.c | 64 ++++++++++++++++++++++++++++++++++++++++---------
 3 files changed, 61 insertions(+), 11 deletions(-)

diff --git a/mm/internal.h b/mm/internal.h
index 334f6ae0bdb5..9858f0118a16 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -35,6 +35,7 @@ void workingset_age_nonresident(struct lruvec *lruvec, unsigned long nr_pages);
 void *workingset_eviction(struct folio *folio,
 			  struct mem_cgroup *target_memcg);
 void workingset_refault(struct folio *folio, void *shadow);
+void workingset_refault_lru_managed(struct folio *folio, void *shadow);
 void workingset_activation(struct folio *folio);
 
 /* mm/folio.c */
diff --git a/mm/swap_state.c b/mm/swap_state.c
index 32d24df42700..897e3b503487 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -604,6 +604,13 @@ void swap_writeback_dropbehind_folio(struct folio *folio)
 		/* Raced: the folio is now owned by the swapin; put it back. */
 		folio_clear_dropbehind(folio);
 		folio_add_lru(folio);
+		/*
+		 * The extra reference is usually a swapin waiting for the folio
+		 * lock, which then activates the folio if its refault is
+		 * recent. It can only move a folio on the LRU, not one still
+		 * in this CPU's batch: drain it.
+		 */
+		lru_add_drain();
 	}
 
 	mem_cgroup_put(memcg);
diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91cdca5..2d3dcefe9805 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -536,16 +536,8 @@ bool workingset_test_recent(void *shadow, bool file, bool *workingset,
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
+				 bool lru_managed)
 {
 	bool file = folio_is_file_lru(folio);
 	struct mem_cgroup *memcg;
@@ -557,6 +549,14 @@ void workingset_refault(struct folio *folio, void *shadow)
 
 	if (lru_gen_enabled()) {
 		lru_gen_refault(folio, shadow);
+		/*
+		 * folio_add_lru() activates a workingset folio added in the
+		 * fault: one already added has to be moved instead.
+		 */
+		if (lru_managed && lru_gen_in_fault() &&
+		    !(current->flags & PF_MEMALLOC) &&
+		    folio_test_workingset(folio))
+			folio_activate(folio);
 		return;
 	}
 
@@ -577,7 +577,14 @@ void workingset_refault(struct folio *folio, void *shadow)
 	if (!workingset_test_recent(shadow, file, &workingset, true))
 		goto out;
 
-	folio_set_active(folio);
+	/*
+	 * Setting PG_active on a folio already on the LRU would leave the flag
+	 * disagreeing with the list it is on: move it instead.
+	 */
+	if (lru_managed)
+		folio_activate(folio);
+	else
+		folio_set_active(folio);
 	workingset_age_nonresident(lruvec, nr);
 	mod_lruvec_state(lruvec, WORKINGSET_ACTIVATE_BASE + file, nr);
 
@@ -590,6 +597,41 @@ void workingset_refault(struct folio *folio, void *shadow)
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
+ * Context: @folio must be locked and not on the LRU yet, the caller adds
+ * it with folio_add_lru() afterwards.
+ */
+void workingset_refault(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, false);
+}
+
+/**
+ * workingset_refault_lru_managed - Evaluate the refault of a previously
+ * evicted folio that is already on the LRU.
+ * @folio: The folio the eviction is refaulted into.
+ * @shadow: Shadow entry of the evicted folio.
+ *
+ * Like workingset_refault(), but for a folio the caller has already added
+ * to the LRU, which has to be activated by moving it, to the active list or
+ * to the youngest MGLRU generation, rather than by setting PG_active.
+ *
+ * Context: @folio must be locked and on the LRU: folio_activate() cannot
+ * move a folio still in a per-CPU LRU batch.
+ */
+void workingset_refault_lru_managed(struct folio *folio, void *shadow)
+{
+	__workingset_refault(folio, shadow, true);
+}
+
 /**
  * workingset_activation - note a page activation
  * @folio: Folio that is being activated.
-- 
2.53.1-Meta

