Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770526;
	b=wPsMrTLlPFD63vQoTb/TTARp7F3jsIdQ3LxojydiA/ZFnZZWkr4lfA9YUwd9YbQUnSpU
	 KWquqr+YqI9sujSr7Oe0keoJT1DKz8H+iqnp9ofbfYs0RQGqNm7txSsUsWXz9zf30rxVe
	 8gmtOYtOW/dsTu4bntbyEghFZb8nhxcUVtxOS6r4RY3p80gKhkTF0y7qt+oSPaUNPmh6Z
	 INR/1RnicVTHJ7dz4ZlXZOC5nUgGniQkEOZx2O86oNpBsw3aEh5JKxkDbxNhILz6ZC7Xh
	 /jbap9j5Kpx4fZqPKi+oq52VPABH02OLbor3ASsbldebvAlKNe3BpdEnzJ6U4LgM1nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770526;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=edvaJ5Xlot/PkIiIz5UlR/dMKqDuW3MF0YcH/fsivTo=;
	b=43T5uClywSWmus6VDB3DguYWjZ1Zp0YqRav64Z5obTjU8wjvNSQs0dP5NYmQq95l4Syr
	 tbLrSMltJzdnLMF0R+GIEkMJuMmNDQxrdNxN5lupae2OEs6Ac750gCZt52WfTraIsMil+
	 0fIbd2KjuRy0LTLlKqWD0OARZfeD7jEPqEvf1cK9ujaglmXDslz3yjq4PZFsMhaLcQrSk
	 Zwqy3LNCtv2Pj6U4nAzmxMmiQzA2WWlaBs3Q0vSgRpCZmvaQhTUOLBIe4m6RRZWc4UsPL
	 hcDkkvWpU2wqFZAYieOJDQAzekvQY4fTtvfPx5URVPP8toDlZDfYiaZlWtNMMFZJxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cJNaIobf;
	arc=none smtp.remote-ip=91.218.175.1
Received: from mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B2606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cJNaIobf
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AGNqMy0mieLdJj+EAbWrVryE33A8waKt7h5Ab85ZaSQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796770523; v=1; x=1797375323;
 b=cJNaIobfeiTWReTtwNK0K8TaeHqwffvuLD5LWbwRf9nTowPC7f6/1ikKBKxQTFosVFaI0qAm
 01CY1/C5qqCnG9vYENoI65OM2xHL9dX8tkcxdydZEmtxkFPWuoBiC1J61Pk4XeOllWM2Q+GeV+l
 iJqDxEFzjRI+zWmZUr1cMQas=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d5ef48cb7ce7d5ea;
	Tue, 08 Dec 2026 22:55:20 +0000
X-Mizu-Trace-ID: d5ef48cb7ce7d5ea
X-Migadu-Flow: FLOW_OUT
Message-ID: <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
Date: Tue, 8 Dec 2026 22:55:20 +0000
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
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261208214248.2212252-1-usama.arif@linux.dev>
 <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 08/12/2026 14:00, Yosry Ahmed wrote:
>> +/**
>> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
>> + * @memcg: memcg to check, or NULL
>> + *
>> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
>> + *
>> + * Context: RCU or a reference must keep @memcg alive.
>> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
>> + */
>> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
> 
> mem_cgroup_zswap_enabled() (with reverse polarity)?
> 

Sure, will rename it in v3.

>> +{
>> +       for (; memcg && !mem_cgroup_is_root(memcg);
>> +            memcg = parent_mem_cgroup(memcg))
>> +               if (!READ_ONCE(memcg->zswap_max))
>> +                       return true;
>> +
>> +       return false;
>> +}
>> +
> [..]
>> +/**
>> + * zswap_folio_skips_device - check whether a folio will stay off the device
>> + * @folio: folio about to be swapped out
>> + *
>> + * This is a hint: zswap_store() can still reject the folio for other reasons.
>> + *
>> + * Context: @folio must be locked. Does not sleep.
>> + * Return: true if zswap is enabled and either writeback is disabled for the
>> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
>> + * for the cgroup or an ancestor.
>> + */
>> +bool zswap_folio_skips_device(const struct folio *folio)
> 
> I don't like the name tbh. I want it to be clear that this is a hint.
> Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
> is the correct terminology, maybe 'writeback'?
> 
> I can't put together a good name though :/
> 
> folio_swap_writeback_likely()?
> folio_swap_to_device_likely()?
> 
> Better suggestions are welcome :)

Agreed that the name should say it's a hint. I wouldd go with
folio_swap_to_device_likely(), returning true when swapout will
likely write the folio to the swap device. I would rather avoid
"writeback" here: to avoid confusion with zswap writeback as
here it is about where the folio goes at swapout.

> 
>> +{
>> +       struct mem_cgroup *memcg;
>> +       bool ret;
>> +
>> +       if (!zswap_enabled)
>> +               return false;
>> +
>> +       rcu_read_lock();
>> +       memcg = folio_memcg(folio);
>> +       ret = (!READ_ONCE(zswap_pool_reached_full) &&
>> +              !mem_cgroup_zswap_max_is_zero(memcg)) ||
>> +             !mem_cgroup_zswap_writeback_enabled(memcg);
>> +       rcu_read_unlock();
>> +       return ret;
>> +}

