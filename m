Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935137;
	b=AjaKmT5498UmG8jMajueg348tZss9X9gn52JbdBwQSjwws3EqvI/EHfRy2IzorE8LBfp
	 vAyzRBidrP2HNYTEEKAkJ34RIMa7Cg9iiv/OkicaMYs5oEsl81lptKJK+27HobCGGWZJH
	 XJJSDa5BfEdHYksc/IzYxl8bswf2gpveu7dHOrDStSxSkVmrIhxJxLDgMrE99StugT8pZ
	 JZTdMBRftFyr+jfh5sYBEyjbwiW1owL937flqzEJ6mNFvMow1yiTgqY/gPZ8UPdLld8Ac
	 0FHg5l7d5fSBGLnqZLLPeDeGGlGaMiJf3Yxk63BTiF/lJRudgjsA+HsYnPcVc5zXZ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935137;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bcprv9IoiDkVQJVThuXJxN2SgWa/g4y/pllvbWLs7/Y=;
	b=GPDVkAd/TnNFt4Emp0qJCj5vULsF5oEGwx6Aka6FeXip4c29DIfXU7pMPGN+SSfabOUC
	 Wi5Nlpp4mM5TFLxdrJg8AuFkUWx0TT7Vflrch2kzWd6MhgH8dUXMB3X6cBoKTxmFBbKwK
	 0yE4R0VMdJsnhJ4sP5e3T1tRLmG26slwHeaGuy1BIsEyTkUplQ6thsJNIpkazkUPFyYAI
	 Y6UDV6tDx2nVi5SXzeLh96Gh045UuQ/W4sqau4e/objD3wzPyGRM1DEP/Wh5wY43rc56T
	 J7a7vbF9xxQIYzVsL7DUQhsHBIXiu0W0GYwKYEwWnGhUQU0BHJQOMDjQk4bEag7YuFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iktVUoY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E5C606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iktVUoY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923E11F000DE
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797935137;
	bh=bcprv9IoiDkVQJVThuXJxN2SgWa/g4y/pllvbWLs7/Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=iktVUoY6aJMKD96cy37AGRx4V02a0e8u1s0BbJb2c2GEx+pxdPitiN4qrfdC9ex8B
	 YR92bSc2IRy8/Ac2TD67+7f3QYzDzr6u+YcpqYcpBbQBBmCJYRZ2WGJ431amsayn3w
	 5W1RsEvLp/VASts3q+gRz28PPVCmYpciGH9SuHE/KlqTy1YxH/QH20G8xi7ImbG2sf
	 g/7HyHNa2P5pN56WYbj939x9FCn4MuWItLdKbcxYFf8NLs22R2G8SQA+JWWP2V4Gtc
	 9Nj9bDPsuNfQhNkfdFTTyzkJklXTcc1UMH6rfCT1m4VY0LJc+eOcgEhDtjRrBV2lI5
	 ZPGvqhafKFePA==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so65800185a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHGJxS74HPLxP6BlM/ComkVam0daa/OCnPYzrV9pbDsxN46A+WIlLvEEI9Ehs4pe+Z3oXxAPiDqfnujJkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD4tb0HyC9PxJv+ZO15MUrZOqBBfq4JA8wvYfudvjIuDrruKI4
	BUnM2DEX/FnqwgErSyKKl1gQe8siCKne0JER6atDDImiqM0OIUC33rFaXMpGnLW5pju4AbtKzFD
	6dEU11Qtg4Y0DXvPSr4/I9CB1GakZUcY=
X-Received: by 2002:a05:620a:4606:b0:955:7112:729 with SMTP id
 af79cd13be357-9562c1f1af6mr255207785a.58.1797935136802; Tue, 22 Dec 2026
 02:25:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797540904.git.chris@chrisdown.name> <aecb4711f69942b318211b87becbd12accf42f87.1797540904.git.chris@chrisdown.name>
 <CAGsJ_4y_5wLjg9EXB4_K69R_r_Xz+HjvGQQ+LgiZ5ijNiErzRg@mail.gmail.com> <ayk65K650irphmo8@chrisdown.name>
