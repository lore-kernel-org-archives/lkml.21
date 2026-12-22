Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909448;
	b=UY2h92VW3lDYe7Vg1hwPUGls5d/3DDlWPqlIEYYQ0Xxw4TwwfPB1TxK/bTNuv2hR5hib
	 qmT9CKc/lB0FJoSAxBR3s8Y72VvLYqPaX+vYRwprkdqgGQwc33u47rOuAuTPAM+rHJVoP
	 l8ag5rYYm6XrO2tae/igIRPaKnN26qlgFcOKbjTa6ex5aaIYE7xGbz1WduCArhB2UmQ5l
	 E4XGZwBekQd7SkZhlgnOYMv4f0abb2D26Mq0hpBuCVMRz/7wN9MEmeZHXGi8EueGRPvoF
	 JT0lv07+rj0R5d6xa6uIIVo5pqPGRf+py/Ltme5Gd2P7U+eYRcmmELwu8wkHHrZE4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909448;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EpTN4hvslJmhaFq6JHRny0NY4umQOhBNPwiI9Xbx8PM=;
	b=p6drFgD+SF/+1P7kcRwMQX3DI+JAdF6SkU6Dj2y4hBIUYC/EtD5CVJSN+8ek60bFagP4
	 G0oYa3Hsh2QyzaiPMJIgye0mhLsRf5gnmfx/RB6YcwEqKzR2C3FNIkqaPjEZJN7whm/sH
	 2vM6D+nLSC9OZMK6/MXzu151hDgzEnyNXBEW5/5EXBWoQGmZPU7ZhenySN9xtibs2rZV0
	 m6pz6Wm4R63mUMkf1j8sQ0E+B0dD94J0TwCekc9MAgHfgN55hrE8WI6QC+lmIyfQF0QH6
	 36TXCGJIKhy5tfOlo3aYJkcYQ8RfJzvbSG+K57PZ2OeoPqAsgOorNfsviI4NhJpSXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCdM+U3J;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4A66606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4A66606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lCdM+U3J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=EpTN4hvslJmhaFq6JHRny0NY4umQOhBNPwiI9Xbx8PM=; b=lCdM+U3JWalf0eY9laeHt3tLCX
	sV6YFzEbcYswSwYH9tY49bv0U/r7P80wcKlnywohuSEw0yWVmVC6aD6H7oR+tDdH3Grs+ruvxzrNw
	aoW5qrOjN2tIvle1sTFrudXNtz8MLs2SXHzpEad6OpuMUw1kYHaZIN8H4WRUDR1uX0xJesOUlab01
	UXdjPD54Tc4+SjYWw+P29mSDZpr7JlUzKSp/J36164X94seuFXdNh6Sp3BdUBDU/vXYGP2NqSqu+2
	NYdiAoN5vmENxr6p5nf+r54HNW7jcc3P8jGAO4rZbzz1aj3RVm5D420oG7BzSl28B/P5gXYjzWC9Q
	s8kspvWA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNS-00000009YRW-3Eiu;
	Tue, 22 Dec 2026 03:17:27 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 15/45] maple_tree: clear stale write heights when starting a write walk
Date: Mon, 21 Dec 2026 22:16:07 -0500
Message-ID: <20261222031645.121343-16-liam@infradead.org>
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

mas_store_gfp() and mas_erase() reuse the same ma_wr_state across
-ENOMEM retries.  If mas_nomem() drops ma_lock and the tree shape changes
before the retry, stale vacant_height or sufficient_height values can
under-allocate nodes or underflow height deltas.

Add mas_wr_start() and mas_wr_reset() to clear both height fields alongside
mas_start(), and use them in mas_wr_prealloc_setup() and mas_insert().

Fixes: ad88fc17d2da ("maple_tree: use vacant nodes to reduce worst case allocations")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 25 +++++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index e93b974f9a9e6..91c71178f140d 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -1315,6 +1315,27 @@ static inline unsigned char mas_data_end(struct ma_state *mas)
 	return mt_pivots[type];
 }
 
+/*
+ * mas_wr_start() - Sanitize write state heights and start a write walk.
+ * @wr_mas: The maple write state
+ */
+static inline void mas_wr_start(struct ma_wr_state *wr_mas)
+{
+	wr_mas->content = mas_start(wr_mas->mas);
+	wr_mas->sufficient_height = 0;
+	wr_mas->vacant_height = 0;
+}
+
+/*
+ * mas_wr_reset() - Reset @wr_mas->mas to ma_start and sanitize @wr_mas.
+ * @wr_mas: The maple write state
+ */
+static inline void mas_wr_reset(struct ma_wr_state *wr_mas)
+{
+	mas_reset(wr_mas->mas);
+	mas_wr_start(wr_mas);
+}
+
 static inline
 void wr_mas_setup(struct ma_wr_state *wr_mas, struct ma_state *mas)
 {
@@ -3632,7 +3653,7 @@ static inline void mas_wr_prealloc_setup(struct ma_wr_state *wr_mas)
 reset:
 	mas_reset(mas);
 set_content:
-	wr_mas->content = mas_start(mas);
+	mas_wr_start(wr_mas);
 }
 
 /**
@@ -3799,7 +3820,7 @@ static inline void *mas_insert(struct ma_state *mas, void *entry)
 	 * is when inserting at the end of a node (appending).  When done
 	 * carefully, appending can reuse the node in place.
 	 */
-	wr_mas.content = mas_start(mas);
+	mas_wr_start(&wr_mas);
 	if (wr_mas.content)
 		goto exists;
 
-- 
2.47.3

