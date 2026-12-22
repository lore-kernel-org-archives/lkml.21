Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909491;
	b=RmYO6wet7aPvpAUmPPypYWMKceVs2Z89PIooQHvMPQ2a+GZH7NqP71TAq7rUaCcfAv7w
	 lwESK4aU+dT7zHmQIGDZGqKunX9Ah3QccSp0nmpU4pJOv6ASwjsGxHuiBqPOIve2S/S0K
	 8o3heuLPWJ3SGHTQmLTOxayFAoGoeNNHO52yGzZkgvHRBY1YVYrTg5ixYIW2SdpvnC8th
	 EpOWveR0tQmtDpfuU5PPPPEA6opl1yj406/Vt0ZzD9id5mt9K61ABBdOjqom8J5AUEHoc
	 iPPKLrIQ6ONc+u0CYVfJ9meJzb6uc0tF9zpvcpQGKuCjyvuvOZ033zqFdfy8EwueymA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909491;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KLK80+LoZQZlX3/d4l7V5AppqqUVSEk8WnAzplEpGt0=;
	b=2VKA3BmbKisyWkYX+0ahPl8OeRfuwanDCidU0+z8HL5zOo+BRowtOMpV366lgZjxbO67
	 sayODvNcExUvaaFd/pN74jYMd6dLvYPabgo3zAU5yCOm74ntJk+KLLMpgee0IDJyb4UUe
	 ye6qjixpeeG8+fbH+iiuspRZRQYoToVa6LeA4iaBCs0iSDoaIJR7F98rspqzizpQD7YTA
	 loGkBJ8ym9oSTRzBVGMgbZownD82tb2hcAHz1X5jXs8Y0Tn6t3na8Job2F+jhf2ts7lhX
	 fze5MclqLkmaonYpSr3ZS61aVqSd9ij9olEzoqBw2g04s8c6eoGifWDIUZ0rfwjp4QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DwTuOSm0;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00DD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00DD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DwTuOSm0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=KLK80+LoZQZlX3/d4l7V5AppqqUVSEk8WnAzplEpGt0=; b=DwTuOSm0p9d50XSKr7C0G3frMD
	xGDiL0MaDb8qK0OAxq2ReTz9TG6xAsoJt8LSUWOLcfiBXV+ZnMpFUV25ErY2IOc0HeZOfe5Op7C2A
	LTzS4qaf1brOGmhKcPfD8hCLE6mNf8t49UFdPeltSTrtVt/3Y4UPHjGE6LVoUBFw/WDwMD19laRmH
	6FLtYkUHiOiRgEVCGdqNuBbco85tdLQc5QM8Ko/CTh0VD7bOmLqby+dGb+BqsBhsRn1KhKVuOZDR4
	Cpih422UFP2naQCPXW/iDKZLWYFjbSCpLBWmd5mS+OZ6mAHv1CM/vtL+BFZC16zQf7EnRCLXBtT1u
	nKRGLiNg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO9-00000009YjK-26P9;
	Tue, 22 Dec 2026 03:18:09 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 35/45] maple_tree: test reverse setup bounds on scalar root and empty trees
Date: Mon, 21 Dec 2026 22:16:27 -0500
Message-ID: <20261222031645.121343-36-liam@infradead.org>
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

Verify reverse lookups with min > 0 underflow on scalar root trees and
leave empty trees as ma_none.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 266cb693c91a7..2cb24bd8c30f6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -4058,6 +4058,43 @@ static noinline void __init check_store_root_status(struct maple_tree *mt)
 	mtree_destroy(mt);
 }
 
+static noinline void __init check_rev_root_empty(struct maple_tree *mt)
+{
+	MA_STATE(mas, mt, 5, 5);
+
+	mt_init_flags(mt, 0);
+	MT_BUG_ON(mt, mtree_store(mt, 0, xa_mk_value(7), GFP_KERNEL));
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_prev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	mas_set(&mas, 5);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	mas_set(&mas, 0);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(7) || !mas_is_ptr(&mas));
+	mas.index = 5;
+	MT_BUG_ON(mt, mas_prev(&mas, 2) != NULL || !mas_is_underflow(&mas));
+	/* Concurrent expansion of scalar root to a node must still find 0. */
+	mas_set(&mas, 0);
+	MT_BUG_ON(mt, mas_walk(&mas) != xa_mk_value(7) || !mas_is_ptr(&mas));
+	mtree_unlock(mt);
+	MT_BUG_ON(mt, mtree_store(mt, 10, xa_mk_value(10), GFP_KERNEL));
+	mtree_lock(mt);
+	mas.index = 5;
+	MT_BUG_ON(mt, mas_prev(&mas, 0) != xa_mk_value(7));
+	MT_BUG_ON(mt, mas.index != 0 || mas.last != 0);
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+
+	mt_init_flags(mt, 0);
+	mas_reset(&mas);
+	mas_set(&mas, 5);
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_find_rev(&mas, 0) != NULL || !mas_is_none(&mas));
+	mas_set(&mas, 5);
+	MT_BUG_ON(mt, !!mas_find_rev(&mas, 2) || !mas_is_none(&mas));
+	mtree_unlock(mt);
+	mtree_destroy(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4428,6 +4465,7 @@ static int __init maple_tree_seed(void)
 	check_store_root_status(&tree);
 
 	check_empty_area_rev_resume(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_rev_root_empty(&tree);
 
 	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
 	check_rev_gap_first(&tree);
-- 
2.47.3

