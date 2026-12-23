Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006932;
	b=2/fI6NtfJqjXCuSMFKTR1Wx/oK/JqmMtJHIZCgSQFu0whP6l1fUvFSrATwTOU+vKJQ6q
	 SWYqBKl2iGzsI6E6ks+QrrWAjTQyfukai7VaLHGWI7OiPxpZ23Ztwq//F5LoxkAFZY7iu
	 dUlT9LZWBzfC8HAMNWtrUx0vMztw/lv1/S+Xu4pEcOr36tZkCjnKuF94pF0qmhYOsTDGa
	 jgJvYVSnLwSrGKuuSgo84gQI0ocQsZRlUTtqFwDegvLSTFUgfSTyOmGa+cUfM0Zc5R7i+
	 FjdFNmgkOVFRMiSPAOtoIFn4aBw6SUKhk4GvOR+yxdoQgRy5QXRlntc0UG1lvJlD/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006932;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TVjXdKE5wYmvdV/er8OftVF/M9Yt2AZ8WSjCdyA79Ok=;
	b=WZ6l8twOg2Mhicu4gn1p14dxlt/6XCms76M+3FzocdwcBfk9WIO3q5xTCPETPuCJpOAV
	 keHI88W8JNPF/DTAmP9tUy9iVdzUoEPBq6Szqv9Vew9jkcEMEDHdi/o2kzmLKqANWqThM
	 GIlEbD1h4QQfzoI4qr42ffozQ7A8mm3BLEgHOQH9iqSgwuZcKuZl4MnP3BqPKD7T6rO9G
	 iz2mx+nMLcDTHCtsaRbapGU3mpqfun/XIz7ZQrLthfagOnrc0jVVau2L65+BLd94twyPX
	 oL9ApnX4nqVK5GzBFiyUJBC5IXsdXiLjpEPOLsDMpg81rN5yAIKoi8XAZ5Xdrt3336Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSXGUjLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8DE606A31A;
	Wed, 23 Dec 2026 06:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSXGUjLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB22F1F000D9;
	Wed, 23 Dec 2026 06:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006932;
	bh=TVjXdKE5wYmvdV/er8OftVF/M9Yt2AZ8WSjCdyA79Ok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gSXGUjLNfRxvDMs4/qX6ft96VhL3guTJ+pwk9rHI5YlNHekKN0EGiI3j+6REnejK3
	 OGxmlThubEgrN7hF8cn4I9iLZRaspYw/Gq02QxJFfGtPos9LZay31yVsdXUYKPe+Cl
	 Vgo/qHCubxykLPGG/VTAQdYVP64NdBfsyQZh80FeDcumPUvPsiELmAVYgMsR7LuNHB
	 0lvD/XW4p6g0CJB13oSUw0aDvJ2og9gS6bjo7VD6htTPdr/YPhyk7mce1HSwEUVI7X
	 mIZLoHyuQ/1W51jPwTWcUD+mv3yFliH4Fez84QNntK8Aj9kpGNwTJfJxx+mt+iRuoB
	 dTDXYTe5hOCCg==
Message-ID: <58bbe3cf-63d4-4d62-8d15-3613a64b1c31@kernel.org>
Date: Wed, 23 Dec 2026 07:22:00 +0100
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
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>, Chuanhua Han <hanchuanhua802@gmail.com>,
 Barry Song <baohua@kernel.org>, Baoquan He <baoquan.he@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan
 <surenb@google.com>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
 Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>,
 Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>,
 Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org>
 <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 17:25, Kairui Song wrote:
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
>>> Series layout> =============
>>>
>>>  1.   Preparation, no functional change: should_skip_vma() takes the
>>>       VMA and the walk, so that the new walk can call it directly.
>>>
>>>  2.   Walk each mm under per-VMA locks instead of mmap_lock.
>>>
>>>  3.   Keep the PTE lock across a handoff at the PTE level, instead of
>>>       dropping and retaking it for each VMA in the table.
>>>
>>
>> There is a lot of hand-crafted VMA lookup+walking code in there that makes me a
>> bit uneasy.
>>
>> Does it really make sense that vmscan.c implements all that itself?
>>
>> I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
>>
>> From a quick glimpse this is open-coding too much in vmscan.c
>>
>> VMA (lock) maintainers, please have a look if/how it should be done cleanly.
>>
>>
>> Last but not least, it was raised in the past that we don't want to make MGLRU
>> ever more special. What's the plan here?
> 
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locally
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.

Yeah, the page table walking part is one thing, but the lockless VMA lookup part
another. This definitely shouldn't live in vmscan.c like that.

-- 
Cheers,

David
