Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796445557;
	b=BVxT3zjA5Zit/4vwNcAksDKoleNTFfcHxbASNe2aTmecBjCf+hc5noKYfC/hexJ0YfhB
	 mppVABcjxGnjobtNnbkVAlGcoqqJgPxNkVewgUItkmB8OXx2QINsEqWhgUKR32Bc+DG1d
	 G7IdtG5sFWa6+KLlvaklJ3VdBb6WQsPoKVARSSX4gi25pnwAceECxEFimTrn7mwATMCY9
	 QyjLppdFHJTJdizqMD3j+tAyg1og3Ve1c6sDnnYDJ/d8v2Irp+qr9T1LNQz1l88y8xcrZ
	 YoOPY8cxDkSRVsAZ7XZzwXzt2HoqhoV5E+dlUEGULJGvW8LXSk/Md5Za1w/S3NMweDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796445557;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UQJush2NVEgGqIB4IZiDnRLAR1v29kKG4h0Io3bwQM4=;
	b=LxsQZxHr+jPpoyrRoEGac9gt1txVz8UGcfH1jG+KTEKpA9Q8CBpamYk75Y7Ci7IMW9o+
	 s/AsUjX/nmatwAg/lToKpUFyLoKmPR/PZBCAWAvPF0+XFOLkonqs1LhsYVJRPLmHnDnJG
	 PsVS5v3b4lI5S24l2YhJuy+JwRMwTm3gz7FA9+EVSQCLa50wg+WEWUDIuRG6zbWlDGjBV
	 rpYYQdPuXVXDv5x5TOsXyY4re1G2N3OuJp8K7MJgqzn8qzZA8ol40q8ZRQ/zlHoqfXPaK
	 jjpLwCvWJ9EclB7cw/EvyRpw2Cxavjh5p0zdXBmzJvxdmQX90xEKDA8yHCZ/rpYspkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nywWmkft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCE1606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nywWmkft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2301F00936
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796445556;
	bh=UQJush2NVEgGqIB4IZiDnRLAR1v29kKG4h0Io3bwQM4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nywWmkft9BQGg7qwWu3MiFqtaeePflVPZvxRG04ZK5JmPZYaYhk5cKjcui2lncd8N
	 QMYnrYWRsXm2yp9h0ukJfNMEFV7e2RrbkT6nmdo7NXjsrtWt4SzfrC61aT0BQ2Pr+H
	 hi3A261ufQwnU6fmQh1BeEHxGCmY4a0h8C/9DFyV8a7kwsp+MzLRz1HrMqLk069dX3
	 DFOwktqRf6zsYpnIwLjo0b7ZY4oNFaS2iSWS2z6QomXNlTPSlZhyjrah6iv+CHVdD/
	 jru2HiLSuWraoBe+tmw7GVfiDo/3iJHOJq4wWYa7Lty4ir6j7nuLQFXT/T7pbFoqeR
	 +P5UxVgcMCMSQ==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949657a20d7so147453285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 20:39:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMZEZBg8twXMk2Ow27DkjQm8OHZjMZMme/f7M4zSpsdtN9Br4P9g7uZjtSyG+Ixex6Z2Q9BQH7/luoTrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/96QY++rxIYnw77D/ioeqtimcCyqRj54Uyh+2TxvoRNbLHhY5K
	78fX65vl0xLd5bQI5s/rcqfQYDIpZvo18+iQQ72yAGSEkr62Z3O+MdmPNGTD/R70WA+u3YnHhTh
	TW5nnxWj+0MdDegi2PPqKMVcJdtx5/hc=
X-Received: by 2002:a05:620a:880c:b0:947:1d0a:c8b2 with SMTP id
 af79cd13be357-94a82e01369mr653099185a.45.1796445556094; Fri, 04 Dec 2026
 20:39:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205031449.319131-1-albin_yang@163.com>
In-Reply-To: <20261205031449.319131-1-albin_yang@163.com>
From: Barry Song <baohua@kernel.org>
Date: Sat, 5 Dec 2026 12:39:05 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xTKF3v2d2Cq5EXOwtBBZHF1josShYa4OG93ZJRQwCKuQ@mail.gmail.com>
X-Gm-Features: Aa3M54qVvBOXdvKsoS_svFCpYTZixUQTN4zGqEfx45fRHeTSik5XpGV1LSfSzxc
Message-ID: <CAGsJ_4xTKF3v2d2Cq5EXOwtBBZHF1josShYa4OG93ZJRQwCKuQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/swap: skip devices without SWP_PAGE_DISCARD in swap_sync_discard()
To: albin_yang@163.com
Cc: akpm@linux-foundation.org, chrisl@kernel.org, kasong@tencent.com, 
	nphamcs@gmail.com, baoquan.he@linux.dev, youngjun.park@lge.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, albinwyang@tencent.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 11:15=E2=80=AFAM <albin_yang@163.com> wrote:
