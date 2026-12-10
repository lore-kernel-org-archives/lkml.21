Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925131;
	b=oLz63kN/aM5357RFiQ8e3Qnvr7Z/2zjG/1WPQj4rgenNLx8bmntfeX5v4yB15XQQrXNn
	 oD2gdnbMSwqVVVXRgBViUYy4S+nWPfxBzzR48yqcDjzwdlUoBoVxooN444IE+p0JuuczZ
	 eDB4fIb3QknG4024nJh4G1j6mR1H4L/O8zff0/otAcB3H7qOonF+ndWkzWI4hZVn69r6R
	 aYV8jGQheIBh/DyGNtW3Pclj52DhyTsop4g50PJZSUMpivCxOddAt6eldac79JkGYEYe6
	 yS6lQVw6j4Rxa+46+NXz3ysSEUWTSU1FH1ldgdEMzAmGCEN2vSZtXsMxv3Ft+vlWwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925131;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2CpmESDt/PMghQJSoYQot9fa7pzMiUZZ6LaMh/BySxw=;
	b=12KpFaXuBA96RlcTn2t9hYdyOMlbYvWfBULdDaJpcDP8xD2GhY6bfXQU1XY8KJJxpJdi
	 MGYIVWJE0nZYtOriPHQ9gSWzFR0sahytTGbXKT9XWCZ/O2NkT3auJZT7j7LY6L3Z064MW
	 9WCQdyRHXLjPFBDl4Pg4nUXmnkisz/eb4CSsIf/gslVwdSZN5Xhz1yHGe1NDQpJRMEdGm
	 Ik9G06d0iCoIhNVDDN+LsR2M/8IEQhXJ/jL2CxX+tEK0BE3mKdW66RQ1GbDAL2ZCRr59A
	 lSVwueH3Il14tSD35jH1PR+jeN1n+h8bae+VetNm87MkB/EZ3pLRQGSafmXPrYbK2yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyJR7iSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3038D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyJR7iSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA381F00A04;
	Thu, 10 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925130;
	bh=2CpmESDt/PMghQJSoYQot9fa7pzMiUZZ6LaMh/BySxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gyJR7iSDXIP0PqHfx4CD+aJg1qahtf+CwZasU9lt1Oi+1Zc69PO43ycZaoDtkW2b2
	 hZE3DEVIRp0ZRdZkXE/z+Up6QZHegSJbAU00SamTy+vLxsZ/I1mDyHX43LdCu84hai
	 BWj0TNTAxktEkZAIrEEjEZGrFJNhoAmkysMXrC+sRZ3l02NYctwxdQeD/AGwawU3XE
	 tCGtyKIqI4uKE8lqSOsBx6CQ3fM0Szk6FLg+RGYSTx1upVMjkRUGyxOxgiYIlMAh66
	 G0T4DV/dzFf3erH5qc9wmPOW60i9EcE44M3qOWytBB63OOmG1QOXRJtcVIP5g4HaPr
	 ygM1jrqQtUZgQ==
Date: Thu, 10 Dec 2026 17:52:08 +0000
From: Harry Yoo <harry@kernel.org>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
	cl@gentwo.org, rientjes@google.com, roman.gushchin@linux.dev, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH slab/for-next 1/2] mm/slab: don't set SLAB_MAY_ACCOUNT
 for kmalloc cache copies
Message-ID: <axrmaVXka3x2zKDO@minisforum>
References: <20261210124722.154275-1-hao.li@linux.dev>
 <20261210124722.154275-2-hao.li@linux.dev>
 <axrfGQTyFVpxAcvB@minisforum>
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
In-Reply-To: <axrfGQTyFVpxAcvB@minisforum>

On Thu, Dec 10, 2026 at 05:23:10PM +0000, Harry Yoo wrote:
> On Thu, Dec 10, 2026 at 12:47:05PM +0000, Hao Li wrote:
> > When slab_tiny is enabled, KMALLOC_RECLAIM is an alias of
> > KMALLOC_NORMAL, so SLAB_MAY_ACCOUNT needs to be set.
> > 
> > However, the current code also sets SLAB_MAY_ACCOUNT for
> > KMALLOC_PARTITION_START+1..15. This is unnecessary because no
> > __GFP_ACCOUNT allocations can reach them, so we should exclude this
> > case.
> > 
> > Signed-off-by: Hao Li <hao.li@linux.dev>
> > ---
> > The Fixes: tag is omitted because, although the initial logic came
> > from commit 7def2e8549e5, the recent commits ec81fa8f7dbc and
> > 08c78a6d33af have changed the code structure, and these two commits
> > are not in mainline yet. Mainline is not affected either, since
> > slab_tiny can't be enabled together with partition caches there.
> > Therefore, a Fixes: tag does not seem necessary here.
> > ---
> >  mm/slab_common.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> > 
> > diff --git a/mm/slab_common.c b/mm/slab_common.c
> > index 464695504248..2c36aa74787f 100644
> > --- a/mm/slab_common.c
> > +++ b/mm/slab_common.c
> > @@ -1017,7 +1017,7 @@ new_kmalloc_cache(int idx, enum kmalloc_cache_type type)
> >  	if (!mem_cgroup_kmem_disabled()) {
> >  		if (type >= KMALLOC_PARTITION_START &&
> >  		    type <= KMALLOC_PARTITION_END &&
> > -		    !slab_tiny_enabled)
> > +		    (!slab_tiny_enabled || type != KMALLOC_NORMAL))
> 
> my brain paused for a while reading it :)
> I'll change it to !(slab_tiny_enabled && type == KMALLOC_NORMAL)
> 
> and squash it into
> "mm, slab: rework KMALLOC_RECLAIM handling of SLUB_TINY".

Oh wait, no.

This should be fixed in the merge commit as slab/for-7.5/slab_tiny
doesn't have the type >= KMALLOC_PARTITION_START && type <=
KMALLOC_PARTITION_END part.

-- 
Cheers,
Harry / Hyeonggon
