Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622598;
	b=Z/eVLTSIpH8gPDwDChd56HqXEg/rQv/DDvhfBB0AgDdOzRSwtitgo9J1w3a1e7W2EH1Z
	 rmfK9Z/1mDP7sNVbHpcAzBzeb2lquD8rIgVW7HnqIDRnmG6Y2g6xMGx9QfGsqZE/GrZ/Q
	 sCqHqtCeyZDhZNmjSTqJ2A0izKklEmEW1iY2uoXgkcFMmBdMLgzb9vEwjq5w9/KbZ7ecZ
	 vnG6MvlYpq2lYNN0tdnBlU3+bNtqqPaxS9XOkXus1v0Mre8qPAVYMaXYQ8HNYl8Xg/DcH
	 wcc3DO/d5qrQ8IE+uzbce7Wn++Sqx/7iiYkZ73fBJoqiuTmOEENR/JnT14wlHBIHl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622598;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LTPlEN16b2dJbqpp9w/JJUeR5X3uWYVON0cBxpKcA3A=;
	b=mGFv0v54K6oegQ98myR7V7IvFFpaIfSdKa++bPHio6WNTuMT5IHP9oLRZJ7yG54XfX+i
	 cM6j9LKFm7/IHjRapGqwCQ1I12WzhATzaAMDmM8/j91A94j6ZCZ/Oc1fvwvQKPzztRAzd
	 onAbdIFcZKChX6aY1p5znkRC9xrNHPWWlkozgA87ytJ3VUYjj0dFwSu1lSYWhZYDovPBr
	 dXEoWfIOzEdvQvMjiErLLbRIVJvJQaGMQMhX/Mad5gbAMcLBXSTKr7dX5HfOtinhCkKvz
	 dIhEbF3nRat+oKiJMR+ne1T0Gi26BpdpLL3EkZYYLFFXF1H96eXKb1hVrYwsU4GyYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="t6/KQquJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A962D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A962D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t6/KQquJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B44E143D;
	Wed, 30 Dec 2026 01:23:14 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1A6C53F673;
	Wed, 30 Dec 2026 01:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798622596; bh=BE+rFXY7g8iGsGiNsOnBrG8KbKqG7BzoWOen8Zmoo3w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=t6/KQquJQApdGDUR2+2MfEOI3Kkrk8mHHzOZqXiBEncprF3ul4a/uYvn/Br1bEVOq
	 63Na3++hzp8Nztlibl4PP3jdpFniLxD0gs/XrhpzWUhTHSWgrDJa3JUN810nzy0eEP
	 MI+9mSC09mgS8CT/gZV+QLYq+M2jcfV1clfPR0Ng=
Message-ID: <28e97554-e0d3-4603-be79-9dffbddf1426@arm.com>
Date: Wed, 30 Dec 2026 14:53:10 +0530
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
Subject: Re: [PATCH v2 2/2] mm/page_alloc: do not accept memory proactively
 before watermarks are set
To: Pankaj Gupta <pankaj.gupta@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>,
 Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, pankaj.gupta.linux@gmail.com
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
 <20261211131648.280549-3-pankaj.gupta@amd.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261211131648.280549-3-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/12/26 6:46 pm, Pankaj Gupta wrote:
