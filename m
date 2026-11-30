Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057447;
	b=sgY8CWk4iJrN8Px0D+cmBU+PhMIZLlkpLZX4SW5VhUwIq3CEZyGwTMw4hS+waywXJDBp
	 PKCkmzbXmOs2WZgul1okSKrwn3eFOSbbhL2lvzuOAhdiXJWJMZ9CqIoRjwGPWkcc+u3jZ
	 huHScv5FFJ9Mlm/UTGVA6KOIqyiZvDpdgG58fgpqm8KiFu4C7w2HCnVhf8R5SsZnmy5TG
	 CmmJRYCseWx07nSB/1cYawjdbYoTVlKyvL/tgu0q4nJvKNfPeRElrkZGwk7b4VW6C1b3O
	 YBbKYnD6L/D/kyDUAsi2FscaP1dDiaXmk9GvTsIyFUlCjDmGso9+NlK4dttUaJGFmTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057447;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=15QQggIvgdDTwea2J8ceyAnYiEEpixY2xHNyKvO6X24=;
	b=sr2pkDZlFg+Cr1RTWRj+vHeG3MFd8SKzvtR3azI+iyk74o9wpuMMX9APeJjxB6iz6aOr
	 3yDdtQM13g4xrNNbZUonzlsVts8llHW1iPmFuUfxKXs3UIEvnD0kGsncnlxgC+5iLE1ys
	 sHmOw8PMXHDjvS5mPFD8k5ckcwHcTqimCoLapJL/BOpIa9l+tmSKytYFJYDtxKyFrMq5A
	 mVht2qNwrAkumGW3v0kjhZnO7a+rej1/i+Xx2+v/MJGjjcr4qUFmMAes0QTypa6dAzu2/
	 jLM3dJGyWjXsEOFT8BK4/n9Yv5nMLSt3LOl155h70gf+i+PcsLVonEZWvqTGjpGgfsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arWkF4H2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83141606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arWkF4H2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 587A21F008A0
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057447;
	bh=15QQggIvgdDTwea2J8ceyAnYiEEpixY2xHNyKvO6X24=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=arWkF4H2wZqNbXfqdbj2Oq4/68ho9gCmAxTt87wA6X8+jZClMber8ogo6XM5x5eUX
	 th62SkfMm/HoJQ1GHMnve4JyzsXfRj5jGp5VYgW+nbNkWIS8kIM5FzUFvMD6c9Rw3F
	 PHBMNQ0jKhqEeEgurLkpdkF/tA4Bl9EEHI2sU7fROjvvBXRz/d4JGzrUeJSnX1qUin
	 /UPfg/JPKIg5MiYUWyNTeTjzsa6W02ky1w/VitP0i8i6c28FfVnKAARtlz+EcnsCmM
	 8IIpr1HydM6doe6SY5tDApQvpgV656OJm3QbBKJLduxjmqZtc5JPltkhbalVIq0gPy
	 7fDCj51lV+Hhw==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c506a231b88so1416877166b.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:50:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9VRJls0n1Lac+ZQtNMrtwpBtMOtrbwlBZEprDMGUZDsOjJ+vZkAwUa2LuE8r4bMfeJdSQ/n8AdckWcqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mmvJROGk82JVpRuqw5fLXxjgprBkTJl+oKS2CEXlx01yM3GLQ
	ZWV5diKBYEeMpiSpytcyShN2KWloVCPLkKqu/AiPc2iPBh/Y1JMOk4iHTEJRrPpjyQf94E7dZJm
	7FX6CltDdL4HpUFEpVEGAQURCb8p0kKJNEuS/o5JK2A==
X-Received: by 2002:a17:907:d48c:b0:c51:bcdc:15ba with SMTP id
 a640c23a62f3a-c51bcdc16d2mr1262173466b.43.1796057445906; Mon, 30 Nov 2026
 08:50:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795439990.git.lianux.mm@gmail.com>
