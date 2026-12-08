Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705519;
	b=V/zuns3Nd5Kslki45gBBa0GTaARo4xrvH908/Q520g2IGxBGJgIHG0vIiJyuPLhgD7Ik
	 wyG2UwPWGcs0l91+x92k1HqWKk77nd3AcNANc6IBeBNEcZ1zK0NGx5Fjd4+cRIm88xDIw
	 DmCybebSczLRbZE7dQcAHJzo4g+9br/12AByafpHjTXN3VBSjiDKhObwg9oLSdkALvs+C
	 RXXcYjUQf8ZrcjOWk1vMJ5XE5hj8oIVqJnFoQWDhnnWS9OLYfuNdazVWrGsPyk4nVwUyM
	 6uOnmamqes0/8DfF5WsLjoiRSAHIGkyW+cLfD6tzsyVdfm6uKqgcIHbYWXAlRQ1o5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705519;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HvoBIcKp0iqAbI29VwbOmKiFCFlV/p87Mrzgz+jJ4EY=;
	b=ZpwoTwp3jllGWTEQuDq+yU4JOVdiWoxZlfx5Z3Sn4HwABKhuEkLZC7Ha6zv+Orv63Qn/
	 2emWElHziOkSlmNZR2PNprZ4pL5E0mlH0EC9Xgv5KKn9/GSJtcwoUJ11jhg15ZVAbNsBy
	 gh61lsIOV3LY9JINfRqJca4FnIN+9XYTKHL6TVLsQ+akvq+pkdQ1X6w+ZWmx+TaZDK5E8
	 RFfxd1T/IYdty58qj5u4YBVPRQxj8o9vgv+ogUa+Pejoa7GCWw1wMskz4Sa+UTFuI8OKP
	 LOziSEMqtJ46lpWXki0mpR3oHQgsAYBHokNYpXp2hfoTzuKk5RP17Zwya7abw0dfSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dExEbjVW;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1EECB606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EECB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dExEbjVW
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EFFD21476;
	Mon,  7 Dec 2026 20:51:54 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CD87C3F7B4;
	Mon,  7 Dec 2026 20:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705517; bh=61A0lChBidtg+oIIlW764DV3FQ0LHZ8t1hBm7JfUatY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dExEbjVWv3OrpcOP7hRTTLBoMKlt6A0JwAJFEzMu+cf8z0/OC5sw9i2vO4JBGIrB/
	 Q5HA7Xp1EOqureGvdosh1htmEk/mwTkLXTL5plxysSoJbm7Ihb+6w5BLuLF+kqx5Z+
	 q7yF++5BxC5K6cLpLdR8NjG2H2i9gsn9P/KUswDw=
Message-ID: <95e45817-169a-43b2-af7f-61bf29336743@arm.com>
Date: Tue, 8 Dec 2026 10:21:49 +0530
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
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
To: Zi Yan <ziy@nvidia.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner
 <hannes@cmpxchg.org>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
 <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <561A9649-888E-4DF9-956D-817010DD0FC8@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 08/12/26 3:19 am, Zi Yan wrote:
> On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:
> 
>> With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
>> reclaim and compaction have failed.  A request below pageblock_order may
>> take a page of its own migratetype or claim a whole free block, but not
>> steal from another migratetype's block.
>>
>> compaction_capture() ignores the flag.  Below pageblock_order it refuses
>> only movable blocks to non-movable requests, so an unmovable request can
>> capture a page from a reclaimable block and the other way around.
>>
>> Under defrag_mode, order-0 unmovable and reclaimable requests compact at
>> pageblock_order but capture at order 0.  They take the first page of the
>> other type that compaction frees, mostly pages it flushes from the
>> per-cpu lists.
>>
>> This is the mixing defrag_mode is meant to prevent.  An unmovable page
>> in a reclaimable block keeps the block from ever being freed whole.
>> With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
>> from a block of the other non-movable type.
>>
>> Pass alloc_flags in capture_control and apply the rule of the freelists:
>> under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
>> of another migratetype.  A whole block is still captured, since the
>> freelists would claim it too.
>>
>> With the check, no such page is captured in the same test.
>> compact_stall, compaction failures and throughput stay within run-to-run
>> noise.
>>
>> Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
>> Reported-by: Dev Jain <dev.jain@arm.com>
>> Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
>> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
>> ---
>>  mm/internal.h   |  1 +
>>  mm/page_alloc.c | 10 ++++++++++
>>  2 files changed, 11 insertions(+)
> 
> LGTM. One nit below. Thanks.
> 
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> 
>>
>> diff --git a/mm/internal.h b/mm/internal.h
>> index 887412565150..b8b16ec8fa0a 100644
>> --- a/mm/internal.h
>> +++ b/mm/internal.h
>> @@ -903,6 +903,7 @@ struct capture_control {
>>  	 * original allocation order so prep_new_page() is consistent.
>>  	 */
>>  	int order;
>> +	unsigned int alloc_flags;
>>  	struct page *page;
>>  };
>>
>> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
>> index 0d637b993df0..0bc2c81fe8f8 100644
>> --- a/mm/page_alloc.c
>> +++ b/mm/page_alloc.c
>> @@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
>>  	if (migratetype == MIGRATE_HIGHATOMIC)
>>  		return false;
>>
>> +	/*
>> +	 * Under ALLOC_NOFRAGMENT the freelists give a request below
>> +	 * pageblock_order only its own migratetype, or a whole block to
>> +	 * claim. Do not hand out what they would refuse.
>> +	 */
>> +	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
>> +	    order < pageblock_order && migratetype != capc->migratetype)
>> +		return false;
> 
> (alloc_flags & ALLOC_NOFRAGMENT) && order < pageblock_order is used
> in multiple places across page_alloc.c and compaction.c. Does it make
> sense to add a helper? No strong opinion about it.

Exactly what I was thinking.

Reviewed-by: Dev Jain <dev.jain@arm.com>


> 
>> +
>>  	/*
>>  	 * Do not let lower order allocations pollute a movable pageblock
>>  	 * unless compaction is also requesting movable pages.
>> @@ -4224,6 +4233,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
>>  		.zone = NULL,
>>  		.migratetype = ac->migratetype,
>>  		.order = order,
>> +		.alloc_flags = alloc_flags,
>>  		.page = NULL,
>>  	};
>>  	int compact_order = ac->reclaim_compact_order;
>> -- 
>> 2.54.0
> 
> 
> Best Regards,
> Yan, Zi