> Zone watermarks are set in init_per_zone_wmark_min(), a postcore
> initcall. Until then accept_memory_to_wmark() accepts one
> MAX_PAGE_ORDER page (4 MiB) on every call, and it is called before
> every page allocation. So early page allocations accept memory that is
> not needed, which defeats lazy acceptance.
> 
> Make accept_memory_to_wmark() do nothing while the watermarks are 0.
> Add accept_memory_for_alloc(), which accepts one MAX_PAGE_ORDER page in
> that case, and call it only where an allocation cannot be satisfied.
> 
> alloc_pages_bulk() no longer accepts memory and retries after a failed
> watermark check while the watermarks are 0. Accepting memory does not
> change NR_FREE_PAGES, so the retry could not succeed.
> 
> Memory accepted before the watermarks are set, SEV-SNP guest with
> 19 GiB of memory, before and after this change:
> 
>                                       4 possible CPUs    255 possible CPUs
>                                       before   after     before    after
>   CONFIG_DEFERRED_STRUCT_PAGE_INIT=n  3.0 GiB  20 MiB    13.6 GiB  48 MiB
>   CONFIG_DEFERRED_STRUCT_PAGE_INIT=y  1.0 GiB  16 MiB    2.3 GiB   44 MiB
> 
> Fixes: 800f1059c99e ("mm/page_alloc: fix memory accept before watermarks gets initialized")
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>  mm/page_alloc.c | 48 ++++++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 40 insertions(+), 8 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index adba323ba894..524c5c27bc22 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -301,6 +301,8 @@ static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
>  static bool page_contains_unaccepted(struct page *page, unsigned int order);
>  static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  				   int alloc_flags);
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags);
>  static bool __free_unaccepted(struct page *page);
>  
>  int page_group_by_mobility_disabled __read_mostly;
> @@ -3927,7 +3929,7 @@ check_alloc_wmark:
>  		if (!zone_watermark_fast(zone, order, mark,
>  				       ac->highest_zoneidx, alloc_flags,
>  				       gfp_mask)) {
> -			if (accept_memory_to_wmark(zone, order, alloc_flags))
> +			if (accept_memory_for_alloc(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/*
> @@ -3964,7 +3966,7 @@ try_this_zone:
>  
>  			return page;
>  		} else {
> -			if (accept_memory_to_wmark(zone, order, alloc_flags))
> +			if (accept_memory_for_alloc(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/* Try again if zone has deferred pages */
> @@ -5316,6 +5318,7 @@ retry_this_zone:
>  	if (unlikely(check_retry_zonelist(zonelist_iter_cookie)))
>  		goto failed;
>  
> +retry_pcp:
>  	/* spin_trylock may fail due to a parallel drain or IRQ reentrancy. */
>  	pcp = pcp_spin_trylock(zone->per_cpu_pageset);
>  	if (!pcp)
> @@ -5337,6 +5340,12 @@ retry_this_zone:
>  			/* Try and allocate at least one page */
>  			if (!nr_account) {
>  				pcp_spin_unlock(pcp);
> +				/*
> +				 * Unaccepted memory counts as free in the
> +				 * watermark check, but cannot be allocated.
> +				 */
> +				if (accept_memory_for_alloc(zone, 0, alloc_flags))
> +					goto retry_pcp;

Do we really need this? In case of !nr_account, we call the single
page zone allocator, and that accepts memory for us.


>  				goto failed;
>  			}
>  			break;
> @@ -8052,13 +8061,8 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  
>  	wmark = promo_wmark_pages(zone);
>  
> -	/*
> -	 * Watermarks have not been initialized yet.
> -	 *
> -	 * Accepting one MAX_PAGE_ORDER page to ensure progress.
> -	 */
>  	if (!wmark)
> -		return try_to_accept_memory_one(zone);
> +		return false;
>  
>  	/* How much to accept to get to promo watermark? */
>  	to_accept = wmark -
> @@ -8076,6 +8080,28 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  	return ret;
>  }
>  
> +/*
> + * Accept memory after the watermark check or the allocation itself has failed
> + * for @zone.
> + *
> + * Returns true if memory was accepted and the allocation should be retried.
> + */
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags)
> +{
> +	if (list_empty(&zone->unaccepted_pages))
> +		return false;
> +
> +	/* Bailout, since try_to_accept_memory_one() needs to take a lock */
> +	if (alloc_flags & ALLOC_NOLOCK)
> +		return false;
> +
> +	if (!promo_wmark_pages(zone))
> +		return try_to_accept_memory_one(zone);
> +
> +	return accept_memory_to_wmark(zone, order, alloc_flags);
> +}
> +
>  static bool __free_unaccepted(struct page *page)
>  {
>  	struct zone *zone = page_zone(page);
> @@ -8107,6 +8133,12 @@ static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
>  	return false;
>  }
>  
> +static bool accept_memory_for_alloc(struct zone *zone, unsigned int order,
> +				    int alloc_flags)
> +{
> +	return false;
> +}
> +
>  static bool __free_unaccepted(struct page *page)
>  {
>  	BUILD_BUG();

