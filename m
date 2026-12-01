Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147288;
	b=bGEvNXpIBsm9xdQ376Ov022mRG4VHs0RcRra98nb96bcX7JTUzAFu4jddpG7YJx5Gl2Y
	 13rJB7Ee5oFkQwHa3TDYdRCjPcIj1of/gFhXAf008SaE+97jZS7Lsg4dqE+BACNWExtrx
	 EdEwYWNTM1en4d60/ETq0x12NwnSZTs8RyNGkIMOMSHD/QJhLz1R8rBgRXQogiG/itrzl
	 AutAGjIETrmHSNZOorFvDuxE40I61wdsgtv8yY/TgKoszr20Y4NWak40FkhFhjUoZ6aRE
	 aqEXJIclfgCG7HLPPcAOONIDqEM8UjaiqfUqSkkj1WJcfMSMhe1fvdwQxQ5ruEZWUuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147288;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6hCDHW5CFJY1n4xPwvtlJhvUgt6rjyV6f2gahTwewbc=;
	b=wc/C7yMFP3T9AvmzR0nYw6l2rj5TJ5cdCYBtvhKTrAeMSDKJJxfZvSTZBHsMzv3TA1VM
	 2io6Si8lYR4SzkRJnP0uSYs54jIW7nHEk5eowE0C7wYK1n7j5IPCDX7VXCYaCwzU8QxD3
	 n+ZIFQdoA2TbK9g/IY99JA/REQXOg7RcSaeRGK3GhLgfLO0Ye49LYlWqsKsM691qas5SZ
	 kF/oc2YrfqhuiWsu9tg3O2vAo7rBNXK4iMKRmpP34C5LrBcdz4oEwRa9WJ0iTZBbAkqo4
	 PGdilt3x/l/5Ci4DW12e3Pub/4s3mOrF3r76JY02x/HVHzfurgAIHdmwoJih0/3h2bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEPAHbOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95CD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEPAHbOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3C81F00893;
	Tue,  1 Dec 2026 17:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147288;
	bh=6hCDHW5CFJY1n4xPwvtlJhvUgt6rjyV6f2gahTwewbc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZEPAHbOtG5jh0LBFQqURlGqMQGDHG0+TSHmEu1yNFzkjujXRTKyl7E7Y+9bAn6NUo
	 CdXLs024VUCsQa8tIz/HZTKOPlpHjhwM5vtCRFE26eNfkmT++xswgmfBWTY7JV7A5s
	 8zduieZi7MJjOZx9dHl0EILmG8kE5iCGVf/m+m0SV44Uoszu9CtB2nGA1eeHrpchTJ
	 JuVCycjy/ldtjkkj67nfPyfqltPOp4i2e6nyB2filFEOxhk3D7pa/Mq5zYobFeiB6u
	 A4EnGsYdAHtVPzuAqybaxuVREfF+lyIUTBEnKERJsN+wMG17Zw4mvWMFvoyjCR+RRq
	 3VatG43L57MnQ==
Message-ID: <5cda167e-4e2b-4267-b6df-a85242684de7@kernel.org>
Date: Tue, 1 Dec 2026 18:48:01 +0100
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
Subject: Re: [PATCH] mm: compaction: skip DMA-pinned folios during isolation
To: Jialin Wang <wjl.linux@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Khalid Aziz <khalid@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261201154606.548937-1-wjl.linux@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201154606.548937-1-wjl.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 16:46, Jialin Wang wrote:
> Migration fails while a folio is pinned, so isolating it during compaction
> wastes CPU. Currently, isolate_migratepages_block() only checks for extra
> references when folio_mapping() is NULL (anonymous folios not in the
> swapcache). Folios with a mapping are not checked, including:
> 
> - shmem folios allocated by cudaHostAlloc() via
>   mmap(MAP_SHARED | MAP_ANONYMOUS) and pinned by the NVIDIA driver
>   with FOLL_PIN | FOLL_LONGTERM;
> - shmem/memfd folios pinned by VFIO with FOLL_PIN | FOLL_LONGTERM [1];
> - other folios that can be long-term DMA-pinned, such as swapcache
>   folios, ramfs folios, and file-backed folios pinned read-only
>   (without FOLL_WRITE).
> 
> During direct compaction and kcompactd runs, compaction repeatedly
> isolates these pinned folios, unmaps them via rmap, flushes TLBs, fails
> migration, and restores the mappings. On GPU hosts with lots of pinned
> memory and heavy high-order allocations, this makes direct compaction
> very slow and keeps kcompactd at 100% CPU for long periods.
> 
> Skip these folios early in isolate_migratepages_block(). To avoid
> hurting other workloads:
> 
> - Do not change cc->alloc_contig (such as CMA and virtio-mem).
> - Only target FOLL_PIN, not every extra reference (such as FOLL_GET or
>   short-lived pagecache references). Checking for any extra refcount
>   could skip normal pagecache folios during read(), or folios with extra
>   references that can still migrate (such as AIO ring folios).
> - Add a helper folio_likely_dma_pinned() instead of calling
>   folio_maybe_dma_pinned() directly. For folios without _pincount, it
>   uses folio_expected_ref_count() so a folio mapped many times (around
>   GUP_PIN_COUNTING_BIAS, i.e., 1024) is not always treated as pinned.
> - Check folio_is_longterm_pinnable() so we do not skip folios in areas
>   where long-term pinning is not allowed (such as ZONE_MOVABLE and
>   MIGRATE_CMA). Any pin there must be short-term.
> 
> Also move the !folio_test_lru() check right after
> folio_get_nontail_page(). It makes sure folio_mapping(),
> folio_likely_dma_pinned() (which may call folio_expected_ref_count()),
> and the anonymous refcount check only run on LRU folios. If a page is
> freed and reused as a non-LRU or typed page, we will not inspect its
> non-LRU fields or risk hitting folio_expected_ref_count()'s
> WARN_ON_ONCE().
> 
> Benchmark results (8GB VM, 4 vCPUs, 5120MB of 4KB shmem pages pinned with
> FOLL_PIN | FOLL_LONGTERM, 50 x 2MB GFP_TRANSHUGE allocations per trial,
> with fragments memory, mean over 3 trials) [2]:

But what about short-term pins that are long gone until you actually try migrating?

-- 
Cheers,

David
