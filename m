Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317260;
	b=o20brfSB558hHWYyXsNtqOAk6GhZikamqsz8yZDx79HApimwJrcK1ucauWRHPnxjXWLW
	 g3QGRz0d6exYtRPwnGtzfP/cNuuiCm3DD3fkSGTuagWGk652g/TVEdbpN5XBmBoIFVBP9
	 3TQ4nIVSFNQ8o7A2CZJ7VfgtA2RFEtedpBxBdnZm6cdyfHVsPQzEeBgdLUHs6MU0FihuI
	 IcAC0iLFb2HwrjoXcd3VQzrx/x1VOfqz6KQyn4bplF8vXmHAm5BoCzGkLu0ooUD+orLYC
	 5JC4PJC+6xDMwZ+IwP/uVt3t/g1vG8tVC5SKtfmdDWQCGjg4oAfqDcX5bG8znQ7Q7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317260;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LEtJ1k7gmUmxriVkZZeac+M7gnFcCYiTtf+VoMEkuuI=;
	b=z3K+W4I2EyN9T2mydEIPQo9QTAdTA9IGmU2Uj4BjUQ4Fba7qk2Vng8nbSFJPsjrnuhNf
	 xvb67HVDFNJh/XFk/q+x4OfTiQKOWnTTanjkkt5c002KjQh1VrpgcME8qii2fD54dd3MF
	 /Sd97fuCw55GRwuYdDxEWrZA806ih/Vpqj+PfkYWM/Yki3PQApNzS9KJNKlUKvTQXNewm
	 IEDPFPX/ZS0T8/bo5OnE490Fbx7cFUQzbDil/4NqCDguvVtjRmjCeJ0D9G6W7qRHbuard
	 BFdNGm577XjPMCYHm5QkjgsGQD5DW7zp4X6CY+Z67JeNc+KDgfSZ68fLsbgVxwzxIdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8T0qMl9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36557606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8T0qMl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC3E1F0089A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317259;
	bh=LEtJ1k7gmUmxriVkZZeac+M7gnFcCYiTtf+VoMEkuuI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=W8T0qMl9ygkw3SwEpNxn7NMRQs6vOkrwYjb8xFBdnScKbXF0nZT0NAtXy143T55hX
	 vUxowwf4sRm79gdv1HfxATP/T93MBT1VxoTz5BmwzOfc1isdu++GBwXclNNB3bhqAb
	 v4CQqpppuYuosSCgFuz86KfRrE/jUtoqqYEhC8UDVTQEGxGZFelFwgV25dzjyrNVP6
	 2/IesAWhcX7klT6PsVEUWUp2Ku7Pbf206YX4leUHxAZxio9s+vf5q/vsemplzbBJzi
	 MCsOsay1hEyspojiKW+/2DcM61f0DMDUua+GFPpGZ15Nfi3ZdJroe0xZUrDzZZPKTY
	 ufPNFbfu8/DRw==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5255770bf8so53944866b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:00:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFXqW8THUVEFrQuYVpwO+oV9N/QXKBB+VqeGN99j047TP0XyTDwZlcNuTuMQf/arc1fpBmeJ3B9Z/HjvI8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DI16BRWVT+ipHBoOYkp4ITUci7S6EJPl4lSwhmY1qsAQlkC4X
	14+g0pjdG0CpyCLYOsE4c6ff83PgD1tFU08Ubb6o8n3MAcivhhTl8BT3MxFP6S0XO0UWS+bWvwO
	imdtYa80H5YVDfhEEFYViNdhnTSbiMEU=
X-Received: by 2002:a17:907:3e28:b0:c51:9b3f:454 with SMTP id
 a640c23a62f3a-c5248ff366bmr202949066b.18.1796317258616; Thu, 03 Dec 2026
 09:00:58 -0800 (PST)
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
 <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
 <CAO9r8zPkSR4jtC6g9e=SavuFSB==T8Ft2zxF+7xEs55jU==pAg@mail.gmail.com> <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
In-Reply-To: <CACePvbUJ6Dz44TOy3PR8drF4=5hYL_mQ+3jjPR=--CZO_ZVhyQ@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 09:00:46 -0800
X-Gmail-Original-Message-ID: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
X-Gm-Features: Aa3M54o79_yc4s_2oDyZe5ZCgZ6WSlQQhh0HDsLZc0LtzX6B8L8Mmi0E9RGVv1M
Message-ID: <CAO9r8zO4TgsuJZw65PWTTAz2PvRwiJ_0YGFO6Z-dgGK3_Lct8A@mail.gmail.com>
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

On Thu, Dec 3, 2026 at 8:58=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> On Thu, Dec 3, 2026 at 8:25=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
> >
> > > > Thanks for checking and raising the swapoff case, that is a good
> > > > point. I am thinking zswap writeback can just add a reference count=
 to
> > > > the swap entry for the writeback and release it when done. That
> > > > ensures the swap entry will not be freed during writeback. Then mos=
t
> > > > of the races you mention for swap entry shouldn't need special
> > > > handling.  Swap off is different, draining the page table is not go=
ing
> > > > to free those swap count own by the write back. Because swapoff is
> > > > very slow and writeback is very fast in comparison. Mark the swap
> > > > device as not in use then wait for outstanding writes to complete
> > > > before trying to unmap the swap entry, we should be good? Can you
> > > > check on that?
> > >
> > > I prototyped your approach with my favourite llm to see what it takes=
,
> > > and three things stand out:
> > >
> > > - the zswap entry has to stay until the write completes, so every
> > > writeback now holds both the compressed and the decompressed data at
> > > the same time. Since writeback is called under memory pressure, this
> > > is to me the major negative point.
> > > - struct zswap_entry needs a refcount (a racing swapin must not
> > > decompress from an entry the completion frees) which makes the struct
> > > grows from 48 to 56 bytes
> >
> > Increasing the size of zswap_entry has to have a *very* strong reason
> > behind it. 8 extra bytes is 0.2% of the uncompressed size of pages in
> > zswap. If pages compress 3x, that's an extra 0.6% memory overhead on
> > the compressed pool, which could be gigabytes of memory on a large
> > host.
>
> First of all, it is likely we don't need to bump the zswap entry size.
>
> Previously, I suggested reducing the zswap entry size -8 by indexing
> the pool handle or something similar. The idea is being pursued by
> someone else but the review got stalled. So if you want to save space
> there are other low-hanging fruit opportunities.

That was not stalled, it is already merged :)
