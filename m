Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700024;
	b=TxOEORnxoKzsyYbSHgfDF/budVJa9coZlyipqb+nNdihBRLyNsHBxFzvkj7I1ryasLwX
	 yjf2188qLK1KEniaKqgSHzk8fyuMia2BHKSfU1mDwWTcz5ECM7F9+nb3hC6+vWeqj4XxE
	 PMzDnsqi9T0cAHKtQYvoCwqwdO4bdsVsIznwf3oRHtCxd8ejdCA84oJ2unpfSMQw3EkHf
	 sq0qNlyLVu+0LacjlPLexTGfBkUc62fiw0BwS0k6JsBXNHf/kTrMX3PwLqq5qukhAoGsL
	 0tN7yEndSXGQ0oOnLPQ+zq6pdLPiX/JsFHTLvvCFBJeNTmvfswZQEcC7EAleANVgX8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
	b=huVw9EnfgEIeOWQXjzzfjUYbcEbCzFUMJSAOgEpijjMJZP3gJut3ILXs7ee2dAwuuHBz
	 pHnAhqmrUyPRdhBYf9WPsk+UPy9FiLN4loAm/a5s4WufeKOJlYwW2qytzZJ2DG1Ihn1Ru
	 LpD9nrnubJPpPc2QBRwBk4kTn/E047z6rKonO/p7MjAqHcGZ1zos5aScDLkdyzG7zsvEb
	 3CE4kFC8OYBejh0jAnZIWE9o0yISkyZtkktaIspl+g2Behv9bgojidlpdgh7pP1NWX0RU
	 gT/d/bGEZ2hKqSZO4HCq7DdD539eE49mf7vBFgUruy16mT97ZYf7yJ0+KGFhNHA+0Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFycDHyw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2679606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2679606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LFycDHyw
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55be673e029so103501cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:20:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796700022; cv=none;
        d=google.com; s=arc-20260327;
        b=GwD7TmzBzivNanXmgdURmdS4V/9r+BW4BJR5JBJ64nKgUpmceF8fk9b30EvF+vZmlz
         VlDYD7X7baYErIwZLzUjmeEGlbB6xKxhk0wjITEUHMAZWTzNCipQYsvSAsKGmWb5D8JX
         t6swyfvNo/sEV8sR6YyqxmTXseRT8IGB+a1A0s4hfTAUK1TIn5u234VMyYSQzcYffN0n
         GfcNnt5gyV1+JN3lcHpuXk2z4mRp6nuWw++vR52wpaaQlCHuBu99XgELkELlC0S5Y1h+
         6cgrCSxTrUYkCXgshvZdQNEc1rZUemCumqa1HyZHtwf0sjVnM1zN9mGabWmOYL/UOJtH
         6N0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        fh=WDgYvocVSQ6RbXZUwI/OobtbJ0WNZ1SYpFfpRq/Ts+c=;
        b=Mmlkva7NeEOqgkS/8Vd+kv1ckr+uwOUJY0ghhEv2kPcC1mlQym8lZZdgwNepMObGmr
         DJlYnFwr95i1z0w+qxpsA6QN0N25KqFh8w82ngWA/FMqBeqfABn5egD+N8smqMJ+xaPs
         nalm+fBF9N3qCY40JjqAT7A8deWSV64rE1O/twfRA+FeaLhoeGacZyT7TRkzC0xNNF6i
         f1osmjwlBb/2tKEmoEmmL82J21Tahklxo16QEk/KMkz0lHW7HAgNOh0FFotlyaZ5WL0K
         0ZWZiZfJCeQ8+65bALpUYTtce0UNtHbyy53iGUFQFMCWXerc1Fq0/DyT0PQ6ObZ7GsFS
         rIPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796700022; x=1797304822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=LFycDHywuvWCfEVpOM/AUbi9m8V6YFbTxLa8iu6GlJo8Z3iZSY8Q3Pg5uOMOEBvaDg
         eff9N5gaDXdfLp9Jks1DIVI2dZ40ck2CdUhGwf7ViXNrf/xH7GneoNvYwQRwtLT6KEPP
         h+TFcLPEyUCSvOKQxSQ1qWQAc9xmwFdEFEDSDUHiiVGMI6DVGhwNNvDj3lSON6KrCNXK
         blY3zmmAVK7kR+TwFv29yVXVAbwM63pzaLb3oArNd8eSbqICTkRl1WttIxyR1agSHmfd
         MEDgiI+P3adaVYOIXPXYXnHK+ctN206xumaDc/z9vCO5C/JjASJ2tIRvAYKNvcqQUUvX
         dotg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700022; x=1797304822;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZDeMuCysnxWfK/9VKgV8Xc/nxCojuXKT+D5G1vVju0=;
        b=PeMq9wZt6kzaCZvWvAm94jVP0s8nz6B0VYCRiENlAwxqFRkaaZMaGrrCmht8mIBe6x
         wh+TIQvfciZYhRRi0PRxUcwl9FSazuu26m/thkvUTpxrpoONP08pK9uxfSlsCdBY+ydx
         Ed/Rb+ClLR1dzHvy2D0rpydUhEfn+4q6yMVAxw6yyqr98ycq8bLXtnTR7fgvEHyy3BIK
         wdhm9nwg4PfPD+Z2+nPHnlXfHzmjedaZ82vt/LIm7xWbRz2zDw6P+foB7fYslVNRU9Py
         tJZwpYBFgr65MmWIX+36UflzY9Fup6niSX7h3Jc6gIvtksFzco4cwYz2F0cr/tM1XPx/
         A9cQ==
