Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028407;
	b=DUmImHgsntX/d08XwABsOyOLbXq3fHVUGiA6SDXY0/38VU8EEX+tF9FBz8RxxfIYA25G
	 DBFynZ5dRty/qyRGyThG3TPte0RV8yzBiyYzeKej1AI160+SeTWJqYIBKMrDLd4HY4jiq
	 lKKxITMDzcPTshKHrYZiHhmJYO2d+b1hMdOGKiq4eLe+G3oQVfBB1ai6Chkz6idCqj0C3
	 WmRXZhP/zerd6HSwJ8BJJRBd8N73HhxvTUUN3WU2AnAalGXvxB7EjkvLy5jmZ9yWgv+CA
	 hu1JX9qO0mJrVmI0aW0yubf4ysHLqd/IefvDKZa9ueOH6i49b4lHnhqmvwrnhkXzXCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028407;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KMaHC8bMLkJtM09p53zr/0G7rniztsu6fZ3Du4w+ASM=;
	b=BCfZc9hekpbWQrv4O60OJjm12eJV9IQ+fnVo/px5UJZn+JTjQmv4zBYBVYJbNU8nCTlW
	 7kOZaiUxIrt2HOf9AGZlCh/50EP6xX/2F+Rma7q911jnyeH1l2Jeb+0OEDo7ulv74wvmG
	 6ZOr1UagSX3M4OaOxhDU+GmmmQEtUmBKfVLALejcdqOKd3Ms97XtMJlIlmVmaHOKC9BMo
	 /iJ2UMFTdi0gJvjpVGiiTg0oHrt3iFef6hwnkXv8kc5blnE5iYalC1fXlLnRoPLVnTI1a
	 o3ZMhSHBrilcNOqTSq/6r8BgULCb4y1UbyW4mT2Y+EBfczvV5UivHDkTV9rm9EbmTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y7nbJHO2;
	arc=none smtp.remote-ip=95.215.58.213
