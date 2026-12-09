Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807597;
	b=SE5dxPIqKgd2A5e1sdJCQWmaIsJW768Lw1yDt8N76Pc89i6DSQ+bKVa60TOpa11neT8H
	 T4G0SWVisyuYSPd/xt0gfeVa2Bv56z+7rB0ynGC0GgctJ+ERCpxCI5bjym3mCc9RaO7KG
	 /3k+jUHYpAQ0WIxmGnr9nJMvXENVUjTve483i486V2GbIEvhYykA0xBtNyRRwso5iMCDe
	 pHa0fF+T/tJacJgeECQTnzhQczbaGSwhhKU2UqH7ILqliPsoXeMNp/7BZjQsNSA4uIY2D
	 lVSrlPWQg6dTH44hvWC6ROvpeDS8kyfSeXsPK16+j2F40D3cyJIj2q6k/EHHL1jTxhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807597;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1kc3aWYXLStoHKZ/NQutVny8lrhEcAfsIaJ0DCjZPhQ=;
	b=RDRDt1Pcjqw8ozZXHBTyt8Fy2Pvsb4uaLRWBwZl0o0+VS55Fp1unLsHqRpBtrCZ324xH
	 JhQY0ebPW9QT8KQgRMn5l+E0y4ltekWXS/FnHCjbGs5KRirjI3t52eMXFtTAFoJA7+M7B
	 65SfFp4D3Vu8W2714kEKKRzbmJzoFIZo/uFslaXp/GRWuS6pVyOGe4K1bKUr+EO5ZO3np
	 lsQMWJV2r6j0F2LGwVvXBjDyfA4EGL8Ni+IgSfRWaQOXM48FlH9w5biK0+3KbQMOl7KLi
	 WKOe+fZMo1uPhygHw18H/MiuHeCUcFNEaqfRBjwllRpRx1UQoIYDoZ3yw3vmpmDmYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq2VWC8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18674606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq2VWC8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1446C1F0092B;
	Wed,  9 Dec 2026 09:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807596;
	bh=1kc3aWYXLStoHKZ/NQutVny8lrhEcAfsIaJ0DCjZPhQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hq2VWC8rOU26n0a44JYZ954ZxJ9MPX6fa3n56meLspWxvWdd9W21hA8+cLKTVAyQy
	 Hp6Le9fWEcm9jizbuOElenZHzUZFTavVffMu8VpfYB7AIZgbCOHbGTxFgkF15+zfJM
	 dZX3/1ZL9H6g9BjVTgZ3A5waD4vhsjvAsqRCxcKbGZQNkpfJYFSqEELL1ToDHTZRIq
	 nmDZu4pZkyLDn1PBVOrvOOrjEciH8mISz77E7GGmys9JwRBD6/Wx8AL1qJw/YiBV93
	 g/4xIbD6t0YsyCtDmbP794aLwwSQ+iP9QEYf2TuOPTU1nZ/ssVkU8TdC0vi84YzDaa
	 O0zbXC3BDYang==
Message-ID: <3b270953-bbc9-4252-8d12-be24c89b75d7@kernel.org>
Date: Wed, 9 Dec 2026 10:13:07 +0100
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
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Chunsheng Luo <luffyluo@tencent.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
 <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <55082164-4fab-465d-bf48-ad57395b54be@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 09:43, Baolin Wang wrote:
> CC David and Matthaw.
> 
> On 12/9/26 4:15 PM, Chunsheng Luo wrote:
>> From: Chunsheng Luo <luffyluo@tencent.com>
>>
>> A hole in a private mapping of a tmpfs file is logically all-zeroes. The
>> fault path nevertheless allocated a page-cache folio to back it, which
>> accounted i_blocks and, on a write fault, was then COW'd into a private
>> anonymous page - charging memory twice for zero data.
>>
>> This matters for sandbox workloads that keep a sparse VM memory template
>> in tmpfs and restore many sandboxes from it with mmap(MAP_PRIVATE): as the
>> guest reads and writes its memory, the template's holes are replaced by
>> real page-cache folios even though the mapping is private, so the template
>> stops being sparse and tmpfs memory usage keeps growing.
>>
>> Handle the hole directly in shmem_fault():
>>
>>   - read fault: map the shared zero page read-only, mirroring the
>>     zero-page path in do_anonymous_page();
>>
>>   - write fault: zero-fill the already preallocated COW page and finish
>>     the fault with VM_FAULT_DONE_COW.
>>
>> Shared mappings and non-hole pages keep using the existing
>> shmem_get_folio_gfp() path. The hole handling is skipped when
>> mm_forbids_zeropage() is set, the mapping's pgoff is out of the file's
>> i_size, or a swap entry is present.
>>
>> Signed-off-by: Chunsheng Luo <luffyluo@tencent.com>
>> ---
> 
> This should be an RFC patch.
> 
> This is not just a tmpfs problem, as other filesystems have the same 
> issue. IIRC, Matthew mentioned before that we can avoid allocating 
> physical memory for zero ranges *in the generic pagecache layer*. So I 
> would not suggest adding this kind of special hack in tmpfs.

Yeah, this is all known for a long time and I don't think we want to change that
right now. We have more important things to do :)

-- 
Cheers,

David
