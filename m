Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080839;
	b=Eyztg1f4Tt6jjkNXJ4oAxOwsqz6s3wW78gVn+SY5Rx1b66yCLVdTPu6GsR7zqIBbnB6g
	 syPMRmQt4Ad8MQnvmz0hCaYigM4BHN4/og14ha6jkjamQwQkFUhPDOMQMaOuC1kes0rhT
	 Jb5rDVLYSBcHuMSUlGPOipEXPRdud1D+Z9dplWDVCuTrqRIyocz8i8F4MPcwPZjfyLyFH
	 CliVENokaKKRime5ivRYkSO/v6C4ekw6ktRlE/55m7LnOIGG0/nQGpbwCNp6iXcomzzdz
	 V0olxvOA5kQmqrCSsOnDvsbpzR2AKIcjET1ioLGTvN/Pmd+qV+a0wLL0igmUN4EpRWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080839;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mLCc1OMv/+kBIIRH0tDfP0lVaB8WBV1oK0HQPl5exkQ=;
	b=RaGE3OZNMk1rm/WUzRMK4KVBCmlRvhwS0a6l1ppX1GLyiVZEI+lXqvjMgvip3JVrm7Lx
	 ccN/AFOIvTu8wTng9bvzS4HXFH4t0OXnH74/JtAl1anJ6GUqBSipdMapfpTBvKh4e+l6o
	 /kC+oX2uGZS4PRD/hsF8pfQNZIc0J5RpJ7JOYWJiVmveH3FME9jwXiW8RdKNx68PhqQcG
	 YRlZPxc3lKyJp8cWo2TC88y3/NWUBu0pUafKdduSkN/fgWOoO2ljTSqddhU3wbUT+ZHfd
	 xeRfagCbjcGQyMjynvlgrOWxg5lNWgsrbHEweifYoTmtIfZBvIhVc5PZFrN61oYG6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGddU9Kf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA783606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGddU9Kf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F35B1F000D9
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080839;
	bh=mLCc1OMv/+kBIIRH0tDfP0lVaB8WBV1oK0HQPl5exkQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nGddU9KfVyoaBwRXQmsngzxn6yqz4iJgZ1dJTNAfG5JMepTCdhR/qjxSd4YhHTj5U
	 dyzBjyw+TKMZbWDxZMPAIdnCywjE48vpaeku1f6qj0r1WrasTeCWXSfwv2VQU+bEcP
	 DCMm25xDVPlw10iXpp323PN1lkHJI/+fpMlzDVRf1VBfAAEaJyoFRm3x9IJ5N61jXV
	 j9KAphc8A8jKa7QW0JrkouX4lFatoICQV1XkWO8nhpqYGmR9khpAoafqVmTDAowVbg
	 /FojSxKQ8/DlqxwRMF0OJstGEM2spy8/IsENodc3zGBQVCtxsFtO98v9VDfur0nj8S
	 Z4JHOOLHN5ijw==
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-95302c86c24so273596985a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:53:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEgi0Wtr0p2zqkvdaWxsFeQNmMgBGXefMxlrT5XOdbdMn3zBJnvNnAdgQVJdAr+5zeuWi2z76IVq3QNItw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4UNiHICW/S0H3vzHJhr90kfWZpBKaLqR4tEBMoMCM9DZQ2Ph7
	lPh/W8xiLTgwGrxPNtHHwsqAGIHR26PrqEAP4+B3eyL/QKgFQf4/yp9Omd1DXro59xZi93Wjtuu
	n2Bm84y/GGgn/TJGl76jaVmc0/BeA0KA=
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id
 af79cd13be357-9562c5d205emr1539802585a.43.1798080838531; Wed, 23 Dec 2026
 18:53:58 -0800 (PST)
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
 <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
 <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com>
 <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com> <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
In-Reply-To: <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 24 Dec 2026 10:53:47 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zyMcy2Hw4gpKyFp1KHxNGQt0qeuTJyCx6xjDWmaKd+tg@mail.gmail.com>
X-Gm-Features: Aa3M54pKBkyRkGCBTKeblK_yY09bUEaWTMntQexDTGCU42kC1otqIHP_L0myssI
Message-ID: <CAGsJ_4zyMcy2Hw4gpKyFp1KHxNGQt0qeuTJyCx6xjDWmaKd+tg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Suren Baghdasaryan <surenb@google.com>
Cc: Chuanhua Han <hanchuanhua802@gmail.com>, Kairui Song <ryncsn@gmail.com>, 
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

