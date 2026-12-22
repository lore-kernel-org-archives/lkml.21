Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909498;
	b=O/daT/P1usFub0p8UBtu94PgK0X4dXLbAmm9m06eIvg2QD6G2f1QvXqD7bv/7fk7zKez
	 sqS/PS8evoW7uIGcjr1SdnTH73nEjEaPumG2pKie1D+yDtFbJF1GxkJgQDoPX+8MzhV7j
	 8hO+EhnYkJB/AKQBV8g9kW8AyP+G9m2TVlI0dGoYbbiSlS9kzIpOBviMZb7ZrO8HOYuQP
	 tbl4sJntSqGv6+4kRoINekJ/lZcaIPg6ho01c07Rml5uhpKAgLRZxuOxCrG3XZ1ctD0Qt
	 kJXLpKssKyAx3kBp80iTQi0ZDdmjXmxvY5lMYhT9RO337RvIBUKfLP2a7/oXuAx6M6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909498;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v/P1YziLUcSJUTrEXqGssQED0Sdcpoi2XiPKViwA4/U=;
	b=R0GK8jJZL/SZepdvMqEHFW/e94nLCrpfLrhMuc+IADMMayufrRHuuITjLcGuRKgPdBU2
	 jtt5UO7Uz9SDIUiyIui4cuJu+hhpwG+Z/n5kIwxUZRoPfe818Bg8tlO3Sz73PqHjSnx2r
	 FsvgwjTK8WzzPkT54TM8qhXKBhdRUyfZfWr4yNOV432gC/HZjHiig4wJEvgJ9KJY9eNoW
	 h26eF/wUXRYtSTaf8ppm2/qmefxKPw58+6fHHUH685ZkQ50OZOhCXkcvSMDvDsBVpGucR
	 qfSNDS7RQ80rzEMZLt2hEUqVvaVWE8Ry83z1y4iLIGQCJOmB58aRlqADrg2U1SqS+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHqywMGb;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108D5606A69B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108D5606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qHqywMGb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=v/P1YziLUcSJUTrEXqGssQED0Sdcpoi2XiPKViwA4/U=; b=qHqywMGbHlZd5NIQ0A4fUgUA8B
	Xy9ap4IhDdmavP0ZlZw/suMcPt9xYak2VyukyQxhFtXvYdObXCYI13QWPcwRv0x0n0mzKtfxTkPnj
	9i0bY1NFdxyuXfWeo+qzPj/erite3Xjt05anjtPZ7bX0beWtJ0vth40LzkbN8y2ycmoI4G7Qockf1
	pyOD17JTxBfC96GkVQ1xnFBmRAgHoFZeknn+rnfkzGb0s3/oOzkRtHHhctoc9aIpuBr2vDNb6CVsR
	ANTt8UeuuxFxwkmGwmBzKU07r/krbnErSeK7CieEBN1/fyut9swGqc4A1iQdLKp+OZ8WwvCQ7JrZX
	b7XPZCrg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqOH-00000009Yma-22TU;
	Tue, 22 Dec 2026 03:18:17 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 39/45] maple_tree: add VM_DONTCOPY forking tests
Date: Mon, 21 Dec 2026 22:16:31 -0500
Message-ID: <20261222031645.121343-40-liam@infradead.org>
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

Extend check_forking() to exercise erasing entries mid-walk across leaves,
root collapse, dense leaf collapse, and single-entry root pointers while
replacing remaining entries with mas_replace_entry().

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/test_maple_tree.c | 176 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 175 insertions(+), 1 deletion(-)

diff --git a/lib/test_maple_tree.c b/lib/test_maple_tree.c
index 2cb24bd8c30f6..0b157b3f30db1 100644
--- a/lib/test_maple_tree.c
+++ b/lib/test_maple_tree.c
@@ -1987,6 +1987,177 @@ static noinline void __init bench_mas_prev(struct maple_tree *mt)
 
 }
 #endif
