Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028690;
	b=QejVoYaSv16uDCe+h1lfQHikUHIB8Ps/j+0BR9Q0juJWVUUgwKxz2KywBQJcXFpFUmbL
	 YKu9vLtUbsryaLZowMucYd6J/HgvZPUWouNejhWI2ccwY0N0crXNWjHzp0W7VH82BV4ZT
	 Dzw2isEQ2KCuSeYHtwnwrqahqyenrkYn6tuLqmq/22Gzg/VLVwlB47wLakphHP7YX/sGn
	 qYB/fmDWp6sxFKyC8j/EJCGhBAGujPKJEYUH1OtW3AOZOb11ow3IO75FcWoM/IttW63L2
	 NsxS03d6PVv1Hf20qXumiHJNfpAwsf8+epIOAyGB3PVj6K3XvBWNkBnNDh4YbkxZTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028690;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=hbfF+HhasksbutFW6PfiYKVsZYZYE1+sJfo8ijlmAe0=;
	b=fDVnL2UOq8iEWSb7QYpXQdQkpv8PJoDiRYJ0ojHNyeKn6DxIvM4ccFdTpA11sT4sG+4U
	 zg2jluZQG95XynTyOOL21nkYPZ4A0bONatrFZUkEmB8C37lMcFCkIiAbxsDNTqn6Kvnqk
	 kj034V9mc0zoRUfdrLYIQRS2tCe0WVCMSJzbwQKQSeEyhfOxVQIU22rnLJCTOg7zkRUr2
	 OkRIyBJ64ji67RCCcb3MKa6QC3mIRarvlryIllvZ8dYF0hEz48XWHdgzKtob7pKd+ZHJO
	 zbwmE9q+tV2kH29W2a2eng9GgfYiR1uvjrc0fzeT6Hm0sUZ18nbQA71gUCX+wgDODOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="gVoZRGC/";
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF20606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gVoZRGC/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M/PvXfuQERVODYEQCbpvSOP55lKRwa89ckrmUm975xo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028687; v=1; x=1798633487;
 b=gVoZRGC/TC4mwRKGApnUXGeFUzmnP9qisAdCCoST6pVXCSZnoHHMdTIeec5vCIGe4bBa6Ruj
 Qt22jFQyBWelJ5d+PV5sYCTtj4DFVogTn+BAUfizEOA4bz4EYR6igkmEVbgbPIw0++5MfiTHp1q
 Vv4g1Fp6DOAZ2Vu8COfBFi0E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 93ee13dd57f32d10;
	Wed, 23 Dec 2026 12:24:47 +0000
X-Mizu-Trace-ID: 93ee13dd57f32d10
X-Migadu-Flow: FLOW_OUT
Message-ID: <376a6105-9d36-4041-81fb-649b1951e5b0@linux.dev>
Date: Wed, 23 Dec 2026 12:24:46 +0000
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
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is
 enabled
To: Nhat Pham <nphamcs@gmail.com>, Kairui Song <ryncsn@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
 <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
 <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
 <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=PhUvwHYv0_Zhy5GWoSgPmKK7cHgTGbYsvHKQFV6NGw7Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 23/12/2026 00:28, Nhat Pham wrote:
