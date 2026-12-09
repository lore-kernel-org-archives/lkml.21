Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790325;
	b=2pLPeeMyblXjzAWZC6OJ0SAb6Yxab4i+XaX96p5iQz1R2M3BAxsVkWKwbKKVRPoyCefb
	 tOGrAjWe0tmr01qxBbLRPf+fHJuIcOOPwUHt5/t5yWn4i5i3AGCfyEYX9fWbofgXw638p
	 vnJ00s3RwP8iwBqrT/3/P67iEeuS3dnk8YWYj+42A/kwny7OaMInBa2cauRbo7IW4yawB
	 t4erCerRpA+cB3aN+f9m54CmcJ4pRgLJ/yluDbg+WQDI61Uao8qT1krYa8R4R2zMwYkbq
	 9/MVwCWGuvDkDFWpVZnfsK0uoDrPprvSYw02qpGMqCKfREPzhqlSW90e6+R2ILZJBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790325;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WaJ21rpgl40yO5c3YTAf4j+Xc7CH4Y637NvbNMDMl0g=;
	b=HpaxyqTQt7xZyP9tknBBiPV2CUdb1tl1H/y5E/W5Ox6Oh46nwFUwYvQOKWEAkZd1TLDC
	 6+wCLenZA1d5xUAiRdCaiPnvtQoaQxYi15gkGD+hXmXLZEyptuv/4yKuYBFYkuTeU84ET
	 KQS33gHYcgtsZu/LwC5kSHTYAYClkV8Ijuqp8v0JoKJFJEdejWIogpkqD99ljeKXM9h0C
	 hRRHY5U4x/tH/8jHEOQNXVFxJmPHnTq3AT944XldTANQp1x2d3m4QlTAINUdw2m5nYdNx
	 sjkRer4X/q13UBThnTqt//8ebYnRhOE65tSNuMJGmIi+Rvxq0rQKaw2NS/SeKQQ+hlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fm378XrI;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73BE2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Fm378XrI
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AF4AF1476;
	Tue,  8 Dec 2026 20:25:20 -0800 (PST)
Received: from [10.164.148.68] (MacBook-Pro-3.blr.arm.com [10.164.148.68])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 37F363F7B4;
	Tue,  8 Dec 2026 20:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796790323; bh=iiDEYAI3RHtmrDvWbQbnWK8l8DLjs519n2auGEMtIIU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Fm378XrI6o8H50TAwSPI1a+7tZ4plvPnsfh4Li6Z8okAronwibCu/JXiArm3CS61d
	 DKZ8PgtLA9iLHQiQGtJOhMuiKuiLkjYI7uwk2Ee6IrgT6e+Os7WzQESJX6ar1rvhgH
	 XVm8MQvjchugBsx+ACE/aPugCV2l/84ihjoc7EBQ=
