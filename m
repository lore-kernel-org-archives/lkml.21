Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909431;
	b=b6ZAaS8jMk1bsRars3ExGqnIrjr6BqOfAbOxPNcnu9xRy1uxtF2l3PUOjGL3oxKGJ34r
	 x8ev4QSZcQ5ZCSaRCgXW+vshlW0J3HlqGEr9Wn+2N+J+NPGYYYWtWaBEWKLMFkQT40BSx
	 7+XOPUJJduZVtbzH8MlyrXZPIBYXZ3NIfdFFpYJk4suw3+/LOTg2ByzUJOUM/pmv2yk5b
	 LAmgkX7DyfdlGSKK/thH8oQXXDoibrl3mSGCUfMLpv1xmLUIctXMBbTZRvf8RKVfCJZp6
	 Qi6MZRLAYW9D1hAdSrv//ZGWxNtJKhd05U8bNVkK2PzS3TCf1MYuiWbB5uczbnf/4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909431;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubPKcJ0nENNeeIJWaIl8cTSt3gP02BEbRG8EBi0tL0=;
	b=WuKgx8LN3pXQAt8R/npJxIOJ3LxDnHkF7JKtzPaEO13b89iq+GqcixkM+W8vhvgrumnF
	 FiKekk3vMLSXzMmpUyk8n7y3UhflVDu6oireO0J2+HZdEvZwLS1lrjN36wp5o57zmKMBs
	 UPeyz9qEAFQj0fanE7gUCLWtgfgi062jxYTMSl89dJ7cBr3a3voQ/TSVVGPa7BwJ7WwWH
	 gj4I4J1kWDbxgnBoYi7aLT6xtwlCaa1rMGOQ4Sw3Wk14C+rHbiUwIg28G6Rj23akfegpT
	 J/LtZmP9wEGMQtQKrcVHR53fy9ZK5QUUbFKERznbiPmoW58G1n1k3naCW9aZp1Y60Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NpKxV1rR;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269BC606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NpKxV1rR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=kubPKcJ0nENNeeIJWaIl8cTSt3gP02BEbRG8EBi0tL0=; b=NpKxV1rRP6UXh98EDZIrpzuCb2
	mVygyDqvSzLN1p2Gqh4e1KhDfgAjcm/R0lIzLtjNt8aJ68A/4Mkx1sc8+yIT29Jz+uDpn2fKkw0g4
	S3srzfsrsXz0XXBSMDX+jh1FmGdJRJDQCQpiD9eHqEUrGbDzAq/qkJsa6F2Ues98Nb4Rn5tW4J/oC
	yPiBTjljN7xZjxkY4r+xc28cv9pO7EYkT6trLqSK/Y0k6N81t6hh+GV/xJmGPOGd4PdGTdKijnA1f
	+iOjCfgYYCN6M5pGFlwspbRkFVLH+aKxmcpZTetaeUdcUx45tcBRPE7Co3NUNuzvuz9D2ogsZLxx/
	vjMmt7zg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNC-00000009YLF-1hIp;
	Tue, 22 Dec 2026 03:17:10 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 07/45] test_maple_tree: test mas_empty_area() resuming from its first slots
Date: Mon, 21 Dec 2026 22:15:59 -0500
Message-ID: <20261222031645.121343-8-liam@infradead.org>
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

