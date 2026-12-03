Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316454;
	b=ZL/fn9hx16jNPaweRFB0inClrFC8umuRte25WlxIL7tytJQqj/EKBA22UveecDLeg9a/
	 M2kSoPliBQjHalMiKQJbrT7ZaFJOxZHjbYdTZkEz/IfP7mKStc/HrP/btn/lqi/syXdrm
	 cl5K96hySk33e/3tsa3E4rkbX4IRk8JvE1+HNMMzQ7f8P2zbLT0M4FWi+dIrJHPlzcwH0
	 bE+N54eKKtdCKLglgHUHw1N+11n0kiWNGc8d/2XsXn1pa31UU+73gPCsb81/RqWJG/ZyD
	 YTRCZp8xpQemNFss93/uysQfanEda9/fVCJU++PSUfah3pd3XpcYoLkHwe5RaX5p5uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316454;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z3q5QRrudd0/pVvzLPOPCEQU8hfYGtB9NXLH2E29PF4=;
	b=EJMSCL5oymlZHb3RoxRiVHLQJEd+uOjVZeESF97U3L+S2Wlz3DJa81BlKiE2peqP6EI5
	 U9PYuh92tOUcQ+zZGpPxpcKbEgeWetRKv+Hojaxf9BNPVSzpGtHfPFpJYlRHjomCNzAin
	 wiPeSgSKG6Xe4z+kGvePaUguIak8dm3yWJObQy7wfI6WV1tZf6ejwx1oU8xPk5BRbKmVa
	 CBA46p29OZgXcG7itmvRyUZZxYlSmUqw9wtesTY0RET0L6KJqPdkYQPTurJf/usUp8NZV
	 2zOlsXbGa6D2wZzzypANeJNH7K7gOcLxYgL/6CGT4JpTNspWoWV5T9XuOeW+4/NTWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCOahrB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BA9606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCOahrB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650D51F00924
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316454;
	bh=z3q5QRrudd0/pVvzLPOPCEQU8hfYGtB9NXLH2E29PF4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NCOahrB9LMI2knhHIZp6eyzN4o0dJXEcSwroeLEIUJpgTgavLn25sZMFxnq0QZB8t
	 8TGEgBBsS5tOnkU847WAaCBZJKdO0C0AaSv6R0qrvvzLCwAFXTBnrg5lXkOihevN8I
	 4nU6xJ70hTE6nQmv5aAC4H7/n3IjNDYiKOg8MG6T+9LeefhADaPc/8Qo6izURxYDJc
	 foYQ+FCAw/TmJFyBoFpAoOHd+BgvT7dY+/f5tu3OznvRPvVup75n10rrXSNH/mu6dW
	 QIR9z/UivaWMpza+K6IHgLDEs7GFazfXVfcE57Gr4+imvYhoMmSu/a1EwXI5lfpyGI
	 makNeYfR3oUiA==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c525b413cceso5480566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:47:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZTK99zC73cG7NYMtkH6ywTkKzDztM8X39axkC4u2tUYDHGTKbNZd3MKEU3kpXquyx5Mvxpzuf3ydo9qI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2H6rFUkY1zfcxgzE6Mf6Sgf0/pYaEJgMFSt8njFiwAs0v54SR
	gvCwZpz0QYrTuv7Y4sP+ra98n7FyfQnWagkUPPXyQVxsbFTsSzmvPravoBBeiBt5SSO1F3sXQ+q
	KC9ZgUEdRmdlSJymfpC7+dQcx3YaYA4WuPQ+Ma5vYhw==
X-Received: by 2002:a17:906:383:b0:c46:8b51:c17c with SMTP id
 a640c23a62f3a-c513a5ea73dmr2514429566b.17.1796316453288; Thu, 03 Dec 2026
 08:47:33 -0800 (PST)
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
 <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com> <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
In-Reply-To: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:47:22 -0800
X-Gmail-Original-Message-ID: <CACePvbUBv=Np5tJOYE4NSzSNc6AjsgdHqgPf7sGutBe0_mVyBA@mail.gmail.com>
X-Gm-Features: Aa3M54pum_xMV66eW3J073_8kSpnpEuSvCkxXEFXnei0NF-_7O5C3N7O_u6f-io
Message-ID: <CACePvbUBv=Np5tJOYE4NSzSNc6AjsgdHqgPf7sGutBe0_mVyBA@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Yosry Ahmed <yosry@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>, 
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

