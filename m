Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798697656;
	b=BqeEb/RSII1TqiPZpFrvpooDXZsaRx5uKZmObM9FsWRk5pFZvm7rGMWGSpfMkDuHKHwG
	 8j2uSYVT9pzXj/bFdA4ZH3Ea7XWKWpRKwWVNooZmTVXyK0CMhlmG9D9X/EpTA60Lfcn6D
	 t6nGWpPiVsF2Q3QsQpEjLN26rhiPLMiPKAk3UhTZu5kj/t8HUQLHrGLpCPKoSUrghhI3g
	 sjg3EKGgU3MY2SLNPevrK8wCG4n8FKyg8iXMw4k9OB0WeOpo/IYSAes0jrQhq8cy+i/jr
	 6Zn1Sq1YagGmi3NSzB5nCIvUgs4XTct1JbBjQ1ruI30Y4K9DGrd4JZTFmzhul7k9z8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798697656;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=18pES211sX2glj3B4xKekj8pqyCSJ8T7r/XVPya6WGQ=;
	b=C676Oy8oSjo65KnbB+k/EBQnzvWIUeSqCKwImNjYbreogHsaBYhNuNrP7jTR+9qmoBd0
	 iQoEjsp1GGG3SR3gdi3Qly6+ikfSTY71j9PVHu5vITTJ3PXMeo9oNcopy15LrJTeYceT8
	 StrLuIQo6KVMH5bJgMMBN1+9zGo9BAE1+QaJ8Vyl40+Clveb7wWA49fRd7R62cIAgcu8J
	 xrOtczhBHdDnkdqJO1F8m+nsV3MYUcUL4uFqpikBJVj3/EVce6kKAyC5Cj8dFYs1ljrax
	 tCcSEjZgfVKyi7Y1B7OIPVfv9wVBG+kiQ3VHO/4rw3/+OdMudDY+hYImy5BYaWXT2Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SYRoe25g;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 94404606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94404606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=SYRoe25g
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C6479497;
	Wed, 30 Dec 2026 22:14:11 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4B3443F85F;
	Wed, 30 Dec 2026 22:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798697654; bh=K0GQhBBqTWcOJTFvB32fSVsW6H4dUMcBrOlhzDCy2H0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=SYRoe25gYeLdt3uYuArSRw8YTOEsWDOf3rTnINTFT9zpO13ZWBhx+1IdXhoEz/+i2
	 xeSD1b0EXUZQti94NaDdfZz4HGidvUGeBvurXW39nhL2+mOjvSb5VYralBropu5ywB
	 uFMQdH8dscx61FcNgyts+yCOgrdlbrA3k9BStVlU=
Message-ID: <0c622c58-3e17-4e30-9890-5b4665dd8cbc@arm.com>
Date: Thu, 31 Dec 2026 11:44:08 +0530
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
Subject: Re: [PATCH 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before
 taking zone->lock
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
 <20261230123826.288731-3-ck@hitmux.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261230123826.288731-3-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 30/12/26 6:08 pm, Cao Kai wrote:
> fast_isolate_freepages() and fast_find_migrateblock() currently check
> !data_race(area->nr_free) before acquiring zone->lock, even though both
> functions only scan area->free_list[MIGRATE_MOVABLE]. When free pages at
> a given order exist only in other migrate types (such as
> MIGRATE_UNMOVABLE or MIGRATE_RECLAIMABLE), area->nr_free is non-zero and
> compaction repeatedly acquires and releases zone->lock only to find the
> MIGRATE_MOVABLE freelist empty.
> 
> Pre-check data_race(free_area_empty(area, MIGRATE_MOVABLE)) instead so
> empty MIGRATE_MOVABLE freelists are skipped without taking zone->lock
> and without touching area->nr_free, which is updated for all
> migratetypes and typically sits in a separate cacheline on 64-bit
> systems (verified with pahole on x86_64 with MIGRATE_TYPES == 5:
> free_list[MIGRATE_MOVABLE] sits at offset 16 within struct free_area,
> while nr_free sits at offset 80, 64 bytes apart and thus in separate
> 64-byte cachelines).
> 
> Keep the data_race() annotation added by commit da6d4940b75e
> ("mm/compaction: annotate data race for zone->free_area[order].nr_free"):
> although free_area_empty() uses READ_ONCE(head->next) via list_empty(),
> locked freelist reorderers (list_cut_before(), __list_cut_position(),
> and list_rotate_to_front()) update freelist->next with plain stores, so
> data_race() remains necessary for KCSAN. Any transient false-empty or
> false-non-empty reading remains benign: both helpers are opportunistic
> fast paths where skipping an order simply tries other orders or falls
> back to linear scanning, while a false non-empty read merely acquires
> zone->lock and observes an empty list.
> 
> Instrumenting both helpers under fragmented order-9 THP direct
> compaction with unmovable/reclaimable slab pressure (1 GB 4-vCPU KVM VM,
> linux-next next-20261221) shows substantial lock avoidance where
> area->nr_free != 0 while MIGRATE_MOVABLE is empty (skipped / checks):
> 
>   Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
>     fast_find_migrateblock():   586 /  1,033 (56.7%; 1T 62.3%, 4T 43.9%)
>     fast_isolate_freepages():   471 / 10,464 ( 4.5%; 1T  2.4%, 4T 12.7%)
>   Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
>     fast_find_migrateblock():   965 /  2,504 (38.5%; 1T 31.1%, 4T 47.5%)
>     fast_isolate_freepages(): 1,252 / 46,599 ( 2.7%; 1T  1.4%, 4T  4.8%)
>   Concurrent THP + slab churn (5 runs):
>     fast_find_migrateblock():   227 /    812 (28.0%)
>     fast_isolate_freepages():   153 /  8,237 ( 1.9%)

These numbers are unreadable, what do you mean by 720 MB frag?
What is 5x 1T? What is 4.5%? Please explain these.

Otherwise patch looks good to me.


> 
> Signed-off-by: Cao Kai <ck@hitmux.com>
> ---
>  mm/compaction.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index 42e490d36..2a1bffcfd 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -1604,11 +1604,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
>  		unsigned long high_pfn = 0;
>  
>  		/*
> -		 * Opportunistic lockless check.  A false non-zero is fine, we
> -		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * Opportunistic lockless check.  A false non-empty is fine, we
> +		 * inspect the freelist under the lock.  A false empty is fine,
>  		 * we just miss this order.
>  		 */
> -		if (!data_race(area->nr_free))
> +		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);
> @@ -2040,11 +2040,11 @@ static unsigned long fast_find_migrateblock(struct compact_control *cc)
>  		struct page *freepage;
>  
>  		/*
> -		 * Opportunistic lockless check.  A false non-zero is fine, we
> -		 * inspect the freelist under the lock.  A false zero is fine,
> +		 * Opportunistic lockless check.  A false non-empty is fine, we
> +		 * inspect the freelist under the lock.  A false empty is fine,
>  		 * we just miss this order.
>  		 */
> -		if (!data_race(area->nr_free))
> +		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
>  			continue;
>  
>  		spin_lock_irqsave(&cc->zone->lock, flags);