> On Wed, Dec 23, 2026 at 1:07 AM Kairui Song <ryncsn@gmail.com> wrote:
>>
>> On Wed, Dec 23, 2026 at 1:49 AM Usama Arif <usama.arif@linux.dev> wrote:
>>> On 18/12/2026 07:56, Yosry Ahmed wrote:
>>>>>>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>>>>>>> check here. It could be a sign that zswap is heavily used, and even if
>>>>>>>> it goes below the limit it may hit it again soon, but it's all very
>>>>>>>> hand wavy tbh.
>>>>>>>>
>>>>>>>
>>>>>>> It's transient, but while it's set zswap_store() rejects every folio
>>>>>>> until usage drops to the accept threshold, so those folios go to the
>>>>>>> device at swapout, and shrink_worker writes back stored entries at the
>>>>>>> same time. The flag can stay set after usage drops, but only until the
>>>>>>> next store rechecks it. In a VM with the pool always full, a cgroup
>>>>>>> writing 192M to swap needed 244 write requests with free-first and
>>>>>>> 19,623 without this check. With a small pool that fills and drains,
>>>>>>> the check removed a third to a half of the extra requests.
>>>>>>
>>>>>> But do we often hit the pool limit in practice? I wonder if we should
>>>>>> just only check the shrinker.
>>>>>>
>>>>>
>>>>> Not often: on a given day about 0.4% of our zswap hosts hit it. But
>>>>> the ones that do usually hit it thousands of times a day, across a mix
>>>>> of workloads, and about half of their device swap writes happen while
>>>>> the pool is full. They run with the shrinker off, so a shrinker-only
>>>>> check would put those writes in nonfull clusters, which is what
>>>>> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
>>>>> my last mail, so I'd rather keep it, but I can drop it if you feel
>>>>> strongly.
>>>>
>>>> Yeah let's keep it if we have data to back it up. I thought you just
>>>> included that check for completeness.
>>>>
>>>>>>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>>>>>>> temporary until vswap lands, so it's probably fine, as long as we come
>>>>>>>> up with something reasonable and not too tailed for a specific
>>>>>>>> situation.
>>>>>>>
>>>>>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>>>>>>> this.
>>>>>>>
>>>>>>> Until then, hosts that only use zswap regress memory usage as soon as
>>>>>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>>>>>>> increased memory usage of ~180M without this patch within 2 hours
>>>>>>> of running one of Meta's big workloads.
>>>>>>
>>>>>> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
>>>>>> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
>>>>>> sure how people would feel about that.
>>>>>
>>>>> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
>>>>> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
>>>>> devices now, and it would bring back the zram mTHP swapout fallbacks
>>>>> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
>>>>> Alexandre's regression for disk swap. zswap needs nonfull-first for
>>>>> the folios it keeps, on a device that stays free-first for the ones it
>>>>> writes.
>>>>
>>>> Yeah, it seems like we are stuck between a rock and a hard place, and
>>>> the heuristic is probably the easiest way out of it. So I am not
>>>> objecting to that.
>>>>
>>>> I am curious though, when did all of this start? The swap table
>>>> rework? Or were we always doing something similar and it's just that
>>>> new workloads started hitting that problem?
>>>
>>> The swap table rework. Before 6.18, swap_map and the swap cgroup array
>>> were allocated for the whole device at swapon, so slot placement
>>> didn't matter. Now the tables are per cluster and freed only when the
>>> cluster is empty, so spreading slots costs memory: a fully populated
>>> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>>>
>>> 9a42aed48421 made allocation nonfull-first in the same release, so
>>> free-first and per-cluster tables didn't meet until 2ec6ad932675.
> 
> Just to be clear, before swap table rework, it's *always bad*, i.e
> either way we're paying the full metadata cost, which is statically
> allocated.
> 
> After the swap table rework, we get to be smart with the allocation strategy :)
> 

yes!

>>
>> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
>> also good? I have a series for that (discussed about that many
>> times... plus the recent objcg_map) but considering the load of
>> ongoing works in swap I deferred that swap table shrinking series on
>> propose to avoid more conflict, and pushed on other parts first.
> 
> Always good to reduce metadata overhead (to save it for something else
> *hint hint*).
> 
>>
>> But anyway, having a smarter swap_prefer_free_cluster looks good to me
>> at the moment, we can always simplify it later.
> 
> But yeah I agree. I think this patch is small, works out of the box,
> and is backportable. This will unblock real deployments.
> 
> Let's just land this now? :)

Thanks! I will send v4 with Yosrys' guard(rcu) recommendation in the new
year and hopefully that will be good!

