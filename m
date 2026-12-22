Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909496;
	b=Z4gunjS4EnjmQjEKP0DZXRDqN/mNGlA5thaCryMTKcI3ExcEFE4+15dZ6P2U4jI6t+kr
	 8ODP6TwMso2vKP+DNG72HFX3E5TQtGur+6Xhy2WNEXxsF1DQisyLj39xhivSdfEuV525e
	 Q7CQWyfthe5MADNtKCZDAPLtIzrCjO+cBA4eX1fEDrbM5epOC4/tBEv3W5NaE2fAePXu5
	 GHYD2uPxUaV7F7NFXoCZtcJrEtt6nH199v13HcNt6PPXtYoK6kx3uWlNR0r1shk7e1Q1F
	 fDkpSFvgoxx07ERM/1j6T1mbWe/D0MlGuk090o3NwZDZ4lrCqYCkYydhpZeAKxaPoRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909496;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Juemm/PzVNf8ZCUsbsaxL5pnTya/UpaM4L6u7Ho4ILE=;
	b=ZrJik9F2joaArplLAfTa7cWNFiR8XcPVNwjTaLk0D0Q/vHe/899btBuc6T1NXqNbL4xl
	 yzty7VlLS27izih7VTKylmF4otD7536d23FfgylXx1itH7CGUIe7nK66ufITF4n8/myep
	 LK1B3lk6spjzcoe41Wg/NtNMA3EJQr3y1umH89XX4vhw3pE9eNWA9LMhbqFj6On+0ysBU
	 op9UCNzL+8rEPXpBLuwQ5kTRu3/8HtNO0B/JlsqyiC1mv3xa3UFon5ZdLzIXk+0JiNSJA
	 F/6tWuHmqdJDiNk3Szu7kN77PQ71mVTD+Y82GhrtAR5pqWy4Qykvg+LQ0wv0uM3eN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKtCMaeG;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCA2606A6B3
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCA2606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tKtCMaeG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Juemm/PzVNf8ZCUsbsaxL5pnTya/UpaM4L6u7Ho4ILE=; b=tKtCMaeGpEYx9KDDBWaDx2MPtG
	WpQIiLET1TKIu9cYfNCK/wml8MxFTh72uQQNCPfQFvfpscMp1H36a3wt2vNMF98ZF4YLMPrAntsDz
	0ZhKxG1dBA6i7vaHZ07mnxwWhIvoYSxtnxuZsy+ZHaXWcfvpbUciLvpgCdO7yWhfU4QiUI8e3LPWu
	jCp1RbEhL8MPX/AUSin1aLeImeky3MD3iRz1Wh+nWY674KqtrHKLndsZkQ+nPVRn/52w/w3prDNGa
	gbM5qOFhWHO0HaQB15FCA+ek0vw74OuHtW+u11eDKKEa8bbPIxFCpQTMBdj9sraOL3nQJhLJtMrrn
	Quy1Tu2Q==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOF-00000009Yle-2TJ7;
	Tue, 22 Dec 2026 03:18:15 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 38/45] maple_tree: avoid touching child leaves on non-RCU destroy
Date: Mon, 21 Dec 2026 22:16:30 -0500
Message-ID: <20261222031645.121343-39-liam@infradead.org>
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

When freeing nodes without RCU, SLUB frees the pointers in bulk without
inspecting the node memory.  mte_dead_leaves() still dirtied every leaf's
parent and type fields before freeing them, and mte_destroy_descend()
checked mte_dead_node(slots[0]) even on leaves.

Remove maple node encoding bits in the parent slot array with
RCU_INIT_POINTER() when free == true and only check mte_dead_node() on
non-leaf nodes.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4949428eb8155..3a998024758d7 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4785,18 +4785,19 @@ int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 EXPORT_SYMBOL_GPL(mas_empty_area_rev);
 
 /*
- * mte_dead_leaves() - Mark all leaves of a node as dead.
+ * mte_dead_leaves() - Mark all leaves of a node as dead, or untag for freeing.
  * @enode: the encoded node
  * @mt: the maple tree
  * @slots: Pointer to the slot array
+ * @free: true if freeing immediately without RCU
  *
  * Must hold the write lock.
  *
- * Return: The number of leaves marked as dead.
+ * Return: The number of leaves in @slots.
  */
 static inline
 unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
-			      void __rcu **slots)
+			      void __rcu **slots, bool free)
 {
 	struct maple_node *node;
 	enum maple_type type;
@@ -4811,6 +4812,11 @@ unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
 		if (!node || !type)
 			break;
 
+		if (free) {
+			RCU_INIT_POINTER(slots[offset], node);
+			continue;
+		}
+
 		mte_set_node_dead(entry);
 		node->type = type;
 		rcu_assign_pointer(slots[offset], node);
@@ -4905,7 +4911,7 @@ static inline void __rcu **mte_destroy_descend(struct maple_enode **enode,
 		type = mte_node_type(*enode);
 		slots = ma_slots(node, type);
 		next = mt_slot_locked(mt, slots, next_offset);
-		if ((mte_dead_node(next)))
+		if (!mte_is_leaf(next) && mte_dead_node(next))
 			next = mt_slot_locked(mt, slots, ++next_offset);
 
 		mte_set_node_dead(*enode);
@@ -4926,10 +4932,13 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 	void __rcu **slots;
 	struct maple_node *node = mte_to_node(enode);
 	struct maple_enode *start;
+	unsigned char len;
 
 	if (mte_is_leaf(enode)) {
-		mte_set_node_dead(enode);
-		node->type = mte_node_type(enode);
+		if (!free) {
+			mte_set_node_dead(enode);
+			node->type = mte_node_type(enode);
+		}
 		goto free_leaf;
 	}
 
@@ -4941,9 +4950,11 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 		unsigned char offset;
 		struct maple_enode *parent, *tmp;
 
-		node->slot_len = mte_dead_leaves(enode, mt, slots);
+		len = mte_dead_leaves(enode, mt, slots, free);
 		if (free)
-			mt_free_bulk(node->slot_len, slots);
+			mt_free_bulk(len, slots);
+		else
+			node->slot_len = len;
 		offset = node->parent_slot + 1;
 		enode = node->piv_parent;
 		if (mte_to_node(enode) == node)
@@ -4965,9 +4976,11 @@ static void mt_destroy_walk(struct maple_enode *enode, struct maple_tree *mt,
 	} while (start != enode);
 
 	node = mte_to_node(enode);
-	node->slot_len = mte_dead_leaves(enode, mt, slots);
+	len = mte_dead_leaves(enode, mt, slots, free);
 	if (free)
-		mt_free_bulk(node->slot_len, slots);
+		mt_free_bulk(len, slots);
+	else
+		node->slot_len = len;
 
 free_leaf:
 	if (free)
-- 
2.47.3

