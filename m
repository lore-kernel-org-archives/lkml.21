Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439601;
	b=5ALAltIA72fHsWtZsfBBBI7bwl1oAtdXhC7nCUYI/O5rLjOJgtII9JPjh5oq2cX8M4WZ
	 l/EtpdF1AJg9gG1SqhCdF9WMgD0oHj87jOvscFcvjZMS3Ajd/MVllR6Ba2DmINOSucnQt
	 HCFS+FwherTSmP0JGGO1nS1FRFB1QfNFc/bYadPHEHvM193gpYJp2CNCZQVEcCXkmiKef
	 p7+tErwwR9gP6UMzZO8l/NBuTj2gQgZdYJfKWxl0IUvmmHHTiUw+Yr2DZi9olza/Fp5A9
	 pmDOxu4lQpKdX3ev37FPIQ1sKGuJdXSoK7BnbDhAvGETNg+7v8n7T6Gt+dcNmGJsIsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439601;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N9lgHjcYJ6BPE5j531BNj4LaVkrwgT0pPgoHKaQGbFk=;
	b=1dsrkWapZQKd92XqBODtl7qSRJkwSY5CdA8gV4DeGnUlTjo/t8SETaY5I3KWhjGyF/XL
	 859Xgv/CEnXFkQc8aXzFUIt44O+guXQLo9WGYDm7SR7MnN3486iIXfiPiwn8MtIiQIk1z
	 KA4Js9qpjdlGeIPBJJLoC9GZwjL7ES9jj3V7OOzl06DBGX4iHIIhyknNdmNJQeujqbYH9
	 9AChcICNNPH4eLK7TaYKiWC7Oup4tHxvBnxW9ax8YWe7s99BhYc7RhQITlulOWMxhpVri
	 ZL8xm80gaRD1w/V+TWXJkeF8JB4lXODN8yQLGP5ClPyyBe9twzbn/dvXZHM9pq4fUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFwiz3Dy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3A8606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFwiz3Dy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D1F1F0156A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439601;
	bh=N9lgHjcYJ6BPE5j531BNj4LaVkrwgT0pPgoHKaQGbFk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DFwiz3DyxeWMDbD4xZD4gSstRAqh1OB0H7K9OoksRu4P9HyMpQzYh2eZGSq+ttanw
	 jwOmwvljj+kTwv/Rq1cENONMG7/A9ejhNw/sfi6M/VDJk+h8oohIF+psTNtIiz+LR4
	 QaAkvSkKCwBDNQvJ+SieIJBd0hlUqjVwQo1DdZ+3QhFl4OOleZwtAf3lbmgE253WbE
	 O6+kLOcGUAwwVzfSIhCy4dk5lNH8Hxjb5ac5QwdznUqU2WN7vg7cSpHfPMZmQehtrF
	 CLT+prgloj39KS5MNx5u85i04Qh6r0eJWfZ6ijVSBBC7s4g/3NNA7WCJwJWVaSDUpy
	 fAyqNMu4jMjMw==
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2612595a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfUJlXVdBYlDIi0ZwAgtHZSNAcp6CTNoTyB7+j+yfaCPU2NdIAIUXuL7Dz9mTnofmPBRa9sQrofOiOtrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaY28UM4/5unHvHJm54w4/6Vg3O2MGd76+M83q4UFHuFXOdP/1
	yyDNWsu7IOkf/TAPxrjamZdFd8HDuBXnZC1OGzfgJlXrEP0stVkUi/lG4QOXnycg6McT7hJv+l/
	v6zCE7Wxl5NyXSYPqnHlJbGBU9j5OAdY=
X-Received: by 2002:a17:907:7284:b0:c40:5ee3:8698 with SMTP id
 a640c23a62f3a-c5675154ac3mr233746066b.31.1797439599941; Wed, 16 Dec 2026
 08:46:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com>
 <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
 <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com> <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:46:25 -0800
X-Gmail-Original-Message-ID: <CAO9r8zN1EGuhX0ZemqXr1dZsZM-RMizgnJUJoQ_n_ZRfCpADkw@mail.gmail.com>
X-Gm-Features: Aa3M54oh0kvsrce6jYMLuoaq9Epvz06KlShWxEI3_bEFqjUnieqUpU1ENaG1-WM
Message-ID: <CAO9r8zN1EGuhX0ZemqXr1dZsZM-RMizgnJUJoQ_n_ZRfCpADkw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Wenchao Hao <haowenchao@xiaomi.com>, 
	Wenchao Hao <haowenchao22@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 8:36=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
> >
> > Having reviewed both patchsets, I think the following three patches
> > should go in first:
> >
> >   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
> >   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
> >   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
> >
> > Then, the remaining patches in Yosry's series:
> >
> >   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool-=
>lock
> >   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
> >   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution h=
elper
> >   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing help=
er
> >   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
> >   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
> >   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entrie=
s
> >
> > and Hongfeng's series:
> >
> >   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
> >   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> > swap_slot_free_notify()
> >   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
> >   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
> >
> > could be combined into a single series.
>
> Hi Barry, Yosry,
>
> I appreciate that. This plan works for me.
>
> I will combine the rest of Yosry's series with mine into one series, on
> top of the three zswap patches once Yosry resends them. Yosry's patches
> keep his authorship.

I don't think you need to block on those patches, the only conflict
will be in patch 10, and it should be easy to sort it out or drop it
until the zsmalloc changes land. I will probably wait for the new year
before I resend the first 3 patches.

>
> > I noticed quite a bit of overlap between Yosry's patch 8/10
> > ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> > patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
> >
> > I think Hongfeng could use Yosry's implementation, perhaps with
> > a Co-developed-by tag for Hongfeng if appropriate.
>
> Agreed. I will use Yosry's implementation for the overlapping part, and
> move the prefetch into a separate patch with its own data.
>
> > As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> > when freeing"), I think we still need more data from real-world
> > workloads. We could collect some data on Android to help decide
> > whether to keep this optimization in the series or drop it.
>
> I will collect data on Android phones and report back before deciding
> on patch 9/10.

Thanks!
