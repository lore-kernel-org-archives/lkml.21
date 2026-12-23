Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798070373;
	b=tNcpErWeg0hpebJ9FBzVWQCD/ZqH829MIGumWLQCGH9gz4iTJ7xg/lQbYmItMs/GOU02
	 3vkuUh+2jhe88JfvRXRJx9GCz3ZWXb9VOMMWkmKQ+emjHjY6NGbYkpijJmUHQlVoi/0MV
	 fhTOiucve+kd+YlA3j+mJHabt5gjc2xJ4mJXACLqAXrAD/ygV6JcH9yN78ZGy473uFfjJ
	 AU9BIINWr1weDhrADR/tIWZKWkN+RxYSN37o06gzM1kX/0zjQoge2S2+A/L73GCU1QpI4
	 fWiefZjPO31JxeHLZJ/sIPFC+t/Vrwi+N9GggMgV2FgfBw3xSZRR3HZm7+N5Mn0QXPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
	b=urdq/FOgkUrzE6M/MXUQeKmz4ov3UGxcF41/LaaqtA/Dv+wu40H3Iv28iBgVd6GtZEbv
	 0tyI7txjvv0jwQyiMXAyPRMSNHAtiOJDsAuwKlpkSnH4I2MFPa7JeHbJTcTbJERxaiIzd
	 jOo7Jq1Bdd0c8qAallqt6xamJDMFfM+pXGoI1VSoK9g1ziX651ZvBCiGF6oAGOAExw5eC
	 q0we/ldj/Naz8xx4RG4F9hAtODpO02GY8uPsXrSdb6uaHsibuQTbVlxU5TqO3qAII3WIp
	 VPWCDC8xvKBcb0JY1l2/0aqGo14bjFWugUEL5QA6rCtZMV9fifKI9Gpx1UJ/iTjxMHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw+j35tu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEF5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yw+j35tu
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56076953dc9so872171cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:59:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798070372; cv=none;
        d=google.com; s=arc-20260327;
        b=Rp564heYfo4LpXh1G7hCGf9agI9S+UcgnDZcEelBGKJMgF+vkv4JRq//Oy22LUuhje
         2V/xFTXC6R6po2VGkpenkQ/Q8IRyy/Zcd8CEG4eq43wTJeT5vI/Bu6D0u+Oeb8zorA1r
         r5GKDvamginKguv7ik/IpvFerTw7SwLmVa8VZ2uMHRi4iivYoY0QOGwo6hwaupCmm0UH
         3HsAJJKkHWPZtEUZl4EOXqq4ak1E+J8BJvbWTSGZKG5vQL/CjAHTAq887Q+vJ7n+df33
         JC3OWlOYSff0BHJWGNdVAIvHGd/tq7rb2v1Bv9ecfU7qwLhRFO3IWyUz6ZEfanhFEl4Y
         zkpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        fh=BVNmOVV2a7CNk26bvSqnodSG9TW0rG1N7OLrhvw1IT4=;
        b=TP3VE23+RiGpiuROPeIpxl+fAk0IlZ65ZC+OxZftNDU7ew4WWe7OA20Gao9OGp4+4p
         zGX1+RYbqmkQMtt5s1RC856kXQ/StrxynqWnbwfg7dOib5bV+HAwj9fqP+0IkI4vLxqy
         2VpbajpD729IHxKsRRGiyD3Cz3S2MC2/G2075Id6JexamjrpE2EH8UrkPzzruOGNX+Wt
         nPqPS9ptaCdrBHmck1+Z+gToFbgdRjyHZI7Cdia9Mocc0XGTkHrSIXG7Z8s9blw9phR0
         5DH0WFptwRJ8rI70H5rRrvvxxBp1BxrDcHjSvXAtwwASZhzhJt//pHdW3E9Ykt0tomFp
         ngCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798070372; x=1798675172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=Yw+j35tuBfsVKQDe5yx9gnc75WY7wm1GHRXar50S44FOCJNYSYwHsqoR1SW0ZDNz8m
         sO7hBzy9NbzdARzN9LLoAkvJPc6pnD5BXypEdUQyavLwKcDXsyDhJzikL+TF1TG737jN
         mSI9A19D8bf6lK8SxjSngGF9Rh0ISMFOOgGEh9Sa/e7fPcm0BwvoiWKKwhQkbv1YbOC1
         U77EJpy0NzaoS7tu5/OHx7W7XnnQcYMiOu+Xoa1dbfXJQDFk2zY2p+rkZpEK4fug5QCD
         iU7nkWetu20sVhrPckwGSA8x1ZU+V08M998fQvPkBOTMwT8uEJEUQ8iRc1b3uTbTxPuo
         fe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798070372; x=1798675172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=23YhkdUrl40c82BnRCdilJieIWxwMDIU8VATN8ugRSo=;
        b=R2dpmfdWmU1KUFREEY9ZW68+Ob+sIyGRqThW58NqcRu6b+s8AqyDh9WuJxfz70D3U5
         GbHVRXndlS5VnHHZcm0WTM12e/i5qGGtl+xj+rO+ucuQBgufVjuwNtuh0C0ZV2izsHMm
         EblydHvwEEGfH53BKG9lDx3uATtPyPafup7xcrwoa+SKFhWdjU0jvL2WT0ui7iUL7KqT
         z6+1lrJ6mACo/kx2dMRUOEojG7IalDAH2sKXnQ7jlB9ZNiCk4KajcsdSP8vXSMR/6tld
         YLAzEnc1RUmKuWQIqf0R1FCtXUyJnuQ6ZwxV8nHGM4zY68d47RvtYdXuN1m1antMq5nk
         xnbA==