Received: from mta1.migadu.com (out-213.mta1.migadu.com [95.215.58.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D624606A339
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D624606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y7nbJHO2
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UNMZTK3ZBEA00vl7Vba7H5ws5h8+YCwOuiwtPemeA6s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028403; v=1; x=1798633203;
 b=Y7nbJHO2lTQARhTQrsNj0RXMft+5McFLuJK19/vkHGcl17w0uQ+ESsY17134kBRqV9K8vwZE
 1GgdeC6ugAe597h5tXhjT3iyVQLR4Hg3+nrqM2GOtuelTOt5QuWa1Zyq7useRnbHxb13zt6bpTe
 777xd1RZ0vaSVz3SwHHdvYUU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d42c4728f10f7cd;
	Wed, 23 Dec 2026 12:20:02 +0000
X-Mizu-Trace-ID: 3d42c4728f10f7cd
X-Migadu-Flow: FLOW_OUT
Message-ID: <2660ea7a-0f40-439e-bf38-14db34dbfb42@linux.dev>
Date: Wed, 23 Dec 2026 12:19:56 +0000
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
To: Kairui Song <ryncsn@gmail.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, chrisl@kernel.org, shikemeng@huaweicloud.com,
 nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org,
 youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org,
 chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com>
 <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
 <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
 <e5cf78c9-35df-431a-82e4-bc06340d153e@linux.dev>
 <CAO9r8zP6ibRdzndW5HFm+i48Jekskh8rcQ1aDMG+J9bqQXTNRw@mail.gmail.com>
 <347652fc-1c80-46a3-b9b3-06e98a2bd865@linux.dev>
 <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAMgjq7CBsA5U7tvnpNHwa+FAjiDTQY7mtuigACsgdKW9wPzoag@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 22/12/2026 10:07, Kairui Song wrote:
> On Wed, Dec 23, 2026 at 1:49 AM Usama Arif <usama.arif@linux.dev> wrote:
>> On 18/12/2026 07:56, Yosry Ahmed wrote:
>>>>>>> zswap_pool_reached_full is transient, unlike the rest of the items we
>>>>>>> check here. It could be a sign that zswap is heavily used, and even if
>>>>>>> it goes below the limit it may hit it again soon, but it's all very
>>>>>>> hand wavy tbh.
>>>>>>>
>>>>>>
>>>>>> It's transient, but while it's set zswap_store() rejects every folio
>>>>>> until usage drops to the accept threshold, so those folios go to the
>>>>>> device at swapout, and shrink_worker writes back stored entries at the
>>>>>> same time. The flag can stay set after usage drops, but only until the
>>>>>> next store rechecks it. In a VM with the pool always full, a cgroup
>>>>>> writing 192M to swap needed 244 write requests with free-first and
>>>>>> 19,623 without this check. With a small pool that fills and drains,
>>>>>> the check removed a third to a half of the extra requests.
>>>>>
>>>>> But do we often hit the pool limit in practice? I wonder if we should
>>>>> just only check the shrinker.
>>>>>
>>>>
>>>> Not often: on a given day about 0.4% of our zswap hosts hit it. But
>>>> the ones that do usually hit it thousands of times a day, across a mix
>>>> of workloads, and about half of their device swap writes happen while
>>>> the pool is full. They run with the shrinker off, so a shrinker-only
>>>> check would put those writes in nonfull clusters, which is what
>>>> 2ec6ad932675 avoids. That's the 244 vs 19,623 write requests case from
>>>> my last mail, so I'd rather keep it, but I can drop it if you feel
>>>> strongly.
>>>
>>> Yeah let's keep it if we have data to back it up. I thought you just
>>> included that check for completeness.
>>>
>>>>>>> I am generally not a big fan of this heuristic, but IIUC this is just
>>>>>>> temporary until vswap lands, so it's probably fine, as long as we come
>>>>>>> up with something reasonable and not too tailed for a specific
>>>>>>> situation.
>>>>>>
>>>>>> Yes, it's meant to hold until vswap. Once that lands, we won't need
>>>>>> this.
>>>>>>
>>>>>> Until then, hosts that only use zswap regress memory usage as soon as
>>>>>> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
>>>>>> increased memory usage of ~180M without this patch within 2 hours
>>>>>> of running one of Meta's big workloads.
>>>>>
>>>>> I was gonna say let's revert 2ec6ad932675 instead, but apparently that
>>>>> fixes a regression from 9a42aed48421, so we'd need to revert both. Not
>>>>> sure how people would feel about that.
>>>>
>>>> Yes, as Alex said, reverting both wouldn't help zswap: before 9a42aed48421
>>>> every device was free-first, which is what 2ec6ad932675 gives non-synchronous
>>>> devices now, and it would bring back the zram mTHP swapout fallbacks
>>>> that 9a42aed48421 reduced. Reverting only 2ec6ad932675 brings back
>>>> Alexandre's regression for disk swap. zswap needs nonfull-first for
>>>> the folios it keeps, on a device that stays free-first for the ones it
>>>> writes.
>>>
>>> Yeah, it seems like we are stuck between a rock and a hard place, and
>>> the heuristic is probably the easiest way out of it. So I am not
>>> objecting to that.
>>>
>>> I am curious though, when did all of this start? The swap table
>>> rework? Or were we always doing something similar and it's just that
>>> new workloads started hitting that problem?
>>
>> The swap table rework. Before 6.18, swap_map and the swap cgroup array
>> were allocated for the whole device at swapon, so slot placement
>> didn't matter. Now the tables are per cluster and freed only when the
>> cluster is empty, so spreading slots costs memory: a fully populated
>> 256G swapfile needs 640M of tables, against 192M for the old arrays.
>>
>> 9a42aed48421 made allocation nonfull-first in the same release, so
>> free-first and per-cluster tables didn't meet until 2ec6ad932675.
> 
> Hmm so if we shrink the metadata down to ~1 byte per slot then we are
> also good? 

It would take care of most of it. In the 2-hour replay from the commit
message, free-first's extra ~180M was ~100M of swap and memcg tables
and up to ~80M of zswap xarray nodes. At ~1 byte per slot the table
part would drop to ~10M, but the xarray still needs a node for every
64-slot range with an entry, so spreading would keep costing zswap
until vswap.

> I have a series for that (discussed about that many
> times... plus the recent objcg_map) but considering the load of
> ongoing works in swap I deferred that swap table shrinking series on
> propose to avoid more conflict, and pushed on other parts first.
> 
> But anyway, having a smarter swap_prefer_free_cluster looks good to me
> at the moment, we can always simplify it later.

Thanks! Agreed, it can go away once the tables shrink and vswap lands.