+/*
+ * Simulate dup_mmap() encountering VM_DONTCOPY VMAs: clearing entries mid-walk
+ * with mas_store_gfp(..., NULL, ...) reshapes the duplicated tree (leaf shifts,
+ * rebalances, spanning NULL merges, height collapse, and dense-leaf collapse)
+ * while surviving entries are overwritten in place via mas_store().
+ */
+static noinline void __init check_forking_dontcopy(struct maple_tree *mt,
+						   int nr_entries)
+{
+	struct maple_tree src, newmt;
+	struct rw_semaphore src_lock, newmt_lock;
+	void *val, *old;
+	int i, ret;
+	MA_STATE(mas, &src, 0, 0);
+	MA_STATE(newmas, &newmt, 0, 0);
+
+	init_rwsem(&src_lock);
+	init_rwsem(&newmt_lock);
+
+	/* Clear entries across leaves while replacing survivors in place. */
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+
+	ret = __mt_dup(mt, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if ((i >= 10 && i <= 45) || (i % 3 == 0)) {
+			__mas_set_range(&newmas, i * 10, i * 10 + 5);
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
+			continue;
+		}
+		__mas_set_range(&newmas, i * 10, i * 10 + 5);
+		old = mas_store(&newmas, xa_mk_value(i + 1000));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	for (i = 0; i <= nr_entries; i++) {
+		val = mtree_load(&newmt, i * 10);
+		if ((i >= 10 && i <= 45) || (i % 3 == 0))
+			MT_BUG_ON(&newmt, val != NULL);
+		else
+			MT_BUG_ON(&newmt, val != xa_mk_value(i + 1000));
+	}
+	__mt_destroy(&newmt);
+	up_write(&newmt_lock);
+
+	/* Collapse duplicated tree down to a root leaf mid-fork. */
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+
+	ret = __mt_dup(mt, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if (i < nr_entries - 2) {
+			__mas_set_range(&newmas, i * 10, i * 10 + 5);
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			continue;
+		}
+		__mas_set_range(&newmas, i * 10, i * 10 + 5);
+		old = mas_store(&newmas, xa_mk_value(i + 2000));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	for (i = 0; i <= nr_entries; i++) {
+		val = mtree_load(&newmt, i * 10);
+		if (i < nr_entries - 2)
+			MT_BUG_ON(&newmt, val != NULL);
+		else
+			MT_BUG_ON(&newmt, val != xa_mk_value(i + 2000));
+	}
+	__mt_destroy(&newmt);
+	up_write(&newmt_lock);
+
+	/* Collapse duplicated range leaf into a dense leaf mid-fork. */
+	mt_init_flags(&src, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&src, &src_lock);
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+
+	down_write(&src_lock);
+	mas_set_range(&mas, 0, 0);
+	mas_store_gfp(&mas, xa_mk_value(0), GFP_KERNEL);
+	mas_set_range(&mas, 1, 2);
+	mas_store_gfp(&mas, xa_mk_value(1), GFP_KERNEL);
+	for (i = 3; i <= 30; i++) {
+		mas_set_range(&mas, i, i);
+		mas_store_gfp(&mas, xa_mk_value(i), GFP_KERNEL);
+	}
+	mas_set_range(&mas, 31, 35);
+	mas_store_gfp(&mas, xa_mk_value(31), GFP_KERNEL);
+	for (i = 40; i <= 200; i += 10) {
+		mas_set_range(&mas, i, i + 5);
+		mas_store_gfp(&mas, xa_mk_value(i), GFP_KERNEL);
+	}
+	mas_destroy(&mas);
+
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+	ret = __mt_dup(&src, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		i = xa_to_value(val);
+		if (i >= 1 && i <= 8) {
+			ret = mas_store_gfp(&newmas, NULL, GFP_KERNEL);
+			MT_BUG_ON(&newmt, ret != 0);
+			mas_pause(&newmas);
+			continue;
+		}
+		old = mas_store(&newmas, xa_mk_value(i + 500));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 0) != xa_mk_value(500));
+	for (i = 1; i <= 8; i++)
+		MT_BUG_ON(&newmt, mtree_load(&newmt, i) != NULL);
+	for (i = 9; i <= 30; i++)
+		MT_BUG_ON(&newmt, mtree_load(&newmt, i) != xa_mk_value(i + 500));
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 31) != xa_mk_value(531));
+	__mt_destroy(&newmt);
+	__mt_destroy(&src);
+	up_write(&newmt_lock);
+	up_write(&src_lock);
+
+	/* Single-entry [0, 0] root pointer replacement. */
+	mt_init_flags(&src, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&src, &src_lock);
+	mt_init_flags(&newmt, MT_FLAGS_ALLOC_RANGE | MT_FLAGS_LOCK_EXTERN);
+	mt_set_external_lock(&newmt, &newmt_lock);
+
+	down_write(&src_lock);
+	mas_set_range(&mas, 0, 0);
+	mas_store_gfp(&mas, xa_mk_value(7), GFP_KERNEL);
+	mas_destroy(&mas);
+
+	down_write_nested(&newmt_lock, SINGLE_DEPTH_NESTING);
+	ret = __mt_dup(&src, &newmt, GFP_KERNEL);
+	MT_BUG_ON(&newmt, ret != 0);
+
+	mas_set(&newmas, 0);
+	mas_for_each(&newmas, val, ULONG_MAX) {
+		MT_BUG_ON(&newmt, val != xa_mk_value(7));
+		old = mas_store(&newmas, xa_mk_value(42));
+		MT_BUG_ON(&newmt, old != val);
+	}
+	mas_destroy(&newmas);
+	mt_validate(&newmt);
+	MT_BUG_ON(&newmt, mtree_load(&newmt, 0) != xa_mk_value(42));
+	__mt_destroy(&newmt);
+	__mt_destroy(&src);
+	up_write(&newmt_lock);
+	up_write(&src_lock);
+}
+
 /* check_forking - simulate the kernel forking sequence with the tree. */
 static noinline void __init check_forking(void)
 {
@@ -2027,8 +2198,11 @@ static noinline void __init check_forking(void)
 	mas_destroy(&mas);
 	mt_validate(&newmt);
 	__mt_destroy(&newmt);
-	__mt_destroy(&mt);
 	up_write(&newmt_lock);
+
+	check_forking_dontcopy(&mt, nr_entries);
+
+	__mt_destroy(&mt);
 	up_write(&mt_lock);
 }
 
-- 
2.47.3

