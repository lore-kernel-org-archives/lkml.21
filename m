Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909461;
	b=HtQF4D1rvtEMOK4IwVUQH+3xquv05u/RKa2LVuURPowbEKmQXOaRkFB06JJ9CdPVY+1N
	 TYxmnywobQd4HWChtwhxfy3jtJsdNrJLt9Qfs/Nb5lIn7dfoFF82nz8+S3C1M5eULgl9S
	 bD3LIAoe08PzHk5jDf4ByxaJyoWJmw/e8QgtZCAAAMFh4HJaoVV1wh/YBADIQWl24WI8D
	 jtGzb2zBc8o5zoNJfKRAzAFrHpsbni+SNLI3tdcyCLUPBB/ndlbfsyoHXR+7Nk+1vqktD
	 JB7dpQ6GnkocSBhpiF+/i6JcyPQyL1vNIAweFzxDB+ZshiHaxl9ta5/mwKRSCWm2Sog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909461;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KnKu1FyQMuQ/qwYAhGvh1ZFexpqNuaB0bmbKk1wXX4=;
	b=O8cki+VIAQqWF2vGbxu/hh+ctePGyY693+0a1g3ivv+11GtebVDy6vQ0IrV5AHckBi36
	 KE57GF3rLYh9Cy7quS1WjynKKQkvzk7HZVeGz6E2GAIjVv9tLTzEpGUErKQTyViOlJrAK
	 b49L0jaF2+Le+9BygRWJzbkjEBLSf+VShERC1tGBQBzy0rruHaqGQxe+ffwJ0YkN8kFiy
	 9ieZAK/YaCN+tJ0RXWCBRitmyJcbIsB6kQYdySbCrCXE2mD+Mp6ZjCsSdsOMMQ0RcXu56
	 k79bnHbmRZu3R2gv8PWGK1vrknQ1GQfmplhhiQo6Vzpl9gvXV4axFzAZjn9IuDiMzDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AoCrUkqM;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37EB606A690
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37EB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AoCrUkqM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=5KnKu1FyQMuQ/qwYAhGvh1ZFexpqNuaB0bmbKk1wXX4=; b=AoCrUkqMB89et6ikl1lv5c4YzI
	1f7ZZM0qApExefzWG/gegzgSqkREN0W2VncSKUnG9qqCFg5YUmDNyHyjTgKvxfv6X8z3IBGp460tv
	ypEA+ybTDH+5xQO6jREdNi9nkEJ4Y2rTgZRwptS/zN9qKD1k1TpFBfvfEPeY2nvOBYUna7KiNnucc
	f4UzA8d1g93LXxFC9YeiP4DzHmDv4K/jFpg5dufLaaloWFG2rbtiqMVAmZadxTJhyKQmVzFRAKx5d
	Q7S0oQa5cx4zdMkm/Rr0OOFBqjdfMQ1CquGY33dBmAhHOTXF2eTa47vBhJ20V3vFPoNJ0NntxyI7q
	6E1qAXPQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNg-00000009YXh-07b9;
	Tue, 22 Dec 2026 03:17:40 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 21/45] maple_tree: validate and rewind active state in mas_empty_area*()
Date: Mon, 21 Dec 2026 22:16:13 -0500
Message-ID: <20261222031645.121343-22-liam@infradead.org>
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

mas_empty_area() and mas_empty_area_rev() assumed any non-ma_start state
was active on a leaf holding the search window and moving monotonically.
Non-active states, windows outside [mas->min, mas->max], or rewinds within
the same leaf skipped slots or walked out of bounds.  In particular,
mas_empty_area_rev() stepped offset back by two instead of one, missing the
slot immediately below offset.

Filter pre-existing errors and reset non-active or out-of-node states in
mas_empty_area_check(), and rewind to slot 0 or mas_data_end() when moving
backwards within a leaf.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 65 ++++++++++++++++++++++++++++++++----------------
 1 file changed, 43 insertions(+), 22 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4ed86af88f0cb..19c2012238217 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4372,6 +4372,9 @@ static bool mas_rev_awalk(struct ma_state *mas, unsigned long size,
 		return true;
 	}
 
+	if (mas->last < mas->min)
+		goto ascend;
+
 	pivots = ma_pivots(node, type);
 	slots = ma_slots(node, type);
 	gaps = ma_gaps(node, type);
@@ -4644,6 +4647,21 @@ static inline int mas_sparse_area(struct ma_state *mas, unsigned long min,
 	return 0;
 }
 
+static inline int mas_empty_area_check(struct ma_state *mas, unsigned long min,
+				       unsigned long max, unsigned long size)
+{
+	if (min > max)
+		return -EINVAL;
+
+	if (size == 0 || max - min < size - 1)
+		return -EINVAL;
+
+	if (mas_is_err(mas))
+		return xa_err(mas->node);
+
+	return 0;
+}
+
 /*
  * mas_empty_area() - Get the lowest address within the range that is
  * sufficient for the size requested.
@@ -4659,20 +4677,21 @@ int mas_empty_area(struct ma_state *mas, unsigned long min,
 	unsigned long *pivots;
 	enum maple_type mt;
 	struct maple_node *node;
+	int ret;
 
-	if (min > max)
-		return -EINVAL;
+	ret = mas_empty_area_check(mas, min, max, size);
+	if (ret)
+		return ret;
 
-	if (size == 0 || max - min < size - 1)
-		return -EINVAL;
-
-	/* Continue from the node of the last result, two slots back. */
-	if (mas_is_start(mas))
+	/* Continue from an active node covering @min, two slots back. */
+	if (!mas_is_active(mas) || min < mas->min) {
+		mas_reset(mas);
 		mas_start(mas);
-	else if (mas->offset >= 2)
-		mas->offset -= 2;
-	else
+	} else if (min < mas->index || mas->offset < 2) {
 		mas->offset = 0;
+	} else {
+		mas->offset -= 2;
+	}
 
 	/* Empty set */
 	if (mas_is_none(mas) || mas_is_ptr(mas))
@@ -4710,26 +4729,28 @@ EXPORT_SYMBOL_GPL(mas_empty_area);
 int mas_empty_area_rev(struct ma_state *mas, unsigned long min,
 		unsigned long max, unsigned long size)
 {
-	struct maple_enode *last = mas->node;
+	struct maple_enode *last;
+	bool fresh;
+	int ret;
 
-	if (min > max)
-		return -EINVAL;
+	ret = mas_empty_area_check(mas, min, max, size);
+	if (ret)
+		return ret;
 
-	if (size == 0 || max - min < size - 1)
-		return -EINVAL;
-
-	if (mas_is_start(mas))
+	fresh = !mas_is_active(mas) || max > mas->max;
+	if (fresh) {
+		mas_reset(mas);
 		mas_start(mas);
-	else if ((mas->offset < 2) && (!mas_rewind_node(mas)))
-		return -EBUSY;
+	}
 
 	if (unlikely(mas_is_none(mas) || mas_is_ptr(mas)))
 		return mas_sparse_area(mas, min, max, size, false);
-	else if (mas->offset >= 2)
-		mas->offset -= 2;
-	else
+
+	if (fresh || max > mas->last)
 		mas->offset = mas_data_end(mas);
 
+	last = mas->node;
+
 
 	/* The start of the window can only be within these values. */
 	mas->index = min;
-- 
2.47.3

