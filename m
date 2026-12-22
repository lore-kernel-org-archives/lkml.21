Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909479;
	b=pZuKclN5UYxQ2Zdl+J5YeJeD1p5fhz9xoKg+icdK0OKsxwVLyEgm2CIBk1ksuTTQHd6A
	 4gGvNEM9KZVGzJ0k6PF7UXxIGufXGvcwI2hDJz3SlrXIOhCMhe0INSezSdfs6y2HQK8tk
	 TyBaSYHlB0JBwknkgFawShrb6EWOHpgciOKqiBMtZ1PHS5glFKmdtyNv85uFqJ7zOuVso
	 p0s3rvZ3u9e5Dg4qPH0EKwg/VxI3Xu1lbhMdippVVxVzc24vCBVA56O9WvQqqo046FO20
	 Bh43ddsdciVj+Hdzbv7DaNfplB0jXTapxfGnwU07fXq47mkJlUY8kI+7fXm4PX3HkWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909479;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GkyGiZIIAlaECV83M800qsAeUkm//rokfd4yAA3qnYU=;
	b=tRGH8K4eCe8sCfnjUMH4vhEVpZ24X0Lngr3hUawuN03sKrC+e5XDXwQFVz3g5Wn4DCr/
	 iOgpPFA4hpZwZu1U9bgBL0OVmkosAv8XCDvGfuYFzugadLU8A5LimwEhtuRo7Pixoj9qU
	 kW8VRrklT3lQGSIaok0eSwhAJVHAEBh/6NcPlCCMl79KO+ua9SUCAyfjzqRd5uAHE6eW/
	 4HUC7fJ+0aQcqhQ8Xazw8Z8JiObNkw0Siz1CVlj3Y7j/5yMvfwXWOa6YZl2PPyWmLaA4/
	 0UUJfU6AgfoH/3gBHy2VFzEf/hemTZYvU5JNgv4gR/2WGBv0aIk4bJFdB/djulV4tTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNiaOrHM;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9147560A2624
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9147560A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNiaOrHM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=GkyGiZIIAlaECV83M800qsAeUkm//rokfd4yAA3qnYU=; b=lNiaOrHMMLg+l07rOGd9DHqC+K
	UENTd80QSN1J2POJuaYCCc8zI4ALaaaBccL+ytkG1MhWSMBG73sgVwJ9yo+7MYASlaFojZC4Eb0FY
	1cslJLl4MYlAlYVjETV7wfrO2PGpgwy0zxoH0kHme1bmJZyJJ0OK62qYeNKwqkAGqrRGPJve7jDK4
	3XaNbiZtBDsChxgM6flP41v3sKFgTclUx3ZD3QPUXYlBMJVCxCkVdQg5qMeWhoXIcEl2qfGGJUQ1Y
	inAx/kBUdTYdny7oeCC/venoEtJTHrlLvrCaAE070XP+hEZBhVLLdmPuF+9fVn8+G3tx5EbCmRSTM
	fiUfEQcQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNy-00000009Yes-3ZVc;
	Tue, 22 Dec 2026 03:17:59 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 30/45] maple_tree: fix error handling and range restore in mas_preallocate()
Date: Mon, 21 Dec 2026 22:16:22 -0500
Message-ID: <20261222031645.121343-31-liam@infradead.org>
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

Return early from mas_wr_prealloc_setup() on ma_error instead of letting
later paths dereference the error pointer, and restore mas->index/mas->last
when mas_preallocate() fails with -ENOMEM after mas_wr_extend_null().

Fixes: 5d659bbb52a2 ("maple_tree: introduce mas_wr_store_type()")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 44 +++++++++++++++++++++++++++-----------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index e20a6d2b53bfe..2796e41a3b899 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3628,17 +3628,10 @@ static inline void mas_wr_prealloc_setup(struct ma_wr_state *wr_mas)
 		if (mas_is_start(mas))
 			goto set_content;
 
-		if (unlikely(mas_is_paused(mas)))
-			goto reset;
+		if (unlikely(mas_is_err(mas)))
+			return;
 
