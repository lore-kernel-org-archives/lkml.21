Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367896;
	b=KmFmOO7KmnaKkFP2iC2bIY2isvDhOOK2qwZvM0yzVyI3qFSJEOKMp7h6qahnd5BEEZsY
	 2qX4Rku7nBLBdR65IMoGUPOAFfu/e7VGeF3+2HdrB4MVwUJlsJJprZ0aZmLWk9w6E5MYc
	 NktZECxm6j1lCnwGLjkytMwpiY7FMg3Qmr+fDpbDqbA/d/i0kMtMRbmom0yP4FMN6CRXl
	 FUfw9QlssEWSTaN1Dl/05BCsqLRaLONmXxeGcEpMxpPahjliOkVayn3Pn0P5XGGXIJHcQ
	 ntNh+2jDMb9xRETgrxW1Oko5ohfMYC4Ta3P5cjs9gwL1pD/4QGusfSWBpUTut5qIZ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367896;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xLTIgi6xAl7/a8CPPl6ocso8UItui6sFTu/DhHXXSgM=;
	b=ZhtBo1NtW7HLRcp+TBu4M6x38EFZocWQSp/RNW+o6vVKnS7Fs4rFVZltwjVpd3z+SY4+
	 UF4vEQAL1GDUB1qcQ1VFoEH3M822iWawCS9YDGwx5WkZS/8UUUFXPsFehXLmTyKDxiFdU
	 9fYCGv3JmX3g6Jk+IWOTUv7S8O56Ho51VZU6SFbkkSqDZQoMvkqPxWAd/Y3GnpA9d6BHN
	 cYt5dvrn/I0NgfKy3dtk9AyEnT+AUH1tIk4BvnuFoBBMCcHBJ5olbuJOsqp4ua0I3aSJ1
	 YcbM03/L/olSJB52osXHIelXj+wLqqQSwqt8oWhxLdsh/L8UsXlfPG4tjz96jO7i/nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSfDYqAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB1A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSfDYqAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48FF71F01565
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367896;
	bh=xLTIgi6xAl7/a8CPPl6ocso8UItui6sFTu/DhHXXSgM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CSfDYqAVkY0UzUu8DQ/ZMN9UvG2A4Ev2IOo+QV4ZFbcVlAE/eDSsSDcUZHTFQvzgH
	 f51PCc/5CSyeHnDin78bAsQsmI5TOHnaoY+UMIi3ma+A7nfGkhE9NX1OmaOSiqW53O
	 XiJST4BwcgbshiVJqFS86ijgxeoqZw31dGWfAwwLylJ9uVo1ipAyx7xAhogkRECr+t
	 aMedhVJ0IVNORW9vpiHkAVXjsAKn+kNmfnWoQp/VElEd086kDq/nTvFYgUOl5Hb7bT
	 8jVNkjgG6/Or256ljEYmRwA4pcWKGVWf2mTsVsAYCSH6wSwEyve5UGSW5QxiQNiBvl
	 +Mgc75zEWLRVg==
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7777fa8f1ccso406249137.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHztQex2MRPBBOXd1C2mH/1bRgqaGB4lp9U2Tol0sAcLWYwqZmU9RGv4wVb3pNNwENvVPGdmQIHw37OkI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiJktVR0ptlqthmy15gwn4Afk/bg47sa0yXgUm/phrpnyJYG8r
	sJ6z3vzJwnnUEoBRd42gfI2SS022oiq7sbL53vYT1oK3EAnXjx0pz2r7fZ+DsxKAGvf8iM0paHz
	lCKD9v4bwz/so1TAXP6AAKDOVc3UHJ+I=
X-Received: by 2002:a05:6102:2b98:b0:7db:1fa8:e374 with SMTP id
 ada2fe7eead31-7dbcfbad19emr551422137.0.1797367895645; Tue, 15 Dec 2026
 12:51:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
In-Reply-To: <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 16 Dec 2026 04:51:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
X-Gm-Features: Aa3M54rLjMhxvthqJcJiCpAtA29qwfTu24Kd3SATFl_HGwiDmJUpmBpgL4tQzNc
Message-ID: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
To: Yosry Ahmed <yosry@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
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

On Fri, Dec 11, 2026 at 11:55=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> On Thu, Dec 10, 2026 at 11:21=E2=80=AFPM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > Freeing swap entries is expensive when unmapping a VMA that holds many =
of
> > them. swap_range_free() already has the freed slots as one contiguous
> > range, but it notifies zram one slot at a time, and zram calls zs_free(=
)
> > for each slot. Every zs_free() takes the class lock, frees an emptied
> > zspage on its own, and updates pool->pages_allocated, and zram updates
> > its statistics per slot as well.
> >
> > This series frees a range of slots together, so the unmapping path does
> > less work.
> >
> > Patch1 adds zs_free_batch(), which frees up to ZS_FREE_BATCH_MAX (64)
> > handles in one call, frees the emptied zspages after the last class
> > lock is dropped, and updates pool->pages_allocated once.
>
> Hi Hongfeng, I have an RFC series that optimizes zswap invalidations
> that I am getting ready to send out. It does a few optimizations (also
> batching) on the zswap side, followed by something very similar to
> zs_free_batch() on the zsmalloc side. I also try to batch class lock
> holding on top. I was hoping to send it out earlier this week, but
> life happens, I will try to send it out today or early next week.
>
> I think our series can be combined. Your patches 2-4 (and any
> remaining part of 1) on top of my series would basically give you the
> zsmalloc batching as well class lock batching.
>
> If you're interested, I can send the RFC and we can go from there,
> either land them on top of one another or combine into one large
> series. WDYT?


Having reviewed both patchsets, I think the following three patches
should go in first:

  [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
  [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
  [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries

Then, the remaining patches in Yosry's series:

  [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->loc=
k
  [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
  [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helpe=
r
  [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
  [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
  [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
  [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries

and Hongfeng's series:

  [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
  [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
swap_slot_free_notify()
  [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
  [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()

could be combined into a single series.

I noticed quite a bit of overlap between Yosry's patch 8/10
("mm: zsmalloc: support batched object freeing") and Hongfeng's
patch 1/4 ("mm/zsmalloc: add zs_free_batch()").

I think Hongfeng could use Yosry's implementation, perhaps with
a Co-developed-by tag for Hongfeng if appropriate.

Hongfeng's patch also includes a prefetch optimization. If it
does provide a measurable benefit, it should be a separate patch
with its own performance data.

As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
when freeing"), I think we still need more data from real-world
workloads. We could collect some data on Android to help decide
whether to keep this optimization in the series or drop it.

Does this approach make sense to both of you, Yosry and Hongfeng?

Thanks,
Barry
