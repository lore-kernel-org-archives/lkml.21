Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909500;
	b=qZrWWNxdEVAXB5a4OOp5gkqVmqLWc0tuQgEOyPV5eWZZ0Xo/1yYRZo4MTRRPG6qkWYMH
	 qYADtjv1XiIHDKukJVtRqj0PV+Q/G7smgA2C371EzgbMIRuBfIGlEMECLzU99AAPFaF7K
	 owYt+MFvyMKABIb+i1iquien0PNsSJOiR7Wvo8Q8f1FTNnedd8nM4pQP6//pyDqSXUmv8
	 YCePb98Mo0gylXn+pOjl7af8eIkWvq2d2mOKMkN4tU1w/kep4fpYZ7Ttak29NwarYfTsu
	 /9DtGVJ25cUD8i0DD2rSLkcR3Dsx6b/1T6USgzTQAf+rKJwjMC+g8Qvl5RA+/RmO7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909500;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mSx6h3dyppt+ZWmVXmqPkyWmsnlNfXK92+B/w9z489g=;
	b=WIASgTdAcp7Sl8/e2bG2+0LhKNdN1YQd59e62Wov9MfDx9tMMvRQ5aaq3bokGqnsdCbW
	 iF4Ge9mcLagUdWXO8sbyzgF79RvrAnmyqsga2zSneVfvndA59nCL4oAYWwW50vomsogTh
	 Nhuv6MAdBMe+ZGIOS4MeZL5UuVeJ/H1ZNnIlLROnQltUbNkjmLFvEnB4C+aRezJyeAQ84
	 59h+xT7iYGcuTkkeqSzJbJ8JmP9U1o4EUFgBP1B3gcU0ugEMjV0st9tFpum2bDcKF+KUD
	 qru1N8Z+w5DdmuZpiDKLKEPfBTPUlfrIYeZHDEPzQoZtdhlLJnA74x5uADViSN4TqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="DJzK/yvy";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D351606A6AA
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D351606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DJzK/yvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=mSx6h3dyppt+ZWmVXmqPkyWmsnlNfXK92+B/w9z489g=; b=DJzK/yvyxd0BbTbsiBjsVmTjlM
	86ZBLnsWTAUh+hcQUVSqaAsZu3Tbt/gSnJ6Ju2+xr2t9dRJjzVuy65UqMlURJT5O2nPUcTSGpTSxt
	EXPOU+4sm2QY1BK1n4TU5dk97ros265poP6FkorQFVPae1WXdCHmmq8X4RK7QJ4YTaLgkDJyhAYTU
	/ZVB6lyd1Dz/yIipRUvGAM104AQHoHki9M8gqri1VJMl3a/GGO1agf5/e1GgiNvdlLJ4j7hE9mV5A
	ODWSof40zj/2TwLvRPm3ZWsNyHuiFawYhQnivAiR59qASGt3gx/dyAgWos6oELIxQJhMBIiPJz9wY
	AU8b5Gsw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOJ-00000009YnH-1kup;
	Tue, 22 Dec 2026 03:18:19 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 40/45] maple_tree: copy child leaves directly in mas_dup_alloc()
Date: Mon, 21 Dec 2026 22:16:32 -0500
Message-ID: <20261222031645.121343-41-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

Avoid descending into and ascending out of every leaf node during tree
duplication.  When mas_dup_alloc() allocates child leaves, copy their
contents and update their parent pointers in place inside the loop.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 56 +++++++++++++++++++++++++++---------------------
 1 file changed, 32 insertions(+), 24 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 3a998024758d7..d89784927b232 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -52,7 +52,6 @@
  *
  */
 
-
 #include <linux/maple_tree.h>
 #include <linux/xarray.h>
 #include <linux/types.h>
@@ -1119,7 +1118,6 @@ static inline void mas_free(struct ma_state *mas, struct maple_enode *used)
 	ma_free_rcu(mte_to_node(used));
 }
 
-
 #ifdef CONFIG_LOCKDEP
 static struct lockdep_map *mas_lockdep_map(struct ma_state *mas)
 {
@@ -2145,7 +2143,6 @@ static inline void mas_wmb_replace(struct ma_state *mas, struct maple_copy *cp)
 	mtree_range_walk(mas);
 }
 
-
 /*
  * cp_leaf_init() - Initialize a maple_copy node for the leaf level of a
  * spanning store
@@ -2254,7 +2251,6 @@ static inline void push_data_sib(struct maple_copy *cp, struct ma_state *mas,
 	if (mte_is_root(mas->node))
 		goto no_push;
 
-
 	*sib = *parent;
 	if (sib->offset) {
 		sib->offset--;
@@ -4325,7 +4321,6 @@ static void *mas_next_slot(struct ma_state *mas, unsigned long max, bool empty)
 	if (entry)
 		return entry;
 
-
 	if (!empty) {
 		if (mas->last >= max) {
 			mas->status = ma_overflow;
@@ -4754,7 +4749,6 @@ int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 
 	last = mas->node;
 
-
 	/* The start of the window can only be within these values. */
 	mas->index = min;
 	mas->last = max;
