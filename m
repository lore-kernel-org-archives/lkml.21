Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422711;
	b=P/Ib+VmA6wa404aLFNipbGnCfh7PdIU1sGFjXl4k8VEyugYMGWb3Mzi1nvOUEb3uSHVB
	 PfCsu4W0fHErTIepT8AfYtI9vYZVyNR67AL9x0m7aKYLkyoa9OpEKVgIogwKlpvh1d/kP
	 M5346bZ9RVt69Ir5LMYsqfzSHFL/Tm1D7FFpVECmT2CL3boKzxASMzyFb/NRXEuRzRFLf
	 d0tgcvqIUYB45VyxxUjBJbQwRB7+f3DudU+zo6T0mh3dijt/0UpwEZemufP1kFHo9nrDm
	 kbh0IBbfDRMabbefqHFB4CvU3ObSs09bgr9nT8WERx1+nnlun0CbpfDymyxgyFrY3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422711;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lWu1thxVAQe+xqdyS/C92z/AYXIZRKMM0bS7nZlaRxk=;
	b=eSrpgen2f3LBCdf3yzhSQi+8tNLv0v7IE1omFoNn+dwLNQb+rnpTatGmVQ/xn149fOnG
	 iNNOLBDxXkn8jX1IRY+99wYuN4zXgIEHMJ17xKPlQK9JrRgRVDORXjuQzn4Npfj7BlGXW
	 feJURKwuhiWaJlCJJcnD/+ZQdykFlydgD+hyS5ED64aoU+2jiOc3HnwRUi9QVsjgHWeh5
	 A+0Zh4QNjTMYKfZfJqr2i2S8OCjhf0TO8KIbixDLOVLNApowJ8CcalgfdKbetpUidyL0h
	 Yg4qqtatiyLh9LS2rioM9DvGCuI0lCQs+RJPwLD06M+dD3f+de0U9lDEykaTNQ1lzhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V8PFfl3D;
	arc=none smtp.remote-ip=95.215.58.43
Received: from out-43.mta1.migadu.com (out-43.mta1.migadu.com [95.215.58.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05178606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05178606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V8PFfl3D
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EPa0utWkfHNVY+zMAHHY2sSMR9MS9O+TzzOKPOGgRQA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798422708; v=1; x=1799027508;
 b=V8PFfl3DfTQGPWJX+efcGz8dQ007ENujN48uivjG/zBSThJ69vkU579C4kHK/v55GtMolf9Q
 f0zWbttSbeKl3u1q/bOOHR+7sTsjeGYu1UuODbloLuAgVqmKWtOKjuPcDL7fQG+NrogvLYoOCLT
 r9Obi58D3HMGuKWELMXRxlOs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a93467964fa0b12e;
	Mon, 28 Dec 2026 01:51:47 +0000
X-Mizu-Trace-ID: a93467964fa0b12e
X-Migadu-Flow: FLOW_OUT
Message-ID: <9d5e55ea-2595-42b9-922d-a2450e84067a@linux.dev>
Date: Mon, 28 Dec 2026 09:51:42 +0800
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
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Barry Song <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/27/2026 6:13 PM, Xiang Liu wrote:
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

Thank you for fix.

Looks good to me.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

-- 
Best regards
Ridong

