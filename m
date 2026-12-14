Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245759;
	b=08yW78RJ5tbPxkiq26j3FYlcBhHYQqvFqiopeWsiHm12WElH5GRqy2+Q6+hnfTkOTFJW
	 2ue5sly+/RLTPbJ2aR6P7mvLTwambh6TiCdpf75siv56IbOvH/4V45ZydSUwAR9FMbMnd
	 YWErJ1GwzZ9Wv3z2yhA1r3vAJrS9CZgJzak/dQ10WxQ09XpXgC7u2Y7AOz5alI9j/fKKC
	 UjciO1k3kcASwH52OuZUZv8r3UmHZO04UoCGxGQj9zvYsoqV6hdGeJNhWmVHNZQtbf/Lt
	 dkoHtCoEYZ9BXu1cYZbRwv0szyVJUimq0MvPepOI3zBFD9AiRl0Msa/IGteuE3fkpZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245759;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hq2RR30Ubm7vu0dDwIQaV2o8wuSOrJ54IDVVgrtTx90=;
	b=Hv8Hb3s51OnCa0+sfQsZnPiakkvq/Ve1pocL7YW7uEQrNdSxs/LfrfNK2YVRqhnwVtWG
	 3MTszHxpMhuju3RhHeGdD1tCgcak3eS9UWq5P6k5j9R+I+JXreYOUz2bg3v5HR3X0dkpn
	 JkmQowRNH1xUUGn3bg4z3nUxWjUKefOuMjzUTpA3ueLgph2/nptmyRB0XbOe/Ne3lZxZr
	 dTjUB14aDwEURvppQpjgosh0x8zv8he2/6/4reOTUAsPF6u8lV+UqLtKezZNEtZWXgjEi
	 tCVk+34XKtr5n2zzTGJize4bWvxLV79qL9ceuDx2a0Afjg7kzCRIVhA7cRCAykk4SFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOCN523E;
	arc=none smtp.remote-ip=91.218.175.8
