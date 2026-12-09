Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819501;
	b=eW7/tKfodUfWV3ujB27+z4te3AOQz5ctswH+qmUHW9ovynmrvEFXjKzfPnNAd2c2HzDm
	 1s17qL5RyHtUXTuNd4WQQCHo3bBQEjQWzkdBi1KgXHYu6fe91yBbdwaSaINLTnDD+DJBm
	 yuDhPdtjVLD8wfka/Uh3Zjv1QGSQ110YHNjJUaHaoAw/v+GMzb8cslOVrp3cQDezCkLcb
	 SdxQc+btVqgoZbaHSkVgJNGP4ubCNVKtlvwF3Em7X4Nx9YZ0ymc2qU1eRKBj8fStBuqHi
	 7i95Q1fzSRmtZ0DXT7gl/T6tPcYhQGe8KjMx70FDxDI6HvwxKLQlyac9MklGBiCReTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819501;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yoZI5jty2SvknBSJnA7w/MfK+Iur0l7OFemtyDeblTc=;
	b=z48nrZNolyROQ9+yQ+6PlycYRDKRVOHNaIsA9egcNTYV+jFa1QBrZJetY7v7nG5jCybF
	 wAmVCciFAen9bNPm4tiz7MZ9/LI3AYJi62VU2MhCl4hg111pG4DiAaROibKw9omCCXpbo
	 FPHgMyOYGJ6oXgqFNGK7bIfnp8w/9QtAmyQo/eMe12HzuD50rI/W2S4QP2lliiBoJF6mo
	 MLO96VE/KjkCia8LGPocAbDimviu7oO1vyFuJ1U4cdjBkqGpYzh7/2Yq8TtLndEW8WO1c
	 +5Ht/FIZXMuuA4WqEpC2gNNPBJmZq3S51CIs8Eaj4cL7UYa3lbXyrpisX54KszFdSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YawYwAhS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092B3606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YawYwAhS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4004A1F0092B;
	Wed,  9 Dec 2026 12:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819500;
	bh=yoZI5jty2SvknBSJnA7w/MfK+Iur0l7OFemtyDeblTc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YawYwAhSVR8rJmeK9Zm6NMprCTEmz69kvmMJQSFXZvYKLz7mUmRhHQv6RxC4gOaPS
	 GEI5mRDG8QuPKLg/6/C15zugfVWelDDWBvUIOL2UhjWYsKCIsiAXB5blehBfbzQa7o
	 fsqaZ93/pfN8UHyhhPKC3SOKnbS4lglvathWgGFwYxQicNvMpv+IspVTuPaSB9md6p
	 zQlaG4mq7Ut77NsYAtLJ9kerEUaFVXZE8A5/GSKiITgI8SrRBX24KiOOSKl/yTtsVS
	 1sLtIUWgmFwXbk1OsN3o5A3F7TfectEh84SWtqFj0rmOCCFsTMdK4OLNjAJlLGBtrb
	 2UX2Yl5s34ytA==
Date: Wed, 9 Dec 2026 12:31:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Xuewen Wang <wangxuewen_ky@163.com>
Cc: akpm@linux-foundation.org, liam@infradead.org, vbabka@kernel.org, 
	jannh@google.com, pfalcato@suse.de, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Xuewen Wang <wangxuewen@kylinos.cn>
Subject: Re: [PATCH] mm/mincore: batch page-cache lookups for page-table holes
Message-ID: <axlIyZQO2zdJH_A2@gremlin>
References: <20261209121128.2132438-1-wangxuewen_ky@163.com>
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
In-Reply-To: <20261209121128.2132438-1-wangxuewen_ky@163.com>

On Wed, Dec 09, 2026 at 08:11:28PM +0800, Xuewen Wang wrote:
> From: Xuewen Wang <wangxuewen@kylinos.cn>
>
> Page-table holes currently query the page cache one index at a time,
> repeating lookups and reference operations within large folios.
>
> Use find_get_entries() to batch these lookups and fill each folio span
> once. For shmem swap entries, continue batching adjacent indices. If a
> gap may cover a multi-index swap entry, release the batch and use scalar
> lookups for the remaining range. Release referenced folios through
> folios_put() without draining per-CPU LRU queues.
>

A commit message should say why you're doing something, this doesn't.

> Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>

You've not said why this matters what workload actually motivated, user-visible
effects, really anything.

In any case, we're not really accepting this kind of change [0], esp not in
-rc6.

And the code is really horrible, not upstreamable at all.

[0]: https://lore.kernel.org/linux-mm/a2f584f6-e382-4876-aa6d-d5a34de6ee59@kernel.org/

> ---
> 64 MiB KVM queries on Xeon 6766E and Kunpeng 920:
> CPU time change versus the unpatched baseline (negative is faster).
>
>                                       Xeon     Kunpeng
>   Resident large folios, tmpfs        -98.55%    -98.91%
>   Resident large folios, ext4         -90.48%    -93.01%
>   Order-0, cold swap                  -15.53%    -30.25%
>   Large-folio prep, cold swap          +0.38%    -58.63%
>   Order-0, swap cache retained         -9.65%     +0.55%
>   Large-folio prep, cache retained     +0.42%     +0.01%

