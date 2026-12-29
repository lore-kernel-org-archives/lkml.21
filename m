Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548581;
	b=Pjh/We+d8cUHcO7pQ1izh/b7KLz8OWFKrNlbm4isdR7zaJAKhX5ro0SLchnK2dnrYnmR
	 dpodkApLZF/h5bBl+ZbmrAbsHhbRERVuwt1kuq04IahsfinKw/BcYZfJmdguRZI3l9X6F
	 ouQ+cpAZc7djRPXFNY9paYocFJJvHPShGwd7AZqKFHUDnHAS6gsU8e3OoYgks2Q9C4OZF
	 II1qapzjGHVU5fk/tjN1d+J86DLZ+7yc3GdeUy7s4gIGg4bBPpAL33aZXR3pkEXTbFl8F
	 6EsSjgSni+foEbKsLD9fAHsIYUYedWUDhHjU1kkgIhRuDBHHI4XstuAci6Aw3c2WZug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548581;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DnWKOrrL7N2oL0B5JqLy0LfN+RnjsCAiMxOWmL+WG/g=;
	b=lbIp9sVGjgOjZMv6F4iB9oRnbMaF5hZ+XsGskDlxyNtbC/RrES18+WMlYzrGbkDyCZS8
	 dWZ719gqnLm+4QJ7u81QuYi4GyNsvvj5FcyUPbBqW+DoCD2G+FN4SPeiPLOJVbtWB7Ceu
	 qmUSRvlMgRVg33jewf2wqlTa3Sb3UAMZtb6EzfNoc4MyZ9qNIOmtPo12ffHrsoWaUq/qA
	 2Ah92MHXIjdwFoE3yMl7zVJhqntecDFJ/kdg7h7M7fS+Z0ZiPI1DPhVn60UMRXrhbuqug
	 ddbObLc1Im2hjXK7Jn8k6oqW1nn+Sz1NmtFJQ8v+IC2ap6ByHisqrGGqluk4Vw+o8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk59Aq6K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 257AE606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk59Aq6K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4B51F000D9;
	Tue, 29 Dec 2026 12:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548580;
	bh=DnWKOrrL7N2oL0B5JqLy0LfN+RnjsCAiMxOWmL+WG/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mk59Aq6Kt56ql/GiJVwpShIwyjL2LazC6a1mgj50TWqQ+D75gkirPd5eFVH0VqqNn
	 Ixtvbfd++MocMGMWPyK+Xbm4urOBEQzg7FuQBa8mpUrgnSmDa4l43Y26DM6PIekyHC
	 egKxuveVUWH/hpfk9UfplFpRa4a9Bf53e7V7h06yRk80+xzxKT7rTtKJdWH1UB/VQy
	 1mTknFQY6lEGVJxMk056gFaRn6DVqlf7Zg71s+qJLYFpf9ImueqQtKIPAePHwqBo+0
	 0rqZuZwNegQPUWsJygOY5JB3B0TTHAcwe3/cQOFauX1CqyqNavuzCG4UTMbEdUmPIB
	 mfKPHDc1b2eTQ==
Date: Tue, 29 Dec 2026 12:49:38 +0000
From: Harry Yoo <harry@kernel.org>
To: Xionggui Chen <evers_chen@163.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: Re: [PATCH] mm/slub: Clear stale sheaf pointers to avoid kmemleak
 false negatives
Message-ID: <azOp_tY0WrvMs6sy@kernel.org>
References: <20261224082007.8829-1-evers_chen@163.com>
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
In-Reply-To: <20261224082007.8829-1-evers_chen@163.com>

On Thu, Dec 24, 2026 at 04:20:07PM +0000, Xionggui Chen wrote:
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> 
> SLUB sheaves store cached object pointers in an array allocated
> according to the sheaf capacity. When objects are removed from a
> sheaf, its size is reduced without clearing the unused entries.
> 
> Kmemleak scans the allocated memory rather than the logical size
> of the sheaf. Stale pointers in unused entries can therefore
> keep otherwise unreachable objects marked as reachable, causing
> false negatives.

True, but the number of false negatives is bounded by the number of
sheaves and the sheaf capacity.

Memory leaks will be reported once the slot is overwrriten or once
it cummulates over time.

> Clear unused entries when objects are allocated, flushed or
> transferred between sheaves. Also clear stale entries left by
> RCU sheaf preparation and failed bulk allocations.
> 
> Use kmemleak_erase() for individual pointers and condition bulk
> clearing on CONFIG_DEBUG_KMEMLEAK so that kernels built without
> kmemleak support incur no additional pointer clearing overhead.

