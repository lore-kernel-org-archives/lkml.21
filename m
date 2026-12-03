Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260448;
	b=bEen8wZ1a+20/3AfQPmN+FMM0kzKIWfPBG4a7n5PoiV53sh4lQ1u//0Vef/3Zo7TO3Xw
	 GgDFWXLVOpPecRhM8ac01lOFgVCG8Bvhsr6M0Ms80YMeJSt/ANRyE93ZuMgIVLGb5hiwQ
	 jfKMQTRgxby0TVtVySiwiGR2yYICAwQ20NlS31SFvoH/Cw50qgLxd1fdfKffx9GDVUIG2
	 694JHZnHclBTqne1Q7cO/mSJq1NLEJpTVZ6VErmRpRunhHsPJF6qymSm6GOzmMFHJQq7u
	 hrwEXjoTNMaY8rPL7YyMQ3jOpL21Lkewmfe/2JmcNJICF+7uV3D/Cufw6DRvfCF+pYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260448;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=bztQMUOjoBw6ebZ0DpwhZ7ue5gmBfVEXIlZOQ4ZawqI=;
	b=wKH8mdmDe84mgXvCWh0CqkVrIXJTB6+AJvBhnK6by8lV9YfC6E2RBSMDGiK6guNIN/OP
	 1VDKfXHWiuCpkot7PrF09Uohesw1AQYWO8zVwlffscRa7g/xwkom1ccvcuZegJKS6BaTW
	 8NvXyiqo3ofZo3v3cqh9a3hhb9rsM8wrbMFmwvhdD3RFEO30VFFaJRDQ2OS2fUBPH/S4m
	 TMlC49LPpiZz6aaN6id+CTA9VSklw6WD6WrGhyhTCrJgjrgrupqTK6YZrrx3x0thrZLGT
	 ANzHdpkqrmCNL9YJbUDdPrEScly3P7NPNF6zrOUvi3qORlBSQDNMF9cXVfwM4qogUjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLob41N0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B33606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLob41N0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5411F0092C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260448;
	bh=bztQMUOjoBw6ebZ0DpwhZ7ue5gmBfVEXIlZOQ4ZawqI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dLob41N0ejjX4+z9q/5Edaj4LSdx0NiLSQ4YVpncexxeO9u6py3LHXe6PGBBMKu/q
	 yogguI/3hNUINeu/UHYJjFNTzKGLkaU+5R8ZoOsYBAJrmeJxBXX4zPPe8PqScjZDpm
	 IXuRmgD7Uyyo2ZhN4F171SBnyZZ8UeIlcUDha979Q/8eBn0f4nTqDtenuN9yo4ZAs/
	 14Or44bwtDR9xGeL/Po0CJBNrxPx2v4JQkUsy8s+AIA59cZxzmH0iaYYbXTQzV23hs
	 qDYwi8gDmcOfQ+49JihjdsBSrNVA7FD/cR/dTdkmfbPrsGDVYDDHqJ1wnZ9u4k8GAT
	 IaEnHjW4pvzhQ==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so232017866b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:14:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnE33BKsRPRQVXntsVzZIist0rMXz4Rf6Wm+ki+2C8YbJ1nd4NvI2gA51MZo1FNQD4lEulWV6UOnKSdXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8vzQPI6V7IF4X8d/X8/4l/mV9fJTuCXfrznOMAyWrbIESE5Td
	Z+PVNj/YB3V2DONTK7u9jkZgxjjMI6KJu4iBENtroppUIpxBqi/pc6jC35lJTa3vt0DW0YTifL/
	3tE45626u8jONoQn2h1NUbPMqFeWg214=
X-Received: by 2002:a17:907:da02:b0:c2d:c247:5400 with SMTP id
 a640c23a62f3a-c513a8493eemr3278644866b.27.1796260446832; Wed, 02 Dec 2026
 17:14:06 -0800 (PST)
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
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com> <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
In-Reply-To: <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 17:13:54 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
X-Gm-Features: Aa3M54ojf_QoD0CwH5JJKX9HenJnO_-UstgE-wCxzQ4k2AwcXlEVlhFToxErE6I
Message-ID: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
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

> > > > > Yep. We rely on swap cache as the synchronization point, so
> > > > > unfortunately it will be a problem for all form of backend transfer
> > > > > down the line.
> > > > >
> > > > > >
> > > > > > Seems like both problems can be fixed if we can teach the swap cache
> > > > > > about a folio being added for paths other than swapin? Patch 1 reads
> > > > > > like it does this, but seems like we still need patch 3 to keep the
> > > > > > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > > > > > refault out of the swap cache but kept allocating a new shadow?
>
> If you prefer, I can come up with a new variant of patch 1 that
> teaches swapcache about swapin and other paths so it does not wrongly
> count the refault during writeback.
>
> But patch 3 is still needed because otherwise a new shadow would be
> minted when the buffer is freed.

My beef is actually with patch 3, because I don't think carrying over
the shadow belongs in zswap. How much improvement does patch 3 give us
on top of 1+2?

> > > > > >
> > > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > > within the swap cache, and if the implementation would be simpler.
> > > > >
> > > > > Porting this solution to vswap kind of gives you the generic solution
> > > > > that you're interested in.
> > > > >
> > > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > > will move the shadow to that array instead (and everything else in
> > > > > this patch series stay the same). That is plenty generic - it will
> > > > > work for all form of backend transfer mechanisms that rely on swap
> > > > > cache as the synchronization point.
> > > > >
> > > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > > might have to add a type field for that setup).
> > > > >
> > > > > So basically, this is another reason that you kind of need vswap for
> > > > > efficient and sound backend transfer :)
> > > >
> > > > I agree that vswap provides a better place for this, but I honestly
> > > > don't like shoving the shadow into the zswap entry in the meantime.
> > > > Would this be cleaner / more generic if it's done within the
> > > > swapcache? We can always move it to vswap later as needed.
> > >
> > > What do you mean by "within the swap cache"? The swap table slot that
> > > used to hold the shadow now carries the swap cache folio, so we can't
> > > really store it there. I guess we can tinker with the folio's fields?
> > > Not sure if that's cleaner though...
> >
> > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > specifically) until vswap lands. More motivation for landing vswap :P
> >
>
> Yes the virtual_table of vswap would be "prettier" (even though my llm
> and I did not find an easy way to use it during writeback @Nhat).
>
> But as Nhat said (and unless someone has a better idea), this is the
> only thing that would change with vswap, so it won't make it easier to
> review.
>
> In addition, this fix then becomes totally un-backportable to stable
> releases (this bug has been present since 5.9).

I am not sure if this is stable-worthy to be honest. It's a
performance thing and it has been a while, so I don't think that's an
issue. Perhaps it doesn't look much better on top of vswap, but I
think maintaining the shadow when moving a page between swap backends
at least fits better there conceptually.