X-Forwarded-Encrypted: i=1; AL+hErFqW0eZE9eVUCjCBHHRDqQeKBLU37wMBH9hoBuKebo1ULbOnUwzPdmthqMx9h9IRMNKDqcPqnufhGtEPb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+y7Z72W7DGX7phAWL2KbczllH2gC7DWBCo06IYie0fFL1wx7rr
	Whn9L2lolOzk9pBQYqhKbVA5CZohziNI+0gPiw8t3Y/KaxPjaLsG04+mkrDmqmhje0ih76pHwdH
	5JNGozwJQqGy8TJ5Srp4t1bKetU9W1tutz8eCcfdu
X-Gm-Gg: AZFdTZdFVBPVbVQStFM66j6q7SJHaHPWiDVzXO4wIA9Z/IPntt3YHPFubJP3cNQMpUp
	v23P+axKBf3ZGGlRnvxp+c2wxFvfJDJGtsk9o/NVtXYsXzJdrD0ILt+xBVUhXwx+1j67VV6IJAN
	PlIZ3z+/2KgaFkPR33jD8PcbwMlNjzVKf3P1qYf+NexIIDNpyN3mOgnwH0QoPEATVBYni1olVwb
	cNbJdbW9/JznzxkG6+o0XUv0JWVxUoHuECH983W2bVKhmTFbaKTCCHlLdKNP0J3WnIgwOTeLM71
	QpKgZ7JJuFlphBxWHaveKf1xmJ52v7A0VkTuRKT0LUzc/dknlLbu9SU10ICb6HoGnGOFJPncefP
	qoLq4Ie3ZJE0Akkl1vBaa+YZPFVlKzBrN6SAG2phVHpY+Gxqe52HC3Qyrw5KWjI4E6NqzhYuJrV
	drI2ohoHXTicEiA1Af
X-Received: by 2002:ac8:7606:0:b0:55e:6ee6:d0da with SMTP id
 d75a77b69052e-55e6ee6dbf0mr442991cf.20.1796700021149; Mon, 07 Dec 2026
 19:20:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Mon, 7 Dec 2026 19:20:09 -0800
