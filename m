Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909477;
	b=zDI81CUEym+ioB4ip7lCYwsF4MrPKQ8rkD+Zuh4oIpxEVFzGBEuf1qihi1ueys53PF9q
	 cQFHq1DHB6CVLrJ+nGGGH83HprjACy5jKmNPM7pdS7Ovv+lGd5QAXD7TOQcR1QkR4ffbL
	 d5jVkdXEprqHRtM4ZLJQnQ3yww1c6D4WfkPO55wUecbCb2OGg7/RfUhV/Ea6z77Xn7SQu
	 /4iS/Sd33Ybk3Bw0RKS8Q8WPE8RxmKaocp8N19Y/SrZSAy4xe78nJwfZ2AYxF0IE5Pd3q
	 iPSSlr08//4qOoSl9CkG9aU2QkvszIIZzmkugUFLtmVLrNaTzejeqWr/Lb5MBduIROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909477;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4glCNVn5nDnQjzTEk9o0Xzv45oyWydijkzkp1IX52uA=;
	b=W2THbo+VqPZTvOcbg3p6FX50Vo1J6jw9n9iu2IAb837vNCmo2hxqzapD+Rcr8ykSxX9M
	 pKGV6S7NQYZEcsUPsVTnmH8fbymfBt1j8QbEaTJqYpqLzAc3b4NTpnAMsTiG5JyN6BDYW
	 n7GuW0lFU+nEFV4QCyHX+IxyAOc+Guh5QPJfUKCGQiQ3LvxAu5Iyf9Nf24Fuc3+D42Mku
	 tuMPJ+Tw3jZmtLC+WKr+tXjVCRsZRiJXnhMDXb5Iu9qjs4hjGBkv+ky+g34rVwCEiK4s6
	 Zpb/7RSGTVT8IIkE3qqGYM2ecwLFwKmXU2O5WPy+Dlnc5//Y4iL/adfA4HD0jDpe9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Il5P7wtV;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A96160A2619
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A96160A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Il5P7wtV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4glCNVn5nDnQjzTEk9o0Xzv45oyWydijkzkp1IX52uA=; b=Il5P7wtVqKTLlhvG/BSpjtUPXL
	Lrp0xQhjEVST0/KuVdiVWilb6cgXHOpqbQeVT64m3QY+mXzakSSlNJFg/d7EboblyH/Q0jDWQrGYI
	NvcMAYdXq7D7eYCw5KasZWYmTeA5UhD/uBOSQfpz9pPW+oM3A1qbwjkUkMa6Tcc+7D5b8hTFdibFm
	A/lfUf0UzD3BFsezIO25AFsQTTkk/rSbiMZi3faaOx3JAH2NfPeT36/5/6E4ORxaFbUaROq0HYq4z
	BZWV6Lz6okfQtP5/oRs2fWPLJ65zdHNm65G3B+GL0+cF0VQxjUyud05Ifc1Ojuv4CMl+jAJhEhHel
	HkDMcp5A==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNw-00000009YeB-2sLB;
	Tue, 22 Dec 2026 03:17:56 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Sidhartha Kumar <sidhartha.kumar@oracle.com>
Subject: [PATCH 29/45] maple_tree: check existing entries on wr_new_root in mas_insert()
Date: Mon, 21 Dec 2026 22:16:21 -0500
Message-ID: <20261222031645.121343-30-liam@infradead.org>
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

Remove the wr_new_root exception in mas_insert() so inserting over an
already populated height-1 tree returns -EEXIST instead of overwriting.

Fixes: 1fd7c4f3228e ("maple_tree: convert mas_insert() to preallocate nodes")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 4b4ee97d642a5..e20a6d2b53bfe 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -3843,7 +3843,7 @@ static inline void *mas_insert(struct ma_state *mas, void *entry)
 		goto exists;
 
 	/* At this point, we are at the leaf node that needs to be altered. */
-	if (mas->store_type != wr_new_root && mas->store_type != wr_store_root) {
+	if (mas->store_type != wr_store_root) {
 		wr_mas.offset_end = mas->offset;
 		wr_mas.end_piv = wr_mas.r_max;
 
-- 
2.47.3

