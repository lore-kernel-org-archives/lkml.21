Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580276;
	b=yuSjBk6N2AZ4yoVkcCj6viq0zjAk+2anbOzM1eHvUKIP3w+MLMmoygosb/vDlw7xaQuq
	 lPaSX41eEvRuz0LPGoDEnOOmHqBifEqFnS1fyIYU3zcowREUwIYwxRleK45+wlb888/3Z
	 bpnWq3trW5Ax06RId1osC29NCnSyMwGV96PgW7M1p46vEpU4MRq6HwAre7J1EIWVzRmSw
	 H25Mdk3q34Fd7K19a4qQKX3NayjO6mtDVgg84z5sLzScRTFQg4sbSwIqZnoijmw3Ynv5t
	 XU/6Ayx1sl/dRaFjUjFSG6yrWQLeDOoB6qIqccxjadhj6cWyPC6KPtHcZT9Fjh11HRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ILCKWxY8zFIunOmH5r9Tt1x/E8IVeRt0PuAmu5PusoE=;
	b=h/weQUmf5jsGuBdakEMOnCr7AtlMrhZ0JuXzVIXyXJ8JQiXNdeMeCjA+2GodRfJhKOYp
	 WFA2A437VcqK1wBgCDon6s/Phi9p2SjrIyaVT9UCHxP2e2mR2acQ4V5E5qbsTaJbZwIw8
	 BJYKULKdPBcWDyIQ2XgePwCUa1r+A0D8T6kO7IqDs0JtimqlJNInNP50kwPOLRzqVMjry
	 YBaE4NDnAGHbJNGs5DvyxGvKqDT85v58YQhkDXoJue6POmuTxln2Kzor277nZYklSbcI4
	 tkFPsrUqyyjjH5BoWqnQpLstWlLtEX8s2oqVDSWOSFXxAokH8DiKDHtwtUNGKT7O++A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RB+XvlL0;
	arc=none smtp.remote-ip=95.215.58.73
Received: from mta1.migadu.com (out-73.mta1.migadu.com [95.215.58.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB09B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB09B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RB+XvlL0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qEMu5dw9FT6RCPZEWRQsGZ2kCzlqT3u3FiLElVNnU5A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797580273; v=1; x=1798185073;
 b=RB+XvlL06Gd3l77ZU/xEQ+h3WkMB88Kr8a7qm+fX85q7EP19/HW5Rhknuyh5ON8S0kVkHRqY
 uqB63RvX5HU6wdILPVO4ck8WBB7nNYfT6KYKDYBS8MthfItkle8zERSpOCwQfhh7vkbxXWx36Fv
 cpeoGQLIb95dfb2XWuzUodOU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1227a0b88fd0727a;
	Fri, 18 Dec 2026 07:51:13 +0000
X-Mizu-Trace-ID: 1227a0b88fd0727a
X-Migadu-Flow: FLOW_OUT
Message-ID: <f7a8c3d1-3893-4cf1-aa3c-ce1ddfd02065@linux.dev>
Date: Fri, 18 Dec 2026 15:51:02 +0800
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
Subject: Re: [PATCH 2/2] mm/mglru: fix memory.low under MGLRU
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>
Cc: "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Baoquan He
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, David Stevens <stevensd@google.com>,
 Thomas Andersson <thomas.andersson@gmail.com>,
 Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
References: <cover.1797540904.git.chris@chrisdown.name>
 <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <325c292375541c019afee13668cac90529c5cc1c.1797540904.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/18/2026 5:01 AM, Chris Down wrote:
> memory.low is supposed to be respected unless reclaim has failed without
> breaching it. But that's not what happens in MGLRU today -- memory.low
> is basically not functional there right now and we are misleading users
> into believing it works.
> 
> For example, in my tests with a cgroup with memory.low set to 300M and
> holding 200M of page cache while a task in an unprotected cgroup reads a
> 6G file twice, this is what ends up happening:
> 
>                                      THP              no THP
>                                left  low events  left  low events
>      classic LRU               200M           0  200M           0
>      MGLRU                     0.6M         508   17M       10919
>      MGLRU with this patch     200M           0  200M           0
> 
> Let's fix this and have memcg properly follow memory.low's stated
> semantics.
> 
> When every memcg of any size is below low, kswapd has nothing left that
> it may reclaim and the work falls to the last attempt of direct reclaim,
> as it does on the classic LRU.
> 
> Reclaim for a memcg other than the root is not affected, since
> shrink_node_memcgs() makes this decision before it calls into MGLRU.
> 
> Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   include/linux/mmzone.h | 4 ++--
>   mm/vmscan.c            | 6 ++++--
>   2 files changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
> index e78a95096e1d..f85fc380adf3 100644
> --- a/include/linux/mmzone.h
> +++ b/include/linux/mmzone.h
> @@ -692,8 +692,8 @@ struct lru_gen_mm_walk {
>    *    "default".
>    *
>    * The events that trigger the above operations are:
> - * 1. The first attempt to reclaim a memcg below low, which triggers
> - *    MEMCG_LRU_TAIL;
> + * 1. Attempting to reclaim a memcg below low while memcg_low_reclaim isn't set,
> + *    which triggers MEMCG_LRU_YOUNG;
>    * 2. The first attempt to reclaim a memcg below reclaimable size threshold,
>    *    which triggers MEMCG_LRU_TAIL;
>    * 3. The second attempt to reclaim a memcg below reclaimable size threshold,
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5bf826741bde..3804cbd37b0e 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5590,8 +5590,10 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
>   
>   	if (mem_cgroup_below_low(NULL, memcg)) {
>   		/* see the comment on MEMCG_NR_GENS */
> -		if (READ_ONCE(lruvec->lrugen.seg) != MEMCG_LRU_TAIL)
> -			return MEMCG_LRU_TAIL;
> +		if (!sc->memcg_low_reclaim) {
> +			sc->memcg_low_skipped = 1;
> +			return MEMCG_LRU_YOUNG;
> +		}
>   
>   		memcg_memory_event(memcg, MEMCG_LOW);
>   	}

Hi Chris,

What about breaking memory.low in the memcg_full_walk pass already,
instead of adding shrink_all() in patch 1?

	  if (mem_cgroup_below_low(NULL, memcg)) {
			  if (!sc->memcg_low_reclaim && !sc->memcg_full_walk) {
					  sc->memcg_low_skipped = 1;
					  return MEMCG_LRU_YOUNG;
			  }

			  memcg_memory_event(memcg, MEMCG_LOW);
	  }

The protected memcgs are not out of reach. They are moved to the young
generation in the first pass, and once the old generation is empty,
memcg_lru.seq advances and they are back in the old one. The second
pass calls shrink_many() at every priority again, so it finds them
there.

shrink_many() doesn't look at memcg_full_walk, so unlike the classic
LRU, the second pass doesn't walk any memcg the first one couldn't
reach. This breaks memory.low one pass earlier than the classic LRU
does. The downside is that a protected memcg may be reclaimed in the
second pass before an unprotected one which became reclaimable in the
meantime. But the second pass only runs after the first one reclaimed
nothing at any priority, so it seems acceptable to me. It also saves a
full pass over all priorities when every memcg is protected.

What do you think? Could you give it a try with your test case?

-- 
Best regards
Ridong

