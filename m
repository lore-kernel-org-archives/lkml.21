Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909423;
	b=29OUKhHT1dKY1RGJnDNNat187c1E+wr/AG0KQKNSgeADWsWGJSoTgdyMa+tP/V+ZKdT+
	 BbSAoXHvbSfss1wuHU5t6Pbmf7sXf3xk6pxLq+Ie58jJKius5VG5N11BkRUYTqZovhTqL
	 u22h4EDUjhgHvbdhf4gry7cSYilDJQXXUH7ZT0xgACGacgFE5gJljpLgDb9UFiIU3rwkz
	 bVXLDV3Rp8M9gs3rlu/qMCGfJABri1fJvCS0cIC617cBSvwJQZTKZb4XbymW12V0HoCNg
	 RSmJ4fvX+1SospQwUbTnIBkDz0ShF6YAnItsyrtKrLqrM7cDbvNKpez0n7PW9tAA7xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909423;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wel8iAM2046l3o9uFaqvGIVQfA/EYDmjOGMVWEkKbEY=;
	b=hEv+SbJwhYIKqjkPzQR2nBCdhIIDfgbtaQKj3vEryyh/GZS2bemVWTzIw9+mNgmDYE3U
	 PWCn0M9OSr9dKHqmLSAe8Jwwl8ev0o0TKoTbr4/SbKhqeivHCrX3sTHZ1B0a89ISHocyf
	 xGZHq7y7d8A7Y4r+C8fs2gKg6NIniVsUFX56oCcD5nbLF3rbXuXBIRM7G2Dd79oa6wCmF
	 jDn1Qagp/7RqoI6vBwhSv0li/ODmc9hYYj4zReg5wWxf//OX6e/fHoJu2xHrjhOpRUR9d
	 kMfbA3XTiy5pCpewFV90zxDZsNNvd+LKok9R9UpuXwRE17FJBkLEmWfrL+2SNnFM+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwpD2OzG;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB97606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB97606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FwpD2OzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=wel8iAM2046l3o9uFaqvGIVQfA/EYDmjOGMVWEkKbEY=; b=FwpD2OzGAgYYRxOWACOYsi6WiJ
	AAZezpDuUk4vlp6MaurUE2FKS+o3foq62YF5DJPegc46GPlS1CrBmtdCSq7k0lI6S9DSmjJidUih+
	ZQXtetg8m0xtWqM8J9DvGFoP43xSriWQnD5e9GAkmttcQe0E7JixyFWiKbovqNKowL/ZPiwDLWS9D
	PbmEbaQWg0xMAbQG9fNt3j1q5qe8HRnnsaqw2Bl6osRI2P5PQvwD/su6wIKAz5jCutzlMWSN0y+cj
	Y2q8+FYYzJnNFG2i9K/W00hBQ0Z+zUgwArf8gHMg4LxLx/HPqyTWdl+OWthfpbNert/ItabsTqvpo
	A37eobeA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN4-00000009YIh-1XtG;
	Tue, 22 Dec 2026 03:17:02 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 03/45] maple_tree: assert the node size
Date: Mon, 21 Dec 2026 22:15:55 -0500
Message-ID: <20261222031645.121343-4-liam@infradead.org>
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

Every node type must fit in the 256 bytes a node is allocated and aligned
to.  The slot counts are chosen by hand to make it so and nothing checks
them, so a build with the wrong word size, or a count that is off, is
only noticed when something overflows.

Check it in lib/maple_tree.c, so a wrong size fails the build with one
line.  The header cannot hold the check: the 32-bit vdso of a 64-bit
kernel builds it with 4-byte words, and the node is half the size there.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1b40d93..9ef9126d18fbe 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -66,6 +66,8 @@
 
 #define TP_FCT tracepoint_string(__func__)
 
+static_assert(sizeof(struct maple_node) == 256);
+
 /*
  * Kernel pointer hashing renders much of the maple tree dump useless as tagged
  * pointers get hashed to arbitrary values.
-- 
2.47.3

