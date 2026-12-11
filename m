Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968100;
	b=zUjoMWgr2aS2XqHaTKUV0lY8QFY8ef2dLCWM7CMeZ3bwsVjlbvW6bn676OU0Bnc3Ujj9
	 APiI07tAW/S11cZF5B2U88yAOc9zRoLK4d++UVqZEjaJC+8o9k18hoffVV5IaQz31srWi
	 eezJFen2ouma6pqylB1yFCUm6M3YaaOvNU5m0zKO5sjVZZpMw+l6FkuxXBQYmX+1fzzI3
	 lbBJPgVHacgT6FhaVbImO6EFZewpOkWTjav/m4Ce8hUGqu76FOKvVjqDOKgk271+021XB
	 1XRy8cy/Dg8kLJGWecoHBPs0xJceZn+evwxgz6J/2zPCejYSqvvA5ompBO408gzP78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968100;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=oBc0hfAsmDMW3SbsH3tGCFVCf6ZDcK4EP01B6P2d5/s=;
	b=wt0iG5ZzHDSLbUjy8LcMeBeXxL6ydM9SsIDJjdNePls1fZrnXNAVdKvixz9z3m2djFDE
	 by2PKW5mhLOmeNcO8LK7SdNdhPSAhrrCQqoLQwiM0CrvFjLyoEgY9GbxopANNbJatcQ6S
	 sVSqyctVL776PwH+EQGwDtpwiyJGHBa3n0i/vKIDzJFIxJn22eS8LaC9fzXfLaaJc6T6t
	 mqlk6OwpPVM6/qTWUlRHQBmxB6cVNYPTUflEVYulyeFVGzKZ4t8WH+LeffiW3MfEVhv8F
	 WjBCUPpDWyYlXnqrovQ0j8DSjD7Qpn+aBPcRf1+KraxAgx4b2jjoQgHKRZ2rPdF0MrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cmCMppjt;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F1A606A31A;
	Fri, 11 Dec 2026 05:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cmCMppjt
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796968096; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=oBc0hfAsmDMW3SbsH3tGCFVCf6ZDcK4EP01B6P2d5/s=;
	b=cmCMppjtt1noM+Uz3mFsR2wi65Pjmxob9Y7RcgUeWrTp93qdVDPzNqVPzrL7uXP6FkB934gavPximkpU+qxDAUTi0oOgOP+pmLahs3BX/5YvSgKZQL0kU3XQf3bnM1junVfknB7HN4J2WF5kY0OUHBaIhc6sq+9NbtFQ5RobibE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R791e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGyYltH_1796968095;
Received: from 30.74.144.153(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGyYltH_1796968095 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 13:48:16 +0800
Message-ID: <96d5e6ea-11ad-40a6-9ad6-984011d07f13@linux.alibaba.com>
Date: Fri, 11 Dec 2026 13:48:14 +0800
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
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
 <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
 <axqN6ZniqCtgcmIL@gremlin> <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <a1ed19ba-83e6-40be-8937-eee39941a634@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 7:46 PM, David Hildenbrand (Arm) wrote:
> On 12/10/26 12:41, Lorenzo Stoakes (ARM) wrote:
>> On Thu, Dec 10, 2026 at 01:36:39PM +0800, Baolin Wang wrote:
>>>
>>>
>>> On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
>>>>
>>>> Thanks :)
>>>>
>>>> The clanker points out that this was already all totally broken anyway. So if
>>>> somebody sets transparent_hugepage_shmem=deny that's parsed in:
>>>>
>>>> start_kernel()
>>>>     -> parse_args()
>>>>       -> __setup()
>>>>
>>>> Which happens before:
>>>>
>>>> vfs_caches_init()
>>>>     -> mnt_init()
>>>>       -> shmem_init()
>>>>
>>>> Which does:
>>>>
>>>> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
>>>> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
>>>> 	else
>>>> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
>>>>
>>>> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
>>>>
>>>> For force shmem_parse_huge() does:
>>>>
>>>> 	if (huge == SHMEM_HUGE_FORCE &&
>>>> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
>>>> 		return -EINVAL;
>>>>
>>>> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
>>>> somewhere previously.
>>>
>>> Yes, before my patch, 'transparent_hugepage_shmem=force' could not be parsed
>>> either.
>>>> I think probably worth mentioning that this was already totally broken here?
>>>
>>> Good point. Will metion this.
>>>
>>>> But now we have an issue in that transparent_hugepage_shmem=deny previously
>>>> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
>>>> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
>>>>
>>>> I wonder in general whether it's worth having a shmem_parse_huge() failure
>>>> fallback to 'never' rather than to the default?
>>>
>>> Sigh, there is always some contradiction here. Before my patch, parsing
>>> 'transparent_hugepage_shmem=force' failed and it will fallback to the
>>> default.
>>
>> Yeah I know, it's a real pain :) sorry, I really appreciate your change
>> here, but obviously the kernel makes everything tricky especially when it
>> comes to THP which is riddled with all sorts of weird legacy stuff...

Agree. :)

>>> Moreover, as you said, both 'force' and 'deny' were broken before, so I
>>> think the semantics of falling back to the default on a parse failure sound
>>> reasonable.
>>
>> I think better to go to 'never' AND fail the parse rather than the default
>> mode.
>>
>> I think arguably you should set to 'never' on parse fail _in general_
>> actually. If you can't tell what the user wants, disable seems sensible to
>> me.

Fair enough. Will do if no other objection.

>> Thanks again for the patch :) I think if you tweak it a bit it's all good.
> 
> Ok, I'll wait for a respin.

OK. Thanks both for reviewing.
