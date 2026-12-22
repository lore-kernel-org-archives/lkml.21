Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909475;
	b=BxkGxO3y9L6NJcsWq2bMHCL7fzjQtuzvj01/qXgZ+iqz1/XavcWfIsKe3b3jFiYcVqt1
	 LJgpP3bgsG27W3CD66tK2Fx0BMJdioSz0tSbCP5KM7e1sRvfcj4Y6o+jSzwuKGXY9JdSt
	 P85tHjCqh6RgQkirmqeJVENEqzQy4IOQkwMZRXUUQf1sK+EvHDk0DXGVpIs7U6AFHNVVG
	 UskQmfUDLLOqb5Kd79VjIak3+mGz0eWVKn6+oMuV0NokczWFbqgsFunv+5TPHgahubyH1
	 8pYdG9hpfNd+KlMOpXcIF9We+tgm0eGF1tXtHtfg+4beBVvhTiDFsM4EdtXZneylTJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909475;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VvHuQxwgNwae1QlbTE1G0vTC6QG37Xj1ivejjyke0PU=;
	b=k/tQQVI0roJWSkISng7GXyjTiUYbx90x5QobMH8AieG8m1Pvrkum2tdmpwwZXCcv+000
	 eqadyg7jLn/1lDTLNgbrCvdAD+o21OTpWPM2xWSSjyVmqm8O/ST/vfh79b4LCDgAyWcpv
	 nsdDwcClRaXzKiqyN4kxn7gKVevDGQuYN4SHHAMXKD4p2+id/pCkjRMKkVF9uEnAKSqjT
	 Q8CU4Uod+jUzARb6K01YOYYEmClCLJPNl8HuiveUpwR/6GFS24Z0ZjN/bklZCxzMv4Ttd
	 9UOd68EGBFJh1V6CmcRKsThJcZmlKcPKMFkhI9sE1lhCcFIgrQVfnfWyy7nOLDTzxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wt7f1o0;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2290606A6A4
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2290606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1wt7f1o0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=VvHuQxwgNwae1QlbTE1G0vTC6QG37Xj1ivejjyke0PU=; b=1wt7f1o0b20mzzy3jCd5DJqV2h
	8yXst4cRAA0jgfuTBAtedPpi+GoLW3pdCqUKU9eqtbGj5ekC7qA7JeN2ke8Sw21170inCaKZj6BvI
	lf9D50SWGypan+/eJs3cgoqTmYNSbcsxgHNknAkFSmb1ICrNm7shWLSXR4uAk7WQ3432OSxb9BM8b
	GuHGkdzKgpp8WUDeBb4RC7XCAS55g207ML+i1Wc7jpUIfPVzDfT0STJQ2ApAukJVEP6/qGGxnQPi0
	nH43T6iFYP78VfRRk5RhbXETjBKmcgYjVubRoOrPU4QcpIm1qF+praWPzKR5UBUAUSSvGWnLFjE6s
	cGW08cZg==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqNu-00000009YdM-1TSg;
	Tue, 22 Dec 2026 03:17:54 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>
Subject: [PATCH 28/45] maple_tree: drop kernel-doc on mte_dead_walk() and document Return:
Date: Mon, 21 Dec 2026 22:16:20 -0500
Message-ID: <20261222031645.121343-29-liam@infradead.org>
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

mte_dead_walk() is static to lib/maple_tree.c and never returns NULL.
Replace /** with /* so kernel-doc stops exporting it, and add the
Return: line.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 lib/maple_tree.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index 3c4ac73e24003..4b4ee97d642a5 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -4818,12 +4818,14 @@ unsigned char mte_dead_leaves(struct maple_enode *enode, struct maple_tree *mt,
 	return offset;
 }
 
-/**
+/*
  * mte_dead_walk() - Walk down a dead tree to just before the leaves
  * @enode: The maple encoded node
  * @offset: The starting offset
  *
  * Note: This can only be used from the RCU callback context.
+ *
+ * Return: The slots array of the node above the leaves.
  */
 static void __rcu **mte_dead_walk(struct maple_enode **enode, unsigned char offset)
 {
-- 
2.47.3

