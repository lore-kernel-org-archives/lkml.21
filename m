Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909509;
	b=zkYXaq9iwGXVgYyQ/1TCOs7yk6hXdOC7QLRRSOlHAgEGpGpCQnogbVrf14+Kjmm8E1Mm
	 GdMeXexYfbWeZTI13zA2pXbi4MbEHL1xF/S9xv6XI5sb6zBeHvJcEgqAfxgnWetTZlxCp
	 50OvPaxOuj0O3d3Rn8QQwy1Z3g79SHFwxOoVFNEabOBEUhhZLvza2PMsTTxELCcJPuYYo
	 AoPf2KOb7AkuCN5+UbzRaZgZTjYItZ0Zth5QRrTzSsnTfXuQ7pSBT4bnyMK7yUTQL1/eB
	 V8vWiOjvBH7f9F31W53DpMfaR6IvGAkhGB0ZIY8Cw7sWUwwzWPkf1PVi20yFE2Fns1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909509;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FAxdh95kStYS1DxC15o3/FsmWrPSM/IcUzf0mcmnyYE=;
	b=n8jnmTBRUBRLGFZ46nAfosGMstUt5TEtoyXwculOodJCZu4GvzxxX8V46IF6rDasZQRQ
	 izrhFe7zW364bO8L9RQSPUsQR0QIAIo4tyQ52GWBGwbhY/ggbpW9/r5iG4UYXoBq0sDPM
	 UmARw3JPSlv3G42WQTEjg446NttsyEVViJH68OYoAKpY4NJ68eI29Ab+sS1agsKjreVJW
	 SgDLBS/EvIPWBM0xGZ54hTcJNV56/Idn4CbHHSoSCWTdwe9PW9KwOsCsAsLnZQyUTc5NQ
	 xwWK9ExT2aytpecEeSrXzyYO7QzZ4kah1nJd40CaAcJroCINxVmaIgJoHORNsvUnkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZNhvnM+M;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A0E5606A6AB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A0E5606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZNhvnM+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=FAxdh95kStYS1DxC15o3/FsmWrPSM/IcUzf0mcmnyYE=; b=ZNhvnM+MbKdFpehVtYpCqHKRhu
	yGINFhRpWJrjl8CG10O7UP0pYFT7LT53wWD+goJz7DVQGm6a19z1D1Nyi2gVlssejCwTzIYYd+oAI
	37w4qJqu3VbnqLlpiFu0XJHNh7NPSXPauj3yiv+3UZf8E1FNHx1HFV9r3lB79v7Yg2CS4lK/XFanP
	9jfIFDqI3MkpVhrZnzZJIiSa09OZZfZkR12uXQG2xGrp0O5r3gODr2oGAeszH44uZEHtfGp+fwuJE
	OBo4Kz9bSXYXFb5y8oB6x/y//rW5AoPlHyzWt1/S2CWsqH+9dBWEd2meSpC3CYunBJ/D4GtGyOxyp
	IGVdaVyw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOS-00000009Yqd-0mW7;
	Tue, 22 Dec 2026 03:18:28 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 44/45] maple_tree: read node->parent once in mas_ascend()
Date: Mon, 21 Dec 2026 22:16:36 -0500
Message-ID: <20261222031645.121343-45-liam@infradead.org>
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

mas_ascend() read node->parent multiple times while decoding the parent
pointer, type, and slot.  Under RCU, a concurrent reparent between a 32-bit
and 64-bit node could tear those reads and read past the pivot array.  The
ascent loop also missed liveness and MA_ROOT_PARENT checks on parents.

Decode parent, type, and slot from a single READ_ONCE() snapshot of
node->parent via ma_parent() and mas_decode_parent(), paired with
WRITE_ONCE() updates and smp_rmb() before checking for dead nodes.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 217 ++++++++++++++++++++++++++++++-----------------
 1 file changed, 138 insertions(+), 79 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 847c5b385f5ff..971c07393506a 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -297,13 +297,26 @@ static inline struct maple_node *mas_mn(const struct ma_state *mas)
 	return mte_to_node(mas->node);
 }
 