Given this observation is purely from code inspection and we do not
have any real world data that shows this greatly reduces coverage of
kmemleak in the real world...

It is not worth the complexity.

> On a 32-CPU RISC-V system running Linux 7.4-rc1 with sheaves
> enabled and SLUB sanity checks disabled, all 50 SLAB objects
> from the kmemleak test module were reported after module unload.
> The 42 objects retained by the module were not reported before
> unload and were all reported after their references were removed.
> 
> Fixes: 2d517aa09bbc ("slab: add opt-in caching layer of percpu sheaves")
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
> ---
>
>  mm/slub.c | 25 +++++++++++++++++++++++--
>  1 file changed, 23 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index 45e077c7526c..89bbda1126d6 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -2962,6 +2962,9 @@ static unsigned int __sheaf_flush_main_batch(struct kmem_cache *s)
>  
>  	sheaf->size -= batch;
>  	memcpy(objects, sheaf->objects + sheaf->size, batch * sizeof(void *));
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(sheaf->objects + sheaf->size, 0,
> +		       batch * sizeof(void *));
>  
>  	remaining = sheaf->size;
>  
> @@ -3021,6 +3024,9 @@ static void sheaf_flush_unused(struct kmem_cache *s, struct slab_sheaf *sheaf)
>  
>  	__kmem_cache_free_bulk(s, sheaf->size, &sheaf->objects[0]);
>  
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(sheaf->objects, 0, sheaf->size * sizeof(void *));
> +
>  	sheaf->size = 0;
>  }
>  
> @@ -3040,6 +3046,7 @@ static bool __rcu_free_sheaf_prepare(struct kmem_cache *s,
>  
>  		if (unlikely(!slab_free_hook(s, p[i], init, true))) {
>  			p[i] = p[--sheaf->size];
> +			kmemleak_erase(&p[sheaf->size]);
>  			continue;
>  		}
>  
> @@ -4905,6 +4912,7 @@ void *alloc_from_pcs(struct kmem_cache *s, gfp_t gfp, unsigned int alloc_flags,
>  	}
>  
>  	pcs->main->size--;
> +	kmemleak_erase(&pcs->main->objects[pcs->main->size]);
>  
>  	local_unlock(&s->cpu_sheaves->lock);
>  
> @@ -4976,6 +4984,9 @@ unsigned int alloc_from_pcs_bulk(struct kmem_cache *s, size_t size, void **p)
>  
>  	main->size -= batch;
>  	memcpy(p, main->objects + main->size, batch * sizeof(void *));
> +	if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +		memset(main->objects + main->size, 0,
> +		       batch * sizeof(void *));
>  
>  	local_unlock(&s->cpu_sheaves->lock);
>  
> @@ -5158,6 +5169,9 @@ static bool refill_sheaf_from_barn(struct kmem_cache *s,
>  		memcpy(&sheaf->objects[sheaf->size], &src->objects[src->size],
>  		       to_move * sizeof(void *));
>  		sheaf->size += to_move;
> +		if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +			memset(&src->objects[src->size], 0,
> +			       to_move * sizeof(void *));
>  
>  		if (src->size) {
>  			barn->sheaf_partial = src;
> @@ -5382,8 +5396,13 @@ int kmem_cache_refill_sheaf(struct kmem_cache *s, gfp_t gfp,
>  			return __prefill_sheaf_pfmemalloc(s, sheaf, gfp);
>  
>  		if (!__kmem_cache_alloc_bulk(s, gfp, sheaf->capacity - sheaf->size,
> -					     &sheaf->objects[sheaf->size]))
> +					     &sheaf->objects[sheaf->size])) {
> +			if (IS_ENABLED(CONFIG_DEBUG_KMEMLEAK))
> +				memset(&sheaf->objects[sheaf->size], 0,
> +				       (sheaf->capacity - sheaf->size) *
> +				       sizeof(void *));
>  			return -ENOMEM;
> +		}
>  		sheaf->size = sheaf->capacity;
>  
>  		return 0;
> @@ -5430,8 +5449,10 @@ kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *s, gfp_t gfp,
>  
>  	ret = kfence_alloc(s, s->object_size, gfp);
>  
> -	if (likely(!ret))
> +	if (likely(!ret)) {
>  		ret = sheaf->objects[--sheaf->size];
> +		kmemleak_erase(&sheaf->objects[sheaf->size]);
> +	}
>  
>  	/* add __GFP_NOFAIL to force successful memcg charging */
>  	slab_post_alloc_hook(s, gfp | __GFP_NOFAIL, 1, &ret, &ac);
> -- 
> 2.53.0
> 

-- 
Cheers,
Harry / Hyeonggon
