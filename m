Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909445;
	b=TxtYd/8k4B/gCubOEQ5fjCvImohuLLtsnlIhn5FSj3HstF5rS6xo4/T3shA1U6DYsKFK
	 0F4QzP4N+xP57hb51XB+76YG1KQs6m5rqi9LGZ9uuToPs1HdTzIn67G8gErxVBS+P7FMi
	 6yMhSziAS636Eu8220++60tx4dH6zHmhOcs/GlQNWQB7lDmiJp2wxCe1sBUgbrRnhwFzt
	 8hzCa+awISgg5CikaAIJRi8DoMlXfmpfaMJX3ZTr2xXacC4+wpv6TmAMMvawCuTVqEFaa
	 O+a9XCo1bvZwRQgYrMxbHHU4L3VWfFodoCprG4d3VaTc7PTVlHP2POKyiHn06XOx25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909445;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NJ4U3OmSFGmqleZTOS5LXT5uVmizwZRNUEqLBqkKu/4=;
	b=rlPmwmh06piNkCVA7Lm3ZpgnYlgFN9IWFwVXzkpfImtdCQT4SLInqDhogCPVVWPn3rby
	 b9Ma160x+Yy+HNcMjiHNh38pvrQIvd5KtD+VzSdIarHFaBw6eVHWDDNp0aSYths9YNjrR
	 W7278VOuH4jStrUVG7vbkW1f8xA7uE35edbMFKm5hHDzFsK0jMlsCCicDLTZJdhFt+hYi
	 Sn+vcsoYU3caHviOA6tSfTMhlvN4WDQQaiIXsfMhZKwtloqVISw410r/qFDDcab3Kowgm
	 2RByLZNlMDmPX+ZKvFaBed6PuxdrZBh3h5pC503YJsYEpvYI2lMY81kAZKEOqwvsjSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ioxiMsCs;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD68606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD68606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ioxiMsCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=NJ4U3OmSFGmqleZTOS5LXT5uVmizwZRNUEqLBqkKu/4=; b=ioxiMsCs9HBRkdEi6M+ttVrLr/
	fJjGX0Qz/8voZNM74xtJsIzV99B4Ha3Dg9D3Wmoh0p0oTDueQNqMC753Ywf8VAu3q7SEWkYoczJd/
	bOjf4lPbLPMBF4kV6o3uDM5xhyoWPUArFVUKW8qjMJan/1Kf0VgF1kP9q9m9J5BdKErsI0Qr4y0ag
	A5DUzcKTBhrCu7lkNQ0MsYMOfQhp7lgdlttYVg1psHc40hZgytyiSqcX/YJDLywBN01roxAedbAmR
	Q3lKM4Jh3TJYhRzBLAQxMHe6dpXhasGRk04JkU1DU/9KuC4R9C2I6zWsVa79bug28hfRDrXRCP5Kf
	UkYAmI7w==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNQ-00000009YQo-3AkD;
	Tue, 22 Dec 2026 03:17:24 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alexander Potapenko <glider@google.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 14/45] maple_tree: Fix off-by-one in node_finalise() metadata loop
Date: Mon, 21 Dec 2026 22:16:06 -0500
Message-ID: <20261222031645.121343-15-liam@infradead.org>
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

The metadata loop currently goes one beyond the slots, reading the
metadata itself as a potential slot for the max gap.  Currently the node
is zeroed and so it is never selected as the max gap, so the issue is
benign in the current implementation.

Updating the documentation for the function to avoid confusion.

Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
Reported-by: Alexander Potapenko <glider@google.com>
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index d5176522f8583..e93b974f9a9e6 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2000,7 +2000,7 @@ unsigned long node_copy(struct ma_state *mas, struct maple_node *src,
  * node_finalise() - Zero out unused area and populate metadata
  * @node: The maple node
  * @mt: The maple node type
- * @end: The end of the used area
+ * @end: the first offset that is not used.
  */
 static inline
 void node_finalise(struct maple_node *node, enum maple_type mt,
@@ -2028,7 +2028,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
 		unsigned long max_gap;
 
 		max_gap = 0;
-		for (int i = 0; i <= end; i++)
+		for (int i = 0; i < end; i++)
 			if (gaps[i] > max_gap) {
 				gap_slot = i;
 				max_gap = gaps[i];
-- 
2.47.3

