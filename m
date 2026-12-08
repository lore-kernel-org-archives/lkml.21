Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707241;
	b=qEahaI7uIcC6hQWltY5zIyiyqalZG2EDRCAD6rAWqbHe3yZoz6KS9DYSBSOApsEUFf5t
	 8Jlgvz8X+b3/4XbWGjW7YYFqEQWGXpRMbeeI3/1ugVIrZqBMevEHDrJx1/tCocAOlSBPB
	 4HlVDEQ2UOZIW4bPs6uBWfKX8hfNrue8Uj1D1loV2oTonvonDDHsC9FOqf3Atxk/62AdS
	 p38B2pe9UU7gn7BMG7QVTBIDJxxqv8J7iNxNXtevJyVMZc4tIldngMYG4uur8KlgbZmiv
	 XfJv1Xm+BS6jT9WYgVeZpJ6jW+ll002GGWlIgfl/wNbJG/lt3POaymLFmfSguZOedTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707241;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=O9MhJqbIGAN9h3WxvCh0C5sBz7bJ49rIbtT2HajOpS4=;
	b=qqFS8Rqf9qqoZdWPYUa0Ic52hx5nDsOPCYoiQQUxUv9MKUMuek65mMI4esYJyP0nVyo0
	 YeY1IFC8XFKK/vEpnr+IKaQaGPJMw5qHgFpJn0piiox3RahOlvAVFTbAupYL0wpIFPMKo
	 J3Gi729N7k+fi6dDm6Sr0p+PAnv4OdvusOfsAjBCnonNwO+xy2+1mNsyGa42/8UakG4PZ
	 3IXepWqSlcPix6EGr89hCv/Evdme/b75P/22UUXo+vpTmBhV6L6dqs9xw22p+BQwPespM
	 ZYWPbwOM+uUOyNP117s4dKUn2M9yurf6q2Wc+dCsECKvy6jArCEd8ExMaFyX2YmSc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FgmWxAMs;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0528606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0528606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FgmWxAMs
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67A821476;
	Mon,  7 Dec 2026 21:20:37 -0800 (PST)
Received: from [10.164.19.53] (unknown [10.164.19.53])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 35B6C3F7B4;
	Mon,  7 Dec 2026 21:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796707240; bh=TO4BFR2DKmahC1sVevKJuFkm1bUQpR/9NVL8aUbXZhA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FgmWxAMsO6zM8fnIpvucZUbYMt95qUAvArhr79gcG/txMxYIkia6dw0Zc3zVaKVvp
	 egm4ZsX/w/rb6Y6eOE59QNLiYhgc/PG/TzvykG2AgIEYsX5IhHqmI86PmqXfJcGIot
	 Ple1ju7yEWfsLlJH/aXOJKIjKBfDhRtfCWH1/eok=
Message-ID: <87c971ea-33a8-4a36-b93a-3193866733e0@arm.com>
Date: Tue, 8 Dec 2026 10:50:32 +0530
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
Subject: Re: [PATCH 4/4] mm: page_alloc: convert a whole block taken by
 compaction_capture()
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
 <20261207182441.2810512-5-kas@kernel.org>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261207182441.2810512-5-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 07/12/26 11:54 pm, Kiryl Shutsemau (Meta) wrote:
> When the freelists give a whole free block to a request of another
> migratetype, try_to_claim_block() converts the block to the request's
> type.  compaction_capture() hands out such a block without converting
> it.
> 
> That is harmless while the allocation is freed whole.  A partial free
> puts the pages on the old type's freelist.  A THP that captured a whole
> unmovable block and is then partially unmapped returns its pages to the
> unmovable freelist.  Unmovable allocations fill them next to the THP's
> remaining movable pages, and the block can no longer be compacted into a
> huge page.
> 
> On a full 16G VM with slab churn and defrag_mode, THP faults capture one
> to six whole unmovable or reclaimable blocks a minute.  They take 67 to
> 171 such blocks a minute from the freelists, which convert them.
> 
> Convert the block as the freelists do, for any pair of types.
> HIGHATOMIC, CMA and isolated blocks are never captured, so they are
> never converted.
> 
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Reviewed-by: Dev Jain <dev.jain@arm.com>


>  mm/page_alloc.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index bcd984d4ef70..be4f1c07b5c2 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -774,6 +774,14 @@ compaction_capture(struct capture_control *capc, struct page *page,
>  		trace_mm_page_alloc_extfrag(page, capc->order, order,
>  					    capc->migratetype, migratetype);
>  
> +	/*
> +	 * The freelists convert a whole block they hand to another
> +	 * migratetype, see try_to_claim_block(). Do the same, so that
> +	 * pages freed from it later go to the right freelist.
> +	 */
> +	if (order >= pageblock_order && migratetype != capc->migratetype)
> +		change_pageblock_range(page, order, capc->migratetype);
> +
>  	capc->page = page;
>  	return true;
>  }