On Thu, Dec 3, 2026 at 6:25=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Chris,
>
> On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote=
:
> >
> > >
> > On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.=
com> wrote:
> > >
> > > Hi Chris,
> > >
> > > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> w=
rote:
> > > > > I admittedly did not look at the individual patches yet, but this
> > > > > seems to be too invasive. I also wonder how this would interact w=
ith
> > > > > incoming vswap and swap tiering work. Seems like it would become =
a
> > > > > generic problem whenever we need to move a page between swap tier=
s, we
> > > > > have to allocate a folio in the swap cache, but we want to keep t=
he
> > > > > shadow intact and avoid reactivation.
> > > >
> > > > I feel it is too invasive as well.
> > > >
> > > > >
> > > > > Seems like both problems can be fixed if we can teach the swap ca=
che
> > > > > about a folio being added for paths other than swapin? Patch 1 re=
ads
> > > >
> > > > I am actually thinking the opposite. How about we avoid loading int=
o
> > > > the swap cache if it is not a page fault? The swap cache's folio
> > > > loading assumes it is for a page fault; there are other counter sid=
e
> > > > effects as well as shadows. If we keep it that way. During writebac=
k,
> > > > let zswap load into a folio, mark the zswap entry as writing back, =
and
> > > > submit it to the block layer. Then when the io completes. There are
> > > > two case. If there is no page fault for this entry, free the zswap
> > > > entry and you are done. If a page fault occurs, the page fault hand=
ler
> > > > can notice this zswap entry is writing back. Serve the swap cache
> > > > normally by installing a new folio into the swap cache, but don't
> > > > delete the zswap entry until the writeback completion callback. The
> > > > data on the block device is outdated (useless).
> > > > Do I miss any race condition with this approach?
> > > >
> > > > This fits into my original design where the swap cache is the top
> > > > half, tightly coupled to the user page fault. Moving data between
> > > > backends is at the bottom half of the swap entry.
> > >
> > > Nothing seems to prevent your approach: the races we (my llm and I,
> > > mostly my llm tbh) found (the slot freed and reused while the write i=
s
> > > still in flight, a second write to the same slot after a fault,
> > > load/invalidate freeing an entry under writeback,  swapoff waiting fo=
r
> > > in-flight writes) can all be fixed.
> >
> > Thanks for checking and raising the swapoff case, that is a good
> > point. I am thinking zswap writeback can just add a reference count to
> > the swap entry for the writeback and release it when done. That
> > ensures the swap entry will not be freed during writeback. Then most
> > of the races you mention for swap entry shouldn't need special
> > handling.  Swap off is different, draining the page table is not going
> > to free those swap count own by the write back. Because swapoff is
> > very slow and writeback is very fast in comparison. Mark the swap
> > device as not in use then wait for outstanding writes to complete
> > before trying to unmap the swap entry, we should be good? Can you
> > check on that?
>
> I prototyped your approach with my favourite llm to see what it takes,
> and three things stand out:

Thank you so much for trying it out. I really appriciat that. It is
just some idea or intuition I have. Thanks for validating it and
catching the fallouts.
>
> - the zswap entry has to stay until the write completes, so every
> writeback now holds both the compressed and the decompressed data at
> the same time. Since writeback is called under memory pressure, this
> is to me the major negative point.

That is a valid point; thanks for raising it.  It is addressable by
setting aside some writeback buffer space up front. BTW, this benefits
the previous approach as well (see below).

It is less of an issue than it appears because:

First of all, with the previous approach, even when you free the
zsmalloc entry. The memory is likely not immediately returned to the
system during the writeback window. Zsmalloc manages compressed data
in size classes; it will likely share the size class buffer with other
data still occupying the page, meaning the memory isn't immediately
returned to the system (fragmentation in the zsmalloc pool)

Secondly, the write windows is pretty small; after it, the compressed
memory in zswap is freed with the zswap entry.

Third, one more reason to write compressed data instead :-)

> - struct zswap_entry needs a refcount (a racing swapin must not
> decompress from an entry the completion frees) which makes the struct
> grows from 48 to 56 bytes

The write back refcount can have a max value of one or two, right? Can
we use some atomic bits that fit into the padding area of the existing
zswap entry without increasing the zswap entry size? Current zswap
struct has:
        unsigned int length;
        bool referenced;
        u8 pool_idx;
There should be room to fit a u8 for bit addressing.

> - the swap count taken by the writeback conflicts with exclusive swap PTE=
s.

That is a real issue. Again, thanks for catching it. If we use the
zswap refcount, can we count that instead of bumping up the swap
count? As long as the zswap entry isn't freed, it can still hold the
swap entry count from dropping to zero, right? I can use some help
validating that.

>
> Regarding swapoff, your idea works: stop new writebacks to the device
> and wait for the in-flight ones before try_to_unuse(), otherwise
> try_to_unuse() finds nothing in the swap cache to wait on and keeps
> retrying.

Thanks for confirming.

>
> Is this something we want to pursue? I can spend some time cleaning up
> the prototype (my LLM wrote most of it) and post it as an RFC.

Yes please. Let's address other concerns at a high level first before
diving into the patches. I think over all this is simpler and more
future-proof when we move to writing compressed data.

Chris

>
> Thanks,
>
> Alex
>
> >
> > >
> > > But wouldn't that defeat the purpose of the swap cache as the
> > > synchronization layer? We would have to reimplement that
> > > synchronization inside zswap.
> >
> > Swap cache as a synchronization layer is designed for page fault
> > synchronization, which is the tricky case to get right. That is why I
> > don't want unnecessary complexity in the swap cache. It still
> > synchronizes page faults for the write back case, independently of the
> > writeback itself. Zswap, or the swap tier layer needs to manage the
> > writeback lifecycle anyway. In your original approach, when writeback
> > finishes, it needs to install the previous shadow back.
> >
> > Another point is to consider more advanced writeback, such as writing
> > back compressed data. In that case it shouldn't need to touch the swap
> > cache at all. That is a very useful feature because it reduces SSD
> > wear.
> > I argue that keeping the swap cache off the writeback path might be
> > simpler and more optimal overall.
> >
> > Chris
