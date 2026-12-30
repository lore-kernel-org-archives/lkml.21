Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621539;
	b=0T12qFuX0I+xOPFHIjOoXV5LbOK0J42wezVs44orEei8TIlJiP215mmxajuCioMtgRRs
	 ojwlTaYzznODsZgNYKsdHOVZeKDekKDy3HSQDzp1R3gAlfsM0D77RDQrWpcg9IPKyyXnr
	 6OXBTWgBk0R1bI7MMqhmCA+B4/FEz3xt7FKVYsYs8rgDG4Tt8k0hkBfjCwKqiTSZ6GJRY
	 eD8tNJRsz5iElJWIw4n1XI33kRQ32uzvNBqrLV+IwJuXAhr7cCvoC5Rf5d2QAWbe3Ou/S
	 qmmBVPdOZjE+tBlkFQ/h0Ts3kRm8tOx5uzmuSedlQjhNuyrHpQzc/iFu/Q3ikEU7MQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621539;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CvVdIKuy5QsAJWnDmg+cktU//69XPk/oxOnShnZUfVM=;
	b=e/ATWIRBYz/BJPzGqWilyPcja4lu3Q0dY53D4mjtS1LPjN2K2RqJk2gN8WwK3mVVZoMw
	 lf1sX6ubTaiS+mvc1CsnbIi/lSGanaJ5zyMju3WY3MLkIUSR47NNKjU1neRIAp3gRHvr9
	 nT/sozQWFFQsfJdiFaI5gpNfKd/uKUwB/AYIShz9Gfi/Lr/APpZcRdtP6eaiWCtS8e4Mi
	 WwWCH7RMqLFbNxRRvT+Cmnu60F+kF69enVV+jUWH7Z3/iXH7RsFFpzDW1fCcOde07kQLr
	 5rHwXaIb/Z2oINMkJ8QP5+m422/eZz9NoaeV3N6cnMh+aqSAqowma9tGnaU59bDAo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nJdKdr1f;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 579E1606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579E1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nJdKdr1f
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AEFA1143D;
	Wed, 30 Dec 2026 01:05:34 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AB0B13F673;
	Wed, 30 Dec 2026 01:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798621537; bh=rIdetX+RO1BreyoNqDVl6yyoSepp5sYNmKuCo2e21Ok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nJdKdr1ffQ4tLMTC0TVdYAglYwjhs/gcJcELIpraAS9Iu9ddGlyDYi8cNYAqTp6Wb
	 9IgYcRhpD2aHkxH10l3vLll0+GrpQC6HiewQfjzTxVhc3brkIejxksc9URW/9JErRX
	 4i0hNQR89YxHBLuCSbbdvJ3DUdgQKX6S7PqLrdzE=
Message-ID: <d4bded4e-75ee-4a15-8714-9e6f382ad3c6@arm.com>
Date: Wed, 30 Dec 2026 14:35:30 +0530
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
Subject: Re: [PATCH v2 1/2] mm/page_alloc: rename cond_accept_memory() to
 accept_memory_to_wmark()
To: Pankaj Gupta <pankaj.gupta@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Kiryl Shutsemau <kas@kernel.org>, Tom Lendacky <thomas.lendacky@amd.com>,
 Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, pankaj.gupta.linux@gmail.com
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
 <20261211131648.280549-2-pankaj.gupta@amd.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261211131648.280549-2-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/12/26 6:46 pm, Pankaj Gupta wrote:
> cond_accept_memory() accepts memory until the zone is back at its promo
> watermark. Rename it to accept_memory_to_wmark() to say what it does.
> 

You could rename this to accept_memory_to_promo_wmark() to say
*exactly* what it does :)



> No functional change.
> 
> Signed-off-by: Pankaj Gupta <pankaj.gupta@amd.com>
> ---
>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 2fef4092c913..adba323ba894 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -299,8 +299,8 @@ EXPORT_SYMBOL(nr_online_nodes);
>  static unsigned long alloc_stall_warn_jiffies = INITIAL_JIFFIES;
>  
>  static bool page_contains_unaccepted(struct page *page, unsigned int order);
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags);
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags);
>  static bool __free_unaccepted(struct page *page);
>  
>  int page_group_by_mobility_disabled __read_mostly;
> @@ -3902,7 +3902,7 @@ retry:
>  			continue;
>  		}
>  
> -		cond_accept_memory(zone, order, alloc_flags);
> +		accept_memory_to_wmark(zone, order, alloc_flags);
>  
>  		/*
>  		 * Detect whether the number of free pages is below high
> @@ -3927,7 +3927,7 @@ check_alloc_wmark:
>  		if (!zone_watermark_fast(zone, order, mark,
>  				       ac->highest_zoneidx, alloc_flags,
>  				       gfp_mask)) {
> -			if (cond_accept_memory(zone, order, alloc_flags))
> +			if (accept_memory_to_wmark(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/*
> @@ -3964,7 +3964,7 @@ try_this_zone:
>  
>  			return page;
>  		} else {
> -			if (cond_accept_memory(zone, order, alloc_flags))
> +			if (accept_memory_to_wmark(zone, order, alloc_flags))
>  				goto try_this_zone;
>  
>  			/* Try again if zone has deferred pages */
> @@ -5286,7 +5286,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
>  			goto failed;
>  		}
>  
> -		cond_accept_memory(zone, 0, alloc_flags);
> +		accept_memory_to_wmark(zone, 0, alloc_flags);
>  retry_this_zone:
>  		mark = wmark_pages(zone, alloc_flags & ALLOC_WMARK_MASK) + nr_pages - nr_populated;
>  		if (zone_watermark_fast(zone, 0,  mark,
> @@ -5295,7 +5295,7 @@ retry_this_zone:
>  			break;
>  		}
>  
> -		if (cond_accept_memory(zone, 0, alloc_flags))
> +		if (accept_memory_to_wmark(zone, 0, alloc_flags))
>  			goto retry_this_zone;
>  
>  		/* Try again if zone has deferred pages */
> @@ -8037,8 +8037,8 @@ static bool try_to_accept_memory_one(struct zone *zone)
>  	return true;
>  }
>  
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags)
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags)
>  {
>  	long to_accept, wmark;
>  	bool ret = false;
> @@ -8101,8 +8101,8 @@ static bool page_contains_unaccepted(struct page *page, unsigned int order)
>  	return false;
>  }
>  
> -static bool cond_accept_memory(struct zone *zone, unsigned int order,
> -			       int alloc_flags)
> +static bool accept_memory_to_wmark(struct zone *zone, unsigned int order,
> +				   int alloc_flags)
>  {
>  	return false;
>  }

