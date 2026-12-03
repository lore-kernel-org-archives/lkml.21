Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305355;
	b=WhDJR3mhlri65tECs7tho4MJ/RQNdcOKeADyNA4G4ilJXcn+ABPEX1FDQa3Ep+XB/SfY
	 OMyWuPG4ty+Apb9iCmQcyZKs7TYcNUkl3UsczxaGZmspqqx4Gnijye6eigHWc7+miGsl2
	 75Cu44cCj9O297jEy5+jg3sjDE9Eys1+snCmXgxfzD6SjO7dhde9vFW4yOTqiqMq19rKp
	 1SD0fE1s5PeqAS9vsrK2jY1KvbHgHV2n74cvhNEA5wpSHAFN9WIbcQLQRXTlHusFDBX2B
	 b8BVZzJXZf0cE4D66K6FHbyQlTQxLF+bmojoCPObllz9HpvFZ5d81ZI/Iyo+04tqdiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305355;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=jCmsjFevkJQLJX8pCwCsVoN22RZUqZD7Wp47mg5xZ0Q=;
	b=tw4mxUwS1Vi2FZcS/q4pJhUbDbcQfhDyoD7OEsPHmRbA4A11D9hdCKuJNYf9K/yDX/6u
	 uM5jC3Qd7Yw4uPJuvmu7Jj0btzHilYPgLnNacUzfTwT57i50ea5D69TY41NT5VrQZqawy
	 wwP0KguT5ufYDz2iBlCPRc7JNHZJNsCEaRnQpyO9R15bq4SgXc1GHiX4gZt5+KLf8LuA6
	 Kc3lVZYfD8UzLDgxHmU4NYaPposK9SniuB1ncsInLsstfgzMm6pSbqYukKtK3QrFx3YlM
	 EjUb10BNansErZ+mX3CjwvucX8JXv3GJhLfm1wLoGklheoQHMxNVvmC/yiMK1QwdhJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhbh5Zwg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890FC606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhbh5Zwg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F8B1F00893;
	Thu,  3 Dec 2026 13:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305355;
	bh=jCmsjFevkJQLJX8pCwCsVoN22RZUqZD7Wp47mg5xZ0Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jhbh5Zwgbu0Hag/PZ8VsiTgbhNcyK6/ODipcDI3ChVHksN400Hwg/RymlFAVFB6MG
	 Wj+cfL4m4qeZqxGpJM5Ux/4et/X7ecObCLLK60BGvi0mv/ygB0hYLF7a+fKyOctMw7
	 2r0JsEPHmCcrMAWLmRX0GhnJZHu9uB6l6RvfAjWZ7giYOG8oW9JgAGGODO5YcIBgeS
	 fQhLZxRhoAFaBcgt+n/Eq+kuLtW8LIjAj5hCdXQVcd0UDaTl9YolnJkKVrwfPUoJNU
	 ZpSCguKPyQwM0FdYC6pHy16xJgmmRmCg/Ks7yFa+Idw+XYnXN4CUT4hz1BfWtmgBPO
	 dnpBRRbHPPPYA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:18 +0100
Subject: [PATCH v2 1/3] mm/slab: add ___do_kmalloc_node() to deduplicate
 code
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-kmalloc-entry-rework-v2-1-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0

Most kmalloc family entry points end up performing __do_kmalloc_node().
What it does are roughly two phases. First, selecting the right cache
via kmalloc_slab(). Second, performing slab_alloc_node(),
kasan_kmalloc() and trace_kmalloc().

__kmalloc_cache_noprof() and __kmalloc_cache_node_noprof() already have
the cache pointer, so they both opencode the second phase. Add
___do_kmalloc_node() for the second phase, called by both of those and
__do_kmalloc_node().

Make it also inline so the whole kmalloc fast path keeps being inlined.
An attempt to not make it inlined resulted in a visible slab kunit
benchmark regression.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/slub.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 145a32c334cb..ff69988204c1 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5512,6 +5512,19 @@ void *__kmalloc_large_node_noprof(size_t size, gfp_t flags, int node)
 }
 EXPORT_SYMBOL(__kmalloc_large_node_noprof);
 
+static __always_inline
+void *___do_kmalloc_node(struct kmem_cache *s, gfp_t flags, int node,
+			 const struct slab_alloc_context *ac)
+{
+	void *ret;
+
+	ret = slab_alloc_node(s, flags, node, ac);
+	ret = kasan_kmalloc(s, ret, ac->orig_size, flags);
+	trace_kmalloc(ac->caller_addr, ret, ac->orig_size, s->size, flags, node);
+
+	return ret;
+}
+
 static __always_inline
 void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 			kmalloc_token_t token, const struct slab_alloc_context *ac)
@@ -5532,11 +5545,9 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 
 	s = kmalloc_slab(size, b, flags, token, ac->alloc_flags);
 
-	ret = slab_alloc_node(s, flags, node, ac);
-	ret = kasan_kmalloc(s, ret, size, flags);
-	trace_kmalloc(ac->caller_addr, ret, size, s->size, flags, node);
-	return ret;
+	return ___do_kmalloc_node(s, flags, node, ac);
 }
+
 void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
 {
 	const struct slab_alloc_context ac = {
@@ -5671,38 +5682,26 @@ EXPORT_SYMBOL(__kmalloc_node_track_caller_noprof);
 
 void *__kmalloc_cache_noprof(struct kmem_cache *s, gfp_t gfpflags, size_t size)
 {
-	void *ret;
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
 		.orig_size = size,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	ret = slab_alloc_node(s, gfpflags, NUMA_NO_NODE, &ac);
-
-	trace_kmalloc(_RET_IP_, ret, size, s->size, gfpflags, NUMA_NO_NODE);
-
-	ret = kasan_kmalloc(s, ret, size, gfpflags);
-	return ret;
+	return ___do_kmalloc_node(s, gfpflags, NUMA_NO_NODE, &ac);
 }
 EXPORT_SYMBOL(__kmalloc_cache_noprof);
 
 void *__kmalloc_cache_node_noprof(struct kmem_cache *s, gfp_t gfpflags,
 				  int node, size_t size)
 {
-	void *ret;
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
 		.orig_size = size,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	ret = slab_alloc_node(s, gfpflags, node, &ac);
-
-	trace_kmalloc(_RET_IP_, ret, size, s->size, gfpflags, node);
-
-	ret = kasan_kmalloc(s, ret, size, gfpflags);
-	return ret;
+	return ___do_kmalloc_node(s, gfpflags, node, &ac);
 }
 EXPORT_SYMBOL(__kmalloc_cache_node_noprof);
 

-- 
2.56.1

