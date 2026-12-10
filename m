Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881005;
	b=estJezETNxoBTJZwhVsnkKJkv2DfxG57ePjBMrZ3SGVvqUOohdqR2Lb0BFrfkgvqn44T
	 OBB/YuVaVE4m5EbN59+XvU3jfM6NP+OXRiEm5qhY/kLF1oxWQDQ7MxGZpy86t2hD6Ige+
	 rg76uGQ8SLCTRwerJuGFQfKlwFJTK7v2Ah8EtKE+7F6P5GUvCMo1vX76rVyHNa9eFwAHH
	 N0HofjTDp7kRm+y1F9GEGOk13h2zU+nrhZ2fsYu9G5H/Cp9nqS1Oo0O0tVNgWTSPqoRhw
	 pMD4nNNN3lUHvkoR44mfDtVGZOAnOHERI8/LlmkX9uxvOABV0P57QfcQoVcAvBtlD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881005;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9l6gGkAanyuERfxyPep1/RpZN7kB9yiNgXlPfxi1/NU=;
	b=1eHsb+eqb+wf0EaAPJu+SMjnkNk7ZkdqVZz6mvPO+/TdErYbjBq7GdP95QB9zJXe6RNF
	 6X0ZETwnkifj1LnZRwNaOVbEkvaQxH6lyRmX8BVE7+J5w8XqMFq5e38gt7D/CE1cApAYN
	 5uKHKuUFHOBeBRU7trzQUmrpn7BWFdOfCLVHD3fIzG1scRljdMqgmreW2JnmjZX5HOxUR
	 A62VF9h4O6PuHkW8nSiK+FmmtylTsyaBcfjiRU05DGGB8gwEi2gsT+tJklsYcRGWzNJFW
	 n5CJllY9FSZh2Q/YsWhN3udHQk9p+e693EbY3s1mCUG53Rly0yBu7mBAYgRyFT9y5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z8tHtdrr;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5399E606A31A;
	Thu, 10 Dec 2026 05:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5399E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Z8tHtdrr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796881001; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=9l6gGkAanyuERfxyPep1/RpZN7kB9yiNgXlPfxi1/NU=;
	b=Z8tHtdrrNHYgkdEd36RJY7+jpVvxXCxwhc4MV7yotTa/JIEkbOxCzg+0sdveaPpPvCJU+W8nfj0HjkePuNnFgZcET8nGQz1wNbLZVyWHvx7lk2v8EzbZfi1GPm8ZTaDqeNgTz98JnKIEbscOJ+rwkg8Nrchd0vWCxnfk6YBJ+XM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=15;SR=0;TI=SMTPD_---0XGveRSo_1796880999;
Received: from 30.246.177.88(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGveRSo_1796880999 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 13:36:41 +0800
Message-ID: <2ce41558-c8a1-490f-b1ea-fe8aa4901279@linux.alibaba.com>
Date: Thu, 10 Dec 2026 13:36:39 +0800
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
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: david@kernel.org, hughd@google.com, ziy@nvidia.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev,
 kas@kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <5cbfef77032c2c5e69ee7b4df68d209c8e4f26c3.1796808953.git.baolin.wang@linux.alibaba.com>
 <axmNiIUpdt0W8bao@gremlin>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <axmNiIUpdt0W8bao@gremlin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 1:43 AM, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 09, 2026 at 05:42:41PM +0800, Baolin Wang wrote:
>> Based on the previous discussion with Lorenzo[1], the 'deny' and 'force'
>> options are testing-only configurations and shouldn't be exposed via the
>> shmem kernel command line. Instead, they can only be configured through
>> the top-level 'shmem_enabled' interface now.
>>
>> So drop these debug options from the shmem kernel command line and update
>> the documentation to make this clear.
>>
>> [1] https://lore.kernel.org/all/6e4aae7b-2c71-4109-945c-6481efde3636@linux.alibaba.com/
>> Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> 
> Thanks :)
> 
> The clanker points out that this was already all totally broken anyway. So if
> somebody sets transparent_hugepage_shmem=deny that's parsed in:
> 
> start_kernel()
>    -> parse_args()
>      -> __setup()
> 
> Which happens before:
> 
> vfs_caches_init()
>    -> mnt_init()
>      -> shmem_init()
> 
> Which does:
> 
> 	if (has_transparent_hugepage() && shmem_huge > SHMEM_HUGE_DENY)
> 		SHMEM_SB(shm_mnt->mnt_sb)->huge = shmem_huge;
> 	else
> 		shmem_huge = SHMEM_HUGE_NEVER; /* just in case it was patched */
> 
> So transparent_hugepage_shmem=deny would just end up as never before. Which is fun :)
> 
> For force shmem_parse_huge() does:
> 
> 	if (huge == SHMEM_HUGE_FORCE &&
> 		huge_shmem_orders_inherit != BIT(HPAGE_PMD_ORDER))
> 		return -EINVAL;
> 
> And huge_shmem_orders_inherit is still zero there unless thp_shmem= set it
> somewhere previously.

Yes, before my patch, 'transparent_hugepage_shmem=force' could not be 
parsed either.
> I think probably worth mentioning that this was already totally broken here?

Good point. Will metion this.

> But now we have an issue in that transparent_hugepage_shmem=deny previously
> would set shmem to never, but now it sets it to SHMEM_HUGE_DEFAULT, which could
> be set to e.g. always if CONFIG_TRANSPARENT_HUGEPAGE_SHMEM_HUGE_ALWAYS is set.
> 
> I wonder in general whether it's worth having a shmem_parse_huge() failure
> fallback to 'never' rather than to the default?

Sigh, there is always some contradiction here. Before my patch, parsing 
'transparent_hugepage_shmem=force' failed and it will fallback to the 
default.

Moreover, as you said, both 'force' and 'deny' were broken before, so I 
think the semantics of falling back to the default on a parse failure 
sound reasonable.