In-Reply-To: <cover.1795439990.git.lianux.mm@gmail.com>
From: Chris Li <chrisl@kernel.org>
Date: Mon, 30 Nov 2026 08:50:32 -0800
X-Gmail-Original-Message-ID: <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
X-Gm-Features: Aa3M54oNS48_BVFhhO_-p3AQeUJFV6wGyMJ4CwvAFZZTRDS2vBSy9Mzz6I0jojg
Message-ID: <CACePvbUV+EDwwmjeER3AHrr=CgdFiGd-hRyqNqKr-MUp4VR5Uw@mail.gmail.com>
Subject: Re: [PATCH v5 00/19] mm/swap: introduce priority queues for swap
 device allocation
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Kairui Song <kasong@tencent.com>, Jihan LIN <linjh22s@gmail.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Thomas Gleixner <tglx@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 6:16=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi all,
>
> This is v5 of Kairui Song's swap priority queue series. Today, choosing
> among swap devices of equal priority means rotating a shared plist.
> With this series, each CPU advances its own position in a ring of
> equal-priority devices. The allocator selects a device before looking for
> slots on it. This keeps the existing global swap priorities and does not
> add a tier ABI or a per-memcg device-selection policy. Memcg swap
> accounting and limits are unchanged.

Here is my reading of it:

The core design implements a read-only swap queue structure, where
each queue contains an array of devices sharing the same priority
level. The rotation mechanism is tracked via a per-CPU iteration
structure off the swap queue, effectively serving as an index. This
design separates the data structure into a static, read-only component
and a dynamic component=E2=80=94the per-CPU index=E2=80=94which is updated
independently during rotation without modifying the read-only swap
queue itself.

Updating the read-only swap queue is expensive, requiring the write
lock during swap on/off. Otherwise for reading only take the rwsem for
the read lock. That is the common case because swap on/off is rare and
slow.

The idea is brilliant. I think that is a direction we should follow.
The implementation I have two complains:
1) A bit complex, the two level structure queue first then ring with
array of devices.
2) The dynamic allocation of the swap queue and the array of devices
creates a lot of code.

While I agree that the design is a significant step in the right
direction, I have concerns regarding the current implementation's
complexity, specifically the two-level structure (a queue of rings
containing arrays of devices) and the complexity introduced by dynamic
memory allocation for these structures.

I propose a flattened approach that might simplify the implementation:

1. Replace the two-level structure with a single, statically
allocated, priority-sorted array of swap devices.
2. Introduce a secondary static array that maps each priority level to
the index of the first device within the sorted device array.
3. Keep the per-CPU spinning index. Each device can include a pointer
or index back to its corresponding entry in the priority array.

Under this model, the device mask logic remains the same but operates
directly on the flattened array. During allocation, the system would
identify the first available device; if the device shares a priority
with others, it would use the per-CPU iteration index to locate the
current position and scan accordingly. This avoids the overhead of
dynamic structure management while keeping the spinning mechanism as
an optional step only when shared priorities are involved.

This structure seems much easier to manipulate and maintain. It should
be faster as well because the mask bit array can fit into one cache
line. Would you be open to exploring this alternative?

I can spend some time discussing this with you offline.

Chris

