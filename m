Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305358;
	b=jDnjhhdPzM1hXqztyAK9cBVcgRVV01QO9CqFAHXsvOLyW8ogr01edrb2VIX6yYBrqyhx
	 2DfZW6DW9WselbFoQmfUp3OIBNJ77Zh2tXg6mHVapNdiwtsTdpxqQlEgnVovkyg4Azx0I
	 HJp877AhSAxQY5U5mnKL0L4jviKf1wxICGsSUE50LDaSboWq/COL3Sjwhul+8gW5I92XY
	 /Ed0iaUuv5fJ7QlYMIfGKlp7C+gzysxbl3dLKO4BABaMlbZiq/BaMXbTpx2DfOomKajRf
	 0wVBpSMI7LuzeGi2viOfs5OI1n0s/5S7MYnhTl7fkfvtWwPb04oNEgUhOgldQ7sgBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305358;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=OYw6JCplNmhJx6k9HUxfJPmV8STT+xSoacYMVClCRz4=;
	b=qRlakl7VfbdH8iVlVMVl6Pwi6ZomzXjwrgKr4jMqeHGo/Omdkq+F9vzGempkdj7LfoH3
	 meKT5JQKMl1srmD0TUGtLpg47OCNnkVu0DLsPWQ6dFCo9XLFdY5eDDB9hk/xxNz+hYbhD
	 +Xcqa6E6SvxZgcCRlwBY1Y5BsBeVvMd4Yw4A6o/zXw20G1Apd5tsx1CcyVvqMS+VkP3Aw
	 41em632hrdoF9VBYxkghT0Prtqs+yiHZKEi0pBQS6AxJmz5dRowxwI5gldebPPE+nYBNc
	 ljOyliiVHJjpMBeBxIKCwAwUmpW2Mq0gQWsEIbj5fwb5V1f4o6oYrB3zFmAYLlfYMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mu89N6Yi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E43606A6B8
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mu89N6Yi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D5E1F00896;
	Thu,  3 Dec 2026 13:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305357;
	bh=OYw6JCplNmhJx6k9HUxfJPmV8STT+xSoacYMVClCRz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Mu89N6YiOgITQEUMZ/Mlwr9Zivd/pSS4Vkp++w4PzZ1kcZsqZJj0f54N+B7Q5RfgZ
	 rETxJTjwt+fcTytlblLX9rjNmTcmd5sPFt2oN64eXM+g4zMNI2boUV9kx7sJNesVWb
	 TYj8CfvrvQe4lSBH9jv9muaHw4i1fz8enRqKM40SwtWiSrpydRKbZ5EfLzzeMw420O
	 6WQz81LOkBnIdqhlVhkB9TS4k8AlG7aX0LYdxvPhyxweGL5DBx4XMxzq2ufY2SZfBC
	 dBm2omZu3HphbdtKbhcKNR7JyyRr9Pp/ZLf47+6rcjHQa24EjCinUQThc2UVlYcWPE
	 hVIrEFDiXsCWw==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:19 +0100
Subject: [PATCH v2 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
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
Message-Id: <20261203-kmalloc-entry-rework-v2-2-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0

The way buckets have been implemented was to extend
__kmalloc_node_noprof() and two more functions with the kmem_buckets
pointer parameter, which means all kmalloc_node() callers now have to
pass NULL. To avoid this extra parameter with CONFIG_SLAB_BUCKETS=n,
we added macros for parameter declaring and passing.

This can be avoided by creating own entry points for kmem_buckets
allocations and not using the kmalloc ones. They all end up performing
__do_kmalloc_node() internally.

Since it's just 3 functions with few callers, do not try to do anything
special to eliminate code with CONFIG_SLAB_BUCKETS=n. Only make sure the
bucket parameter is changed to NULL in that case because it would be
ZERO_SIZE_PTR otherwise.

The removal of the now-unnecessary parameter macros is done separately
next.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 include/linux/slab.h |  27 +++++++++++---
 mm/slub.c            | 101 +++++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 103 insertions(+), 25 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index cda126def67a..d9592e700d03 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -1175,11 +1175,22 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
 #define kvzalloc_flex(P, FAM, COUNT, ...) \
 	__alloc_flex(kvzalloc, default_gfp(__VA_ARGS__), typeof(P), FAM, COUNT)
 
-#define kmem_buckets_alloc(_b, _size, _flags)	\
-	alloc_hooks(__kmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, NUMA_NO_NODE))
+void *__kmem_buckets_alloc_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size,	token), gfp_t flags)
+		__assume_kmalloc_alignment __alloc_size(2);
 
