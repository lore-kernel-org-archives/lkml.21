Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833577;
	b=ofvvlvK+AVs+WONog+f7dp/ZdHu3RZD7kAFMY6Pn2XvGhWDb4EnACIFvMBbng8W9tWPB
	 g4+YNv2PgxQ1rGGAIdD3Hm3fxpQlzpzexgh4fwqbdlzJ3NCZ/oNd/TqLCI6XX9C2BqmKp
	 ZtQq1FdSsCNhIaCnQF11TzbJeDESNdRda+/tBN/ri/kq21sQA94wKG/e5Wg02LdHsuPuC
	 LuhHHJgzoSe4BA/EOii/yPV+8t2w7dGPQFDrBN3x8IO3LpmMAFgyxw1ic9S/RXREPo/V0
	 +2QXhBY/HDc0dawvqoc8Hn/mXIHSrYveuzlYEgwiR8FwAavtuyvY0HdohFuJrxCK/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833577;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ugyu77fD7HMXk3OLanRYAGUtn0Fk4csW8E5WH/3QXhY=;
	b=fD6tyXl8ssLLy1o/R+uaYTVDAuOb/LdX3U3sB32Uc5bIlA740tl6oMkZW6pBcOvdhuJv
	 M5YVjtUbpefmoKbDP7YUWSF7dBda6yUHs/kPjP+WONcMmS5Hu9K4+hIFfZ42vS2hrXrUl
	 R5qJ3+4Ra7Z/lm1wpwMkK2Fr5C9VIJXShNhenhMd0a/MJ+zDBLCZkaNjMLP8wXtN8fmUv
	 mSx9v4Pos/MoD8lIWOFrn05axu4DLsnIeNB82/NL7eVWY39VKvLuOh+lxt+SeU5eXYEtc
	 1SpCTMVTHotdYogMNUnuKWX3I6CF46F+sSxbAVtl5IFTjPV5mNLi8B+7X5XrHV/HaZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ2OmdVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB77C606A688
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VZ2OmdVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196331F0092B;
	Wed,  9 Dec 2026 16:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833577;
	bh=Ugyu77fD7HMXk3OLanRYAGUtn0Fk4csW8E5WH/3QXhY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VZ2OmdVAjlU3J6QQeO+qqLR3uxVgYZ7yftDdADET6TFvvXSZtDIwqikqbuy7V4TK0
	 RGAFL1ToiQ8zZoSlR51RMx5LeoPZfON6xOYicoaW/ZrTI0OXJVuj3+HrFVLHBUurpY
	 A8t9h7a2wem6y6KwWsz87ZGUQmkp6ecXMsMgzcMsG2I3zLteupzF9+/JRmN8mhzHGo
	 970tMZJ02PZpJh6FrQpq2RrNqt8io2kk0Q19eAo7RmfGGOEzbOBAQUD5w+clCMGbyz
	 TB8+7TNgITxD672PV8/dP09Vl5DOLsCL6LC7Xl/LHRYgXm9I2zstnwVOzx3gxh43tf
	 xqKmGyE9Lccug==
Date: Wed, 9 Dec 2026 16:26:15 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, Dev Jain <dev.jain@arm.com>, 
	Rik van Riel <riel@surriel.com>, Qi Wu <shijing.wuqi@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Mel Gorman <mgorman@techsingularity.net>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour
 ALLOC_NOFRAGMENT
Message-ID: <axmArzXLaEZevTQ4@thinkstation>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-3-kas@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207182441.2810512-3-kas@kernel.org>

On Mon, Dec 07, 2026 at 10:24:37AM -0800, Kiryl Shutsemau (Meta) wrote:
> With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
> reclaim and compaction have failed.  A request below pageblock_order may
> take a page of its own migratetype or claim a whole free block, but not
> steal from another migratetype's block.
> 
> compaction_capture() ignores the flag.  Below pageblock_order it refuses
> only movable blocks to non-movable requests, so an unmovable request can
> capture a page from a reclaimable block and the other way around.
> 
> Under defrag_mode, order-0 unmovable and reclaimable requests compact at
> pageblock_order but capture at order 0.  They take the first page of the
> other type that compaction frees, mostly pages it flushes from the
> per-cpu lists.
> 
> This is the mixing defrag_mode is meant to prevent.  An unmovable page
> in a reclaimable block keeps the block from ever being freed whole.
> With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
> from a block of the other non-movable type.
> 
> Pass alloc_flags in capture_control and apply the rule of the freelists:
> under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
> of another migratetype.  A whole block is still captured, since the
> freelists would claim it too.
> 
> With the check, no such page is captured in the same test.
> compact_stall, compaction failures and throughput stay within run-to-run
> noise.
> 
> Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
> Reported-by: Dev Jain <dev.jain@arm.com>
> Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

>  mm/internal.h   |  1 +
>  mm/page_alloc.c | 10 ++++++++++
>  2 files changed, 11 insertions(+)
> 

-- 
Cheers,
Harry / Hyeonggon
