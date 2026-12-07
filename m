Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681456;
	b=LgxCHj8f/yZUIJkXdHtSYCFAYo8YN1FakO8JMHlYNOmJFPcOeiZUMlOH96euj+hiVRdZ
	 Z5JvQq5rkcLt+mNAZk4p7m+bwmRs0/Sp6Wzzf1Qr+dvfBJRqaawJDx9HN+d3JRE58XQ5x
	 Nyq5Gqvzdb9VD2QxoDSNtBY27yr4aqChVPYcQzeO/g+SoTZ5eo969eTdBntfvMVYVaFDn
	 3+KMd/S8kzVgFMuQ9J/HNaEQW+Nynq2HlNiZvLGu5FDHuFnYo2uz8xp7j5BDZW/QR2LrX
	 l1nXfgMfcz53pk7zWbore2X00bVqvOIFyGaF4lJDeodCspOARHhtUBrLv89nFRDNu1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ViYrKdvk7vrjl/SvyJK1odpSpI+eQ/FYCQ2/S/bp/pQ=;
	b=VHxYVr7tb0QhZAF1C0/GlBrUXfickjqhm2F2LZTXziPcdvSMPAKm64fPJVgYdjTj9Ch0
	 jXuwnM0CqYGF5E97i8rNAGtFCY6gYCg5xhlSWWyBxW2TGUWtNK7N/DY2q3C/e9kS/1TBg
	 kTCC/p4BUChLRUfApL0h+cBw4LHeeFC1R0WLFjjdd/emUktphl//gNviR86tmqIgPBfi8
	 xBrr+oRrr/kiV9dK6zCzHY3757CLSw8AwY7ZAexwKb2/QwbNnbN1k0TOL7x2++Xqv3VCW
	 cWLSVuA/MnCjayIOCUTLJqtDaHbldsPj5mnZj9YQGHiUOUVkhGuTbQChGmYFLw1t7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2vIiFZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA09606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2vIiFZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23E6B1F00A11;
	Mon,  7 Dec 2026 22:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681455;
	bh=ViYrKdvk7vrjl/SvyJK1odpSpI+eQ/FYCQ2/S/bp/pQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G2vIiFZ0/CN8Q8cEgUu/GbOC8NuanRQ1qrFTKnyhqrZWhgFs5hDFJkiFCCZTp+OEW
	 0HnzLdOSj4zp2eZltpTWxUAYCM5FKeaCY4SotCMqHorbKtm8GiU3Ffml/p2PP0M3KD
	 SHSkKSCq6C/XhQNVvcc30ZdlnMyiWaXL6JO5V5Jhc1fbgVSGTOUN3pifFJqfRPZk8U
	 9eNwWEHDG8e+EYd2lxgZp+TKAxp/We4xpSU2GO59heFl1c0GTcXLy89+s8w5YAzGwx
	 sBEbFa419iLw52tVu7rD1RSjFsEGB/8mDWl9wkgsfN5GsM6sDAwXSU1XniBJXQOe6X
	 HKQM33Zkq9Z+g==
Date: Mon, 7 Dec 2026 22:10:53 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com, 
	baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, 
	hannes@cmpxchg.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Message-ID: <axcuvMMSzb7Y8y_-@google.com>
References: <20261207210723.703678-1-usama.arif@linux.dev>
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
In-Reply-To: <20261207210723.703678-1-usama.arif@linux.dev>

On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> synchronous devices") made the allocator take free clusters before
> nonfull ones on non-synchronous devices, so that the slots of a reclaim
> batch are contiguous and their writes can be merged.
> 
> With zswap, swapout normally doesn't write to the device, so there is
> nothing to merge. But slots still pin metadata: a cluster keeps its
> swap and memcg tables until all 512 of its slots are free, and the
> zswap xarray needs a node for every 64-slot range with an entry.
> Preferring free clusters spreads long-lived entries across the device,
> so the metadata grows with the device size rather than with the amount
> of swapped memory.
> 
> On a Meta production host with a 256G swapfile behind zswap, replaying
> two hours of swap slot allocations and frees with free-first populates
> more than twice as many clusters as nonfull-first, ~180M of extra
> metadata, and it is still taking fresh clusters at the end. Left
> running, it would populate the whole swapfile, for 640M of swap tables
> alone.
> 
> Let's treat zswap like a synchronous device and fill nonfull clusters
> first when it is enabled. Discard devices keep spreading their writes.
> The cost is that pages zswap still sends to the device, on a rejected
> store or on writeback, may merge less well.
> 
> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> entries, free-first ends up with all 384 clusters populated; with this
> patch, 129 are, against the 122 needed.
> 
> zswap_is_enabled() can change at runtime, so evaluate the policy once
> per allocation attempt. Otherwise, a toggle between the two checks in
> cluster_alloc_swap_entry() could skip the free list entirely.

No SoB? :)

I assume that with vswap we can get rid of such hacks/workarounds
because the virtual and physical swap spaces are different?

> ---
>  mm/swapfile.c | 21 +++++++++++++++------
>  1 file changed, 15 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index d59fa82208620a..76cae521135cee 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
>  
>  /*
>   * Prefer a new cluster over a nonfull one if the device needs discard, to
> - * spread out the writes, or if it is not synchronous, to keep the slots
> - * of a swapout batch contiguous so that its writes can be merged.
> + * spread out the writes, or if swapout writes directly to an asynchronous
> + * backing device, to keep the slots of a swapout batch contiguous so that its
> + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
> + * rather than submitting contiguous device writes, so reuse nonfull clusters
> + * first to avoid fragmenting swap tables and zswap XArray nodes across the
> + * entire swapfile.
>   */
>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>  {
> -	return (si->flags & SWP_PAGE_DISCARD) ||
> -	       !(si->flags & SWP_SYNCHRONOUS_IO);
> +	if (si->flags & SWP_PAGE_DISCARD)
> +		return true;
> +	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> +		return false;
> +	return true;
>  }
>  
>  /* Try use a new cluster for current CPU and allocate from it. */
> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  	struct swap_cluster_info *ci;
>  	unsigned int order = likely(folio) ? folio_order(folio) : 0;
>  	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
> +	bool prefer_free;
>  
>  	/*
>  	 * Swapfile is not block device so unable
> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  	}
>  
>  new_cluster:
> -	if (swap_prefer_free_cluster(si)) {
> +	prefer_free = swap_prefer_free_cluster(si);
> +	if (prefer_free) {
>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>  		if (found)
>  			goto done;
> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>  			goto done;
>  	}
>  
> -	if (!swap_prefer_free_cluster(si)) {
> +	if (!prefer_free) {
>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>  		if (found)
>  			goto done;
> -- 
> 2.53.1-Meta
> 