>
> From: Wei Yang <albinwyang@tencent.com>
>
> swap_sync_discard() walks swap_active_head and, for every device, drops
> and re-takes the global swap_lock and does a get/put_swap_device()
> round trip.  A device without SWP_PAGE_DISCARD can never make this
> function return true, because swap_do_scheduled_discard() is only
> reached under that flag.  For such devices all of that work is pure
> overhead.
>
> Skip them without dropping swap_lock.  A skipped device cannot affect
> ret or any global state, so folio_alloc_swap() behaves identically.
> Holding the lock keeps 'next' on the list (plist_del() takes the same
> lock), so the plist_node_empty() re-check below is unnecessary here;
> visited devices still unlock/relock and re-validate as before.
> The inner check after spin_unlock() is redundant, so drop it as well.
>
> We backported the upstream swap sync-discard changes into our 6.6-based
> kernel.  LTP/stress-ng swap stress testing then drove swap 100% full
> and triggered a hung_task panic: the vmcore showed 17 of 256 CPUs
> spinning on swap_lock here, with 25 active devices and none carrying
> SWP_PAGE_DISCARD, while the mmap_read_lock holder starved on block
> tags.
>
> With swap full, each failed folio_alloc_swap() on an order-0,
> non-swapcache folio walks all N devices, costing 1+N+N+1 global
> swap_lock operations plus N get/put round trips.  The walk is over
> swap_active_head, so an empty avail list no longer lets it exit early.
> The same code is present in current mainline.
>
> Measured on v7.4-rc4, strictly paired on the same machine (26 x 256MB
> swap devices, 16 concurrent workers, 512MB MADV_PAGEOUT chunks, swap
> 100% full), unpatched vs patched:
>
>   folio_alloc_swap avg      32.745 us  ->  1.505 us   (21.8x)
>   allocations in 30s         916,734   ->  6,216,609  (6.8x)
>   per-page                   30.2 us   ->  4.0 us     (7.6x)
>   spinlock slowpath/alloc     27.1     ->  1.87       (14.5x lower)
>
> The per-allocation cost used to grow linearly with the device count
> and is now independent of it.
>
> Semantics are unchanged: swap stayed 100% full in both runs, so
> allocation outcomes were identical, and swap_do_scheduled_discard()
> had 0 hits.  A separate test with 25 no-flag devices plus one enabled
> with --discard=3Dpages confirmed that flag-bearing devices still take
> the original path: swap_do_scheduled_discard() was called once per
> folio_alloc_swap() call, with no hung tasks or regression.
>
> Fixes: f9e82f99b377 ("mm/swapfile: fix list iteration when next node is r=
emoved during discard")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Yang <albinwyang@tencent.com>
> ---
> Changes in v3:
>   - Drop the now-redundant inner SWP_PAGE_DISCARD check (Youngjun Park)
>
> v2: https://lore.kernel.org/r/20261204024446.3612318-1-albin_yang@163.com
> v1: https://lore.kernel.org/r/20261128134810.3203203-1-albin_yang@163.com
>
>  mm/swapfile.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 226230dda0aa..89abc9e09b27 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -1509,10 +1509,11 @@ static bool swap_sync_discard(void)
>         spin_lock(&swap_lock);
>  start_over:
>         plist_for_each_entry_safe(si, next, &swap_active_head, list) {
> +               if (!(si->flags & SWP_PAGE_DISCARD))
> +                       continue;
>                 spin_unlock(&swap_lock);
>                 if (get_swap_device_info(si)) {
> -                       if (si->flags & SWP_PAGE_DISCARD)
> -                               ret =3D swap_do_scheduled_discard(si);

We drop swap_lock here, so in theory, a concurrent swapoff could
clear si->flags:

SYSCALL_DEFINE1(swapoff, const char __user *, specialfile)
{
        ...
        spin_lock(&swap_lock);
        p->flags =3D 0;
        spin_unlock(&swap_lock);
        ...
}

A subsequent swapon could then reuse the same si through
alloc_swap_info(), with a different SWP_PAGE_DISCARD setting.

However, this should still be safe. Even if we end up making an
unnecessary call to swap_do_scheduled_discard(), the discard list
should be empty, and list_empty(&si->discard_clusters) should
prevent any actual discard operation.

Overall, the patch looks good to me.

Reviewed-by: Barry Song <baohua@kernel.org>

> +                       ret =3D swap_do_scheduled_discard(si);
>                         put_swap_device(si);
>                 }
>                 if (ret)
> --
> 2.43.7
>
