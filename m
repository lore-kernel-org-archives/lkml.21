Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007279;
	b=4KJ81IVVbuDMM3ARR6chCF0anXPhNQSUX3x+2fA9wTWIUNG4FqZhBOrkiVA7r/VNvdDs
	 X0OKzr7XLtOjShiH6GcDQ5dPgijJaWRtmqGUtOygE2IophV0utZBTy2yB1fjYwPVR38gB
	 OJCCczRt63HYUEWQLXKBRFxuitt8m2x129PKId7ScITTgtc9wX1H6xsbd4RG17olkVMea
	 v3hQ0emS4GI2PjXKHHA0Y5QNXgBpGEg4e/Qi22SJ2TPE6RCg37dhG76MullOiLJ/BI8Xw
	 WGtvSo9bTytglTBKpyTf8++cRC9MQ87caf93KFRKTwnohbh2qiy3nHBIvqsP+UbESZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EOCBcWxabeehQRRenGzDp5/TiN50gWlnWiBfvLDBifU=;
	b=h4GHFzGc1J3/AsZRKKyIY+cawQ7/2sHFoHP/DoaD4+H9SvEiKiYmCcCcFzaEG0Xysv1y
	 T04ap0C2+rruxTXi6g74DrW+/yNo9N/fNm3EwcitO+Pt0KJIj1u+pWXSWfzo+nun+oM8k
	 d6H6/k8asLMonSsygBN9ZpWltD0P+AfKuTVjsGPjwgQu+pNFpdfU+2Nwi/djYLHwOCNED
	 qQcsDkdn8XnSbQcOm079OpwCNBePq0BefRx+G8uXWi9Kl4vi+c+qKl8ExyVUA8zEiQSsn
	 oqD8CMmr2VCZ/Cm/xRG2Z2IqNyniD295CkFbuwq7JhxgTMdnad2PkQ2WQLJhCVEvArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6xtq7wQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6345606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6xtq7wQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7718B1F01562;
	Fri, 11 Dec 2026 16:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007278;
	bh=EOCBcWxabeehQRRenGzDp5/TiN50gWlnWiBfvLDBifU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T6xtq7wQ7eyK4PdOXtD6twx8loMxWAAsT4vx2DiwBa+CXg+9fDQLxu9PkSdtD9vHx
	 9WEqZbjJ1hIeHnIWN8c4KKpMGBmAcc5TOH8zPXgHVjYG5UlZm1MCuHVHhAHiQe5fj1
	 /iWOrSayaFSW7UreKkQe0X7wz2cCUhmfGvSYjDsSKjByWczQValGjEQBmALFk2RY4/
	 XzwZm2lNPBmaQ0hcu0fEXmXnvgh7mByCHIa8DYrwmRm//j/t85t54Y10x8j9hL+o/P
	 ExJrSUdTYT4eLZTssj4ubC5TqzedBRA8C08yUkI11VPhMK3OeLoWUBox3l9W8m7vqw
	 0+KWnJSTgBd/Q==
Date: Fri, 11 Dec 2026 16:41:12 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 06/10] mm/madvise: separate huge PMDs from the PTE walk
Message-ID: <axwm5xVLvhfI0Q4P@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-7-gourry@gourry.net>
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
In-Reply-To: <20261210031403.3567263-7-gourry@gourry.net>

On Wed, Dec 09, 2026 at 10:13:59PM -0500, Gregory Price (Meta) wrote:
> madvise_lru_pmd_entry() still handles a huge PMD inline, and jumps
> into its PTE walk with a goto when the huge-PMD folio was split.
>
> The PMD lock, the split and the reclaim of the advised folio all
> share a function with the PTE-table loop.
>
> Move the huge-PMD path into madvise_lru_huge_pmd(), which takes the
> PMD lock, advises or splits the folio and reclaims, and returns false
> only when the caller must walk the new PTEs.
>
> It uses the end address passed by walk_pmd_range(), which is already
> clamped to the PMD boundary, instead of recomputing it.
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

