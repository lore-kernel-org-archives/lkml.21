Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862273;
	b=3SqeEa+HXYKG+LBAIAGP0ZvXrVdCKBVyHuRisWuDbYGB0qn6yXq+0kXZxYuliUxWFSOv
	 4TnixMqGLkp8L2cIytHk8eva5Oq+IBnZCIpBzR3LclbcMvmeCr0CY/k5cG1x2M+dEVdpt
	 kFkPMovOyQJTjUOCKP26Smyt+Lh7fRc7SNBsGk6bkgwFQW8LKLdZJPWDh9zTtf15loJ6F
	 PzZhHMrojTsiQhDQdRcDRFxHncgS/RR4G3qmaJUUc0GLq/9mAC11bmfkxWLnUIZqlSp6n
	 /u3YfAJChmuAUQcgKTwpPChnj1NGU5sFYwCMOg2zsdlJd7hPeFbtchRWsylq/Hj0H2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862273;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=veRHEX2rWGxOG5Gq08h23e1mcydedp/BgEyvq+xPLh4=;
	b=2DvZWjTE5TzpA52zImBoV8AbryygIOu+Tk/1ESQl4fJBOaPsU714ZxTkcS/eaId0eFVB
	 YbRQtLkFYpaZlYIBukFbAAaZD3FUbqt5n6Q3VVQjOXmfdmjk0aUNUX6GL9djl/ZvAu3YE
	 B2H/x8TBT349XfUbsmrUysTEIaZx/pGDPQEy+JoS4ouMhG1FPhJupz9FDWQ3r7qPCJ8LH
	 nxwmgXi3WsY0CvfC/ofWVxELNtuW1rmyfiX7aXFbRUry2dMpFyimjUjiHl+dhw7u/fjCu
	 Fj+oj3AkD8LOvCDH9f6pK4roxp4o1VXsJHGFF8WuM/1xulsf700+lbr/x0M+8TUwxog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2Lit3Nl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DD2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2Lit3Nl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586341F00A04
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862273;
	bh=veRHEX2rWGxOG5Gq08h23e1mcydedp/BgEyvq+xPLh4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=A2Lit3Nl6unDZql50ZZHkBXRRyIzA4dni1GV5Fk+DI7QW0Qsx2pOpH6VX64fNjLgt
	 dtllk6hr+firjxuvXehMcViw5K38TmXPyKynCvM8YbU8QomouFa5w19u2YX9syzdhw
	 4jkEdjuMb4JA6i+xrCZSTV7cVzZskaA5HkpRjwGRYtEIU7/sEB9n+3G5W7GKIBI500
	 Iq5Al77Gp25HdOz1Au/Afqp3a/EZmetVLPKEb8U6u5XRi/pUlbeVqUMoFYIJY617x4
	 RrErJih/sd82ctkemISANsNC/ygVajjMBJkHgW3jUPaYo1fr2HVJ+e4OoadkctkUOe
	 dYx/2x78M2IoQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c553eed3da8so189875866b.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExpg++2od2ea/I+zWEOXGz86vJe5ISiJChUaYrEJVEh+NlfuCalds2SIpXRBNiudMwiqT2XLq4sh7JepY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+TcjG9F1WW2Lgwh5RTWhjqGiw7UKUMpOLrA9/yxaOAyvnQfuD
	t+fkJWh3HWOz3vOfiQCXYDFbSDC0SqJGojyG3zi2L8v5Bo0ygIF3DflkfSllgkZD7Mdj1gVPDPK
	nt55XJknPXYzWCQRmGpYJ65asIFkTzdA=
X-Received: by 2002:a17:907:7b8b:b0:c55:a843:44f0 with SMTP id
 a640c23a62f3a-c55a8435330mr93697966b.25.1796862272332; Wed, 09 Dec 2026
 16:24:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
In-Reply-To: <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 9 Dec 2026 16:24:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
X-Gm-Features: Aa3M54psGxG78zKJW6bqHZS1LfOYh1uDEfuH1lCZASiFgfjqJ1tcE4XqgG9dCuM
Message-ID: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:47=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
>
> (+Alex, who did a lot of solid work on zswap shrinker these days).
>
> >
> > Zswap writeback allocates a folio in the swap cache, decompresses the
> > previously stored page into it, and then writes it out to the backing
> > swap device. The allocated folio is charged to the memory cgroup that
> > the page was originally swapped out from.
> >
> > As the folio allocation uses GFP_KERNEL, the allocation can trigger the
> > OOM killer if reclaim fails. This could lead to an idle cgroup getting
> > an OOM kill somewhat randomly due to a task in a different cgroup
> > invoking zswap writeback. This is possible in the limit-based writeback
> > worker as well as non-reclaim shrinker paths like drop_caches, which
> > unlike normal reclaim do not run with PF_MEMALLOC and therefore do not
> > force the cgroup charge.
> >
> > Use __GFP_NORETRY | __GFP_NOWARN when allocating a folio in the
> > writeback path, similar to readahead_gfp_mask(), to avoid invoking the
> > OOM killer. To avoid the LRU walk hammering on memory cgroups that hit
> > their limits, return LRU_STOP from shrink_memcg_cb() to stop the walk o=
n
> > -ENOMEM.
> >
> > zswap_writeback_entry() currently mistakenly returns -ENOMEM if a zswap
> > entry was already invalidated, which would unnecessarily halt the LRU
> > walk. Return -ENOENT instead.
> >
> > Fixes: 4c6355b25e8b ("mm: memcontrol: charge swapin pages on instantiat=
ion")
> > Cc: stable@vger.kernel.org
> > Reported-by: Chris Mason <mason@kernel.org>
> > Suggested-by: Nhat Pham <nphamcs@gmail.com>
> > Signed-off-by: Yosry Ahmed <yosry@kernel.org>
>
> Mostly LGTM. I wonder though, if we should only change this kernel
> flag for the background shrinker. The other zswap writeback mechanisms
> already happen in PF_MEMALLOC context and would not get OOMs here?

I don't think it matters much. For memcg charging, PF_MEMALLOC is
checked before __GFP_NORETRY anyway.

In the page allocator, the only difference I can spot is this:

          /* Caller is not willing to reclaim, we can't balance anything */
          if (!can_direct_reclaim) {
                  /*
                   * Reclaim/compaction cannot run, so defrag_mode's strate=
gy
                   * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. All=
ow
                   * fallbacks rather than failing the allocation outright.
                   * Not for __GFP_NORETRY: those have a cheap lower order
                   * fallback, so failing beats fragmenting.
                   */
                  if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
                      !(gfp_mask & __GFP_NORETRY) &&
                      (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
                          alloc_flags &=3D ~ALLOC_NOFRAGMENT;
                          goto retry;
                  }
                  goto nopage;
          }

Here, the difference would be that writeback allocations will no
longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
So if the memory is fragmented we'll prefer failing the zswap shrinker
than fragmenting memory further (e.g. by falling back to a movable
block). Practically, since the allocation has access to reserves, I
don't think a fallback would actually be needed.

>
> (Might actually ended up being positive for performance, who knows -
> just trying to reduce blast radius for safety's sake).
