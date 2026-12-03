Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305360;
	b=2BUSrQbCkCZYgQ5mr1zGGippeK0oXIqwwQjyiYhAZJZzFElD6d0SqlCFwGT99qvvL9xN
	 b0Cx4Ux3zKkc3XqxRzpKPI+xZKVwM5Dkh+MZNsu1vOrlqQVJMmzRXzGJa4YweeJQesDZb
	 QOa91zD6psT+wLHSjDGPkTYDdFmW1pU+XboCoBcVu3PgVN+6Idl3dlNp0f6GAhc0mwAw0
	 AywnMGczvzrjkfHjCTTZm50gD6jTRzifOc16hVIJLr4Uv5z3QtWoRfPw46wVy1hjwNgmX
	 6LMs5ash0kj/LLzr7PH37lMGqa9qTOMGsN+SmemWM0iAHoQtdPD2CQtMV9lzFPIEvIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305360;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=R0y7B3DKGxgI11IxII2avkoYNYyErpkSBqf2D7f4xRk=;
	b=UNODItUdYgfjr6sBOKAgeJiTFIbeuQv/BfHl8RZFw75uBHTw8LuaGOzXdPow0cd3rcJ9
	 MiFseDfJ2tOUcet+ASJoU5oP9mcVYNTU7ZotsgshMAnvG/OEindgC3MYLc6q2UDVi2FrC
	 a60nZQhaHsRvT3MldfqMWRsfZxvbFG39Nhke7MUg9yODnIkQYxC5jnwFDFzLLAFRhvYdK
	 OKpp9YGmP1yPTRBUuOhIwRvxemRA1ufwyRKBWusm3xho5lZjG6hbXogKTt99Knlh4PA/j
	 azUeTuT4IFqDAWdXtSpHfp9UTc/cVo+XqvAg44L3Ygrs8DWYBnIR9IoyO9IHodAKInw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omYEldCK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFFB606A695
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omYEldCK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDF41F0089A;
	Thu,  3 Dec 2026 13:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305360;
	bh=R0y7B3DKGxgI11IxII2avkoYNYyErpkSBqf2D7f4xRk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=omYEldCKyYuaUViPRsHVHPy88p98HTmORzOq9SxIDyagrDHCnJ7rLbzH2hokpL5C8
	 LruZgiiVxSCj477cynfibX8Z9hReZPmg3WvC82jBHgw/19zfg/jrQD8Nmgynjxrey1
	 H3qe6cBtHIQ0kFsvOL8y6ai0n5E/alqHVY8Kn0+Dbo4L44KcqWF5eAVffNimRGOoBu
	 pR5+2r5/U5dZz8kSFwWM3OWob7k2kEuSyfREdJzSENDNyW+o6p/XPg/xNfU/eymDfu
	 uPNxhDdZIoSaXyOlgqna8IiWk8QFiwrx4cwmisM5Feob70rgy1PYfwI7fp98Ltx0dO
	 Gpq/GTETC0twA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:20 +0100
Subject: [PATCH v2 3/3] mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS
 macros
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
Message-Id: <20261203-kmalloc-entry-rework-v2-3-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0

Now that kmem_buckets allocations have their own entry points, we can
drop the corresponding macros for kmalloc functions. BUCKET_PARAMS can
be dropped completely and KMALLOC_PARAMS users can use TOKEN_PARAMS for
handling just the randomization tokens.

Passing hardcoded NULL kmem_buckets pointer to __do_kmalloc_node() is
cheap because it (and everything that cares about the pointer) is
inlined.

This has a minor reduction effect on kmalloc_node() family of callers
not passing the NULL buckets pointer anymore with CONFIG_SLAB_BUCKETS=y,
as expected.

add/remove: 1/1 grow/shrink: 56/214 up/down: 1413/-1734 (-321)

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 include/linux/slab.h | 37 ++++++++-----------------------------
 mm/slub.c            | 19 ++++++++-----------
 2 files changed, 16 insertions(+), 40 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index d9592e700d03..8655778830ad 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -933,27 +933,6 @@ void *kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *cachep, gfp_t gfp,
 
 unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
 