LGTM, one small nit below.

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 97 +++++++++++++++++++++++++++++++---------------------
>  1 file changed, 58 insertions(+), 39 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index 37612ce7fba6..66c69d2b020f 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -469,6 +469,62 @@ static struct folio *madvise_lru_huge_pmd_folio(struct vm_area_struct *vma,
>  		return NULL;
>  	return folio;
>  }
> +
> +/*
> + * Return false only when the folio was split and the caller must walk the
> + * new PTEs.
> + */
> +static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
> +		unsigned long next, struct mm_walk *walk,
> +		bool pageout_anon_only)
> +{
> +	const struct madvise_walk_private *private = walk->private;
> +	const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
> +	struct mmu_gather *tlb = private->tlb;
> +	struct vm_area_struct *vma = walk->vma;
> +	bool pageout = private->pageout;
> +	LIST_HEAD(folio_list);
> +	struct folio *folio;
> +	spinlock_t *ptl;
> +	pmd_t orig_pmd;
> +
> +	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
> +	ptl = pmd_trans_huge_lock(pmd, vma);
> +	if (!ptl)
> +		return true;
> +
> +	orig_pmd = *pmd;
> +	folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
> +			pageout_anon_only);
> +	if (!folio)
> +		goto unlock;
> +
> +	if (!spans_pmd) {
> +		if (!folio_trylock(folio))
> +			goto unlock;
> +		folio_get(folio);
> +		spin_unlock(ptl);
> +		return madvise_lru_split_folio(folio) != 0;

NIT: could just be return !madvise_lru_split_folio(folio)

> +	}
> +
> +	if (!pageout)
> +		madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
> +	madvise_lru_folio(folio, pageout, &folio_list);
> +unlock:
> +	spin_unlock(ptl);
> +	if (pageout)
> +		reclaim_pages(&folio_list);
> +	cond_resched();
> +	return true;
> +}
> +#else
> +/* pmd_trans_huge() is always false without THP, so this is never called. */
> +static bool madvise_lru_huge_pmd(pmd_t *pmd, unsigned long addr,
> +		unsigned long next, struct mm_walk *walk,
> +		bool pageout_anon_only)
> +{
> +	return false;
> +}
>  #endif
>
>  static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
> @@ -492,46 +548,9 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
>  			    !can_do_file_pageout(vma);
>
> -#ifdef CONFIG_TRANSPARENT_HUGEPAGE
> -	if (pmd_trans_huge(*pmd)) {
> -		pmd_t orig_pmd;
> -		unsigned long next = pmd_addr_end(addr, end);
> -		const bool spans_pmd = next - addr == HPAGE_PMD_SIZE;
> -
> -		tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
> -		ptl = pmd_trans_huge_lock(pmd, vma);
> -		if (!ptl)
> -			return 0;
> -
> -		orig_pmd = *pmd;
> -		folio = madvise_lru_huge_pmd_folio(vma, addr, orig_pmd,
> -				pageout_anon_only);
> -		if (!folio)
> -			goto huge_unlock;
> -
> -		if (!spans_pmd) {
> -			if (!folio_trylock(folio))
> -				goto huge_unlock;
> -			folio_get(folio);
> -			spin_unlock(ptl);
> -			if (!madvise_lru_split_folio(folio))
> -				goto regular_folio;
> -			return 0;
> -		}
> -
> -		if (!pageout)
> -			madvise_cold_pmd(tlb, vma, pmd, addr, orig_pmd);
> -		madvise_lru_folio(folio, pageout, &folio_list);
> -huge_unlock:
> -		spin_unlock(ptl);
> -		if (pageout)
> -			reclaim_pages(&folio_list);
> -		cond_resched();
> +	if (pmd_trans_huge(*pmd) &&
> +	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
>  		return 0;
> -	}
> -
> -regular_folio:
> -#endif
>  	tlb_change_page_size(tlb, PAGE_SIZE);
>  restart:
>  	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
> --
> 2.56.1
>

--
Cheers, Lorenzo
