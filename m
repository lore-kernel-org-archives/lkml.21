Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288677;
	b=CTkHj5L4aVnBWvU7QF9l2D/C+8NjP775WB1RTIF47S4ZtMAGo8lo1xuxqUPZxS5OQ5CC
	 h7fQs5IKbzLsRffhqhTrofg6bofWIQE+uYH3dnl0Ie6iLBFZM7lWlWuaAgI2gClPa12T4
	 XYJRshC8Gnwm/vqfKyA4gNaMWMg0atSEdZVyOesc30ol67BebjKtlS12m4eCuvtyMFTQA
	 sY2ZbEQSXPNoEh1iARWvOtTtxWSSZzsc78aYUq3mmNXt/X5X7aOPa+G/OrUjwZrILbqvB
	 Rj+sbYMHyyRto2z9hFw9OF0QfFEY/fWIloh5uL8F18DxuqaTXbVmzNPGwytrnyqcEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288677;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kI6Hz0bbvex2mN4X1A0i1BOnbf/DgRwh0LqPNefRxSM=;
	b=t7HPaZHsTBx5VuvIa9eI6Z5Y8ZYNRlXl9dxsL4ksHORypqWKfT3LXlU8crEbzbItZKy7
	 xj8lYFCcCyEjip4L2HYhpMpr73uvdr5PEEvj7xL9eKpNPnymYX50e9hRwIbSuEJRNMd5f
	 dz+l3pYb7K0IQ8Zvcng5M9Pdw0jgA1DD3iG6TJHQjr0YDB0DuipNsRT/hYhhi8i9drCvy
	 d0CQD7GLvdYMQpBJPNvo14JNAPNXkp5ZTXRLJWjzdTKZx7k0WJWCQKZUC//bi/bWhNed8
	 tSNV6QekXerRX1oIsuAkEZakhmGhtq4vwhqF2X1ykBMPvBfk1OnaoqcAFtVnuUR7Y9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHrFvHcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCEA606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHrFvHcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18EF41F0156E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288677;
	bh=kI6Hz0bbvex2mN4X1A0i1BOnbf/DgRwh0LqPNefRxSM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BHrFvHcTDt6N0xIPwFzfKLNWVNTAigmeM+odny7BEngRu808f/c1MUr6gEA9RyDqM
	 +S5tE8pymUToQ+Qjbh3Eg9Fg6jWFxUk1qpU+PitrCTRvk4+s65Qxn2OEgKPLL+sCl2
	 cz+K6euixgNotpakgaT89qqLEsS3zgjeUQ/1iYOh9ej5eklzx6IoB8ld8zOrse+Rsg
	 bVtDxGLyWFEMgcoXHBxBn5oT50WUwknzcbZsLaThSeznO6d1GV8ThlrlWCrIbm/GeB
	 grXncHs1PD3mU/VqtO6kKSuamzTRW4lrwCjOUSjCPtLDBuwmVqFqvZreMBfwjpfSN4
	 4TWWlsbjC9k5Q==
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94960131b30so15110885a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:51:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlIUIgsUyme9CPfo+fBU7RWv2WGlxIWn2RAtuSoy4WMKr+MBcn/x+vY8ChgrTaURB4h7znQU6MSns9qr8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cTjlnETCX88JoD+QQ2csoMQRz9o1G4KNB/dIFb3ujdxpueZSo
	T47y1nm8oYeO7eTztxi11ylwWOuVikL0lAweOpAeNh1JclKZU1wt+9da6YAQm0+HiMClgUuGgFe
	+g9tIhamY3f3+eL3KBMpDWB5/mHYuKOw=
X-Received: by 2002:a05:620a:3912:b0:949:615d:c79e with SMTP id
 af79cd13be357-94b00382c29mr1661533085a.53.1797288676446; Mon, 14 Dec 2026
 14:51:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