check_empty_area_resume() asks for the gap after each value from the slot
of the value, and allocates the IDs between the values in order from one
state.  It runs on an allocation tree: the gap search needs the gap arrays
to descend on any tree with more than one level.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 54 +++++++++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 23 deletions(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 48e08dda4952d..499cd24e54781 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -202,7 +202,6 @@ static noinline void __init check_dup_insert(struct maple_tree *mt,
 	MT_BUG_ON(mt, ret != -EEXIST);
 }
 
-
 static noinline void __init check_index_load(struct maple_tree *mt,
 					     unsigned long index)
 {
@@ -223,7 +222,6 @@ static inline __init int not_empty(struct maple_node *node)
 	return 0;
 }
 
-
 static noinline void __init check_rev_seq(struct maple_tree *mt,
 					  unsigned long max, bool verbose)
 {
@@ -291,7 +289,6 @@ static noinline void __init check_lb_not_empty(struct maple_tree *mt)
 	unsigned long i, j;
 	unsigned long huge = 4000UL * 1000 * 1000;
 
-
 	i = huge;
 	while (i > 4096) {
 		check_insert(mt, i, (void *) i);
@@ -519,7 +516,6 @@ static noinline void __init check_find(struct maple_tree *mt)
 	entry = mt_find(mt, &index, 20);
 	MT_BUG_ON(mt, entry != NULL);
 
-
 	/* Range check.. */
 	/* Insert ULONG_MAX */
 	MT_BUG_ON(mt, mtree_insert_index(mt, ULONG_MAX, GFP_KERNEL));
@@ -587,7 +583,6 @@ static noinline void __init check_find(struct maple_tree *mt)
 	MT_BUG_ON(mt, index != mas.index);
 	MT_BUG_ON(mt, last != mas.last);
 
-
 	mas.status = ma_none;
 	mas.index = ULONG_MAX;
 	mas.last = ULONG_MAX;
@@ -644,7 +639,6 @@ static noinline void __init check_find_2(struct maple_tree *mt)
 	/*MT_BUG_ON(mt, !mtree_empty(mt)); */
 }
 
-
 #if defined(CONFIG_64BIT)
 static noinline void __init check_alloc_rev_range(struct maple_tree *mt)
 {
@@ -770,7 +764,6 @@ static noinline void __init check_alloc_rev_range(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
 	mas_lock(&mas);
 	for (i = 0; i < ARRAY_SIZE(holes); i += 3) {
 #if DEBUG_REV_RANGE
@@ -944,8 +937,6 @@ static noinline void __init check_alloc_range(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
-
 	mas_lock(&mas);
 	for (i = 0; i < ARRAY_SIZE(holes); i += 3) {
 
@@ -1069,8 +1060,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 	MT_BUG_ON(mt, !mt_height(mt));
 	mtree_destroy(mt);
 
-
-
 	/* Overwrite multiple levels at the end of the tree (slot 7) */
 	mt_set_non_kernel(50);
 	check_seq(mt, 400, false);
@@ -1114,7 +1103,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 	MT_BUG_ON(mt, !mt_height(mt));
 	mtree_destroy(mt);
 
-
 	mt_set_non_kernel(50);
 	check_seq(mt, 400, false);
 	check_store_range(mt, 362, 367, xa_mk_value(362), 0);
@@ -1307,7 +1295,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 		MT_BUG_ON(mt, mt_height(mt) < 4);
 	mtree_destroy(mt);
 
-
 	mt_init_flags(mt, MT_FLAGS_ALLOC_RANGE);
 	for (i = 0; i <= 1200; i++) {
 		val = i*10;
@@ -1340,7 +1327,6 @@ static noinline void __init check_ranges(struct maple_tree *mt)
 		mt_validate(mt);
 	}
 
-
 	check_store_range(mt, 8051, 8051, xa_mk_value(8081), 0);
 	check_store_range(mt, 8052, 8052, xa_mk_value(8082), 0);
 	check_store_range(mt, 8083, 8083, xa_mk_value(8083), 0);
@@ -1513,7 +1499,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	MA_STATE(mas, mt, 0, 0);
 	void *ptr;
 
-
 	mas_lock(&mas);
 	mas_set(&mas, 3);
 	ptr = mas_walk(&mas);
@@ -1540,7 +1525,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	mas_unlock(&mas);
 	mtree_destroy(mt);
 
-
 	mt_init_flags(mt, 0);
 	mas_lock(&mas);
 
@@ -1594,7 +1578,6 @@ static noinline void __init check_root_expand(struct maple_tree *mt)
 	MT_BUG_ON(mt, (mas.index != 0) && (mas.last != 0));
 	MT_BUG_ON(mt, ptr != (void *)((unsigned long) check_prev_entry | 2UL));
 
-
 	mas_unlock(&mas);
 }
 
@@ -2369,8 +2352,6 @@ static noinline void __init next_prev_test(struct maple_tree *mt)
 	rcu_read_unlock();
 }
 
-
-
 /* Test spanning writes that require balancing right sibling or right cousin */
 static noinline void __init check_spanning_relatives(struct maple_tree *mt)
 {
@@ -2381,7 +2362,6 @@ static noinline void __init check_spanning_relatives(struct maple_tree *mt)
 		mtree_store_range(mt, i*10, i*10 + 5,
 				  xa_mk_value(i), GFP_KERNEL);
 
-
 	mtree_store_range(mt, 9365, 9955, NULL, GFP_KERNEL);
 }
 
@@ -2403,7 +2383,6 @@ static noinline void __init check_fuzzer(struct maple_tree *mt)
 	mtree_test_store_range(mt, 8, 18, (void *)0x11);
 	mtree_destroy(mt);
 
-
 	/*
 	 * 2. Cause a spanning rebalance of two nodes in root.
 	 * Fixed by setting mast->r->max correctly.
@@ -2685,7 +2664,6 @@ static noinline void __init check_fuzzer(struct maple_tree *mt)
 	mtree_test_load(mt, 22);
 	mtree_destroy(mt);
 
-
 	/*
 	 * 8.  When rebalancing or spanning_rebalance(), the max of the new node
 	 * may be set incorrectly to the final pivot and not the right max.
@@ -3479,7 +3457,6 @@ static noinline void __init check_state_handling(struct maple_tree *mt)
 	MT_BUG_ON(mt, mas.last != 0x2500);
 	MT_BUG_ON(mt, !mas_is_active(&mas));
 
-
 	/* find:active -> active (NULL)*/
 	entry = mas_find(&mas, 0x2700);
 	MT_BUG_ON(mt, entry != NULL);
@@ -3917,6 +3894,33 @@ static noinline void __init check_restart_no_node(struct maple_tree *mt)
 	mt_set_non_kernel(0);
 }
 
+static noinline void __init check_empty_area_resume(struct maple_tree *mt)
+{
+	unsigned long i, loc, next = 0;
+	MA_STATE(mas, mt, 0, 0);
+
+	for (i = 0; i < 1000; i++)
+		mtree_store(mt, i * 2, xa_mk_value(i), GFP_KERNEL);
+
+	mtree_lock(mt);
+	for (i = 0; i < 1000; i++) {
+		mas_set(&mas, i * 2);
+		MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(i));
+		MT_BUG_ON(mt, mas_empty_area(&mas, i * 2 + 1, ULONG_MAX, 1));
+		MT_BUG_ON(mt, mas.index != i * 2 + 1);
+	}
+
+	mas_reset(&mas);
+	for (i = 0; i < 1000; i++) {
+		MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(i), 0, 1999,
+					       &next, GFP_KERNEL));
+		MT_BUG_ON(mt, loc != i * 2 + 1);
+	}
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, mt, 0, 1999, &next,
+				       GFP_KERNEL) != -EBUSY);
+	mtree_unlock(mt);
+}
+
 static DEFINE_MTREE(tree);
 static int __init maple_tree_seed(void)
 {
@@ -4210,6 +4214,10 @@ static int __init maple_tree_seed(void)
 
 	check_restart_no_node(&tree);
 
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_empty_area_resume(&tree);
+	mtree_destroy(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3

