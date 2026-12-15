Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336213;
	b=pduAdQOxnWIxNvgC8sycgHtkn7GQo63UzYV9pGYaZVb4ce1RBZsfWSxiEOLQ6tN9yy/H
	 dS7hkg+RSWajX5olQOfWUZb8u8oSHYqsrSLZEei2YKappUrKFKltcOmgC3oxQ63XRwvCq
	 hcS6H++oZgg6c6GX/+/1IUF9PuesZV7kEGJneN3590XVqRs8ThJpjP2bOUK9HF78uKPp7
	 GsLWpNqx9WQwuoGJGKBLyfOgz/GoYTUgQTsHWeinyaJPxjQ9d3ef9qwEEg5dDDb3BXLIA
	 ZbUTL6FXwQJZa7y9rqa4eMEHV6KDk1A8zIZ+wc3JX+u+irVoOadW3yClbM83+TUH0xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mUZMsyY7uop6aSgOGWV9ku0HtHwWpm0xeTBwruW9jqA=;
	b=UtMstZn82sYBEIj1So/M32fXXn5iu7gMWNIxsaZJuejtlkhTTmfd9oBXvA54SFpBOpZb
	 Z/FmlMF3Rkn2JdW9i3hmwz4TaYto/Tx73buQbkD6Cy3VKdRVXwe7UpRWhEBqOIr6eS6zK
	 Kk64S04SyP6h5pUzeodhq0cFgxQZgZSImhB65G8z4UEAj/R+UptSCg3cqdf9kd4bgCZWu
	 J61IcDRhuTYBWIkMX2b2Vea7jPFSzfHyNzLz6MBOkviz0EWJr0WR7T0u3IuNSEm4jFi0J
	 zQA5gUN9PRl3yWiGoVhTaWRL1qUaR07TgtBBjTwrYsPugmKERpgLB8nFg55MC29XHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LkIf3ujB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2D47606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D47606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LkIf3ujB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E949B2F;
	Tue, 15 Dec 2026 04:03:28 -0800 (PST)
Received: from [10.164.19.72] (unknown [10.164.19.72])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E5A293F86F;
	Tue, 15 Dec 2026 04:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797336211; bh=q0URG1+RhRiNVR1hVCY+nAzoHXjM/1q42eF0zWme3XQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LkIf3ujBin4hSEE25AlTCoeQofxjJ9AnHDnw/wlTuQKl2pUqElf/WruN88rmWbb/k
	 6S3ZhIwBCtvz3FM4WAb1JxZLmFcDJXuZqU7mOHDh49A3c+6GS334yRWnPYJangH8Wk
	 B2Hw2NwP2IASpKqMEa4FX1f1Oc+A0Rn0qkKfDpYQ=
Message-ID: <41bb49e7-3cab-4acc-8892-36dde40119c7@arm.com>
Date: Tue, 15 Dec 2026 17:33:24 +0530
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
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Language: en-US
From: Dev Jain <dev.jain@arm.com>
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 15/12/26 12:26 pm, Linu Cherian wrote:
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

I thought a lot about a fix in the invalidation path ...
with !CONFIG_MMU_GATHER_NO_GATHER, zapping does not drop the folio references
taken by the pte mappings before the TLB flush, so there are extra references
others would see. But folio_unmap_invalidate() ignores the folio reference.

And of course with MMU_GATHER_NO_GATHER we do not delay the dropping of the
reference.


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
>  		folio_add_file_rmap_ptes(folio, page, nr, vma);
>  	}
>  	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);

