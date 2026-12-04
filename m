Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408421;
	b=ENLbdNIyUCuIu+uD3aN1SCbzs9qRZtaZHUSUy6CSG4zMpPzGfcLPMndtdyZBTsVCYkhI
	 f/QyLsRmynGJOpiffuzn2TnBl/TBMNnK6nB38BkEfQHdW6ofNfIbWgzIlZZP1ba8Uj+xO
	 LkAjR+1g8bwUtIYzaq1yGSfHIkqLYkpn4JSQ5QahpWeqxhczy6nctUt1HR2i+pTWm8rdE
	 KbAdL62iZqYPQLuujA8HHDSg31LUixJyt42vnk/YywkuEbofHoirZGV0nK+2PWrTEX6LA
	 kTlsFjFbh6nErPJR9mvIyPaAiwl3ny+qGjJ3NDQCHS2gN1bKf+0HBPDJLJkcF4AelyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
	b=ohq2BytoiU2gZsMaIE32qo+7ZGXI+BBPsA+w2xddd+zSQ7OdO3wyTjifsLVhMttHxqPT
	 lvng1+g9Re/P3gr69Ln0XfE2tkyAgu6c5bP5UcTxPtNWZpYrRo4HB8bCxpkBKCPUeMJn1
	 PySegfcMbiRBLun/+4gGJFgciJKLsCZrPemeNLon3B6UkAoHnJSCVUyAmsVnfMm4a+Mw1
	 /DvyXGKOKIBCezbjQ+Dfu2BNrgBInvPO1+acVuAZyzwp6qmR2F6M62C27UsyCk21YHVNX
	 sVaicKey5tcScAQL3d7fGS9Ta0KsoaJrZ4UU+KGFG+iUgzdOX9uOmhpSSOOjCiN4GPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=beY5Vyqo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDCB606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDCB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=beY5Vyqo
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55df91cf1e0so11401cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408420; cv=none;
        d=google.com; s=arc-20260327;
        b=JVWbXW0YhzJLzHzFN7t6AxU3+k9PiJ2/K6Li9nWdmJYGSAqXUhx7ilnaDHym6846jz
         7sB0z8+H3Yf5HabQegH8j/RsYPpbVMT9gUBgjXRVbKEo8a7uxMpy9Fz4ENuxWxAAZnC4
         VhTTRzXS/jON1hsVQsKS5HLTeIxMDjRk4cMQ7a3mFVRd/vaM0uF1qL2WkbGIhxlrhVCP
         HzylHX1c7vBSuU9ptXdin1LLjNmd7DJnH7cpfWFsF+TEoG8hslrrlYURikJJ+O2SRuc7
         Y80/IL5ljXujRpbdBDUimut/lkKDyx2u9IxrPXqyJszVZK9dY+L8toorhctXQYdCTdkH
         pkrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        fh=GAPXeR3Txuo7eu5yTsAX4/oru6WkI4dwfuKBjeCQoPk=;
        b=BhfNWhTpqf9k1BcqGIoiTTmsskAxQzC87nGbzG0biegkm+KF9tS+H/xlBh7lb83F9k
         hIBj9QQeyVw95FV/x6Gg1UWmdugCLUWaiaTuXbT1B49Rvnls/RPsFjs54BDl7+fR2yoO
         oMmJcNGraLl27n+lTiCEj0yfZb6pD+YBo5weDDhaNJSI2dxEd2LZshrnwACpy9HhpihN
         bxJpvAi7rBI5YBUT1z5sWtst0hU236S1ZRn45hGw6hUQDli48XoB7XgP9rr/ho447WSf
         S8+DRVyArnlq4ttCKZJK7bwNMivFfmunMOZWQivc1p7VmWUaGK/ggEnkIZi3tHukZhae
         qvlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408420; x=1797013220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        b=beY5VyqotusqsCZrssFjLy1cp2D/E+TpndTjEIdnZrTyPF5XQUBE5TdKfs5ZJxMVwE
         B+/p5/XU2HVBJ7QEreGYNitHcwFkZPfMVNFCl8lJzSboo4qV5NYQIbEzxEdlCei4pH0R
         EGIfg88vJocICkI1vL4SjRw9lbavuZ61hGKfKRdRAkl+QQFUbzFqfaIydbZMnmrijb35
         pl3r49pGd1HnTo3wlMfMzz7q9YtpnFeODljNZdmIVEuVj89sL9tQzTp0XMePVEUXE/z/
         feBqqGkXuH6SXU4ju+/Don8xfgyr1QiDPswGuirQXfaF2tcqog+yphadJWaHVIHYBA5W
         b+3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408420; x=1797013220;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDnRYWXR2B9f2cNzhLHZGdJzuz/BL1Y0UwLio+U+PKA=;
        b=f7heUGg5ygK/s4BB3DYIEM3LBjqyy7ZQqEabUMTfhtj9uDBUdxBaXJrPGNcsQ3AOaV
         EI9M9TE7hFrIEpRvo8vRMYO8tNh95fZ2eC+EyPN2ckaUQQrarK3UcOkx87hfHJr/u0J7
         ZVYd0HrB2E2q7DM1T87eKV9zMHtQF1T6JHSyJhI+RvchHE+h5wpiKFvgI+na2h6NvthB
         Cmqh4HZRellv0ASz2cKNfgSe/Ob3+1exwhtFYH/2rEGsqW5NgzVzJn7zfmjuFONOQUPi
         P1pYw2hI9ecPYKZC7ZTCjR/7RTRC8/QPKyGXbGeWkuU0lz2wkw7wOiKk75OQ6UHpeB7x
         R6sg==
