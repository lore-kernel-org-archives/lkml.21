Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504531;
	b=gR/6xF1zLPiWHrMuno4CnIF39edRL1A2jSCu2cfCUn/grnugXX0FxJ2PN+zd2WQm7s0M
	 qU8Qqw+PTcwbNv7jxG+5LHahrRvLEFP6oZgcPeWCe6rnKTHqj06iBrXv5jxCCCoQClfyC
	 hZfafyTSiztGREYVxvFmUow60e+ID7PnYHC1DNfYKXGJN80Ud6qhAAwN7PpQbXdPjwlWY
	 zoV/ryNc5OCLtb9oy6AJQzZ9nHqZPjqixQTLwNfvVjXVrggVhmDcDGeTwq313Q2G2EJt0
	 9s1/pdgrzQJgPbvp+VDY7+0XD2r6F+zVuRxPxYtEtAeAk2yFnfVH+Vb9vBxm18w/rUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504531;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lj9it6y5XDyLvPZmMhn3P+TWDbshgNYhy0VrDd+zzXk=;
	b=WBCtYLnZ3UJ2EaHdO2ctOdwIMEz0/vZxZWPzYnodmmt9Gdu8duNhNhaHO7cvaKx1QsdM
	 sSicctFLQaV85b5F7r/CzAfy4zadz5t2qGLRLRB4gitY7Ky7HwOcIK5Yvk7wa8bmNhRR4
	 ZE+vjSXn/JOr1nR6NlftKKD/BisFjCuQbNzgccKwd6yuabnfOT/Oljzg8YsSqp3Jn+0rN
	 m3POazNnw1+3x3jt2PuY5VUHS14fcw99hDLrFu0GqWe9FHwTqeH3IRbyhZhb0tyIIBy6E
	 LupytwlfmKAEqG+FXkX5akY0SFwXgivn0mZiOu8bdciFn3exvy/PLVz+74/f5mGGyrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nezRgyXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17D0606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nezRgyXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914B91F000DE
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504530;
	bh=Lj9it6y5XDyLvPZmMhn3P+TWDbshgNYhy0VrDd+zzXk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nezRgyXgL6SGhhRVdatZ3WSiE4hOs9D15JnrwRRn8uEnC0egxOKWdbs06UJ/nhkxA
	 hKK7a7MzFzReHspikfHoL5xT4u1iHo35UvXixQLjlOsTYMgHXlZSnS+QnPI8DBUbBX
	 dVs27gB2XDsRoUmAMOtqugsmRTJ7gdUf1Q50vRUgxhQt2RYU/nIN1e7e107G61IzQN
	 bLemPUIdrOwQua22vM4iSBxM2kpeioiT0BtaOpWedz+CoyU8JBe9JN6yFBuL6wVCfe
	 qJBZ7kgd8ULjfbMPqIbQNCCqg9nr7SeTgKDEpA++NKi9+qCvFd1AZgn9Z9opN3aHrW
	 JaQvGd8uHfhjg==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953020da262so867300085a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:35:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxPx9sY3RVCTOWHMOmFhXUC1JLYCdo1JyJePFOlqz7B0hS0c/T9k4czMa31JH+lcg9Ln2boN6OGSYSvS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8XpRLwNGN9ugpA3dqrKszxvi22AUWiRMTcXNLLBcQp5Ds4dx0
	AT09uybhSMkqVou1FtnhNyqWwkcE3QRyy3lIGUbE0MzCaaOcOUVKfdcqbqfgBBHMW+uy+6gb1hO
	NPtuhjV+3AZAQWK+q+4R4AiSsliQfes8=
X-Received: by 2002:a05:620a:1a1c:b0:955:7112:6f8 with SMTP id
 af79cd13be357-9562ba34656mr4282582585a.71.1798504529974; Mon, 28 Dec 2026
 16:35:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
In-Reply-To: <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 08:35:19 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
X-Gm-Features: Aa3M54r1NKTUFIw5TSsahSqZthNykKe-de5yZyuSiaoVqidyhH35lvwtrIkFW1w
Message-ID: <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Rik van Riel <riel@surriel.com>
Cc: Matthias Goergens <matthias.goergens@gmail.com>, akpm@linux-foundation.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

On Tue, Dec 29, 2026 at 8:01=E2=80=AFAM Rik van Riel <riel@surriel.com> wro=
te:
>
> On Tue, 2026-12-29 at 07:54 +0800, Barry Song wrote:
> >
> > However, the fix might introduce a regression in workloads where rmap
> > lock contention is rare and we would rather skip contended folios
> > and quickly reclaim other folios. On the other hand, adding a counter
> > to detect whether reclaim is stalled due to rmap lock contention
> > seems like overengineering.
> >
> > Could we wait for the rmap lock only at sc->priority =3D=3D 0?
> > This would address two concerns, at least to some extent:
> >
> > 1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
> > 2. The potential impact on kswapd, as pointed out by Sashiko.
> >
> > Would priority 0 alone be sufficient to fix the issue you reproduced?
> >
> Speaking of rare, how often do we reach priority 2, anyway?

On Android, we see this quite often with CLRU, partly because of
mem_cgroup_flush_stats_ratelimited(). The delayed stats updates
may prevent us from recognizing that the inactive list is running
low. As a result, even when the inactive list is very short, we
may fail to replenish it from the active list.

Consequently, we may miss the opportunity to make sufficient
reclaim progress through partial memcg scanning and end up
falling back to the more expensive full memcg scanning.

However, reverting the rate limiting would introduce its own
problems.

>
> The kswapd thing needs fixing, but priority 2 might be a sane
> threshold for switching direct reclaim to waiting on locks?

With MGLRU, we don't have this active-to-inactive replenishment
issue, so I guess we are less likely to reach sc->priority =3D=3D 2.

That said, I think we might want to avoid adding a
current_is_kswapd() check as well. It may not be worth the extra
complexity for such an extreme case, where almost all reclaimable
folios belong to a single anonymous VMA, the scheduling time
slice is artificially extended, and all vCPUs are pinned to a
single host CPU.

Thanks,
Barry
