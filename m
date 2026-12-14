Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224411;
	b=epDoZ1vuqXeciEtiVXpxnoUfU7z6OPTBb6wlpttWxpnvkVfBd1A4fR7HooWrsgLHZvz9
	 JlNJ8GX2aeqxgujNZaHxj4u29QEpSCOxe3IDWzH0m0w8aYsJ4wesLXvOFoZ6+U+YAI1no
	 rugvLF5EvDtxkT8EDnQAoxLhtvpZoYJBR7BhQA6ByqmKIzfYoP4w0FwDWFrVKQ6uI5L3q
	 ElZk3QW0H60WiV07ikaNTusqzf5jGiyxRdEm9UrHF4b6nhycfNs8XEC8dfPO8rFqHpRx1
	 bPkdgjcR+J04iN1cdFiQ5jRTOlY4PIIKh+eRJn8SWPRvCC0am/cmdwJhTQEXXlWiUlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224411;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=0Orv8lh7TS0Izv/wLWArs2Od4GlvE5xszQxULUYSY6o=;
	b=D40UKG1JyaJu7E8HxGTGGaO+irfwPtcNPz5pczZMXuFma33MlpI9XHXcRjC/jNNBY6/0
	 lD2BcZ4lLhOa39nkkqPSJCBSRW3NewCKQam++Q2n1j+/syHb0Udh9KzM7eYWf+6EwAWx/
	 Y9vMIDImSQHkG7CTNbAGp5MXbWafPAcdkPeaIIWAhf/6LVK6Jo+frCU2pSNNz5P+imaa5
	 rS2ci3pLO+ESRuK8hbo4Jcf56JTRfb2tVgvlTdyFx2W0RSvSRzmQXsP0YZ8MwaDOaYn/6
	 naqL9k5C4VLxDck7LjIq3UPC42sTfOHDYO5gtoEfOt48zXTvEjYaem0ZHRT3h/KypaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b7tRTwFc;
	arc=none smtp.remote-ip=91.218.175.169
Received: from mta0.migadu.com (out-169.mta0.migadu.com [91.218.175.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBB3606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=b7tRTwFc
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=meX7ApZ5EmkEuDcrhaE4V8d025MV407cksA/O6UlTpU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797224409; v=1; x=1797829209;
 b=b7tRTwFcQhIt5PCmjfQq9w6eNNoZpq9g9OFpDHa1UNPPHUVMNrQMk08/bvsbQvIaPXR6JMaJ
 znLfEOntxmMBAznddLqlux+Mrx9TshZcZWRup6R8LdEv2Ih7j2eSTpYqyTSLWNX53MPxLMxRCrx
 fu+L3/d6+cC12QmLMB+gnxX0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 641586c485aee12f;
	Mon, 14 Dec 2026 05:00:06 +0000
X-Mizu-Trace-ID: 641586c485aee12f
X-Migadu-Flow: FLOW_OUT
Message-ID: <cda39e4a-f34f-4dd5-b7e7-8caf9dee0301@linux.dev>
Date: Mon, 14 Dec 2026 12:59:59 +0800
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
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
From: Hao Ge <hao.ge@linux.dev>
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
 LKML <linux-kernel@vger.kernel.org>, David Hildenbrand <david@kernel.org>,
 linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev> <ax9q5EhIm12jEM0_@fedora>
 <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
Content-Language: en-US
In-Reply-To: <7413ccf4-eb42-4d89-80ea-e72a033b82fb@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 2026/12/14 12:57, Hao Ge wrote:
> Hi Baoqun
>

Sorry, my brain short-circuited and I misspelled your name, Baoquan.

> On 2026/12/14 12:04, Baoquan He wrote:
>> Hi Hao,
>>
>> On 12/14/26 at 10:09am, Hao Ge wrote:
>>> Hi Ulad
>>>
>>> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
>>>> __vmap_pages_range() may fail during installing PTEs. When
>>>> __GFP_NOFAIL is specified, the attempt is retried without
>>>> clearing the PTEs left in the previous attempt.
>>>>
>>>> The problem is that, next attempt will trigger a kernel splat
>>>> if PTEs have been partially installed within the mapping range,
>>>> the __vmap_pages_range() fails and the retry loop never makes
>>>> progress.
>>>>
>>>> This can be reproduced with a map fault injection:
>>>>
>>>> <snip>
>>>> ...
>>>> WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
>>>> CPU: 33 PID: 2091 Comm: vmalloc_test/36
>>>> ...
>>>> <snip>
>>>>
>>>> Fix this by calling vunmap_range() to clear the mapping, flush
>>>> the caches and TLB before retrying.
>>>>
>>>> Cc: David Hildenbrand <david@kernel.org>
>>>> Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
>>>> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
>>>
>>> We are still discussing whether __vmap_pages_range should perform
>>> its own cleanup on failure, right?
>>
>> Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
>> the caller side for this fix.
>>
>> __vmap_pages_range() has two direct callers: __vmalloc_area_node() and
>> vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
>> vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
>> would change the shared error semantics for all of those, not just the
>> nofail retry, so it needs a separate audit.
>>
>> If you want to move the cleanup into __vmap_pages_range(), that's a separate
>> refactor and should not block this one.
>>
>> And besides this is a real issue, even though rarely happen. It's
>> reported by AI, David collected them and distrubuted to maintainers for
>> urgent handling. You can continue the rest of your patchset.
> 
> I didn't know the background story, so I missed that this is an urgent fix.
> Sorry Ulad.
> 
> If that is the case, I think we should add 
> Close: https://sashiko.dev/#/bug/linux-a99dfd25-ba6c-40a4-94db-2046a2d97d70
> 
> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
>>
>> Thanks
>> Baoquan
>>>
>>>
>>>> ---
>>>>  mm/vmalloc.c | 5 ++++-
>>>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
>>>> index aeb1cd4a5385..ff04b4581dc4 100644
>>>> --- a/mm/vmalloc.c
>>>> +++ b/mm/vmalloc.c
>>>> @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
>>>>  	do {
>>>>  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
>>>>  				page_shift, nested_gfp);
>>>> -		if (nofail && (ret < 0))
>>>> +		if (nofail && (ret < 0)) {
>>>> +			/* Remove PTEs before next repeat. */
>>>> +			vunmap_range(addr, addr + size);
>>>>  			schedule_timeout_uninterruptible(1);
>>>> +		}
>>>>  	} while (nofail && (ret < 0));
>>>>  	memalloc_restore_scope(flags);
>>>>  