-/*
- * These macros allow declaring a kmem_buckets * parameter alongside size, which
- * can be compiled out with CONFIG_SLAB_BUCKETS=n so that a large number of call
- * sites don't have to pass NULL.
- */
-#ifdef CONFIG_SLAB_BUCKETS
-#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size), kmem_buckets *(_b)
-#define PASS_BUCKET_PARAMS(_size, _b)	(_size), (_b)
-#define PASS_BUCKET_PARAM(_b)		(_b)
-#else
-#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size)
-#define PASS_BUCKET_PARAMS(_size, _b)	(_size)
-#define PASS_BUCKET_PARAM(_b)		NULL
-#endif
-
-#define DECL_KMALLOC_PARAMS(_size, _b, _token) DECL_BUCKET_PARAMS(_size, _b) \
-					       DECL_TOKEN_PARAM(_token)
-
-#define PASS_KMALLOC_PARAMS(_size, _b, _token) PASS_BUCKET_PARAMS(_size, _b) \
-					       _PASS_TOKEN_PARAM(_token)
-
 /*
  * The following functions are not to be used directly and are intended only
  * for internal use from kmalloc() and kmalloc_node()
@@ -963,7 +942,7 @@ unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
 void *__kmalloc_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags)
 				__assume_kmalloc_alignment __alloc_size(1);
 
-void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
+void *__kmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node)
 				__assume_kmalloc_alignment __alloc_size(1);
 
 void *__kmalloc_cache_noprof(struct kmem_cache *s, gfp_t flags, size_t size)
@@ -1208,7 +1187,7 @@ static __always_inline __alloc_size(1) void *_kmalloc_node_noprof(size_t size, g
 				kmalloc_caches[kmalloc_type(flags, token)][index],
 				flags, node, size);
 	}
-	return __kmalloc_node_noprof(PASS_KMALLOC_PARAMS(size, NULL, token), flags, node);
+	return __kmalloc_node_noprof(PASS_TOKEN_PARAMS(size, token), flags, node);
 }
 #define kmalloc_node_noprof(...)		_kmalloc_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kmalloc_node(...)			alloc_hooks(kmalloc_node_noprof(__VA_ARGS__))
@@ -1276,10 +1255,10 @@ void *krealloc_array(void *p, size_t new_n, size_t new_size, gfp_t flags);
  */
 #define kcalloc(n, size, flags)		kmalloc_array(n, size, (flags) | __GFP_ZERO)
 
-void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node,
+void *__kmalloc_node_track_caller_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node,
 					 unsigned long caller) __alloc_size(1);
 #define kmalloc_node_track_caller_noprof(size, flags, node, caller) \
-	__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(size, NULL, __kmalloc_token(size)), flags, node, caller)
+	__kmalloc_node_track_caller_noprof(PASS_TOKEN_PARAMS(size, __kmalloc_token(size)), flags, node, caller)
 #define kmalloc_node_track_caller(...)		\
 	alloc_hooks(kmalloc_node_track_caller_noprof(__VA_ARGS__, _RET_IP_))
 
@@ -1305,7 +1284,7 @@ static inline __alloc_size(1, 2) void *_kmalloc_array_node_noprof(size_t n, size
 		return NULL;
 	if (__builtin_constant_p(n) && __builtin_constant_p(size))
 		return _kmalloc_node_noprof(bytes, flags, node, token);
-	return __kmalloc_node_noprof(PASS_KMALLOC_PARAMS(bytes, NULL, token), flags, node);
+	return __kmalloc_node_noprof(PASS_TOKEN_PARAMS(bytes, token), flags, node);
 }
 #define kmalloc_array_node_noprof(...)		_kmalloc_array_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kmalloc_array_node(...)			alloc_hooks(kmalloc_array_node_noprof(__VA_ARGS__))
