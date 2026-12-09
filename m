Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803225;
	b=ITidyD8xKq3GmoOIE6CQFRr3CprtD+Nu3RFFhkYN3KsT45ZBuBLqn2BZHMfIUXQMz1b2
	 5m4Ntv+qcPamBepSsjgRsw4Of1m+8rxoaWpLZKmhFkQ6em7+16kcK2630yRga/WxPUnG3
	 JIIZV5Vcnf0Sy68WLyCBjzBiivLgcQzsQxd39bEUSs/a+RBK28op7cWYUdDiNlCUDGlDT
	 9HtKeYaPzO8pbxPKh+bBuztc3fj0yM6PZaWbONV9825yBAPBsk57/UUUwjC1ORtMAnRKD
	 Wvj6QD3CZZfqbebDIFzviwhAOg+CIyn7It1OqWsNZ4wA/OF4lKX9o3po2rJcomXJ8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RKbrp8YCezOK3l9OVhC7IhMd8AtEyhIpsGN3p7KOMQg=;
	b=xFdQMBm+NYj4AauJigdppTo6FHvwaTV6PLnOoIBXf1OtRxuVTN0oPMjX767b5B8NPey7
	 GuuOaPlEC54L7/GIv7G21TNCo60CVPoRaW+hx6v8k1YpUGrhtFCVxgjNc3Vw4DbDVsFgv
	 K7RzhekZcr/nFUeP4iziv7NKKsSeYtK0up6BZMXMoQn86adX4XbONy3OD1I4VftaARUSZ
	 O8q9Qt+PAhrqvDICL8ds3M2wqX/Gpc32sFmYjMii0NymIRGZn0V+FMZ1dKBAPTo2e5Yk8
	 Xm2oqdJEWBfd1CgjxlYHj6xYL6NfY6t2fkSnv4bGYm4ujZU/Hv2e4tE2vmb98XJVzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpohpy22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94F5606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpohpy22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008F81F00936;
	Wed,  9 Dec 2026 08:00:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803225;
	bh=RKbrp8YCezOK3l9OVhC7IhMd8AtEyhIpsGN3p7KOMQg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mpohpy22vlD9dwKeNA1EED8nwZG5GfpSPd2iQ5EtfDRsP6ae9QOeGVyUYJv6rSrsV
	 A4uJC+SNPzGIe90e73g4NeUOY9NIiyY2VorQmlZmiausqd3/Wp7uypjd8iphYDD0y2
	 Vinb1hEYrLiCJe6bF3PGv/B1bnkEeu/Yr6I2KbqD/9zvrTEDASnF63Pf31cCy0ZQl4
	 QppIZe5a62x2B2Vu4yVH25qbF0wn1t5IZi/K9glM0qgIkkM8ciT9MrC6fL5dJry++k
	 cd+CRadWEWJ2Pdy+6/GtCMllIgnqImURuBSoPSozQDuLa/JRhcsxXTYIJzQ5M958AD
	 KDgRji2r7TrBw==
Date: Wed, 9 Dec 2026 08:00:23 +0000
From: Harry Yoo <harry@kernel.org>
To: Muchun Song <muchun.song@linux.dev>
Cc: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	Alexander Lobakin <alobakin@pm.me>, Mel Gorman <mgorman@techsingularity.net>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, David Rientjes <rientjes@google.com>, 
	Gregory Price <gourry@gourry.net>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma
 folio when pinning
Message-ID: <axkJoOux5Xbh1cA_@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
 <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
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
In-Reply-To: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>

On Wed, Dec 09, 2026 at 02:40:00PM +0800, Muchun Song wrote:
> 
> 
> > On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> wrote:
> > 
> > A local LLM review of the fix for [1] flagged that with hugetlb_cma we
> > can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
> > pinning, but these folios are not pinnable.
> 
> Hi Vlastimil,
> 
> Actually, folios allocated from hugetlb_cma are pinnable, while those
> allocated from other cma regions (or MOVABLE zones) are not pinnable.

TIL :)

> > Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
> > succeeds, the pin also succeeds instead of a previous -ENOMEM.
> > 
> > This however doesn't address the case when the folio was already mapped,
> > so the pin will still fail in these cases.
> > 
> > There is also a user visible effect where pins can now fail with
> > -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
> > hugetlb_cma_only is set.
> > 
> > Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
> > fails to allocate for COW, it calls unmap_ref_private() to unmap the
> > folio from child processes and then retries. The comment there notes
> > that a child may be killed if it later faults.
> > 
> > Before the patch, a pin-triggered COW in the owner allocated a CMA
> > folio, so that path was not taken. With the patch, when the allocation
> > fails, the children lose their mapping and the owner reuses the
> > original folio. The pin then succeeds only if that folio is itself
> > pinnable.
> > 
> > [1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
> > 
> > Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
> > Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> > ---
> > mm/hugetlb.c | 9 ++++++---
> > 1 file changed, 6 insertions(+), 3 deletions(-)
> > 
> > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > index da5d04edf7c1..664bacc41d59 100644
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
> > {
> > 	struct folio *folio;
> > 
> > -	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> 
> So the problem is in alloc_contig_frozen_pages_noprof not hugetlb_cma_alloc_frozen_folio.
> We should fix alloc_contig_frozen_pages_noprof. Something like:
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..589ec20791a7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -7614,6 +7614,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
>         bool skip_hugetlb = true;
>         bool skipped_hugetlb = false;
> 
> +       gfp_mask = current_gfp_context(gfp_mask);
> +
>  retry:
>         zonelist = node_zonelist(nid, gfp_mask);
>         zonelist_cookie = zonelist_iter_begin();

That's what patch 3 does!

> Muchun,
> Thanks.
> 
> > -	if (folio)
> > -		return folio;
> > +	/* CMA folios are not longterm pinnable */
> > +	if (!(current->flags & PF_MEMALLOC_PIN)) {
> > +		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> > +		if (folio)
> > +			return folio;
> > +	}
> > 
> > 	if (hugetlb_cma_exclusive_alloc())
> > 		return NULL;

-- 
Cheers,
Harry / Hyeonggon
