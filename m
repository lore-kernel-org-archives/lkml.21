Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322587;
	b=5nGB4ZFS+JjnnNcYie/ClU7oi6qNPTbHG1+HYJloui8Z7zlpH6eGJpBQ6k35QobYfX8S
	 Z8PvDHqye7GL1l9WXsNcEyP0r8PWqSD5t80LPMLeuPwX7U07n+Hy6KTb8CM+mH1wuX28M
	 HWJpqSXpqs9EXAsTNIPVR27+GjF7wuS6cZmiy0U8WWH92uGgh0akGVKxUuSp9BZ4cTjir
	 D/fPn3wml8AB7KRR6+MNA6ZzDgCjtFS8Hh8HGDxrZHTW1dz8/d1Iik22RRY7MmijDlN4a
	 OcgNCLfyS+jw3crxyqf4mDf5A6VLHB4WYcDk20aFNnNfPER/14SJ0mIO02zyDkCoASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322587;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uXZrqamvim8XJTNuTCeli7ruybGRi6stq6oWF/6I6E0=;
	b=xX5G4p3Y6vG52aC6cxETR04JFrEdwXgyQ6sneqx+TOsORf4sBEPRM/3s+8ROnTXuYLLz
	 +YlB2tYVri8TDEIEZv5U7uz3ltVbF8VcTuBxteBzYnkjR2zJt3Nf0QNZ/cKVlMHBiZ9W/
	 KeFBBDBiU+ixdGY20IEouQy4tqDc8wP3ukXNFHg70OQNOAH5GGo+9FlPCYC3lro/MH9im
	 XGviz6ChJJU18n0tBDATVp/KYiE046kUeELSdHtFJAClafU1iJNoWpz2leXBco7Guxo/r
	 nyj4gVHO9QHiuWHUbFGKt2LA+/gbz9fCBFsQz2xBz6YTfWSL68b4a2vPp4qUU3BVrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kUZLft5+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98F58606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F58606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kUZLft5+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 44D9A1477;
	Tue, 15 Dec 2026 00:16:23 -0800 (PST)
Received: from [10.57.91.191] (unknown [10.57.91.191])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id F2F083F86F;
	Tue, 15 Dec 2026 00:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797322585; bh=/2p402BmJxK8sf8V5IO+t14NqZe7im3HnKeTVyzo1G4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kUZLft5+Sa9X3mBqo8+YWWBapC48kVB7l9FyfPR/Eg+EaR3VA4js6R5mQ9X6cUSj0
	 360pwenRu8vAEg3bNYSYC4KmTO01s8ba64rETUpVHFNaBLT1YV98k/J+09mdOo9pwU
	 NIczbEBI5yHdzEx3ZihSAm8DPWEMWK5YyB7HLtEg=
Message-ID: <6ac78092-685d-46a9-9e82-61ab4b0ebff9@arm.com>
Date: Tue, 15 Dec 2026 08:16:20 +0000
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
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>, David Hildenbrand
 <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Kevin Brodsky <kevin.brodsky@arm.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
From: Ryan Roberts <ryan.roberts@arm.com>
Content-Language: en-GB
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 06:56, Linu Cherian wrote:
> A file fault racing with an invalidate would normally find the
> folio in page cache. But then, an overlapping invalidate could
> remove the now-unmapped folio from the page cache while the
> first invalidation's TLB flush is still pending. A fault can then
> install a new folio before the pending TLB flush gets completed.
> 
> Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
> takes care of CoW paths. Extend the pending-flush checks to
> non CoW file-backed PTE and PMD installation.
> 
> Signed-off-by: Linu Cherian <linu.cherian@arm.com>
> ---
>  mm/memory.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index b0d84acd5e22..94db0d0681a1 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
>  	if (arch_needs_pgtable_deposit())
>  		deposit_prealloc_pte(vmf);
>  
> +	/*
> +	 * Concurrent zapping might have dropped the PTL but not flushed
> +	 * the TLB yet. Flush before installing a new folio.
> +	 */
> +	if (mm_tlb_flush_pending(vma->vm_mm))
> +		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
> +
>  	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
>  
>  	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
> @@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
>  		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
>  		folio_add_lru_vma(folio, vma);
>  	} else {
> +		if (mm_tlb_flush_pending(vma->vm_mm))
> +			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);

Don't you now have this in both the if and the else? Why not hoist it out?

>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);

