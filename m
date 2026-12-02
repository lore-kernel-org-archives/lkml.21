Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206906;
	b=EFrp0k29LKqctR22HYNJOeZ/q77mA/trl5TTOrVGXH2LkeEmnPLlqaPisRRyVX+InYmD
	 6e17FV8FdgiMx728wTl+W54Wql16d/2zFKcytWE7zC3IO1ymGYPEjPShQpY1C0Okbwnxu
	 BlfJxO8bqGO0o/aW5UoZB1pqQIXBs3ySis23+aI1Hk4sFj9A09NgOK6L+TjgNZNGqOfmh
	 Voq43Q0rXw7yRrQq6878onibrrsHxMD9/IyLeDy16SUNHsSisdYrQ71s/G2yx4kgseyqp
	 g337G0P/IoAdnv83GsUEi9T248IN2bWkP4K7xtJsSPasJ0aecoCHoEGc+CAsBt3FoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206906;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AphkYdvHoiNnblcq/+1zaMEasQO8iIR2eysboXM2kBs=;
	b=u94S2vXxKFimO11Z95MNmC9yyhkLpDKuEbd7VfQfyrE3RrJSXnmsYvfyMj//TCXvsiuY
	 QuFMSUJ/uEtE/YE+YSuQqf6eEYI8UfJx3hZUYZAuduOBcJqMUgu3MR11FmGHDpq79K8Ww
	 itB7fokGkNY7rswmNUongTQ5uFg0emagoWxFyUoWnpsJ7lec1Jzhd6S9H1/4REDydPC4y
	 d/O1WhyK3fojWieMex7hgcPO16FdUG2RsVreivHj4GStBchuOI8yimBUWYNLUyeqvp7PS
	 FuUGqwxXlU/1ZNbOlchuDUfBtx/mxOV1buJNHjbA3VMCUNxChslAPIzy1MNsq9aJD1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPGfNg7U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8CC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPGfNg7U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570891F00924
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206906;
	bh=AphkYdvHoiNnblcq/+1zaMEasQO8iIR2eysboXM2kBs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OPGfNg7UnKyzIesS8iuTyWpvq2D93+xJibHqF8+LJCDZHQPnLhm6jy+dtAgcIl5nU
	 6sassiXGTzi5ZJkdkhiHE7M9xo1NuwS4dfEEIbyKAz57z/VevaqKvt0/MV8aL+u841
	 tJVbiS97V67bPaUkn0SAOxrxnhjNTJPESjPzM5C8w43y+zLa78S1iGRAvzgRePhFA4
	 aeK0ZmK+iuxfsPja9Q+HJfxooGjyWinLSWhZq5kwLDavMuVZY5B8hbME9/4xM5xEfN
	 s1OsScODpegElpM3ToW2Ow/5OZSlfiALHKsr6HuxbOsrHMOAjfFfx3Vn8hrPZkyu3E
	 5SS/IjqFaIUbg==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94961d90b79so1269217985a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:21:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5X/QQUW2KkLw2m7yJn89qWnFEiUIh0XNvePg3sWnZm2sCmqH6z4NLS/QaDgO8fYnTI9gf7d3PIdWt3Vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G/+HTIIp0WqpveROUjBOfDYizmZMM9B8C9a+FgzTnVZ8xJERS
	KHrsJE4XyE7pLvizp//dvaF6IqPc1JUUtl2hy9m7wbM8IycIGyrj4aP+9uO1SAC7D6mOtE2RhHm
	YScYCxh8u1BK2KpugSUdywCHlFouEoXw=
X-Received: by 2002:a05:620a:1996:b0:949:4a96:aec7 with SMTP id
 af79cd13be357-949ba95e8ffmr6908062685a.28.1796206905661; Wed, 02 Dec 2026
 02:21:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com> <aw_SotsMY3wHiNcQ@google.com>
In-Reply-To: <aw_SotsMY3wHiNcQ@google.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 18:21:34 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
X-Gm-Features: Aa3M54pCUs06LZMufkLL8on8pGboJ2Xg-AvXjXg17hzCR0YF9a-K5h00WDyYyvg
Message-ID: <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:14=E2=80=AFPM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> On (26/12/02 15:04), Barry Song wrote:
> > > zsmalloc registers a shrinker to run automatic pool compaction under
> > > memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> > > ignores sc->nr_to_scan and compacts every size class, taking
> > > write_lock(&pool->lock) and per-class locks (dropping them only when =
a
> > > destination zspage fills or pool->lock is contended).  During active
> > > memory pressure, swap-out allocates concurrently from the same size
> > > classes, so physical pages freed by mid-swap compaction are immediate=
ly
> > > reallocated.  Incoming swap-out refills free slots on its own, while
> > > shrinker compaction contends with page faults and swap-out.
> > >
> > > In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> > > 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> > > QEMU shows that removing the shrinker eliminates mid-swap compaction
> > > churn without increasing active pool memory usage for either zram or
> > > zswap, and cuts zswap page-fault latency under active swap-out:
> > >
> > > ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-ou=
t):
> > >
> > >                                        Before      After
> > >   Pages compacted mid-swap              2,218          0
> > >   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
> > >   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> > >
> > > ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> > >
> > >                                        Before      After
> > >   Active swap-out pool size           95.9 MB    95.1 MB
> > >   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
> > >   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> > >
> > > For zram, userspace can still trigger compaction explicitly via
> > > /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> > > pages_compacted now reflects manual compaction only.  For zswap, the
> > > shrinker only reduced pool size after new swap-outs stopped; as
> > > discussed on the RFC thread, reclaim-time compaction hurts active fau=
lt
> > > latency without reducing active pool size, and any proactive compacti=
on
> > > interface for zswap can be evaluated separately.
> >
> > Hi Chris, Xueyuan and all,
> >
> > Thanks for the patch and the report. Just curious, do we need
> > userspace-triggered proactive compaction
>
> Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
> in the future (removing zram device attributes is a bit difficult,
> we usually give around 3-5 years of deprecation cooldown period
> before removal.)

Hi Sergey,

Thanks for your reply. Sorry, I might not have expressed my question
clearly. Here is what I meant:

We used to have automatic compaction through the shrinker. Now that
we have removed it, do we still expect compaction to be triggered,
either automatically or manually by writing to the zram sysfs
attribute?

I know the changelog already says:

" Testing on ARM64 QEMU shows that removing the shrinker eliminates
 mid-swap compaction churn without increasing active pool memory
 usage for either zram or zswap."

But what about periods when swap-out is not active? Would compaction
still be beneficial in those cases?

Thanks,
Barry
