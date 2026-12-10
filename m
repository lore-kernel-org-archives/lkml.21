Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935269;
	b=LVGvymIh5zCwqjGIF55f3tY/wqVYL+24jwGGGLzle1zfnAoe1Ti487liZLn7H+GnVmn8
	 +ckQYkHR9QVlcMof0/wZD09F4VtX6NKhphgQG9tWkn3wT0DxOe9JXwxlBW2KYITe8e3kc
	 Ra5WxNn+0t6qr3k7NLfiFJOa1gWLkU1UBATneZH0JdfXhuYDcnEt1h2j3tcOG/PxrZ+qv
	 bK1jtxTMBbuRiQPd/WeXY0p8klRVwi04M542HlpP8Ok1vtvgzSattX2kUR6ruRvGcX6x0
	 n0dTWPQ7HBt5Uaa15me8/r9aJI8I7iOta9iL81z+1kq/6TkT+zSOBFXcRRm/ofDqCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935269;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q/is3b7Ma/q1VdcB6H1MdPzkl/Zs5Dco7IRTQnlcbn4=;
	b=Jrjiq1wiLdvDMUFCclmiJzCY6sIc0UyxopWYaKDBvy3nNmgmD7IrOVZmPmVmCzjynamo
	 7s+FFiF1nu+vcvt/Smn7bxrmeZ50MRYKq7QrNEEvZf7fkhUycEDFM/0YRW+YNmYGCh/Hp
	 En+0HxN9GqcnuObzW6bBwmpV2JQNQQdxl5HrP6csa/iOqZDI5dLNrpCLf3C+PO6tWSidK
	 072TeqNEq86YAQUhnpPTpCcStunlVTeE+JwdKPDU1F69nTvv5weoFOE1nV5UiLEUVrSr+
	 5CfmYGICzbQj9Gst0oxm4McQxAtPWravB5i47IszxfSealDYE0eUQRsgRXCm9HWV60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeARLVsy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D24606A691
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeARLVsy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56C61F00AC7
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935268;
	bh=Q/is3b7Ma/q1VdcB6H1MdPzkl/Zs5Dco7IRTQnlcbn4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QeARLVsyX0L6DNV6PUCo+phU4m7MpIxFkKNeUYqWkHLNTrKJ9SeptzaFWXSApXzCC
	 L0TmJqnctYrj2mPSdo7NBhue2VWJGaKx/GdFG++mhTY8IUwcE4Mj9ouTZWUddHSzx3
	 s0Gw7wqKzC4hcfXePR+KfzWLZr/Gbu01kVwIrlLqiUZlg4VzbqasLzHU1Nfu+1fKUb
	 fJSn+b+ozOC3FxHlR7clKb5hSuMbDpbvPAA7nwAI07jo5xcS0zg9UO2ViyyKkv2/K5
	 c4qVUGejqn8tnfmF68BpoYeNOayFMRLF9r7atxGvhmwENykJTOz1zjYUD1hMvBBquI
	 p00mAUtwnusyg==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949657a20d7so20777485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:41:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0o9CU//D0HTJHKvj/luGQ6N98qnDyUXjCzFF/84AglWeBOBmQHy2c4fw1oBUejhWgd66/D7PRWhis4RE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iLsxBB6Xo1jmTQRAvk4uuqdU+FvK4rI+90JaWg+7GjG1h2Uji
	j9Bpjc+m/+lvWUH/sI42GbJla35jfxZJWAG5xUK5QroGABXnhCp7DUQ0vbxlU6JTEyIfYsYIynz
	+iPpFxiZGQx1ywlQ+MzHC2n+ub+UHYjY=
X-Received: by 2002:a05:620a:2550:b0:947:7f5e:2b63 with SMTP id
 af79cd13be357-94ae6dd5223mr33014585a.34.1796935268018; Thu, 10 Dec 2026
 12:41:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143133.4163015-2-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143133.4163015-2-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 04:40:55 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zZYJExE34fn=EDtxg2A7CWNyOJ9GxEm+psHeCVc8Rbew@mail.gmail.com>
