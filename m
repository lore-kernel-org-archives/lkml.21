Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358237;
	b=dOp5R17lY+idwUUx7wBkFpwAh8UL50/ctoXTf26OC9b+OvDduacsGG79b/uVMO2SjEnx
	 aR8YKWoT/Brif9ke5YPaazN3m9Z55brpyR3Db5aLR4RLY3goS4IBUT/Qk0lYQFvRUofAG
	 dZS0340IFSDvmMrjRKJs8xJnOB50D1XQV7a7xDtsfAbLMz5kYodihBaqKq3tcgpXUcA0A
	 kdSGhpwigNxU+VRxg1xox2lJhQkYLr074Mz6EogBeyN1g9u4IavIs2mtlLe1EVTmZSyxU
	 tJBySEbVjt2dGyl73GhBcQathLXghRzhoyOLFXiOLqknU0MjGFy2OXtsqXZIiDbGwcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358237;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EVaA7IzKJSTtBdKeUU1H/dKJIgvpYQLBcp3om1OIm5g=;
	b=LGZ71hDtESet4qJ4vSYIe8DavcIDAPkgZtHgdN+NdItxfNViKZVascWXEVBikF5EXBD/
	 8aBylR9ZFrHf24VY8wQZi7gAhvQ1h3Wb3ZychkZQDLGtEiM66+t5tgDT7stuzVlTVGhTt
	 8tGc5AGRl0GJmy/Dmza0HOS9h/quy3FsPiXsmCdhNhN6I2z4yYl27VvdksslAGIk6+7IB
	 IhaVOJ6QSkRtHKjnXF9JzjbDV8NQODVAFfbPPH2c60pXDR9HcmPZQbl/guDeyC1wuKfIA
	 yQB8gZ5ugOZTyGL/AjWpsYAv212byS2dWYmHpICzGeZzNjnvDbKownyIYi2ndPwwcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HvhcgQA4;
	arc=none smtp.remote-ip=91.218.175.100
Received: from mta0.migadu.com (out-100.mta0.migadu.com [91.218.175.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951F1606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951F1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HvhcgQA4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IDxsB120BNtd2r3YX8vtmQ7V9O4ny65uVU79CZNB4/w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796358233; v=1; x=1796963033;
 b=HvhcgQA4ix4G3wiEUEsfBcRmPnmbHyNjDkFcFYVVBCfBWoCHFWMFtjgTo3dnqCkKv0qC6BBP
 ziIXLW1q/YqWLRvOqq8NWEv7FsYACfQ0KVo2N/CZTCIGW5pIZYtOMzfJ3dAXNaomjLkoxlOqnCX
 lHScG1y1dlBXQEYTqrBrqjEI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3ad4d4d0b8078e2b;
	Fri, 04 Dec 2026 04:23:53 +0000
X-Mizu-Trace-ID: 3ad4d4d0b8078e2b
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 04:18:16 +0000
Message-ID: <20261204042323.94164-1-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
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

The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
results in duplicate trace_kmalloc() calls.

Since __kmalloc_large_node_noprof() is a thin wrapper around
___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
eliminates the duplication.

Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")
Signed-off-by: Hao Li <hao.li@linux.dev>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 5c33d1247060..5399f636be9f 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5516,7 +5516,7 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 	void *ret;
 
 	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE)) {
-		ret = __kmalloc_large_node_noprof(size, flags, node);
+		ret = ___kmalloc_large_node(size, flags, node);
 		trace_kmalloc(ac->caller_addr, ret, size,
 			      PAGE_SIZE << get_order(size), flags, node);
 		return ret;
-- 
2.56.1

