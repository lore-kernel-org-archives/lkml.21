Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149048;
	b=q41A42QT0tfT9rGzFXn4gujV5z5lGICDizMqasaCJtfr+rA7ZW+tXMlBxoUEINLLyaMX
	 Kh4GJh2uQN0CbgZDUiZ7HxwmZ6ajVwVtFuGXnObTRxiAELT5GsGujSpmsoSTm7Ej3C0rD
	 Ill895SPNilh+yQhW3W+qSwvnr5w80B8NMS35eBtAiqyAS0YEJ6Ptk70iM8+8FQzCUvmo
	 eI8Af8hcQnI/0DvjDxFfLRwtbHjhQuUwDWDXWeC9vjHqr4b/byFcd26RYv/FigMeut0GU
	 VUSK5G59JvdAbxJytoVPOcj7H1AYTPhKkYvFeJptLb5ig9o4mXXuJ/ctrwuf14OOOzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ke3nkJZYtBZqEPYDXS9juqtUYklri5mLqZUD9NLFddQ=;
	b=USXZTVnsmSkkWw1ckINOLstX1Tr3Xx8s3QdLNF9gN4wBYI7h1dKbHMrzrxwLEu4gzpn+
	 DlVy8G35GzKpVdyYQXd8namjo9Dl/yKWDi5OYscGONPhkbsbnET/z5hwwQaf0baeyUDBn
	 ISOj8wbd32p3+ZnnnA53pSogU/4EqZQJR8fz0JV1NLVdgPJ6FOOPSGV4AfbrD0hfgtRiR
	 OwXdWlA+qJ8CngIUd21dkwqs9oYzhtUplXZ3/GPkpoIfBuGZJq6oOoZUVTqtW04yLLRsr
	 KgdKi8977CUFPahqzVnyrFvSIJiki0/WIxFBdgYD9BkGKkK37h5y/ouZlrIL0zCuHJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SghLdvLv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606CE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SghLdvLv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF4F1F00898
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796149047;
	bh=Ke3nkJZYtBZqEPYDXS9juqtUYklri5mLqZUD9NLFddQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=SghLdvLvsBQJDXolFdu9WYbjmH89nX65xaGwUm+JAbHIXiH2/kMeppfSgibLZzyrr
	 VCO/GvN/WZj7a5fg4Zj922fG8v6TQZ951mOOsRiLLB1JnB52ofP4Nw65ueR3AxPxQK
	 KO9oK+meIxM4rKvWe/qL5bIyeds9DQeGtsnB3n7K1y1X0PxVxNWjVrofRmnkXXcjXG
	 k7ZJWhr3EYqtEisW72OfGQHaDG1WyLqCTYHYZq5J7FesR7sxpwHg53rVXjPhSNqlH5
	 TQhsc4f/ucHH0bgS/V2nAiJk8mtRKE2Z1MMkNYNUhkz+zZ6+RvjvHmTFy4p3dw/WsK
	 lZZnyCJ0JfxWw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso7086666b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:17:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFyE5xnPcted1wLG6uY/LwqhaUcNgIIUHzchMUtP1PiaO4WCI/tkwwc3ck7krJo0N/TDEEwzodmpw9E9nk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8/qhVb/p2/DX7FxpVPRQu82oM72ZRVy7xOSTmnNuqoU7gyyk8
	pHLA0MuX8dEsNQq9lStGsnllIV7xPLjk2dLrbCJWA6MrIcuCaL+8lyXNN+koLuRjCXnB/iG/nc0
	OtXYAo6Rts469ACuM/tN6oRxcd6v1i2g=
X-Received: by 2002:a17:907:d649:b0:c52:1b7a:5e59 with SMTP id
 a640c23a62f3a-c521b7a65ccmr508328466b.1.1796149046870; Tue, 01 Dec 2026
 10:17:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 1 Dec 2026 10:17:15 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
X-Gm-Features: Aa3M54pekhkEAMKz25MUzZQzguBvXZXHtkp2ix0xJ7R-Vm_m8wD_D5mD1_euWm8
Message-ID: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when th=
e
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minte=
d
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place=
,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.

I admittedly did not look at the individual patches yet, but this
seems to be too invasive. I also wonder how this would interact with
incoming vswap and swap tiering work. Seems like it would become a
generic problem whenever we need to move a page between swap tiers, we
have to allocate a folio in the swap cache, but we want to keep the
shadow intact and avoid reactivation.

Seems like both problems can be fixed if we can teach the swap cache
about a folio being added for paths other than swapin? Patch 1 reads
like it does this, but seems like we still need patch 3 to keep the
shadow alive inside zswap on writeback. I think patch 1 only moved the
refault out of the swap cache but kept allocating a new shadow?

I wonder if both problems can be tackled at once if we handle this
within the swap cache, and if the implementation would be simpler.
