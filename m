Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359036;
	b=btr96YR4IyNJ86y7oFQuR8vzMtvEagV3Z03ZMGkMjj7L4nc4j1IvPtVUJIZvDcQvELAk
	 B+xPSfgcGId3Ke5tV+2WEiI+bLnq+Yabv8sQ5lMWBspJArkAyeD5pg4drAO/Gvo489L6w
	 c7n7S407pQLrOrnclb1trnt+AZu4DQwBxhy0LX8l40Z0WTH/hYuU22nYtNI+f4ySusaoE
	 xlkG3jfPMuXaUKfY1lHKGZNdh60Be7GeDI9YXTUixs4dg+4aoFG/sQjY3+lxx/a7XP7bg
	 ywtU3mjmKA0/y/royw2+IYXwJXkwfSU4A4Cub27Q5ws/zayQqyFq7CjT6GafqBwfjsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359036;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lpnAtjRCOT+24LqGS4MQJ92GzvZijkqrjNG6Oc4BLTU=;
	b=3gyjkpVM0XS1mSQq6xXyk4lptXMWyoc4ugzPzsWRLHxErq8IXdcKcd/D5aWn+HvGcWUF
	 TnVKLqpoPSh6l322+qbtB5HJDJAV79d0dfwQ9ZIKnM/VNv2rFE9FjUclQaMLsiaPOEnul
	 aaMk4p4ZQs/4MULRR2cX0/kzbeKE2imkhK2xjkg+6vktnpjpF+UPpHQ9S1sB7oBymssFt
	 DMQXh9GqKD3jKZ3eUdhxcXbhMNo6rYStNxpHHUK4RjD0487wkfeXeu4dussVUVCUWzYsw
	 zDRKug3Md9ktR5EZRm5m3RuBJ9vsYH2esJBwfSCcrWBnjTVD8807cTZ3HfC83Ja7GqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6bWYGK3;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ACD606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18ACD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6bWYGK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=lpnAtjRCOT+24LqGS4MQJ92GzvZijkqrjNG6Oc4BLTU=; b=A6bWYGK3QTu7HdecEB4a3IYWTZ
	fLljvly8529NOKLXmF53XhUL84C7dYFxjxMFDF+a9liIOPRlARYLWUenlwqAR5P+M/TvMb7JIjVqE
	i/86OTUF3Rvvss2QnWCDT3+gl+r2+pZfQyutUQFTcXktvlK60vpFTjMqE5Tyape2lYfSjtfduShbQ
	jXWr71Ag6mBuSo0fGCtFqGrSTcJn/+iXESIrneL0RjHNedxx24rKrsejacg03ma8ik4YXaCtYEEnm
	mu41yiexYyRUuHWOqc6PL91mGfLHV5/4GR6tkkfTZJSPO6/BK5/95djYbb0WR/Hj+Djd+fdQehlFe
	6H4d0sKQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL2i-0000000Ge7o-1TcT;
	Fri, 04 Dec 2026 04:37:12 +0000
Date: Thu, 3 Dec 2026 23:37:05 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Zi Yan <ziy@nvidia.com>
Cc: David Hildenbrand <david@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at
 PMD level
Message-ID: <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>

On 26/12/03 11:17PM, Zi Yan wrote:
> The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled

Nit, the hash for the disabling patch would be useful here.

> the PMD-level discard, because it cleared the PMD before checking whether
> the folio could be discarded, and munmap() or mremap() could skip that
> transiently none PMD.
> 
> __discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
> cleared, until the discard is committed, GUP-fast no longer follows an
> invalidated PMD on any architecture, powerpc page table check no longer
> counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
> balanced when an invalidated PMD is set again or cleared. Discard lazyfree
> THPs at PMD level again.
> 
> Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
> PTE path does before lowering RSS. The PMD path has skipped it since the
> PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
> split lazyfree THP during shrink_folio_list()"), so a discard could lower
> RSS without recording the high watermark first, and VmHWM could be
> under-reported.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-7b977303b42b%40nvidia.com?part=7
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Lorenzo Stoakes <ljs@kernel.org>
> Cc: Rik van Riel <riel@surriel.com>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Harry Yoo <harry@kernel.org>
> Cc: Jann Horn <jannh@google.com>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Kyle Zeng <kylebot@openai.com>
> Cc: linux-mm@kvack.org
> Cc: linux-kernel@vger.kernel.org


Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/rmap.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/mm/rmap.c b/mm/rmap.c
> index f0c17d2e04847..32acae9efc313 100644
> --- a/mm/rmap.c
> +++ b/mm/rmap.c
> @@ -2285,6 +2285,19 @@ static bool try_to_unmap_one(struct folio *folio, struct vm_area_struct *vma,
>  		}
>  
>  		if (!pvmw.pte) {
> +			if (folio_test_lazyfree(folio)) {
> +				/* Update high watermark before we lower rss */
> +				update_hiwater_rss(mm);
> +				if (unmap_huge_pmd_locked(vma, pvmw.address, pvmw.pmd, folio))
> +					goto walk_done;
> +				/*
> +				 * unmap_huge_pmd_locked has either already marked
> +				 * the folio as swap-backed or decided to retain it
> +				 * due to GUP or speculative references.
> +				 */
> +				goto walk_abort;
> +			}
> +
>  			if (flags & TTU_SPLIT_HUGE_PMD) {
>  				/*
>  				 * We temporarily have to drop the PTL and
> 
> -- 
> 2.53.0
> 
