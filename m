Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796216888;
	b=twNgo+5lqivSVeiDYwg6dJeH2q0zR/srlDsB/M7v2QEHPXlD9aPPUopk8djhl0fOBcXM
	 nWefdkRCd9Ye2VwU1+19qME6lzipu+0DiPILRyd7ZvHwXsVG2xrCTMSsCwveNNjtkQSGL
	 pVkIzM6fvCsKVsKxioLJaEMt9pPQeDRrmdCH7DbXjIdHi4Z4CfFIIhD8RFboUpA8YCEbN
	 Pp3hZcDfxCwIP0hIWReJJD92YXT6Owkl7y69ojiPRwLUIyGUiIPKRPX29Pun7WiXO733W
	 qxcEIMNdIw22Y5IMaOW+XZwSfoae7x7FXxbQ0Glfw85wxLipUETLJupu3BznSMvCueQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
	b=mcHshsFn+Beaj6Npf2NZYNyph66ysWuKUufFJ4Mg0x1R5dbzbdwwhX2ImdLHdAJ6jC5Y
	 f3A92HBhTv5CcfWq1S6fBYlqHJ+E5dCov5VrPZZvKz51XSoPG1L1AmXzQePoHvp9ojhYf
	 JwH/8CL/ZfNkVUOWHwaj3PJ9dQPLwmmGL9yhX+jtLpR82ulDI/tLnT1qhZlPTBxj6TbCO
	 w88kiY19P3HxE65xG/Tv64xUAXMQ5KjrFlRfTut13oscB1WPq5ZIQfpF79GRPhj3RUKUS
	 SOipipoQ8YYYu+ar2m2Nch7P57Kps3RBDuuSUkFlYowoR0piQriHSwe6MBCE3FPHA2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjcMh6kZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C878606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C878606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjcMh6kZ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3597019ceso298236e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 05:08:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796216886; cv=none;
        d=google.com; s=arc-20260327;
        b=n/o+TW1fZ4trKlHH+EA2yLeUqDRLcnGAv+ckfqSy5LF2xi9JQ2M7V/5xn3D3GRXDE6
         v11AxcaXlWFZhcSR4DGnqJk6M3LdFUU9/dCd1uvIKDrB4YDLrZeY5qXae+v7Ue1Zyz//
         TZj4uulh4YyZCFgzLqq3KrZkOdfhLlfChOw+xVcuRkLTPutwQ9L2pBQld0aKnWls11P8
         KRSp1ybfsyCwJDuxICo+sZldli4eOj3QbSU7oMIdy3eLxETN1WfHxUJpwkheCo1or/pK
         7HU0NA21BvyOWouCJd3JKd5slOWsyaWHBH7vOGT1uXDMVu1u7ibhYU/rOmWedtr0I1D2
         P5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        fh=N4vm+zAeduTXGih76OLS6eVFsYVsGzOtZ7Z/wgDcJUo=;
        b=rnDEDoqe1sN2iMXkNt4hRSZcL/2KAXqbcXbYvM1Y31W9SzCeo47pZ6ljRFjLjcLHsv
         IaNKmK+hfMSbf2g3Yn5PzA2mEoibHMQp7fGVAqQkUV5Y/i89nq1yooQJEJo2mjZZQecj
         YdUlNtplTKcVI3rniPseIsLe57lv4np9Yi/aPX97q9RQkbr6aDOtE3z+gnS69axMwvbf
         NR11yNw0q5ZDXslPTag5MRPxYRtOX5K5j+TVkD+LmOoSpvk6odGeufslt87o0HGB3Xt0
         QSn70P8RHVO1nlUCeLGr5H+dUZmtnSYmwKO5TZTlkTenBCUtPhyrx79BBvFwMnmwygZW
         lE6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216886; x=1796821686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=tjcMh6kZzT/Blep9t3+FZQVqtnLzwhT6hLjUNRO0CY/4DxQKN+/zkRKpUQzFWTA07J
         2diKVL20g+kFOjNjlmVBcaLaCcK6PvGQctZFxUzrSZPUHkUFz5ELq0Jfjj7tx540F8Jj
         exNKufmp4bvHutRyZNzW26wvaXmMgarPaCQ0mXUydKRHQfx0W8yqrVFqBRXO7aSJCYH8
         UCV8SH/jXWPDDARAD7wGTEiTx58X8sprfjvJTb7yFXu+jXENpQCUbhrspr2w40WIA9zn
         J+sW5zAQ20cDcyxczUP4Zc5/CKOVKLeXRo/k61n+YGIQkmooeQ3Fhiy4tvZpVAnNafm6
         Nb6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216886; x=1796821686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBoOwV7ZoWo3OY2or5QA23nqptVWsXkcc8tdBEMP6H4=;
        b=0uq+KK0xDG2bsjMbF2M0Pe5+utKYhHS1bhHAEGm2TJXPvNY1d7p8+LwgppA8wf8BC3
         JIXS2VksewsqgsB/4twwy0zOHeN1FvH3u/JuZ7q6B+WoMSnxpUjD3xkrAnlNoXISeC4f
         QQVcxNhHQoYR1vaJ3IbEY7xvdL7ynWbhQyXzytE9uTExKoXcbjStqPBgXMWJVlhcJGOe
         QjhGZwRkvO/L/mmyNqYlBaYlUTyr4q3BYa69iASGekkZ5U1iIDsNLdf7E9/gfD069TcQ
         99JUNKjKQVOqBC37dDA4mRF7epK2L/v+hqp2Fakawrqq9+FEc9rtap7vgxxUS6uJ6k/R
         xhfA==
