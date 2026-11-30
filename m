Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009695;
	b=vcN5OrMJK8M4iT8K/ehmWC6N44kJg995Pyy7agFx3pZqGon0z17xzm6jOipVepZhrVLZ
	 Nl0QKnpmEtZ57aa4XdvEHWVg/QKuE8Gino0XLmAgIjxTxAmKMdED76A9hlKCYf6Gcr2PR
	 W8i8flNc0nkcL2oJcyxIIpyJ2nXifLaPsC9mCrmo7/EQvtC8RmNzF9PuA1pGFuln8D76+
	 pzEETIQPxipDtam0/9Xk2hhfcfjnntLwq0SnPwjkIILN4zQX+FseXFa0Kr823sf6qaOtE
	 9RBnJ2xYMirHMFY2vvIaZSqN8KdJNolgYekLOcfE1zfOSpr4xE8TqCVqN64b1Klfy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009695;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MpmMFHXY9Nu9c6ODgdFLMVQa+UIjvgnO+xTsdemRBJs=;
	b=luBJKmEa1IiJNfcOX/7w3s0FaQiWIaxKUuMFBwdwjx1mHYADvJXv1wCaXbJA6GGb9rVT
	 0vS07iyxDsNUDGwEUJzb5Or3Ptb2zpCyv9e/JHYQJBJ9hZZzrXGkN0c+RCBvK63qGjIvZ
	 bpQCIiMW7Uy670vDH3PIb/QUZHV2KsfPD8Bp2qvQGnifwlfU4jdYhfel40wJUaXDO/p09
	 bgW4Eww2xZ5giEhpfZkgBssOL8st17gSzJYCPRiP8W4UeaPKb0BDMTEnZOcEKGnl9uWfV
	 g6Y9bumuYk8kH8JWngmRdmJru0CrDKxeGiFgAhLGXQD0PFcfWhUe+Lsll4QiETMDO6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KuJdPwAF;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED6E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED6E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KuJdPwAF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=KUgaOMFYPeAOebFerhehh8rQbe+7jfQbJ8D/VN+hyVY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796009691; v=1; x=1796614491;
 b=KuJdPwAFb0c+UcKL+H36kJhZpfOJTL+Q5WlWnf4uCgxYLCdjN+yUXtV3sPMC92LZtAudXfqW
 oBcHjcCSMd6x3d28HkBKXgL0b69ifBTz7Ol+K+gf1ZZ3tvUDcwSEkwUeD0BmoEXbEifJe39pJiS
 IECgZ/GP7Rlh6NlQxFGJtD1g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 392301e8cc5891e3;
	Mon, 30 Nov 2026 03:34:51 +0000
X-Mizu-Trace-ID: 392301e8cc5891e3
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 03:34:42 +0000
From: Hao Li <hao.li@linux.dev>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>, Chris Down <chris@chrisdown.name>, 
	Kees Cook <kees@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
Message-ID: <awzs9-yvJGGPHQwO@fedora>
References: <20261124-kmalloc-entry-rework-v1-0-37b1631a67b5@kernel.org>
 <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-kmalloc-entry-rework-v1-2-37b1631a67b5@kernel.org>

