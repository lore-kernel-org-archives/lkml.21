Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496669;
	b=N5U6320BzF2f2LJq+HBRmvA+Zn+bvXPSl+PjlPtwMY/1aTojbUxMdKygYWVZOwSJ/Xvf
	 SxsfwBn+onY7zidBaCh8UAskwSxSQUV7+awV0ZDELyylkN+9fwdinZZXNPwv4FtAFQWjX
	 2FddaIjBRQ+J1FEDcrPNVdGoaKEVm4I6++BCtXOdiI3YMPmbUYIPEcIrg3L3ELiPZDLb9
	 ODQiMqC8A3ZTgZSNQ6ZinFlnAnNvW93ha7RI8r4XM8kAV0GpOROYHyTZZXXGkwIVXlTLB
	 pPi0FzgZ7KQWM+q4YBMJBjo9UT6UNxtwA5b9vsBDbGXU2kMBg6KwWSVWAfWyjaX1DTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496669;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kbu8E0mvY2wfRRikFeeVRvV5RYxF+kW87dqZkbHk4bM=;
	b=sDYwzjp8r/kwTvQd95Hst/KsFHGdzlfVVqX+eWX3Xl2H686E7F9cx4KxTllgApufesj9
	 Wixibjxo/30Z5/Nq0xHFGAEP4wV/on/JwCSADbiraVn0I6ZU45cqgoJly6XuJPq0Lrfl7
	 hfgqlCyLj6vDTJ8S+L/5sVs48YBq1+eptR16+SsW2Xpmz0VjglJJBwqMetZOF4fDiar+l
	 m7BHHjGXMp+ElohP28/XWciBMefLVkkAlNGy2wbzkxPnGVWUPEMwgl9DdLGr7ozFXqMBi
	 77jKyXAW2e2wynoAoL4vuy5EsqRrDC/NWJrem6JRyKBPkHKjb195c3LEDyDL06Z7ALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yPQOEsZz;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D516606A698
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D516606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=yPQOEsZz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797496660; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=kbu8E0mvY2wfRRikFeeVRvV5RYxF+kW87dqZkbHk4bM=;
	b=yPQOEsZz54DVTuRp5Tfi3UPCsSjPzfARUIRVOCcpEaqQR5n9fm2JOFm5i3PsfbZVAXugZq+FTCJJPR5cm5hR9WT3hfiNzbYW6iB/IvAmkCdn322tY7Hlfc4bImWeQVWzQhdeusIa8rY2s3e/+YIzIq6DkGnoiWuOGQPOXyI4Pi0=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R871e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XHb6BLQ_1797496657;
Received: from 30.74.144.142(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XHb6BLQ_1797496657 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 16:37:39 +0800
Message-ID: <d2dbe0fb-0a9b-41d6-a5c0-7063077c6de9@linux.alibaba.com>
Date: Thu, 17 Dec 2026 16:37:37 +0800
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
To: Ridong Chen <ridong.chen@linux.dev>,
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
 <a7559979-0ec6-4220-ac96-3afaa8583ca8@linux.dev>
 <76e8151e-6ad8-44ef-a9f9-7fe3ce0f8e8f@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <76e8151e-6ad8-44ef-a9f9-7fe3ce0f8e8f@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/16/26 8:57 PM, Ridong Chen wrote:
> 
> 
> On 12/16/2026 8:28 PM, Ridong Chen wrote:
>>
>>
>> On 12/14/2026 4:11 PM, Baolin Wang wrote:
>>>
>>>
>>> On 12/11/26 3:36 PM, Ridong Chen wrote:
>>>> From: Ridong Chen <chenridong@xiaomi.com>
>>>>
>>>> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
>>>> decoded from the shadow entry matches the lruvec of the refaulting
>>>> folio.  When a folio is evicted from one memcg and faulted back in from
>>>> another, the refault is dropped from the statistics entirely.  This
>>>> happens whenever file pages are shared between memcgs, and also when
>>>> the evicting memcg has been removed in the meantime: its private ID is
>>>> gone, so the shadow resolves to the root lruvec.
>>>>
>>>> The classic LRU accounts the refault to the memcg that owns the folio
>>>> now and only uses the shadow's memcg for the activation decision.
>>>> Reading a 200M file in memcg A, reclaiming it, then reading it again
>>>> from a sibling memcg B gives:
>>>>
>>>>                                workingset_refault_file
>>>>                             classic   MGLRU   MGLRU, patched
>>>>    A kept                    +48648      +0          +48643
>>>>    A removed                 +48648      +0          +48643
>>>>    read back in A            +48648  +48643          +48643
>>>>
>>>> Userspace that watches refaults to detect thrashing, such as Android's
>>>> LMKD, does not see these refaults.
>>>>
>>>> Account the refault to the folio's lruvec before looking at the shadow,
>>>> like workingset_refault() does.  The per-tier refault stats and the
>>>> workingset handling still require the lruvec the folio was evicted
>>>> from, since they feed that lruvec's PID controller together with its
>>>> eviction stats.
>>>>
>>>> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
>>>> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
>>>> ---
>>>
>>> Good catch. But I don't think the right Fixes tag is 3af0191a594d, as 
>>> the problem already existed before that commit. So I think it should be:
>>>
>>> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
>>>
>>
>> Hi Baolin,
>>
>> You're right. I built ac35a4902374 and ran the same test on it: a file
>> read in memcg A, reclaimed, then read back from a sibling memcg B
>> (with A kept or removed) gives +0 workingset_refault_file, while
>> reading it back in A gives about +33K. So the refault was already
>> dropped there, and 3af0191a594d only moved the counter before the
>> recency check.
>>
>> I'll change the tag to
>>
>> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
>>
>> in the next version. Thanks for the review!

Thanks for confirming this.

> Andrew has already updated the Fixes tag to ac35a4902374 in
> mm-unstable, so there is no need for a next version.

Great.
