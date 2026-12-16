Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424136;
	b=RimHe98Os2W/zACYkTJ3JGT0p8OUthn+MpzKAPWzz5+ZpREAYnwRm22kzBvT2XIgUVuL
	 vTZ7qMLTK0yqMZHfN8XuxqwyF7Lt0UDSrljXYNexjATQB2cdTjPdHQyr97G+XonAQvU/u
	 ea4+umb90CEfigqyDv9R68Lb5bi4vkYC+lJ6ORZGtmykW8s7scUEYqwv6fYhMIeeGG2vc
	 8h4YQ165q+bi3offCtgvmqY2VbQwrQz/cN77A3WNOYZGYnl03ezMV37ab+tskws4nS4j5
	 vFeuIzo+iltmWovu5irNV9scoMWSTNjE6PzcOePyQeHAf/3413VpveHGonMOsgho33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424136;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JFBlvdLtzTyPaaBFt9OIVG/Ixiz8klpPhaUuKNxCUPU=;
	b=WEq02E4bZ89mqyCo36nfS9EW0eUUlJ79Y3fuvsE5uhainqYnN8BYbL4H11xXJbG2ntNh
	 eAHGM/+F+u1hxE+3Nhy+r5mbZX7sfZtGHrWoD870TdYcFlFBsrQgafteT0Mddw72bu5wW
	 YXxGGeZd0eMOBlsUEUB2l/VocEqCf2FBFIiPSREmW3IkEYUWf5X0FvmLyLVZZZD3c1dA3
	 A77i6/zqOqtBexeQx4ewBg7BOjS4pWeogTXP6b2AdkqlNuPhAQnV1fHCP/CxRzDwAlnox
	 cEH8Hlta6NdgHNv6Ja+7ZY5RDdsSQMTNLD+x/c9iXbTMzjIryXaBhRnFefGlygHxxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VL9UYHcM;
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E162B606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E162B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VL9UYHcM
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=WuaVCXq83n5Svtz6bA5or/xXFrCfgS07FOGDZITWK0k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797424132; v=1; x=1798028932;
 b=VL9UYHcMB1wf0bIice9BrJD/oru4ytAKFZQ8HSnw0oyn+gkwwkOM99D1ySlK4wKQRnCJ9Y9P
 zPUwu7Ux/fWk/DGmS9B2bTDeXGuXcgLKdgyhB/xlBH4MFqjcsGnqDIGGe5TshTkHBo3h2i5FyNl
 DFfzDt75/Sgqhwu9eUQLxILM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ef06852c24dadac5;
	Wed, 16 Dec 2026 12:28:52 +0000
X-Mizu-Trace-ID: ef06852c24dadac5
X-Migadu-Flow: FLOW_OUT
Message-ID: <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
Date: Wed, 16 Dec 2026 20:28:33 +0800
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
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>, David Hildenbrand <david@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Suren Baghdasaryan
 <surenb@google.com>, Charan Teja Kalla <quic_charante@quicinc.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Ridong Chen <chenridong@xiaomi.com>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
 <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <4c75cd3a-b8c4-40dc-a029-6e23fbfdb6f0@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/14/2026 4:11 PM, Baolin Wang wrote:
> 
> 
> On 12/11/26 3:36 PM, Ridong Chen wrote:
>> From: Ridong Chen <chenridong@xiaomi.com>
>>
>> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
>> decoded from the shadow entry matches the lruvec of the refaulting
>> folio.  When a folio is evicted from one memcg and faulted back in from
>> another, the refault is dropped from the statistics entirely.  This
>> happens whenever file pages are shared between memcgs, and also when
>> the evicting memcg has been removed in the meantime: its private ID is
>> gone, so the shadow resolves to the root lruvec.
>>
>> The classic LRU accounts the refault to the memcg that owns the folio
>> now and only uses the shadow's memcg for the activation decision.
>> Reading a 200M file in memcg A, reclaiming it, then reading it again
>> from a sibling memcg B gives:
>>
>>                                workingset_refault_file
>>                             classic   MGLRU   MGLRU, patched
>>    A kept                    +48648      +0          +48643
>>    A removed                 +48648      +0          +48643
>>    read back in A            +48648  +48643          +48643
>>
>> Userspace that watches refaults to detect thrashing, such as Android's
>> LMKD, does not see these refaults.
>>
>> Account the refault to the folio's lruvec before looking at the shadow,
>> like workingset_refault() does.  The per-tier refault stats and the
>> workingset handling still require the lruvec the folio was evicted
>> from, since they feed that lruvec's PID controller together with its
>> eviction stats.
>>
>> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>> ---
> 
> Good catch. But I don't think the right Fixes tag is 3af0191a594d, as the 
> problem already existed before that commit. So I think it should be:
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> 

Hi Baolin,

You're right. I built ac35a4902374 and ran the same test on it: a file
read in memcg A, reclaimed, then read back from a sibling memcg B
(with A kept or removed) gives +0 workingset_refault_file, while
reading it back in A gives about +33K. So the refault was already
dropped there, and 3af0191a594d only moved the counter before the
recency check.

I'll change the tag to

Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")

in the next version. Thanks for the review!

> 
> Anyway, with this addressed,
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>

-- 
Best regards
Ridong

