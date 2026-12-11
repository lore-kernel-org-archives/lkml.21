Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014157;
	b=2ZlFJI5kt2MRaQzhEzHeFjewf/j449hzBIh+B2vuah6NmBCyxNIoRpmMxR1bJ0PJtWqf
	 0KabrrzTQzHBxUyHF9+MwjZbyCrqwyXLAQBPYmEYydaxDnafrP5av+fKLfh75x3UTtNTy
	 MYkAtnGSNoyVem3IKENw+Q1+unIZ5E99LhYHAvKe8md62vAMpP1sWfc57E83tKpxBgfKo
	 8unzysl2IEaORTZrhpjXpnR2L+KGV13j9pVCMvZLVzWQORtDqmWWbTto1zLs87hfXhdRj
	 wUv35JYeEZJnKKPaTsIl8LQ+hGqKcQcxjqcoMyO6soSdgbJiUv7xUg10zqXsyOM70hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014157;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9rbNzASZBxVhHfoWGz3y3aEbgAwK1J2DhUlRi2EgDW0=;
	b=M7bCDKNcnBdz7w2VHbHgi47dgpWUhnjW0FJO3thQhA6ewaMVQNYs4BAwMb4o5r9M7MZL
	 r6WoXIfqIXD2OTcCHjqK1EikoaGE9qo/dzj2sX8/JEyJSNrWFxP1V0YG7pWis4SVU7KTZ
	 xTmbrx+QKuIzNwqV2XMYC4TccFEoNaTuj6e1670CUPj8vUC/mD1NHNfOXWWAwDqd2YeZQ
	 Di0srj2AW7GOhokI9jkLclLBgT09iYSrfLnNBwPATxHKbIU9NPhGybqOQw0m+N7ZJuHfl
	 HvEfnnXozOLfdiMFAHdbj+pgLtimZ0uqHxZvC9o/WmeH6CEkXokEMRRqW9IbSzQKsLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftzgs97H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46487606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftzgs97H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6F11F01562;
	Fri, 11 Dec 2026 18:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014156;
	bh=9rbNzASZBxVhHfoWGz3y3aEbgAwK1J2DhUlRi2EgDW0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ftzgs97HLzH4N90hbis25qKdaz8uAkCPGgpg69JVZl5KWA+2vhMNaOu70A17iWuE8
	 sLoBUFJOqDPpLl59xV0dWadv+XRQ1uZK1F7XrNXzIJk6uLfMai+4pwtmGYBS7pviWv
	 XZkCeqcsbAr+fj21VTOPM08MsyILff+yQ6I+rIAq3WZzIHn795626g7evkX+iJ4RBv
	 GPrbmbCbT9A3QYo6rub7Y9qC0xKGuXcgOD8owVa0wqhiLWuLas2S8vBfvcrUpxHgXP
	 dhOIxLYBw5x8YH8StTcz/qPI37XpyY3fbB0jsKICSFIh/7ofpELNPL+mhsptF7RmM8
	 Cq8r4EjOwoc0w==
Date: Fri, 11 Dec 2026 18:35:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 07/10] mm/madvise: separate PTE-batch folio processing
Message-ID: <axwn50dMVzxHpFpl@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-8-gourry@gourry.net>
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
In-Reply-To: <20261210031403.3567263-8-gourry@gourry.net>

On Wed, Dec 09, 2026 at 10:14:00PM -0500, Gregory Price (Meta) wrote:
> Each pass of the PTE loop validates the entry, batches the PTEs that
> map one large folio, decides whether a partly mapped large folio must
> be split, and ages or isolates the folio.
>
> The split path also drops and retakes the PTE lock in the middle of
> that sequence.
>
> Move the per-batch work into madvise_lru_pte_batch_locked(), which
> runs under the PTE lock and returns a folio that needs splitting locked
> and referenced.
>
> The folio lookup goes into madvise_lru_pte_folio() and the MADV_COLD
> young-bit clearing into madvise_cold_ptes(). The loop drops the lock,
> splits the folio and maps the PTE table again at the same address.
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

