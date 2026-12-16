Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452092;
	b=SUs2hV58+Tjep56CINOdCVWIwhU3Zg5bFIFhSkRyU19XQFnmFQdAblR7nSPhdXBbssic
	 h5NnWjNiq32krmWcusa7iY/7HpxInqbFUVCtMst0YWJ3x5VNXzBxapSg/ad7Rrlyd4WYN
	 2fdnWgFbS4ipmcP56qlmt0FtNEZasnrKFk5onz+r0G9ClAl07TNoYHgnGRJ892wTeWPJU
	 1zOXETuIaykiLoNHPS4x0SPvF8MfZ3WbrNTnKTMjL3iWTRl13phOzZWm6hStbMbxR/fFN
	 BHBq/YLhvBodnPiPheC0QCyP25c0mg9SOKQAYRWaGCk2yiP6WJTzOwyzV1TMNewYMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452092;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fXjbDe5CR3IBB+MSxeLU4/6C8OW4bmlrbUc9dhi1kWY=;
	b=Bk6A+FkuiUZyVArcDfvz9utSEeh4+6lpNYmJRIAVeFmgSCt5RhaklOXzs6x4goAuZb9r
	 kyiMHOiJi+eZ+b0dRYlyGU1tX6FC16btGLkTdaXUWxYdFO5So3Xrf0LeA5FoY4A/kjZZw
	 GiNWnv4fVT5sJGabCrOXxteRYS2f5mmvszonGM0d3sG35UjpHEmV4T5TLWvQRapOuSaGP
	 K8GfpdlLeFbBtoKsQ9+lnRa5EY2N3p7O7JmGBwIXOxHSPAY9tr6WnFaZOvpm4MUFazj9Z
	 epS+Q/NPyKix1p71NmZPkwI5ZskKdRjzlOjIITUn2Pwl7nEXSd2R9kHXYTAhmnBlaRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="D/Ujm1Vh";
	arc=none smtp.remote-ip=91.218.175.43