+static __always_inline unsigned long ma_parent(const struct maple_node *node)
+{
+	return (unsigned long)READ_ONCE(node->parent);
+}
+
+static __always_inline void ma_set_parent(struct maple_node *node,
+					  unsigned long pval)
+{
+	WRITE_ONCE(node->parent, ma_parent_ptr(pval));
+}
+
 /*
  * mte_set_node_dead() - Set a maple encoded node as dead.
  * @mn: The maple encoded node.
  */
 static inline void mte_set_node_dead(struct maple_enode *mn)
 {
-	mte_to_node(mn)->parent = ma_parent_ptr(mte_to_node(mn));
+	struct maple_node *node = mte_to_node(mn);
+
+	ma_set_parent(node, (unsigned long)node);
 	smp_wmb(); /* Needed for RCU */
 }
 
@@ -429,19 +442,9 @@ static inline unsigned long mte_parent_slot_mask(unsigned long parent)
 	return MAPLE_PARENT_16B_SLOT_MASK;
 }
 
-/*
- * mas_parent_type() - Return the maple_type of the parent from the stored
- * parent type.
- * @mas: The maple state
- * @enode: The maple_enode to extract the parent's enum
- * Return: The node->parent maple_type
- */
-static inline
-enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
+static __always_inline
+enum maple_type mas_pval_type(const struct ma_state *mas, unsigned long p_type)
 {
-	unsigned long p_type;
-
-	p_type = (unsigned long)mte_to_node(enode)->parent;
 	if (WARN_ON(p_type & MAPLE_PARENT_ROOT))
 		return 0;
 
@@ -457,6 +460,83 @@ enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
 	return 0;
 }
 
+static __always_inline unsigned char ma_pval_slot(unsigned long val)
+{
+	if (unlikely(val & MA_ROOT_PARENT))
+		return 0;
+
+	/*
+	 * Okay to use MAPLE_PARENT_16B_SLOT_MASK as the last bit will be lost
+	 * by shift if the parent shift is MAPLE_PARENT_SLOT_SHIFT
+	 */
+	return (val & MAPLE_PARENT_16B_SLOT_MASK) >> mte_parent_shift(val);
+}
+
+static __always_inline struct maple_node *ma_pval_parent(unsigned long val)
+{
+	return (void *)(val & ~MAPLE_NODE_MASK);
+}
+
+struct ma_parent {
+	struct maple_node *node;
+	unsigned long pval;
+	enum maple_type type;
+	unsigned char slot;
+};
+
+static __always_inline int
+mas_decode_parent(const struct ma_state *mas, const struct maple_node *node,
+		  unsigned long pval, struct ma_parent *p)
+{
+	struct maple_node *parent = ma_pval_parent(pval);
+
+	if (unlikely(parent == node))
+		return 1;
+
+	p->type = mas_pval_type(mas, pval);
+	if (unlikely(!p->type))
+		return 1;
+
+	p->node = parent;
+	p->pval = pval;
+	p->slot = ma_pval_slot(pval);
+	return 0;
+}
+
+/*
+ * mas_load_parent() - Load @enode's parent word once into @p.
+ *
+ * Return: false if @enode is the root node.
+ */
+static __always_inline bool
+mas_load_parent(const struct ma_state *mas, const struct maple_enode *enode,
+		struct ma_parent *p)
+{
+	unsigned long pval = ma_parent(mte_to_node(enode));
+
+	p->pval = pval;
+	if (pval & MA_ROOT_PARENT)
+		return false;
+
+	p->node = ma_pval_parent(pval);
+	p->type = mas_pval_type(mas, pval);
+	p->slot = ma_pval_slot(pval);
+	return true;
+}
+
+/*
+ * mas_parent_type() - Return the maple_type of the parent from the stored
+ * parent type.
+ * @mas: The maple state
+ * @enode: The maple_enode to extract the parent's enum
+ * Return: The node->parent maple_type
+ */
+static __always_inline
+enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
+{
+	return mas_pval_type(mas, ma_parent(mte_to_node(enode)));
+}
+
 /*
  * mte_parent_slot() - get the parent slot of @enode.
  * @enode: The encoded maple node.
@@ -466,16 +546,7 @@ enum maple_type mas_parent_type(struct ma_state *mas, struct maple_enode *enode)
 static __always_inline
 unsigned int mte_parent_slot(const struct maple_enode *enode)
 {
-	unsigned long val = (unsigned long)mte_to_node(enode)->parent;
-
-	if (unlikely(val & MA_ROOT_PARENT))
-		return 0;
-
-	/*
-	 * Okay to use MAPLE_PARENT_16B_SLOT_MASK as the last bit will be lost
-	 * by shift if the parent shift is MAPLE_PARENT_SLOT_SHIFT
-	 */
-	return (val & MAPLE_PARENT_16B_SLOT_MASK) >> mte_parent_shift(val);
+	return ma_pval_slot(ma_parent(mte_to_node(enode)));
 }
 
 /*
@@ -487,8 +558,7 @@ unsigned int mte_parent_slot(const struct maple_enode *enode)
 static __always_inline
 struct maple_node *mte_parent(const struct maple_enode *enode)
 {
-	return (void *)((unsigned long)
-			(mte_to_node(enode)->parent) & ~MAPLE_NODE_MASK);
+	return ma_pval_parent(ma_parent(mte_to_node(enode)));
 }
 
 /*
@@ -503,7 +573,7 @@ static __always_inline bool ma_dead_node(const struct maple_node *node)
 
 	/* Do not reorder reads from the node prior to the parent check */
 	smp_rmb();
