Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289033;
	b=dWEk4gN2zeoqdvKNAaYCb+/VsLIOb3LfT5sasGanz+SB93ZcWNtA+vuVyc05RK3QgVEM
	 hUmMMC6gBstI5nasnJiGR2H/ibj1hfdEHb4HkRc+ApNTzW3fSJtQ3vWim6acUao4k6OR/
	 hiUxzxQ9BvuxiZx3Vu6+nOoJIXyfz2eehtiR+hMECJroCCMJ2hU596a1Y7l60jt0/jiT3
	 gf33ingoeLR524sDG3NwDoSHQQWSpntwH0feOW+DNSv+1R3sopKt3LZwbfm56n3BolfTj
	 dzqUolSwRrrrtw2Do/AFpoJtm74WqjvMAepI3eQSvstaN7EbHvD7z7Ry/2JVgzXI3Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289033;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Kd+kYCGo9lFewPGoEyvL4mvdfi+tC8wEdWvZxYz96K8=;
	b=aEotHA9R8If+XLo6CAqIaVXQF59ClSwfd2+RwF1vNjPDLC1Bi7OmdZp/OUMctWjvgY7N
	 J+Gdkh1VnXjWmcQHbX2KkLUPZkhB+jvHyKCdZmKzaAR3qLcqXBmhm6Yapqh2v5PzJwG95
	 c/StN7PHxSu/Xf/VZzWMJNguFyP5eMpBXPAlqzfwdqxjvP4o4CbCAPuNc/jHJLbeboODo
	 CglsP5B49OhvY5bVWpbRFm3492ZNma0yjR/qaQtiX4TpxaEqFgYfgLfxVKOSrorAM/+Do
	 DWxzAYimCPwDDzOgH+yBg0wSRnfIybR2s6KdgfSgNeAF4k5e/1ObZ+S/RJmpj3idLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAkCYEyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4050A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAkCYEyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D35A1F01565
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797289033;
	bh=Kd+kYCGo9lFewPGoEyvL4mvdfi+tC8wEdWvZxYz96K8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HAkCYEyTD/VmRJXXyMe5Cyjckgx6uAI86xRylmOfEtfcEz65z620kwoGdeHFiyNHD
	 mSuMst52yfSbNYhhDWLGziDC5kOib1wP0IMnJWzWjpcNpq6y7wZnlwP9lieMfIS+sn
	 3njs72QqnQKU5MxlE8vaWi46TFNNkUEivcRmpm5aBkaYwzCbbWXIMq/MNg3ecQ+IvW
	 pON/G5ZJxi4TBB73V9/HDp0ybDEJ46/tq36TvyOJj9L2ymoZ+ehhik8yvWbmWgmMVc
	 7tHKpzz8NsZZOCH6Q1txl8LU429SNnTLTEh8pSe0KecdW0H64AKqsTLLMLmtejJ1Dx
	 xfQZbMA7xO3Sw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5336a723adso25370366b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:57:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRvp0x2A8z16m+drl1CPEfMa4V26sp+SMy0mnUuiI1WM+8IqWnuS0pxaQZyfmvyKyXwZEG8W3e4r2kTBw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfRMoY2CWJmYXR26TjnHyDsMTK2L8rlIoLY1Ri2Uk+rXoTUM5I
	z4NTG0y4di4mR9+ulW1FC63SZM3mBZ2T7mrPK4Eg24t6z6oONMQodRsrpwkDc2PAQObZpkDJekV
	sUBr0J9WpNJ7Pnuxezornwlws8gDBsDs=
X-Received: by 2002:a17:907:3f0a:b0:c51:40e:847a with SMTP id
 a640c23a62f3a-c564ae9ec85mr33988766b.0.1797289032091; Mon, 14 Dec 2026
 14:57:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
In-Reply-To: <CAGsJ_4w2AfZzszZ65fnSJbXmt9bCDLnv6zxn2MTa7ug923MMcw@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 14 Dec 2026 14:56:59 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNCy_y3mHQyjbEumHJHj5amrPceLHEdQAh2HOfpoec4zA@mail.gmail.com>
X-Gm-Features: Aa3M54qk4MSssCWN7gjdOon8jzgCjrX0GO4u7GJX71srHo6tB4o09YWSH_uIqM0
Message-ID: <CAO9r8zNCy_y3mHQyjbEumHJHj5amrPceLHEdQAh2HOfpoec4zA@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Hi Yosry,

Hi Barry, thanks for taking a look!

>
> Hongfeng and I actually discussed this approach offline quite a few
> times, but eventually gave up on it. The benefit could be highly
> dependent on the actual distribution of size classes.

I was aware this might be controversial, and this patch is a large
part of the reason why this series is an RFC.

> In practice, we can have more than 250 size classes, and I'm not sure
> how often we would have meaningful opportunities for batching. If
> the objects in a batch are spread across many different size classes,
> we might end up hurting performance due to the sorting overhead.

The sorting overhead wasn't too large in my measurements, but I
admittedly didn't measure the worst case where every single object is
in a different class.

> Besides the approach you've implemented here, we also discussed a
> mechanism similar to the lock batching we do in the LRU code:
>
> /* Don't lock again iff folio's lruvec locked */
> static inline void folio_lruvec_relock_irqsave(const struct folio *folio,
> struct lruvec **lruvecp, unsigned long *flags)
> {
>       if (*lruvecp) {
>             if (folio_matches_lruvec(folio, *lruvecp))
>                  return;
>
>        lruvec_unlock_irqrestore(*lruvecp, *flags);
>       }
>
>       *lruvecp = folio_lruvec_lock_irqsave(folio, flags);
> }
>
> But I wasn't convinced that this would be worthwhile either. For
> LRU batching, we tend to have good locality, so consecutive folios
> in a batch are likely to belong to the same lruvec. For zsmalloc
> objects, however, we don't have much empirical evidence that
> consecutive objects tend to belong to the same size class.

Yeah I reached the same conclusion. Without sorting, I don't think
holding the lock for consecutive objects makes a lot of sense tbh.

> That said, I'd be happy to see performance data from real-world
> workloads demonstrating the benefits of this optimization.

Unfortunately, I don't have any, and I don't think I can easily
collect them. This wasn't motivated by a performance issue in our
fleet, but rather while doing some performance measurements on
batching the store path I noticed that there's room for improvement on
the freeing path. If people don't think this is worth it I will
happily drop the class->lock optimization, or even all the zsmalloc
stuff.

If people are interested in testing this to check if it actually
matters in real-world workloads, that would be great of course :)

> It would be interesting to see how many distinct size classes we
> typically have in a batch of 32 objects in real-world workloads.

Would that be something that can easily be collected on Android by any chance?

>
> > ---
> >  mm/zsmalloc.c | 128 +++++++++++++++++++++++++++++++++++++++++---------
> >  1 file changed, 105 insertions(+), 23 deletions(-)
> >
>
> Thanks,
> Barry
