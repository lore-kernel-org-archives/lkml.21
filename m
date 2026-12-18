Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.240
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594257;
	b=s3zNLR6CidRPrs/j/FiVpbtFjyn31eqb9cJj5enWLBSkCedufoKfQmyyYFTKbIMRqdzB
	 oso+d2/ddvFU+WpXKS0gNLIJJL8ysvboWRh/zDCYVMt24MWGFJu7Ao7jxrAC8Srvcs3NY
	 4XCZpEwaenJoua5gfIVkPHKm4bk4iNbpBkyu/V1GOrls88jfIIjmDmhvl7Z9BUxDLxvUJ
	 RjciVQIzcM6JNTafpXVwdk/aVkAjHsmOpuH4inP48hAHYdFRsBWktwPvS8dkEFyoYhynA
	 Iqsiv/k7+zjQjaEOOdJz8GDYNhH2g/27rv6K5rK2wnGpPRb9jvKjpFDKHSLih3hs4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HmFpara4Jk10Tk40BQoB2x7Qhb7ZZrGCIuQyzk6+dBk=;
	b=bPmw3Ox11Cko7/zEsnIBh5fyLmhqVbNnBewc/T/I6YrhTolf+wXSM23qM/yN8YCoHrg3
	 RBY5Wexw4Ls672uHneo02UaaJnguaEuh8B+l2xcZsVYqt7Gsxc6cblQE/apFMFEATAQXw
	 uAMVC3VYttEY+iuA/W1/Ohr0v2Bri/5dABV+n2R3H2+5pJA3EXzfep78H8cTNmwAsFZth
	 A4+1JDun7vU2o1fI3JJUbtFlceBfTM56QGYbBCGMcaeLMrDKMhc2lrWPHk18+9iPhvkG5
	 syEDerjUoJYfZFWVwkeRhgDyrEfSaW6eYSfi0RgpQaU/hJomsJCa0zCIMJJ74n9BWVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="AHyNB/di";
	arc=none smtp.remote-ip=91.218.175.240
Received: from mta0.migadu.com (out-240.mta0.migadu.com [91.218.175.240])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3C0606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E3C0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AHyNB/di
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pQFDxj2KjwOcETNGoJvnWK0GW1p/xGEyHhqcYHlViIM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797594254; v=1; x=1798199054;
 b=AHyNB/diQtg0qOB+TnIN7bf47j2EiDSexurqPY7AW6AjxC1Px0R0mXsMoN1tlOLEzQRFBuXa
 YcodEQ6nnOl4kEXVkgCIQiZzRrJuJjraI017AS0O0KsUxsHP4iiwNRys1BgQXcZ69hdK638BmVo
 9MvMVF35sBybQmCAv6c+VJrQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 28e03768c89ab98b;
	Fri, 18 Dec 2026 11:44:13 +0000