Received: from mta0.migadu.com (out-8.mta0.migadu.com [91.218.175.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD89606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uOCN523E
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9UMIRo7poVI7xMN3PIZW+bmQDPOskz307zFIaU2JDvI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797245756; v=1; x=1797850556;
 b=uOCN523E2j5A2oo7W1aFV9WPa73rV9BdVQkpdp1kUZLsBipeOcZXKm4QnwRPcOCC4vY8W90A
 qVlmorqHmB+I+b0c+pwsPxXsLDwSAtvxOdE4uKSY7+zTtyiMwdJWrCdlJ15N1XFr+RngWIkPmN1
 xjIXBAu5NPZ/Pa1YtDEBmt1Y=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 8b312b46e08f1722;
	Mon, 14 Dec 2026 10:55:56 +0000
X-Mizu-Trace-ID: 8b312b46e08f1722
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev,
	david@kernel.org
Cc: chengming.zhou@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	tujinjiang@huawei.com
Subject: Re: [PATCH v3 4/6] ksm: add only_merge_zero_pages to merge only empty anonymous pages
Date: Mon, 14 Dec 2026 18:55:48 +0800
Message-Id: <20261214105548.407350-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214104219.403744-1-xu.xin@linux.dev>
References: <20261214104219.403744-1-xu.xin@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=y
Content-Transfer-Encoding: 8bit

> diff --git a/mm/ksm.c b/mm/ksm.c
> index bf8ef2df1d04..db05db980314 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -297,6 +297,13 @@ static unsigned int zero_checksum __read_mostly;
>  /* Whether to merge empty (zeroed) pages with actual zero pages */
>  static bool ksm_use_zero_pages __read_mostly;
>  
> +/*
> + * When set, ksmd only merges empty (zeroed) anonymous pages with the kernel
> + * zero page and skips the stable/unstable tree entirely for pages that carry
> + * data. This requires ksm_use_zero_pages to be enabled.
> + */
> +static bool ksm_only_merge_zero_pages __read_mostly;
> +
>  /* Skip pages that couldn't be de-duplicated previously */
>  /* Default to true at least temporarily, for testing */
>  static bool ksm_smart_scan = true;
> @@ -1657,6 +1664,23 @@ static int try_to_merge_with_zero_page(struct ksm_rmap_item *rmap_item,
>  	return err;
>  }
>  
> +static void direct_merge_with_zero_page(struct mm_struct *mm,
> +					 unsigned long addr,
> +					 struct page *page)
> +{
> +	struct vm_area_struct *vma;
> +
> +	mmap_read_lock(mm);
> +	vma = find_mergeable_vma(mm, addr);
> +	if (vma) {
> +		int err = try_to_merge_one_page(vma, addr, page,
> +					    ZERO_PAGE(addr));
> +		trace_ksm_merge_one_page(page_to_pfn(ZERO_PAGE(addr)),
> +					 NULL, mm, err);
> +	}
> +	mmap_read_unlock(mm);
> +}
> +
>  /*
>   * try_to_merge_with_ksm_page - like try_to_merge_two_pages,
>   * but no new kernel page is allocated: kpage must already be a ksm page.
> @@ -2941,6 +2965,98 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
>  	return NULL;
>  }
>  
> +static struct page *scan_get_next_page(struct mm_struct **mm,
> +				       unsigned long *addr)
> +{
> +	struct ksm_mm_slot *mm_slot;
> +	struct mm_slot *slot;
> +	struct vm_area_struct *vma;
> +	struct vma_iterator vmi;
> +
> +	if (list_empty(&ksm_mm_head.slot.mm_node))
> +		return NULL;
> +
> +	mm_slot = ksm_scan.mm_slot;
> +	if (scan_should_start_new_cycle()) {
> +		advisor_start_scan();
> +		trace_ksm_start_scan(ksm_scan.seqnr, ksm_rmap_items);
> +
> +		/*
> +		 * A number of pages can hang around indefinitely in per-cpu
> +		 * LRU cache, raised page count preventing write_protect_page
> +		 * from merging them: drain them here as
> +		 * scan_get_next_rmap_item() does.
> +		 */
> +		lru_add_drain_all();
> +
> +		mm_slot = scan_get_first_mm();
> +		if (!mm_slot)
> +			return NULL;
> +next_mm:
> +		ksm_scan.address = 0;
> +	}
> +
> +	slot = &mm_slot->slot;
> +	*mm = slot->mm;
> +	vma_iter_init(&vmi, *mm, ksm_scan.address);
> +
> +	mmap_read_lock(*mm);
> +	if (ksm_test_exit(*mm))
> +		goto no_vmas;
> +
> +	for_each_vma(vmi, vma) {
> +		if (!vma_test(vma, VMA_MERGEABLE_BIT))
> +			continue;
> +		if (ksm_scan.address < vma->vm_start)
> +			ksm_scan.address = vma->vm_start;
> +		if (!vma_has_anon_rmap(vma))
> +			ksm_scan.address = vma->vm_end;
> +
> +		while (ksm_scan.address < vma->vm_end) {
> +			struct page *tmp_page;
> +			struct folio *folio;
> +
> +			if (ksm_test_exit(*mm))
> +				goto no_vmas;
> +
> +			tmp_page = ksm_scan_vma_next_page(vma, ksm_scan.address,
> +							  &ksm_scan.address,
> +							  &folio);
> +			if (tmp_page) {
> +				flush_anon_page(vma, tmp_page, ksm_scan.address);
> +				flush_dcache_page(tmp_page);
> +
> +				*addr = ksm_scan.address;
> +				ksm_scan.address += PAGE_SIZE;
> +				mmap_read_unlock(*mm);
> +				return tmp_page;
> +			}
> +			ksm_scan.address += PAGE_SIZE;
> +			cond_resched();
> +		}
> +	}
> +
> +	if (ksm_test_exit(*mm)) {
> +no_vmas:
> +		ksm_scan.address = 0;
> +	}
> +
> +	ksm_scan_to_next_mm_slot(mm_slot, *mm, ksm_scan.address == 0);
> +
> +	/* Repeat until we've completed scanning the whole list */
> +	mm_slot = ksm_scan.mm_slot;
> +	if (!scan_should_start_new_cycle())
> +		goto next_mm;
> +
> +	advisor_stop_scan();
> +
> +	trace_ksm_stop_scan(ksm_scan.seqnr, ksm_rmap_items);
> +	ksm_scan.seqnr++;
> +	return NULL;
> +}

