Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909456;
	b=Hf7lY9Y55BgDdSUrL7euTyHOZODsoADoxvxhz/jl36qCELjojJcrrTPZie2JJbgaamzi
	 X9KVhgWw0c34WaIbbIaZM//mwv/RS+iTOQK1Wb2IB3vUu+f7pUxnUlqKvd13lQDCy80qJ
	 wBLKI2PIjHTz9rjd7H9TyHuYGvnPR71VMNXP33PTa+byWrG+ImKb5kpJSfrj9d6Fjoc9N
	 ggHo7wER+WLiA4/dre+YnVihS6TkakhF8tPBgI5xfb8bWdq1f2QjOO0gUbdXz2+/4FFVU
	 VXs0Mnlz4tMoLQolbMj2x2p9pG6ZRnHDQIIo83lcgla1/nI13ioeWOJCxKwSoTcPoCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZDY8b3A1oL5bfQZ2uKzWfxZZoYMamXUThZll67AyKiQ=;
	b=0FjJDhVfsfrS7VPI2QUXD1urrXlcDAiQ+LiFyLGuEVTRoM0ugqkJGThA+JY0g/2wWUzd
	 LKfJlv+HMqoPz8ljco02xf+c5sERfpbu+Ar1ngiOqTNs2k4DJ9Lo/cVugsnZDusAdi6hv
	 Vkm4gbXTiPXYCXjIr2VE5WVj4veC7gVW20Xc30lQRYQN0Kr8ZQ2Nv2Aj/cXLmzDg1igXX
	 ucHJTHOs3015qKD0troiOW/fGGvb6Qhx+vxhkq6DAqhYhKZ1O9Gz6RNT6BpdtYmEHUtt5
	 XW+oqBu74l0/QkxME0d0nKgC2VjlmWwT2jWIwmKYLIK+w8cLle1bZPeYg69Actb4yAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=enRVIEBL;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647E4606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647E4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=enRVIEBL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=ZDY8b3A1oL5bfQZ2uKzWfxZZoYMamXUThZll67AyKiQ=; b=enRVIEBLPHRRFFB8YRCaJWdhBu
	wsiIX6cWSApFttG5HAdUr4lT3Q+R0iXJcad/+igojCSO1tmbj3a45rWSV22UfGj+yQ32ot0G4avav
	yActtz1FlwxGJdwyivm1ZtkW0wrmyyfPgA/NaT+MDum50/oH054nag1Se8h1hqHUAe02v4j87BD87
	Frf+sg50rf38m26XAyTZSFZxsvMrIq4pGWFGs2qQWfeGwbe1lZVNZR3SM49NOHKtW5XAv3j096bTP
	eMGK8hPDU1GJzXpmXkBVdEbgpkdMhu98CX/zcBHrXW6xVqccxkgCDPvg4SA3mJ+5XLSx//sb45grP
	MYbUOHZQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNb-00000009YVO-3atX;
	Tue, 22 Dec 2026 03:17:36 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 19/45] maple_tree: empty tree when NULL store covers whole root leaf
Date: Mon, 21 Dec 2026 22:16:11 -0500
Message-ID: <20261222031645.121343-20-liam@infradead.org>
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

Erasing a single entry covering [0, ULONG_MAX] in a root leaf matches
wr_exact_fit in mas_wr_store_type(), writing NULL into slot 0 instead of
resetting mt->ma_root to NULL.  mtree_empty() then returns false and
mas_empty_area() over [0, ULONG_MAX] returns -EBUSY.

Check mas_is_whole_tree() in the NULL branch of wr_exact_fit so it drops to
wr_new_root, and skip preallocating a node when wr_new_root stores NULL.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 91c71178f140d..4ed86af88f0cb 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3045,6 +3045,11 @@ static inline void *mtree_lookup_walk(struct ma_state *mas)
 	return NULL;
 }
 
+static inline bool mas_is_whole_tree(const struct ma_state *mas)
+{
+	return !mas->index && mas->last == ULONG_MAX;
+}
+
 static void mte_destroy_walk(struct maple_enode *, struct maple_tree *);
 /*
  * mas_new_root() - Create a new root node that only contains the entry passed
@@ -3062,7 +3067,7 @@ static inline void mas_new_root(struct ma_state *mas, void *entry)
 	void __rcu **slots;
 	unsigned long *pivots;
 
-	WARN_ON_ONCE(mas->index || mas->last != ULONG_MAX);
+	WARN_ON_ONCE(!mas_is_whole_tree(mas));
 
 	if (!entry) {
 		mt_set_height(mas->tree, 0);
@@ -3118,7 +3123,7 @@ static void mas_wr_spanning_store(struct ma_wr_state *wr_mas)
 	mas = wr_mas->mas;
 	trace_ma_op(TP_FCT, mas);
 
-	if (unlikely(!mas->index && mas->last == ULONG_MAX))
+	if (unlikely(mas_is_whole_tree(mas)))
 		return mas_new_root(mas, wr_mas->entry);
 	/*
 	 * Node rebalancing may occur due to this store, so there may be three new
@@ -3696,7 +3701,7 @@ static inline void mas_prealloc_calc(struct ma_wr_state *wr_mas, void *entry)
 		ret = mt_in_rcu(mas->tree) ? 1 : 0;
 		break;
 	case wr_new_root:
-		ret = 1;
+		ret = entry ? 1 : 0;
 		break;
 	case wr_store_root:
 		if (likely((mas->last != 0) || (mas->index != 0)))
@@ -3736,13 +3741,16 @@ static inline enum store_type mas_wr_store_type(struct ma_wr_state *wr_mas)
 
 	/* At this point, we are at the leaf node that needs to be altered. */
 	mas_wr_end_piv(wr_mas);
-	if (!wr_mas->entry)
+	if (!wr_mas->entry) {
 		mas_wr_extend_null(wr_mas);
+		if (unlikely(mas_is_whole_tree(mas)))
+			return wr_new_root;
+	}
 
 	if ((wr_mas->r_min == mas->index) && (wr_mas->r_max == mas->last))
 		return wr_exact_fit;
 
-	if (unlikely(!mas->index && mas->last == ULONG_MAX))
+	if (unlikely(mas_is_whole_tree(mas)))
 		return wr_new_root;
 
 	new_end = mas_wr_new_end(wr_mas);
-- 
2.47.3