X-Forwarded-Encrypted: i=1; AL+hErFIwRygl2HpWpMGr2rOxFU7+g7VBhRns/0qqOUq3/fRGGuzwiRz5iIfGafA/qXYZ1MYl5D9iAte3yC9ghA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Wgr8PyvApcvFJXg6Vyvwk8/bKbICB77arikHVKE3nW1sHflqI
	4Jw78rx9UhbfHnU9Dua9U2oqNoajr3ZB6/THJW9kKevDgplcACEdZMdWmRpVBOTRIDx/1r8b9Yf
	PzhSKq7DjGKCdSo7srnpAkw9IBfcxpW1kS4rowq30
X-Gm-Gg: AZFdTZeSIRm1t6zttlTrUxhiuqxlfEjsL2AX6Y4ahVh3K2ZpmITMWhSiXogEOOSqG/L
	wYpcR5ch7iYYIbWTt0r/CXe4RO3rH9ytFrZMYXi5grlV+WpRRgRPTUCViSmlaEe5rs1TIEytIcC
	qNjSrqOpL0JTu1fpyvFPOPuK5LTZrMUycA9vDkC1NRUjzmY22EsmryzB7VJMMhTE9+pEW2WK9BJ
	rmcYkFStkyIaUcBLZoas7mEX6kdnKkfKmB5qfeicr4Xdr9G39hUL/y7N/EOMFHxfU88uyrtEvK/
	uFp5H97v+KQts7Ny0Xl6jIXVr6kbGY0TVdJRqL7/KC1vq5CBh5yWyWp9cl+zWKfI7WswA7MOuE7
	vrxKqqXR9kMLFK/t3u9trvJy5Zc1LtjSQ4JEp37U0+cF/MhHZUEYS8nq8q9E39ijh9adU6CE=
X-Received: by 2002:a05:622a:5149:b0:55c:1ea6:e5e7 with SMTP id
 d75a77b69052e-55e47d64fbamr369771cf.13.1796408419329; Fri, 04 Dec 2026
 10:20:19 -0800 (PST)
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
 <20261204103856.71027-1-wangzicheng@honor.com> <CAGsJ_4xbvgmZ-prxJh7ejnPw1CuCpEMNE6FBD6_DV4DJyMRWng@mail.gmail.com>
 <axKhUdzhlqgs4DNY@gremlin> <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
In-Reply-To: <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
From: Suren Baghdasaryan <surenb@google.com>
Date: Fri, 4 Dec 2026 10:20:07 -0800
X-Gm-Features: Aa3M54pV-0EM_0YFgTyekgyPQ9aexDvLHtcuiks21HavN7mKpWhXXjVEPyKO5Yk
Message-ID: <CAJuCfpEWYUfVOYKGzvRJoEsb9ny1SczEg7zkgFRMwHw=cEc26w@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: chuanhua han <hanchuanhua802@gmail.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Barry Song <baohua@kernel.org>, 
	Zicheng Wang <wangzicheng@honor.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	tao.wangtao@honor.com, zhangji1@honor.com, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, liam@infradead.org, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-doc@vger.kernel.org, Matthew Wilcox <willy@infradead.org>, 
	Hugh Dickins <hughd@google.com>, Ridong Chen <ridong.chen@linux.dev>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:55=E2=80=AFAM chuanhua han <hanchuanhua802@gmail.c=
