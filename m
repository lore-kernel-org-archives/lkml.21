Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735376;
	b=n1G+z+ZbFCJVDINp2VX+Z7FMU6YvXQtvphNaGVn6aDeFFkqY4WmErSWSBQPDmUIxhQc5
	 qJ86qSroTyYKnHhEDF/Ep1AkREAlLY5uxor3l0pa2J/Tsfq7/6HyzwbYhCB4hFIP9i3Nc
	 6+m7GOnNbQOC6PrdDq4mZzl0XUyZ8KbMoSUjlN7oUn5c+cf3LjSoqZ7LA6Qc4epg/exyz
	 mwU34yHK0FnRZy+yrmmGa/GbRtHf9YAm3Taw2vSKNJ580vUgDFgQT6UDPxAX/aWEH1YE7
	 dO1B6vhxxAefGg6Bw5mWHY5rGzw5a2xs7X/qFptpbDytpUv6spzvOxqJ4OqDkE++mnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735376;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=p9TTmvJuKvWrQH6pnV1JRdO7guMltmkGwwF5lGbV+f8=;
	b=LG0t6zlIq47hnS9MZSwZ6OfnT7k4kJUF4huyxKRVc9QSOTGxnOrd5zQG1kmOOCMYj9Ys
	 wMDALfHJ5iWRAFgj39VWsJIkhuSopCVeRl2WLUJaTtiJPy0ydZvgZe605M2tkhHaaS7an
	 PIvIZzJjh7V6vksDw2WjCN6GQnt+3pnqza0hd+ttTWcMhh/ST/rLFePHvTCuFBda4LBNO
	 8u8H3W90gkwH1csrNnmSje2L1vhbt+5oWUF2ceK5Mu8lT1Z1ru7wu/qXU3r0Qhk7H+5Xm
	 j5jQCoNU/i8TRZbxPYFce9evBcFQa87KEkzpjZCUhSUk+6LbPHnYnONN6ShVqqAjuKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itHLOZf9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3B5606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itHLOZf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB531F00936;
	Tue,  8 Dec 2026 13:09:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735375;
	bh=p9TTmvJuKvWrQH6pnV1JRdO7guMltmkGwwF5lGbV+f8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=itHLOZf9+64wxinwBmFlgWTyP91OOlqXbWul4H/KaMvRk4ZIH7z9oskc7kbOPZUUz
	 cchZZSQxLeHe7HgYYsZFSww4NNJlGFBn8f0XQu36EVgZ4jphC5pUgPGG0dUjBWhhUi
	 SNDM2ZOzccY1IUPiS8yUVStiGtGsix3RNjVthw6BORcVKsnRnGtapZE/j9rdtXO45B
	 yf9fwFlqX6IFKrlgujuSRoSYs/q7C3y88vWtFVlRYKe0xp9LtLYqOkfXGdCsQvCPjm
	 ES1/lU0dzgUeJ/0v0k/mDkmYjYOR+M+F5I6eCCFcBHuVVv4i91Kj4R0zaxbn2MJFiu
	 Lp7Whf8SEOAMQ==
Message-ID: <cb58bcad-ba56-443a-8f1c-1c7542230661@kernel.org>
Date: Tue, 8 Dec 2026 14:09:29 +0100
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
Subject: Re: [PATCH 0/4] mm: page_alloc: compaction_capture() fixes
Content-Language: en-US
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261207182441.2810512-1-kas@kernel.org>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 19:24, Kiryl Shutsemau (Meta) wrote:
> compaction_capture() gives a page that compaction frees straight to the
> compacting task.  It skips some of the rules the freelists apply to the
> same request:
> 
>   1. It hands out HIGHATOMIC pages.  This is Qi Wu's patch as posted [1],
>      with Dev's Reviewed-by and Qi's reproduction in the changelog.
>   2. Under defrag_mode it ignores ALLOC_NOFRAGMENT, and gives an unmovable
>      request a page from a reclaimable block and the other way around.
>   3. Move change_pageblock_range() up, no functional change.
>   4. It does not convert a whole block it gives to another migratetype,
>      as try_to_claim_block() does.
> 
> Patch 1 stands on its own and carries Cc: stable.  Patch 4 depends on it:
> without it, a HIGHATOMIC block would be converted.
> 
> Rik, patch 4 also covers what your RFC 5/5 [2] does: a non-movable
> request taking a whole movable block.
> 
> Based on page_alloc/for-next (3a3f1990c9a4).
> 
> [1] https://lore.kernel.org/all/20261129142350.123923-1-shijing.wuqi@linux.alibaba.com/
> [2] https://lore.kernel.org/all/20261007021250.1665929-6-riel@surriel.com/
> 
> Kiryl Shutsemau (Meta) (3):
>   mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
>   mm: page_alloc: move change_pageblock_range() up
>   mm: page_alloc: convert a whole block taken by compaction_capture()
> 
> Qi Wu (1):
>   mm: page_alloc: do not capture HIGHATOMIC pages
> 
>  mm/internal.h   |  1 +
>  mm/page_alloc.c | 44 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 34 insertions(+), 11 deletions(-)
> 
> 
> base-commit: 3a3f1990c9a48692390417564353039996709381

Merged to page_alloc/for-7.5/defrag_mode, thanks!

The cleanup suggested for 2/4 can be separate.
