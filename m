Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094646;
	b=gSyln4JazLvZxiKu1bkg+BMyy2HbJ9RFIezdnHWfxhQx9XutKzq43F4IxzYfTGIn94vQ
	 VPeEOnfksKVyFH80NTwdykNAN4vL79V/rlqk0ntSD25GE1UJ0GPFRFfMGhHWpC5D1NwfX
	 ZNbMaIP6iiTWViFPOwEUveUTxiYpPmkd365ZVqyF2HUV90rO84HCYOBM68Qx49WlD+P/v
	 i8G6w0rrBMDJad2IRcKC1kIJ2zZuLc722hTBleftZ2bK7kFWA7PThqN6jUMtPupwb9yNX
	 c9p7T1X0pZ5Tz9qVTJFSQ7M+2Wzp+rPEM0wew6+5TK18+hEdrhqQb6fnCrz0i1xoBaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094646;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8T51NY3NKiLJzOQQ9gSL2zzJQrhVq6sTKYcwqY7jAxA=;
	b=ZHWu/zNzh8zORD3M6wtc46J6+zG5zDkHydIQMiplQXFUkkYtfH79JPW9ZhLRcYBYABLq
	 TAqviGx6gkozwqAyZGswryqf/2pWQqFyjcZgWCEQZQ7mCKKAFjPW1WoVk4sATPj6klFRJ
	 8Kvj3PVSRUVOW7hyFfpz5M9jppB1UAK4vhamFM8Q7nLXJ4e7AUZji2GikugkAUiZ6U84y
	 RNWlMUIBCituXEFq7qBpuwKgyfrvhxdAdzrVz7Tx3V54glAfIxFXgaDjC4DuwNGO/FSSh
	 RU2MOLmDgmiTJYQCkSw7pdSQe1POqQHKxep70gqj5oUzS+/VUQa/oMgf1wJUYlrOMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MJizJV9k;
	arc=none smtp.remote-ip=91.218.175.106
Received: from out-106.mta0.migadu.com (out-106.mta0.migadu.com [91.218.175.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1E3606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MJizJV9k
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=i9FucOzCRTbACTDu4awSZzNV0UzXjY5YLJDr0u/xTiM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798094642; v=1; x=1798699442;
 b=MJizJV9krfDLtZDTc0I5PhRS5CU1aPkauk4OlSD2bdu4Ote3V70UMNtaldHq4MwQc7aE+c6n
 YIykYDP+7ARW9O0lmn4yesNTqvqI6GXNDiVYpX+uopVJRkbdubD6eWWUtNTvg28xtwHamw3wEAq
 8nDrBGzc6OeavnOdUcHSonlc=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e5ea0a178b73d2ed;
	Thu, 24 Dec 2026 06:44:02 +0000
X-Mizu-Trace-ID: e5ea0a178b73d2ed
X-Migadu-Flow: FLOW_OUT
Message-ID: <ab1aa783-b72c-4367-9eea-cfbcd9366657@linux.dev>
Date: Thu, 24 Dec 2026 14:43:51 +0800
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
Subject: Re: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during boosted
 reclaim
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Bo Zhang <zhangbo56@xiaomi.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
 <20261216084713.3037720-2-liuxiang.277@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 4:47 PM, Xiang Liu wrote:
> Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early when
> sc->priority == DEF_PRIORITY.  Because boosted reclaim exits after the
> first pass (at DEF_PRIORITY) when no pages are reclaimed,
> lru_gen_age_node() never ran its min_ttl OOM check during boosted
> reclaim.  That commit removed the early return so that protection is
> always calculated on the first pass, inadvertently exposing boosted
> reclaim to the min_ttl OOM check.
> 
> In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
> only when pgdat_balanced() is already true (if the node is actually
> imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
> reclaim).  For boosted reclaim, balance_pgdat() clears both
> sc->may_writepage and sc->may_swap before calling kswapd_age_node().
> Immediately afterward, lru_gen_shrink_node() bails out via:
> 
> 	if (!sc->may_writepage || !sc->may_unmap)
> 		goto done;
> 
> without scanning any memcg, and balance_pgdat() breaks out of the loop
> because no pages were reclaimed for the boost.
> 
> However, because lru_gen_age_node() still runs with sc->may_swap == 0,
> get_swappiness() returns 0 and all anonymous folios are ignored.  As
> also described in the Sashiko bug report:
> 
>    "Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0)
>    on an already-balanced node, balance_pgdat() clears sc.may_writepage
>    and sc.may_swap.  Unlike lru_gen_shrink_node(), which skips reclaim
>    when !sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still
>    runs with sc->may_swap == 0 (forcing swappiness to 0 and ignoring
>    anonymous pages) and sc->priority == DEF_PRIORITY."
> 
> When min_ttl_ms is enabled on an anon-heavy workload with very few
> evictable file folios, kswapd can trigger a false OOM even though the
> node is already above WMARK_HIGH, swap space is available, and no
> shrinking will take place.  Note that capping priority at
> DEF_PRIORITY / 2 (64 pages per memcg) alone does not prevent this when
> evictable file folios are below 64 pages.
> 
> In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
> < 64 file pages, ~172 MiB free (well above the ~10 MiB high watermark),
> and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
> boosted reclaim even with patch 2 applied.  With this patch, 11 boosted
> rounds returned early without walking memcgs or invoking OOM.
> 
> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
> and avoids a wasted cgroup traversal.  Skipping
> mem_cgroup_calculate_protection() here is safe because
> lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
> shrink_one() under these flags, and non-kswapd reclaimers calculate
> protection themselves in shrink_one().
> 
> Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
> Cc: <stable@vger.kernel.org>
> Reviewed-by: Barry Song <baohua@kernel.org>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---
>   mm/vmscan.c | 7 +++++++
>   1 file changed, 7 insertions(+)

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

One nit below.

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..fc8153cadeec 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -4557,6 +4557,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
>   
>   	VM_WARN_ON_ONCE(!current_is_kswapd());
>   
> +	/*
> +	 * lru_gen_shrink_node() bails out immediately in this case, so skip
> +	 * both the cgroup walk and the min_ttl OOM check.

Better to explain the actual reason here, or just say:

/* See comment in lru_gen_shrink_node() */

Thanks,
Qi

> +	 */
> +	if (!sc->may_writepage || !sc->may_unmap)
> +		return;
> +
>   	set_initial_priority(pgdat, sc);
>   
>   	memcg = mem_cgroup_iter(NULL, NULL, NULL);

