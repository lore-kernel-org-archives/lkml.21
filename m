Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909439;
	b=dsd0tTD6bbsgIP3yRi92AYnY9XO7SJZ6HDDH9c1ffDyujxaLOj5a3xNxyfrSguRzkSvk
	 wjF6xZQnu59EJ5kMiDBwIi/W0SVU0ohsO311r62N7+zeztoR/lB60VgNdNfPwEsPIkDCb
	 UHydIppKQLjEWclaO1UNpGAJinLMoz5sab4UHov/BxMA5o6iu7t7P4179ghc+iPXus+V+
	 LdB0W+upOMkO4JToKaWvJC1DqzjXyYezNGMkZP15Hp6P2GU7KmWTisPWuvCSVcmZOfUtm
	 OL/GF0HJYtGjJiThFMkuB7tjs9bBGKZR22IC/AvjJuWhopoad/keK8WPK3twVsfO4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909439;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q417axjuaEU2be8jP5WK2O6vQDVWEhhf6GBu/G006FU=;
	b=JA1Le4hUR8Fk2k/3aZlkF509teVh4r0qZ8oNhM5D4c/ZAxyGMBDbG0wvFcgrsWVBKYiL
	 PdZ3ept5eRcpyvfZjA/AvIV6SfAjpQp2KGkTz1z6elwA1mizmeKACqd6jtrEh1bQ+lIMY
	 O+yTlEfV0xn52ShvQfqz5BW9nlAnMoMOHSKV7L4qAr6732/Pfo6pVi1wvFxgfLtEq9Y+5
	 FK/AolZf5MzYd1JYFwKzwT9xRZwu7zi79JR/UxmRnsNfrxWZcWPImXK1OVs3HaSSqj1jZ
	 jRJF4BC1qr8TWYVodtXUfzkpYEUGOEAWqEVhNNtbepUf0OG2ZtZllmqvk6sFMRwJYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PbfWCcga;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF98606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF98606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PbfWCcga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Q417axjuaEU2be8jP5WK2O6vQDVWEhhf6GBu/G006FU=; b=PbfWCcgapJEPQyk8/5jiLQ+wmW
	GMnFSUPMXVsRp/lEa3DaGBJOy4e7faAK6xEQrvNdv26lboblK+EVoZJd6ABYPK6m2d89iRHE8v6U6
	D6I7rK7IqGuzVQEND85AhEMomK21CUjYgRDGrEuXlsll/56kmPHHI5gmKyocG8glS9tuJnMCBHJk2
	uwSmriyEwmXXGyhi9kMlZm6NjYNqmcbAUnR4r8Rb/46tAS7ogodhDg8MJPXuObz9RyMNeZAQxZrb+
	nLUMCfZb9sYHgLc4Zr6w9pShkPiOqmsg4o302T11fA8s63dYsZikzD9ViVYHoLmlncH5BmNhz5Ogs
	XokDzx+w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNI-00000009YNQ-2XVs;
	Tue, 22 Dec 2026 03:17:16 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: [PATCH 10/45] maple_tree: Fix potential out-of-bounds read
Date: Mon, 21 Dec 2026 22:16:02 -0500
Message-ID: <20261222031645.121343-11-liam@infradead.org>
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

mas_anode_descend() returns with mas_offset == data_end + 1 if there is
no gap found.  There will be a subsequent call as 'last' was not
populated yet.  On the second entry it is possible that data_end will be
pointing to one beyond the slot count (two beyond the pivot count), and
so the index in mas_safe_min() will index one beyond the end of the
pivot array.  This is benign as the pivot arrays are still within the
node structure and the value is never used, since the sanity check kicks
out of the function immediately after the mas_safe_min() call.

To avoid the situation the loop is altered to record the node position
prior to mas_anode_descend() and will no longer be called twice for
failures.

Fixes: 54a611b60590 ("Maple Tree: add new data structure")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index ec3a4e01c8225..0dda9b2e1401c 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4428,8 +4428,8 @@ static inline bool mas_anode_descend(struct ma_state *mas, unsigned long size)
 	slots = ma_slots(node, type);
 	gaps = ma_gaps(node, type);
 	offset = mas->offset;
-	min = mas_safe_min(mas, pivots, offset);
 	data_end = ma_data_end(node, type, pivots, mas->max);
+	min = mas_safe_min(mas, pivots, offset);
 	for (; offset <= data_end; offset++) {
 		pivot = mas_safe_pivot(mas, pivots, offset, type);
 
@@ -4561,7 +4561,7 @@ static inline bool mas_skip_node(struct ma_state *mas)
  */
 static inline void mas_awalk(struct ma_state *mas, unsigned long size)
 {
-	struct maple_enode *last = NULL;
+	struct maple_enode *last;
 
 	/*
 	 * There are 4 options:
@@ -4570,12 +4570,14 @@ static inline void mas_awalk(struct ma_state *mas, unsigned long size)
 	 * no gap found. (return, error == -EBUSY)
 	 * found the gap. (return)
 	 */
-	while (!mas_is_err(mas) && !mas_anode_descend(mas, size)) {
+	do {
+		last = mas->node;
+		if (mas_anode_descend(mas, size))
+			return;
+
 		if (last == mas->node)
 			mas_skip_node(mas);
-		else
-			last = mas->node;
-	}
+	} while (!mas_is_err(mas));
 }
 
 /*
-- 
2.47.3