@@ -6305,24 +6299,30 @@ static inline void mas_copy_node(struct ma_state *mas, struct ma_state *new_mas,
 }
 
 /*
- * mas_dup_alloc() - Allocate child nodes for a maple node.
+ * mas_dup_alloc() - Allocate child nodes for a maple node, copying leaves.
  * @mas: The maple state of source tree.
  * @new_mas: The maple state of new tree.
  * @gfp: The GFP_FLAGS to use for allocations.
  *
  * This function allocates child nodes for @new_mas->node during the duplication
- * process. If memory allocation fails, @mas is set to -ENOMEM.
+ * process, and copies them directly when they are leaves.  If memory allocation
+ * fails, @mas is set to -ENOMEM.
+ *
+ * Return: true if the children were leaves (already copied), false otherwise.
  */
-static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
+static inline bool mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 		gfp_t gfp)
 {
 	struct maple_node *node = mte_to_node(mas->node);
 	struct maple_node *new_node = mte_to_node(new_mas->node);
+	unsigned long pval = (unsigned long)ma_parent_ptr(new_node);
+	struct maple_enode *enode;
 	enum maple_type type;
 	unsigned char count, i;
 	void __rcu **slots;
 	void __rcu **new_slots;
 	unsigned long val;
+	bool leaves;
 
 	/* Allocate memory for child nodes. */
 	type = mte_node_type(mas->node);
@@ -6330,12 +6330,15 @@ static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 	count = mas->node_request = mas_data_end(mas) + 1;
 	mas_alloc_nodes(mas, gfp);
 	if (unlikely(mas_is_err(mas)))
-		return;
+		return false;
 
 	slots = ma_slots(node, type);
+	leaves = mte_is_leaf(mt_slot_locked(mas->tree, slots, 0));
 	for (i = 0; i < count; i++) {
-		val = (unsigned long)mt_slot_locked(mas->tree, slots, i);
-		val &= MAPLE_NODE_MASK;
+		struct maple_node *child = mas_pop_node(mas);
+
+		enode = mt_slot_locked(mas->tree, slots, i);
+		val = (unsigned long)enode & MAPLE_NODE_MASK;
 		/*
 		 * Warning, see rcu_assign_pointer() documentation.  Since this
 		 * is a duplication of a tree, there are no readers walking the
@@ -6343,9 +6346,18 @@ static inline void mas_dup_alloc(struct ma_state *mas, struct ma_state *new_mas,
 		 * mas_dup_build().
 		 */
 		RCU_INIT_POINTER(new_slots[i],
-				 ma_mnode_ptr((unsigned long)mas_pop_node(mas) |
-					      val));
+				 ma_mnode_ptr((unsigned long)child | val));
+		if (leaves) {
+			struct maple_node *src = mte_to_node(enode);
+			unsigned long pbits;
+
+			memcpy(child, src, sizeof(struct maple_node));
+			pbits = (unsigned long)src->parent & MAPLE_NODE_MASK;
+			child->parent = ma_parent_ptr(pbits | pval);
+		}
 	}
+
+	return leaves;
 }
 
 /*
@@ -6392,28 +6404,23 @@ static inline void mas_dup_build(struct ma_state *mas, struct ma_state *new_mas,
 	new_mas->min = 0;
 	new_mas->max = ULONG_MAX;
 	root = mte_mk_root(root);
+	mas_copy_node(mas, new_mas, NULL);
+	if (mte_is_leaf(mas->node))
+		goto done;
+
 	while (1) {
-		mas_copy_node(mas, new_mas, parent);
-		if (!mte_is_leaf(mas->node)) {
-			/* Only allocate child nodes for non-leaf nodes. */
-			mas_dup_alloc(mas, new_mas, gfp);
+		if (!mas_dup_alloc(mas, new_mas, gfp)) {
 			if (unlikely(mas_is_err(mas)))
 				goto empty_mas;
 		} else {
-			/*
-			 * This is the last leaf node and duplication is
-			 * completed.
-			 */
 			if (mas->max == ULONG_MAX)
 				goto done;
 
-			/* This is not the last leaf node and needs to go up. */
 			do {
 				mas_ascend(mas);
 				mas_ascend(new_mas);
 			} while (mas->offset == mas_data_end(mas));
 
-			/* Move to the next subtree. */
 			mas->offset++;
 			new_mas->offset++;
 		}
@@ -6423,6 +6430,7 @@ static inline void mas_dup_build(struct ma_state *mas, struct ma_state *new_mas,
 		mas_descend(new_mas);
 		mas->offset = 0;
 		new_mas->offset = 0;
+		mas_copy_node(mas, new_mas, parent);
 	}
 done:
 	/* Specially handle the parent of the root node. */
-- 
2.47.3