X-Forwarded-Encrypted: i=1; AL+hErE/gSsrYTT7PGpmUBQDe4RMF4TPLBfokEnsKGdlpcxaGv2GkK5Fso8xYU2tbP22mxU4vEfAGKxzDjw9nlE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LVb1/46xXbk0xvdoz9lbzBAZfRSC3VF1p32VobbtdrQJpXp+0
	HUsOjznwz5tODC6LTkcXva9knN+jtGt7CopFEZTwMH2UKEfc9PXq9ND5f/ZARKJECulcqIhwgeg
	ctk1WslmWRLZzVnyN40m+As8WJnYJmY0=
X-Gm-Gg: AZFdTZcUEhaeT5DG/P0L04B1cmf+InLPKryIWC+/ryMGOdLCmD7mGlxvdeO3MBIq6wI
	90h4bWbCNEhaDPozKDc7wigWUzAWZPg+eniv5jvYPf5Gy6qhzYkWTLivm/11qP0x05BeDYqrPa/
	BdeVlVv0QLq4iG9jgIS4RFc5JpdXpJEi50d4M7nr/06hbj4RXmhuCARL59cLGwz5J1PgpsPUGjY
	xFqxKDR9TEG9Xdrx8P3qJQt3Xbevk1gySf2QfA0TfzdfeYTE9/hJqpCI4gbZgVPeRzBFZvK0Guk
	F6P1vfhA3ipGFTw6mSQZbmZpCaaykYyiXd/ydrzFyaXFti0OocTs9pF/zMJDrs7ADHU1XxFvnDA
	tTm7KDWyRuqKrH/jk3GXFZ/7mWVUHASO1aa+Gn5Vomc90bN2XG/gvsQ1PXDTh
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr15539336e87.2.1796216886238; Wed, 02 Dec 2026
 05:08:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201131135.2914944-1-hanchuanhua@xiaomi.com>
 <20261201131135.2914944-2-hanchuanhua@xiaomi.com> <aw7IZ8i6pz9yHEYH@gremlin>
 <CAD0eUrbpyNFB7nRRb5g-SothGPj41CScx+FL+_W29N++OSbOcw@mail.gmail.com>
 <CAJuCfpFP_Zno2pN9GkUGJFKpjbe1=YRF8Qk5tWLck3uadgKFWA@mail.gmail.com> <aw_fpcuaRgHvMhpW@gremlin>
In-Reply-To: <aw_fpcuaRgHvMhpW@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Wed, 2 Dec 2026 21:07:54 +0800
X-Gm-Features: Aa3M54pKFq-i8VHyZ33I95TsT0V9TiVzLNJK2Uuz0AP9CLaNQPxD3-Glb8mIL-4
Message-ID: <CAD0eUrbLY_Jq7QX+c8Qd71tW6RiaX20KaDnVHhCYRoTyhhtSWA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/5] mm/mmap_lock: add vma_start_read_rcu() helper
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Michal Hocko <mhocko@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 5:10=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Tue, Dec 01, 2026 at 06:49:55PM -0800, Suren Baghdasaryan wrote:
> > On Tue, Dec 1, 2026 at 5:24=E2=80=AFPM chuanhua han <hanchuanhua802@gma=
il.com> wrote:
> > > I did use an AI assistant for this series and should have said so, so=
rry. I'll start with smaller MGLRU patches.
>
> Thank you, I appreciate your candour!
>
> > >
> > > The mmap_lock waits behind the MGLRU walk do cause frame drops on our
> > > phones, so I'd still like to fix that at some point. If the MGLRU
> > > maintainers have a preferred direction, I'm happy to hear it.
> >
> > I looked ahead at what you are doing later in the patchset and yeah,
> > that's definitely not something I'm comfortable with. Lockless VMA
> > walks are quite complex, just look at the lock_next_vma()
> > implementation. Speaking of which, from a quick look at your
> > walk_trylock_next_vma(), I think it might have been much easier to add
> > an option for lock_next_vma() to not fall back to mmap_lock, which I
> > think would have been enough to fit your usecase. I didn't spend much
> > time exploring that direction but it might be a much simpler change.
>
> Yeah I agree making a version of lock_next_vma() that doesn't fallback ma=
kes
> sense, but I think best way is to model it on the BPF user, i.e. replace =
the
> open-coded work there with a variant that permits it.
>
> Then obviously others who have a use for it can do so.
>
> Maybe try_lock_next_vma(), since lock_next_vma() is trying to guarantee a=
 lock
> either way?

Makes sense, thanks. It will take me some time to get this right and
measure it, though.

There are two things I need to check for the MGLRU walk. In the RFC,
the walk skips VMAs that it doesn't want by their flags under RCU,
before taking the VMA lock. It also moves to the next VMA while
holding a PTE lock, so that lookup needs to stay cheap. I'll see
whether a try_lock_next_vma() that works for BPF can cover both.

>
> >
> > Also a side-note about drop_mm part in this patch. In [1] Lorenzo
> > recently changed vma_start_read() to use mmdrop_async(), so that
> > "mmdrop() is a heavy operation" thing does not apply anymore.
>
> Yup :)
>
> >
> > [1] https://lore.kernel.org/all/20261124-vma-read-lock-mmdrop-async-v1-=
1-257f99f551de@kernel.org/
>
> --
> Cheers, Lorenzo



--=20
Thanks,
Chuanhua
