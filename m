Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221103;
	b=AQTzvhBn70hEg/o6EyIfeCQvjugVab9k2b48PT1y+QRej8lKqurqr/o9RGyENs2bNsMb
	 V3G2pubX5gdeDf2+D68hMaqbrscW1ThGFmAbwrQ6jHD/kGs6KqiUKIBD5k+xYDfLR1G4q
	 95+e4r645qom4QcyTIzg1cQ4c1I5HiezzlEIT8/36d1w8D1iKoaA1RZAjhl2BlRiaAxTG
	 vgexLMM3gYBOWGihxryI2G4lRdTFCU8g4NPtIKAU3Oo1RMk/O7yz+SavHqNSi84fZfYqA
	 RYOfQr835CkQapWrV1YB7kB2R5wAkl9bagusEigTkpeLt59LXDVlwtXQswSPcihQ8SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221103;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h8WMS1Rfgk/R2VCynUxuf2xIbBtQSVQiujhbd+VrOv0=;
	b=1trGlX7ULQ41b99QdR2moukBxzQMPQY6zu3A7KMgcGy0/MMitNpHya28XMc98e+3lwXU
	 fV1VGmac/mqY2HuquXPvqBZ9saDhRI831eQ9pnYg620taebAbCgeyDgJirPtWtelbtwJp
	 +oyLUcg2nQc2FmibZMLJZePCKpOyDM3V54/aPYD7fpjxw278MboRKOCdj7n76mJe4sVGr
	 hoEUdaQTXdgV6yYpuKoSxPje2tZ3E6PnMskbxFhdj+RRy3eZpbkbyerUFiDcYxh8l430X
	 GBE57ZnTt1RzmLWy5ZBMU/HynWNKyUOJDGjx8pyyEMYKcV4JDion1RFxpPb3uLXnp0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gA9xdAXD;
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56453606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56453606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gA9xdAXD
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XGg0AzsQgTt1hTLxyK7gyjBZvU65aHhNrny4mYWlI+Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797221100; v=1; x=1797825900;
 b=gA9xdAXDIUggPHYdc8mb/EVnVJxG7THHn0jXWc5sC7PX6JbRRwWfoSMA0UTYbUWm2XpC5m5G
 ij74dCXqbNxWGpqi0arclLS9xGFXBYPwlX5/GkX6RU1zckNP8/xh+DvW+kgJMKC849fO8oFx8Py
 f3Z3RRNqeqilCCcztF6u+MAI=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id c8da34a0700a056d;
	Mon, 14 Dec 2026 04:05:00 +0000
X-Mizu-Trace-ID: c8da34a0700a056d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 12:04:52 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Hao Ge <hao.ge@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	LKML <linux-kernel@vger.kernel.org>,
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>
Subject: Re: [PATCH] mm/vmalloc: Fix __GFP_NOFAIL retry after mapping failure
Message-ID: <ax9q5EhIm12jEM0_@fedora>
References: <20261213181635.2596444-1-urezki@gmail.com>
 <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>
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
In-Reply-To: <f088e7f3-4a8a-48c3-9d8b-bc49a9fdcd96@linux.dev>

Hi Hao,

On 12/14/26 at 10:09am, Hao Ge wrote:
> Hi Ulad
> 
> On 2026/12/14 02:16, Uladzislau Rezki (Sony) wrote:
> > __vmap_pages_range() may fail during installing PTEs. When
> > __GFP_NOFAIL is specified, the attempt is retried without
> > clearing the PTEs left in the previous attempt.
> > 
> > The problem is that, next attempt will trigger a kernel splat
> > if PTEs have been partially installed within the mapping range,
> > the __vmap_pages_range() fails and the retry loop never makes
> > progress.
> > 
> > This can be reproduced with a map fault injection:
> > 
> > <snip>
> > ...
> > WARNING: mm/vmalloc.c:586 at vmap_pages_range_noflush_walk
> > CPU: 33 PID: 2091 Comm: vmalloc_test/36
> > ...
> > <snip>
> > 
> > Fix this by calling vunmap_range() to clear the mapping, flush
> > the caches and TLB before retrying.
> > 
> > Cc: David Hildenbrand <david@kernel.org>
> > Fixes: 9376130c390a ("mm/vmalloc: add support for __GFP_NOFAIL")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> 
> We are still discussing whether __vmap_pages_range should perform
> its own cleanup on failure, right?

Yes, Uladzislau mentioned your patchset. I would keep the cleanup at
the caller side for this fix.

__vmap_pages_range() has two direct callers: __vmalloc_area_node() and
vmap_pages_range(). The latter is used by vmap(), vm_map_ram(),
vm_area_map_pages(), etc. Moving the cleanup inside __vmap_pages_range()
would change the shared error semantics for all of those, not just the
nofail retry, so it needs a separate audit.

If you want to move the cleanup into __vmap_pages_range(), that's a separate
refactor and should not block this one.

And besides this is a real issue, even though rarely happen. It's
reported by AI, David collected them and distrubuted to maintainers for
urgent handling. You can continue the rest of your patchset.

Thanks
Baoquan
> 
> 
> > ---
> >  mm/vmalloc.c | 5 ++++-
> >  1 file changed, 4 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > index aeb1cd4a5385..ff04b4581dc4 100644
> > --- a/mm/vmalloc.c
> > +++ b/mm/vmalloc.c
> > @@ -4153,8 +4153,11 @@ static void *__vmalloc_area_node(struct vm_struct *area, gfp_t gfp_mask,
> >  	do {
> >  		ret = __vmap_pages_range(addr, addr + size, prot, area->pages,
> >  				page_shift, nested_gfp);
> > -		if (nofail && (ret < 0))
> > +		if (nofail && (ret < 0)) {
> > +			/* Remove PTEs before next repeat. */
> > +			vunmap_range(addr, addr + size);
> >  			schedule_timeout_uninterruptible(1);
> > +		}
> >  	} while (nofail && (ret < 0));
> >  	memalloc_restore_scope(flags);
> >  
