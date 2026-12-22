Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909486;
	b=ERDUB5GZzCf4Ou+0Pm68ll4f5VVUrnv5zbk4pobUe2JBME8IPJxRE7ImQ5vJj6MIb1tf
	 SpqVRzjGKtLeDZdcQ/E/Od6CPZo0Ho8txZAwvYdIWWpBK+j5L8blqB4s0e02jV1dEH8WZ
	 0mxhFkCxXkAEzT1AoxrB3oSyZpBqUAPb4K4HfEpYzHWr3WGdXNrKAuKdUKX6gBGabSVmb
	 347OaX5bAarI9aGr/Z0dtp10FpP/n8DzpMaW4u30ncCWjtmgfOODmjdxh8y9hQbkjedQG
	 stiha6GaskleuhY9Wt1jbgeeRJpDeWSy24tyIRPsJ07ygKhqv7wBxjuxkDdo4v5IsRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909486;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gJQJbIlR1gziTFK7hc6KEjaQau0q7ZnTmVy0waKG1WA=;
	b=l+EJ7RblYcsioXQdEJskGSJQB3PCtinBN/LFF0r/zPbb+UKlQXg7rZpo3Z9yY4nuEpsL
	 9CAlSRoiQG2EbZvNaNoESSQK21z/WE5zipXCfO/PFmTZKnIfp2v+ICi01MuFzweadOJe+
	 V7RD1B4+WMi0xctIIpwEnbEB6b5xsW1PeWoyFleGoNIUi+//Ttco28bFBay9v+hCWC9jh
	 bOp2yFZrclhyAAKxuiQsECooklr250iuO/DqU5orvk3ciIG5ceyXvCagy9hc68dxsCBjs
	 ek4WNNFw8LzN00u2yV4iM2OwJRpPEeQ8GxxYanDuwbodcTNlepJcaHzFhOVTKzg2gQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hn80IUWA;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138FB60A3815
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138FB60A3815
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hn80IUWA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=gJQJbIlR1gziTFK7hc6KEjaQau0q7ZnTmVy0waKG1WA=; b=hn80IUWA5bxOA77mdqSguTA2j6
	l1vr3ZN5M9021ecmb2nsu2rWBxotYP2uzd9PTxWj1IOrI1O2FNxQvKT+nKy+yr1exNRVsKcLh7gX4
	gJ3Cr0eoUo2wui4Cx/RIcdJMJghSRfiZAQ6RXexaNGw43NRuQvb7pA65cRbayws5ffMvdnmaQff/1
	Y1GImLlIc7E11PGyY9akG+fHFfSYjNA0L9LaTtnTs4vQljgbsuST6jD6NEYRtftzfJISEKHwIXsat
	XB0YCXhUOOHHo4+c0QaYy7cj7NNCbU/q2NI3sHiZ1zPSfM6v734pVUts7Rc8IY+x/ITHnN8lNpup1
	8ozdqnJw==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO5-00000009YhN-19hF;
	Tue, 22 Dec 2026 03:18:05 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 33/45] maple_tree: test mas_store_root() status and iteration
Date: Mon, 21 Dec 2026 22:16:25 -0500
Message-ID: <20261222031645.121343-34-liam@infradead.org>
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

Verify scalar [0, 0] stores leave mas.status at ma_root, loops over
mas_for_each()/mas_find_rev() do not revisit 0, and NULL stores leave
ma_none.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 48 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 5218b9e02651d..266cb693c91a7 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -4012,6 +4012,52 @@ static noinline void __init check_empty_area_rev_resume(struct maple_tree *mt,
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_store_root_status(struct maple_tree *mt)
+{
+	MA_STATE(mas, mt, 0, 0);
+	void *entry, *old;
+	int count = 0;
+
+	mt_init_flags(mt, 0);
+	mtree_lock(mt);
+
+	old = mas_store(&mas, xa_mk_value(7));
+	MT_BUG_ON(mt, old != NULL || mas.status != ma_root);
+	MT_BUG_ON(mt, mas.index != 0 || mas.last != 0);
+
+	mas_set(&mas, 0);
+	mas_for_each(&mas, entry, ULONG_MAX) {
+		count++;
+		MT_BUG_ON(mt, count > 1 || entry != xa_mk_value(7));
+		old = mas_store(&mas, xa_mk_value(42));
+		MT_BUG_ON(mt, old != entry || mas.status != ma_root);
+	}
+	MT_BUG_ON(mt, count != 1);
+	MT_BUG_ON(mt, mtree_load(mt, 0) != xa_mk_value(42));
+
+	mas_set(&mas, 0);
+	entry = mas_find_rev(&mas, 0);
+	MT_BUG_ON(mt, entry != xa_mk_value(42));
+	old = mas_store(&mas, xa_mk_value(99));
+	MT_BUG_ON(mt, old != entry || mas.status != ma_root);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != NULL);
+
+	mas_set_range(&mas, 5, 10);
+	MT_BUG_ON(mt, mas_store_gfp(&mas, NULL, GFP_KERNEL));
+	MT_BUG_ON(mt, mas.status != ma_none);
+	MT_BUG_ON(mt, mtree_load(mt, 0) != xa_mk_value(99));
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != xa_mk_value(99));
+
+	mas_set(&mas, 0);
+	old = mas_store(&mas, NULL);
+	MT_BUG_ON(mt, old != xa_mk_value(99) || mas.status != ma_none);
+	MT_BUG_ON(mt, !mtree_empty(mt));
+	MT_BUG_ON(mt, mas_find(&mas, ULONG_MAX) != NULL);
+
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4379,6 +4425,8 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	check_store_root_status(&tree);
+
 	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
-- 
2.47.3

