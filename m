Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913494;
	b=bSpRsHvGigGA6GnHs4KAhDPfLKtUSmKYZT92jlAsDCVaOzOut8OJInigGEITBatBBoG+
	 leUF12dA7k+r7KXxUtyEgGVRAWuuN9VkgPofXxnUhO17ATarsSJhSGB20wwShrYLivoo+
	 CwT0UAovFtPI2MCbiTbyF+qboioNxbtGIcBuoz41KtmGVqGUgl8vX7spDqHQqIOn8Cddw
	 9ve+XyATyEK5fxw9CMIHwC2WpQftllTVSm0ZMvKIj6NL2YeEWA5hYaboGBSgAtFBBJcj9
	 ye1THMIpnlJXiyG2tJdXeHYx15ydS6Ug1rSaapgUBCrVI6Xxu4ecfd+sAu9ldHAdTRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913494;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Omeie0LD0aaImzRsRd6EAw20aUN8KycsdomsCqQa+88=;
	b=Hnt5mD6J8ckfjFWpGW/3ghSovKGB+4Ar+6NP4K74WGtBUQnQXFN7zKf9neHWz33Ae8Dl
	 IOViQ5TzRKCi+1VLssZq77VxuLDJGIIKKk6igLTosI+UQRbQGYLw8ur48hAQt0fPqwpeR
	 i4b7/zXJnKnAtHr+om1UBJgxz8+gbIONVB9u6pKjXSqEqO+N9vxxNYMcsRYtd1mxjnnU7
	 nBRvbj7y68o3F179ZITcLo60voABQATuXRioysebruM4il8XAMtsbSznfEzIzgt3bAbno
	 R6oNR37W7/C6sLtWsdqRcrenL+E46orzawtF8d9lMwF5ueCh7H8sGviK1wdYNsyypag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1w4IRLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D503D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1w4IRLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 551061F0092B;
	Thu, 10 Dec 2026 14:38:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913494;
	bh=Omeie0LD0aaImzRsRd6EAw20aUN8KycsdomsCqQa+88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R1w4IRLgcMLVAu8drr+ZVzwbcgwtu4+N5fk8Yrbiyvemn/OZH5pBRJRkBEOXo2Hhp
	 4a4A2Sib7pbZMIlZDeIAS017AzTYHJaql0dLDTt2uDTjZAbVw/weH9IkAhQOWPcv9F
	 xB5tejKn8QTp65xsbWUF5xqM3k3D2gK0t95sZ+gDOlF8Dde7rCdZW8AX0DV2Bk7Cp+
	 fbgliSDHSYplAYCSIHaJNvplFwUZA4dHDmuOaTSz/0nrsGhCBDUcGz9ywgfkKWqXtC
	 1RsbTZHjv79v1mA6I9DWjBMrgyFDbNPihsHxoQvaWfOB9eYXhAo0OOoa3ufqzxVZkP
	 ouTFC5civIM1g==
Date: Thu, 10 Dec 2026 14:38:12 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axq4QHNOsF2dkE36@minisforum>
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

Why not set __GFP_NORETRY always if the page allocator keeps retrying
small allocations?

Whether @gfp has __GFP_NOFAIL or not doesn't matter here?

-- 
Cheers,
Harry / Hyeonggon
