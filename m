Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921351;
	b=kiT6CQPRAQdrPCtsmenbUlNOJ2D3knsInzTQM5iGaqcXBNIdVVqvIVLfRiEqI/fRsTbC
	 THO91fbGL1AR5oTgfHEDL0nnQ7SBJCFheABno35E7xwMG2ma+VtHl4e6jM5Qkmq4Aw0C1
	 4QX+qo3ldeSSUOZ+v3Liyvm5GE4QaNKAShbbEFHrNxaqpR/tpgZ3Qrk6QC2jHWvoG8UT3
	 acjo7aD2IKKA2iB5AGw7CBmbYfTgym7KcjHR941x8TMoZm+2sDtsk1b0SURsww8yvgqlB
	 DKT672LVfr1iRKURrGPutyMSEqeSNLhAzBevBZmv9DykKYeZWFWSqAB5FHpqdd+itrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921351;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LS7FYOQrB8cw6LnvLPdsBShNDd2NPCPfk0bMWZWq28w=;
	b=O7By7MYsvVESF/9H3mCjlkLqE0ugHsbcvjJNH7yzB+zY/5jclYpnRRIy6nbH9gxaLCXG
	 Rm4KzGEZAj3lCGZWOudesKwCPyApLqiZDCprBcx7rFDIoiqv0wQMwFgixPAaq5Jtz6edZ
	 Pkv4QrFW5DUwT5GgEf7xmYHHTQ+Tj1IDH/tuqeHjWSRq8sCKxiOGXSu/AOk8vzgbof0QF
	 2bJGuoHx+jUrKWUFtVwyq3FpVidiE9WvWMQIZDg6a/B96EYXsq3tFqn11VRQX00R/2rQr
	 Gb6gSwPonIHfg7sB2BRYuYIOjbmJ20vXEmirXY7WafIJAZRPQHqVG2J/ahxYM3k/iig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzRRWFi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F23606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzRRWFi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313121F0092B;
	Thu, 10 Dec 2026 16:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921350;
	bh=LS7FYOQrB8cw6LnvLPdsBShNDd2NPCPfk0bMWZWq28w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hzRRWFi+do/oZOXFH9BrqWKZFNxbwt/sg1NS0HQPW6RONAIYdgcGIWP1hgiZV9xJn
	 mfagSEO+sAxI2P05c7DNlrH6eMCm/6U+mY7A12ug6XdsJb4OlGYwxVhfZ+0gRVBlA1
	 1iZWFo0/U/yRls2Qg4Yr42m/jcjGVMFDsjG5eABf0VDDPvqyczlaNHyj/nr8HrDB5x
	 8JoSIioctMRutm1NhCIhIILKtXHSvaJXyum9oDRfUKqHEjMGx4bDMKBLTWKIB5iTuQ
	 4A0RYo+rj5v92D9m8+Cwm9DGw+bMoo3K03Wm4k3cDioy1TFT6QgNmoXMyn9cogMWIF
	 WWzp30D7uKySg==
Date: Thu, 10 Dec 2026 16:49:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axrS0AMVFvnqse3B@minisforum>
References: <20261209050705.18210-1-mason@kernel.org>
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
In-Reply-To: <20261209050705.18210-1-mason@kernel.org>

On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
> If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> another task frees memory, instead of using the reserves.
> 
> A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> short. Then the fallback can use the reserves. But the page allocator
> keeps retrying small allocations even without __GFP_NOFAIL. So the
> refill doesn't fail, and the fallback isn't reached.
> 
> alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> For an OOM victim, it can even fail, because the page allocator stops
> retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> that, and frees VMAs that are still in the maple tree.
> 
> The fix used here is to let the refill fail early with __GFP_NORETRY,
> and to keep __GFP_NOFAIL where there is no fallback.
> 
> Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of slab/for-next.
> 
>  mm/slub.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/slub.c b/mm/slub.c
> index c0068a7e47398..e68057b6a9d8a 100644
> --- a/mm/slub.c
> +++ b/mm/slub.c
> @@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
>  	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
>  		return NULL;
>  
> -	gfp &= ~OBJCGS_CLEAR_MASK;
> +	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
> +	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
>  
>  	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
>  }

I split this part into a standalone patch as it fixes a bug in 6.19.
I'll queue it to slab/for-7.5/misc and include it in the pull request
for the next merge window.

From ae19ad3000dc93d588d71641a600b89805e62f0a Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 14:44:52 -0500
Subject: [PATCH] mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