LGTM, thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 151 +++++++++++++++++++++++++++++----------------------
>  1 file changed, 86 insertions(+), 65 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index 66c69d2b020f..39279154856e 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -440,6 +440,77 @@ static int madvise_lru_split_folio(struct folio *folio)
>  	return err;
>  }
>
> +static void madvise_cold_ptes(struct mmu_gather *tlb,
> +		struct vm_area_struct *vma, pte_t *pte, unsigned long addr,
> +		int nr, pte_t ptent)
> +{
> +	if (!pte_young(ptent))
> +		return;
> +
> +	clear_young_dirty_ptes(vma, addr, pte, nr, CYDP_CLEAR_YOUNG);
> +	tlb_remove_tlb_entries(tlb, pte, nr, addr);
> +}
> +
> +/* Return the normal folio mapped by a present PTE, or NULL. */
> +static struct folio *madvise_lru_pte_folio(struct vm_area_struct *vma,
> +		unsigned long addr, pte_t ptent)
> +{
> +	struct folio *folio;
> +
> +	if (pte_none(ptent) || !pte_present(ptent))
> +		return NULL;
> +
> +	folio = vm_normal_folio(vma, addr, ptent);
> +	if (!folio || folio_is_zone_device(folio))
> +		return NULL;
> +	return folio;
> +}
> +
> +/* Return a split candidate locked and referenced for use after the PTL drop. */
> +static struct folio *madvise_lru_pte_batch_locked(pte_t *pte,
> +		unsigned long addr, unsigned long end, struct mm_walk *walk,
> +		struct list_head *folio_list, bool pageout_anon_only, int *nr)
> +{
> +	const struct madvise_walk_private *private = walk->private;
> +	struct vm_area_struct *vma = walk->vma;
> +	pte_t ptent = ptep_get(pte);
> +	struct folio *folio;
> +
> +	*nr = 1;
> +	folio = madvise_lru_pte_folio(vma, addr, ptent);
> +	if (!folio)
> +		return NULL;
> +
> +	/* Split a large folio that the range only partly maps. */
> +	if (folio_test_large(folio)) {
> +		*nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
> +		if (*nr < folio_nr_pages(folio)) {
> +			if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
> +				return NULL;
> +			if (!folio_trylock(folio))
> +				return NULL;
> +			folio_get(folio);
> +			return folio;
> +		}
> +	}
> +
> +	/*
> +	 * Skip non-LRU folios and folios mapped elsewhere. A large folio here
> +	 * is fully mapped, so it is exclusive if its mapcount equals its page
> +	 * count.
> +	 */
> +	if (!folio_test_lru(folio) ||
> +	    folio_mapcount(folio) != folio_nr_pages(folio))
> +		return NULL;
> +	if (pageout_anon_only && !folio_test_anon(folio))
> +		return NULL;
> +
> +	if (!private->pageout)
> +		madvise_cold_ptes(private->tlb, vma, pte, addr, *nr, ptent);
> +	madvise_lru_folio(folio, private->pageout, folio_list);
> +	return NULL;
> +}
> +
>  #ifdef CONFIG_TRANSPARENT_HUGEPAGE
>  static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
>  		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
> @@ -535,7 +606,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	bool pageout = private->pageout;
>  	struct mm_struct *mm = tlb->mm;
>  	struct vm_area_struct *vma = walk->vma;
> -	pte_t *start_pte, *pte, ptent;
> +	pte_t *start_pte, *pte;
>  	spinlock_t *ptl;
>  	struct folio *folio = NULL;
>  	LIST_HEAD(folio_list);
> @@ -559,9 +630,6 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	flush_tlb_batched_pending(mm);
>  	lazy_mmu_mode_enable();
>  	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
> -		nr = 1;
> -		ptent = ptep_get(pte);
> -
>  		if (++batch_count == SWAP_CLUSTER_MAX) {
>  			batch_count = 0;
>  			if (need_resched()) {
> @@ -572,69 +640,22 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  			}
>  		}
>
> -		if (pte_none(ptent))
> -			continue;
> -
> -		if (!pte_present(ptent))
> +		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
> +				&folio_list, pageout_anon_only, &nr);
> +		if (!folio)
>  			continue;
>
> -		folio = vm_normal_folio(vma, addr, ptent);
> -		if (!folio || folio_is_zone_device(folio))
> -			continue;
> -
> -		/*
> -		 * If we encounter a large folio, only split it if it is not
> -		 * fully mapped within the range we are operating on. Otherwise
> -		 * leave it as is so that it can be swapped out whole. If we
> -		 * fail to split a folio, leave it in place and advance to the
> -		 * next pte in the range.
> -		 */
> -		if (folio_test_large(folio)) {
> -			nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
> -			if (nr < folio_nr_pages(folio)) {
> -				int err;
> -
> -				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
> -					continue;
> -				if (!folio_trylock(folio))
> -					continue;
> -				folio_get(folio);
> -				lazy_mmu_mode_disable();
> -				pte_unmap_unlock(start_pte, ptl);
> -				start_pte = NULL;
> -				err = madvise_lru_split_folio(folio);
> -				start_pte = pte =
> -					pte_offset_map_lock(mm, pmd, addr, &ptl);
> -				if (!start_pte)
> -					break;
> -				flush_tlb_batched_pending(mm);
> -				lazy_mmu_mode_enable();
> -				if (!err)
> -					nr = 0;
> -				continue;
> -			}
> -		}
> -
> -		/*
> -		 * Do not interfere with other mappings of this folio and
> -		 * non-LRU folio. If we have a large folio at this point, we
> -		 * know it is fully mapped so if its mapcount is the same as its
> -		 * number of pages, it must be exclusive.
> -		 */
> -		if (!folio_test_lru(folio) ||
> -		    folio_mapcount(folio) != folio_nr_pages(folio))
> -			continue;
> -
> -		if (pageout_anon_only && !folio_test_anon(folio))
> -			continue;
> -
> -		if (!pageout && pte_young(ptent)) {
> -			clear_young_dirty_ptes(vma, addr, pte, nr,
> -					       CYDP_CLEAR_YOUNG);
> -			tlb_remove_tlb_entries(tlb, pte, nr, addr);
> -		}
> -
> -		madvise_lru_folio(folio, pageout, &folio_list);
> +		lazy_mmu_mode_disable();
> +		pte_unmap_unlock(start_pte, ptl);
> +		start_pte = NULL;
> +		if (!madvise_lru_split_folio(folio))
> +			nr = 0;
> +		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
> +		if (!start_pte)
> +			break;
> +		pte = start_pte;
> +		flush_tlb_batched_pending(mm);
> +		lazy_mmu_mode_enable();
>  	}
>
>  out:
> --
> 2.56.1
>

--
Cheers, Lorenzo