X-Gm-Features: Aa3M54p0JbLqtbuMnfGHzn_r4qdd98eUbfzRG9xaJ32hXhxmpIbkCOVLujt5gGc
Message-ID: <CAJuCfpFJszXAKgoHiAVRGrfC5A1Gi3f-OqgqSdepgpArX3vqJw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] mm: add try_lock_next_vma() and use it in the BPF
 task_vma iterator
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yonghong Song <yonghong.song@linux.dev>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Chuanhua Han <hanchuanhua@xiaomi.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Barry Song <baohua@kernel.org>, linux-mm@kvack.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.c=
om> wrote:
>
> From: Chuanhua Han <hanchuanhua@xiaomi.com>
>
> This series adds try_lock_next_vma(), a variant of lock_next_vma()
> that never falls back to mmap_lock and skips a VMA it cannot lock, and
> converts the BPF task_vma iterator to it.
>
> In the discussion of the RFC "mm/mglru: walk page tables under per-VMA
> locks" [1], Suren suggested a lock_next_vma() variant that does not fall
> back to mmap_lock [2], and Lorenzo suggested modelling it on the BPF
> task_vma iterator and naming it try_lock_next_vma() [3]. This replaces
> the vma_start_read_rcu() helper from that RFC. Suren asked for these two
> patches on their own [4], to see whether they fit his planned cleanup of
> the VMA locking APIs. I'm happy to rework or drop them in favour of that
> work.
>
> try_lock_next_vma() takes the caller's vma_iterator and an end address,
> is called under rcu_read_lock() and never drops it, so the iterator
> stays valid across calls. It locks the VMA the iterator found with
> vma_start_read() instead of looking it up again from the root. Since
> vma_start_read() leaves RCU on failure, it takes a nested
> rcu_read_lock() around it. This relies on commit 44926897b6c2
> ("mm/vma: drop mm asynchronously in vma_start_read()"), which is in
> mm-hotfixes-unstable, so this series is based on mm-unstable with that
> commit applied.
>
> Once locked, the VMA is checked again. If it was detached, or no longer
> covers the lowest address of interest, that range is looked up again.
> If only its end moved, the iterator is moved to the new end. So only a
> VMA that cannot be locked, or one mapped into a range already searched,
> is missed. The BPF iterator already skips a VMA it cannot lock, so it
> keeps that behaviour.

Hi Chuanhua,
This is very much in line with my planned refactoring but there are a
couple of changes I want to get in first, which I think should make
these later changes cleaner. I started the refactoring over the
weekend and I think they've come out quite nicely. Let me clean them
up this week and I'll post the first version either late this week or
early next week. It will include try_lock_next_vma() function which I
think you will be able to use as is.
Thanks,
Suren.

>
> Patch 2 has the numbers. In short, a debugfs microbenchmark of only the
> lookup and locking, over one-page VMAs (the worst case) on an
> i7-14700, goes from 68 to 39 ns per VMA at 5023 VMAs (-43%), and
> -38% to -45% across all sizes, with turbo on or off. Under KVM, a BPF
> program that walks all VMAs of a task with bpf_for_each(task_vma) gets
> about 37% faster at 5037 VMAs (504 -> 316 us per pass).
>
> Testing:
>  - Performance: the microbenchmark in patch 2 was run on bare metal
>    (i7-14700), and the end-to-end BPF benchmark under KVM on x86_64.
>    Both only cover the uncontended case.
>  - Functional, on x86_64 under KVM: the BPF selftests iters/task_vma,
>    bpf_iter/task_vma, task_vma_dead_task and find_vma pass with
>    PROVE_LOCKING and PROVE_RCU, with no splats.
>  - Stress, on x86_64 under KVM: a BPF program walks all VMAs of a task
>    in a loop while 2 or 4 threads split and merge random VMAs with
>    mprotect(). No splats, also with PROVE_LOCKING and PROVE_RCU. The
>    iterator resumes at the end of the VMA it returned last, so if that
>    VMA is merged with a neighbour in between, the next VMA returned
>    overlaps it or even starts before it. This happens without the series
>    too, at a similar rate: with 2000 VMAs and 2 writers, without
>    lockdep, about 1 in 10000 passes with the series and 2 in 10000
>    without it.
>
> I used an LLM (Claude Opus 5.5) as an assistant throughout this
> series. I have reviewed all of it, double checked the results, and take
> full responsibility for it.
>
> [1] https://lore.kernel.org/linux-mm/20261201131135.2914944-1-hanchuanhua=
@xiaomi.com/
> [2] https://lore.kernel.org/linux-mm/CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=3DYRF8=
Qk5tWLck3uadgKFWA@mail.gmail.com/
> [3] https://lore.kernel.org/linux-mm/aw_fpcuaRgHvMhpW@gremlin/
> [4] https://lore.kernel.org/linux-mm/CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7z=
kgFRMwHw=3DcEc26w@mail.gmail.com/
>
> Chuanhua Han (2):
>   mm/mmap_lock: add try_lock_next_vma()
>   bpf: use try_lock_next_vma() in the task_vma iterator
>
>  include/linux/mmap_lock.h |  4 +++
>  kernel/bpf/task_iter.c    | 44 +++------------------------
>  mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
>  3 files changed, 70 insertions(+), 40 deletions(-)
>
>
> base-commit: 7d1a16abe4cc5dccd21e3d6262e44433a5885d27
> prerequisite-patch-id: 5dff458c923da4b2ce990cf4e1f009e7043d88bf
> --
> 2.34.1
>
