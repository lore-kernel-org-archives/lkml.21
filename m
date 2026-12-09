Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803898;
	b=iwZlee6l0YINbOyaUPu8x6Y1tK4CEbhkQ+nVaxRpWclYF6GtcI5e6vBdAdfM7ihdciK3
	 2PbdGOlPuGapzIK79EmlkQ1M7lHbHwZJvN7oBr8r7Ircwt+9ujkq3z4FbrL0mSZrQfVDL
	 31BE6kn9H5indlepFDgZ+U5fzIggRmfBrL/z3y3PV3bSQ4MNzz+bvlBfGVEhL1MCwwJ0O
	 OGxvarIEO5XS3o65NpH/u2RYpK5KDuxBGAAbVEMQZDSy6/Y43vs7cZD4N8IdgbD7B3xH3
	 CtRC0ELqSnKuvFTW7SMIN4BhrlsqWnB2dDIA88HfGCwHqjdfazJfvBvgHG3CpVGukjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803898;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=X5AxoDwcI7fbPce8xFU3/2fh9HxjwTTtutxbqaFOJsU=;
	b=ayvPdbpx+W5Eqtch32pj6bRldLWd9JEYD/5N0jBPZMeN/WvwltYc/z0gyGNJvYHhhoVJ
	 ZDj2hwbrxflctlG0ON90MenwtwKCVhTvZDsjKUBG65eyu0i3ORn8e4/vtr1zoyOdLYlVS
	 ff/hpOCRQHzZMncESeFxp6bnWM6/BPWIYbI/X80PDVmkJxgz20NpGpKN5PLwphKzyRTBj
	 LTioLz7OV9S8M22TU6jY64CLXNz7ES2WRICGcM4o8FOZaGvJwH4OMzqv5F6xEjgSErEvH
	 GapvhTLUpmhKsRTZFfF1SIEE/NAzLd/e/Y94Q8u93Hgs+ws4iUus5do5ePte9VCzmnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PGeyrbgp;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF54C606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF54C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PGeyrbgp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796803887; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=X5AxoDwcI7fbPce8xFU3/2fh9HxjwTTtutxbqaFOJsU=;
	b=PGeyrbgpXbWOCblGjAC2EeHhau5NTAEeVs7Bc4Quo/i6VbKPnnCoiAvybJ4j3kV9Q7gFiyQRQ8mAetjbvWZ0sOW2k0UO4yOJ9nXet1j5oen0Va7ryBo3kX6B+U4nxIX94NdyUjLhubOAafGRwudTnde2G5h9ZW0UpgJ2JkvOB3Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=17;SR=0;TI=SMTPD_---0XGsilQ2_1796803885;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGsilQ2_1796803885 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 16:11:26 +0800
Message-ID: <9a478bbb-5980-47fd-bdef-3341dfecff21@linux.alibaba.com>
Date: Wed, 9 Dec 2026 16:11:25 +0800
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
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 3:13 PM, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
> 
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
> 
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
> 
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
> 
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
> 
>    threads    base     prefetch
>       1     180688      +1.5%
>       2     189663      +2.0%
>       4     181787      +3.2%
>       6     168018      +3.8%
>       8     146523      +6.1%
> 
> On x86 (i7-13700HX), 3 rounds:
> 
> 1. Single thread, toplev:
> 
>                    base    prefetch
>    Memory_Bound    37.0%   35.8%
>      DRAM_Bound    14.1%   13.6%
> 
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
> 
>                        base      prefetch
>    L2 miss loads        9621       9151    -4.9%
>    L3 miss loads        3512       3201    -8.8%
>    stalls_l2_miss    1005849     949796    -5.6%
>    stalls_l3_miss     721517     671991    -6.9%
>    cycles            5171345    5155932    -0.3%
> 
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
> 
> 2. Multiple threads, perf lock contention on the lruvec lock:
> 
>    threads   avg wait            max wait
>       8      17.7 -> 15.7us      76 ->  68us
>      16      52.0 -> 39.5us     200 -> 163us
>      24     116.4 -> 87.9us     332 -> 252us
> 
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
> 
> 3. Throughput:
> 
>    threads     1      8      16      24
>              +0.6%  +1.9%  +8.4%  +15.5%

I'm a bit surprised that 24 threads show such a big gain. I guess this 
could be CPU-related. Anyway, the change looks good to me.

> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