X-Forwarded-Encrypted: i=1; AL+hErGn1+Qp4DYtHtCoGWqKjX5TIt7qVUV12MS6uk/XREXM3zrrsyFP/y9Z99HQq4e2dN3ripLOugJhgXkZ71o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAK1LdhQPjmq4J/OYZHUX6NBhUM9HlEPvOr7WIgLziZQAxV1NN
	TcyMyDNoSNkkq8mD2Day/nBhN4WM4vUjA9V/Zjksz9p0IoMz6GvM59qUCGxdahMnquJv9kos5tj
	IAw9jM6avApsnGVg+GNP4lYUa2Ivric9ac7H2T3mF
X-Gm-Gg: AZFdTZcJk3l0jUJistiMpf9jESl47kAAc18mC9dDDQsyCajTGVeiDXU6sxoPJqReDab
	NAFn2bQK6nntwgmYxeDcWCjt1hRXqAw6Cyn4aV9vk6V4iuOQK0Ic4nKvSln41P7iHQm8LpjNX16
	EZ8zz+hwyhYnxWhvvKzooWPLWzdIXw2VAhZsXqI11pynYJ4CxJ41tbaCJWD/er4x/aDAnvUhUks
	Pjz7fGLxhDRi9NEeg3Y2GZEraXsroOmr+M8DnWFJkBJKXxz9PFLQKaVq1TvBWPIcfvLF8mN//KA
	L+w7XbbpDCVbEhNfpidMNU/SwGnsZQW63IkbEaUeSqrD7KYX5HGurz0QDtU2cSdVG3MsadaxPWL
	ZGbQlrFNEIwxzrJ2Kye//k8p61bHB9BIarmttKTNMvKjy3+WrxvzJoX6vC7+62OPcJ+sExalDsD
	iCI7/pZLNYMLu4/cYVRJ70pxuI/r9yHVWQOSvqD+WfW7xLuP2XqS61cd+wZzkhQ3Dcnn8jJQ==
X-Received: by 2002:a05:622a:90f:b0:560:81cc:bd97 with SMTP id
 d75a77b69052e-5608d6101famr30005071cf.3.1798070371660; Wed, 23 Dec 2026
 15:59:31 -0800 (PST)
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
 <CAD0eUrZVEPfJ3sfyP3Oy=p8_d8w3txCMoodZ9a9R45wsZHbnrA@mail.gmail.com> <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
In-Reply-To: <CAGsJ_4z41WvGm-pjAKqeK4YLmycsuh=qaHpi8vBdAQX5r28FSg@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 23 Dec 2026 15:59:19 -0800
X-Gm-Features: Aa3M54oGPfm8uQCokBIZPB0BKTwzdjsLfEbf9Mn0fDW8UnmIfdBZ7z4Am0GUzqU
Message-ID: <CAJuCfpHiLkNK6-SpmK4d8REef9Txj+1apzGGXcF2ONu-Q9VMSg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Barry Song <baohua@kernel.org>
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

On Wed, Dec 23, 2026 at 3:42=E2=80=AFPM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Wed, Dec 23, 2026 at 8:40=E2=80=AFPM Chuanhua Han <hanchuanhua802@gmai=
l.com> wrote:
> >
> [...]
> >
> > >
> > > Another detail that seems very fragile in this series is walking the
> > > VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
> > > this way anywhere else and I think that conceptually doing this is
> > > wrong. You explain why it is safe today with regards to exit_mmap()
> > > path but this sounds like a side-effect of the current implementation
> > > and could easily break.
> >
> > I don't want to keep relying on that ordering in exit_mmap() either.
> > mm_users was dropped early because of commit d14514c66cb9 ("mm/vmscan:
> > prevent MGLRU reclaim from pinning address space"): a walker preempted
> > in the middle of an mm shouldn't hold up exit_mmap() of a killed
> > process, and pinning mm_users for a whole round brings that back. The
> > current way avoids it by keeping the tree alive through a locked VMA,
> > but Sashiko already found a data race there: exit_mmap() clears
> > MT_FLAGS_USE_RCU in mt_clear_in_rcu() before free_pgtables() waits for
> > walk->locked_vma, so a later RCU lookup can race on mm->mm_mt.ma_flags.
> >
> > Both ways have a cost. I'd rather not go back to pinning mm_users for
> > the whole round, so if there is another way to keep the tree valid,
> > that would be better. Otherwise, would pinning it for the round be
> > acceptable? I'll rework this once we agree.
>
> I guess we could do two things here:
>
> 1. Pin mm_users for each round rather than the entire mm walk.
> 2. Check if the mm is going away while scanning PTEs and stop aging
>    early.
>
> We already do something similar in reclaim:
>
> https://lore.kernel.org/all/20240710083641.546-1-justinjiang@vivo.com/
>
> It checks mm_users and check_stable_address_space() to avoid
> reclaiming anon folios that are about to be freed.
>
> MMF_UNSTABLE is set quite late in __oom_reap_task_mm().

Why do you think it's late? MMF_UNSTABLE is set at the beginning of
__oom_reap_task_mm(), before walking the VMA tree and zapping VMA
ranges. So, effectively before the address space is freed. What did I
miss?

> Since false positives are fine for aging, can we check
> SIGNAL_GROUP_EXIT instead, like we do in __task_will_free_mem()?
>
> Something like this, with RCU held and mm_users pinned:
>
> static bool mm_likely_exiting(struct mm_struct *mm)
> {
> #ifdef CONFIG_MEMCG
>     struct task_struct *task =3D rcu_dereference(mm->owner);
>
>     if (!task || (READ_ONCE(task->signal->flags) & SIGNAL_GROUP_EXIT))
>         return true;
> #endif
>     return atomic_read(&mm->mm_users) =3D=3D 1;
> }
>
> Thanks,
> Barry