-#define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)	\
-	alloc_hooks(__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, _node, _RET_IP_))
+void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node, unsigned long caller)
+		__assume_kmalloc_alignment __alloc_size(2);
+
+#define kmem_buckets_alloc(_b, _size, _flags)	                             \
+	alloc_hooks(__kmem_buckets_alloc_noprof(_b, PASS_TOKEN_PARAMS(_size, \
+			__kmalloc_token(_size)), _flags))
+
+#define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)     \
+	alloc_hooks(__kmem_buckets_alloc_node_track_caller_noprof(_b,      \
+			PASS_TOKEN_PARAMS(_size,  __kmalloc_token(_size)), \
+			_flags, _node, _RET_IP_))
 
 #define kmem_buckets_alloc_track_caller(_b, _size, _flags) \
 	kmem_buckets_alloc_node_track_caller(_b, _size, _flags, NUMA_NO_NODE)
@@ -1360,8 +1371,12 @@ void *kvmalloc_node(size_t size, gfp_t flags, int node);
 
 #define kvzalloc_node(_size, _flags, _node)	kvmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
 
-#define kmem_buckets_valloc(_b, _size, _flags)	\
-	alloc_hooks(__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
+void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		unsigned long align, gfp_t flags, int node) __alloc_size(2);
+
+#define kmem_buckets_valloc(_b, _size, _flags)	                              \
+	alloc_hooks(__kmem_buckets_valloc_noprof(_b, PASS_TOKEN_PARAMS(_size, \
+			__kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
 
 static inline __alloc_size(1, 2) void *
 _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmalloc_token_t token)
diff --git a/mm/slub.c b/mm/slub.c
index ff69988204c1..17199fef1a2d 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5728,6 +5728,35 @@ void *__kmalloc_flags_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
 	}
 }
 
+void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		gfp_t flags)
+{
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
+}
+
+void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node, unsigned long caller)
+{
+	const struct slab_alloc_context ac = {
+		.caller_addr = caller,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
+}
 
 static noinline void free_to_partial_list(
 	struct kmem_cache *s, struct slab *slab,
@@ -7102,26 +7131,10 @@ static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 	return flags;
 }
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
-			     gfp_t flags, int node)
+static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
+		int node, const void *caller)
 {
 	bool allow_block;
-	void *ret;
-	const struct slab_alloc_context ac = {
-		.caller_addr = _RET_IP_,
-		.orig_size = size,
-		.alloc_flags = SLAB_ALLOC_DEFAULT,
-	};
-
-	/*
-	 * It doesn't really make sense to fallback to vmalloc for sub page
-	 * requests
-	 */
-	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
-				kmalloc_gfp_adjust(flags, size),
-				node, PASS_TOKEN_PARAM(token), &ac);
-	if (ret || size <= PAGE_SIZE)
-		return ret;
 
 	/* Don't even allow crazy sizes */
 	if (unlikely(size > INT_MAX)) {
@@ -7147,10 +7160,60 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
 	 */
 	return __vmalloc_node_range_noprof(size, align, VMALLOC_START, VMALLOC_END,
 			flags, PAGE_KERNEL, allow_block ? VM_ALLOW_HUGE_VMAP:0,
-			node, __builtin_return_address(0));
+			node, caller);
+}
+
+void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+			     gfp_t flags, int node)
+{
+	void *ret;
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	/*
+	 * It doesn't really make sense to fallback to vmalloc for sub page
+	 * requests
+	 */
+	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
+				kmalloc_gfp_adjust(flags, size),
+				node, PASS_TOKEN_PARAM(token), &ac);
+	if (ret || size <= PAGE_SIZE)
+		return ret;
+
+	return __kvmalloc_fallback(size, align, flags, node,
+				__builtin_return_address(0));
 }
 EXPORT_SYMBOL(__kvmalloc_node_noprof);
 
+void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		unsigned long align, gfp_t flags, int node)
+{
+	void *ret;
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	/*
+	 * It doesn't really make sense to fallback to vmalloc for sub page
+	 * requests
+	 */
+	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
+				node, PASS_TOKEN_PARAM(token), &ac);
+	if (ret || size <= PAGE_SIZE)
+		return ret;
+
+	return __kvmalloc_fallback(size, align, flags, node,
+				__builtin_return_address(0));
+}
+
 /**
  * kvfree() - Free memory.
  * @addr: Pointer to allocated memory.

-- 
2.56.1

