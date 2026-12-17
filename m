Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496301;
	b=ZrT2E5CGOayuDMreyniKVkZ6or+Im2UxUJ+TevIX4Z7Vs3dK+C6IEu8BKU/sbUUhNX/I
	 i36x1hRoV+S7UqsK9IVaAxqtwlkRQfbI/6tgCL+hS6HBt90wNcH1rIxjh4LGcaotmfRUH
	 KWbMDKgS1R2oYNw3ZJIq2DoC2rNB2uYIds4Q+fWz6AXvFXOhuAhY71Ye0D1B+nxDw9Rxz
	 stkod3GP1iE8RLW34WOyioHFS0o314no3b4DsOeP/gNBWcNNqIjGKNYBOcbAxq914+UN/
	 Jp93rjFMF8gZUlFglvlIMTPJM6v+tZ8PKuzABwXXY9PY5+K/ZMirAHtdYJ+lzJQOJ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496301;
	h=DMARC-Filter:DKIM-Signature:To:Subject:Message-Id:Content-Type:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Cc:Date:References:
	 In-Reply-To:From:Mime-Version:X-Original-From:User-Agent;
	bh=tpUURhlGaDUe9tQvl43mWjZEZMO3B1bI3SYGW2lJyp0=;
	b=GJG+j5thLfnxy9azFP0LxOZmU5KMp7WshPszY5Ue42T/nqvGgshFfnxQxtTu3mTgM5qy
	 KbuzyogkDWjUJ3EfXH9eKMz5a+g3pKLbwIi2TlHXpVT4nRX/hklVxOSZc3PSuJX09WkMQ
	 aDiCYq3jb0bVy8o135eNN4+BgY8s2hyLCVSim183AbtR/b7bB4gFKz1rjKgmFDX8hhrW6
	 Bm+EGkDvqcssXreiy3kTzGXvlv9rrNDjpvbwG17mHX8UwJyUFgjV4lUIP3sg2S/rFv74c
	 S/eK0vnwLSXxkM2JQZnD1/zWbmTqXdodPeiza9kiSlmUSEqSETaqLeJBSRmu+o2JtvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=IbAI0Tf4;
	arc=none smtp.remote-ip=209.127.231.115
