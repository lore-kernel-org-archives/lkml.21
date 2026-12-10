Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903227;
	b=M3RKxLps4C4AgvfBVctgA12myzmkr54cAnbSc7/WFAgsg8ewH0lqdzS+Npm/ViugAe47
	 Hec8rUVCJ8Hmo7kFrU8ZCT+JHaXr2huDTvR5KG/Hf9O/J6oW2ljIyd68O1MNDUuK2m3ib
	 qwlkszy0DkDemWdJH0OsPdOgnos58MHBBq0kO7TlU1HLWyNC3Nsk5Kl8Qy0RUN6bYrNCE
	 q3UjpyajrMDp3vp6WI5HAisVv3l7f9easbLUS+D0gfdojTNzwMjz3Xp/vNhQnbgy4R8QV
	 my5NPgFgy81+XzhRq4je/xW6yiJQ2KVmES0Dpzh35zO37d+H9KvxvwxdtVS4gZTEAFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903227;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=IqkslKw42hxKqq/GWXykNRkW/2jiEfVX86xxybzLtVE=;
	b=1//HyqR0vmpErMc/kBoUqz6zV0l7XvP/N9kjnpuB4BnBuguCzmo7yiPUPgagfUANzzdb
	 nWYsqXFZNHr7z0mOntXBLGcsVNhQU3ANaZYcCam5AcPzrR3CktmeCD69AGuII9j/VYO6o
	 OZNeZTlyRVGrnF3QORzy2cVfCYNy0eYOxe3HkbdI02dGSPhwe/IICUH1pEq+dQgLUY0KR
	 wfMzB69M/vxpgN7jtXNQ5pNXAurb56dmXXrV2pPujGsKV4q6hkLBqZtVhaDjlctC5lAK4
	 1gbLqPRTrhBbOaZAqoqjPUJtc+ooSNj7KJ9I8EbWVlANAB48APmoW+SqaL/gRDXCbag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThYxMEfU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B01606A31A;
	Thu, 10 Dec 2026 11:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThYxMEfU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74E4B1F0092B;
	Thu, 10 Dec 2026 11:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903227;
	bh=IqkslKw42hxKqq/GWXykNRkW/2jiEfVX86xxybzLtVE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ThYxMEfUph4CUTgi6xX+c5ku3nr0ThNHNuX0plmjHqVmuejdo5EVeXQ2TNik8cXh1
	 1O9lVBTPPILDezlGzqIvboHGlH6fg73FDXKqLAY03LCnrCjbYNMaVA+/QYkmGe6JYi
	 s2ztmNSMpozbC7Kp7S8gtLPJEqY279+59XOAnCdapqQBsLUufYN3yfiyvJxv6qr6B7
	 oMP2ae6gSfVSx/e72CJZ2dPLrP+B4Rmg4J2s9ypI14CoK4uCywEu2aWzsyMXFozlJG
	 p88/5a/DflqL993b8Ix006wvd+LRf3z/Mm56GYncfOsQTNSB5tfow90TPE4xOFR75g
	 a1Ii4XJQhRChQ==
Message-ID: <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
Date: Thu, 10 Dec 2026 12:46:59 +0100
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
Subject: Re: [PATCH] mm: shmem: don't expose 'deny' and 'force' via the kernel
 command line
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
 <axqN6ZniqCtgcmIL@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <axqN6ZniqCtgcmIL@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 12:41, Lorenzo Stoakes (ARM) wrote:
> On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>>
>>
>> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
>>>
>>> Thanks :)
>>>
>>> The clanker points out that this was already all totally broken anyway. So if
>>> somebody sets transparent_hugepage_shmem=deny that's parsed in:
>>>
>>> start_kernel()
>>>    -> parse_args()
>>>      -> __setup()
>>>
>>> Which happens before:
>>>
>>> vfs_caches_init()
>>>    -> mnt_init()
>>>      -> shmem_init()
>>>
>>> Which does:
>>>
>>> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
>>> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
>>> 	else
>>> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
>>>
>>> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
>>>
>>> For force shmem_parse_huge() does:
>>>
>>> 	if (huge == SHMEM_HUGE_FORCE &&
>>> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
>>> 		return -EINVAL;
>>>
>>> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
>>> somewhere previously.
>>
>> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
>> either.
>>> I think probably worth mentioning that this was already totally broken here?
>>
>> Good point. Will metion this.
>>
>>> But now we have an issue in that transparent_hugepage_shmem=deny previously
>>> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
>>> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
>>>
>>> I wonder in general whether it's worth having a shmem_parse_huge() failure
>>> fallback to 'never' rather than to the default?
>>
>> Sigh, there is always some contradiction here. Before my patch, parsing
>> 'transparent_hugepage_shmem=force' failed and it will fallback to the
>> default.
> 
> Yeah I know, it's a real pain :) sorry, I really appreciate your change
> here, but obviously the kernel makes everything tricky especially when it
> comes to THP which is riddled with all sorts of weird legacy stuff...
> 
>>
>> Moreover, as you said, both 'force' and 'deny' were broken before, so I
>> think the semantics of falling back to the default on a parse failure sound
>> reasonable.
> 
> I think better to go to 'never' AND fail the parse rather than the default
> mode.
> 
> I think arguably you should set to 'never' on parse fail _in general_
> actually. If you can't tell what the user wants, disable seems sensible to
> me.
> 
> Thanks again for the patch :) I think if you tweak it a bit it's all good.

Ok, I'll wait for a respin.

-- 
Cheers,

David