In-Reply-To: <20261211163954.2782889-10-yosry@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Tue, 15 Dec 2026 06:51:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
X-Gm-Features: Aa3M54pzeN1o2sDzgco3GahwOhe5pUoy0GHDhNWCae8wgg61wc4XADNIxNujZOA
Message-ID: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:40=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> Currently, zs_free() acquires and releases class->lock for every handle
> in the batch, even when multiple handles belong to the same size class.
>
> Group handles by size class in zs_free() so handles sharing a class are
> freed under a single class->lock acquisition:
>
> 1. Resolve each allocated handle's class index into a local array under
>    a single zs_class_lookup_lock() / zs_class_lookup_unlock() scope.
> 2. Sort the array by class index unless it is already non-decreasing.
> 3. Walk contiguous runs of the same class index, acquiring class->lock
>    once per run and freeing each handle via zs_free_obj_locked().
>
> When freeing a single handle, call __zs_free() directly with a single
> item. Otherwise, process chunks of ZS_FREE_BATCH_MAX (32) via a new
> helper, __zs_free_many(). Mark __zs_free_many() noinline so the 128-byte
> batch buffer is kept off the single-handle stack frame, avoiding
> unnecessary stack usage and regressions from zero-initializing the
> buffer (e.g. under CONFIG_INIT_STACK_ALL_ZERO), and is popped before
> __free_zspage_lockless() calls into the page allocator.
>
> Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
> VM (2 MiB THP, zstd), comparing against batched zs_free() without
> size-class lock batching:
>
> - 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
>   variant placing each process in a separate memcg:
>   - shared memcg:
>     - 1 proc wall time: +8.5% (13.39 -> 14.53 ms)
>     - 16 procs wall time: -10.0% (109.23 -> 98.28 ms)
>     - 16 procs sys time: -15.6% (1441.6 -> 1216.8 ms)
>     - 32 procs wall time: -8.4% (207.34 -> 189.92 ms)
>     - 32 procs sys time: -10.8% (5921.0 -> 5282.3 ms)
>     - 48 procs wall time: -3.8% (301.45 -> 290.00 ms)
>     - 48 procs sys time: -4.2% (13422.4 -> 12859.5 ms)
>   - per-process memcgs:
>     - 1 proc wall time: +8.5% (14.77 -> 16.03 ms)
>     - 16 procs wall time: -19.6% (80.41 -> 64.66 ms)
>     - 16 procs sys time: -31.4% (1116.7 -> 766.0 ms)
>     - 32 procs wall time: -34.9% (152.81 -> 99.51 ms)
>     - 32 procs sys time: -44.9% (4511.9 -> 2487.5 ms)
>     - 48 procs wall time: -37.8% (226.28 -> 140.84 ms)
>     - 48 procs sys time: -44.9% (10178.5 -> 5610.1 ms)
>
> - vm-scalability usemem with the Silesia corpus [2] (shared memcg):
>   - free time: -3.4% (1.33 -> 1.28 s)
>   - sys time: -0.4% (471.3 -> 469.7 s)
>   - wall time: -0.3% (28.63 -> 28.54 s)
>
> - 30-process vm-scalability usemem [3] (10 GiB/proc, shared memcg):
>   - free time: -86.9% (20.34 -> 2.66 s)
>   - sys time: -31.7% (1637.5 -> 1118.0 s)
>   - wall time: -25.8% (68.67 -> 50.98 s)
>
> On an uncontended single process with 16 interleaved size classes,
> sorting adds +8.5% overhead, trading part of the single-process batched
> zspage freeing gain for the multi-process contention wins above. Write
> throughput in both usemem variants is unchanged (usemem only measures
> throughput during the write phase, before munmap).
>
> [1] https://lore.kernel.org/linux-mm/20261016120927.3191690-1-hongfengche=
n@xiaomi.com/
> [2] https://lore.kernel.org/linux-mm/CACpmpofN-JfCgJtW9D0wNu0_pL1pRWGfNph=
UQnE9Bse-P5tHpQ@mail.gmail.com/
> [3] https://git.kernel.org/pub/scm/linux/kernel/git/wfg/vm-scalability.gi=
t
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>


Hi Yosry,

Hongfeng and I actually discussed this approach offline quite a few
times, but eventually gave up on it. The benefit could be highly
dependent on the actual distribution of size classes.

In practice, we can have more than 250 size classes, and I'm not sure
how often we would have meaningful opportunities for batching. If
the objects in a batch are spread across many different size classes,
we might end up hurting performance due to the sorting overhead.

Besides the approach you've implemented here, we also discussed a
mechanism similar to the lock batching we do in the LRU code:

/* Don't lock again iff folio's lruvec locked */
static inline void folio_lruvec_relock_irqsave(const struct folio *folio,
struct lruvec **lruvecp, unsigned long *flags)
{
      if (*lruvecp) {
            if (folio_matches_lruvec(folio, *lruvecp))
                 return;

       lruvec_unlock_irqrestore(*lruvecp, *flags);
      }

      *lruvecp =3D folio_lruvec_lock_irqsave(folio, flags);
}

But I wasn't convinced that this would be worthwhile either. For
LRU batching, we tend to have good locality, so consecutive folios
in a batch are likely to belong to the same lruvec. For zsmalloc
objects, however, we don't have much empirical evidence that
consecutive objects tend to belong to the same size class.

That said, I'd be happy to see performance data from real-world
workloads demonstrating the benefits of this optimization.

It would be interesting to see how many distinct size classes we
typically have in a batch of 32 objects in real-world workloads.

> ---
>  mm/zsmalloc.c | 128 +++++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 105 insertions(+), 23 deletions(-)
>

Thanks,
Barry