X-Mizu-Trace-ID: 28e03768c89ab98b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
Date: Fri, 18 Dec 2026 11:44:13 +0000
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
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 17/12/2026 12:48, Yosry Ahmed wrote:
>>>> +/**
>>>> + * folio_swap_to_device_likely - check if a folio likely goes to the swap device
>>>> + * @folio: folio about to be swapped out
>>>> + *
>>>> + * This is a hint: zswap_store() can still store or reject the folio for
>>>> + * other reasons.
>>>> + *
>>>> + * Context: @folio must be locked. Does not sleep.
>>>> + * Return: true if zswap is disabled, or if writeback is enabled for the
>>>> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
>>>> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
>>>> + */
>>>> +bool folio_swap_to_device_likely(const struct folio *folio)
>>>> +{
>>>> +       struct mem_cgroup *memcg;
>>>> +       bool ret;
>>>> +
>>>> +       if (!zswap_enabled)
>>>> +               return true;
>>>> +
>>>> +       rcu_read_lock();
>>>> +       memcg = folio_memcg(folio);
>>>> +       ret = (READ_ONCE(zswap_pool_reached_full) ||
>>>> +              READ_ONCE(zswap_shrinker_enabled) ||
>>>
>>> Both of these can be checked before holding the RCU lock, and we can
>>> use guard(rcu)() to avoid the temp variable.
>>
>> Thanks! will do in next revision, the two flags will go in a local variable
>> so they are read before the lock.
> 
> I didn't realize you were combining this with writeback being enabled,
> I don't think we should move them before the RCU lock in this case.
> 

Ok, will read them inside the guard.

>>> But why are we checking zswap_shrinker_enabled? The zswap shrinker
>>> won't writeback folios in a memcg with writeback enabled, so why not
>>> just mem_cgroup_zswap_writeback_enabled()?
>>>
>>> If the idea is that writeback being enabled on its own is not enough
>>> to make writeback likely, then we would want to check
>>> zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
>>> am not sure what's the intention here.
>>
>>
>> It's the second. memory.zswap.writeback defaults to 1, so checking it
>> alone would keep free-first almost everywhere, including on the host
>> in the commit message, whose workload has writeback enabled but runs
>> with the zswap shrinker disabled, and writes nothing to the device.
>>
>> The expression already is mem_cgroup_zswap_writeback_enabled() && (a
>> way for the folio to reach the device): the shrinker writes it back,
>> or zswap_store() rejects it because the pool is full or
>> memory.zswap.max is 0. The shrinker part comes from Alexandre's
>> numbers [1]: with the shrinker writing back most stored pages,
>> nonfull-first cost his mysql test 3% of throughput under iocost.
> 
> Ack, sorry I misread it. On a separate note, I think the shrinker
> might be too aggressive.
> 
>>
>> The way I wrote it hides that, so I'll check writeback first:
>>
>>         shrinker_or_full = READ_ONCE(zswap_shrinker_enabled) ||
>>                            READ_ONCE(zswap_pool_reached_full);
>>
>>         guard(rcu)();
>>         memcg = folio_memcg(folio);
>>         if (!mem_cgroup_zswap_writeback_enabled(memcg))
>>                 return false;
>>
>>         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);
> 
> As I mentioned above, it's probably not with the local variable.
> 
>>
>>>
>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>> check here. It could be a sign that zswap is heavily used, and even if
>>> it goes below the limit it may hit it again soon, but it's all very
>>> hand wavy tbh.
>>>
>>
>> It's transient, but while it's set zswap_store() rejects every folio
>> until usage drops to the accept threshold, so those folios go to the
>> device at swapout, and shrink_worker writes back stored entries at the
>> same time. The flag can stay set after usage drops, but only until the
>> next store rechecks it. In a VM with the pool always full, a cgroup
>> writing 192M to swap needed 244 write requests with free-first and
>> 19,623 without this check. With a small pool that fills and drains,
>> the check removed a third to a half of the extra requests.
> 
> But do we often hit the pool limit in practice? I wonder if we should
> just only check the shrinker.
> 

Not often: on a given day about 0.4% of our zswap hosts hit it. But
the ones that do usually hit it thousands of times a day, across a mix
of workloads, and about half of their device swap writes happen while
the pool is full. They run with the shrinker off, so a shrinker-only
check would put those writes in nonfull clusters, which is what
2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
my last mail, so I'd rather keep it, but I can drop it if you feel
strongly.

>>
>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>> temporary until vswap lands, so it's probably fine, as long as we come
>>> up with something reasonable and not too tailed for a specific
>>> situation.
>>
>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>> this.
>>
>> Until then, hosts that only use zswap regress memory usage as soon as
>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>> increased memory usage of ~180M without this patch within 2 hours
>> of running one of Meta's big workloads.
> 
> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
> sure how people would feel about that.

Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
every device was free-first, which is what 2ec6ad932675 gives non-synchronous
devices now, and it would bring back the zram mTHP swapout fallbacks
that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
Alexandre's regression for disk swap. zswap needs nonfull-first for
the folios it keeps, on a device that stays free-first for the ones it
writes.
