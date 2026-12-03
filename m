Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336085;
	b=P27rbC0zxk1Kbk54l5wc0JZIXgMlDY6TzncGbvaoxdzuukR6d7WhHliv8Gphn4ayzkbt
	 jjVKALqD4VGEy+rm1y1sj0pEg+97dxb7SWcdyF6erapojIFooeB1Igv3H/fo9D3aZ14nx
	 vH7EqIPuXCsRGH3yZUVNeH8lrDZAavQ+FWbRfY4jzxXQ5aGS7t7AmncUtE0vM7qfg6e1g
	 dX38Pit3XjPzv1nsVKF7chl459mk5V6UQWDSfwjxFNiJsWTk/d1HwjL/LXuK4hwZsDdSK
	 0ZfF0JkHlRO3/vJUMqLSXqAb6eISL5+3DLosdat2xUu3uDzGZIdeo3VdwJAjYNeQDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336085;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	b=s781FX8rR4oK/+oXRk4FYhszXoss4a8MJljhC3cRcENOwSEDZ+BT7wpuUIx92lHsk9JL
	 QeyEVw+MAVJnOcYfkmhaXAEHVRg9u2NDfYw5gefPLdLOHqw3+QUzEzHjPgjcZDoT1LjG0
	 d+1x/3Q1X6CH0qMQ8sovwWyI/q8A9xsq8uwaf1Ge+pAa86XuexPbCrzrDYqRBUn1/yiaL
	 LjJ/vJBp9BCmNbxV8UQ2qozqF6b4xbbEbdXRnBVfr2zE0M5zKjZH2KynfrVFFDaJLBjhm
	 KGc1s7nFagfb1LfPW2Ie8ibu7qM6zFXgp+ULJugskCi4ARGO3goI5psxm9o0pnv7aDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8VOPIxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFBF606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8VOPIxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA001F00935
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796336084;
	bh=K6RtAfQrLKoDLaU/zBvV4op02/vOsrpo/SCi6ICUI1M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=c8VOPIxbCvlUJU7MRKLCdzUrpt2grJ7kous6h4DIV9y0mtQl1vQqBn4zClU77SqGP
	 E8U9kKk+8dFmlp0zVwdbajLxrjJKs6NDLfALMgzR6tVmL+BYD0QABuljkhFEnBq99Y
	 XOpitgg6GRtamEjZozUVLIvQUe9cxnwlZ0QEc49KR09x1fE/MlV0Ke/KpRSJVC22ZF
	 tt+keFCaPVg7KvBcQmsGPEgYv8+tFoSMLo1jdaZi2v40zU1M5hiZTuZS+Hd7WBNiuh
	 2gqyOm8RS+WvbrUkwGbaFHfaX9SfP59O7y99jn8y4Jez4xXuD/a/Fw6S1ElEd9RwQu
	 W0UZrDFaouafA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c523a954b36so56126966b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:14:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHNjuMiG3JheIwKRuXKG7hgk1fr+MiljeRmUNOGPFAqMne92DoxFTgsWXMNFO+1HqKeXcs2Wz0E/GFsqBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A9FNh+eCdTBhDsnMVelR+1CXPl843tLYS4o0F7gKekcAOr1hV
	5P9V+eAp4tvKU3ZfNZkZHyPWZFoYJaux3VXQuqjfbQzEPGt8RtJ0rpvLUy8o7eYTqNyVWwFAvPf
	FC3EEL45d5h1qDSP6jwEJKFADX3BmIAY=
X-Received: by 2002:a17:907:6093:b0:c52:5b03:6224 with SMTP id
 a640c23a62f3a-c52624b581bmr283466b.21.1796336083589; Thu, 03 Dec 2026
 14:14:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203220010.1302207-1-nphamcs@gmail.com>
