Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314712;
	b=C8Yn8VRaUiWfX2TzS/zJz0cOKS06b49XgP3JnS20e7BlGzUctYuFj9gz6QbDMhgB6FUt
	 L8JeQ4Aq6Mqwz8KDTp74D4MMG18jft1AvTd/b6CqO8W0HRWnSZ97dcX/Nn24Y4imJEIjJ
	 8zAkd4evDfFUjOol+pMMth+64aMup8ZouDHXZ/39kAIfqkJL/hY/2Bu0ke+ZHZo/CXNk8
	 tqcYHWuVckYAyUd4E5z4Ynxd/vnesfUBhhmp3wS7eAk7jWNQkBo+yan95yQYON7vJ4R6s
	 7Q/Jf5nwg5vBMG9ki9s/lvUpP9aP2tOuzNBHenGT+WH5y8ttcFv00CRaaIovmhjVsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314712;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Y5cD5c49JXNOdmQrZWL83i/yofHGunHHqZ8uR0jd4mw=;
	b=4cRU0oSdQup6ivNptPr74xZTh8vop3AymBWv09lKOwJRzVoD9Su/1WXRESv3XvI7eQXJ
	 /xtywrfGHF+8/PAOCfnNJHH2/tT1wplusU8E+AXqshj94eBMixsnvvGrPv4gNk5msdzej
	 wZBethiz+17lMxO9RItRsDHSHTacEg9IoASiMGOVrrpab1RlrCBWmceSqFN1UF/UfOHFx
	 nytrepVPU4MI/9GtoefWa6/rvnSKkdZs3GdA6sSH0GvXhD7oVd/riY8OuD5QZ5I2IUty8
	 xfYgdXsQD8LE9Vhhr3S/ZC5Bu67/C39X4PGlVSs/g/jU+arFanTV/nbdbpCUydX2nfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faPMnIPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDF9606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faPMnIPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A1B1F00926
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314712;
	bh=Y5cD5c49JXNOdmQrZWL83i/yofHGunHHqZ8uR0jd4mw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=faPMnIPJ8LhQaQeFyJgCwcFq+Z4PyFV3w1r1PNoFK2vEG5xLs5MU6AMDviXtUageA
	 L8Wpi6cQ2A9RHDCj18nUVOcKz3cEfRPZ6WqmIOyDGAbdlySaxztpKrDyM/XodXAjsb
	 L1FVppi79uY8pJkJKSNBsBtkbIsc62hD2zR2Tg5XjB/bKr7yqKzUf83/Q2M8bnKY87
	 gi6dgcxVU5C3bLOytkbwhVlpQO/vF3Ck6lS1JECr3NAp/XL09/eLSwLjFbF9Cn6TW3
	 ZLoXPcaWaqzbvxbJzPoLhnpH/rOsV4H8rbHlfqQryWtbeTqFRyymz1bkUvnpg1zxd0
	 uCYdvvHIfO6EA==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c51a14bd405so3106966b.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:18:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGC7y36cs2bfdyIIuNa3nsE0FqGF3cE11P93a9OqGvAlMnnHA1FSOjWigfeBF7VQFDtaCDhHFHmhXpupQQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Loaa4YPR2RVNP/Unc6IhPGsqwZw/VBypcIiJc1z119m0DA43P
	4cRzzdPUYo5SQQiXNobld/OY5dizV5LOigTYPIfvOkLGyEnbmeN4JtKY1ESKfJYL1gq+FrBBv3e
	w2/WGYYaB/+p+uk6ce5yCVYHXaTgfl6w=
X-Received: by 2002:a17:907:c07:b0:c50:c04d:cbb3 with SMTP id
 a640c23a62f3a-c516adc890cmr3023850466b.0.1796314710933; Thu, 03 Dec 2026
 08:18:30 -0800 (PST)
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
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
 <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com> <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
In-Reply-To: <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:18:19 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
X-Gm-Features: Aa3M54oqML4gjHWL3RY51Kq4cYAZ7GCM3-7aJveiSdd_E4wtOymp4Z3PWNBVW2Q
Message-ID: <CAO9r8zOjJK7+bLOSddtaTLSzd4-SKUrmu4SG-gLuuZFZwcR+9A@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Nhat Pham <nphamcs@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > > > > > > >
> > > > > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > > > > within the swap cache, and if the implementation would be simpler.
> > > > > > >
> > > > > > > Porting this solution to vswap kind of gives you the generic solution
> > > > > > > that you're interested in.
> > > > > > >
> > > > > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > > > > will move the shadow to that array instead (and everything else in
> > > > > > > this patch series stay the same). That is plenty generic - it will
> > > > > > > work for all form of backend transfer mechanisms that rely on swap
> > > > > > > cache as the synchronization point.
> > > > > > >
> > > > > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > > > > might have to add a type field for that setup).
> > > > > > >
> > > > > > > So basically, this is another reason that you kind of need vswap for
> > > > > > > efficient and sound backend transfer :)
> > > > > >
> > > > > > I agree that vswap provides a better place for this, but I honestly
> > > > > > don't like shoving the shadow into the zswap entry in the meantime.
> > > > > > Would this be cleaner / more generic if it's done within the
> > > > > > swapcache? We can always move it to vswap later as needed.
> > > > >
> > > > > What do you mean by "within the swap cache"? The swap table slot that
> > > > > used to hold the shadow now carries the swap cache folio, so we can't
> > > > > really store it there. I guess we can tinker with the folio's fields?
> > > > > Not sure if that's cleaner though...
> > > >
> > > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > > specifically) until vswap lands. More motivation for landing vswap :P
> > > >
> > >
> > > Yes the virtual_table of vswap would be "prettier" (even though my llm
> > > and I did not find an easy way to use it during writeback @Nhat).
> > >
> > > But as Nhat said (and unless someone has a better idea), this is the
> > > only thing that would change with vswap, so it won't make it easier to
> > > review.
> > >
> > > In addition, this fix then becomes totally un-backportable to stable
> > > releases (this bug has been present since 5.9).
> >
> > I am not sure if this is stable-worthy to be honest. It's a
> > performance thing and it has been a while, so I don't think that's an
> > issue. Perhaps it doesn't look much better on top of vswap, but I
> > think maintaining the shadow when moving a page between swap backends
> > at least fits better there conceptually.
>
> Ok, I still need to go through Chris's answers, but the plan so far is
> to send patch 1 (I'll try to teach swapcache about writeback as you
> mentioned earlier)

Not sure if that would be strictly better, it was just an idea, and
the hope was mainly to get rid of patch 3 -- which I now realize is
unrelated.

> on its own and rebase patches 2 and 3 on top of
> vswap for later.

Thank you, and sorry if my response was disappointing.
