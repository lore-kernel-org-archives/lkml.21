Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213753;
	b=xUSJ/ay1uUFWNwiYMGFviScKt+lqxg5Ha0rgl8QGcTZf5jN4Xp9pTt7Xgs/tyWhcoTVt
	 0ux5i+8JC5sLvEXHkdHgtbozVrAot2WLSIGVpsm1gt91h3XlUu7jOcwUS0SVfe83UGwy9
	 P5mY2r2JMHMxYVoc1+0HVRP6e7s5zGfFfFZuzYUic5AbM7ERTp+FrV8oy4vVG42cQTvoE
	 /FXg6GhpPHbKwvxntXXUAnONzMPJHLsc/OacT9Dml7xAahpUGOOFNXQrYjKS9r95Yda4j
	 PI8uvMA+aMYsMPEVT1MMsRmRnxtaGVbi3+gdPLlXl1IZKEkT1YRYgRRf4D4CDccULIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213753;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3FU2Oh1nMSodPLTbeNlwOc1jRcaxPUq2s7CJTRYU/Gg=;
	b=0VGA8oJIOy9fQ7rihrc3pCmhAC8DNcF/dtImpo8YadoFDU9yAu3QJM3PuczjA53nAlyW
	 rEEoVZDuESz8S4N9mexXF6Ho2xCGmK7J8R5WBtJjwZ2gRR9HNBut2rkulWGVdDSYnjryX
	 ciSI7ZC5ZyqpaOnIJELfMRYoO/r3ZDSwswuvOy/FQTV3bcxumjI0kCUn8mMCiKgnnnhJI
	 4E34jmXOQd7tGrLJ0OsMWGunLhptJvLM57pP8nxaEkmJPVA9dx/KaobOJKq6zHDSHWWWp
	 5H7HpnxQLWk73FlhN4hgrW0HGvjayzLp3iLYv0n4rFw3cTd/IX2J0VZDyj1eUujR1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bWKXlp7J;
	arc=none smtp.remote-ip=95.215.58.77
Received: from mta1.migadu.com (out-77.mta1.migadu.com [95.215.58.77])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57DC606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bWKXlp7J
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kwAzKZ3JieD4eiSFaYtOdQIHuu48mfmVxKEoxAarzlo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797213749; v=1; x=1797818549;
 b=bWKXlp7JiTEBM8OzLT8uGDW+OW63iizn9Hh/drGCoHoZ3uYkq2Nvgu2y6WNWlpvmvzVUKpHe
 Vcg/VFhTZJSg4EgTR/jRpyZWhd0q4LEiTriHz74ZQoQ4gUjtyh2JvdL0aY4be/5PwlM+VysjuLZ
 HH9iuE3kkcbJZL9ZywV1Rd8A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 3f6f354c67aa7df2;
	Mon, 14 Dec 2026 02:02:29 +0000
X-Mizu-Trace-ID: 3f6f354c67aa7df2
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 10:02:26 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, kasong@tencent.com, david@kernel.org,
	hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev,
	shakeel.butt@linux.dev, axelrasmussen@google.com,
	yuanchu@google.com, weixugc@google.com,
	baolin.wang@linux.alibaba.com, yuzhao@google.com,
	kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
Message-ID: <ax9OJTwVmc21Gg4-@fedora>
References: <20261212091933.58467-1-baohua@kernel.org>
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
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>

On 12/12/26 at 05:19pm, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:

The gap is really tiny, while does exist.

> 
>     walker 1                          walker 2
>     ========                          ========
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first = true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] == NULL
>                                       iterate_mm_list()
>                                         first = true
>                                         reset_bloom_filter()
>                                           filters[gen] == NULL
>                                           filters[gen] = bitmap_zalloc()
>         filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
> 
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..73ec56bdc4eb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_walk *walk, struct mm_struct **ite
>  	if (*iter || last)
>  		reset_mm_stats(walk, last);
>  
> -	spin_unlock(&mm_list->lock);
> -
>  	if (mm && first)
>  		reset_bloom_filter(mm_state, walk->seq + 1);
>  
> +	spin_unlock(&mm_list->lock);
> +
>  	if (*iter)
>  		mmdrop(*iter);
>  
> -- 
> 2.39.3 (Apple Git-146)
> 
