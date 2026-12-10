Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891070;
	b=k0XnLWbq57rSjtGx89pwPZu6SdtXNVEkecc+4dfPtOCosoj8JQaMALQH2SuiagRWHRzX
	 KRcXCQkML7m7RrL+YI31CJd0SGgFRhLLpP09oRSlsEg0oRFxC0VaCHYeAKk+ZU5n+tBam
	 wTaQAqyYOuFNOZui2jvfSr8dQMcm7i4rYdzldD2sYXqrnktkRBa9i9WIss6sB48D5Jk8Q
	 tDQ3xmE9DkXWadxdYldTPqbqO/ER3M9F9hB/ZED7edl0xMFmFedgVH9COlXdUcIwXioyY
	 ZoCRnYTgL5gnz/1sa3N0iJEyPwhlwv1+gmjxmna/ruDtDKP7PWVeWpwspUAEm2k8Q2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891070;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sC2BFCSxmfGUVSwEs+q+sVJiVr94Yg01QAkePfhP9M8=;
	b=uK27GISv3ref9NBHoPVph1A+yubOBIhnxdCzzrTu34tnBLc3NHdQaUS5pLJLhD7ETyky
	 K/B7+496thzMpcC12dmUrKATesl6nfK8Ryo+1qok0LIcvsPGa0rNcrqbhsB1FJMj1sU/f
	 59aNHu3XJmT4sAHbgLfblrr1dg47EbBazVvvyXpaS/CgKWoUVFYwTnTAdFhYap3+EDOEC
	 op0mABeJT1PA1r/H8zRAAMnMGBS6iF1nsFGKdfa5WwwP7tjSWAKIr0UOjdoAnb05rl3lu
	 M20kjD4Rz0BMusmwnDxf5kvaLwy5t8as+M92/KdnPepqr9evQpOmJk6b3sfLDQzMSrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLKcO8M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC793606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQLKcO8M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38CC01F00936;
	Thu, 10 Dec 2026 08:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891070;
	bh=sC2BFCSxmfGUVSwEs+q+sVJiVr94Yg01QAkePfhP9M8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=PQLKcO8M5WIJvzZhF7TvaaW7Ig7mTJ3mdxjMRD1QqbTM8woJApsLInuM2HfUb0unZ
	 AHmkXX5SQMYw/qQhAGvSaa1CmtV5jLsQwH1ffz+shKoWznTbXCUiOe/KOEAuK/ixc6
	 gmRpenDWsOT/GYSD8WPGzLoVJl1DLP1rJQ+AP9BxtspmnjuyRQo/yWm6yrX5TKL2J7
	 jnGHtU5eYFodPbNd1yrQiQgUuA3KWH0DJzgAGUNytlaALj0ptSy0Pdba9BHAhSjLYV
	 Lq5xeSC2hrF3mxJ3vMa+NqJ6Qk9afiOb6YTh9f+q6LgH7LTtk/B/pq0m+Bc2nKI1q3
	 03pzMa2Pf01xw==
Message-ID: <89f7aebb-c017-4589-b5a0-683bb61bcf21@kernel.org>
Date: Thu, 10 Dec 2026 09:24:26 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
To: "Harry Yoo (Meta)" <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexei Starovoitov <ast@kernel.org>
Cc: kernel-team@meta.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 23:36, Harry Yoo (Meta) wrote:
> kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
> when checking whether a NUMA node is allowed in the cpuset:
> 
>   kmalloc_nolock()
>   -> ___slab_alloc()
>   -> get_from_any_partial()
>   -> cpuset_zone_allowed()
>   -> cpuset_current_node_allowed()
>   -> spin_lock_irqsave(&callback_lock, flags)
> 
> Calling kmalloc_nolock() in the critical section protected by
> callback_lock produces a lockdep warning:
> 
>   WARNING: possible recursive locking detected
>   bash/125 is trying to acquire lock:
>   (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0
> 
>   but task is already holding lock:
>   (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
>   [...]
>   Call Trace:
>    _raw_spin_lock_irqsave+0x3f/0x70
>    cpuset_current_node_allowed+0x8b/0x1c0
>    ___slab_alloc+0x334/0x750
> 
> Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
> when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
> and it does not have much to do with the task like interrupt handlers.
> 
> While at it, restructure the loop to avoid complicating the if
> condition further.
> 
> kmalloc_nolock() can now take partial slabs from nodes outside the
> cpuset of the current task.
> 
> Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>

> ---
>  mm/slub.c | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index c0068a7e4739..300c5053241a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -4075,26 +4075,29 @@ static void *get_from_any_partial(struct kmem_cache *s, gfp_t gfp_flags,
>  		zonelist = node_zonelist(mempolicy_slab_node(), gfp_flags);
>  		for_each_zone_zonelist(zone, z, zonelist, highest_zoneidx) {
>  			struct kmem_cache_node *n;
> +			void *object;
>  
>  			n = get_node(s, zone_to_nid(zone));
> +			if (!n)
> +				continue;
>  
> -			if (n && cpuset_zone_allowed(zone, gfp_flags) &&
> -					n->nr_partial > s->min_partial) {
> -
> -				void *object = get_from_partial_node(s, n,
> -								gfp_flags, ac);
> -
> -				if (object) {
> -					/*
> -					 * Don't check read_mems_allowed_retry()
> -					 * here - if mems_allowed was updated in
> -					 * parallel, that was a harmless race
> -					 * between allocation and the cpuset
> -					 * update
> -					 */
> -					return object;
> -				}
> -			}
> +			/* Avoid acquiring callback_lock in kmalloc_nolock() */
> +			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
> +				continue;
> +
> +			if (n->nr_partial <= s->min_partial)
> +				continue;
> +
> +			object = get_from_partial_node(s, n, gfp_flags, ac);
> +			if (object)
> +				/*
> +				 * Don't check read_mems_allowed_retry()
> +				 * here - if mems_allowed was updated in
> +				 * parallel, that was a harmless race
> +				 * between allocation and the cpuset
> +				 * update.
> +				 */
> +				return object;
>  		}
>  	} while (allow_spin && read_mems_allowed_retry(cpuset_mems_cookie));
>  #endif	/* CONFIG_NUMA */
> 
> ---
> base-commit: 57b34986b6968a1c8b76361e83f4586dbe586b18
> change-id: 20261208-cpuset-nolock-fix-0e8795cccaaf
> 
> Best regards,
> --  
> Cheers,
> Harry / Hyeonggon
> 

