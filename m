Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143995;
	b=faD2fJa3IaicziuA7DmVx9yionWqUmTYS1GzaiD4fm2rlJhndnYtcXGFaAe0bitm566D
	 pSZdNTldCaYS1EbHIgRBMk68MKSxM4deY6K59zGoh3pk9rhtUGtq5zf+5sndXQuP4BZV/
	 NNIZnzHOjfr4adXv1HLyH0t+L8Zj/+aQE/dhLIgkPEHUZA3l3RlOK18JEj7oPyLhzDi9w
	 Pdmejznx3S+2tIwepeUhBjyATkpZhVIJEiqjAUMGc9gZwAmC5g1UMPvKhJmavXQ2PUAHp
	 iKmqaal38Px2yMfvC6oQhuz2jxeLul/VN9r/4hEH8KRm7f1CrIaaaZjr5s0gTdMxGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143995;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8tjlMQ617/F3nwJVujRyRsetgiuT0FvtiliKbmtGt1Y=;
	b=4H5loossubVqA0Q9jbtOBXMkSGXtV6CsfM4YOvgNYChCCBkFekccYLNY4+L2uZI7f1Zs
	 cP20JSf2yQ+KtWwVx5/lxLcDdv7gJD1A+bvol3CldHz3ynlY7kJ8FYEJnaHp9hFH58Jaj
	 B0P7U9XuQ+qhvu4rVt9p659vOyKud3IZL/Zf8KXN5sTcfNPvr8A48FFmAAf37kJEPqWCn
	 pt8X1cNGF0ZsnammK66yMDfnZa2QquRViC9/Nqwbpz4FkmaSxm97A8o2jgWsgSC26ia7G
	 T7KrBbccNzRIW6lrEbahWoPZKdrZSUlxoGDraY66W5ynSeSxresixjMrof5pKbQ1lYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoOeAS14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4807E606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoOeAS14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3661F00927
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796143994;
	bh=8tjlMQ617/F3nwJVujRyRsetgiuT0FvtiliKbmtGt1Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CoOeAS144Nfz0iCRYEbf76LBeKW/iHZILzPzKa0CkjAXVGbfg8QFVEbZuSEP4ZIIG
	 //cIZF3OvX0/QHRnZVimykMWY4swn5swcEBUhbrn534xTSfYKLygIaOFNJsvL6cxRf
	 8bLQ9hovCb7s0NUGAWS4uJO9+/P82/3g8Ci2owM4wOd+3RLOoNtCP8yQ5dxKegg0rv
	 Pt56JGIy4PwNnBzRXGPBCzpg6/8RGARHVAE2Qk1b8JQt3Q0hgyn0JHRkNZS6IqJ9/C
	 h3utiP2T9fKPVyvrTx7jbEShTxXNLsXH4dhH1Flo2knjsV/eIR/8q9NndrVQrjgLAi
	 0J4Mc8f81oWGg==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4395d31228so2088382966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:53:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEYo8A9W8H/m7Qx8XY9XjBDu7hSjNz6VSE4viLu6p8FGfwfLfMHVeagwRZ3JHpwUCL1zXR6fc9q6qpsuaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z98QzHCbPIDtP+N/AK9a63u1Xc0tr/bgwrQmmXwBD95myI14K65
	5+e1F6UsG0ZnGXfDdTHYznKAlwIsM+V8Ja9P+KNzhNL2b4Z6lS8BtxPA/J06rpBQC/UsySf0Ut6
	t45LreEUBdciBkSdt4XFIgE9FaJ6luu4=
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2449017966b.37.1796143993750; Tue, 01 Dec 2026
 08:53:13 -0800 (PST)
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
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 08:53:02 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOgAGu+HYEmZWyC9v6_-=4QMxc3rmevEBZPGHuT9encTA@mail.gmail.com>
X-Gm-Features: Aa3M54pxy70Ls18GrJkRO9apGA5qh8UiwDu9CkvZ0WcxAGg8mDaobIlGZwfHau8
Message-ID: <CAO9r8zOgAGu+HYEmZWyC9v6_-=4QMxc3rmevEBZPGHuT9encTA@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:02=E2=80=AFAM Chris Wiseman <chriswiseman@google.c=
om> wrote:
>
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
>
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
>
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
>
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
>
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
>
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
>
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
>
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
>
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
>
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
>
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>

Acked-by: Yosry Ahmed <yosry@kernel.org>