On Thu, Dec 24, 2026 at 7:59=E2=80=AFAM Suren Baghdasaryan <surenb@google.c=
om> wrote:
>
> On Wed, Dec 23, 2026 at 3:42=E2=80=AFPM Barry Song <baohua@kernel.org> wr=
ote:
> >
> > On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gm=
ail.com> wrote:
> > >
> > [...]
> > >
> > > >
> > > > Another detail that seems very fragile in this series is walking th=
e
> > > > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > > > this way anywhere else and I think that conceptually doing this is
> > > > wrong. You explain why it is safe today with regards to exit_mmap()
> > > > path but this sounds like a side-effect of the current implementati=
on
> > > > and could easily break.
> > >
> > > I don't want to keep relying on that ordering in exit_mmap() either.
> > > mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan=
:
> > > prevent MGLRU reclaim from pinning address space"): a walker preempte=
d
> > > in the middle of an mm shouldn't hold up exit_mmap() of a killed
> > > process, and pinning mm_users for a whole round brings that back. The
> > > current way avoids it by keeping the tree alive through a locked VMA,
> > > but Sashiko already found a data race there: exit_mmap() clears
> > > MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits fo=
r
> > > walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flag=
s.
> > >
> > > Both ways have a cost. I'd rather not go back to pinning mm_users for
> > > the whole round, so if there is another way to keep the tree valid,
> > > that would be better. Otherwise, would pinning it for the round be
> > > acceptable? I'll rework this once we agree.
> >
> > I guess we could do two things here:
> >
> > 1. Pin mm_users for each round rather than the entire mm walk.
> > 2. Check if the mm is going away while scanning PTEs and stop aging
> >    early.
> >
> > We already do something similar in reclaim:
> >
> > https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/
> >
> > It checks mm_users and check_stable_address_space() to avoid
> > reclaiming anon folios that are about to be freed.
> >
> > MMF_UNSTABLE is set quite late in __oom_reap_task_mm().
>
> Why do you think it's late? MMF_UNSTABLE is set at the beginning of
> __oom_reap_task_mm(), before walking the VMA tree and zapping VMA
> ranges. So, effectively before the address space is freed. What did I
> miss?
>

I meant late relative to when the process is killed or starts
exiting, not when its address space is freed.

There can be a window between sending SIGKILL and calling
process_mrelease() in the LMKD case. Also, a process exiting
normally or killed by a regular SIGKILL may never go through
__oom_reap_task_mm() at all.

I was thinking that the aging walker could detect these cases and
drop its mm_users reference as early as possible, though latency
may not be as critical here as in the LMKD case.

Also your commit d14514c66cb97 says:

"
This also prevents mm reapers
    (both in-kernel oom-reaper and userspace process_mrelease()) from doing
    their job during MGLRU scan because they check task_will_free_mem() whi=
ch
    will yield negative result due to the elevated mm->mm_users.
"

But is that really the case? We can still return true after the
for_each_process() loop below, can't we?

        if (atomic_read(&mm->mm_users) <=3D 1)
                return true;

        /*
         * Make sure that all tasks which share the mm with the given tasks
         * are dying as well to make sure that a) nobody pins its mm and
         * b) the task is also reapable by the oom reaper.
         */
        rcu_read_lock();
        for_each_process(p) {
                if (!process_shares_mm(p, mm))
                        continue;
                if (same_thread_group(task, p))
                        continue;
                ret =3D __task_will_free_mem(p);
                if (!ret)
                        break;
        }
        rcu_read_unlock();


I disabled the fast path below and found that process_mrelease()
still works after sending SIGKILL:

@@ -881,8 +882,10 @@ static bool task_will_free_mem(struct task_struct *tas=
k)
        if (mm_flags_test(MMF_OOM_SKIP, mm))
                return false;

+#if 0
        if (atomic_read(&mm->mm_users) <=3D 1)
                return true;
+#endif

        /*
         * Make sure that all tasks which share the mm with the given tasks

So if check_stable_address_space(mm) covers most of the cases we
care about in production, I'd be more than happy to go with the
simpler solution.

Thanks,
Barry
