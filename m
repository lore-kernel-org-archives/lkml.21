Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796260331;
	b=LkPVD77JZG50AJ0EGG/PwP3ygnsnJHwJt/QiNLtr1fAKa2p1xxUYldo08J+TRcmVeeBq
	 YFAPC629QK25A0rkRCGjxhrybzRU+4BhqTbngI4+wGp0nJrWh57D/CEK+vYrTHDuUOD6j
	 41Uud6e78qZR46yGD8fBvFYFwA0W8MWzLEh0KZCpXtLMqQE7PLsIwDj+ERe/utTjDhFKV
	 Elypb2JGPgchMHMS6xHi42cFKog5S4z4q6ZQB4u/D9Pp9vF81aSp2FB2DHF6pAqigcwMg
	 ysXuf9p1DKTK9QnzUu1PoYQIs97e/559lcI501SLQNqLaVQjFeVl+BOmbNtTjtpEusQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796260331;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+nm55+QH0ORL5pF69HrAyGag5vPPf+2ptGmTecH0m9s=;
	b=Yc9qwYoz8FulGY3/8/EEejh2P9WzIcRi0pSyFSdDVxYW8MyBG3jyKrJ/ISkpJYJKoVN+
	 emRmHzDefvugZ9CxgWqILw3FWRtpL1cRO/70caeLyc0D7ExsWiX/ZsLUUiVlcg7a5X/Ty
	 M/JlLbmtC+epWfTla/hrjWUrQv2xTlE1IAQGxXnRXL+ngISuv0a97reTNo8Z5bXf4g9YV
	 spQcM7bv8wDthDSW1r6e6gEhKtzmJeeyYPBBQHwBbyPY6gFkBsIEC99Y9AssmIlnDXM6s
	 3nedsavOMVqC0Gzhf7IFJYqtPqeWeEgKIs+QH43TsgltD2xIWiee5oEnWBmekHKJuxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fKqN/34S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50230606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKqN/34S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C38C41F00925
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796260330;
	bh=+nm55+QH0ORL5pF69HrAyGag5vPPf+2ptGmTecH0m9s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fKqN/34SarkfaqGVzd/NgIT/bwKKEx+JpLVZbPF+82rrvTKs4nZWFpQZenGRerY0K
	 ypgRx7og+7aycQEDwdNoE9QgaKJOBEEh79QFGRfdnE06Wy0s4LgBFblpz8OWv8x+CM
	 RqeTvgsPeKwXoF2QSatneLTSz2geSjAcEeosVbaeObmkbZHooFD5oKsk0/aAb3oBr6
	 j6uqjxXr2L/A2rlwp1RL/qUmKWmSsfHx5wPrZ0bvzK1j7eIzhneV03qVj6xkAdCLct
	 KtWWOavmlsaU4Vgc9UcIE+/x6V0fEjFOL/EeOfFm8UBR58Ab/lHpkX0E/GKajykfh2
	 qMQD7HDuKV/lQ==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51373ae637so1178540266b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:12:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFs3nW0nLx1SjHTcrTVBcypjW/0NJuHQBCJmbOP1YBHRMKNA5jLlXNXBMjCBOiUzEKSCh+sfPM+KCXE1yM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bEz63mhBlg4SE8JFc/S6UXfd4/PlSz/ZkxfAdZfkWqpI5r+5x
	YGhr9Pm7lffzp+Ml2j8xcuhconljewv8Y/Lu7+3SFLtqN5gquAZpOwANZr0agvZp1nSnt1G945h
	6W4yeiyzntbRRtlSlIyKUTAQAKtE6ZgY=
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id
 a640c23a62f3a-c513a88a462mr2665207966b.22.1796260329430; Wed, 02 Dec 2026
 17:12:09 -0800 (PST)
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
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com> <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
In-Reply-To: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 2 Dec 2026 17:11:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
X-Gm-Features: Aa3M54r8y6KpzWJWBCODZ9a0bGb1nEqXbFXPpNIG1qt0cR7cfMv65M1KEK7R-ro
Message-ID: <CAO9r8zOPN4-yxxKKcqB6ArFtS=LRbKfTfZMWv87jKA+wFHMBjA@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Chris,
> >
> > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wro=
te:
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact wit=
h
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > I feel it is too invasive as well.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cach=
e
> > > > about a folio being added for paths other than swapin? Patch 1 read=
s
> > >
> > > I am actually thinking the opposite. How about we avoid loading into
> > > the swap cache if it is not a page fault? The swap cache's folio
> > > loading assumes it is for a page fault; there are other counter side
> > > effects as well as shadows. If we keep it that way. During writeback,
> > > let zswap load into a folio, mark the zswap entry as writing back, an=
d
> > > submit it to the block layer. Then when the io completes. There are
> > > two case. If there is no page fault for this entry, free the zswap
> > > entry and you are done. If a page fault occurs, the page fault handle=
r
> > > can notice this zswap entry is writing back. Serve the swap cache
> > > normally by installing a new folio into the swap cache, but don't
> > > delete the zswap entry until the writeback completion callback. The
> > > data on the block device is outdated (useless).
> > > Do I miss any race condition with this approach?
> > >
> > > This fits into my original design where the swap cache is the top
> > > half, tightly coupled to the user page fault. Moving data between
> > > backends is at the bottom half of the swap entry.
> >
> > Nothing seems to prevent your approach: the races we (my llm and I,
> > mostly my llm tbh) found (the slot freed and reused while the write is
> > still in flight, a second write to the same slot after a fault,
> > load/invalidate freeing an entry under writeback,  swapoff waiting for
> > in-flight writes) can all be fixed.
>
> Thanks for checking and raising the swapoff case, that is a good
> point. I am thinking zswap writeback can just add a reference count to
> the swap entry for the writeback and release it when done. That
> ensures the swap entry will not be freed during writeback. Then most
> of the races you mention for swap entry shouldn't need special
> handling.  Swap off is different, draining the page table is not going
> to free those swap count own by the write back. Because swapoff is
> very slow and writeback is very fast in comparison. Mark the swap
> device as not in use then wait for outstanding writes to complete
> before trying to unmap the swap entry, we should be good? Can you
> check on that?
>
> >
> > But wouldn't that defeat the purpose of the swap cache as the
> > synchronization layer? We would have to reimplement that
> > synchronization inside zswap.
>
> Swap cache as a synchronization layer is designed for page fault
> synchronization, which is the tricky case to get right. That is why I
> don't want unnecessary complexity in the swap cache. It still
> synchronizes page faults for the write back case, independently of the
> writeback itself. Zswap, or the swap tier layer needs to manage the
> writeback lifecycle anyway. In your original approach, when writeback
> finishes, it needs to install the previous shadow back.

I think we still need to go through the swapcache to synchronize
incoming page faults on the writeback page, otherwise we could end up
with 2 copies of the page, right?
