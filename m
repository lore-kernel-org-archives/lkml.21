Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909435;
	b=pt74dDbAC+8usYbCYMR5Im8cXs9nzTOYxq15xgIsoOYhcSJB2FIAhH4wYA9y8D7hoYd2
	 GPaIMeduLNiE0iYyrtjjtZxw8az628ELPE2QQG8YC3INcANjRLt15tfcjTUe3d1henJ4Q
	 cbrmUXFshWBSsjH5G+BwQ59KfpSq62P7HGt8bntnKphTMPtleRPgoUememJOO/5/cafLu
	 gZP39/riPJuh6HMIpWDyIQkJBbY60GkiOwSITHj08lvAvhMCsJrpygREyHqtC5YJhPywh
	 e42ULYObvVZdBrIDSDwTh910aAl3/rwHhCIi1T6thNHJoPtRYFfyIMOTeftTjgqaTlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eBd7pFBr0wfIg+Zgj4k69DJtgAnqbtYOQWxO4Sye/Lc=;
	b=OhPxv945ORcwnKflqDXr+ZEkGxnmUJXHfT/h+VpDLZ8XgCOZx2SEEZRFGPfWQvW64Emi
	 M4HPaQTAQcsUIbne8m74u4kzWQYw+XhN3zsCsK9WeZbhV5E1L+gaJdH7t3n/FDUR5T+GW
	 lEKFhov+AJ+135BFYiNtugmOYtdUDPDZqYtc0PGervQzUJqTjCdtRMvUdRKMANLBwI4ZQ
	 ADLx0BCMcuhDPeuNNTvDg4Tj4cu/nAxshqVzErPzk463UizmXG2JBoqxLghhmX/Lg4WRF
	 e3s9irxiD4io+8cir7H2R2ixm3RGbF4BzxK+UXadjJWg7EoilMrnEbiRCPoDiWWrJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajwp+Bg6;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0033C606A681
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0033C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ajwp+Bg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=eBd7pFBr0wfIg+Zgj4k69DJtgAnqbtYOQWxO4Sye/Lc=; b=ajwp+Bg6PP3KaOLbamSiKbi8fu
	63yLDjfDV9rAb08uPGwLE4P9xdHDaunWI8yAtbEYoI4cNFUS6oxr2QeX8ZnbudNhC1stp/D5jCtnG
	O55G3NmJDhVJPccbe1+NW7w+Bq0pBMzwGAwp5Bc/7XMMVYsvWrweiR4ubnvjeYAtt8DMd1FxsIxDc
	pdXyg4Nproz+NmQ2M7/Ul5fEFggZ9/umBKrwMp6KZgBj4wjBhhTslDTah1MnXRmk6+GG6Z/fHleLy
	jEtLbR6uw57gULGV9wfvLfDK6+M6YAMZd5CHrn7tQnvqezwKYylvsM7B9bEdM4ygXTxBkAH/8Su5c
	dLA3wIvQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNG-00000009YMZ-1xJ3;
	Tue, 22 Dec 2026 03:17:14 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 09/45] test_maple_tree: test a reverse gap search over the whole space
Date: Mon, 21 Dec 2026 22:16:01 -0500
Message-ID: <20261222031645.121343-10-liam@infradead.org>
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

check_rev_gap_first() fills the top of the space with singletons and asks
for a gap that only exists below them, over the whole space, where the gap
is under the first slot of every node down the path.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 499cd24e54781..1c57e8a1484c6 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -3894,6 +3894,30 @@ static noinline void __init check_restart_no_node(struct maple_tree *mt)
 	mt_set_non_kernel(0);
 }
 
+/*
+ * A reverse gap search over the whole space must reach a gap under the root's
+ * first slot, where the window is every index: one more than a long holds.
+ */
+static noinline void __init check_rev_gap_first(struct maple_tree *mt)
+{
+	unsigned long top = ULONG_MAX - 4096, i;
+	unsigned long size = 1UL << (BITS_PER_LONG - 4);
+	MA_STATE(mas, mt, 0, 0);
+
+	for (i = 0; i < 2000; i++)
+		MT_BUG_ON(mt, mtree_store(mt, top + i * 2, xa_mk_value(i),
+					  GFP_KERNEL));
+
+	mtree_lock(mt);
+	MT_BUG_ON(mt, mas_empty_area_rev(&mas, 0, ULONG_MAX, size));
+	MT_BUG_ON(mt, mas.last != top - 1);
+	MT_BUG_ON(mt, mas.index != top - size);
+	mas_reset(&mas);
+	MT_BUG_ON(mt, mas_empty_area(&mas, 0, ULONG_MAX, size));
+	MT_BUG_ON(mt, mas.index != 0);
+	mtree_unlock(mt);
+}
+
 static noinline void __init check_empty_area_resume(struct maple_tree *mt)
 {
 	unsigned long i, loc, next = 0;
@@ -4218,6 +4242,10 @@ static int __init maple_tree_seed(void)
 	check_empty_area_resume(&tree);
 	mtree_destroy(&tree);
 
+	mt_init_flags(&tree, MT_FLAGS_ALLOC_RANGE);
+	check_rev_gap_first(&tree);
+	mtree_destroy(&tree);
+
 #if defined(BENCH)
 skip:
 #endif
-- 
2.47.3

