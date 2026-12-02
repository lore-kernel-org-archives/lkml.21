Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237753;
	b=ILXd9TFVFTqQ87VjuHODZVC9i3aL0hiECbl+781auvaXl39ys0+d8eVDjCXV5SJa/LQg
	 d9naGKW8/E+Jd2KbcxgOGiDpdou3+hvkofZ4rZJcVRR7dLEUTM/TzqFy9doy44l66FiB6
	 CUIpZKz1gB0IbrMAnLT1s84qcpMZvG2yWO2nozFfTp/85fr+TVJxrAGOJGrBkxHEBYHaR
	 uRkAqjnaKVnN0uRp9Nc2Jn2JZ8gSbYWYVx8ghevVgI0jJ3SqTH6nq+QkDjJibswyXpKXl
	 cXzDO8xMC8AK5sTAU8Ov/Xb0Yt4sVoeyV3VDaSC9kXW9nkR+7ncZbk/5XFlDbiOOwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237753;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dDtJBnbwAfxBlzyvTN02DG+jzCXG0IGt9FFdSKCNIsw=;
	b=SRs2iyGI1XyJDGMCdVlVAR6Qed9MoGfp0M42jnxVCCR0sViT1WIARIoA+vkTageSXW2L
	 LLk9RV5YdceyHKxuru4bRIP/j7Yd2Ba+HfPMPchn5TUnuINuahTjKyyLPGNeWbjp4H1DS
	 irnqe5O7JXLyGoxYPfu6xMbe5WtE5GWuOh4vJf16aM6aKw8MWrL3H9+hYyps4VaN12WCo
	 j3mvG5RmGwH2hoOroZkeET8WAM0sKpCcnYsjZfNH6QGJr0SqSRz6qJJyIU5BTauJDTU+H
	 58yH/wNdaLAkAFb9rKD6PQVKx0tFLos4Z/eQjmZmdfBKqgHjPrZx0NgArSfNpnOrG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en979UWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1535606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=en979UWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CB91F0089A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237753;
	bh=dDtJBnbwAfxBlzyvTN02DG+jzCXG0IGt9FFdSKCNIsw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=en979UWOup9yZ5omV/ZYq1jWrU0dDWzyumz0WhA9AEZnQmUkrtGzWjC6ug1AZtz9O
	 uYhyiJUqhu6OW6qu2cyGGzQuM281OTsPdLiKnBOVxGZEimaZgLRmPoHyDedjjDtmnG
	 gVJEjBZFOiDhT+JZGkoySmIBZaAosYfcrw+q6wHfTyQOLFLCWTSIKopRg6h51qeCGu
	 posa19ARK1IpBYMMqZIS/Nri2IHIItqFf5v7uKSjznqGBKM8BuDdEheG0JptK5IHAx
	 HZL6KOX8TC9Ws27kPMy5STig6jU5MzdQcC1hMq60yPjJMQ2F0UrL6uY/966jeNPMov
	 XqGiDxdhfRqYQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2148234066b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:55:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGdS3tTrO7DRAUCPEBXNkxUmovMpsRbUzZuIjwtGBh3H68llclJixqCBdh1VJ865dXoV78mJ8Nu6qLGN9I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ol6fgBsYol+WdIbEeOuEyQeJL2oRMu8oUz1xE+d9m+8f6E/KX
	h0KOHLs7HDTkJhSFane71jN4AbvhVrkSD2hMdbyADZ4qd7USDUIuM/WLU+Y++ZCdKi1wwG0oO+i
	z1T9i7Ynb6fX8IcajUsEvA3wNUPxi3seBYPXRD3BHAQ==
X-Received: by 2002:a17:907:9341:b0:c52:1b7a:5e57 with SMTP id
 a640c23a62f3a-c521b7a6537mr808121166b.4.1796237752509; Wed, 02 Dec 2026
 10:55:52 -0800 (PST)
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
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com> <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
In-Reply-To: <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Wed, 2 Dec 2026 10:55:41 -0800
X-Gmail-Original-Message-ID: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
X-Gm-Features: Aa3M54pa_k0URciIH5aQHVODT8cHxzNRel05wWhUXQVapfKjil5PAYCoHUG1Lmg
Message-ID: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Chris,
>
> On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote=
:
> > > I admittedly did not look at the individual patches yet, but this
> > > seems to be too invasive. I also wonder how this would interact with
> > > incoming vswap and swap tiering work. Seems like it would become a
> > > generic problem whenever we need to move a page between swap tiers, w=
e
> > > have to allocate a folio in the swap cache, but we want to keep the
> > > shadow intact and avoid reactivation.
> >
> > I feel it is too invasive as well.
> >
> > >
> > > Seems like both problems can be fixed if we can teach the swap cache
> > > about a folio being added for paths other than swapin? Patch 1 reads
> >
> > I am actually thinking the opposite. How about we avoid loading into
> > the swap cache if it is not a page fault? The swap cache's folio
> > loading assumes it is for a page fault; there are other counter side
> > effects as well as shadows. If we keep it that way. During writeback,
> > let zswap load into a folio, mark the zswap entry as writing back, and
> > submit it to the block layer. Then when the io completes. There are
> > two case. If there is no page fault for this entry, free the zswap
> > entry and you are done. If a page fault occurs, the page fault handler
> > can notice this zswap entry is writing back. Serve the swap cache
> > normally by installing a new folio into the swap cache, but don't
> > delete the zswap entry until the writeback completion callback. The
> > data on the block device is outdated (useless).
> > Do I miss any race condition with this approach?
> >
> > This fits into my original design where the swap cache is the top
> > half, tightly coupled to the user page fault. Moving data between
> > backends is at the bottom half of the swap entry.
>
> Nothing seems to prevent your approach: the races we (my llm and I,
> mostly my llm tbh) found (the slot freed and reused while the write is
> still in flight, a second write to the same slot after a fault,
> load/invalidate freeing an entry under writeback,  swapoff waiting for
> in-flight writes) can all be fixed.

Thanks for checking and raising the swapoff case, that is a good
point. I am thinking zswap writeback can just add a reference count to
the swap entry for the writeback and release it when done. That
ensures the swap entry will not be freed during writeback. Then most
of the races you mention for swap entry shouldn't need special
handling.  Swap off is different, draining the page table is not going
to free those swap count own by the write back. Because swapoff is
very slow and writeback is very fast in comparison. Mark the swap
device as not in use then wait for outstanding writes to complete
before trying to unmap the swap entry, we should be good? Can you
check on that?

>
> But wouldn't that defeat the purpose of the swap cache as the
> synchronization layer? We would have to reimplement that
> synchronization inside zswap.

Swap cache as a synchronization layer is designed for page fault
synchronization, which is the tricky case to get right. That is why I
don't want unnecessary complexity in the swap cache. It still
synchronizes page faults for the write back case, independently of the
writeback itself. Zswap, or the swap tier layer needs to manage the
writeback lifecycle anyway. In your original approach, when writeback
finishes, it needs to install the previous shadow back.

Another point is to consider more advanced writeback, such as writing
back compressed data. In that case it shouldn't need to touch the swap
cache at all. That is a very useful feature because it reduces SSD
wear.
I argue that keeping the swap cache off the writeback path might be
simpler and more optimal overall.

Chris