On Tue, Nov 24, 2026 at 05:30:03PM +0100, Vlastimil Babka (SUSE) wrote:
> The way buckets have been implemented was to extend
> __kmalloc_node_noprof() and two more functions with the kmem_buckets
> pointer parameter, which means all kmalloc_node() callers now have to
> pass NULL. To avoid this extra parameter with CONFIG_SLAB_BUCKETS=n,
> we added macros for parameter declaring and passing.
> 
> This can be avoided by creating own entry points for kmem_buckets
> allocations and not using the kmalloc ones. They all end up performing
> __do_kmalloc_node() internally.
> 
> Since it's just 3 functions with few callers, do not try to do anything
> special to eliminate code with CONFIG_SLAB_BUCKETS=n. Only make sure the
> bucket parameter is changed to NULL in that case because it would be
> ZERO_SIZE_PTR otherwise.
> 
> The removal of the now-unnecessary parameter macros is done separately
> next.
> 
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  include/linux/slab.h |  16 +++++++--
>  mm/slub.c            | 100 +++++++++++++++++++++++++++++++++++++++++----------
>  2 files changed, 94 insertions(+), 22 deletions(-)
> 
> diff --git a/include/linux/slab.h b/include/linux/slab.h
> index cda126def67a..46ecf99f044e 100644
> --- a/include/linux/slab.h
> +++ b/include/linux/slab.h
> @@ -1175,11 +1175,18 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
>  #define kvzalloc_flex(P, FAM, COUNT, ...) \
>  	__alloc_flex(kvzalloc, default_gfp(__VA_ARGS__), typeof(P), FAM, COUNT)
>  
> +void *__kmem_buckets_alloc_noprof(kmem_buckets *b, size_t size, gfp_t flags)
> +				__assume_kmalloc_alignment __alloc_size(2);
> +
> +void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b, size_t size,
> +		gfp_t flags, int node, unsigned long caller)
> +		__assume_kmalloc_alignment __alloc_size(2);
> +
>  #define kmem_buckets_alloc(_b, _size, _flags)	\
> -	alloc_hooks(__kmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, NUMA_NO_NODE))
> +	alloc_hooks(__kmem_buckets_alloc_noprof(_b, _size, _flags))
>  
>  #define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)	\
> -	alloc_hooks(__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, _node, _RET_IP_))
> +	alloc_hooks(__kmem_buckets_alloc_node_track_caller_noprof(_b, _size, _flags, _node, _RET_IP_))
>  
>  #define kmem_buckets_alloc_track_caller(_b, _size, _flags) \
>  	kmem_buckets_alloc_node_track_caller(_b, _size, _flags, NUMA_NO_NODE)
> @@ -1360,8 +1367,11 @@ void *kvmalloc_node(size_t size, gfp_t flags, int node);
>  
>  #define kvzalloc_node(_size, _flags, _node)	kvmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
>  
> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> +		unsigned long align, gfp_t flags, int node) __alloc_size(2);
> +
>  #define kmem_buckets_valloc(_b, _size, _flags)	\
> -	alloc_hooks(__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
> +	alloc_hooks(__kmem_buckets_valloc_noprof(_b, _size, 1, _flags, NUMA_NO_NODE))
>  
>  static inline __alloc_size(1, 2) void *
>  _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmalloc_token_t token)
> diff --git a/mm/slub.c b/mm/slub.c
> index 70df0a2e3876..6674caabbb6e 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -5732,6 +5732,34 @@ void *__kmalloc_flags_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
>  	}
>  }
>  
> +void *__kmem_buckets_alloc_noprof(kmem_buckets *b, size_t size, gfp_t flags)
> +{
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, (kmalloc_token_t){}, &ac);
> +}
> +
> +void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b, size_t size,
> +		gfp_t flags, int node, unsigned long caller)
> +{
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = caller,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	return __do_kmalloc_node(b, flags, node, (kmalloc_token_t){}, &ac);
> +}
>  
>  static noinline void free_to_partial_list(
>  	struct kmem_cache *s, struct slab *slab,
> @@ -7106,26 +7134,10 @@ static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
>  	return flags;
>  }
>  
> -void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
> -			     gfp_t flags, int node)
> +static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
> +		int node, const void *caller)
>  {
>  	bool allow_block;
> -	void *ret;
> -	const struct slab_alloc_context ac = {
> -		.caller_addr = _RET_IP_,
> -		.orig_size = size,
> -		.alloc_flags = SLAB_ALLOC_DEFAULT,
> -	};
> -
> -	/*
> -	 * It doesn't really make sense to fallback to vmalloc for sub page
> -	 * requests
> -	 */
> -	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
> -				kmalloc_gfp_adjust(flags, size),
> -				node, PASS_TOKEN_PARAM(token), &ac);
> -	if (ret || size <= PAGE_SIZE)
> -		return ret;
>  
>  	/* Don't even allow crazy sizes */
>  	if (unlikely(size > INT_MAX)) {
> @@ -7151,10 +7163,60 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
>  	 */
>  	return __vmalloc_node_range_noprof(size, align, VMALLOC_START, VMALLOC_END,
>  			flags, PAGE_KERNEL, allow_block ? VM_ALLOW_HUGE_VMAP:0,
> -			node, __builtin_return_address(0));
> +			node, caller);
> +}
> +
> +void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
> +			     gfp_t flags, int node)
> +{
> +	void *ret;
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	/*
> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> +	 * requests
> +	 */
> +	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
> +				kmalloc_gfp_adjust(flags, size),
> +				node, PASS_TOKEN_PARAM(token), &ac);
> +	if (ret || size <= PAGE_SIZE)
> +		return ret;
> +
> +	return __kvmalloc_fallback(size, align, flags, node,
> +				__builtin_return_address(0));
>  }
>  EXPORT_SYMBOL(__kvmalloc_node_noprof);
>  
> +void *__kmem_buckets_valloc_noprof(kmem_buckets *b, size_t size,
> +		unsigned long align, gfp_t flags, int node)
> +{
> +	void *ret;
> +	const struct slab_alloc_context ac = {
> +		.caller_addr = _RET_IP_,
> +		.orig_size = size,
> +		.alloc_flags = SLAB_ALLOC_DEFAULT,
> +	};
> +
> +	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
> +		b = NULL;
> +
> +	/*
> +	 * It doesn't really make sense to fallback to vmalloc for sub page
> +	 * requests
> +	 */
> +	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
> +				node, (kmalloc_token_t){}, &ac);
> +	if (ret || size <= PAGE_SIZE)
> +		return ret;
> +
> +	return __kvmalloc_fallback(size, align, flags, node,
> +				__builtin_return_address(0));
> +}

It looks like __kmalloc_node_noprof, __kmalloc_node_track_caller_noprof, and
__kvmalloc_node_noprof are exported without any module users.

Could we unexport them, or do we need to export their counterparts as well for
consistency?

-- 
Thanks,
Hao
