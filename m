Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909465;
	b=Bb9ZM8u6X4QcYHJ9D0Dimp/Yk/DBuTdvc3AMZO9daXqBGZF5EOH2k+PavoF9n/LPAnuA
	 s1g35vUpOzmBAySamYJgGhMvdkKcOgww8NE84Gaisw8asikT7Slik9snngY7yit22Jgpt
	 b9lLLxy5jPBYE//4I44Wji/l3c+pPZRaMqjnftnVszwBsJAjPVuaexqXpuTj/Clmj5E0y
	 9vHtJfJjZV9CrbGxKKJEjes9S8UziTG1o7GMbYIPQFNhADN1V5fPJf1PpLMxmUdkUFAtv
	 JEG5VK2ZxQ7wqQqmYuPYRu6dxzYsJ7fc7B/YpVjv6PIZBkV0fm2jkq6U/2r8cVbLYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909465;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cBEtG3Ly5ZHuKD0Rcccks0PehtYYUSxiYviSAEmdrUg=;
	b=QB9tZ4xVp+qUFsyNT1spIW1HXJCM3E3WuNzJqATQwtzPfFD6FWJKjy9SfOHiNEGNPTeL
	 LTYa1RWrAmB4K0rLns4t0OzLceBDQXVDo/hq2PQTFxqkDnedKa2BcRpUWU3U+gTZycaPD
	 yDADv7LOB9oGgdf2FRaBp5Msv9LV1kw8eJxMLe/yamJ2iu2LLG+BSF8zXIqnjQu4TjUHD
	 sedQvBtmQeTYTPwlvMFWEjRzvZv0fjwS/SS0y+RHEM9UNWfZuNYu7dgORIaOSIO5eC78w
	 ARmK5DVzO/W6zuIsS8HqLr80fEN9QinqCd3Xug3WHAtcZvfZlzrYE6kEtW7+X2nEBOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="ph8yG/Gh";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B8B4606A69C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B8B4606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ph8yG/Gh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=cBEtG3Ly5ZHuKD0Rcccks0PehtYYUSxiYviSAEmdrUg=; b=ph8yG/Gh6hOVteO5p3AKw7YT/C
	Gd/tfw7MnmzFmMcGeIvgnMFpVl5WFOE7Cq2de7pWXhW8Ip7P9O6u9bbEhrf4lGr2TAL0X2cVM9J8r
	U8p6mliIL/8Q4eawkFs6elW+PC9aLyCw969w2yvqM392ZS7RawjawAJ6LM+gZRwtHx2U9qKvzQ9Za
	FRzjIzhk+5CNjjllYytH1hO6sJxqVCUGpXSHT/A7ottij+kE3idpK7eVM13OCFbDmfbN3AN9xuQH+
	+hivqJQLWsY60tk/JvQ8oFLH76t3NDziHm5Xhf1uAq3X/HumLIiHQOwgreowVufMIkR+mEKK/Cstf
	MvVo8mpg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNk-00000009YZ2-06QL;
	Tue, 22 Dec 2026 03:17:44 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Peng Zhang <zhangpeng.00@bytedance.com>
Subject: [PATCH 23/45] maple_tree: fix mtree_lock_nested() macro parameter
Date: Mon, 21 Dec 2026 22:16:15 -0500
Message-ID: <20261222031645.121343-24-liam@infradead.org>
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

Use @mt consistently in mtree_lock_nested() instead of @mas.

Fixes: b2472efe4316 ("maple_tree: introduce {mtree,mas}_lock_nested()")
Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 include/linux/maple_tree.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/maple_tree.h b/include/linux/maple_tree.h
index 5fd429e055fd1..f733bbbacada6 100644
--- a/include/linux/maple_tree.h
+++ b/include/linux/maple_tree.h
@@ -303,7 +303,7 @@ struct maple_tree {
 	ASSERT_STATIC_STORAGE(name)
 
 #define mtree_lock(mt)		spin_lock((&(mt)->ma_lock))
-#define mtree_lock_nested(mas, subclass) \
+#define mtree_lock_nested(mt, subclass) \
 		spin_lock_nested((&(mt)->ma_lock), subclass)
 #define mtree_unlock(mt)	spin_unlock((&(mt)->ma_lock))
 
-- 
2.47.3

