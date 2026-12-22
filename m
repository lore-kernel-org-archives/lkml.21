Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909462;
	b=IZT6O4CNWkgJPMWiivSljs8kHlteW8inV83ijX09FvzYyPXBedRjQwAeKsVatfDEz/Uw
	 bwsFR1yfj6RrXb4nz9v+Vq792BaAq3auYfL3CU2pyAzUt6nF90E6aF4/uQgfqMMb7xaCy
	 L5JD9H0G6yYNviLZDgjF19Askpn1JBnsLL0a53/pQavY8HodFYXyyvt5P3mGAbReuy/Ul
	 dXKiPK8oZXxiGO8ieWDVJfm6Tk1qZ1cx9AXGKCrgXL1t4IooLW6CZdXSq4PmZD8/0EGH6
	 r9wviEu50Gg038eg8xOxNw70gaUA3qjxHudk6bw2woR8+dDPAA2A520++yv5OBSXlGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909462;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TBsb23ZojJHPTqCe6DflkgKilftvxFdn9Ll9g2vdDWw=;
	b=O32QmTwmG6JzwcAKKjsSdoCudmHtEABlFjPIDpPl14T2sWZnrsm4mYtuzH1jy6kg0mrB
	 64c8h3U5bUt9X922ELHhnriskfgw7QGPxeHZyi/Xc6tmETOZKpflkTkwr+BpNE1SNiI5F
	 ZKfPuGhEDldairIi1P2DfhciJRUbPM4IOzVpOYPkssu5UShtjwiPaXL+Xyltp1xATuzi9
	 1KNNYIcP7Lk3xzVZOUODBttDxwGtZOuZ2vu0zY8YeYIx73ejBUuZ9Yg+SjuB8DpF8u1MT
	 uwAT1BIR+jbE3SXpxPe3Y+pG3Xm7ubZG15jFe7tgW5g+W2muu9ObaqP1eEy+dJnEIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1uLw2lH;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A19E606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A19E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1uLw2lH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=TBsb23ZojJHPTqCe6DflkgKilftvxFdn9Ll9g2vdDWw=; b=B1uLw2lHUzJgYHIdvpuKshGTPC
	JfAUpq4U7pXqgVV0q76xtDBrwp1Xj+uhUFvZM5YFQYqAvwSDry+H+NWtL+fYWh1OWJZA8WQZLGnkC
	oY1a6eCRlIXdQz0Lu3Uq/UsqVtN0BlwT23dHj0bj2jgdLjBfMM1IBJ3jgJTHq7ntLU3YIIIVWXkrm
	Kx8C7R1Jeq1Fupos3SidtajJ07vY9ALqCi2ACR+rEvp91KArVZ/mV/mx6SZWJ5P/NYgQe3iGSvQz2
	jAisYMPbEk94epgKEdARyyJxF1cbt9QboNchM8kwJDMx6VjmEtYLkk/9dH16xVu7uyK2S6Axx34o1
	yHnIm95A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNh-00000009YYM-45LO;
	Tue, 22 Dec 2026 03:17:42 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 22/45] maple_tree: test active state reuse in mas_empty_area*()
Date: Mon, 21 Dec 2026 22:16:14 -0500
Message-ID: <20261222031645.121343-23-liam@infradead.org>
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

Extend empty-area tests to cover reusing states across leaves, reverse
resume from low offsets, intra-leaf rewinds, cyclic wraps back to 0, and
paused or error maple states.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 139 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 139 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 36b315a6811d6..5218b9e02651d 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -56,6 +56,13 @@ atomic_t maple_tree_tests_passed;
 #define cond_resched()			do {} while (0)
 #endif
 
+#define mas_is_ptr(x)		((x)->status == ma_root)
+#define mas_is_start(x)		((x)->status == ma_start)
+#define mas_set_err(x, err)	do {					\
+		struct ma_state *__mas = (x);				\
+		__mas->node = MA_ERROR(err);				\
+		__mas->status = ma_error;				\
+	} while (0)
 #define mas_is_none(x)		((x)->status == ma_none)
 #define mas_is_overflow(x)	((x)->status == ma_overflow)
 #define mas_is_underflow(x)	((x)->status == ma_underflow)
