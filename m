Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909488;
	b=jlpu0mPaZLvbwMV0U1LBe5fH/hZbVgJE5jusT2zxXMj7Ke4cCKcmZWdumopSMvfpLuZY
	 r4O7HtT9mrMNgLwpB4Fz0ACCTx5dNVvNQnUlN+j25wWVB6Pn/g/MriUfkCv7LtAztB7j/
	 bs8pjB2BivGSemzyCTGGkv/a5b5hPXgsmz0zlaL8TyYHtUZzSPJA7mMDagws11lrVDN/c
	 XWCJOMvlYdTK/b+RoRldB73CoDqd0cvB+ATpE9nOc5NBW7CwtSr7l88ZO+xgGWmdE2CYj
	 7kT9LXkma/XcMyFCwx0XtIIhwWW6ARuRkEro05jI9xOEFE401cjcD+Qw5md10wnyZiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909488;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7jSf2iSJ0UeDgkAFH/uliITWKqs+c1PoybPz5+Ps4I4=;
	b=J+9pvE8plqKA6TaYUV46DGSfFMatv4vzcoyemfwxxVToJCe4QS+enFK/FhNlQVVHOZHW
	 iybqa3iMcwgmna4iOxNAtfkqrjEsTalqf6FAvpIZxRqORfO718+23dOjyZionMpFJeHyi
	 mxXc7Z2bglTGcvbJ53ASOFq5xPjVQrIQ7Wnn8Yzt9QUVoOTleFB3r0MiNSHtnA9qSosF/
	 YFpfZUgVWD8SYdcmcTefZJ3iC4Nh6dY/B9Sffbvd1RkY8UTx5QTwKqN08EDT88+62cn8r
	 i2a3ncaJc4wrKyGUkTQHpHa9KB7rHOHX1NweC4+O5OrPdZ+6B0vyJ8XOQzArXpvdQtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="aAqV/6zF";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C9660A3826
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C9660A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAqV/6zF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=7jSf2iSJ0UeDgkAFH/uliITWKqs+c1PoybPz5+Ps4I4=; b=aAqV/6zFVzItz9C3x4IR6rtZpr
	1OB/p3qLT2Id8RHc/bmtNC98zjqmv5dohoeErDQqnnE93ElOQvAjJ9vCdp/fT6LVlD2a0yjVjzYPs
	8OUCvQ1SMuS1UiDIHgM4ahCcmQfjy3wbrUitHrzKhhi1LkwQJl931Opip6SDuNihn7LYF+fYNup8B
	3uoDcRp7iCs/7q1iDHR894rdjQiOfvysKXf9/cSDEnP2l9VEQz8oTP7C6HXFCHQ/yr4ToBJHwa1tN
	NOCmGjs8UvPHgYTDeyhpSxMwlXNsyS2V37cS3ASwDpXxo9N/ohyK8CB5/YbTIA0eZ2IZjQIh2eEu1
	nudlx4rQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqO7-00000009Yii-22bj;
	Tue, 22 Dec 2026 03:18:07 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 34/45] maple_tree: fix root rereads and min bounds in reverse setup
Date: Mon, 21 Dec 2026 22:16:26 -0500
Message-ID: <20261222031645.121343-35-liam@infradead.org>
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

When mas_walk() walks above a scalar root entry (0) or sees an empty tree
(in mas_find_rev_setup()), reverse setup re-reads mas_root(mas) after the
walk while ignoring @min > 0.  Under RCU, a concurrent writer expanding the
tree from empty or a scalar root into a node between mas_walk() and the
second read makes mas_root() return an encoded maple_enode pointer as the
entry, and leaves an empty tree marked ma_root in mas_find_rev_setup().

Add mas_rev_root_ptr() to underflow immediately when @min > 0, and
otherwise walk index 0 from ma_start instead of rereading the root
pointer directly.  Keep ma_none on empty trees when !mas->index.

Fixes: 39193685d585 ("maple_tree: try harder to keep active node with mas_prev()")
Fixes: 9a40d45c1f2c ("maple_tree: remove mas_searchable()")
Reported-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/20261212150825.178168-1-malhyuk97@gmail.com
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 42 +++++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index a2b30201ea877..965089267babf 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -5323,6 +5323,22 @@ void *mt_next(struct maple_tree *mt, unsigned long index, unsigned long max)
 }
 EXPORT_SYMBOL_GPL(mt_next);
 
+static inline void mas_rev_root_ptr(struct ma_state *mas, unsigned long min,
+				    void **entry)
+{
+	if (min) {
+		mas->status = ma_underflow;
+		*entry = NULL;
+		return;
+	}
+
+	mas->index = mas->last = 0;
+	mas->status = ma_start;
+	*entry = mas_walk(mas);
+	if (!*entry && mas_is_active(mas))
+		mas->status = ma_underflow;
+}
+
 static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry)
 {
 	if (unlikely(mas->index <= min)) {
@@ -5365,19 +5381,13 @@ static bool mas_prev_setup(struct ma_state *mas, unsigned long min, void **entry
 			mas->status = ma_none;
 			return true;
 		}
-		mas->index = mas->last = 0;
-		*entry = mas_root(mas);
+		mas_rev_root_ptr(mas, min, entry);
 		return true;
 	}
 
 	if (mas_is_none(mas)) {
-		if (mas->index) {
-			/* Walked to out-of-range pointer? */
-			mas->index = mas->last = 0;
-			mas->status = ma_root;
-			*entry = mas_root(mas);
-			return true;
-		}
+		if (mas->index)
+			mas_rev_root_ptr(mas, min, entry);
 		return true;
 	}
 
@@ -5684,13 +5694,15 @@ static bool mas_find_rev_setup(struct ma_state *mas, unsigned long min,
 
 	if (unlikely(mas_is_none(mas))) {
 		/*
-		 * Walked to the location, and there was nothing so the previous
-		 * location is 0.
+		 * Walked past the scalar root entry: return it if 0 >= @min,
+		 * otherwise underflow or stay ma_none if the tree is empty.
 		 */
-		mas->last = mas->index = 0;
-		mas->status = ma_root;
-		*entry = mas_root(mas);
-		return true;
+		if (mas->index) {
+			mas_rev_root_ptr(mas, min, entry);
+			return true;
+		}
+
+		goto none;
 	}
 
 active:
-- 
2.47.3

