Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798069324;
	b=g/G6lwQr1SJt9HKbCCaap0bt1GXFZzZk6KEsnnSq89HNxuKRhveECnpQ65oajzgEX48C
	 SKqvmCr6CPUs9bHOQ5LiHP2hVsuX0nRrNqs/3CzeL5m1z4fJmscErdvfYRHvsfyWESPtE
	 QU4FqwG7UUjsBxb94Vmgr7tBj59+aydrBreQeM4Qh7mlgmCc0yzc8CWlHknqsZ3Ss4bVv
	 PU0aFdgaX+GMEsLwCFirnHUakFHF51rwf9o1+AVVWFr/xXcHS6jVsqFOHyg0clczvIME5
	 QQ4lb9rCPnWLCpy4vXgONKJgleVoTTu/9stFnH5u9wYtNE59Hs7MT0Z6RDgHOm93acQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069324;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XKT+eZpJnT1uK2guzSMfDnE/C7oAVm+oHqeLkPfRzYM=;
	b=2xNFe1Od0WxNkqLe2xOtpY577VwlxGSbI+8JoKDVNIubkDqRo8q+r6eltnmTSzSisRY8
	 0uZY4nWVmk7QmiqAC3io6ghlz7c+OOiCruS5oIETL9U9glDo/N1gogkmzyyQgKJ0DHvX4
	 72ajEsVbqSV90FtcpvrR31hV2Rgs33nCInolAhzP0H6uKRvQBdmdFEg13GSRosxuH7n3U
	 078sHo/3HnFOUctn9PWWvHRT69MpaIG823aa/VhJV1Wa5BuiozaRSe8egzkvmkRbKwXSZ
	 j/wK/ewk+RMXmGMCv1wngreTzPtZp7OQGSy5RUTPQx429dUvAhDtMGNItnc4OHuAscg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSn6r2lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7A1606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSn6r2lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8973F1F000DD
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798069324;
	bh=XKT+eZpJnT1uK2guzSMfDnE/C7oAVm+oHqeLkPfRzYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FSn6r2lb/ijJ8C56CJGSfj9uaoeFRbT5ctqs+YqtYb0WPEN5A2wgKrVbqWaow4M/H
	 ZWvStQyLOqV8CLRwwteMckCXNhz4V6VzVRJwaPwaC/b49nbOB1JWJFqKHkXZiYy7Xy
	 5YbeHAvZieCoOKTeHzjndl6uYjVLqkXo3ZyZCMidloUOOghqzb5JyNm5o9qLzHkvYC
	 AksZeDvBcDuwn/rtFkrjBfi3WtUUMillooZoiuqR4vjIy3Y6BqfPc/tE6iYtexn3v1
	 mVD0YAB/NKE3nMcjL/LTOVoQRM58+pNMR0aj6gf9PEbNfWelapWwnXrnVEeYtX4wg5
	 HSetJbMAcp8Xg==
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95284f2cf2aso210562685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:42:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE5ud9m3c7LQW/nQUUCnEDNZBWCm1OjybV6BcBtaULEcmm3dRa9MFqnu72jbFAVi2xXrYA6aQk7ojJ86FU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS89XgObyFwAKI4w6Kjq7AnrHE9gvqkRl92jXndy2CxCQWHQVg
	quuhxolHs3oUn9REOmglQ1OnLL9AfroBdjKPJf4IEKBqaSqcMbdx1WYoZNyi3cwGR0R+Na7QhqN
	vhIuC+H6po5Uqnrti/CeXQDKp1RcXQlM=
X-Received: by 2002:a05:620a:40cf:b0:94e:160d:f4f with SMTP id
 af79cd13be357-9562c5d0eabmr1324744785a.31.1798069323915; Wed, 23 Dec 2026
 15:42:03 -0800 (PST)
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
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com> <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
In-Reply-To: <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 07:41:52 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
X-Gm-Features: Aa3M54qkPgLUe8wGJRtVQSTXkixFwZNm-IjOJXLtLPX_WnhcFIzthOzfNCDEW0A
Message-ID: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Chuanhua Han <hanchuanhua802@gmail.com>
Cc: Suren Baghdasaryan <surenb@google.com>, Kairui Song <ryncsn@gmail.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmail.=
com> wrote:
>
[...]
>
> >
> > Another detail that seems very fragile in this series is walking the
> > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > this way anywhere else and I think that conceptually doing this is
> > wrong. You explain why it is safe today with regards to exit_mmap()
> > path but this sounds like a side-effect of the current implementation
> > and could easily break.
>
> I don't want to keep relying on that ordering in exit_mmap() either.
> mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> prevent MGLRU reclaim from pinning address space"): a walker preempted
> in the middle of an mm shouldn't hold up exit_mmap() of a killed
> process, and pinning mm_users for a whole round brings that back. The
> current way avoids it by keeping the tree alive through a locked VMA,
> but Sashiko already found a data race there: exit_mmap() clears
> MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
>
> Both ways have a cost. I'd rather not go back to pinning mm_users for
> the whole round, so if there is another way to keep the tree valid,
> that would be better. Otherwise, would pinning it for the round be
> acceptable? I'll rework this once we agree.

I guess we could do two things here:

1. Pin mm_users for each round rather than the entire mm walk.
2. Check if the mm is going away while scanning PTEs and stop aging
   early.

We already do something similar in reclaim:

https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/

It checks mm_users and check_stable_address_space() to avoid
reclaiming anon folios that are about to be freed.

MMF_UNSTABLE is set quite late in __oom_reap_task_mm().
Since false positives are fine for aging, can we check
SIGNAL_GROUP_EXIT instead, like we do in __task_will_free_mem()?

Something like this, with RCU held and mm_users pinned:

static bool mm_likely_exiting(struct mm_struct *mm)
{
#ifdef CONFIG_MEMCG
    struct task_struct *task =3D rcu_dereference(mm->owner);

    if (!task || (READ_ONCE(task->signal->flags) & SIGNAL_GROUP_EXIT))
        return true;
#endif
    return atomic_read(&mm->mm_users) =3D=3D 1;
}

Thanks,
Barry
