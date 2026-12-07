Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685473;
	b=QfnftZ5Xpr4CYAl1u+1Uvbecbe61QUgwmSE07UC6I/zQJ0/TKm4M2m2lgL6NQ9OXwCgs
	 03tsSoeVCpwy9slhK5Px+YC4QTaZp6ZEy/ARuCxVjyn4PZd9bsXCdqOVjGU7NnyyVqdgy
	 kEp7hnFxiP9Fcmh32QjEiDIyCGLqsOSvX7Iep7A6pAU9mHMQOWm46/fLLpuA4LOnk9Qd6
	 dNeZsD/fz5foV22hmYIMe3Yl7JRhNtbedsJjvbFOpjQmMaZlr1i/UVbGzQNNsBxH0Nw62
	 qB/gSIN6TMOULvmabT54jozl/nalDSZvnLsXmmcwkjfLbMGCb6SARtl7PRcKxDM5CRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685473;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V7T3BqjdUogHRTTeP15z7ahEvol/eOJMPzeWhEjZjpk=;
	b=a6c9M/O8iy1bSybbomU9J7dP/t+ZMMsH02klTpRLvnMxkg8eDL8doYfKoWwRRiufJhCj
	 NSCPpYsMUBFC0KYMRd8YzX3lYJK0CtorJ+LqAyip+JqzW5XlQEk4aAdFxgs3Mx96xFIF5
	 latsPEhslOZ91CmddhPmM1F6BznHJGn/ha6zyGUSVvGqdGB9gW6wk9CJK1afLbyaflqVP
	 k6ZUapZ6haJrEpJeNsX9h1gVEtYoAdopvuU9v3DrN37YNTCOEOoduLjHeHpYtPz2j5/6w
	 W9ra8tlPyS/fqP4r8Jv0JK4vzgZ3wK3SMy4zcAKdoN4BoSu/sdt9RkRJ0vp+l/UsbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtLQjPs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15256606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YtLQjPs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE39A1F00936
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685472;
	bh=V7T3BqjdUogHRTTeP15z7ahEvol/eOJMPzeWhEjZjpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YtLQjPs29M0KB85/WLL7v3lVC/vreElIHOlHXCBDKMKPEz5IibQkY2rjyFwr2e8Uw
	 xbIh2D50K68Rc1iKUoTYgWwalmZc5cNJ4+csiA9sf8Qscq2ftcn6w5p/9HWscRa1da
	 zx+xU6P8Cmc26NkLntU71k88SM3DKrhP5BfnVNcD6JB0OV+hK7KVWr7f06ZRRVJ6D3
	 +pC2lUs8S+aRwhiwtgiRCYhkmgmS2klR+j1Yn5I3smfpzYR4bqWvdyu3paaeNvcvfo
	 bN3RU9gNNcCuE1lXq98kpAdl8Kd2sPEKTUbn5TkLULKX6x1KjbNBxL2kMjkBqkleJQ
	 yXA/j3/jYq9rA==
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91ebf4cd218so36387066d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:17:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGQRm3zbyClOvQexMSQQV5IuD/S5GmB/GIJmNh1zr9zHv7whaxVtPpFm4NKG589XX+z6nVq8jtjQCzlNfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV5ZiHgVA0kKQtg0fbGbgfNv1jAYKXtvlo9A4uixdhRtvlIHY6
	GjHIXpWewOYGD+p2fskrjh6dqsz2DbrZ+GuTzES5IDjzihyrSsL9w+ZQjqsBNoLA+W0THAkXqDB
	Q2CnC6RtnLEmryRer6x5QXoGi48FFPzA=
X-Received: by 2002:a05:6214:2589:b0:921:74a1:7e1e with SMTP id
 6a1803df08f44-921e24612afmr173095646d6.31.1796685472234; Mon, 07 Dec 2026
 15:17:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 07:17:40 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wtrYRCXZHYirDA2GxrykzZD8urZ=y2T3niRsCA8J2CiA@mail.gmail.com>
X-Gm-Features: Aa3M54q9HHMKN9qrMFStMeguAB-TWDMUHEE7wlQiTMmorNz0OXXvJRYvZcI2dPI
Message-ID: <CAGsJ_4wtrYRCXZHYirDA2GxrykzZD8urZ=y2T3niRsCA8J2CiA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:13=E2=80=AFPM Ridong Chen <ridong.chen@linux.dev> =
wrote:
>
> From: Ridong Chen <chenridong@xiaomi.com>
>
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
>
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
>
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
>
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
>
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
>
>   threads    base     prefetch
>      1     180688      +1.5%
>      2     189663      +2.0%
>      4     181787      +3.2%
>      6     168018      +3.8%
>      8     146523      +6.1%
>
> On x86 (i7-13700HX), 3 rounds:
>
> 1. Single thread, toplev:
>
>                   base    prefetch
>   Memory_Bound    37.0%   35.8%
>     DRAM_Bound    14.1%   13.6%
>
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
>
>                       base      prefetch
>   L2 miss loads        9621       9151    -4.9%
>   L3 miss loads        3512       3201    -8.8%
>   stalls_l2_miss    1005849     949796    -5.6%
>   stalls_l3_miss     721517     671991    -6.9%
>   cycles            5171345    5155932    -0.3%
>
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
>
> 2. Multiple threads, perf lock contention on the lruvec lock:
>
>   threads   avg wait            max wait
>      8      17.7 -> 15.7us      76 ->  68us
>     16      52.0 -> 39.5us     200 -> 163us
>     24     116.4 -> 87.9us     332 -> 252us
>
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
>
> 3. Throughput:
>
>   threads     1      8      16      24
>             +0.6%  +1.9%  +8.4%  +15.5%
>
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>
