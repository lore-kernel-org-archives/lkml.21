Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926475;
	b=4xSU3BoUwwYs7df8FZP+zzdJsvqTkLmzaEGgqeKccjLlxSLs4hljzlBkxDW0KAZB/EXW
	 IKAj1NP4b0WcuffmdS1tuoXuzeMX0ERCSrGRJKXLVBk3nOpgF/lVwxjCtxmAWu209onll
	 3s2woCSyCICq3cnRLWXXd4HPbmmAZj+kdIKSqugOeAHLTnALxrl+Djl/s1HP5rTbtZYw3
	 zLWDvXnHZ+Zx6kqBA3FrxTFNHS92CNRbOGv2weq3x6AtTdveWpquYKqlc6CUqa9Oo6g5B
	 8OjrvDhicBZKYth9LlGnhqin4DRu/uOuZ6YeKTIGtMDGM7KA5gfX2H2kZZV/UtFCwHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926475;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	b=gxIYffJC7D8PV21064p1Su8gpUvWE2slPITGKKRpH1eB8n9Ts1rqq3QMy/EuIlP1iqn0
	 v7quo3PzMQf2bPYReRLPWtasb/4Xshch8peWM++0VuRuXWueMN0Xv70lsFUXdaMX0qYLN
	 Ls7j7JiptZ2n13LNa/AVL772oWNR3JPQv9dpJdSEZmb8lxP9M8vl5GEEALrjL7vQkZ8G3
	 HgB2OVh0V9ChrI5FCAaDpTQjDghsRuMzPo8qm7c7tkTxiFP9yK26emE8VxKHgy6Bd3pnG
	 ihbTcgutr643Q5QNSGtJLpcXzjGuxficfwiIrqlfmv3eKFQB+mYFGyPrCGrTJjZZ0vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVZ2jmPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580D3606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVZ2jmPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E37411F00A10
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926474;
	bh=N3qHbbe34cxlObSOO+XMYu4g39gh4yxr2czXMYb19f4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VVZ2jmPoilw+Ul0DlcG4mMqSvGNaB8mxRMKK3+3xShwa/OvGI+l4Hj1XPJ8PY9juv
	 OmquwRtg5sxtzcqzoVKedmLQXtvPGDAXFlZ0ALR0a79RTgMHBSf+7r3T89Bwmr+ARi
	 Jih4LEH94vLBgnsKXMZmOwPnratLx/feUAUVh0tn8rF5jUE4tmqkQZC4O+L4mTFCOX
	 a1CAlMy0avedh8snykaNhJ+sdbomWX2Zcl8PxT9KDetu2y3++JpDxHG9MlKAf33Nw7
	 YNPuJ8aSS9NORaAgKkswnN0A7PvgVFEuotTITTdiZrGt9LvIx1lbJ12p0PyfckwTn8
	 7izfrIItqWV1A==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so16807566b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:14:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEzyjSvsp7JedTYPjmev3KXpkAilQqrIsek6B1IexMClMpMnbxjTZAE2+tkCj1Mm71LJaKUNM2d7FSoAug=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfT840o1d1nq54FY4Yzoz2hcH8FJkym66QVudH08TVuTlMxlaB
	s1Ix5ywA2t0hiwFvoG7/DggEjh+4R73PBrtt4H2JJ3HaVUMzfY73k+s6vZL3xk06VlO5dImbcAA
	GMnlDu+Vih4ugStR2Eg98yRqjm5toa+s=
X-Received: by 2002:a17:906:7314:b0:c55:4874:e8ea with SMTP id
 a640c23a62f3a-c55d119ba2cmr2058966b.46.1796926473856; Thu, 10 Dec 2026
 10:14:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
In-Reply-To: <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:14:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
X-Gm-Features: Aa3M54r2DuGtZQrOW6qCnBSsNMmo4IQ68oG86gtfwOut0rRygsixshsGZFOCK0w
Message-ID: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"

> > diff --git a/mm/zswap.c b/mm/zswap.c
> > index 811e240d71c8e..75635319314a9 100644
> > --- a/mm/zswap.c
> > +++ b/mm/zswap.c
> > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_io_ctx *ctx,
> >                 return -ENOENT;
> >
> >         mpol = get_task_policy(current);
> > -       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(0), NULL, mpol,
> > -                                        NO_INTERLEAVE_INDEX);
> > +
> > +       /*
> > +        * Avoid OOM kills, reclaim will fall back to other memcgs or using disk
> > +        * swap if possible. Otherwise, an idle cgroup at its limit can be
> > +        * randomly OOM killed from writeback.
> > +        */
>
> This comment could be a bit clearer by explicitly stating that only
> non-reclaim paths can cause an OOM, but since that's already in the
> changelog, it's fine.

Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
I think we'd still want to use __GFP_NORETRY to avoid them here.
Otherwise, global reclaim can cause the same problem and cause an
unexpected OOM kill in an idle cgroup. Right?

>
> > +       folio = __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __GFP_NORETRY | __GFP_NOWARN,
> > +                                        BIT(0), NULL, mpol, NO_INTERLEAVE_INDEX);
> >         put_swap_device(si);
> >
> >         /*
