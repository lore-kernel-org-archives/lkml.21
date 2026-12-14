Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271433;
	b=ON5gM24JR32oklQR89KVIZ/56IiAU9JkDln5iCoOmI/h3QOHfwTxJB8NP89UA37f0Ocq
	 JIv52tnoVAB81CfZMVgV+nqRAua1vbBrXQHGcHCKVKp0whc6TFp8dSEO69V7EIW75jfYD
	 LE3ItGKDTQ9zUaDZl8V/o2VeMPmsalPtukImmAep5OpoKNuiXY4IsZ3wg8ol+eEQKm6af
	 foH/PfyA/rUI/dNZsalWylol4lAtD09cWJSRTCJazZwd9gBSdsL+psXt1S7nryGnZgIFb
	 coOfGVAbNRzKIcR/Ys0DKJct6xFSbp21OaWAsR/jQLb1aqjqvmEVGUpcsMJXyDz6Q0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271433;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zK4YF71Vs8EfSgBg3WuJLkIRCR1ZhnvBI7tnvMt1UUA=;
	b=qY3BzUXJfQSZd4AllvZDEMeNHRmu1liFqn5UVQ1hAr614pNO0lL0+C93MenHHiUX8iNt
	 7nKuXtaG/vKPBQI9G+V7ETkApkEdF1ZShhvexFTXrHRP4sirB4HPgpJmvtR6WAFf6ITMY
	 GgNPtsGs3oY8VOOdwaOgclau9Hcc49RRxQGEG8UND2hjFUZwCnM2KQh5uWYYawlkX5gsH
	 RolHIpDDhuQpdzrnd2sWzK+9niuxcnTe5lc9z35OKFWaChnq2e09IgxA6kd1IeagI9UPj
	 lqm8Hg/nLDmFAyc8NozjhATFCF2NjOqoKPbHbQrVQm+13NK6dsrl9irN5TQN5c+tgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZNLcUGwO;
	arc=none smtp.remote-ip=91.218.175.113
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3AB606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZNLcUGwO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=arDenZeNzO7hBQhaYBR+ctnfRKyoo+VFFDmQv/eJgTM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797271430; v=1; x=1797876230;
 b=ZNLcUGwOcK+qSvPXBesDAs+Ic+ZcAjhqB40xtAl483LhLXERxKnXqPW4YhGZ8v8ZF1VWNcds
 +G2i/HFoLzgR8aef8Si87Xjx7rIJ+MtdzuzZwODsoZ1sTfE+dQ/10FTTZlhUlrmb3wZs5ftvQoY
 YmgXiACF5pvA5p65JgtvUzK0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a3e5de99d435d700;
	Mon, 14 Dec 2026 18:03:49 +0000
X-Mizu-Trace-ID: a3e5de99d435d700
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:03:48 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <ayAsfxOoj6oqo_Cq@linux.dev>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>

On Mon, Dec 14, 2026 at 06:17:28AM -0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> apart from waking kswapd, the retry can't do better than the atomic
> attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> In theory, another task (e.g. kswapd) can free pages in the meantime,
> which would let the second attempt succeed. But in a VM with
> vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> succeeded.

Here we know how many second attempts failed but no idea how many succeeded,
right?

> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the free
> list, as the existing failure path does. Callers outside of reclaim are
> left unchanged and keep the fallback.
> 
> Previously, the futile second attempt was made without __GFP_NOWARN,
> and at Meta this led to O(100k) warnings per day across the fleet.

I don't see __GFP_NOWARN in the second allocation attempt in latest mm tree.

> 
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
>  mm/swapfile.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index bad1e45878cc6..759bb5746aa11 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
>  
>  /*
>   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> - * then fallback to sleeping allocation.
> + * then fallback to sleeping allocation outside of reclaim.
>   */
>  static struct swap_cluster_info *
>  swap_cluster_populate(struct swap_info_struct *si,
> @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
>  					      __GFP_NOWARN, true))
>  		return ci;
>  
> +	/*
> +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> +	 * watermark as the atomic attempt, so it is unlikely to do better.
> +	 */
> +	if (current->flags & PF_MEMALLOC) {
> +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> +		spin_unlock(&ci->lock);
> +		return NULL;

What's the consequence of returning NULL (or allocation failure) here?

Overall I think this is fine as only swapon, hibernation and DRM shmem writeout
can call here outside of reclaim context. We just need to clarify in the commit
message what's the worse that can happen with allocation failure here in the
reclaim context.

> +	}
> +
>  	/*
>  	 * Try a sleep allocation. Each isolated free cluster may cause
>  	 * a sleep allocation, but there is a limited number of them, so
> -- 
> 2.53.1-Meta
> 
