Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515736;
	b=VgmAgBj5Yjx2jyivApdeCZDZg0BMZaHcTxjw1833oP3amtVZY40H36wTJL6pN9cklLZF
	 myIiPNpWblucZax+buJkD/dUy2l/6CKeydg89xYSoIPslsnOT2ZkhMEIgaK1EWN6Ypwtl
	 bTMkA2X1jFcXY+4hjsj5snmBanbjOUFFGZlKz1H/mzaTW3pYerIlx8YOFIvEeap5rd4YC
	 NKdh8M6SdGiuRKxWd0ge2D0w8y+17Q5HL4HaAFxpubhcf/9xLR63pxGHgy1iEsEBuRjwE
	 NG7f5mzkvnkhPHr7QkkHRP09kEMr4vJZoMPKdSC8OTEsv0rTG5d7XFRCG2CcD0V2j0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515736;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2IGLOODRMNvg9ZMNUKK6IQ1OesfNrjd+MmHMGOlQrcY=;
	b=wr8UAHGJvCxH2DyHWyH1QXB00MGErs67GBJUIkeU+nTU+J9faLfidZjlqmDccEABMr0S
	 h+55SdqO28pzHwThug2OocSbXDVlPJNGScN1DXgHitY2pEU/BMM5L8DjPiU7vptNwBiBZ
	 yxHfBvv7SuZP14vvzYRMcDbmzHOFQ7pzV7/4aSOHEMHNQ9bGa8q5clDyiyQ1Ac7iiiNOF
	 RuxJOiJmJ340/IKpwVBOqB98zn/MGnEqttaLELJES5ie+Uru+SEryHbVioY96sar/eNNX
	 Pq4HXFf55axNBnD4zWaHSAc95vHLzIYeHl+/g2uGODqvqp/Soptld/SUbb25Cs5XdoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDYHsCge;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3C9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JDYHsCge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449DA1F00936;
	Thu, 17 Dec 2026 13:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515735;
	bh=2IGLOODRMNvg9ZMNUKK6IQ1OesfNrjd+MmHMGOlQrcY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JDYHsCgercmTEf1dyFga0UbiJsME6EzMI/uSOac6h7BY61qJd7WpayR4N41KnztdT
	 l6e07DwtAnx4BJDG/dwEBbKKswkEWyjhNVGbmtf460cFN7AFTxjw6dl+M/zKDrnhZG
	 THS4RIFMmxf1I/ZYyJEghrGV6A67vKFKPN4flVmIxGMlBXxM3izumptz/4CmIUCPlj
	 s0Ub9RqVvPWqDca7/X7vSfb9RXTnaG1RORX2l4B8sCG4D1dKpTDNjMA7dSv1E1B8sa
	 axlV3yAEuHx5wB2HbVyemckvaTW5Marb9lLQ9PHKUYZZSPJFPsHicgnfeouW4ABw3Z
	 wlVdAB2/b2KXA==
Date: Thu, 17 Dec 2026 15:55:29 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Suseendran Bhaskaran <suseendranb@google.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	Mukesh Pilaniya <mpilaniy@redhat.com>, kexec@lists.infradead.org,
	kernel-team@meta.com
Subject: Re: [PATCH] memblock: keep KHO preserved memory out of free range
 walks
Message-ID: <ayPp0TtJqktNFyEa@kernel.org>
References: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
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
In-Reply-To: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>

Hi Chris,

On Fri, Dec 11, 2026 at 12:18:45AM -0500, Chris Down wrote:
> After a KHO kexec, the memory that the previous kernel preserved isn't
> reserved in memblock until kho_memory_init(). Until then memblock only
> allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
> are not constrained to that however, so code walking free memory also
> gets this listed.
> 
> This happens for example in cma_declare_contiguous_multi(), which
> Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
> range, the fallback can build it on top of preserved memory, and the
> pages are then handed out as HugeTLB or movable pages. For example with
> a 2G reservation and test_kho's test ranges:
> 
>     hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
>     cma: Reserved 2048 MiB in 2 ranges
>     hugetlb_cma: reserved 2048 MiB on node 0
>     [...]
>     WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
>     test_kho: KHO restore failed
> 
> early_memtest() is another such case, and with memtest= it writes its
> patterns over the preserved memory before any of it has been restored.
> 
> Let's try to fix this more systemically than previous patches by having
> both iterators only walk what memblock considers allocatable.
> 
> Note that calc_nr_kernel_pages() is an exception since it needs the
> whole list of ranges, otherwise the hash tables will come out too small.
> 
> With this applied the reservation above correctly fails (because the
> fallback no longer finds 2G free), and test_kho restores its data.

I ranted a lot about related stuff here:

https://lore.kernel.org/linux-mm/ayPnKKOKxFps9886@kernel.org/

so let's have a link for completeness :)

> Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
> Fixes: d59f43b57480 ("memblock: add support for scratch memory")
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
> This is the memblock change that I asked about in [0]. If we go this
> way then "mm/memtest: don't overwrite KHO preserved memory" [1] isn't
> needed any more, since memtest= on a KHO boot then tests the KHO bootmem
> instead of being skipped.
> 
> [0]: https://lore.kernel.org/r/axmdfizO_6qL_Hgy@chrisdown.name
> [1]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name
> 
>  include/linux/memblock.h | 16 ++++++++++++++--
>  mm/memblock.c            |  9 +++++++++
>  mm/mm_init.c             |  4 +++-
>  3 files changed, 26 insertions(+), 3 deletions(-)
> 
> diff --git a/include/linux/memblock.h b/include/linux/memblock.h
> index 40e6e0aa2f8d..d3a5c3779d0f 100644
> --- a/include/linux/memblock.h
> +++ b/include/linux/memblock.h
> @@ -336,10 +336,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
>   *
>   * Walks over free (memory && !reserved) areas of memblock.  Available as
>   * soon as memblock is initialized.
> + *
> + * The walk only covers memory that memblock itself can allocate.
>   */
>  #define for_each_free_mem_range(i, nid, flags, p_start, p_end, p_nid)	\
>  	__for_each_mem_range(i, &memblock.memory, &memblock.reserved,	\
> -			     nid, flags, p_start, p_end, p_nid)
> +			     nid,					\
> +			     (flags) | memblock_free_range_flags(),	\

I don't like this.
I really hope we can hide these details inside memblock.c.

> +			     p_start, p_end, p_nid)

...
  
> diff --git a/mm/mm_init.c b/mm/mm_init.c
> index 0744c433cfd2..0609ec6b46a8 100644
> --- a/mm/mm_init.c
> +++ b/mm/mm_init.c
> @@ -1342,7 +1342,9 @@ static void __init calc_nr_kernel_pages(void)
>  	unsigned long high_zone_low = arch_zone_lowest_possible_pfn[ZONE_HIGHMEM];
>  #endif
>  
> -	for_each_free_mem_range(u, NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr, &end_addr, NULL) {
> +	__for_each_mem_range(u, &memblock.memory, &memblock.reserved,
> +			     NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr,
> +			     &end_addr, NULL) {

As I said in another thread, I'm not sure calc_nr_kernel_pages() should
rely on for_each_free_mem_range() at all.

>  		start_pfn = PFN_UP(start_addr);
>  		end_pfn   = PFN_DOWN(end_addr);
>  
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.
