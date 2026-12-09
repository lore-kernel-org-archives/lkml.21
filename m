Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802626;
	b=aKhJ7UneMlz8UqR2wHCqCjft9aCBAAr8jvC1OBIyLrUcZ+48nUt5reR2mwMd3X8uXBsw
	 /b41IDmpEvYG8to/oaorobfAP4thYAzBu43tkyF6+KNdZwFnyBq7brjuBBpycHtu3XH5o
	 HsfgXExGPM1FeLi0LzNyx87Pr9LtzZJwVIybx9VVulWY6OynglUUq9Ca4Ir0R4dF5u/o0
	 SUA6c5OhtHWyQXh8b8Uy5nRBpayoFOqbbJEQNOzLYS4M836MprTWCZZt+fUDmCvJNla+L
	 jxKMLX/GNSxNqViDbfSQY0sXrByla5v8Io6Xl+JGpKzOM+wCBrHZ0BKjyj7EmOibxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802626;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FT7zipiXWdlwPXm00Wsn6scX+lTuZtVvKmQlcB/+Ag4=;
	b=GUMZe1Hrv2N8PGoh1xg9Burqk3YM/4Z+9hzaiOJguDRkKZQlDDCpPBL8nyp4QcgmEbSC
	 w79L2Cmw8fQZiVSmW1DC4ub8LGbKZi20GmDfZoeZyIKSx65Juf/2kNDyQiKBs1LZrCfbL
	 4BCv7WEoo/W9Pv9YJDohwWoHSB8aXltlV3vO+D2Z0hsvOWgN4uTOWCK8FEBMGa4wi4vq6
	 gfVAsjj6yNKFnQgIu88Aw8l6w7qjp0EGGo1GSBJcslxiPakYtBMPUDrMvkdppAciW6lhH
	 VkfVrOFDWzTZbAhjTS0q7sVgakrAClK5KkQjE+offJblp8ne5uTBZroABsWk5/XfPOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxPyOtdp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325C3606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxPyOtdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3CD1F00A06;
	Wed,  9 Dec 2026 07:50:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802626;
	bh=FT7zipiXWdlwPXm00Wsn6scX+lTuZtVvKmQlcB/+Ag4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XxPyOtdprbdQ+E/6gziV+nKbGd4k8Gh7aLHiNW6W+ikhhkQmhasxt1AKHEZgJ+bI0
	 dbazdHVR9CxRHtC6ChQRy5ek+LDJSQnSZrl91Z7B2+IpT0zYlRpoFsZ4ecTIHYvc9G
	 E4J8xkdC8u+WymzXq6DFzci1JHX0/8fv0SyPltVLoy5RR3L2wByl4IP0sId0QW16tk
	 4VJAhk1Y1FpUV13xvcXyOf0G/bGhGI/Pn1oKOvNXDNvjpnvupQE/IFIB3uLntzihzS
	 Z9WvI7HMiGSRbVAnwJeaMGzF8Bi+SZdI/HAVhUt6+XBdk829l0XSCtcKtzTDXFJKDS
	 7Sk6nmb8LzKBg==
Date: Wed, 9 Dec 2026 07:50:24 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 2/4] mm, page_alloc: honour defrag_mode in the bulk
 allocation
Message-ID: <axkEXFdU9oUS6Oga@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>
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
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-2-ee7f3bb197d4@kernel.org>

On Tue, Dec 08, 2026 at 07:12:02PM +0100, Vlastimil Babka (SUSE) wrote:
> Sashiko reports that alloc_pages_bulk_noprof() does not ever set
> ALLOC_NOFRAGMENT despite the comment saying that it can be set.
> The biggest impact of this omission is for the defrag_mode, but it can
> also lead to unintended ZONE_NORMAL fragmentation where the regular
> allocation would fall back to ZONE_DMA32 instead.

Ouch!

> Thus add an alloc_flags_nofragment() call as in the non-bulk allocation.
> The downside might be worse performance of bulk allocations once
> pcplists are exhausted, but that's the intended tradeoff of
> fragmentation protection, especially with defrag_mode.
> 
> As a side-effect, ALLOC_KSWAPD will also be added, which may result in
> try_to_claim_block() setting ZONE_BOOSTED_WATERMARK. It's not wrong to
> do that.
> 
> Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-fefe4798-e704-4f54-a5f3-bfa0da952689
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon
