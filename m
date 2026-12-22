Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909439;
	b=1nvrEBEyLM+8Drt65RlEmivr2BNN0A7sV7EaCM/VA8cCXMh/+CGPHjU3IghrtfxGVYje
	 sZ4MjyHuYKGFhJgFVMIZaGyxtNrtgb+VltLQdZomIa/uMRsmiy9JKYp32+5AHaeJ4sZGQ
	 rrxTQUIQQBxtji1uSXU00NjBI9KC6LPHPT8Bbqo7yMTnrxjhTx2697BqoJyYorwrMXe4+
	 DxAtFy4sMJGy/nqUlBExJF7y2dCstLtQ/3yTvf252nVJqI8JxsQnDOcAaGHilBnC3ObAM
	 U/kPV1jGeCJNWkUzx5YZrkFBWkqRNa0l8t+o2fVpdlnGipz8hw0A/kV33v7cZrpDMkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909439;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0oeQD1FVRp3y49klbuRFZweT5+GkFQvW5X+2Q1vVcI0=;
	b=Ncl+tbIf55Wh+oUZVj+aSNrxUBz5cEEVBNakmZxy9HI4hHbHaTWbQrRUFhFt8pvQD4ns
	 CT++6jNAgR9s73L5mKHVty/Gws3/G/S8dCO0ILaYK4OF1KxJSyGiYk7C3y8FwmR53uUxV
	 8+Wv80Z/05sMf354kdTNvCrFvD76ARrelB6EKNS5ry/XNcc/fCBRANSZXoXVW6p4G0h0H
	 PXgNNW34LXIgzJew68h+XVH51eYlblXxX0IrAIh/bT88fYgTJrOpoFUaBNyPdLZKi/O8y
	 qpFB3/qIaBlXhs/bwi6qsw39gcgyBn6s5SEmg2WuBMPszMUhNlu61qJIuXykGZpIO/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuEqNdvB;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201A5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuEqNdvB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=0oeQD1FVRp3y49klbuRFZweT5+GkFQvW5X+2Q1vVcI0=; b=uuEqNdvB7OfHpRmJoJ1x6rQ0rS
	wPVlU7jvQ+SSUhqL5I0bVeFoCtCNDLcsQZQEORePvzfMTyF7h9xf1edIrnaP2oAoQ2AX2y/BE/UtB
	a5MtG1Qtl/erVS6qQPCXsIPlGUvuDFGLCqIX+xIOTFMuXBCQV5tgGmF2FkoBXxfVek1qHUYrNHZ1Y
	dsVrftpTIpMadz/VyJYCDg+TVaUxuoFu082IqxbhItiRpC6dPnHPKUNRx+TYNNZ4tVd8WZl+omrg4
	YTFI6v85wicrZWxuogn1CPKj52sn7MzzLepiOqVlE9GE70YzTkgSj3R1I7LcG2xdfQX9YgVTGz2oM
	49NX1aTw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNK-00000009YNt-2Oev;
	Tue, 22 Dec 2026 03:17:18 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 11/45] maple_tree: Make rcu free testing tree shape agnostic
Date: Mon, 21 Dec 2026 22:16:03 -0500
Message-ID: <20261222031645.121343-12-liam@infradead.org>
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

The testing for the rcu free issue regarding metadata [1] was specific
to the node shape.  Update the testing to duplicate the tree for every
fill above the leaves and destroy the copy.

Link: https://lore.kernel.org/all/20260916-fix-maple-tree-range64-rcu-v2-0-0b09de37eb69@cslab.ece.ntua.gr/
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 92 ++++++++++++++++++++++---------------------
 1 file changed, 47 insertions(+), 45 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 1c57e8a1484c6..36b315a6811d6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3687,49 +3687,6 @@ static noinline void __init alloc_cyclic_testing(struct maple_tree *mt)
 	MT_BUG_ON(mt, ret != 1);
 }
 
-static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
-{
-	unsigned long i;
-	unsigned long nr_entries = 226; /* Build a full maple_range_64 root node */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-
-	nr_entries = 3166; /* Height 3. Root has 15 children + metadata */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-
-	nr_entries = 5191; /* Height 4. Root child has 15 children + metadata */
-
-	MT_BUG_ON(mt, !mtree_empty(mt));
-	mt_init_flags(mt, MT_FLAGS_USE_RCU);
-
-	for (i = 0; i < nr_entries; i++) {
-		MT_BUG_ON(mt, mtree_test_insert_range(mt, i*10, i*10 + 9,
-						      xa_mk_value(i)));
-	}
-
-	mtree_destroy(mt);
-	rcu_barrier();
-}
-
 /*
  * A reader that restarts after its leaf died may find a tree without nodes:
  * emptied, or emptied and then given a single entry at 0.  Each case starts
@@ -3945,6 +3902,51 @@ static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 	mtree_unlock(mt);
 }
 
+/*
+ * Duplicate and destroy the tree under RCU at every upper-node fill level while
+ * growing to height 4 along the right edge.
+ */
+static noinline void __init check_range64_in_rcu(struct maple_tree *mt)
+{
+	unsigned long i, grow = 0, dups = 0;
+	unsigned char end, last_end = 0;
+	struct maple_tree new;
+	MA_STATE(mas, mt, 0, 0);
+
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	mt_init_flags(mt, MT_FLAGS_USE_RCU);
+	mt_init_flags(&new, MT_FLAGS_USE_RCU);
+
+	for (i = 0; !grow || i < 2 * grow; i++) {
+		MT_BUG_ON(mt, mtree_test_insert_range(mt, i * 10, i * 10 + 9,
+						      xa_mk_value(i)));
+		if (!grow && mt_height(mt) == 4)
+			grow = i;
+
+		mtree_lock(mt);
+		mas_set(&mas, i * 10);
+		mas_walk(&mas);
+		end = mas.end;
+		mtree_unlock(mt);
+		if (end > last_end) {
+			last_end = end;
+			continue;
+		}
+		last_end = end;
+
+		mt_set_non_kernel(UINT_MAX);
+		MT_BUG_ON(mt, mtree_dup(mt, &new, GFP_ATOMIC));
+		mt_set_non_kernel(0);
+		mtree_destroy(&new);
+		if (!(++dups % 64))
+			rcu_barrier();
+	}
+
+	MT_BUG_ON(mt, mt_height(mt) < 4);
+	mtree_destroy(mt);
+	rcu_barrier();
+}
+
 static DEFINE_MTREE(tree);
 static int __init maple_tree_seed(void)
 {
@@ -4234,8 +4236,6 @@ static int __init maple_tree_seed(void)
 	alloc_cyclic_testing(&tree);
 	mtree_destroy(&tree);
 
-	check_range64_in_rcu(&tree);
-
 	check_restart_no_node(&tree);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
@@ -4246,6 +4246,8 @@ static int __init maple_tree_seed(void)
 	check_rev_gap_first(&tree);
 	mtree_destroy(&tree);
 
+	check_range64_in_rcu(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3

