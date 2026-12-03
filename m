Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317084;
	b=f6hMr1UgEUaUi5mRUlHOU+awKlqzkBILuemsw7lrX7xgEe7OQn0SmIS7dvXKZJxVNpSn
	 An2tJpdEqiABGsxxgccGov9LzCWPSNd35f4wHjuysAbxJ1KYXksrcqY0QmVDGNlFVHLL8
	 DaIbMOZjGAYHqt4LZDvxvi7Urdnu0Cmj7UwKTtjGRsfG1aauqwLLAsGLcZaJ+rMVkBmFb
	 WNiiUUBWHfzWI/NwImGfS5KlATjXTBhGlgRYX4jPlKiwWQjRVvdvqs2AolzzXYbLDCK83
	 wRbUUi+oouU786LIss6FebwG+fJRKbuBi0lT9PulCx5LPRk7MRMI8oDg5PivDX0XJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317084;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fjd1E3psXY27kdV5IMjP1mI2u+uURfct+oSgxOeg8wo=;
	b=1UnvjYjv5U6pmbU7/NZ5NDy9vm43rhg6vxr7AbYLVn04IBc4X64F4sYiqOuVuLng3Sfj
	 usJWsXYDcEUxNkAmgbfGMHABfzzsJjn/o6dL7FUPZPo3iZ6kkc3vbiWz6vxy85+4yogDR
	 1c76LAFluqbdvZpxZ5QYyXAhAI9cIMyIa1u+3f2X3udeYlZcAJTDU79XZ3fjLXfw9fYIQ
	 OIo+bal5Qf5/O/6LgN+PIkDLINnZ9ldq+SBDffnQ2kouh6HqfVumeXvLKtTvp+L2NYFoc
	 5Gn9fNHsqV7bLV5lTTWyB5iE/sWQpItzZgU0HsyqDD+4oFMXgVfYAId+V+CK6IQBxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzUfNEhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA37B606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mzUfNEhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9927E1F00925
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317084;
	bh=Fjd1E3psXY27kdV5IMjP1mI2u+uURfct+oSgxOeg8wo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mzUfNEhuhGytp7orMGr5PFsbM4NJkL4Dwnvl48JHD7yr9Q329G7BYn/sOke5JHVw3
	 4cy6b48qpBqbQxwQJfO5hS4YM4de5a5JdSVCD0SyLfv7LoZfrsiqXMCiIAt6dqzrOz
	 d2dlt4+7dwrKhcVvyj6nCI5Do+MtoNhaTgPCdT9yqYpnAHeMIGD2XZuy8Wu59O8tUu
	 HwRSyIwfqavQC/3xSOqAm3BfZxuyvA0XKBfGhRMfZIDdGjnW5H5c/SOHhDmuNDwxLS
	 vGuU8Weo42ejxr0Ic1/wcvukbOq6RwZ7dtmFQcSGA2u2xdg/divLgcOpaQWAzNHLVu
	 GdWhgnzofvHGA==
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so1805621a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:58:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4evgQzO7doiVs4lJWzLhHwFsdpH5Lup1jJmeyvPpBwW7P3O/QDL0Wp1GbEfJgrs/FmExsmfKPB6OvYCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4V6jF1RV1uzoJDuSqhIHIbG3oMlPYv4RHuEOG0yUD7lzjEx7s
	SRNfp4UvsqxgwRhZJ2xbg91IBabVwZMHMIipPcTduUuKIjFmNjhDaldQVDy6UmshcDtbxpx2ERw
	3C8azkrYRoB9ezPR/A+418Jp8Fuls7DyKZ4HTshtiVg==
X-Received: by 2002:a17:907:9348:b0:c3e:2224:1b86 with SMTP id
 a640c23a62f3a-c5248f48396mr242785966b.2.1796317083547; Thu, 03 Dec 2026
 08:58:03 -0800 (PST)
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
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com> <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
In-Reply-To: <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Thu, 3 Dec 2026 08:57:51 -0800
X-Gmail-Original-Message-ID: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
X-Gm-Features: Aa3M54rXnbhj6T-PPJlkaKE5OJ3gjlmjhLhVnUWyssmrLiKIe6v3wvoRoT9q_nU
Message-ID: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 8:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> > > Thanks for checking and raising the swapoff case, that is a good
> > > point. I am thinking zswap writeback can just add a reference count t=
o
> > > the swap entry for the writeback and release it when done. That
> > > ensures the swap entry will not be freed during writeback. Then most
> > > of the races you mention for swap entry shouldn't need special
> > > handling.  Swap off is different, draining the page table is not goin=
g
> > > to free those swap count own by the write back. Because swapoff is
> > > very slow and writeback is very fast in comparison. Mark the swap
> > > device as not in use then wait for outstanding writes to complete
> > > before trying to unmap the swap entry, we should be good? Can you
> > > check on that?
> >
> > I prototyped your approach with my favourite llm to see what it takes,
> > and three things stand out:
> >
> > - the zswap entry has to stay until the write completes, so every
> > writeback now holds both the compressed and the decompressed data at
> > the same time. Since writeback is called under memory pressure, this
> > is to me the major negative point.
> > - struct zswap_entry needs a refcount (a racing swapin must not
> > decompress from an entry the completion frees) which makes the struct
> > grows from 48 to 56 bytes
>
> Increasing the size of zswap_entry has to have a *very* strong reason
> behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
> zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
> the compressed pool, which could be gigabytes of memory on a large
> host.

First of all, it is likely we don't need to bump the zswap entry size.

Previously, I suggested reducing the zswap entry size -8 by indexing
the pool handle or something similar. The idea is being pursued by
someone else but the review got stalled. So if you want to save space
there are other low-hanging fruit opportunities.

Chrus