X-Gm-Features: Aa3M54r4oigvgjYBFJ1PV7OBv6NaUJHReytJcN-g-fN6Z3gibDqNulGqJycGLAU
Message-ID: <CAGsJ_4zZYJExE34fn=EDtxg2A7CWNyOJ9GxEm+psHeCVc8Rbew@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Bo Zhang <zhangbo56@xiaomi.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Yu Zhao <yuzhao@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
> calculation"), lru_gen_age_node() returned early when
> sc->priority =3D=3D DEF_PRIORITY.  Because boosted reclaim exits after th=
e
> first pass (at DEF_PRIORITY) when no pages are reclaimed,
> lru_gen_age_node() never ran its min_ttl OOM check during boosted
> reclaim.  That commit removed the early return so that protection is
> always calculated on the first pass, inadvertently exposing boosted
> reclaim to the min_ttl OOM check.
>
> In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
> only when pgdat_balanced() is already true (if the node is actually
> imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
> reclaim).  For boosted reclaim, balance_pgdat() clears both
> sc->may_writepage and sc->may_swap before calling kswapd_age_node().
> Immediately afterward, lru_gen_shrink_node() bails out via:
>
>         if (!sc->may_writepage || !sc->may_unmap)
>                 goto done;
>

Yep. This differs from CLRU, which can still reclaim clean page
cache, whereas MGLRU bails out entirely based on the following
check:

static void lru_gen_shrink_node(struct pglist_data *pgdat, struct
scan_control *sc)
{
        ...
        /*
         * Unmapped clean folios are already prioritized. Scanning for more=
 of
         * them is likely futile and can cause high reclaim latency when th=
ere
         * is a large number of memcgs.
         */
        if (!sc->may_writepage || !sc->may_unmap)
                goto done;

}

We could look into whether this still holds and whether it was
the right approach in the first place, but that's a separate
discussion.

> without scanning any memcg, and balance_pgdat() breaks out of the loop
> because no pages were reclaimed for the boost.
>
> However, because lru_gen_age_node() still runs with sc->may_swap =3D=3D 0=
,
> get_swappiness() returns 0 and all anonymous folios are ignored.  When

This is yet another indication that we should get rid of all the
hacks in get_swappiness() and eventually remove MGLRU's own
get_swappiness() altogether.

Swappiness and what can actually be reclaimed are two orthogonal
concepts and should be treated separately, as we've already done
for the GFP_NOIO case.

We shouldn't let a temporarily full swap force swappiness to 0,
nor should temporarily clearing may_swap force swappiness to 0.

> min_ttl_ms is enabled on an anon-heavy workload with very few evictable
> file folios, kswapd can trigger a false OOM even though the node is
> already above WMARK_HIGH, swap space is available, and no shrinking will
> take place.  Note that decoupling the min_ttl size check to
> MIN_LRU_BATCH alone does not prevent this when evictable file folios are
> below MIN_LRU_BATCH.
>
> In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
> < 64 file pages, ~174 MiB free (well above the ~10 MiB high watermark),
> and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
> boosted reclaim even with the MIN_LRU_BATCH change applied.  With this
> patch, 14 boosted rounds returned early without walking memcgs or
> invoking OOM.
>
> Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
> when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
> and avoids a wasted cgroup traversal.  Skipping
> mem_cgroup_calculate_protection() here is safe because
> lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
> shrink_one() under these flags, and non-kswapd reclaimers calculate
> protection themselves in shrink_one().

The Sashiko bug report[1] also describes this exact issue:

"
Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0) on an
already-balanced node, balance_pgdat() clears sc.may_writepage and
sc.may_swap. Unlike lru_gen_shrink_node(), which skips reclaim when
!sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still runs with
sc->may_swap =3D=3D 0 (forcing swappiness to 0 and ignoring anonymous pages=
)
and sc->priority =3D=3D DEF_PRIORITY. In both cases, lruvec_is_reclaimable(=
)
returns false across all memcgs when none has at least 4096 eligible
evictable pages, causing lru_gen_age_node() to invoke out_of_memory() on
the first pass before any reclaim is attempted or when the node is already
balanced.
"

[1] https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0

Perhaps we could quote it here and add a Reported-by tag as well?

>
> Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>

Reviewed-by: Barry Song <baohua@kernel.org>
