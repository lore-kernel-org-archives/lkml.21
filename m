Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186017;
	b=kW9+JGgfZcJInx2bt4YJCUCCRbRreyprnRhpjOl5u4xdnlhbG86tdaoHGNeGn7Uq1EyP
	 7m0BdqjvcSfL5nx1fw5KhGRhyHlBhw9Ut23/5U6Epq93yeI6EDrzj1A93cRNpe9ANVrXJ
	 K6d9Sngi0P4bPPM3cXSIS/SR/M8rJHxQ7l1VY2JnFk22ZNUA2UgoBFSwrjdRAN9v/t6TS
	 zOPX6VdF5uKB0gnPB0FXeIoeMtF/xj8r1AU/w/bXP1xS40kMRQYNCwGkn73rojPFCu44n
	 08rhH1hMhjjZD38DYGEqf/qa79IRYr6V6l/2jCDuzh1Jki9yHllnHVFWAZJbrXWrWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186017;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YKPAe4F/n4a5XVBXJpQ91zErj++i5FG8vWZcsA9Pq5Y=;
	b=2LZf3q/zaY9aLQyJqMjE41TL2oqKGndJhxFouvqw90U0VcQvMoOSbdzV1L9b7YpTlt4p
	 Qxbc6wN8TwVKR5feusu68F420lLkgS4qeQCMGSRmkozlIMV7r46cqDtXNoI9qrSOeJnRk
	 hE8BglSV3UdG3GN6uxwzu2Gn1Famrd/ePzxIjYOSPxwXudnZAjIhXRyYteftU9TLdWpcw
	 zMTcw+5H+ypjWeaXM4V7WD84PQBINk1xLP1nQjwiMizFSO5QX1NyBB3pfatf1XT3nqRWj
	 BJeSU3DcmujNpWUfw9rE5ahOGxD7HCAvQUCB/nIMYc/dZXwyEyMO/msWkk2Lhu6eb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvVor3AU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63419606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvVor3AU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C8B1F008A0
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186017;
	bh=YKPAe4F/n4a5XVBXJpQ91zErj++i5FG8vWZcsA9Pq5Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PvVor3AURsNOW7AMtOYBBwOyuFYADPWDj1bw2v/j1CNz2pAt9gbyBqWhaosrrhhbg
	 GAbrvejRfvZG1RO4S8wsqIg+KNK/qZdXFnOUYcEASllz8HIjD43hrXqKpteoXO5duZ
	 OB1y+GDpSTFBKUqS2ibf490NmhxdU3XNVw1y9JsN6M/RhHjfw3pjfzf0rb0t/yVD6q
	 eG6xss0V67WCUyUYGUih6usgtEeeEewcnY8/6VOmt/VWRfjDV57c/AvAnKJWet1b5g
	 1YFuUqXyU4ZD1r72ZIX6+skrJQnjouE053WIHZIjrKuMAzEKiM/znhg9bFVUff5m6T
	 ZckJMnHoc44SA==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so2213950466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:33:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9TQY7DDSsvvU+1F/v02ROsnKrse0mjqHx7PgGcNNwqMHBi0Xba2UBWGNVvpjuTMYMZ2hTlX9Sjv0raGk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xfQkajb77eODF7LaBD3c9KkJsN+o23YF1MUUcZ2ZURpDZQBNo
	j5dNgyqUsq8hcYzs7S/yfRDHedXbLsWHa5UUwXxpec3rhnR6p6/OLS2L3mYmFwKEjcZ1LIKk5VD
	EsIm3jWJv5F9cd5PSG47JqcSpw7oYmfs=
X-Received: by 2002:a17:907:9408:b0:c49:8f1e:af0a with SMTP id
 a640c23a62f3a-c513a52bef3mr3244240766b.7.1796186015979; Tue, 01 Dec 2026
 20:33:35 -0800 (PST)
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
In-Reply-To: <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 20:33:24 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzn58Zb_JdSynvvFdK9K5Al88WLETYH2vsjSXj8k1CKM3xxnpltGM6tkA
Message-ID: <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
wrote:
> > >
> > > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > > "shadow" (the eviction cookie) in the swap slot so that a later swap-=
in
> > > can be recognised as a refault and, if the refault distance is short
> > > enough, the page can be re-activated. This is how anon workingset/ref=
ault
> > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > workingset detection for anonymous LRU").
> > >
> > > zswap writeback breaks this in two independent ways:
> > >
> > >   - Over-count at writeback: the shrinker allocates a buffer folio in=
 the
> > >     swap cache, and the allocation path counts that folio as a refaul=
t.
> > >
> > >   - Lost eviction cookie at reclaim: adding the buffer to the swap ca=
che
> > >     overwrites the slot's shadow, so the original cookie is lost; whe=
n the
> > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is m=
inted
> > >     in its place.
> > >
> > > This series preserves the shadow within zswap itself, without any new
> > > swap-table or swap-slot state. At writeback, instead of erasing the f=
reed
> > > zswap entry, the captured shadow is parked in the zswap tree in its p=
lace,
> > > so it outlives the writeback buffer folio.
> > >
> > > Finally, the refault evaluation is moved out of the swap-cache alloca=
tor
> > > into the swap-in callers, so allocating the writeback buffer is no lo=
nger
> > > miscounted as a refault.
> >
> > I admittedly did not look at the individual patches yet, but this
> > seems to be too invasive. I also wonder how this would interact with
> > incoming vswap and swap tiering work. Seems like it would become a
> > generic problem whenever we need to move a page between swap tiers, we
> > have to allocate a folio in the swap cache, but we want to keep the
> > shadow intact and avoid reactivation.
>
> Yep. We rely on swap cache as the synchronization point, so
> unfortunately it will be a problem for all form of backend transfer
> down the line.
>
> >
> > Seems like both problems can be fixed if we can teach the swap cache
> > about a folio being added for paths other than swapin? Patch 1 reads
> > like it does this, but seems like we still need patch 3 to keep the
> > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > refault out of the swap cache but kept allocating a new shadow?
> >
> > I wonder if both problems can be tackled at once if we handle this
> > within the swap cache, and if the implementation would be simpler.
>
> Porting this solution to vswap kind of gives you the generic solution
> that you're interested in.
>
> In vswap world, we add a per-swap-cluster array for the backend. So
> instead of moving the shadow to the zswap tree during writeback, we
> will move the shadow to that array instead (and everything else in
> this patch series stay the same). That is plenty generic - it will
> work for all form of backend transfer mechanisms that rely on swap
> cache as the synchronization point.
>
> (I'm not sure if we'll have enough tags in 32 bit systems though -
> might have to add a type field for that setup).
>
> So basically, this is another reason that you kind of need vswap for
> efficient and sound backend transfer :)

I agree that vswap provides a better place for this, but I honestly
don't like shoving the shadow into the zswap entry in the meantime.
Would this be cleaner / more generic if it's done within the
swapcache? We can always move it to vswap later as needed.
