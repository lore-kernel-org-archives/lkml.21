Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805805;
	b=OzGIoGUjst5YgOybeqhLg57hhwsyJTiVXCvCeY7qhA3CkAB4MEKPvxmqDc9VA/QpA6Ca
	 qLj+icMvJLevEXdDHxhUtx/oLY2rFCsKURbjONSNe2L97I4aWnWDwu0N9TPF65nJx7bSg
	 PtYE0HNu098Y10aVCi95GBvJBoqldG4UyhhURCKuwUtRSPZsJtYMztTU+/IydTmpSzMiO
	 jBeMoYxNMrzFx6UCTk6bxpzcfNY3UkPinbYlN5tJQqiRIx+nOl9crqbfklczCSyn8XMJF
	 8oDf+FFbrWJJJ5A5FOr7p17ETIBCJ2xpPNCVrYLNNHuXTFnq2ZQJJimhlvV6xr/kYyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805805;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7cMbLdW4J60mmbTPPj6eRwb3zvl2lyBq5TeTdeazM14=;
	b=bsCFT3QYGwcOIgUD+UGgR82ImgZKHJWXu4ZoPfic53nELj42dKVYd3lxrwibBRfBDDkF
	 QNeSftx6nfauw1ZPI4HesDgqRkybIz1uz0olKWPE6SuGZ/wo/YLG8lN3AecDrgDZqyWwg
	 uUSApJLwBKqTWohTJfZIsFP4rEmkI4Ow4vQ3Pnv4/iZ0i4SYqLorBC3SjB+wzN78PXzHE
	 hXc6XfXP74zCLNUbUms4Xfwud4L2HE4RhCJ+BkbYaGXVLCKbFQkEVy+zMXaeSKPV+HJsv
	 a+znLNbOdkspuWorVEF0lENIl0tPNzqJ60QL5x1A2ZFxb48VX9fJwm7lDmwTf59IFCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia9eooN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD416606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ia9eooN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEF11F00A04;
	Wed,  9 Dec 2026 08:43:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805805;
	bh=7cMbLdW4J60mmbTPPj6eRwb3zvl2lyBq5TeTdeazM14=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ia9eooN6OHf/+3gZRNC2ZagkeSeI/jwRhwOFW5AJ9KNQ7X17ee4iXJ/lP66tWTVTO
	 oWOAUWo9PVVvJN1hgzgMcxDkdhQkQk7i3FJReSzsoho1/VMrotOKhxBatxGHC5RJnn
	 q3RBImW/NtPTsry4Yi3wtCMfnVtn/IjlylDwg98hd0EvPlPMGlSC1eWYGCUe//Dswp
	 9absqk7nYBkw/8A2KJnlC4KPkNIqP0AHgJJ4GPeQtyOMO3r1VhrmNh3/OISm/wnhQl
	 1v2NvbqZSGe/baPxd7shTGrgNTLpvNx3Yh4GILozNlRihpqr5hpQgIcf0CKYIkF6ul
	 RcTTnXPuYnyCA==
Message-ID: <642d5255-78d0-48fd-9946-ab801315cccc@kernel.org>
Date: Wed, 9 Dec 2026 09:43:19 +0100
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
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
To: Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usamaarif642@gmail.com>
Cc: "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hm I wanted to Cc the defrag_mode gang here, but forgot, so doing it now
at least.

On 12/8/26 7:12 PM, Vlastimil Babka (SUSE) wrote:
> Sashiko reports that alloc_pages_bulk_noprof() does not ever set
> ALLOC_NOFRAGMENT despite the comment saying that it can be set.
> The biggest impact of this omission is for the defrag_mode, but it can
> also lead to unintended ZONE_NORMAL fragmentation where the regular
> allocation would fall back to ZONE_DMA32 instead.
> 
> Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
> The downside might be worse performance of bulk allocations once
> pcplists are exhausted, but that's the intended tradeoff of
> fragmentation protection, especially with defrag_mode.
> 
> As a side-effect, ALLOC_KSWAPD will also be added, which may result in
> try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
> do that.
> 
> Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---
>  mm/page_alloc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa905f8e4889..79c236636ca7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -5227,12 +5227,14 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>  		goto failed;
>  #endif
>  
> -	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
>  	gfp &= gfp_allowed_mask;
>  	gfp = current_gfp_context(gfp);
>  	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
>  		goto out;
>  
> +	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
> +	alloc_flags |= alloc_flags_nofragment(zonelist_zone(ac.preferred_zoneref), gfp);
> +
>  	/* Find an allowed local zone that meets the low watermark. */
>  	z = ac.preferred_zoneref;
>  	for_next_zone_zonelist_nodemask(zone, z, ac.highest_zoneidx, ac.nodemask) {
> 

