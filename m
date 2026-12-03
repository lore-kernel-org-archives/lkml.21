Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317214;
	b=C4mgcqVSUQb8MlOVNKfVOxX41udgpg4HhMAce5IIZVWh+ZUI3rNJM5qbG7iCz5IDGZmP
	 hqOHCkoM0w+4flcmU7mqbpy/CUiTkB/j6gceAt1H9hZwdim0vnTN+cp1Tqa3h+1AawcJW
	 4DU4WdSYp7DYEA/gVSm5V94cm7pXv+g8RDkBV+nP1JyrZbw8ElR0Sd+ocCkpDc6tzNqMl
	 AIZoUBxgsZcpPNkMXC0Zjwny353LybaYR0SRut6Ab3CBs/LirrY1YhqD2CIjBhuTCwOCN
	 LpOw5I03zeyI9nPIp2SY2ML33yNI3aibMaOKa7BdUnVCth++SRPfv5rzNWRYZCpvRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317214;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qcaCo6hdDC++tSavh7DnXkHXCfld0KMuPssZwuCbmxc=;
	b=pLWlKBL9mngeECf8OaKAa/AxWAeQf9cQjH4FN0INfqhCBGiSPDSZ1pkSjtcxwIKPB+1O
	 FktSMfWitmVna/xLCkZJKJ7UtYdY/dXPpf4Ti8wtOBfrPNFli8X0oZm/q/uswuGC61Qrl
	 /bEAPxkk/+5FUVR+7hk9VcjPak938Yq2FvY7G3MUahDhD5XK3cjzY0h/t0tDTbWpMZOuC
	 DrzkuzhtIq3ARQ5FI90kGE8N9ycLNlKe+w4ckJl2E+HMD0IlJuCxd1eEEw0/FI6ZmfqLO
	 Vp8bLN/Y5wOEeh5Jk3P7Sa5GPh8zrbmJ6d1rsj06hdCXSNo3FFBWZ51wtbzeiFv9ztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGBst4c7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75CF606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGBst4c7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE061F00925
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317214;
	bh=qcaCo6hdDC++tSavh7DnXkHXCfld0KMuPssZwuCbmxc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cGBst4c72xnDh+pA4I4038Iqe2GPzv2G3IMuGUD4i2j5X5xgfmJvT+VJXVjko6pOA
	 nEcQ3Sgy8MQgcSD/1P3W5fiwUpeD6KntmGezJQqgqSIrnkXSt0Fw7YltMmaxB7oYAI
	 Cus8MfrGt6MB6P8WLmrHZcQT+SHPAs+LaIDwSI+BLuPK1Teo1F5DeRAF0mGyzRWQnX
	 6xV3MbmTP+bmzolv5H9jKLrW90e4NQHNZNFPWliIukHRminfhIqtuf6TzpTFJIvBW2
	 0PoI4CxI0tOkj2smGu6mbiOBO6GN1JHV2vhnqaXr/oITLXCouV7UJfTHJ+Pg9+lGoH
	 To9FdRx0OOxLA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51c294cef6so8863866b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:00:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEy2wWuEJgHZAwqKoJAwvnqPSDRE9nhT5vgUWAclEx85b22EmN/a9qRSzao9dMOmNmvvUgCraOLuKdINWg=@vger.kernel.org
X-Gm-Message-State: APuU4Z85OykFs+O45eE3wpc7idHtgy16zdhLZQ7HEOsZgoKhRoTfsuqY
	NsJFj9C8K7Fiu2Z9LL/wtTEGt8jXEzL4va3/quAADqwZtuPfd5Z7GlW4MEMl0bwCXnbefjegenx
	1uOG1NIGpCpb2jy4x89eB99Oh5wvgVt4=
X-Received: by 2002:a17:906:694f:b0:c50:ff1c:22be with SMTP id
 a640c23a62f3a-c513aace676mr2717568666b.16.1796317213395; Thu, 03 Dec 2026
 09:00:13 -0800 (PST)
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
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
 <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
 <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com>
 <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com> <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
In-Reply-To: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 09:00:01 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN=zqhBRZc3rTDKWqOcS202Wd=twUxrDW-mzAwk2rbXwA@mail.gmail.com>
X-Gm-Features: Aa3M54q_SLO9PnUFj0HZNSIeU0yqwsA4E1cDsqc8F6_e5Hh8WvLvN5iRkqdOOgk
Message-ID: <CAO9r8zN=zqhBRZc3rTDKWqOcS202Wd=twUxrDW-mzAwk2rbXwA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:54=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Thu, Dec 3, 2026 at 8:23=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wro=
te:
> > >
> > > On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org>=
 wrote:
> > > >
> > > > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org=
> wrote:
> > > > I think we still need to go through the swapcache to synchronize
> > > > incoming page faults on the writeback page, otherwise we could end =
up
> > > > with 2 copies of the page, right?
> > >
> > > The incoming page fault is still using the current swap cache part. S=
o
> > > two page faults are fine there.  The write back is using a different
> > > folio not insert into the swap cache.  However the folio being writte=
n
> > > back is not visible to the process so that is fine. The page fault
> > > data will load from the zswap entry into the swap cache.
> >
> > What happens if they race?
> >
> > - Zswap starts writeback, allocates a folio *not* in the swap cache
> > and swaps in into it. Assuming writeback won't delete the entry from
> > the xarray or free it as it does today.
> Ack.
>
> > - A page fault happens on the same page, now the page fault allocates
> > a new folio in the swap cache, and decompresses the compressed page
> > again into it.
> Ack.
>
> >
> > Now we have two copies of the page in memory at the same time.
>
> Ack.
>
> > Userspace mappings point at one and zswap writeback is swapping out
> > another. You can't have two folios pointing at the same swap slot, at
>
> The folio being written back can be considered a bounce buffer
> belonging to the block device side, it has nothing to do with the
> upper part of swap, PTE etc.
>
> > least not without a lot of special casing, or having the writeback
> > folio just written out directly to the swapfile without getting the
> > slot first. The data can also get out of sync if the mapped folio is
> > written to before the writeback folio is written out.
>
> That is the one byte refcount in the zswap entry we are discussing in
> the other email. We can use some exploration to see exactly how bad
> the change is; now, with LLMs doing most of the heavy lifting of
> validation.

I don't see how the refcount can help with having out of sync copies
of the folio in memory. Also, I don't think the complexity is
warranted here to be honest.

> > Overall, I think it opens a large can of worms if we do not go through
> > the swap cache. A lot of things can break.
>
> Think about writing the compressed data to drive case. It is the same
> set of complexity you need to deal with any way.

Writing compressed data is a different use case that may warrant
additional complexity. But I do imagine that if we do so, we still
won't have multiple competing writes to the same swap slots. We'd
probably carve out an area on disk to write compressed memory, or
multiplex them onto swap slots? Not sure, I didn't think it through.