Message-ID: <d03c2f8f-a74e-4cec-843d-83b83725d6c2@arm.com>
Date: Wed, 9 Dec 2026 09:55:11 +0530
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
Subject: Re: [PATCH] mm: page_alloc: add no_partial_pageblock_steal()
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261208222127.3297234-1-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261208222127.3297234-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 09/12/26 3:51 am, Kiryl Shutsemau (Meta) wrote:
> __rmqueue_claim(), compaction_capture(), __compact_finished() and the
> two watermark checks all open-code the same test:
> 
>     (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order
> 
> It is one rule: under ALLOC_NOFRAGMENT, a request may not take part of
> another migratetype's pageblock.  Give it a name and document it in one
> place.
> 
> No functional change.
> 
> Suggested-by: Zi Yan <ziy@nvidia.com>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


> Zi suggested the helper and its name in the review of [1]; Vlastimil
> asked for it as a separate patch.
> 
> [1] https://lore.kernel.org/all/20261207182441.2810512-3-kas@kernel.org/
> 
>  mm/compaction.c |  3 +--
>  mm/page_alloc.c | 14 +++++++-------
>  mm/page_alloc.h | 12 ++++++++++++
>  3 files changed, 20 insertions(+), 9 deletions(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index 7312f7515c53..aba9f274d847 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -2366,8 +2366,7 @@ static enum compact_result __compact_finished(struct compact_control *cc)
>  			return COMPACT_SUCCESS;
>  #endif
>  		/* An ALLOC_NOFRAGMENT request may only claim a whole block */
> -		if ((cc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -		    order < pageblock_order)
> +		if (no_partial_pageblock_steal(cc->alloc_flags, order))
>  			continue;
>  
>  		/*
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index cd2c80343778..0598f66cfc22 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -755,8 +755,8 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  	 * pageblock_order only its own migratetype, or a whole block to
>  	 * claim. Do not hand out what they would refuse.
>  	 */
> -	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
> -	    order < pageblock_order && migratetype != capc->migratetype)
> +	if (migratetype != capc->migratetype &&
> +	    no_partial_pageblock_steal(capc->alloc_flags, order))
>  		return false;
>  
>  	/*
> @@ -2415,7 +2415,7 @@ __rmqueue_claim(struct zone *zone, int order, int start_migratetype,
>  	 * i.e. orders < pageblock_order. If there are no local zones free,
>  	 * the zonelists will be reiterated without ALLOC_NOFRAGMENT.
>  	 */
> -	if (order < pageblock_order && alloc_flags & ALLOC_NOFRAGMENT)
> +	if (no_partial_pageblock_steal(alloc_flags, order))
>  		min_order = pageblock_order;
>  
>  	/*
> @@ -3694,8 +3694,8 @@ bool __zone_watermark_ok_mt(struct zone *z, unsigned int order,
>  			continue;
>  
>  		for (mt = 0; mt < MIGRATE_PCPTYPES; mt++) {
> -			if ((alloc_flags & ALLOC_NOFRAGMENT) &&
> -			    mt != migratetype && o < pageblock_order)
> +			if (mt != migratetype &&
> +			    no_partial_pageblock_steal(alloc_flags, o))
>  				continue;
>  			if (!free_area_empty(area, mt))
>  				return true;
> @@ -3726,8 +3726,8 @@ bool __zone_watermark_ok(struct zone *z, unsigned int order, unsigned long mark,
>  			 long free_pages)
>  {
>  	/* Serving an ALLOC_NOFRAGMENT request needs __zone_watermark_ok_mt() */
> -	VM_WARN_ON_ONCE(order && order < pageblock_order &&
> -			(alloc_flags & ALLOC_NOFRAGMENT));
> +	VM_WARN_ON_ONCE(order &&
> +			no_partial_pageblock_steal(alloc_flags, order));
>  	return __zone_watermark_ok_mt(z, order, mark, highest_zoneidx,
>  				      alloc_flags & ~ALLOC_NOFRAGMENT,
>  				      free_pages, MIGRATE_MOVABLE);
> diff --git a/mm/page_alloc.h b/mm/page_alloc.h
> index 58386512ea03..3ea75a1225c6 100644
> --- a/mm/page_alloc.h
> +++ b/mm/page_alloc.h
> @@ -63,6 +63,18 @@
>  /* Flags that mean GFP_ATOMIC */
>  #define ALLOC_MASK_ATOMIC (ALLOC_NON_BLOCK|ALLOC_MIN_RESERVE)
>  
> +/*
> + * Under ALLOC_NOFRAGMENT, a request may not take part of another
> + * migratetype's pageblock: that would mix types in the block.  It may
> + * take another migratetype's free page only by claiming a whole free
> + * block, i.e. at pageblock_order or above.
> + */
> +static inline bool no_partial_pageblock_steal(unsigned int alloc_flags,
> +					      unsigned int order)
> +{
> +	return (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order;
> +}
> +
>  /*
>   * Structure for holding the mostly immutable allocation parameters passed
>   * between functions involved in allocations, including the alloc_pages*
> 
> base-commit: ec6c8a0ab68ef39ba62c8965c25571f34380797a

