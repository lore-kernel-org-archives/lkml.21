Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303048;
	b=zuQXgEZG4OYfVVmTs+0ryukuppDLEOkN0S4P5FeFCy84zHrU/V/sSHlOxHIVrBbjtW2u
	 ZeIPlWvaEEZVz7ETGCHfvRjVUpLLHEZwbT9JwqRA+VDzkTAjXetBSidK4T73ZohLEIm1m
	 7sQsYrRHK5JPVeRuGqolA3mSxzVBaMPFeNSnkX5bHjHpc5yVuBMVSct5GbqaOIBxCAtY7
	 V/v7rLMlvGFqvZHBLjAKpRSfbmIP3yGRc3PLOXXUo8Lx6LH7P7T50Yd6LZh6fI8XlZbFv
	 lFCa1aGP8szxd8+Wg5kmu2HzPVGODUbR3t8/CPtWkdG7MSuCYpZkBkVzBbbw4uyHNfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303048;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5m6QkLTGy1InuTiYAOeFUTzCqW8NppSuFPbWUqBRzJQ=;
	b=igTPUPTyWHzSM8IeBSJ4cNsPhu3DEajvOTVo7RMgrx9tv0vGjoA9wOm1i8YonVwfSENh
	 dL863zkJJYq00QRm0tiPOCtuDef4enanfsUI2+P1dcJR+O3YAevEwORdYd5M0u/4IaL9t
	 sB4gJIkkLkKofU6BYhUItbGjCsDdHu66FsYlglnvMXDyP6iJgRHl2dOC3uPoGsiIeaIHx
	 Iukk9EKo3IeKj1q2Z7onXbAiKdFmEK4OA/PQmsMCNZ4Yh7tHir8DbrFJkJA7zGIMChjOz
	 Bt0qSSH2U3/c/+aT2sViW36IFq0tNd5OMcoLTYdm2KtxFfWU3SdET7c7HubXQ45QT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uDybAR00;
	arc=none smtp.remote-ip=95.215.58.125
Received: from mta1.migadu.com (out-125.mta1.migadu.com [95.215.58.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171C2606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 171C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uDybAR00
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZanYCmIyxdr+DHBoUXunXPlmHvj7/QZTkrHq6OeISs8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797303045; v=1; x=1797907845;
 b=uDybAR00jf2pT6HrFFr8i9xcG249n/i8DjerqvR64jUzGkCoCOiMxOq3u4cY95FUDxNkgMxX
 flPC/K2Ne82uxbkTQoPg5JiHy8jCzTNo4okVeVny8XLiQelmi/U3HSG1GtzATm7z6DH4yFsdDPH
 Bs99s1ELI6QnkY7hofBXIFK0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5559807e4e36ccb4;
	Tue, 15 Dec 2026 02:50:44 +0000
X-Mizu-Trace-ID: 5559807e4e36ccb4
X-Migadu-Flow: FLOW_OUT
Message-ID: <1bf30fd3-831b-41b0-9217-e77dee364c21@linux.dev>
Date: Tue, 15 Dec 2026 10:50:37 +0800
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
Subject: Re: [PATCH v2] mm/mglru: Fix a potential memory leak in
 reset_bloom_filter()
To: "Barry Song (Xiaomi)" <baohua@kernel.org>, akpm@linux-foundation.org,
 david@kernel.org, kasong@tencent.com
Cc: axelrasmussen@google.com, baolin.wang@linux.alibaba.com,
 baoquan.he@linux.dev, hannes@cmpxchg.org, kaleshsingh@google.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, mason@kernel.org,
 mhocko@kernel.org, shakeel.butt@linux.dev, stable@vger.kernel.org,
 weixugc@google.com, yuanchu@google.com, yuzhao@google.com,
 Kairui Song <ryncsn@gmail.com>
References: <20261214200839.47372-1-baohua@kernel.org>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261214200839.47372-1-baohua@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/15/26 4:08 AM, Barry Song (Xiaomi) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
> 
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
> 
>      walker 1                          walker 2
>      ========                          ========
>      iterate_mm_list()
>        spin_lock(&mm_list->lock)
>        first = true
>        spin_unlock(&mm_list->lock)
>        reset_bloom_filter()
>          filters[gen] == NULL
>                                        iterate_mm_list()
>                                          first = true
>                                          reset_bloom_filter()
>                                            filters[gen] == NULL
>                                            filters[gen] = bitmap_zalloc()
>          filters[gen] = bitmap_zalloc()
> 
> Nothing points to walker 2's filter after that, so it is never freed.
> 
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
> 
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>   fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>   The patch was originally proposed by Chris and passed on to
>   Kairui and Barry by David.
> 
>   v1 -> v2:
>   - Use cmpxchg() and bitmap_free() instead of moving
>     reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>     This avoids a potential lock ordering inversion on PREEMPT_RT.
>   v1 link:
>   https://lore.kernel.org/all/20261212091933.58467-1-baohua@kernel.org/
> 
>   mm/vmscan.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   	unsigned long *filter;
>   	int gen = filter_gen_from_seq(seq);
>   
> -	filter = mm_state->filters[gen];
> +	filter = READ_ONCE(mm_state->filters[gen]);
>   	if (filter) {
>   		bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>   		return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_state *mm_state, unsigned long
>   
>   	filter = bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>   			       __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWARN);
> -	WRITE_ONCE(mm_state->filters[gen], filter);
> +	if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +		bitmap_free(filter);

Acked-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