Received: from mta0.migadu.com (out-43.mta0.migadu.com [91.218.175.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4451B606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4451B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D/Ujm1Vh
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nZpsSn9tkEu5QTu/cE5YpuNVIw5yednLifPY+gBWp84=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797452085; v=1; x=1798056885;
 b=D/Ujm1Vh/eptJ8HL7ujdsdAnYd0NNINafeo8pl47J4F2MQ2BFqEGn/DB8zTypBijBIeO99ya
 HhceSlHIyFMz80LgStsHxemswTjfM3eDC5WwN0eNF0dLUe0Pyl27Hhv225A+CeaWusaJnkwxtLL
 wX4LRDRLEt+4R6Mt56g97u84=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f8893902ff9a8dcc;
	Wed, 16 Dec 2026 20:14:45 +0000
X-Mizu-Trace-ID: f8893902ff9a8dcc
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	alex@ghiti.fr,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
Date: Wed, 16 Dec 2026 12:14:40 -0800
Message-ID: <20261216201442.3233098-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 9 Dec 2026 10:11:05 +0100 Alexandre Ghiti <alexghiti@meta.com> wrote:

> Hi Usama,
> 
> On Mon, Dec 7, 2026 at 10:07 PM Usama Arif <usama.arif@linux.dev> wrote:
> >
> > >
> > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > synchronous devices") made the allocator take free clusters before
> > nonfull ones on non-synchronous devices, so that the slots of a reclaim
> > batch are contiguous and their writes can be merged.
> >
> > With zswap, swapout normally doesn't write to the device, so there is
> > nothing to merge. But slots still pin metadata: a cluster keeps its
> > swap and memcg tables until all 512 of its slots are free, and the
> > zswap xarray needs a node for every 64-slot range with an entry.
> > Preferring free clusters spreads long-lived entries across the device,
> > so the metadata grows with the device size rather than with the amount
> > of swapped memory.
> >
> > On a Meta production host with a 256G swapfile behind zswap, replaying
> > two hours of swap slot allocations and frees with free-first populates
> > more than twice as many clusters as nonfull-first, ~180M of extra
> > metadata, and it is still taking fresh clusters at the end. Left
> > running, it would populate the whole swapfile, for 640M of swap tables
> > alone.
> >
> > Let's treat zswap like a synchronous device and fill nonfull clusters
> > first when it is enabled. Discard devices keep spreading their writes.
> > The cost is that pages zswap still sends to the device, on a rejected
> > store or on writeback, may merge less well.
> >
> > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > entries, free-first ends up with all 384 clusters populated; with this
> > patch, 129 are, against the 122 needed.
> >
> > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > per allocation attempt. Otherwise, a toggle between the two checks in
> > cluster_alloc_swap_entry() could skip the free list entirely.
> > ---
> >  mm/swapfile.c | 21 +++++++++++++++------
> >  1 file changed, 15 insertions(+), 6 deletions(-)
> >
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index d59fa82208620a..76cae521135cee 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
> >
> >  /*
> >   * Prefer a new cluster over a nonfull one if the device needs discard, to
> > - * spread out the writes, or if it is not synchronous, to keep the slots
> > - * of a swapout batch contiguous so that its writes can be merged.
> > + * spread out the writes, or if swapout writes directly to an asynchronous
> > + * backing device, to keep the slots of a swapout batch contiguous so that its
> > + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
> > + * rather than submitting contiguous device writes, so reuse nonfull clusters
> > + * first to avoid fragmenting swap tables and zswap XArray nodes across the
> > + * entire swapfile.
> >   */
> >  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> >  {
> > -       return (si->flags & SWP_PAGE_DISCARD) ||
> > -              !(si->flags & SWP_SYNCHRONOUS_IO);
> > +       if (si->flags & SWP_PAGE_DISCARD)
> > +               return true;
> > +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> > +               return false;
> > +       return true;
> >  }
> >
> >  /* Try use a new cluster for current CPU and allocate from it. */
> > @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >         struct swap_cluster_info *ci;
> >         unsigned int order = likely(folio) ? folio_order(folio) : 0;
> >         unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
> > +       bool prefer_free;
> >
> >         /*
> >          * Swapfile is not block device so unable
> > @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >         }
> >
> >  new_cluster:
> > -       if (swap_prefer_free_cluster(si)) {
> > +       prefer_free = swap_prefer_free_cluster(si);
> > +       if (prefer_free) {
> >                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
> >                 if (found)
> >                         goto done;
> > @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
> >                         goto done;
> >         }
> >
> > -       if (!swap_prefer_free_cluster(si)) {
> > +       if (!prefer_free) {
> >                 found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
> >                 if (found)
> >                         goto done;
> > --
> > 2.53.1-Meta
> >
> >
> 
>   For the record, Nhat suggested the same thing on my patch [1], and I
>   measured it at the time but never posted the results. That's why my
>   patch kept free-first for zswap: when the shrinker is enabled, most
>   stored pages end up on the device anyway, written to the slots
>   allocated at swapout, and nonfull-first regresses the workload under
>   iocost.
> 
>   The test runs mysql/sysbench in a 256M memcg, with zswap and its
>   shrinker enabled (it wrote back ~90% of the stored pages) and iocost
>   on an NVMe swap partition. Nonfull-first relative to free-first, 5
>   runs each:
> 
>     throughput                              -3%
>     p95 latency                             +10%
>     iocost wait                             +9%
>     device write requests per transaction   +8%
>     device read requests per transaction    +13%
>     pages per write request                 -8%
>     pages per read request                  -12%


Thanks for the numbers. Your cgroup has writeback enabled and the pool
isn't full, what the current version does is fill nonfull clusters
first even though the shrinker writes most of those pages back.

I could reproduce it in a VM, with a DB-like stand-in for sysbench in a
256M memcg, the shrinker writing back ~90% of stored pages, and iocost
on an emulated NVMe. How much it costs depends on how full swap is. At
25% used, nonfull-first needed 1% more write requests and lost about 1%
of throughput. Once swap was more than half full, so that every swapin
frees its slot, it needed 14% more write requests and 6% more read
requests, and lost 6% of throughput (1-4% with iocost off, depending on
how busy the device was). The memcg size didn't make it smaller: 1G to
4G memcgs at the same overcommit gave the same results as 256M. How
full was swap in your runs?

I plan to keep free-first while the shrinker is enabled for the next
revision. In the same VM it is indistinguishable from free-first.
With the shrinker off and nothing written back, it still keeps the
populated clusters at the minimum (254 vs 2445 with free-first), at no cost.

> 
>   [1] https://lore.kernel.org/linux-mm/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
> 
>   Thanks,
> 
>   Alex
> 
