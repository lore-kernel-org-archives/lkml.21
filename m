Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852994;
	b=t3hsXDiqmeGBH0Rc1B1HoGEfHQaDqLdB2OcQ5OcqFQEh38FZp81/1ujsLYcpCMOxfTQH
	 89Oc6Gwk7j+Pooq1UY1GKxFKnbJmFCVinYu6ZOccITY6vo+eFwwmkJoPNivLn0PPxc1yY
	 55yFKdrPw23+pcwywadic01Um9vUZgXqOdrnRA8DB08M62s2UDfooVi6LkHJ9I4BjMvRp
	 Y/F3G6kBEaKNcUmwbieb5DwuVxJzknZb8Y4YPbsvkNLkF2b9XISQu+E6wlhHb+lXwjZlL
	 7BTexDeESeynMhm5GqdkCmecziPa0qdfthp4I6jOXuheh5Q3p86lnmGqaEES3WpwO/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852994;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XVLrcNLjExsr3HqWh3tbeIg56RzU+Gytxr/BhEbqmkI=;
	b=Hv//Cwr+nzoCe4BpYjQZkgRwN5LH8EAN9bqWN89ppGmmtEEF3347zxjUp84GFrwEzGbP
	 HjI9UouF0yvIhHsyRemtCI5iKo+u7wJyqipskBfnQpKEAqtw7f2lFyjwrNfbpTEHTWTKb
	 +2u6lt8OY5y1Zu4egjw05NS2NdeQ5tjfa741z2/XX/KJlbkT70Uzq5iC67iOsxWFcU/R3
	 m7YGnGN6ZfnpyK1qz6lQv+xrVPsENz/61FZ1J1ChzuQ4S4H81vifFPHe4pYyMxLx8Xm4P
	 Xrx/l6fYrB05QmJEspJ0+5LTHgjRCCB8TrJwYlni8Bar8Hhtoic3stkdjGV+OdQ/RFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j6lI9qz3;
	arc=none smtp.remote-ip=95.215.58.173
Received: from mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD046606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD046606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j6lI9qz3
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Y8gxer7Uq9AFLgfv+TCuR8G2+XV+2lFGn9ZK7jgKiUs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797852991; v=1; x=1798457791;
 b=j6lI9qz3sDb49vIPlsMOen14Nrg02vq/5P/ud1vHkiBiDpwikfl8f8o3HyBSdH0e1NW7lin+
 iAqv/btaVxDkfx3G9jBYLaHpD9oTmwqReHnisxiSVHBSDHARXyluEIn/d+gRzCdqdeVq+TRZqvR
 4MXQOjSTkE715S4+BGN1RR5Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a325526568166f92;
	Mon, 21 Dec 2026 11:36:31 +0000
X-Mizu-Trace-ID: a325526568166f92
X-Migadu-Flow: FLOW_OUT
Message-ID: <59a3a04d-5f4e-4a12-81a7-37f57dbbef09@linux.dev>
Date: Mon, 21 Dec 2026 19:36:21 +0800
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
Subject: Re: [PATCH 2/2] mm/percpu: allocate obj_exts only if memory profiling
 is supported
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
 <20261217164853.3671152-3-surenb@google.com>
 <a28f1c25-9b69-4024-bd95-b10ee1a98d0f@linux.dev>
 <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <CAJuCfpEHxqjXz-8NmBkyZ-ASXvOKKy61NFf=xFDruMhgUtzYzw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Suren

On 2026/12/19 00:52, Suren Baghdasaryan wrote:
> On Thu, Dec 17, 2026 at 6:31 PM Hao Ge <hao.ge@linux.dev> wrote:
>>
>> Hi Suren
>>
>> On 2026/12/18 00:48, Suren Baghdasaryan wrote:
>>> need_pcpuobj_ext() returns true whenever CONFIG_MEM_ALLOC_PROFILING is
>>> enabled, so every percpu chunk gets an obj_exts vector even when memory
>>> allocation profiling cannot be used at runtime. This includes:
>>> - when it was disabled with sysctl.vm.mem_profiling=never;
>>> - when it is not enabled by default and was not requested on the kernel
>>>   command line;
>>> - when it was shut down due to an initialization failure.
>>>
>>> If kmem accounting is disabled as well, this vector is never used and
>>> its memory is wasted.
>>>
>>> Use !mem_alloc_profiling_permanently_disabled() in need_pcpuobj_ext()
>>> instead of the compile-time check. The early parameter is parsed before
>>> the first chunk is allocated with pcpu_alloc_chunk(), and support can't
>>> be turned back on after boot, so profiling can never get enabled for a
>>> chunk that was allocated without obj_exts. If support is shut down later,
>>> chunks allocated afterwards have no obj_exts, which percpu allocation
>>> and free hooks already handle by checking chunk->obj_exts.
>>>
>>> Signed-off-by: Suren Baghdasaryan <surenb@google.com>
>>> ---
>>>  mm/percpu.c | 3 ++-
>>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/mm/percpu.c b/mm/percpu.c
>>> index 3a42265a79bf..60439d34040a 100644
>>> --- a/mm/percpu.c
>>> +++ b/mm/percpu.c
>>> @@ -68,6 +68,7 @@
>>>
>>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>>>
>>> +#include <linux/alloc_tag.h>
>>>  #include <linux/bitmap.h>
>>>  #include <linux/cpumask.h>
>>>  #include <linux/memblock.h>
>>> @@ -1304,7 +1305,7 @@ static void pcpu_init_md_blocks(struct pcpu_chunk *chunk)
>>>  #ifdef NEED_PCPUOBJ_EXT
>>>  static inline bool need_pcpuobj_ext(void)
>>>  {
>>> -     if (IS_ENABLED(CONFIG_MEM_ALLOC_PROFILING))
>>> +     if (!mem_alloc_profiling_permanently_disabled())
>>>               return true;
>>>       if (!mem_cgroup_kmem_disabled())
>>>               return true;
>>
>> Maybe we can push this a bit further. That way when profiling is shut down,
>> we don't allocate the codetag_ref memory at all.
>>
>> That said, this is a separate topic.
> 
> Hmm. Could you please clarify what exactly you mean (possibly in a
> separate thread)? codetag_ref memory can refer to page_ext, slab_ext
> or both. Do you want to skip these?

Ah, I was too brief there. I meant percpu obj_exts, i.e. the
codetag_ref half of struct pcpuobj_ext.

With profiling permanently disabled but kmem on, that half is 
never touched, which is 2 * unit_size per chunk given obj_exts
is 4 * unit_size.

I went back through the list and noticed Vlastimil already brought
up this point and implemented the optimization for slab. I think we
can extend the same idea to cover the percpu side as well.

https://lore.kernel.org/all/20260727-b4-objext_split-v3-0-c29ef0f1f257@kernel.org/

We can look into the details more carefully later.

Thanks
Best Regards
Hao

> 
>>
>> For this patch:
>> Reviewed-by: Hao Ge <hao.ge@linux.dev>
> 
> Thanks!
> 
>>
>> Thanks
>> Best Regards
>> Hao
>>
