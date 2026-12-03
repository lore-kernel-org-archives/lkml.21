Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316863;
	b=niSQ09vgVwguDuu9SQ+5EgAUC2w8UhZPgOjIG/6qoBKrEjpV2b0lNMa6sC2Z9RnelsCS
	 ak7k3bOd8G5PJ+nQn15Tsjrrkugkfw1Aimu41W3yV+DwAgP1a1PAIJ2ga+ugPMU/ve0+w
	 fPDobWHoLoZ+xvn69HuVZ+m04E5QbQPs4zj27b0Kvrybbg6d/TX3QoCH7bZ6yDy/7/DGp
	 ZgO4/DZExZjhVk0jtCeBOQS+RlGfr3J8bfKWDl7U9hoWBXPmfRJW4IKP8ceArxlPL8OHb
	 UvVGydmMuGFMKWAbcD9X9K7rYx1jrbzSqWUxKHMXodEHem1yixVvUg2e59/KIfm2Zag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316863;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IL+PK59EVJmycy8Cny0/2i0+1myLqhT9vJ3O/cgQIuY=;
	b=vzepQyPIZJB6TWsSq0WfUgcGgW9sjn08T4vf2ZrWUir+XzgCBznyYL767H210usp2L0p
	 snFjpUoEVHuTZArd+WoYXJl6fLxB6C7uoMuZAEdVvvYUtd0Yfkb+TyRoxlRSmEKj6INnn
	 lGPvC3NYpXxSj8S7FEDLdhmaznpxoHj02QGqhgybSXIQVporMTaZ/QGnEx9RQ+poMN+p5
	 SuJiUYXL6uTBr4SSzSFEd/NqHOPzAqAVRudqEgQiaFAg4N4nJSl+K452y64xSdoj7t0xi
	 KesNhLxLxoSKa9KfjeZeUnCC+9DwHFSYVVSEmWivRUOEDd8wHDq18LU0Ul1sGbuROEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unwy909B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B109606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unwy909B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93B891F00899
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316862;
	bh=IL+PK59EVJmycy8Cny0/2i0+1myLqhT9vJ3O/cgQIuY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Unwy909B/iDAKTYLxTY+13QBis+LOIFZtpDW1SsXQImS6TLjljKHZfGTACW97MoM/
	 JCHPyUb4CSM/1RvwK/6OENnoRmQ+sLOqfKO08TGU6NeNIVrka8UhZMwXt34Hs0TyMS
	 nASDnAQCNnedPJWWb4TE9V09/qXFuziLLwv7cZNSA5JVl+vTzMW8EdQM8QkN5PjFf9
	 0Mz+F8BO/tjaSEKPpOXcu6b0gxBRcaB8jQxndM/r6+TV6NnHNgBjLFCROYEU5O2mlx
	 WQ5z6AgL5XbLv+YFih1SIZ7WfFYh2tZ/3CBR12WyGFSNyOOw0+69m+/vhQag2Ite2u
	 UO7kZA594OaeA==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50e26763a4so13650366b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:54:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGX4FU8f1Qf6hn1r4drn571QOlKgrPEPAcnnCVRgaqa/a6CGK1qv0018dnQa/NHVwx5wkh8N/sKo3RnoKc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UllaPQ6AuLwxA2HKwK+waySBwgROwTZmJSFqGmr+xAUEX0Ox5
	yK2cu4IRS2KOKu8o5EOOXFkvB1CVsQCh1B+TIpS8bFgjfzdYAtgqztgasIIB/mYSUwhcVvXo1hf
	TWDnTW1uMhnTegidBfApI83FRMmUM6CQxJ6e58UUgkA==
X-Received: by 2002:a17:907:e11a:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c513aac21bemr2348559766b.18.1796316861496; Thu, 03 Dec 2026
 08:54:21 -0800 (PST)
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
 <CACePvbUcTFT0t7nTQ=-RzRQe63Ro9o=qPFwxh=RorDjBaaKRJw@mail.gmail.com> <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
In-Reply-To: <CAO9r8zMAhHU5YH71y6iEo6NoZtGMc3B8sJ02ou+xug8OMM=m-g@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:54:10 -0800
X-Gmail-Original-Message-ID: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
X-Gm-Features: Aa3M54oHIvTBl2dF4uVTfV-SMuuolSwWxmVMCJXZy_GDdb-jqCIRiTTA8FygYzQ
Message-ID: <CACePvbUE1FMvTd5Z8=fOqb7REso_GOUfj+wcMkHrdi4fZJQ85A@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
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

On Thu, Dec 3, 2026 at 8:23=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> On Wed, Dec 2, 2026 at 5:51=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote=
:
> >
> > On Wed, Dec 2, 2026 at 5:12=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> > >
> > > On Wed, Dec 2, 2026 at 10:55=E2=80=AFAM Chris Li <chrisl@kernel.org> =
wrote:
> > > I think we still need to go through the swapcache to synchronize
> > > incoming page faults on the writeback page, otherwise we could end up
> > > with 2 copies of the page, right?
> >
> > The incoming page fault is still using the current swap cache part. So
> > two page faults are fine there.  The write back is using a different
> > folio not insert into the swap cache.  However the folio being written
> > back is not visible to the process so that is fine. The page fault
> > data will load from the zswap entry into the swap cache.
>
> What happens if they race?
>
> - Zswap starts writeback, allocates a folio *not* in the swap cache
> and swaps in into it. Assuming writeback won't delete the entry from
> the xarray or free it as it does today.
Ack.

> - A page fault happens on the same page, now the page fault allocates
> a new folio in the swap cache, and decompresses the compressed page
> again into it.
Ack.

>
> Now we have two copies of the page in memory at the same time.

Ack.

> Userspace mappings point at one and zswap writeback is swapping out
> another. You can't have two folios pointing at the same swap slot, at

The folio being written back can be considered a bounce buffer
belonging to the block device side, it has nothing to do with the
upper part of swap, PTE etc.

> least not without a lot of special casing, or having the writeback
> folio just written out directly to the swapfile without getting the
> slot first. The data can also get out of sync if the mapped folio is
> written to before the writeback folio is written out.

That is the one byte refcount in the zswap entry we are discussing in
the other email. We can use some exploration to see exactly how bad
the change is; now, with LLMs doing most of the heavy lifting of
validation.

> Overall, I think it opens a large can of worms if we do not go through
> the swap cache. A lot of things can break.

Think about writing the compressed data to drive case. It is the same
set of complexity you need to deal with any way.

Chris