What are you actually measuring here?

>
> Resident-file results query page-table holes. Large-folio preparation
> means >90% compound pages before swap-out; reclaim may split them.
> Warm swap retains swap-cache pages; cold swap evicts them with guest
> memory pressure and verifies zero residency bits during measurement.

I can't parse this sentence at all.

>
> Medians of boot medians, 11 samples of 128 calls after three warmups.
> Regular and warm-swap cases: eight and four boots per variant,
> respectively; cold swap: sixteen on Xeon and eight on Kunpeng.
>
> Functional, folio-split and concurrent swap/truncate/punch/regrow checks
> passed on both platforms. Separate x86 Generic KASAN and helper
> ASan/UBSan checks passed. x86/arm64 builds were warning-free and
> i386 mincore.o compiled.

What actual workload motivated this?

This whole thing feels like you asked an LLM to be succinct :)

>
>  mm/mincore.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 73 insertions(+), 2 deletions(-)
>
> diff --git a/mm/mincore.c b/mm/mincore.c
> index 3ed3ce06adf2..41b0fa69fd63 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -9,6 +9,7 @@
>   * The mincore() system call.
>   */
>  #include <linux/pagemap.h>
> +#include <linux/folio_batch.h>
>  #include <linux/gfp.h>
>  #include <linux/pagewalk.h>
>  #include <linux/mman.h>
> @@ -136,12 +137,82 @@ static int __mincore_unmapped_range(unsigned long addr, unsigned long end,
>  	return nr;
>  }
>
> +/* Only used for page-table holes; single-page PTE lookups stay scalar. */

A single AI-sounding comment...

> +static noinline_for_stack unsigned long

noinline_for_stack?...

> +mincore_file_range(struct address_space *mapping, pgoff_t first,
> +		   unsigned long nr, unsigned char *vec)
> +{
> +	struct folio_batch fbatch;
> +	pgoff_t indices[FOLIO_BATCH_SIZE];
> +	pgoff_t index = first, last = first + nr - 1;
> +
> +	memset(vec, 0, nr);
> +	folio_batch_init(&fbatch);
> +	while (index <= last) {
> +		pgoff_t batch_start = index;
> +		unsigned int i;
> +		unsigned long done = nr;
> +
> +		if (!find_get_entries(mapping, &index, last, &fbatch, indices))
> +			break;
> +		for (i = 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio = fbatch.folios[i];
> +			unsigned long offset = indices[i] - first;
> +			unsigned long pages, count;
> +			unsigned char present;
> +
> +			if (xa_is_value(folio)) {
> +				if (!shmem_mapping(mapping))
> +					continue;
> +				vec[offset] = mincore_swap(radix_to_swp_entry(folio), true);
> +				/* A gap may belong to a multi-index swap entry. */
> +				if (i + 1 < folio_batch_count(&fbatch)) {
> +					if (indices[i + 1] == indices[i] + 1)
> +						continue;
> +				} else if (index == indices[i] + 1) {
> +					continue;
> +				}
> +				done = offset + 1;
> +				break;
> +			}
> +			pages = folio_nr_pages(folio);
> +			count = min(nr - offset, pages - (indices[i] & (pages - 1)));
> +			present = folio_test_uptodate(folio);
> +			if (count == 1)
> +				vec[offset] = present;
> +			else
> +				memset(vec + offset, present, count);
> +		}
> +		folio_batch_remove_exceptionals(&fbatch);
> +		folios_put(&fbatch);
> +		/* Swap entries can cover multiple indices: retain scalar lookup. */
> +		if (done != nr)
> +			return done;
> +		/* A folio ending at ULONG_MAX wraps the next index to zero. */
> +		if (index <= batch_start)
> +			break;
> +	}
> +	return nr;
> +}

This code is utterly horrible. No thanks.

> +
>  static int mincore_unmapped_range(unsigned long addr, unsigned long end,
>  				   __always_unused int depth,
>  				   struct mm_walk *walk)
>  {
> -	walk->private += __mincore_unmapped_range(addr, end,
> -						  walk->vma, walk->private);
> +	struct vm_area_struct *vma = walk->vma;
> +	unsigned long nr = (end - addr) >> PAGE_SHIFT;
> +
> +	if (vma->vm_file && nr > 1) {
> +		unsigned long done;
> +
> +		done = mincore_file_range(vma->vm_file->f_mapping,
> +					  linear_page_index(vma, addr), nr, walk->private);
> +		walk->private += done;
> +		addr += done << PAGE_SHIFT;
> +	}
> +	if (addr < end)
> +		walk->private += __mincore_unmapped_range(addr, end,
> +							  vma, walk->private);
>  	return 0;
>  }
>
> --
> 2.25.1
>

--
Cheers, Lorenzo