@@ -1334,10 +1313,10 @@ void *kzalloc(size_t size, gfp_t flags);
 #define kzalloc(size, flags)			alloc_hooks(kzalloc_noprof(size, flags))
 #define kzalloc_node(_size, _flags, _node)	kmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+void *__kvmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), unsigned long align,
 			     gfp_t flags, int node) __alloc_size(1);
 #define kvmalloc_node_align_noprof(_size, _align, _flags, _node)	\
-	__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, NULL, __kmalloc_token(_size)), _align, _flags, _node)
+	__kvmalloc_node_noprof(PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)), _align, _flags, _node)
 #define kvmalloc_node_align(...)		\
 	alloc_hooks(kvmalloc_node_align_noprof(__VA_ARGS__))
 #if 0 /* kernel-doc */
@@ -1386,7 +1365,7 @@ _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmallo
 	if (unlikely(check_mul_overflow(n, size, &bytes)))
 		return NULL;
 
-	return __kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(bytes, NULL, token), 1, flags, node);
+	return __kvmalloc_node_noprof(PASS_TOKEN_PARAMS(bytes, token), 1, flags, node);
 }
 #define kvmalloc_array_node_noprof(...)		_kvmalloc_array_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kvmalloc_array_noprof(...)		kvmalloc_array_node_noprof(__VA_ARGS__, NUMA_NO_NODE)
diff --git a/mm/slub.c b/mm/slub.c
index 17199fef1a2d..bffb113ae3b0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5548,7 +5548,7 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 	return ___do_kmalloc_node(s, flags, node, ac);
 }
 
-void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
+void *__kmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node)
 {
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
@@ -5556,8 +5556,7 @@ void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, in
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	return __do_kmalloc_node(PASS_BUCKET_PARAM(b), flags, node,
-				 PASS_TOKEN_PARAM(token), &ac);
+	return __do_kmalloc_node(NULL, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 EXPORT_SYMBOL(__kmalloc_node_noprof);
 
@@ -5666,7 +5665,7 @@ void *_kmalloc_nolock_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t gfp_flags, in
 }
 EXPORT_SYMBOL_GPL(_kmalloc_nolock_noprof);
 
-void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags,
+void *__kmalloc_node_track_caller_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
 					 int node, unsigned long caller)
 {
 	const struct slab_alloc_context ac = {
@@ -5675,8 +5674,7 @@ void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gf
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	return __do_kmalloc_node(PASS_BUCKET_PARAM(b), flags, node,
-				 PASS_TOKEN_PARAM(token), &ac);
+	return __do_kmalloc_node(NULL, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 EXPORT_SYMBOL(__kmalloc_node_track_caller_noprof);
 
@@ -7078,7 +7076,7 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	return (void *)p;
 
 alloc_new:
-	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
+	ret = __kmalloc_node_track_caller_noprof(PASS_TOKEN_PARAMS(new_size, token), flags, nid, _RET_IP_);
 	if (ret && p) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
@@ -7163,7 +7161,7 @@ static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
 			node, caller);
 }
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+void *__kvmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), unsigned long align,
 			     gfp_t flags, int node)
 {
 	void *ret;
@@ -7177,8 +7175,7 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
 	 */
-	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
-				kmalloc_gfp_adjust(flags, size),
+	ret = __do_kmalloc_node(NULL, kmalloc_gfp_adjust(flags, size),
 				node, PASS_TOKEN_PARAM(token), &ac);
 	if (ret || size <= PAGE_SIZE)
 		return ret;
@@ -7278,7 +7275,7 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 	n = krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(size, token), align, kmalloc_gfp_adjust(flags, size), nid);
 	if (!n) {
 		/* We failed to krealloc(), fall back to kvmalloc(). */
-		n = __kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(size, NULL, token), align, flags, nid);
+		n = __kvmalloc_node_noprof(PASS_TOKEN_PARAMS(size, token), align, flags, nid);
 		if (!n)
 			return NULL;
 

-- 
2.56.1

