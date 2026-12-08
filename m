Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711722;
	b=tj1UO1EzcOE/LOF4TJuQ8fimAQoeO5swgQysBzvnvlJCEmeGc6VMsuEJqn8FKeNoLt8z
	 DQYz4DYUlJaq2LvO5iRhWNnwOLR8j4PrqWEPwBOnBGMGOZCVIORQYuXHbj6kkMrAirHzc
	 HjAWeH9U/jMWZkYtuy/rbLfIN8uCTJscBjcZbaJuSKs3jBfbImG4AGcInk4uZY8Sv0IEI
	 fsTGr4czDzwwAZPWHg5JKGsHrQ8vYAud24l1np4G+tYcVypxtnAHdo2ZH+e81A2z0MhSs
	 jnt6+2u+DNsZfX6FV7yenpvy8wz2IBdnzAC5odEyGWoIr3VXomBbFd7y1UlVO8HmqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711722;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8Gms3dwyFh/d+DqbM8tgA95V7noXLLynYA9BC93ZrDc=;
	b=v+5Z3YwEde2CYqmzEkW+AoxQtFrFjrBurJU5Up6h+rz7FbAwL1DqhfMFbfWrPxyk2SQA
	 mCXRLUbNcKYznBidFz+PI6f2QXcoE9ARydDiwxlqHqs0ZOkdLx98xRER26S9Xb51qIpY2
	 cIQgRXZvqWG2qJ1zAL3TROksKdInFmpJuyNM1KvAKVY8Fznyi+GjsRwB+mejFJ2C5icTR
	 wdVlAhHmRbJViZywGYP6o6POkxM40x8MdWB3KdJ/VJvb80528ysguzaLa/uphzdPRHXe7
	 M3ztVitru0slTCBJ/39nreDuJuvu0ARoJBDgHLKpI7Y56JCRAGw40s+hSiTb1KlAPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXloItTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD0E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AXloItTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5761F00A15
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711722;
	bh=8Gms3dwyFh/d+DqbM8tgA95V7noXLLynYA9BC93ZrDc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AXloItTvS7DnVcPPfQ2GhW6poxbY0gIrx8NPvjBPJbZ0lTkSxFxZOYbsYzFrxen9/
	 zNPitHKyDeWK1bdreg3WNVALuqAzOT2HWd9U63e8umrJYdzRolm9l/iYtKyKX5ISQP
	 8SPzYgiHi7mTieN/vCdib/x5kNxXatY8g+dABX3YqRZE8/EkHLjOY7q8J6EoyPP0Uu
	 uzGDOGmV9pLg8w1TEmEP5jJEYx2wZ/CV5FUcrvch2Zcvo+zczK1hOoZ6p+l6X0poVj
	 PDN0mKTLB/r5FQSiDiRb6+NRE/RypkmJR2C9l5nzT1sAA2NLbz9kenO09sk99fVyuM
	 0kcqqgDHNkB7Q==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921e822b7f1so47713526d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:35:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE7OuJtGJGkN8L6oVyuJqTNuaKvhJcNXBwE/xGbk7sa4XZllhhj1yIinCrKEk+vy5HZNtWYpM3wDNwWwzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFz5EToVk3CnYN+eFCgUF+AoXJTKH1b3oc0LTqw8y38S7ihgvFZ
	8jb23bkqwPtPWUpPc1gHFBSU1L0ujotJXSMEjYS/sGw2p3DS2q/NDfQh1tVLya7Uk7Dn6aVKS3z
	CyKtWExFPlfctfRM3Z4CCe5NIZFGz2fg=
X-Received: by 2002:ad4:5c82:0:b0:921:2e2d:2a7f with SMTP id
 6a1803df08f44-921e245179fmr183166806d6.14.1796711721195; Mon, 07 Dec 2026
 22:35:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com>
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 14:35:09 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
X-Gm-Features: Aa3M54pHCc-g-6uoe1lLIWOQ2K_s3CNm9h3cQ33vb-L_D8DkliKaDaU6xJY7DaU
Message-ID: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 4:48=E2=80=AFPM Youngjun Park <youngjun.park@lge.com=
> wrote:
>
> This is v12 of the swap tier series [1], reworked after the v11
> discussion [2][3]. In this phase 1, a swap priority is the tier, and a
> per-cgroup maximum swap priority is set through debugfs.
>
> Motivation
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> After the v10 discussion [4][5], I would like to first land the parts
> that do not affect users, before anything touches memcg, with two goals
> in mind.
>
> - Make per-cgroup swap device selection possible.
> - Serve as a bridge that causes no trouble when the tier interface and
>   memcg support are introduced later.
>
> Swap priority already gives us a tier-like structure.
>
> - Devices with different priorities are used in priority order.
> - Devices with the same priority are used round-robin.
>
> So each distinct priority is one tier: a round-robin group, with
> ordering only between tiers. The existing plists are already sorted this
> way, so this series adds no tier list or new field. It only filters the
> existing allocation walk by priority for a given memory cgroup.
>
> This is phase 1. When tiers are extended later, the same view holds: a
> tier is simply named by (or replaces) its priority, and the debugfs
> limit becomes the memcg interface.
>
> The swap queue of the per-priority allocation series [6] is such a
> per-priority group. I think that concept could become the swap tier, if
> the discussion goes that way. Kairui, Chris, Lian, what do you think?
> Whichever lands first, I can rebase on the other.
>
> Use case
> =3D=3D=3D=3D=3D=3D=3D=3D
>
> Interactive groups should get the fast tiers, and batch groups should be
> kept off them. A top-down priority limit is all this needs.

Hi Youngjun,

I'm also thinking about another use case. On Android, for example,
people use zram, which supports writing idle or incompressible pages
back to slower flash storage.

If we view zram as a faster tier and flash storage as a slower tier,
this model essentially allows data to migrate from a faster tier
to a slower one.

I'm not saying that swap tiers necessarily need to support this model,
but it might be worth considering if we want a more generic
architecture that could also work with virtual swap.

>
> Per-cgroup swap in debugfs
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> Johannes suggested [2] trying swap priority as the tier. Based on that:

This looks quite clean to me. Sounds good.

Maybe I'm overthinking this, but I was envisioning a swap tier
architecture where data could migrate from faster tiers to slower
ones based on some idle tracking mechanism.

For example, in zram, slots that haven't been accessed for a while
can be marked as idle and subsequently written back to slower flash
storage.

>
> - Patch 1 introduces the swap tier as a swap priority.
> - Patch 2 skips tiers above a memcg limit in the allocation path.
> - Patch 3 sets the limit per cgroup through debugfs.
>
> The effective limit is the lowest one among the cgroup and its
> ancestors (parent 50, child 100 gives 50).
>
>   # swapon -p 100 /dev/nvme0n1p2
>   # swapon -p 50 /dev/sdb2
>   # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers
>
> /batch now uses only sdb2. Writing "max" removes the limit. Limits are
> keyed by cgroup ID; a removed cgroup is shown as [removed:<id>] until
> deleted by ID.

I'm fine with using the cgroup path. In MGLRU, however, the current
debugfs interface uses the memcg ID, so I'm more accustomed to
using memcg IDs :-)

Users can write the following command to ``lru_gen`` to evict
generations less than or equal to ``min_gen_nr``.

    ``- memcg_id node_id min_gen_nr [swappiness [nr_to_reclaim]]``


Either is fine with me, but is there a particular reason why you
prefer the cgroup path over the memcg ID?

Thanks,
Barry
