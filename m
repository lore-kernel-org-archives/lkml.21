Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196597;
	b=h7A4BjG2WNCqzpjXUNWwlRmm1UsHNb+G/sl6C6KSlDbJUBjGXbnpbSZEUxhlpq2ecakJ
	 +lnmGgWTFm9QRmCGb0KeoCpbTJW4Sz05uCxTtk3k/kwhzgIf3Au1Ac1Pnip6l/YGiw/rT
	 wCg5CUBM0pS26AqaElcQwFQJm4nHw5ag1gcGt1TfTZ1rn0KURLk41V0ShsfDQhD/UrVuj
	 O4QP9+7LNxs5kH7zCI1+1Q6pLgDC2tKefsRt2DaOjmrbqwiz1yQ8f1yl2HqGuqCKFE6fT
	 SNnYeKIAiJr1cIKr4Ugsivh1AzuBRXVm5IKPkpf84YDKUWXNOb2gkTHj1WuIHejbvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196597;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TE2wKPeRz529zxDPg8HPb38I9fSQc+k3yhcHIWppU0s=;
	b=KQRDd7ysIWt3iYS9fKVSFhJ4nE58IQjgYrWU2YRnai1XvQywsMUnuFkIjvX2wv9iNrrE
	 JldWF/t3ZjvWnBsgfsv16XOP90T9KBChAA+MstXgQwST8fkV6izDX+bp0NbaPKZJBIHdQ
	 t12vLLGeMSGhj0tHsdwyeiICPH/JCEGgHhPZjW64IDpfkgUqHIi8ERa2WjNANLQHKX2KX
	 VdzR5jz3fuZNx+I/O3Mdq/fwNs/BxSus5lGImX0CQ3+0DeXbMxAwWSx9z0HH/QszMsNra
	 YTYgFzoVKJpeP+QAHLu7LawuAZYtb5Q+jSbeTVJ2jW5xReEISEuC+7YResoeA5m+uqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egCaZk+u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3026606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egCaZk+u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 872A71F0089F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 07:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196596;
	bh=TE2wKPeRz529zxDPg8HPb38I9fSQc+k3yhcHIWppU0s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=egCaZk+uZYFTirN0lr2cI+GRQnLLc2+4QYhK3NMEN8aBBsUwaBS7YnmMhKPDOTnn2
	 sFLT0l1jDcfbmlXaa52mcy5DYjju5UAkblXzJmPu42DrQ1DFKgqkp7Xjbkb7N9IeCT
	 6iTkmKgCx4QZQJlDhbuZjBNu07oxdlkkM8tuxNbGB0460yNDN2vwhV5gFJMyDUcx+q
	 1+KmXuHqkgEuCiERVimUbBxi2IXMv0yDQRb9SvZNcrWduK/RVY7QzrD/AgGRynxOOl
	 nG0xIP2BNWN2399OMQFMfmE3P+85bmFFLyO/sz/dE5dmOSPxYmMiVdMOtg+FCosSrp
	 7YEvBtIQ/Qhcw==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso16811540a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 23:29:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGS3KG5V53BDRnLESYvcBfKMGzt4sCqWIBB3BP3N2nQnYceK1gvb8v/QYR/NDSC7FjtDkbJGOESorJTZA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mLZY+r+uDuTmUwCnC4KTE4z3ChPzHetUmjVf8aouIykv7RfXK
	pF8fmBnYU31BL7nZyFQqoZrwzdm/9rETd7yAZq5gVxqS0YcP2slsEHksgOLJmLvQrv/godmz/ks
	W/FRXDGUyDAfwokbya7boALqjD198T4Gnm/teF+o1KQ==
X-Received: by 2002:a05:6402:3717:b0:6b5:5ee4:c9d8 with SMTP id
 4fb4d7f45d1cf-6ba37ea91ccmr32893113a12.32.1796196595223; Tue, 01 Dec 2026
 23:29:55 -0800 (PST)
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
In-Reply-To: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Tue, 1 Dec 2026 23:29:43 -0800
X-Gmail-Original-Message-ID: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
X-Gm-Features: Aa3M54oMpi5iZU5LgDkvRXQ7YIgoK68uvLmHozuqpiehpPCcEOkgwE0eSOlgEK8
Message-ID: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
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

On Tue, Dec 1, 2026 at 10:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cach=
e
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocato=
r
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
>
> I admittedly did not look at the individual patches yet, but this
> seems to be too invasive. I also wonder how this would interact with
> incoming vswap and swap tiering work. Seems like it would become a
> generic problem whenever we need to move a page between swap tiers, we
> have to allocate a folio in the swap cache, but we want to keep the
> shadow intact and avoid reactivation.

I feel it is too invasive as well.

>
> Seems like both problems can be fixed if we can teach the swap cache
> about a folio being added for paths other than swapin? Patch 1 reads

I am actually thinking the opposite. How about we avoid loading into
the swap cache if it is not a page fault? The swap cache's folio
loading assumes it is for a page fault; there are other counter side
effects as well as shadows. If we keep it that way. During writeback,
let zswap load into a folio, mark the zswap entry as writing back, and
submit it to the block layer. Then when the io completes. There are
two case. If there is no page fault for this entry, free the zswap
entry and you are done. If a page fault occurs, the page fault handler
can notice this zswap entry is writing back. Serve the swap cache
normally by installing a new folio into the swap cache, but don't
delete the zswap entry until the writeback completion callback. The
data on the block device is outdated (useless).
Do I miss any race condition with this approach?

This fits into my original design where the swap cache is the top
half, tightly coupled to the user page fault. Moving data between
backends is at the bottom half of the swap entry.

Chris

> like it does this, but seems like we still need patch 3 to keep the
> shadow alive inside zswap on writeback. I think patch 1 only moved the
> refault out of the swap cache but kept allocating a new shadow?
>
> I wonder if both problems can be tackled at once if we handle this
> within the swap cache, and if the implementation would be simpler.
