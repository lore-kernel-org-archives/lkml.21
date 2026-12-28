Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425056;
	b=L40HlJ5Atrt7RmtPUlbc6XnFr0zFUq32fjSYyCyZNK3P0+0UNsEs4E+RRwZm1YH4iVgP
	 t50zUdqy7/FdJyWjK4/GvugZUaVB//umW08CzkEqrWatzMC5KkW7AZ7FeqACdWVSP1V/N
	 eNB5fm/EoxzQGelnyyGM79wufcrYtJqolbvjVaV05+T/C4AkqtPsNQaYdgL1NLgvkrV9m
	 KkpJsvxVG75qYJxugIbp0q4/Uqh/B7qvlZI52aEacSXHCnhzKKsyZYFdKXtWZW89PGmHH
	 cOgzDHYcWdlDRYiBPVX+pPY3AhWE4iySC9+NDWlAQEg6qrrfzNsfl59mkHqSx6YWCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425056;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oZ6Owb4mclR9OllzdOzy+UGUU3dFTQdTYjT1RgEAVI4=;
	b=N10bYjJW2UX9lh2mlLPoUU6CmbaCxjGCA0v6lH8xwIU6TRw4qY03gExramECw8PNG+P7
	 W0LCkIAfZYfv9v7TXtiJC0IOMezFBjdJHmUaHN8GTZzLgj1YPnTDMarK3bAjUcFy5Ww3Z
	 kClMd0MxYWMJECbRh3q7Ksgs/G2IlhVE5ZlSAUy7x5la81aC8+v3MhOJE0T/Ny9KN9eb7
	 X6L8t+9tFBwgTlogHqw7xf2xnOVv5k/IbplVMDbU1NS0vGt226o4LMOvM4Art5iBh03iT
	 lNygCYy0Hbic+J8KBW22HSml5XNZk1r6y5UyS8aQinCpxFB5AuMjFD+9dUOyYmgDrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="awgf/Abz";
	arc=none smtp.remote-ip=95.215.58.2
Received: from out-2.mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4749E606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4749E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=awgf/Abz
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aHgu0P2gsAOTADPWEQ0Rk1u5XmQfuR/D87fyJos4aD4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798425053; v=1; x=1799029853;
 b=awgf/Abzc0doA8IINByejWQLJSQUgVOuta+HnZBrFxbqHJ39KIm0nG0fdZ8fIxLBbrzrsyzS
 Anhc93b5OoIHG7YY3B33uKUJPLaKlePBXgE2CizcwekxTJKhoQIyVL1Einy7oHMps56EQiMHJ/c
 f+8W088CTV9rnF0b9lzX/86s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9656ad7eb9976598;
	Mon, 28 Dec 2026 02:30:53 +0000
X-Mizu-Trace-ID: 9656ad7eb9976598
X-Migadu-Flow: FLOW_OUT
Message-ID: <19bdc258-790c-424c-a591-18d4f7956038@linux.dev>
Date: Mon, 28 Dec 2026 10:30:44 +0800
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
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ridong Chen <ridong.chen@linux.dev>, Johannes Weiner
 <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/27/26 6:13 PM, Xiang Liu wrote:
> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
> 
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
> 
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).
> 
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
> 
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().
> 
> Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
> disabled) under cgroup v2 memory pressure:
> 
> 1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
>     before lruvec_add_folio_tail() in move_folios_to_lru()):
> 
>     - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
>       NVMe via virtio-blk): locked tail placements dropped from
>       7,162,589 to 0 (100% were !uptodate file cache folios).
>     - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>       null_blk 20us): locked tail placements dropped from 548,649 to 0
>       (100% were !uptodate file cache folios).
>     - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
>       reads): locked tail placements dropped from 108 to 0 (100% were
>       !uptodate swapcache folios).
> 
> 2. Uninstrumented 5-round alternating runs (before vs after):
> 
>     - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>       NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
>       4,233,755).
>     - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
>       check for the original fix): median pgscan_anon (-0.002%),
>       pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
>       unchanged, with SwapCached staying low (~500 KiB), confirming
>       that the original writeback tail rotation is preserved.
> 
> Compiled with W=1 for both CONFIG_LRU_GEN=y and CONFIG_LRU_GEN=n, and
> tested under CONFIG_DEBUG_VM with zero warnings.
> 
> Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU tail")
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---
>   mm/vmscan.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)

LGTM, so:

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi

> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..63f5506d575b 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -2223,13 +2223,13 @@ static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq
>   		}
>   
>   		/*
> -		 * Put clean, unreferenced and unpinned folios that may have
> -		 * missed folio_rotate_reclaimable() at the tail to avoid
> -		 * cold/hot inversion.
> +		 * Put clean, unlocked, unreferenced and unpinned folios that
> +		 * may have missed folio_rotate_reclaimable() at the tail to
> +		 * avoid cold/hot inversion.
>   		 */
>   		if (do_rotate && !folio_test_active(folio) && !folio_mapped(folio) &&
>   		    !folio_test_dirty(folio) && !folio_test_writeback(folio) &&
> -		    !folio_test_referenced(folio) &&
> +		    !folio_test_locked(folio) && !folio_test_referenced(folio) &&
>   		    folio_ref_count(folio) == folio_expected_ref_count(folio))
>   			lruvec_add_folio_tail(lruvec, folio);
>   		else if (seq == -1UL ||
> 
> base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3