Hi David,

Following your feedback on v2, v3 completely isolates the merge-only-zero-pages path
into a dedicated scanner (scan_get_next_page()) and a direct-to-zero-page merge helper
(direct_merge_with_zero_page()), without touching cmp_and_merge_page() or the
stable/unstable trees.

Two implementation details I would appreciate your thoughts on:

1. Cycle-granularity mode latching:

   Since both paths share the ksm_scan cursor, switching modes mid-cycle would
   desynchronize scan_get_next_rmap_item()'s rmap_list bookkeeping from the cursor (e.g.,
   rmap_items allocated earlier in the cycle would leak if the zero-page path later frees
   the mm_slot without cleaning them up). Latching the mode at the start of each scan
   cycle (what the patch series do now) keeps both paths completely independent and safe.

2. Separate scanner (the current patches) vs. unified scanner ?

   scan_get_next_page() still duplicates the mm_slot iteration, VMA walk, and cycle
   handling from scan_get_next_rmap_item(). Do you think this split is acceptable for
   clarity, or would you prefer unifying them into a single scanner? My concern is that a
   unified scanner would reintroduce the same mode branching you disliked in v2, just in
   a different place — though I'm happy to unify them in v4 if you think that's cleaner.

Thanks,
Xu Xin



> +
> +static bool ksm_scan_zero_mode;
> +
>  /**
>   * ksm_do_scan  - the ksm scanner main worker function.
>   * @scan_npages:  number of pages we want to scan before we return.
> @@ -2948,15 +3064,32 @@ static struct ksm_rmap_item *scan_get_next_rmap_item(struct page **page)
>  static void ksm_do_scan(unsigned int scan_npages)
>  {
>  	struct ksm_rmap_item *rmap_item;
> +	struct mm_struct *mm;
> +	unsigned long addr;
>  	struct page *page;
>  
>  	while (scan_npages-- && likely(!freezing(current))) {
>  		cond_resched();
> -		rmap_item = scan_get_next_rmap_item(&page);
> -		if (!rmap_item)
> -			return;
> -		cmp_and_merge_page(page, rmap_item);
> -		put_page(page);
> +
> +		/* It's safe to switch scanning-mode only at the start of cycle */
> +		if (scan_should_start_new_cycle())
> +			ksm_scan_zero_mode = ksm_only_merge_zero_pages;
> +
> +		if (ksm_scan_zero_mode) {
> +			page = scan_get_next_page(&mm, &addr);
> +			if (!page)
> +				return;
> +			if (pages_identical(page, ZERO_PAGE(addr)))
> +				direct_merge_with_zero_page(mm, addr, page);
> +			put_page(page);
> +		} else {
> +			rmap_item = scan_get_next_rmap_item(&page);
> +			if (!rmap_item)
> +				return;
> +			cmp_and_merge_page(page, rmap_item);
> +			put_page(page);
> +		}
> +
>  		ksm_pages_scanned++;
>  	}
>  }
> @@ -3837,12 +3970,53 @@ static ssize_t use_zero_pages_store(struct kobject *kobj,
>  	if (err)
>  		return -EINVAL;
>  
> +	mutex_lock(&ksm_thread_mutex);
> +	if (!value && ksm_only_merge_zero_pages) {
> +		mutex_unlock(&ksm_thread_mutex);
> +		return -EBUSY;
> +	}
>  	ksm_use_zero_pages = value;
> +	mutex_unlock(&ksm_thread_mutex);
>  
>  	return count;
>  }
>  KSM_ATTR(use_zero_pages);


