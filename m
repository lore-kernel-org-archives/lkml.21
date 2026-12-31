Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696004;
	b=RbQsQ+mt7RGqeIOhkMY7tu4+cPDFp6cgdrPg2/ZJu+FfG1iUCalS39rXcKJLpCLBvbYw
	 gjdOQWAf0zyaW8pGGxNWwwhWsfJ21ih4wzu9DBz1fx8kOFWt48IW5C5qbq3FsKRsCwU9+
	 +F7M71LDTHgFnx7EUkRr1bHa0Qbmnp58c4JNGywk6ZvcYX7ASMfcaAz3WIJZqShmc0Dfk
	 YgnizvcWVuZgEKmtX/JV6jiM18Vx2S/oVzC2qXGi6x+tAp2DTVIuw1nu51W3axj77R/36
	 0Ig9kI4r13t7kKmX04kblwf3srCCXSE03AaRNAwMEJ8dpHoa/ofUpHBgvoWwhZl9qaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696004;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=o1CyFaN1bpZ5UcF/8iyiUUP4mmh/eluzFyJlFsDEnz4=;
	b=QOKDdrRADfLE57qArv7tN2rEk2q2Ezu4XxDuvFAJdCxCsJJakU378YZEEDYIQFQ8Ymin
	 dgZEn4MeynBxofD/BFWtsNCeKL38QXFI53QUa1gUDDL0qTlQ4yEp4G8llvrAGZmKy0f/U
	 FEescqHoM3tQwDtFRW2+Hrcc7ay9r8kcu+50kui/PD1UEsMD7/ErzHbx8jw3wlnynczNl
	 LHr1qKNY1tiZB1WF46DJBt+v4+lHrzC+TkSHCa2vNSSfSdM6W6z53+7W/vk2E3rUBwt3R
	 0ZVckxKogKxuAAwuocSabSxipzWTweqrvFfHnk9wKn3piRgkJFxGjdkCANqlr7Y8/gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vu6FNB5m;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1850B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1850B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vu6FNB5m
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 54816497;
	Wed, 30 Dec 2026 21:46:39 -0800 (PST)
Received: from [10.164.19.63] (unknown [10.164.19.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BE2213F85F;
	Wed, 30 Dec 2026 21:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798696001; bh=p7BXpDbrvUN9ZijsMYQCTBI9wQXIFlo0RvA8QSpnmrA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Vu6FNB5m97H4Zb1IKgo0JGCW2mBaC8gEzmenUh1A9gbhE3NK/551/PquESTn37wAc
	 GQeAIbaR7N055/hYQnOfXfExaw7xi2LeGnD1Ch9Fw9XJsvnbLXlQdjGwfL3MyVUoU0
	 ODnGU/XPdGnZXe8+mCnb8kz8ujjPljEW+nneFkwI=
Message-ID: <bfc75517-96a8-40ba-8e92-43086d9a6fde@arm.com>
Date: Thu, 31 Dec 2026 11:16:36 +0530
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
Subject: Re: [PATCH 1/2] mm/compaction: skip no-op move_freelist_head() in
 fast_isolate_freepages()
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
 <20261230123826.288731-2-ck@hitmux.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261230123826.288731-2-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 30/12/26 6:08 pm, Cao Kai wrote:
> In fast_isolate_freepages(), when the reverse scan over the
> MIGRATE_MOVABLE freelist exhausts the list without breaking and no
> fallback high_pfn candidate was found, freepage points to the list head
> sentinel. Passing that sentinel to move_freelist_head() on a non-empty
> freelist fails the list_is_first() check, so list_cut_before() cuts the
> entire freelist into a local sublist (transiently leaving
> freelist->next == freelist) and list_splice_tail() immediately restores
> the exact same order.
> 
> Guard move_freelist_head() with !list_entry_is_head(freepage, freelist,
> buddy_list) to avoid these redundant pointer writes under zone->lock
> and to prevent the transient false-empty window on the freelist head
> visible to lockless free_area_empty() readers such as
> __compact_finished() and __zone_watermark_ok_mt().
> 
> Under fragmented order-9 THP direct compaction in a 1 GB 4-vCPU KVM VM
> on linux-next (next-20261221), instrumentation confirmed this non-empty
> head-sentinel path triggers across all tested workloads (hits / locked
> order scans, with total fast_isolate_freepages() calls):
> 
>   Deterministic direct compaction (720 MB frag, 5x 1T + 5x 4T):
>     176 /  9,993 locked scans (1.8%, across  9,778 calls)
>   Deterministic direct compaction (760 MB frag, 5x 1T + 5x 4T):
>     1,883 / 45,347 locked scans (4.2%, across 43,199 calls)
>   Concurrent THP + slab churn (5 runs):
>     614 /  8,084 locked scans (7.6%, across  7,408 calls)
> 
> Signed-off-by: Cao Kai <ck@hitmux.com>
> ---

Makes sense to me. I think we should move the !list_entry_is_head()
check into move_freelist_head() itself.


>  mm/compaction.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/compaction.c b/mm/compaction.c
> index b4031348a..42e490d36 100644
> --- a/mm/compaction.c
> +++ b/mm/compaction.c
> @@ -1651,7 +1651,8 @@ static void fast_isolate_freepages(struct compact_control *cc)
>  		}
>  
>  		/* Reorder to so a future search skips recent pages */
> -		move_freelist_head(freelist, freepage);
> +		if (!list_entry_is_head(freepage, freelist, buddy_list))
> +			move_freelist_head(freelist, freepage);
>  
>  		/* Isolate the page if available */
>  		if (page) {