Since commit 4c0a17e28340 ("slab: prevent recursive kmalloc() in
alloc_empty_sheaf()"), alloc_empty_sheaf() drops __GFP_NOFAIL along with
the other OBJCGS_CLEAR_MASK flags.

For an OOM victim, the page allocator stops retrying, so the sheaf
allocation can fail. But kmem_cache_prefill_sheaf() has no fallback, and
returns NULL despite __GFP_NOFAIL. The error path of mmap() doesn't
expect that, and frees VMAs that are still in the maple tree.

Keep __GFP_NOFAIL in alloc_empty_sheaf(). The other callers either pass
a gfp without __GFP_NOFAIL or drop it before calling it.

Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261209050705.18210-1-mason@kernel.org
[harry: split out of the original patch]
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 52b24a15f051..d4a5985e8356 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2883,7 +2883,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
-- 
2.54.0

> @@ -4849,7 +4850,12 @@ __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_sheaves *pcs,
>  	/*
>  	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
>  	 * succeed, nor to warn on failure. Leave that to the fallback.
> +	 *
> +	 * Dropping __GFP_NOFAIL isn't enough to get there: without
> +	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
>  	 */
> +	if (gfp & __GFP_NOFAIL)
> +		gfp |= __GFP_NORETRY;
>  	gfp &= ~__GFP_NOFAIL;
>  	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
>  
> @@ -5247,7 +5253,7 @@ static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
>  	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
>  		memalloc_allowed = true;
>  		gfp_nomemalloc &= ~__GFP_NOFAIL;
> -		gfp_nomemalloc |= __GFP_NOWARN;
> +		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
>  	}
>  
>  	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);
> 

These two hunks are fixes for patches that did not land mainline,
so I squashed them (with my suggestion adjusted). 

1:  7226265425e7 ! 1:  a117967f17f0 mm/slab: drop __GFP_NOFAIL when refilling sheaves
    @@ Commit message
         Improve or prevent all of the above by dropping __GFP_NOFAIL for the
         sheaf refill. Also perform all adjustments before potentially calling
         alloc_empty_sheaf(). While that one already clears __GFP_NOFAIL, it
    -    should also get the __GFP_NOMEMALLOC | __GFP_NOWARN flags, since a
    -    fallback exists.
    +    should also get the __GFP_NOMEMALLOC | __GFP_NOWARN | __GFP_NORETRY
    +    flags, since a fallback exists.
     
         One consequence is that the WARN_ON_ONCE(nofail && PF_MEMALLOC) in the
         page allocator will now only be reachable from the fallback and thus in
    @@ Commit message
         Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
         Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
         Link: https://patch.msgid.link/20261201-slab-ai-fixes-v2-1-7419dfbd3bac@kernel.org
    +    [ harry: set __GFP_NORETRY as well, squashing Chris's follow-up fix ]
         Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
     
      ## mm/slub.c ##
    @@ mm/slub.c: __pcs_replace_empty_main(struct kmem_cache *s, struct slub_percpu_she
     +	/*
     +	 * We don't want refills to rely on __GFP_NOFAIL or memalloc reserves to
     +	 * succeed, nor to warn on failure. Leave that to the fallback.
    ++	 *
    ++	 * Dropping __GFP_NOFAIL isn't enough to get there: without
    ++	 * __GFP_NORETRY, the page allocator keeps retrying small allocations.
     +	 */
     +	gfp &= ~__GFP_NOFAIL;
    -+	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN;
    ++	gfp |= __GFP_NOMEMALLOC | __GFP_NOWARN | __GFP_NORETRY;
     +
      	if (!empty) {
      		empty = alloc_empty_sheaf(s, gfp, alloc_flags);
2:  73eccf8075ca ! 2:  b738e1b022e1 mm/slab: handle __GFP_NOFAIL better with prefilled sheaves
    @@ Commit message
     
         Additionally, remove the __GFP_NOFAIL from the initial nomemalloc
         attempt so it really cannot end up with a pfmemalloc slab, as intended.
    +    Also set __GFP_NORETRY to prevent the page allocator from repeatedly
    +    retrying small allocations.
     
         For consistency, also adjust kmem_cache_return_sheaf() in case somebody
         would hypothetically call it with __GFP_NOFAIL. Just drop it
    @@ Commit message
         Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
         Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
         Link: https://patch.msgid.link/20261201-slab-ai-fixes-v2-2-7419dfbd3bac@kernel.org
    +    [ harry: set __GFP_NORETRY in __prefill_sheaf_pfmemalloc(), squashing
    +      Chris's follow-up fix ]
         Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
     
      ## mm/slub.c ##
    @@ mm/slub.c: static int __prefill_sheaf_pfmemalloc(struct kmem_cache *s,
      
      	gfp_nomemalloc = gfp | __GFP_NOMEMALLOC;
     -	if (gfp_pfmemalloc_allowed(gfp))
    +-		gfp_nomemalloc |= __GFP_NOWARN;
     +	if (gfp_pfmemalloc_allowed(gfp) || gfp & __GFP_NOFAIL) {
     +		memalloc_allowed = true;
     +		gfp_nomemalloc &= ~__GFP_NOFAIL;
    - 		gfp_nomemalloc |= __GFP_NOWARN;
    ++		gfp_nomemalloc |= __GFP_NORETRY | __GFP_NOWARN;
     +	}
      
      	ret = refill_sheaf(s, sheaf, gfp_nomemalloc);

-- 
Cheers,
Harry / Hyeonggon