om> wrote:
>
> Hi Lorenzo, Suren,
>
> On Fri, Dec 4, 2026 at 7:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
> >
> > On Fri, Dec 04, 2026 at 06:43:33PM +0800, Barry Song wrote:
> > > On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@hono=
r.com> wrote:
> > > >
> > > > Hi Suren, Chuanhua, Lorenzo,
> > > >
> > > > We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> > > > SurfaceFlinger and Launcher) and have a measurement that may be
> > > > relevant to the try_lock_next_vma() direction.
> > > >
> > > > In 3 dogfood user traces we picked for this problem, each with jank=
y
> > > > frames over 500ms, a direct reclaim task doing the aging walk holds
> > > > mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> > > > waiting to be scheduled; the aging walk itself runs for less than 1=
ms.
> > > > Each trace has thousands of direct reclaim events inside the jank w=
indow.
> > > >
> > > > A finer lock narrows who waits, but not how long. The walker runs w=
ith
> > > > preemption enabled while holding the lock, so a round can be preemp=
ted
> > > > mid-way and the lock is then held for the whole scheduling delay.
> > > >
> > > > Since the aging walk itself is already fast (<1ms), could we simply
> > > > disable preemption during the walk's lock-hold window instead of
> > > > changing the lock? We are testing a ~60-line prototype (no new lock=
 or API)
> > > > and will send the patch and data separately=E2=80=94mainly wonderin=
g whether
> > > > you would prefer bounding that non-preemptible window at PUD or PMD
> > > > granularity.
> > >
> > > Hi Zicheng,
> > >
> > > Disabling preemption for 1 ms is unlikely to fly upstream, as
> > > that's simply too long. Now imagine 200 threads doing direct
> > > reclaim, each in a different memcg. That could result in a
> > > cumulative preemption-disabled time of 200 ms.
> >
> > Yup :) In general we don't disable preemption unless we have to, and in=
 general
> > I think when you look to a solution like this it's typically indicative=
 that the
> > abstraction level of the proposed fix is wrong, i.e. you're asking the =
wrong
> > question :)
> >
> > IOW this suggests that holding the VMA lock is the right solution.
> >
> > Since (as I gather) Suren is looking to provide try_lock_next_vma() and=
 update
> > the BPF code to reflect this (Suren - let me know if this is accurate),=
 I
> > suggest you wait for this work.
>
> Suren, are you already working on this? I'd rather not duplicate it.
> If you are, I'll wait and build on yours, and I'm happy to test it :)

Yes, I was planning a major cleanup of VMA locking APIs over the
holidays but it sounds like I need to accelerate my schedule.

>
> If you haven't started yet, I have a version I've been testing. It is
> modelled on the BPF task_vma iterator, takes the caller's vma_iterator
> and an end address, and never falls back to mmap_lock. It is called
> under rcu_read_lock() and never drops it, so the iterator stays valid
> across calls. The VMA the iterator found is locked directly with
> vma_start_read() instead of being looked up again from the root, and a
> VMA that cannot be locked is skipped.
>
> Once locked, the VMA is checked again. If it was detached, or no
> longer covers the lowest address of interest (e.g. it was split), that
> range is looked up again. If only its end moved, the iterator is moved
> to the new end. So only a VMA that cannot be locked, or one mapped into
> a range already searched, is missed.
>
> vma_start_read() still leaves RCU on failure, so it takes a nested
> rcu_read_lock() around it. Since Lorenzo's mmdrop_async() change, the
> failure path only queues the mmdrop, so nothing heavy runs inside the
> caller's RCU section. If vma_start_read() later stops dropping RCU on
> failure, the nested rcu_read_lock() is no longer needed.
>
> Converting bpf_iter_task_vma_find_next() to it removes the open-coded
> retry loop. A debugfs microbenchmark of just the lookup and locking,
> locking every VMA of a process in turn (one-page VMAs, so the worst
> case), on an i7-14700, median of 5 runs:
>
>  VMAs     before     after
>   523      31 us     17 us
>  5023     343 us    197 us
> 50023    3740 us   2272 us
>
> That is 68 -> 39 ns per VMA at 5023 VMAs.
>
> I could send just those two patches (mm + bpf), with no MGLRU changes.

This sounds promising. Yes, please send those two patches and I'll see
if they align with the larger cleanup plans.
Thanks,
Suren.

>
> >
> > Another point to be cautious of here is that a pure-VMA lock walk of VM=
As is
> > very fiddly - you control nothing about what the _other_ VMAs are doing
> > i.e. have no stability on that, so you may observe unexpected things in=
 a
> > traversal.
> >
> > Suren has written a lot about this into the VMA lock work around /proc/=
$pid/maps
> > (in both comments and commit msgs and what is asserted in self tests) s=
o I
> > suggest having a look at that code in the meantime to assess what would=
 need to
> > be taken into account in this approach.
>
> Understood. I'll go through the /proc/$pid/maps work and its selftests
> first. Before posting anything for MGLRU again, I'll write down which
> concurrent VMA changes the walk can see and how it handles each one.
>
> --
> Thanks,
> Chuanhua