-		if (unlikely(mas_is_none(mas)))
-			goto reset;
-
-		if (unlikely(mas_is_overflow(mas)))
-			goto reset;
-
-		if (unlikely(mas_is_underflow(mas)))
-			goto reset;
+		goto reset;
 	}
 
 	/*
@@ -3794,14 +3787,21 @@ static inline enum store_type mas_wr_store_type(struct ma_wr_state *wr_mas)
 static inline void mas_wr_preallocate(struct ma_wr_state *wr_mas, void *entry)
 {
 	struct ma_state *mas = wr_mas->mas;
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 
 	mas_wr_prealloc_setup(wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return;
+
 	mas->store_type = mas_wr_store_type(wr_mas);
 	mas_prealloc_calc(wr_mas, entry);
 	if (!mas->node_request)
 		return;
 
 	mas_alloc_nodes(mas, GFP_NOWAIT);
+	if (unlikely(mas_is_err(mas)) && !entry)
+		__mas_set_range(mas, index, last);
 }
 
 /**
@@ -5005,6 +5005,8 @@ static inline void mte_destroy_walk(struct maple_enode *enode,
  */
 void *mas_store(struct ma_state *mas, void *entry)
 {
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 
 	mas_may_init_lock_check(mas);
@@ -5028,6 +5030,9 @@ void *mas_store(struct ma_state *mas, void *entry)
 	 * overwrite multiple entries within a self-balancing B-Tree.
 	 */
 	mas_wr_prealloc_setup(&wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return NULL;
+
 	mas->store_type = mas_wr_store_type(&wr_mas);
 	if (mas->mas_flags & MA_STATE_PREALLOC) {
 		mas_wr_store_entry(&wr_mas);
@@ -5040,8 +5045,11 @@ void *mas_store(struct ma_state *mas, void *entry)
 		goto store;
 
 	mas_alloc_nodes(mas, GFP_NOWAIT);
-	if (mas_is_err(mas))
+	if (mas_is_err(mas)) {
+		if (!entry)
+			__mas_set_range(mas, index, last);
 		return NULL;
+	}
 
 store:
 	mas_wr_store_entry(&wr_mas);
@@ -5061,19 +5069,14 @@ EXPORT_SYMBOL_GPL(mas_store);
  */
 int mas_store_gfp(struct ma_state *mas, void *entry, gfp_t gfp)
 {
-	unsigned long index = mas->index;
-	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 	int ret = 0;
 
 	mas_may_init_lock_check(mas);
 retry:
 	mas_wr_preallocate(&wr_mas, entry);
-	if (unlikely(mas_nomem(mas, gfp))) {
-		if (!entry)
-			__mas_set_range(mas, index, last);
+	if (unlikely(mas_nomem(mas, gfp)))
 		goto retry;
-	}
 
 	if (mas_is_err(mas)) {
 		ret = xa_err(mas->node);
@@ -5128,10 +5131,15 @@ EXPORT_SYMBOL_GPL(mas_store_prealloc);
  */
 int mas_preallocate(struct ma_state *mas, void *entry, gfp_t gfp)
 {
+	unsigned long index = mas->index;
+	unsigned long last = mas->last;
 	MA_WR_STATE(wr_mas, mas, entry);
 
 	mas_may_init_lock_check(mas);
 	mas_wr_prealloc_setup(&wr_mas);
+	if (unlikely(mas_is_err(mas)))
+		return xa_err(mas->node);
+
 	mas->store_type = mas_wr_store_type(&wr_mas);
 	mas_prealloc_calc(&wr_mas, entry);
 	if (!mas->node_request)
@@ -5145,6 +5153,8 @@ int mas_preallocate(struct ma_state *mas, void *entry, gfp_t gfp)
 		mas->node_request = 0;
 		mas_destroy(mas);
 		mas_reset(mas);
+		if (!entry)
+			__mas_set_range(mas, index, last);
 		return ret;
 	}
 
-- 
2.47.3