-	parent = (void *)((unsigned long) node->parent & ~MAPLE_NODE_MASK);
+	parent = ma_pval_parent(ma_parent(node));
 	return (parent == node);
 }
 
@@ -835,7 +905,7 @@ void mas_set_parent_slots(struct ma_state *mas, struct maple_enode *parent,
 		struct maple_enode *child;
 
 		child = mt_slot_locked(mas->tree, slots, i);
-		mte_to_node(child)->parent = ma_parent_ptr(pval);
+		ma_set_parent(mte_to_node(child), pval);
 	}
 }
 
@@ -920,37 +990,35 @@ static inline void mas_descend(struct ma_state *mas)
  */
 static int mas_ascend(struct ma_state *mas)
 {
-	struct maple_enode *p_enode; /* parent enode. */
-	struct maple_enode *a_enode; /* ancestor enode. */
 	struct maple_node *a_node; /* ancestor node. */
 	struct maple_node *p_node; /* parent node. */
-	unsigned char a_slot;
-	enum maple_type a_type;
+	struct ma_parent p;
+	unsigned long pval;
 	unsigned long min, max;
 	unsigned long *pivots;
 	bool set_max = false, set_min = false;
 
 	a_node = mas_mn(mas);
-	if (ma_is_root(a_node)) {
+	pval = ma_parent(a_node);
+	if (pval & MA_ROOT_PARENT) {
 		mas->offset = 0;
 		return 0;
 	}
 
-	p_node = mte_parent(mas->node);
-	if (unlikely(a_node == p_node))
+	if (unlikely(mas_decode_parent(mas, a_node, pval, &p)))
 		return 1;
 
-	a_type = mas_parent_type(mas, mas->node);
-	mas->offset = mte_parent_slot(mas->node);
-	a_enode = mt_mk_node(p_node, a_type);
+	p_node = p.node;
+	mas->offset = p.slot;
+	mas->node = mt_mk_node(p_node, p.type);
 
-	/* Check to make sure all parent information is still accurate */
-	if (p_node != mte_parent(mas->node))
+	/* Pairs with smp_wmb() in mte_set_node_dead(). */
+	smp_rmb();
+	pval = ma_parent(p_node);
+	if (unlikely(ma_pval_parent(pval) == p_node))
 		return 1;
 
-	mas->node = a_enode;
-
-	if (mte_is_root(a_enode)) {
+	if (pval & MA_ROOT_PARENT) {
 		mas->max = ULONG_MAX;
 		mas->min = 0;
 		return 0;
@@ -972,34 +1040,33 @@ static int mas_ascend(struct ma_state *mas)
 	if (mas->max == ULONG_MAX)
 		set_max = true;
 
-	do {
-		p_enode = a_enode;
-		a_type = mas_parent_type(mas, p_enode);
-		a_node = mte_parent(p_enode);
-		a_slot = mte_parent_slot(p_enode);
-		a_enode = mt_mk_node(a_node, a_type);
-		pivots = ma_pivots(a_node, a_type);
-
-		if (unlikely(ma_dead_node(a_node)))
+	a_node = p_node;
+	while (!set_min || !set_max) {
+		if (unlikely(mas_decode_parent(mas, a_node, pval, &p)))
 			return 1;
 
-		if (!set_min && a_slot) {
+		a_node = p.node;
+		pivots = ma_pivots(a_node, p.type);
+
+		if (!set_min && p.slot) {
 			set_min = true;
-			min = pivots[a_slot - 1] + 1;
+			min = pivots[p.slot - 1] + 1;
 		}
 
-		if (!set_max && a_slot < mt_pivots[a_type]) {
+		if (!set_max && p.slot < mt_pivots[p.type]) {
 			set_max = true;
-			max = pivots[a_slot];
+			max = pivots[p.slot];
 		}
 
-		if (unlikely(ma_dead_node(a_node)))
+		/* Pairs with smp_wmb() in mte_set_node_dead(). */
+		smp_rmb();
+		pval = ma_parent(a_node);
+		if (unlikely(ma_pval_parent(pval) == a_node))
 			return 1;
 
-		if (unlikely(ma_is_root(a_node)))
+		if (unlikely(pval & MA_ROOT_PARENT))
 			break;
-
-	} while (!set_min || !set_max);
+	}
 
 	mas->max = max;
 	mas->min = min;
@@ -1517,20 +1584,17 @@ static inline void mas_parent_gap(struct ma_state *mas, unsigned char offset,
 		unsigned long new)
 {
 	unsigned long meta_gap = 0;
-	struct maple_node *pnode;
-	struct maple_enode *penode;
+	struct ma_parent p;
 	unsigned long *pgaps;
 	unsigned char meta_offset;
-	enum maple_type pmt;
 
-	pnode = mte_parent(mas->node);
-	pmt = mas_parent_type(mas, mas->node);
-	penode = mt_mk_node(pnode, pmt);
-	pgaps = ma_gaps(pnode, pmt);
+	if (!mas_load_parent(mas, mas->node, &p))
+		return;
 
 ascend:
-	MAS_BUG_ON(mas, pmt != maple_arange_64);
-	meta_offset = ma_meta_gap(pnode);
+	MAS_BUG_ON(mas, p.type != maple_arange_64);
+	pgaps = ma_gaps(p.node, p.type);
+	meta_offset = ma_meta_gap(p.node);
 	meta_gap = pgaps[meta_offset];
 
 	pgaps[offset] = new;
@@ -1542,21 +1606,16 @@ static inline void mas_parent_gap(struct ma_state *mas, unsigned char offset,
 		if (meta_gap > new)
 			return;
 
-		ma_set_meta_gap(pnode, pmt, offset);
+		ma_set_meta_gap(p.node, p.type, offset);
 	} else if (new < meta_gap) {
-		new = ma_max_gap(pnode, pgaps, pmt, &meta_offset);
-		ma_set_meta_gap(pnode, pmt, meta_offset);
+		new = ma_max_gap(p.node, pgaps, p.type, &meta_offset);
+		ma_set_meta_gap(p.node, p.type, meta_offset);
 	}
 
-	if (ma_is_root(pnode))
+	if (!mas_load_parent(mas, mt_mk_node(p.node, p.type), &p))
 		return;
 
-	/* Go to the parent node. */
-	pnode = mte_parent(penode);
-	pmt = mas_parent_type(mas, penode);
-	pgaps = ma_gaps(pnode, pmt);
-	offset = mte_parent_slot(penode);
-	penode = mt_mk_node(pnode, pmt);
+	offset = p.slot;
 	goto ascend;
 }
 
@@ -1626,7 +1685,7 @@ static inline void mas_put_in_tree(struct ma_state *mas,
 	void __rcu **slots;
 
 	if (mte_is_root(mas->node)) {
-		mas_mn(mas)->parent = ma_parent_ptr(mas_tree_parent(mas));
+		ma_set_parent(mas_mn(mas), mas_tree_parent(mas));
 		rcu_assign_pointer(mas->tree->ma_root, mte_mk_root(mas->node));
 		mt_set_height(mas->tree, new_height);
 	} else {
-- 
2.47.3

