Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798400180;
	b=jvD07qCP6rDdgNbEn9QucAaMA2xMKfW89z6aj93evzu/QvOGXdlVfbmKJ1XUU5Lm3jsQ
	 TFJjQWVBJYdlbpBMOaaH/e8ZMsMOMua++BEBNXrH2o1rMmiC89FwMv7ehFtUZEVVYcEcC
	 98ZJOO3DCPUyFFXtRGvd4PIHIKECkxAaQa0MuedXUL8KILOtrqPLw6bngEK8mNww8RTNA
	 BTUaKo/r2AsvroLlJEW7EwFIxvh3RZWe2p/ipDsWo24e/ubplN4cvlrfDzOHBTosAeLM+
	 7NxnfmhtQsUhwWK6GKVt0a7Mh+aUzUEFokjQny+Dav+pf/GFpXKrj/EB0yxal2He9Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798400180;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JzBJurH5cGx9dJwOgqHMGl4cHjvcjfnBjWZO0c1u9MI=;
	b=selLaDWNufetyc4cNSz83fnvFlU7PYTnVNuakb7uaWqOvmuvTwca3fcd3Xwgw3NOqr4u
	 lPR2WnCB/xFDioRJuBlHYwKf6S/ywds3/GPIN5uFNpvYmFrRxd9bz1JdPHuFyqUMQoAEW
	 w4GB9vbslXTWRj3432ECHhBQ0rgawA/Yee8OgFuQ4sD2Ch7WCvfaXX78X39vt8bOKlvQE
	 0SC5BCRJmHsRfNm4DAMnUWxAVrljxuh/abjotAIkg/D3lDHGloZSXBzcDdbRWBiusY4U6
	 K10pCcUPCe+0IseiPKprhnGHPNaRdN7RaBN9OCMfa5is2PFOflb+fFOYOgymY5ztm+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4BmiXi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2129A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4BmiXi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDA51F000DD
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798400179;
	bh=JzBJurH5cGx9dJwOgqHMGl4cHjvcjfnBjWZO0c1u9MI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fu4BmiXi2rVdRoSSK7IXK4mWZ7VDwMcZoFUZigGFZK1ssf5l/sgigS2CThWH2PAKb
	 yQvApUUxKP4XYqXZoPH6/6uunQwSfi5f19FcxoZc2N5iCYlpjrHbIO7aXF9fzHgTzk
	 bmP8zLFTf+wtdKCBSzyElpIBrNxZ7DwxLKZ/1Mei3dPVbi6sz2a505kalKwYNfHNI9
	 H165QMApEb25B5fXd6eRD7ardgC9YZ+4lMDjFArKSRevS5krL1c8srvK361n36aJkR
	 fcsZq66ijtNteXHLdXEc0rDtGmg8eIyduhNSDzKTnqnBgTNmb/qkVFvDaqdPH9PiEo
	 ml+3FBm647Vcw==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-951589aea94so486681485a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:36:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3J03VrruFJ+6Kz3+kJM7qher+DhGfig46vPRFrkxqdqX3UiyBf9DFKBYLb0kJNKiOP/36hBMJoj64GCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJHzhH6YDapo5r0D1vohNk476QtCur82WOzj78hBlFVSXQpBcJ
	odzVnaK02iNezUv0ItiKTknpJAmf0vLnqLJKv/rfR477fOQLssfntTtE0k8Nt5HCfM6CyQ+JFXZ
	SiOD39wF272As/gGMxVFGFcLpgc1tqMY=
X-Received: by 2002:a05:620a:1a28:b0:949:3ec9:9d6 with SMTP id
 af79cd13be357-9562c8bc995mr3474687385a.43.1798400179170; Sun, 27 Dec 2026
 11:36:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-4-matthias.goergens@gmail.com>
In-Reply-To: <20261227122107.169580-4-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Mon, 28 Dec 2026 03:36:07 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
X-Gm-Features: Aa3M54phSNI8W2KeVRH4jsKwnwKlervdaV6guGSedYF7CTjD-fKWrCvlISy4Tkc
Message-ID: <CAGsJ_4wh-n6Yx=wYu5zHZWp3YwiYV1sQsSOoNpd64-fHOz0Mhw@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: wait for a memcg that is changing its generation
To: Matthias Goergens <matthias.goergens@gmail.com>, Chris Down <chris@chrisdown.name>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:21=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> shrink_many() walks the memcgs of the current generation without taking
> memcg_lru.lock. lru_gen_rotate_memcg() takes a memcg off its list, puts i=
t
> on another one and only then advances memcg_lru.seq. In between, the
> current generation can look empty. This is most likely with a single memc=
g,
> for example the root one on a system that doesn't use cgroups.
>
> If the CPU doing this is a vCPU that gets preempted by the host, the othe=
rs
> find nothing to reclaim, go through 16 rounds without progress in about
> 1 ms, and declare OOM.
>
> The window is short and hard to hit. I saw it once without a delay there,
> in an emulated v6.18.71 guest: a task gave up after 0.5 ms without having
> looked at a single lruvec, with 158794 pages in the oldest generation and
> almost all swap free. It didn't happen in 80 runs of KVM guests without
> this change. With a delay of 10 or 200 ms added in the middle of every
> fourth move, all 60 runs without this change ran out of memory, and none =
of
> 60 with it.
>
> If a walk finds no memcg at all, wait for the lock and walk once more.
>
> Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
> Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
> ---

Nice, thanks for tracking this down and for the thorough testing.
This seems to be the right direction.

Chris also pointed out this race. I wonder if this addresses the
remaining issue he reported in [1]. Adding Chris to the discussion.

Hi Chris, do you think this could also explain the remaining OOM
issue you were seeing?

[1] https://lore.kernel.org/all/aecb4711f69942b318211b87becbd12accf42f87.17=
97540904.git.chris@chrisdown.name/

Thanks,
Barry
