Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187558;
	b=Ia8XUHUBbA4458EF51CdDRVHv59xhpf49xS4xB7P/EYL749aMjkr8guON2rJm9Yuv2Gh
	 TyCf2lo55eKf756nE0eQLB42tInaPFspC6jh3lDM/en2gyh4TAQSyGJhI8kJVyoFPiMKK
	 Qv0YPO6X/54MB0B7cJJMjEDQq8fmU1vl0kud737GJA7GCTUu6v++YMELTIbHr7nrNM9Gn
	 0263gY8C+EoNavSqxHbdoTHPXkU3MBrriT9ayUOJGUfM8Na6zy+4tg2kNH/AKpnSGPGim
	 Esj0qBNCc1WNw4ZUB4oxdCuiQcbVAZUCuzhirvW4s/Gbtvo9+OYxoRle8pnwsGJgLmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187558;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=psu4jehkK8GcplfUd8PTIFzS11noXmWXL0WbgB0+uQs=;
	b=iflF3RJmKpdaJeLM7wgKZUXuge7kaNfvpu7Co2AY96ZlFJVptTUHSXl06Cr9NC2Wqmgo
	 YfgS3Wh7/kffMVAjWs99ay1yZMUHKzJMGRKs3qXJABPZGOn0I7wi+T2pWQDH0mHp5fDcr
	 0G/pmj47kHXztdFY3eBqeC/eEvfWEXZcNuFI3HAOCGl10jaNgxATBmn6rdbnYQlwKy2Ju
	 L6wXylpPyqehL2BDfczjbjqkqU72Jdt88GVgeEEpHnGhr8aCYTlfmihSLWjyXc39UuupL
	 hyHjJfVuFuczioSqHDVrlml1ipdC36pdHtjx8wJTil9gDYLhB7Zw+67gnuKLQa3I3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1AVEb74;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC1606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1AVEb74
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674E31F00A25
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187558;
	bh=psu4jehkK8GcplfUd8PTIFzS11noXmWXL0WbgB0+uQs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W1AVEb74fAqTzU9+VE4nC8U7wXk0U3bex9KU6bU1opF8quNA3XBfo282ePUIRdbBE
	 BAySvtFTyoEVPQidPN3s8Ajny19RD5DtIJAiVdabmvAhAoMZhFRL03HGYDtN31r5xP
	 /gFtVCeN5MIdI1TX0WZ+cpsJn/6PtxJGwzOIPvoygKgqQg4d7fmhgJI8374cykigZi
	 aZFajuXh0dX9S0jOHOpnb2G5KlWy+gwow/v6s2ovNqmLyf9rC/yqLa+wFMzVm71SXx
	 9/kwieyUxpzJDVxjq7xyTQGqAujdc7ytPwwkv8Fxkm+V9XDkS+P2I8nZ3c8oB/C+mf
	 Q7RcHmVQKq3JQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5188e17487so1059975166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:59:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGIFQJYqH08dlfMo3jlgStU121WLSxGIBVFULa6k84dlUrgg469DNbJhVW+B4V/jKYYIyEzBvyhCYkSXO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rghsYmCdQgb8uLxkDrUx4JBRe4rka4xaI+8MJ8eIdLzyJaiQO
	XBB2nMKUTZpRK4Yraw9m+tNtL/tDbx3rGqQ3cn8B3M8jPUsJ+NvOHmOBVy3VCpvlRk/Xikj3McT
	GIa+G/R7Hjjf9QAkBi0fWq13JSAd4xPY=
X-Received: by 2002:a17:906:994f:b0:c4c:eb16:b567 with SMTP id
 a640c23a62f3a-c513aac2425mr2300856066b.19.1796187557233; Tue, 01 Dec 2026
 20:59:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com> <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
In-Reply-To: <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:59:05 -0800
X-Gmail-Original-Message-ID: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
X-Gm-Features: Aa3M54rUap2NYe4sqSNXVg39OgkAOfAP-CCs7-Mq_skikFn67rWdhSjHY_QfI5s
Message-ID: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Nhat Pham <nphamcs@gmail.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:40=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> > >
> > > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org=
> wrote:
> > > >
> > > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.=
fr> wrote:
> > > > >
> > > > > When an anonymous folio is reclaimed, workingset_eviction() store=
s a
> > > > > "shadow" (the eviction cookie) in the swap slot so that a later s=
wap-in
> > > > > can be recognised as a refault and, if the refault distance is sh=
ort
> > > > > enough, the page can be re-activated. This is how anon workingset=
/refault
> > > > > detection has worked since commit aae466b0052e ("mm/swap: impleme=
nt
> > > > > workingset detection for anonymous LRU").
> > > > >
> > > > > zswap writeback breaks this in two independent ways:
> > > > >
> > > > >   - Over-count at writeback: the shrinker allocates a buffer foli=
o in the
> > > > >     swap cache, and the allocation path counts that folio as a re=
fault.
> > > > >
> > > > >   - Lost eviction cookie at reclaim: adding the buffer to the swa=
p cache
> > > > >     overwrites the slot's shadow, so the original cookie is lost;=
 when the
> > > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie =
is minted
> > > > >     in its place.
> > > > >
> > > > > This series preserves the shadow within zswap itself, without any=
 new
> > > > > swap-table or swap-slot state. At writeback, instead of erasing t=
he freed
> > > > > zswap entry, the captured shadow is parked in the zswap tree in i=
ts place,
> > > > > so it outlives the writeback buffer folio.
> > > > >
> > > > > Finally, the refault evaluation is moved out of the swap-cache al=
locator
> > > > > into the swap-in callers, so allocating the writeback buffer is n=
o longer
> > > > > miscounted as a refault.
> > > >
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact wit=
h
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > Yep. We rely on swap cache as the synchronization point, so
> > > unfortunately it will be a problem for all form of backend transfer
> > > down the line.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cach=
e
> > > > about a folio being added for paths other than swapin? Patch 1 read=
s
> > > > like it does this, but seems like we still need patch 3 to keep the
> > > > shadow alive inside zswap on writeback. I think patch 1 only moved =
the
> > > > refault out of the swap cache but kept allocating a new shadow?
> > > >
> > > > I wonder if both problems can be tackled at once if we handle this
> > > > within the swap cache, and if the implementation would be simpler.
> > >
> > > Porting this solution to vswap kind of gives you the generic solution
> > > that you're interested in.
> > >
> > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > instead of moving the shadow to the zswap tree during writeback, we
> > > will move the shadow to that array instead (and everything else in
> > > this patch series stay the same). That is plenty generic - it will
> > > work for all form of backend transfer mechanisms that rely on swap
> > > cache as the synchronization point.
> > >
> > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > might have to add a type field for that setup).
> > >
> > > So basically, this is another reason that you kind of need vswap for
> > > efficient and sound backend transfer :)
> >
> > I agree that vswap provides a better place for this, but I honestly
> > don't like shoving the shadow into the zswap entry in the meantime.
> > Would this be cleaner / more generic if it's done within the
> > swapcache? We can always move it to vswap later as needed.
>
> What do you mean by "within the swap cache"? The swap table slot that
> used to hold the shadow now carries the swap cache folio, so we can't
> really store it there. I guess we can tinker with the folio's fields?
> Not sure if that's cleaner though...

Hmm yeah.. I honestly wonder if we should table this (patch 3
specifically) until vswap lands. More motivation for landing vswap :P
