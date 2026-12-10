Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921565;
	b=aseO+5cLXZieCWWJ1Rd+A6irjmpcUUVSmkv95/+TY/79zwadBWAXHVv5wKitluu/5Nk1
	 0KZ3Y/SuYAY/c/IdKoz6K/kJj/MDJwgRAhzT5exTV53ngrrZlDsePPAbGwp1WybIVLg8D
	 2COaz9fW4Is23aP4IEZ6k5+KkxKcRIb+KeY60oe8zCGqoEkRu3dX+XOPjgCh+UDgx5+Uh
	 LxckFk4FWhdABzdBuMWImBwjPuYUJz1wt6avwWlIUCLb4Yo3OWju5dKE8K+6/xcht3HSQ
	 B0MhjbyMRMTtmNGYPSAStOixPxVRf/vHS1N3o+t8KqOpOAeSGIi5+1ACKvR76ph828w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921565;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ej5yoTko6lTxrfL83rX/iOV5fMPb0hR4VbwAtgBvlek=;
	b=3arN2YGAyPdX2NDYJS4a9rUGzv7JYBWQPmWRFyiH5JX9CsOHyQzEYuxDBdL9gx9fmqqE
	 SMSCT/BNy5fG7DrbioPgQhtOeLpmLkLB2jJtqabbyVBpu5J5aEFWDs2oRJmB+kUONBblN
	 SZa+5cJBohoaGyfbwbP0wZUVVCntuwaZ5Hnm8Dk9kfB+YoIpdKoBr1LsP9MeJXuBsM0Hr
	 iBEwqkttV5pY2wiDClt6ahErJGO1tT7rjcWQW0W1WR3JCa0KOan5iU/QngYn2SeHnQw7P
	 pxile4FMdIACqDyDVk3/LUsIJECgy/ZErB6VnxQ1UREtgwfxytYZLppg0rgabU01wGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5AfCQk6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2060E606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5AfCQk6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877A01F00A04;
	Thu, 10 Dec 2026 16:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921565;
	bh=Ej5yoTko6lTxrfL83rX/iOV5fMPb0hR4VbwAtgBvlek=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E5AfCQk6LZB0F1+pZkDcjGp+TSk9R7XspdbesUMFDwjNkYnopTCetsgy+VzZgLvRD
	 eveFdHUp9S/zkryYXG6UEL9ybidxZShN1UmPO05fNmPlw6oN9z4ctCs9VWuHpFXovV
	 Z1SYAZp83I6xNZnm1/hbKrJCAK1G86Gd1t7eWfwthUPlp3pD8reWqWE76LfQGtcy4q
	 5ZI4o8wptoNj7jpkVM4ox2/wwt//nHLU/V8v+km7i4w6vYOmCakCHQId1wGY1C73cb
	 AV/nJeRDMNUVi7Y4lsPENdaJG4X4qeMV7CXZAOaI/ZslgN7urXG3dUOTv82vGTH/ih
	 pw/sngSeqcP2w==
Date: Thu, 10 Dec 2026 16:52:42 +0000
From: Harry Yoo <harry@kernel.org>
To: Chris Mason <mason@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, hao.li@linux.dev, cl@gentwo.org, 
	rientjes@google.com, roman.gushchin@linux.dev, david@kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next] mm/slab: fix a hang in sheaf refills for
 __GFP_NOFAIL
Message-ID: <axrYqZkF05HrOKM0@minisforum>
References: <20261209050705.18210-1-mason@kernel.org>
 <axrS0AMVFvnqse3B@minisforum>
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
In-Reply-To: <axrS0AMVFvnqse3B@minisforum>

On Thu, Dec 10, 2026 at 04:49:10PM +0000, Harry Yoo wrote:
> On Wed, Dec 09, 2026 at 02:44:52PM -0500, Chris Mason wrote:
> > If memory runs out, a slab allocation with __GFP_NOFAIL hangs until
> > another task frees memory, instead of using the reserves.
> > 
> > A sheaf refill drops __GFP_NOFAIL, so that it can fail if memory is
> > short. Then the fallback can use the reserves. But the page allocator
> > keeps retrying small allocations even without __GFP_NOFAIL. So the
> > refill doesn't fail, and the fallback isn't reached.
> > 
> > alloc_empty_sheaf() also drops __GFP_NOFAIL, so it can hang as well.
> > For an OOM victim, it can even fail, because the page allocator stops
> > retrying. But kmem_cache_prefill_sheaf() has no fallback, and returns
> > NULL despite __GFP_NOFAIL. The error path of mmap() doesn't expect
> > that, and frees VMAs that are still in the maple tree.
> > 
> > The fix used here is to let the refill fail early with __GFP_NORETRY,
> > and to keep __GFP_NOFAIL where there is no fallback.
> > 
> > Fixes: 7226265425e7 ("mm/slab: drop __GFP_NOFAIL when refilling sheaves")
> > Fixes: 73eccf8075ca ("mm/slab: handle __GFP_NOFAIL better with prefilled sheaves")
> > Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > ---
> > This is an AI generated fix, on top of slab/for-next.
> > 
> >  mm/slub.c | 10 ++++++++--
> >  1 file changed, 8 insertions(+), 2 deletions(-)
> > 
> > diff --git a/mm/slub.c b/mm/slub.c
> > index c0068a7e47398..e68057b6a9d8a 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -2911,7 +2911,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
> >  	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
> >  		return NULL;
> >  
> > -	gfp &= ~OBJCGS_CLEAR_MASK;
> > +	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
> > +	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
> >  
> >  	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
> >  }
> 
> I split this part into a standalone patch as it fixes a bug in 6.19.
> I'll queue it to slab/for-7.5/misc and include it in the pull request
> for the next merge window.

Ouch I pasted the old revision (not that diffrent though)

From 4eee01b1742414277e0b4ff1049f2402bdddfd54 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 14:44:52 -0500
Subject: [PATCH] mm/slab: keep __GFP_NOFAIL in alloc_empty_sheaf()

Since commit 4c0a17e28340 ("slab: prevent recursive kmalloc() in
alloc_empty_sheaf()"), alloc_empty_sheaf() drops __GFP_NOFAIL along with
the other OBJCGS_CLEAR_MASK flags.

For an OOM victim, the page allocator stops retrying, so the sheaf
allocation can fail. But kmem_cache_prefill_sheaf() has no fallback, and
returns NULL despite __GFP_NOFAIL. The error path of mmap() doesn't
expect that, and frees VMAs that are still in the maple tree.

Keep __GFP_NOFAIL in alloc_empty_sheaf().

Fixes: 4c0a17e28340 ("slab: prevent recursive kmalloc() in alloc_empty_sheaf()")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261209050705.18210-1-mason@kernel.org
[ harry: split out of the original patch and adjust changelog ]
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 52b24a15f051..d4a5985e8356 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -2883,7 +2883,8 @@ static inline struct slab_sheaf *alloc_empty_sheaf(struct kmem_cache *s,
 	if (alloc_flags & SLAB_ALLOC_NO_RECURSE)
 		return NULL;
 
-	gfp &= ~OBJCGS_CLEAR_MASK;
+	/* Keep __GFP_NOFAIL: kmem_cache_prefill_sheaf() has no fallback */
+	gfp &= ~OBJCGS_CLEAR_MASK | __GFP_NOFAIL;
 
 	return __alloc_empty_sheaf(s, gfp, alloc_flags, s->sheaf_capacity);
 }
-- 
2.54.0

-- 
Cheers,
Harry / Hyeonggon