In-Reply-To: <ayk65K650irphmo8@chrisdown.name>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 18:25:25 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
X-Gm-Features: Aa3M54r4BR3ZPE6BuZvFrCY2FzyV9J3vcOygygSO7XBrzA7yCMPGtsuzCZF4io4
Message-ID: <CAGsJ_4xJ8T5p2Yj2HULYv2pdpB2zyUZzaBQ6t4kdjdWTUcnsyw@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm/mglru: actually full walk on memcg_full_walk
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Michal Hocko <mhocko@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	David Stevens <stevensd@google.com>, Ridong Chen <ridong.chen@linux.dev>, 
	Thomas Andersson <thomas.andersson@gmail.com>, Yuanchu Xie <yuanchu@google.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:42=E2=80=AFPM Chris Down <chris@chrisdown.name> =
wrote:
>
> Hi Barry,
>
> Thanks for reviewing!
>
> Barry Song writes:
> >I'd prefer to avoid introducing shrink_all(), as it could hurt the
> >tail latency of direct reclaim. The current memcg LRU is designed to
> >reduce reclaim latency while maintaining fairness across memcgs.
>
> Hmm, shrink_all() only runs once do_try_to_free_pages() has been through
> every priority without reclaiming a page, which is also where the classic
> LRU switches to a full walk. kswapd, and direct reclaim which gets anythi=
ng
> on its first attempt, still only use the memcg LRU. Maybe you could clari=
fy
> your concerns a little?

Hi Chris,

We've seen complaints about classic LRU on Android with the per-PID
memcg model, where a single phone can have around 1,000 memcgs.
To ensure fairness, a full walk continues scanning all memcgs even
after the reclaim target has been met, which has been a significant
source of long reclaim latencies.

We'd therefore prefer not to reintroduce into MGLRU the very latency
issues we've been trying to move away from with classic LRU.

>
> >So I'm not quite sure how reclaim could get stuck with an empty old
> >generation. Could you elaborate on the scenario where this happens?
>
> Sure, it can happen in this case:
>
> 1. shrink_many() only walks the generation it saw on entry. With patch 2,

Regarding patch 2, David's approach [1] makes lruvec_is_sizable()
aware of memory protection, whereas your approach is:
+ if (!sc->memcg_low_reclaim) {
+     sc->memcg_low_skipped =3D 1;
+     return MEMCG_LRU_YOUNG;
+ }

It seems to me that the two approaches address closely related
problems. I wonder if we should consolidate them?

>    other reclaimers move each memcg below low to the young generation as
>    they find it, so the overriding attempt can finish without reaching th=
e
>    memcg which has the memory.
> 2. The walk is lockless, so while lru_gen_rotate_memcg() has the last old
>    memcg off its list and hasn't advanced memcg_lru.seq, it finds nothing=
.
>    Then nothing is skipped and try_to_free_pages() returns 0.
>
> In terms of actual user visible effects, if one only applies patch 2 on a=
n
> 8G/4 core host with a reader per CPU in a cgroup with memory.low=3Dmax, i=
n my
> tests, around 150 of 360000 direct reclaims failed and 4 of 14 boots OOMe=
d.
> With patch 1 applied as well this does not happen.

Was the OOM test with only patch 2 applied based on the latest
MM tree or mainline?

With the latest mm-stable, we can reclaim even from the youngest
folio generation, which should help avoid some premature OOMs.

I'm also wondering whether we could do something similar for the
memcg LRU, allowing reclaim to reach the young memcg generation
when scanning the old generation makes no progress.

>
> >Does the problem still occur with David's series applied?
>
> Yes, albeit less visibly. With that applied we still have shrink_one()'s
> behaviour around skipping a memcg below low once and reclaiming it the ne=
xt
> time.
>
> I did a test with that patch (rebased on mm-new). Even with it, I still s=
ee
> low events in runs when on MGLRU whereas classic LRU has none.

I'd expect lruvec_is_sizable() to return false in this case
with David's patch.

Or is the problem that we've already attempted reclaim in
try_to_shrink_lruvec() before calling lruvec_is_sizable()?

Anyway, with Christmas and New Year approaching, David Hildenbrand
has encouraged everyone to take a break [2]. We can continue the
discussion in more depth after the holidays.

Have a great holiday season!

[1] https://lore.kernel.org/all/20261208-mglru-aging-fixes-v1-3-7005cc8d3f9=
f@google.com/
[2] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel=
.org/

Thanks,
Barry
