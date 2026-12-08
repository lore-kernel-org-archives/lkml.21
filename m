Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705912;
	b=Kxm8BR2+dzZyN9ltZPTiCPDp1YrWh+PEU4MUwsWA4L5FSpUYcVC8UKknfsXZkhMzLUh5
	 wFf51fjAb2eHA1F8bIg8hIfngyA+MoPYxEiSfsPmvvepz0eXDae4MlX1uiz2A1H4n3n0J
	 Dhojk7ZLlhQAf8k8AGa1AWw080qOEGIH5KTmCREQ9aaRnzqVRk2Od25HihQ33ltyF6xEi
	 Vod23eT6rGti9e02r05j3fkIJ+88JzWHlGMAA1qT55KGF1Z2lExCvT4yH+zSuB9RKFhBP
	 4NYp3oASqaZAEucINbDCBPCruxAhGwEpvQyU9skU2IDolnb+bA7az3q+7MiMfXvgR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705912;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5WmE+57s6K5xS6iWixDE1Q9bM9NW03EJXm9/TaAU95o=;
	b=JXW24Begf1ODrZ+5IJIHyMcZIEZTTuMDNmeANyghkTx7gUVsynJUWl7At2hZQUICak3d
	 DUSNrOGxeUAeg10c/ZLc7juGmtvZ2Ke2Yxs7RTnuCUdYIH39gPJUB1z3ORKbBegXfBnmS
	 LbGbkqpkHcNH2LwJk3PlXbpgyyaLzMj0iIkhJcI50rkJNNmORLj5/MF1VN2CAHspY8j69
	 aAkAMMxf3Hw6pvKD3EsTZC9gS6Zhc6+4wPtBoU6uQeKIpQ19atc/s/0L1Psk6Sk/R1dbE
	 FVGv9peTBja9cUDbdIuFq7osJ86vi4enXRybLxLxeQ6UpKd41NBZFu0+wBpHMN3lLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A5pLsnyG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4DBC4606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:58:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=A5pLsnyG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 971001476;
	Mon,  7 Dec 2026 20:58:28 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 81ED93F7B4;
	Mon,  7 Dec 2026 20:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705911; bh=aqRKr0VSTQ/F9tJekjJZ6Oh6ZPdZjBAoqU6QzdC7Z6s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=A5pLsnyGulXdRF6eln0kH0LRy8v3BC8xu5mlTiOuS/BpZXfNIfV+E2eX4ubnCXreH
	 8UOXpm32tsdOeEYMaEzq+i5Bhm9JCmXpLRmse1+MpbPvugyiBSQLfarRnQ3lAvoVhE
	 SALL2SMSKSWAt+y1sA4dWjhNI/XhhAmiKeqdk4+c=
Message-ID: <0d1ccc51-278f-49f2-b290-8feb8635c25f@arm.com>
Date: Tue, 8 Dec 2026 10:28:23 +0530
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
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Zi Yan <ziy@nvidia.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 07/12/26 11:54 pm, Kiryl Shutsemau (Meta) wrote:
> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
> 
> Preparation for converting a whole block taken by compaction_capture().
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index 0bc2c81fe8f8..bcd984d4ef70 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -545,6 +545,17 @@ static void set_pageblock_migratetype(struct page *page,
>  				  PAGEBLOCK_MIGRATETYPE_MASK | PAGEBLOCK_ISO_MASK);
>  }
>  
> +static void change_pageblock_range(struct page *pageblock_page,
> +				   int start_order, int migratetype)
> +{
> +	int nr_pageblocks = 1 << (start_order - pageblock_order);
> +
> +	while (nr_pageblocks--) {
> +		set_pageblock_migratetype(pageblock_page, migratetype);
> +		pageblock_page += pageblock_nr_pages;
> +	}
> +}
> +
>  void __meminit init_pageblock_migratetype(struct page *page,
>  					  enum migratetype migratetype,
>  					  bool isolate)
> @@ -910,17 +921,6 @@ buddy_merge_likely(unsigned long pfn, unsigned long buddy_pfn,
>  			NULL) != NULL;
>  }
>  
> -static void change_pageblock_range(struct page *pageblock_page,
> -				   int start_order, int migratetype)
> -{
> -	int nr_pageblocks = 1 << (start_order - pageblock_order);
> -
> -	while (nr_pageblocks--) {
> -		set_pageblock_migratetype(pageblock_page, migratetype);
> -		pageblock_page += pageblock_nr_pages;
> -	}
> -}
> -
>  /*
>   * Freeing function for a buddy system allocator.
>   *