In-Reply-To: <20261203220010.1302207-1-nphamcs@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 14:14:31 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
X-Gm-Features: Aa3M54r_bI-qhKgyb0xJU4fZxfvxnV0Rm2v4ZaAngFg0HLXFAmFD37sdQacoDzw
Message-ID: <CAO9r8zOsyFWcB3omX4aHu8Snfrc-bsv50EMygK0b_wARPwVWMg@mail.gmail.com>
Subject: Re: [PATCH v7 00/20] mm: mandatory virtual swap
To: Nhat Pham <nphamcs@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Michal Hocko <mhocko@kernel.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Hugh Dickins <hughd@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Arnd Bergmann <arnd@arndb.de>, 
	Karl Mehltretter <kmehltretter@gmail.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Marco Elver <elver@google.com>, Ethan Nelson-Moore <enelsonmoore@gmail.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Jeff Layton <jlayton@kernel.org>, linux-doc@vger.kernel.org, 
	cgroups@vger.kernel.org, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote:
>
> Changelog
>
> * v6 [v6] -> v7
>     * Append five patches that make vswap mandatory after the optional
>       implementation. Keep all swap counts, cache entries and ordinary
>       cgroup ownership at the virtual slot.
>     * The mandatory conversion removes 437 lines net across 19 files.
>       Calls to swap_is_vswap() or is_vswap_entry() fall from 61 to 25,
>       excluding definitions and assertions. Physical cluster metadata
>       shrinks by 16 bytes on x86-64 with CONFIG_MEMCG.
>     * Rebase onto mm-unstable. Keep the cluster XArray in this series;
>       the v7-compatible VM_SPARSE variant is evaluated separately.
>     * Restructure the patches for review. Keep I/O preparation ahead
>       of virtual-entry storage and allocation, and split allocation
>       from the zswap/zero backends.
>     * Split physical backing into allocator, backing-lookup, swapoff
>       preparation and final wiring patches. Register the physical
>       backend with the virtual layer.
>     * Walk PTEs and shmem for physical swapoff. Extend cache-only
>       backing reclaim to allocation-range scans.
>     * Fix cgroup v1 accounting and failed zswap writeback rollback.
>       Register the vswap statistic only in swap builds.
>     * Enable 32-bit with a one-word vtable.
>     * Expand the zswap shrinker benchmarks and add MariaDB read/write
>       results.

Not sure what others prefer, but I usually put the changelog at the
end, and only the most recent one with a link to the previous version.
This avoids the cover letter getting too large.

[..]

> II. Design
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Patches 1-15 build the optional vswap implementation, roughly equivalent
> to v6 in functionality. Patches 16-20 then make it the common layer for
> ordinary swapping.

I assume that if we decide to go this route we will fold these patches
into the series (i.e. start with always-on vswap to begin with)?

[..]

> III. Mandatory vswap
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> In the v6 version, vswap keeps separate virtual and direct physical swap
> paths.
>
> At the last vswap sync, we discussed making vswap mandatory to simplify
> the implementation. Patches 16-20 apply this conversion after the
> optional vswap implementation.
> Anonymous and shmem swapping use virtual entries throughout, with swap
> counts, swapcache and cgroup ownership held at the virtual slot.
>
> Physical swap supplies disk backing and raw hibernation slots. Its swap
> table records reverse mappings to virtual slots, so backing reclaim can
> find the owner directly. Compressed zswap entries live in the vtable,
> removing per-device zswap trees. Initialize vswap automatically when
> CONFIG_SWAP is enabled, and move virtual-only fields out of physical
> clusters.

This section should call out the extra memory overhead when zswap is
not used. More generally, I think the cover letter should call out the
memory overhead for zswap and non-zswap cases (I believe the former is
0?).

>
> IV. Benchmarks
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> Highlights
> ----------
>
> The largest gain is with zswap and its shrinker. Host usemem throughput
> rises about 47% and wall time falls about 32%; kernel build wall time
> falls 3.6%. With zswap, usemem free time falls about 10-11%. MariaDB TPS
> rises 11.7% with the shrinker and 6.8% without it. Mean p95 latency
> falls 12.0% and 6.2%, respectively.
>
> Overall wall-time and throughput regressions are mostly a few percent in
> tight-memory microbenchmarks. Some separate costs are larger: cgrouped
> SSD usemem free time rises 3.8% and host-zram free time rises 7.0%.
> These overheads are a tradeoff for simplification: ordinary swapping
> shares the virtual layer, removing separate direct physical paths.

Do we know what the specific cause of regression is? Is it something
that can be optimized later while keeping vswap always-on?
