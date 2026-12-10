Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941662;
	b=lC9u0I+FaogqZUg8wu7RGKBjxEKswvs2hHuLEpPWAxPvjroWW6nib04JA9nQubLessPV
	 1y+eZ8EqDbMTQn2IgApqHba1D7aY7e94+QA/eleCeu6yRpQwmSNNJ4XlRXMc/NWbF2qwi
	 /BxZ+GjHZ/qFx06/Noa+2SNh8i+Jzybzjq5xtZxGxTxxi2PUcoSj6E+j/zFlexh6yYRWk
	 /uQ/AxvIsDz9FItLVy0Lg6ADnVZXuB7p/hPCzMLBS4zxlHZ+oA3dsqRWbG7Nej7A9oHU+
	 SytSLjyhI4/AOZWijeBkF83iNzn2LN6e5L3fU6NY9/0SExLE3HN0RbLfBl8s/OoYb/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941662;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cIB5JXwNCNnjYNw0sgBNgXmP4S/Q7YZ4BrZ6+YlZyzY=;
	b=JvQuuTnipBO+fDw8CqkyYnBQ3IGffbs42f0+2UD3JrI6jUJECCbxHuFiTrpeBCt/oQg6
	 rAayv+Jmj//g8S63VVkAS3+TuV9yVKP9yGQkB/wLaidBoxx+15zpQCmgs44RiYF+zFJJt
	 YYiznXiPipvjYyVzHQLn+vYISW3cLzEjKVYJb7uDJSB95GvySp+1XmoBEi7CvnJZGC/le
	 m5pn2UkmvOGYA5rPT8A0BHnw9khoyDLLWQz4xdms+sO31H8MVwfDxBRI7Hf/fONvx54aW
	 NFe7Spr06WSuMQxcDOweOaXMdRg1zELKyJJHc5OoOtJDXCWOtOIcYoJJJEXGySumASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz56ur+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182A2606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nz56ur+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC2F1F00A1A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941661;
	bh=cIB5JXwNCNnjYNw0sgBNgXmP4S/Q7YZ4BrZ6+YlZyzY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nz56ur+YObzOmK+NpvC2yTFNcLWt+oIf661jLqFeyE69w4oYpXKSyAlpXgDgcA2DL
	 8y0DP8C0TEjZgQmUyGyWvYfk7Miu7rjHHjB88J2BdpeUuiTS8fg+rgfdPp0G7UYzEb
	 AAGYz4576f4YCEY9MkQsoKKkwTY5DOyWhQkDevt1SyEbPsJkRzHCry1O/dRlAH76Yo
	 fYtyb1/vnr5oERaFfsQmMJKC2JPYieRTtdMWCkGzQGweikCgqGeUOpMAMRnjXKFBE1
	 +q9lV8fOLy+Fcfsk4vftfEK50j5ENgJZF3s30S1VAADOrSV/JvbiUVHIRng39MV9bc
	 x2rUAHZ4OWj5w==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94959217274so33766185a.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:27:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH6gr+wIoFVgdWdhWnQqEFLYsPu4QQGowcUeE8wfgTlzcWTLBQDq6fx6eQfGxKNSxqWNbOCC1BBdIOCyqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Id6DWodlKiWE49InK1DBQecwvcpmXyxJjOR6D4AiAs9YQilU8
	6D1Ax9x/tu8a3bipXy5sdkpvTntwcgI7YTnmJVhjShoCL8vuKgUTCkteFk0yHxB3pNAJbEbsB9E
	iLg8oQDkmGpEnDrY7Rnh59PszaFAEpUU=
X-Received: by 2002:a05:620a:3725:b0:949:6d95:f63d with SMTP id
 af79cd13be357-94ae6df5ef1mr88859085a.25.1796941660985; Thu, 10 Dec 2026
 14:27:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com> <20261209143356.4174114-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261209143356.4174114-1-liuxiang.277@bytedance.com>
From: Barry Song <baohua@kernel.org>
Date: Fri, 11 Dec 2026 06:27:29 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yBw1x3F4CeM5Lj7c_VP3YSq+g8hEgrxf3t_kRHDnBGvg@mail.gmail.com>
X-Gm-Features: Aa3M54ppHQxiQNHN5kTKOVeTm7d-GmSBOvYRWdyDeFArUPqBbKywPRC2ZK83CGA
Message-ID: <CAGsJ_4yBw1x3F4CeM5Lj7c_VP3YSq+g8hEgrxf3t_kRHDnBGvg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/mglru: clean up redundant set_initial_priority()
 and max_zone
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

On Wed, Dec 9, 2026 at 10:34=E2=80=AFPM Xiang Liu <liuxiang.277@bytedance.c=
om> wrote:
>
> Now that lru_gen_age_node() checks the summed expired evictable size
> against the priority-independent MIN_LRU_BATCH threshold instead of
> calling lruvec_is_sizable(), two pieces of code are no longer needed:
>
> 1. set_initial_priority(pgdat, sc) in lru_gen_age_node(): commit
>    30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
>    added this call so that lruvec_is_sizable() would see an adjusted
>    sc->priority on the first pass.  In practice it was already a no-op
>    on the first pass because balance_pgdat() calls kswapd_age_node()
>    before kswapd_shrink_node() initializes sc->nr_to_reclaim (leaving
>    sc->nr_to_reclaim < MIN_LRU_BATCH).  With lru_gen_age_node() no
>    longer reading sc->priority, drop the redundant call;
>    lru_gen_shrink_node() still calls set_initial_priority() before
>    shrinking.
>
> 2. The max_zone parameter of lruvec_is_sizable(): shrink_one() is now
>    its sole caller and always passes sc->reclaim_idx + 1.  Drop the
>    parameter and pass sc->reclaim_idx + 1 directly inside
>    lruvec_is_sizable().
>
> No functional change intended.
>
> Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
> ---

This one looks fine, but I guess you'll need to rebase it once
you revise patch 2. I'd suggest swapping patches 2 and 3 to
avoid unnecessary churn.

Thanks,
Barry
