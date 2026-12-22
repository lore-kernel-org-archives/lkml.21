Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909427;
	b=cLChruAA0EHAKjYV4tW/+TcnzaZzZJqooAqs3Pb6KyXMpUIvFnFu1obRf9AHTcj+WxzI
	 K3K2iC76A05Cf5pUZmpv3XEy0lZN7iLEmgTpmZWa+WpH9w0z/9vEvzVE5+xigTb4bPaOV
	 1Fke6l99Ay77C/eWgerKx7YKFATnwphU6G7xbMFywzG06W+NCEfLEvhmDx2efHZkj0aP/
	 B+CLXjy4DzUhRqE0HnxIpeck5kZ2Uk6yPiObxKuwEuh7LjPF6N6kmjOExXmfcN4AjsfJw
	 g+NB7CYsopSSOLjQzcAJEEj7kvp1vOXESmNEvN25uPTSEaKCZxZpc2nT4rqMBuSyZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909427;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VwvmXGp4vNCYdr2qIEha9bB2mnRK9VaMKvQebJSkxmk=;
	b=uq/2akiJJb4qWFCvv192KRsXa6mB5B9Ub/uP3v5JdqfpA3eRe4a6z0hvPb/fTouyE/wl
	 zjBBoPmoY9f+a7+8BWnYK/j8zfuAOQjSVyKyqShcWfZZDlNjVHrjW0kgU7xCYaF/dAtG6
	 OXQ/jS1Mtn8IJTEdpzdnDXWqCwn62TJXU6cKo8+VIXDXBBwMGpMKne8QUCmtysXSCqRw1
	 hecLwM2Vu3TPyMuR3PfedhI1MkcCBEBO2uRhY24HpzkyyVwT58Uy7bQKIZuRp8pcILMRQ
	 8Xt1enZ4+fixaZt0DWy//id5pDcZrMaF0EAOyY9Pcviz+n75aY4tjQFN7HTH1NIgyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="O8e/puaK";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25844606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25844606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8e/puaK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=VwvmXGp4vNCYdr2qIEha9bB2mnRK9VaMKvQebJSkxmk=; b=O8e/puaKh09h75+YivVDWSbnwi
	C89ZyBZKAUEbfXyEEJO+jWfjnp7U8kzJ6hpjT8cnApJIlJ/0SoFxoVbN4of4/FW271kkOGB2AzW7J
	DzfJli5tutUDDduTIlWvRzmHrzjARg/6N4caE849XUkn9o/B2eW2MVpdHZ8xk7XcqIJMR5LGTAA3p
	+zBJ/gYX3EBjTvnPMWj7wPVgLhyAND6R5v8QMyDnbYdlW1QKd4Jvea9rc5NzR0JbmI9tUAOm1gfGp
	bmbQ/p0CWcVnebKUSqq0eClkXf39jztI29FuU7OcrUaZJBzJp0pn16sRx93ZDiuLmPOmTsYBvJEEq
	TS1gf+fA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN8-00000009YK5-1cSB;
	Tue, 22 Dec 2026 03:17:06 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>
Subject: [PATCH 05/45] tools/testing: Count maple nodes freed by kfree()
Date: Mon, 21 Dec 2026 22:15:57 -0500
Message-ID: <20261222031645.121343-6-liam@infradead.org>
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

Since the sheaf conversion lib/maple_tree.c frees some nodes with kfree().
The harness kfree() is free() plus a kmalloc counter, so the node cache's
count never comes down for those and a leak check over maple nodes counts
them forever.  Send them back through kmem_cache_free() around the include
of maple_tree.c and rebuild when the shim changes.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/shared/maple-shim.c | 3 +++
 tools/testing/shared/shared.mk    | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/shared/maple-shim.c b/tools/testing/shared/maple-shim.c
index 16252ee616c04..2e39888c90f8f 100644
--- a/tools/testing/shared/maple-shim.c
+++ b/tools/testing/shared/maple-shim.c
@@ -5,7 +5,10 @@
 #include "maple-shared.h"
 #include <linux/slab.h>
 
+/* Nodes are kfree()d; send them back through the cache so the counts hold. */
+#define kfree(p)	kmem_cache_free(maple_node_cache, p)
 #include "../../../lib/maple_tree.c"
+#undef kfree
 
 void maple_rcu_cb(struct rcu_head *head) {
 	struct maple_node *node = container_of(head, struct maple_node, rcu);
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 04d5c5e4c861c..065bc0bd809d2 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -21,7 +21,8 @@ SHARED_DEPS = Makefile ../shared/shared.mk ../shared/*.h generated/map-shift.h \
 	../../../lib/radix-tree.h \
 	../../../include/linux/idr.h \
 	../../../lib/maple_tree.c \
-	../../../lib/test_maple_tree.c
+	../../../lib/test_maple_tree.c \
+	../shared/maple-shim.c
 
 ifndef SHIFT
 	SHIFT=3
-- 
2.47.3

