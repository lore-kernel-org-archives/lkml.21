Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022111;
	b=Do21lJbXoVJKhO0trJr4p3a8m37NOLLazLGqEWCKSepBgoaGwsD1v35XcW+0QK5i1gKX
	 IopfuaWeuXIE+nyt3COzSfYDqkmXgSHhYlbN8oq+I9hCLzIOJ8OnyPEh+ZsB5d9OzYoFu
	 55vTKK6q99Fq6PSk4PesFck4trEuvmYwYAweNYvwa1QXWfma/xxB4/kI5JIBiH1cCFHdV
	 8nO9ISLSnjmVMJ4Zg7f/UqdBe3kACQ5uAv94US/aIniTJUxFkTzO4+L0ZkD3wszxEfSJC
	 rY2qhfQV7TTozqtQbfvGPqdwLNP2LYMuDknRLZkaid8T9IWacay9t+xC5LXMip+PbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022111;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=orAQcVrwk8aNST/gsADWFYkFphjZ1vkaaGnkEt4ijlI=;
	b=aAD6YJqUY/C41UKdfMuIdwRR5AC2STPrCDmmLVIMygKiXj+BFgdj9daL64joPLJv8t7+
	 vMeFEpUkWpWBFgdM6Tr8xepe/qiz5QSMCURidR93iTxFDkZnFXKJ3lRawg7dWkwDdA0ew
	 OrWIcZnqxNbfp7DivirJpexevo1cdhBrF9ClvB6dTcHN5hLHFBx7Wl3lu5rqk9Xv0NMuo
	 oMh/L1u1vF2xBosdGW2JF5/9zGWksdigz9NdtWYqP+C8g0GQ/0vs+I5pvPKQSP4GniytF
	 m+tjdqQSb51P/eUzlTfu9oiZcHxwWzJZwu2ri9cYT8lkli/bfVVtzW7uXDdyP8arWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU31ZIW8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D9A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jU31ZIW8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 100E81F000DA
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022111;
	bh=orAQcVrwk8aNST/gsADWFYkFphjZ1vkaaGnkEt4ijlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jU31ZIW84Lm/5NFeo4xN+6PpCQehieHrO8H/SYHyMBKBgHzMbyf2jTEOqhCCGczaZ
	 z5BbELTQjhtiHd3wbEU5kZUdlX5KyEiLoW8Z3y5NH3my29VR/+8O9T51DKwwNhgi2Z
	 sbjFfHfh7zsTgh9+ntLzbcMGIs22N5lR+YW/YrMpff4dbLytuhY5OkRAd64bwRH3uB
	 JVOmARm4iz0dnfK35R7i4WHJRwW+cMQv+dQJsumIZAKThw+P5oiU8+JB3N9yrtUInU
	 1cxOfFu9vFYMfW7leFSorOWFD2pQlHxnnOic16REHFxj/KMHq1aKXV64qbzcwUna2+
	 Ohals9mROeEvQ==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952a565e2b2so108070185a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:35:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaBBXAU0vybSs1YxEdvifkB8NCxPpF03epnkjD7gp5NoGz+Ec8k1qK//tFhwCbLik+lfTy+dlq3GIdUAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS5VWiOZrFdcb1aNLtTrxibfhTSWzCYEu0KWMXYRBuySavq/He
	U9orL3rf98ZV1/zKMugSmBtoUs8yun4spLEeK+8+mj7BPCqzNtNbZ6ufMuQRTqO0Wy4wDfX5Lkp
	2BonGcopFabIbGxnU7uPkDHbcDvyHN7M=
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id
 af79cd13be357-9562e0f21famr876914685a.58.1798022109984; Wed, 23 Dec 2026
 02:35:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 18:34:58 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
X-Gm-Features: Aa3M54oonLZ5VdipZSLXr1l4holFpD842zqaZ_AffUUAXAJnH1oxlPxnTtLJgKg
Message-ID: <CAGsJ_4zFXUzM2Y1y-eNYvRTBJYHmdoe2+g6+ukUXFm6Bnz3vxA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Chuanhua Han <hanchuanhua802@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Suren Baghdasaryan <surenb@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, Pedro Falcato <pfalcato@suse.de>, 
	Jann Horn <jannh@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 12:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wro=
te:
>
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > Series layout> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > >       VMA and the walk, so that the new walk can call it directly.
> > >
> > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > >
> > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > >       dropping and retaking it for each VMA in the table.
> > >
> >
> > There is a lot of hand-crafted VMA lookup+walking code in there that ma=
kes me a
> > bit uneasy.
> >
> > Does it really make sense that vmscan.c implements all that itself?
> >
> > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> >
> > From a quick glimpse this is open-coding too much in vmscan.c
> >
> > VMA (lock) maintainers, please have a look if/how it should be done cle=
anly.
> >
> >
> > Last but not least, it was raised in the past that we don't want to mak=
e MGLRU
> > ever more special. What's the plan here?
>
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locall=
y
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.
>
> Once mentioned this somewhere but not every one reads every lore
> discussion...
>
> https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52Zbf=
Z-ffEQ@mail.gmail.com/
>
> But I think it better be done after the recent cross memcg promotion
> from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> with them, and the implementation may have to change a bit after that
> two series.
>
> Also add Barry, Baoquan here, how do you think?

Hi Kairui,

From my side, feel free to post the RFC without taking cross-memcg
aging into account for now. As for the PUD filter, I'd also like
to hear Baoquan's thoughts on this.

How to sequence these patchsets is a separate issue, but I'd be
really glad to see your patchset early to get a better understanding
of the full picture.

Thanks,
Barry
