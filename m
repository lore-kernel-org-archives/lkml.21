Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399437;
	b=lU5YIZkQjDkMXYigVtYnKgzXvLG9weFieRC8VACS0eMKK2GBOVYDBRNJZcVCPXVBlKZ7
	 qq4IN97uPooYophMjK+yxck0jLppfoYV0+2ZvgYNbXp7jvkZpyD2/q1Ad7P5j+LO+gRfW
	 hOOdvkfOiG1Ec7xbC0gfbeMcA5Bib+T4vi9Gwsjx4L3Lv0/wWgssTWYNqDIB2j2i8lB8b
	 nDpZP6gApJyFjsI0u/o/ZEBkHNtruanBQzjeox0M4rvegHWVAFYrDG1hKZuqHJ7ZvRNtD
	 2+IK5aKrv+qOzpOxthCox8Y1mcbi4FD39fpDjFS9kilQOMlQCEGNxwk+KuR7hF6nKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399437;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IKwJijNtxw3pEha+5CDvFNEvJ25gnPaHhdzZ9bpZQas=;
	b=Sg1Z07wsAEWf/fkvUh55gpxPA41Pc386aCfBppM4JC33cWngyFKLRQZDu3jUBYiVkfBW
	 acxcIjCIojKmw89njCzdhO8dneeuB+emazVfTM5K4DR4VjBWefrawdB6gloPQSs9U48WK
	 3VO0qIbBOHPqJJ6nOQ3+zVZzw+HRMzeLFpj1OwpZMQlOB7d6IuC2s7y3BBtEGXnaOmx5R
	 jTA7r21+gAYZflKIxpM8zZu7PQU6pagVQTZub1/FTU/67CJ8xCcCheEspxpXYgvL0WQpR
	 /33fD3wVU+mCvi6o8TwUCP+orsRzSOZyKgEe0mjADl/ClMO5a/LRTGNSNG2fVgLWSNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5BU6Doi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED470606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5BU6Doi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F891F00AE9
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798399436;
	bh=IKwJijNtxw3pEha+5CDvFNEvJ25gnPaHhdzZ9bpZQas=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X5BU6DoiDHP91t3+3fKs29mqIqr4p9rmjqzAp30SK+9aLnmKrxMsD43UCnzLRhYbQ
	 tJiV47Y8DPfJdJQ1WbnlwNjA3d78fmBwxDwUTLTtu7B28yEjf0yYaVDsCfrgYvJmxT
	 wOB+/Tm5jXZPjBmdWBnmED0k/1yzg+GSYN/h0cQ4ri7MOpbNdIYBW8kK/zNkqzHH6e
	 q8unjWSl+aDcNlqcqyguwK8DpOPYdHxgWaFKftRP8maMFx8FQP4x9kjuaRF3LPoigr
	 vCkAQLB50GNPxk0yC5t4VYMZafo55YatPyeJMewLHyhbJSq9CtNnjwuRQw7aAUIbA/
	 BmtuFH15NhOVQ==
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95157d59e0cso528599485a.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:23:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH+M1HsUL6yvJiWCZiBUwraG7lmL3RH13COjP7wWFE9uiShMezMRRe+/85otL7gfP0Qr3rngXi71TJqA3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRJc1vmQGBsJrokJ2u5EOJPFyhl0fp99Pqo64On/wvTsS/NNGO
	Pp6itC+g7RJQX5FhMTLqzWNGzp6L44cbMjIYvG1z9fcHFiX7m3IZcF1HlP7JCxk86RdI09bMT9j
	Ww2tamRRnR0KDy8yoii7jLFEuTwS6xsI=
X-Received: by 2002:a05:620a:28c8:b0:94c:ab02:5af0 with SMTP id
 af79cd13be357-9562be12260mr3338731885a.49.1798399435686; Sun, 27 Dec 2026
 11:23:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261227101357.990838-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 28 Dec 2026 03:23:44 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
X-Gm-Features: Aa3M54qbnFspE1o9dZTBG5DnZYmvjcxtSipKQ9jI_x6GsZltCIDTgjWbFoLyAkg
Message-ID: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ridong Chen <ridong.chen@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:14=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
> tail") restores tail placement for folios that may have missed
> folio_rotate_reclaimable() while isolated: when do_rotate is set,
> move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
> unmapped, clean, not under writeback, unreferenced, and has no
> unexpected extra references.
>
> However, move_folios_to_lru() does not check folio_test_locked(folio),
> unlike folio_rotate_reclaimable() which explicitly skips locked folios.
> This was noticed while testing that commit under asynchronous I/O
> workloads (concurrent async swap and file reads), where
> move_folios_to_lru() placed orders of magnitude more folios at the LRU
> tail than had actually missed folio_rotate_reclaimable().
>
> Specifically, both file readahead (readahead_folio()) and swap-in
> readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
> their temporary folio reference after queuing asynchronous read I/O
> while keeping the folio locked until I/O completes.  Such an in-flight
> folio is inactive, unmapped, clean, not under writeback, unreferenced,
> and satisfies folio_ref_count(folio) =3D=3D folio_expected_ref_count(foli=
o).
>
> When shrink_folio_list() encounters such a folio, folio_trylock() fails
> and leaves it on the put-back list.  move_folios_to_lru() then puts the
> still-locked folio back at the tail of the inactive LRU list instead of
> the head, so subsequent reclaim scans immediately re-isolate the same
> locked folio and repeatedly fail folio_trylock() until the read I/O
> completes.  Just like a folio with an unexpected reference, a locked
> folio cannot be reclaimed yet anyway.
>
> Skip tail rotation when folio_test_locked(folio) is true in
> move_folios_to_lru(), matching folio_rotate_reclaimable().
>
> Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
> disabled) under cgroup v2 memory pressure:
>
> 1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
>    before lruvec_add_folio_tail() in move_folios_to_lru()):
>
>    - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
>      NVMe via virtio-blk): locked tail placements dropped from
>      7,162,589 to 0 (100% were !uptodate file cache folios).
>    - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>      null_blk 20us): locked tail placements dropped from 548,649 to 0
>      (100% were !uptodate file cache folios).
>    - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
>      reads): locked tail placements dropped from 108 to 0 (100% were
>      !uptodate swapcache folios).
>
> 2. Uninstrumented 5-round alternating runs (before vs after):
>
>    - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
>      NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
>      4,233,755).
>    - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
>      check for the original fix): median pgscan_anon (-0.002%),
>      pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
>      unchanged, with SwapCached staying low (~500 KiB), confirming
>      that the original writeback tail rotation is preserved.
>
> Compiled with W=3D1 for both CONFIG_LRU_GEN=3Dy and CONFIG_LRU_GEN=3Dn, a=
nd
> tested under CONFIG_DEBUG_VM with zero warnings.
>
> Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU t=
ail")
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

Reviewed-by: Barry Song <baohua@kernel.org>

Does MGLRU have a similar issue, although less severe since it only
retries once? Could you investigate this further?

evict_folios():

                /* retry folios that may have missed
folio_rotate_reclaimable() */
                if (!skip_retry && !folio_test_active(folio) &&
!folio_mapped(folio) &&
                    !folio_test_dirty(folio) && !folio_test_writeback(folio=
)) {
                        list_move(&folio->lru, &clean);
                        continue;
                }

If MGLRU has the similar issue, namely an unnecessary retry for folios
undergoing readahead, could you send a separate patch to fix MGLRU?

Thanks,
Barry