@@ -3875,6 +3882,136 @@ static noinline void __init check_rev_gap_first(struct maple_tree *mt)
 	mtree_unlock(mt);
 }
 
+static noinline void __init check_empty_area_rev_resume(struct maple_tree *mt,
+							unsigned int flags)
+{
+	MA_STATE(mas, mt, 0, 0);
+	unsigned long loc, next;
+	int i;
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 120; i++) {
+		if (i == 5 || i == 31)
+			continue;
+		MT_BUG_ON(mt, mtree_store(mt, i * 2, xa_mk_value(i + 1),
+					  GFP_KERNEL));
+	}
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 62, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 62 || mas.last != 62);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, mas.index - 1, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 61 || mas.last != 61);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 60; i++)
+		MT_BUG_ON(mt, mtree_store(mt, i * 2, xa_mk_value(i + 1),
+					  GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 10);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(6));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 9, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 9 || mas.last != 9);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	MT_BUG_ON(mt, mtree_store_range(mt, 2, 10, xa_mk_value(1),
+					GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 20, 30, xa_mk_value(2),
+					GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 2);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(1));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 1, 1) != 0);
+	MT_BUG_ON(mt, mas.index != 1 || mas.last != 1);
+
+	/* Paused and error states. */
+	mas_pause(&mas);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 100, 1) != 0 || mas.index != 0);
+	mas_pause(&mas);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 100, 1) != 0 ||
+		  mas.index != 100);
+	mas_set_err(&mas, -ENOMEM);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 100, 1) != -ENOMEM);
+	mas_set_err(&mas, -ENOMEM);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 100, 1) != -ENOMEM);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 4; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 2 + i * 10, 6 + i * 10,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 32);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(4));
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 20, 1) != 0 || mas.index != 0);
+	mtree_unlock(mt);
+
+	MT_BUG_ON(mt, mtree_store_range(mt, 0, 25, xa_mk_value(10),
+					GFP_KERNEL));
+	mas_reset(&mas);
+	mas_set(&mas, 32);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(4));
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, 20, 1) != -EBUSY);
+	mas_reset(&mas);
+	mas_set(&mas, 27);
+	MT_BUG_ON(mt, !!mas_walk(&mas));
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, 60, 5) != 0);
+	MT_BUG_ON(mt, mas.index != 56 || mas.last != 60);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	MT_BUG_ON(mt, mtree_store_range(mt, 2, 10, xa_mk_value(1), GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 20, ULONG_MAX - 2, xa_mk_value(2),
+					GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, ULONG_MAX - 1, ULONG_MAX - 1,
+					xa_mk_value(3), GFP_KERNEL));
+	next = ULONG_MAX - 1;
+	mas_reset(&mas);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(4), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 0);
+	MT_BUG_ON(mt, loc != ULONG_MAX || next != 0);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(5), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 1);
+	MT_BUG_ON(mt, loc != 0 || next != 1);
+	mtree_unlock(mt);
+	mt_validate(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, flags);
+	for (i = 0; i < 40; i++)
+		MT_BUG_ON(mt, mtree_store_range(mt, 100 + i * 10,
+						100 + i * 10 + 4,
+						xa_mk_value(i + 1),
+						GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, 1000, ULONG_MAX - 2,
+					xa_mk_value(900), GFP_KERNEL));
+	MT_BUG_ON(mt, mtree_store_range(mt, ULONG_MAX - 1, ULONG_MAX - 1,
+					xa_mk_value(901), GFP_KERNEL));
+	next = ULONG_MAX - 1;
+	mas_reset(&mas);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(902), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 0);
+	MT_BUG_ON(mt, loc != ULONG_MAX || next != 0);
+	MT_BUG_ON(mt, mas_alloc_cyclic(&mas, &loc, xa_mk_value(903), 0,
+				       ULONG_MAX, &next, GFP_KERNEL) != 1);
+	MT_BUG_ON(mt, loc != 0 || next != 1);
+	mtree_unlock(mt);
+	mt_validate(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4242,6 +4379,8 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
+
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 	check_rev_gap_first(&tree);
 	mtree_destroy(&tree);
-- 
2.47.3