Received: from va-2-115.ptr.blmpb.com (va-2-115.ptr.blmpb.com [209.127.231.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9016606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9016606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=IbAI0Tf4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797496292; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=tpUURhlGaDUe9tQvl43mWjZEZMO3B1bI3SYGW2lJyp0=;
 b=IbAI0Tf4w/IoV8nq8uA3ztCj5CDA6TTnQ+LmUKPEhWhOXqQ6SGDz9UIzEK2wWQIIkGKZvK
 KetQxNrvKA8t6GNp0077JCQny3PgETbTN73+2ed4g5id7vjGj/aZRkI8WApS2YIY/qV5VI
 t+QNt3gI8ATHBIRSylMAzmms1Pt9nCOylSn2rR44Ip5+3cqkJ7KmmOxmpX+G+xB+XuvbIb
 cjXUovQ4Zox20Gdekh17IxL/maxP65g3CyMaeb6KBIlCs5QmvL5EXJ2V/epLBmbMfofnts
 EWe8+OE3x7lGYHOg5Lc7wcwO6Chs+dNRYZ0NXBE0G7ZKIQo4zYOXhyE9lYK9/g==
To: "Bharata B Rao" <bharata@amd.com>
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
Message-Id: <1dddfbc0-fce3-4e24-a57d-892a8b028579@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b239de2+bee55e+vger.kernel.org+lizhe.67@bytedance.com>
Cc: <dave@stgolabs.net>, <gourry@gourry.net>, <jic23@kernel.org>, 
	<joshua.hahnjy@gmail.com>, <kinseyho@google.com>, 
	<linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>, 
	<linyongting@bytedance.com>, <rientjes@google.com>, <weixugc@google.com>, 
	<yiannis@zptcorp.com>, <ying.huang@linux.alibaba.com>, 
	<yuanchu@google.com>
Date: Thu, 17 Dec 2026 16:31:11 +0800
References: <c288f28c-bc54-47d7-8e60-5bcccf331b15@amd.com> <20261216093729.36087-1-lizhe.67@bytedance.com> <0c3a2f27-c4de-4771-83cb-42b89cc0ddfe@amd.com>
In-Reply-To: <0c3a2f27-c4de-4771-83cb-42b89cc0ddfe@amd.com>
From: "Li Zhe" <lizhe.67@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Li Zhe <lizhe.67@bytedance.com>
User-Agent: Mozilla Thunderbird

On 12/16/26 11:36 PM, Bharata B Rao wrote:
> On 16-Dec-26 3:07 PM, Li Zhe wrote:
>> On Mon, 7 Dec 2026 11:18:21 +0530, bharata@amd.com wrote:
>>> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
>>> over the whole dataset, 8 connections x 12,500 req/s =3D 100K GET/s
>>> fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
>>> server is not saturated.
>> With the client rate limit removed, do you have any data comparing
>> Redis GET throughput with and without this patchset before the
>> workload reaches its post-promotion steady state?
>>
>> I'd be interested to see whether the patchset improves throughput as
>> well as tail latency.
> With the client rate limit removed, the patchset raises the saturated Red=
is GET
> throughput by 22=E2=80=9326% over no tiering once promotion finishes, mat=
ching the
> synchronous path at steady state. During the first two minutes for 4K it
> delivers about 14% more GETs than sync. The full results are below; they =
are for
> the currently unposted v1 series rather than the RFC v0 kernel, and the b=
ase
> kernel sync runs are included as the direct comparison.
>
> Redis GET throughput at saturation: NUMAB0 vs NUMAB2 (sync) vs async-mig
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Machine:  AMD EPYC 9756, nodes 0/1 DRAM (with CPUs), node 2 CXL
>            (memory only, lower tier).
> Kernels:  7.4.0-rc3-base+         hint fault migrates the folio itself
>            7.4.0-rc3-asyn-mig-v1+  hint fault records the PFN, kmigrated2
>                                    promotes; kmigrated_batch_nr 64,
>                                    kmigrated_sleep_ms 100 (defaults)
>            All NUMA balancing tunables at defaults (scan_size_mb 256).
>
> Workload
> --------
> redis-server 8.8 (jemalloc, io-threads 1) on CPU 64 (node 1), memory
> policy MPOL_BIND nodes 1,2 with MPOL_F_NUMA_BALANCING. 62.2M keys with
> 1 KiB values are loaded with numa_balancing=3D0 (77 GB used_memory,
> 81 GB RSS), then the whole process is moved to the CXL node with
> migratepages. numa_balancing is set to 0 or 2 when the measurement
> starts. Node 1 has ~256 GB free, so every lower-tier hint fault is a
> promotion candidate (no hot threshold, no demotion).
>
> Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
> over the whole dataset, 8 connections, pipeline 1, no rate limit,
> 900 s. memtier is closed loop, so the delivered rate is whatever the
> server sustains. Redis' main thread is at 100% of one CPU in every
> run, so throughput here is the saturated capacity of one Redis
> thread.
>
> Two pageable-memory variants:
>    4K   redis default (disable-thp yes): 20.3M base pages
>    THP  THP=3Dalways, disable-thp no: 39.7K 2 MiB folios (100% of anon)
>
> Results, 4K pages
> -----------------
> Whole 900 s run:
>
>                           base     base     async
>                           NUMAB0   NUMAB2   NUMAB2
>                                    (sync)   b=3D64
>    delivered GET/s        272.2K   315.0K   323.0K
>    pages promoted         0        20.15M   20.15M
>    GiB in DRAM at 60 s    -        32.4     32.9
>    GiB in DRAM at 120 s   -        59.6     61.9
>    GET/s, first 120 s     272.2K   229.6K   262.0K
>    GET/s, first 300 s     272.2K   278.1K   299.8K
>    GET/s, last 300 s      272.2K   333.4K   334.9K
>    client p50 (us)        31       23       23
>    client p99 (us)        47       47       47
>    client p99.9 (us)      55       63       55
>    client p99.99 (us)     71       543      63
>    client max (us)        239      23,423   22,271
>    server GET mean (us)   1.54     1.02     0.94
>    server p99.9, worst
>      10 s window (us)     4        9        6
>    server p99.99, worst
>      10 s window (us)     12       528      13
>
> Throughput in the promotion phase. Hint faults peak at 181K/s (sync)
> and 190K/s (async) in the second 30 s window. NUMAB0 is flat at
> 271-273K for the whole run:
>
>                             NUMAB0    sync     async
>    GET/s     0-30 s         271.4K    227.5K   251.3K
>              30-60 s        272.2K    205.5K   243.7K
>              60-90 s        272.7K    229.6K   263.4K
>              90-120 s       272.4K    255.8K   289.6K
>              120-150 s      272.1K    280.2K   307.3K
>              150-180 s      272.2K    298.8K   319.3K
>              180-210 s      272.1K    312.4K   327.6K
>    client p99.9 (us)
>              0-120 s        55        320-510  48-61
>    server GET mean (us)
>              0-120 s        1.54      1.86-2.64  1.40-1.92
>
> Results, THP
> ------------
> Whole 900 s run:
>
>                           base     base     async
>                           NUMAB0   NUMAB2   NUMAB2
>                                    (sync)   b=3D64
>    delivered GET/s        289.0K   360.6K   362.0K
>    THP migrated           0        39,365   39,366
>    GiB in DRAM at 60 s    -        76.9     76.9
>    GET/s, first 60 s      289.0K   314.3K   341.9K
>    GET/s, first 300 s     289.0K   354.6K   359.3K
>    GET/s, last 300 s      289.1K   363.5K   363.4K
>    client p50 (us)        31       23       23
>    client p99 (us)        47       31       31
>    client p99.9 (us)      47       55       39
>    client p99.99 (us)     63       271      55
>    client max (us)        287      1,135    423
>    server GET mean (us)   1.34     0.67     0.65
>    server p99.9, worst
>      10 s window (us)     4        134      4
>    server p99.99, worst
>      10 s window (us)     12       258      12
>
> Promotion phase (~620K pages/s in the first 30 s, ~1.2K PMD hint
> faults/s). NUMAB0 is flat at ~289K for the whole run:
>
>                             NUMAB0    sync     async
>    GET/s     0-30 s         ~289K     269.5K   320.2K
>              30-60 s        ~289K     359.0K   363.6K
>              60-90 s        ~289K     365.5K   363.9K
>    client p99 (us)
>              0-30 s         47        163      40
>              30-60 s        47        42       31
>    client p99.9 (us)
>              0-30 s         47        292      48
>              30-60 s        47        60       39
>    server GET mean (us)
>              0-30 s         1.34      1.71     1.13
>              30-60 s        1.34      0.88     0.69
>
> Observations
> ------------
> 1. Once promotion is done, sync and async reach the same throughput,
>     and both beat NUMAB0. In the last 300 s the two tiering configs are
>     within 0.5% of each other: +22-23% over NUMAB0 at 4K and +26% with
>     THP. Server GET time falls from 1.54 to ~0.84 us (4K) and from
>     1.34 to ~0.65 us (THP).
>
> 2. While promotion runs, async-mig delivers more than sync and keeps
>     the tail latency down.
>     - At 4K, over the first 120 s, sync is 16% below NUMAB0 and async
>       4% below, so async delivers 14% more GETs than sync in that
>       window. Throughput passes NUMAB0 at ~80-90 s for async and
>       ~120-130 s for sync. Client p99.9 in this window is 320-510 us
>       for sync and 48-61 us for async.
>     - With THP, promotion finishes by ~40 s. In the first 30 s sync is
>       7% below NUMAB0 and async 11% above, and sync client p99.9 is
>       292 us against 48 us for async.
>     Over the full run the gap shrinks to 2.5% at 4K and 0.4% with THP,
>     since it only exists while promotion runs.
>
> 3. The two kernels promote at the same pace, so the throughput
>     difference is not from one of them moving pages sooner. Both
>     promote all 20.15M pages at 4K and all 76.9 GiB within 60 s with
>     THP, and DRAM occupancy tracks within a couple of GiB throughout.
>
> Caveats
> -------
> - One run per config. p99.99 and max are single-run values.
> - The async kernel is the current v1 series, not the RFC v0 kernel
>    used for the fixed-rate results.
> - kmigrated2 runs on another CPU, so its time is not part of the
>    Redis thread's 100%. It was not measured in this set. Fixed-rate
>    runs showed 25.9 s (4K) and 5.6 s (THP) over 900 s.
> - No memory pressure: node 1 never fills, so demotion, the hot
>    threshold and the promotion rate limit are not exercised.

Thanks for sharing the results. The gains during promotion look promising.

Thanks,

Zhe