>
> Thanks to Kairui and Kunwu Chan for reviewing v4. I'm dropping the RFC
> tag and submitting the series for review.
>
> Changes since v4:
>
> - Rebased onto mm-unstable at 7d1a16abe4cc (7.4-rc3), retaining the
>   upstream swap size reporting fix in swap_show() and swapon().
> - Following Kairui's review, renamed swap_ring_iterator to
>   swap_queue_reader_head and ring_only to no_fallback. A large folio
>   can still try other devices of the same priority after an allocation
>   failure, but not a lower priority.
> - Following Kunwu's review, retained READ_ONCE() in the availability
>   check, removed a misleading comment about slot reuse, and made both
>   /proc/swaps iterators check the published swap_file under the read
>   lock.
> - Split the off-list bit fix into patch 10, before the queue conversion.
>   The plist allocator also needs to mask that bit when checking whether
>   a swap device is full.
> - Revised patch 04 to distinguish all allocated descriptors from
>   writable devices. drain_mmlist() needs only the usage count and no
>   longer reads the flags. si_swapinfo() takes one flags snapshot when
>   accounting for devices being taken offline. I have not carried the
>   previous Reviewed-by on that patch.
>
> Testing:
>
> I ran Kairui's benchmarks on the 7.4-rc3 base (7d1a16abe4cc) before and
> after applying the then-current v5 patches.
>
> On one x86-64 host, both kernels built the same source (4dbe24720eb3)
> with make -j96 and eight 8-GiB ZRAM devices. Each build used a fresh
> output directory. The BRD test used twelve 8-GiB RAM disks, a 24-GiB
> memcg limit and one invocation per kernel:
>
>   usemem --init-time -O -y -x -n 32 1536M
>
> Times are in seconds (means for kbuild).
>
>   Workload        Runs/kernel   SYS: Before -> After      Wall: Before ->=
 After
>   kbuild, 2 GiB        12       4193.23 -> 4271.06        167.80 -> 168.8=
0
>   kbuild, 3 GiB        12       2257.60 -> 2299.63        136.29 -> 136.7=
7
>   12-BRD                1        141.16 ->  131.44          6.61 ->   6.3=
2
>
> Both kbuild cases used 1.86% more system CPU time; elapsed time rose by
> 0.60% and 0.35%, respectively. In the single BRD run, throughput
> (48 GiB mapped divided by elapsed time) rose from 7436 to 7777 MiB/s
> (+4.59%). There was one boot per kernel and the baseline ran first.
> The BRD result alone does not establish a repeatable speedup.
>
> v4:
> https://lore.kernel.org/all/cover.1794666741.git.lianux.mm@gmail.com/
> v1 and original test method:
> https://lore.kernel.org/all/20260714-swap-pcp-priq-v1-0-de9b164ed419@tenc=
ent.com/
> Related swap tier work:
> https://lore.kernel.org/all/20260916183437.2946306-1-youngjun.park@lge.co=
m/
>
> Best regards,
> Lian Wang
>
> ---
>
> Kairui Song (12):
>   mm/swap: remove unused parameter for reading swap header
>   mm/swap: clean up hibernation error handling
>   mm/swap: cleanup and document swap device availability flag usage
>   mm/swap: introduce swap device iteration helper
>   mm/swap: change the swapon lock into a percpu rwsem
>   mm/swap: serialize swap publication before removing swapon mutex
>   mm/swap: consolidate swap inuse accounting helpers
>   mm/swap: add priority queue for swap device allocation
>   mm/swap: remove available list
>   mm/swap: bound synchronous discard outside the allocation reader
>   mm/swap: drop swap active plist
>   lib/plist.c: remove requeue function
>
> Lian Wang (6):
>   mm/swap: avoid direct reclaim when populating swap cluster metadata
>   mm/swap: mask the off-list bit when checking whether swap is full
>   mm/swap: reuse per-CPU queue readers across priority changes
>   mm/swap: advance the global queue cursor directly between priority
>     rings
>   mm/swap: skip reader rotation for single-device priority rings
>   mm/swap: redistribute queue readers after membership changes
>
> Youngjun Park (1):
>   mm/swap: change back to use each swap device's percpu cluster
>
>  include/linux/plist.h |    2 -
>  include/linux/swap.h  |   45 +-
>  lib/plist.c           |   71 --
>  mm/swap.h             |   12 +-
>  mm/swapfile.c         | 1446 ++++++++++++++++++++++++++---------------
>  5 files changed, 963 insertions(+), 613 deletions(-)
>
>
> base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
