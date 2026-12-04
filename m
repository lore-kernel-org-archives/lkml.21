Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796403350;
	b=j0Lc1QrSUnXV19viOcMwNi6B9BI3YoO2Q0REhIoONn6/9BWwteeqmsbHP0lMmsCu5QuM
	 g8Fp4SyT8mz8MHzbFZKX6bhxiETQWWDwJGO+ZMN1Ze63QDR/7Wj81qVMD6E3zEUwLDVbw
	 IjXvLPaBZTlADt54qOEtkU3qpIDZfcXeH+aZcNRn95I1W6628wrq+6+/1kMLQrV8ebsMR
	 /RbyyIAxK0Ig+owzjuOeoBJiSY0TT3ZMMow/LNNHS2XAXKZLpBhAtr+mfqsY0y/qF2Zuw
	 obrlAJFLH/cqnFyM6dM4L2dmqper2oQzqQa9m8Fwtu2wHsFhAKHSgUIEkBu+EVmKUOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
	b=MRAZWCtdIIoghx1DF5fkkmhJL6ql0uzMitsXJXI/U/sdrEbGr9G5tQIQD+g8l9yXNCDy
	 gHKde9jbOcJTJrB9BQnv62nul9buxFTqBWPRYcX/SDqjgUmrOiDlUCFfd0RFlsFV8Cf7c
	 5btDp0WcfVIUNDsQ7dRXLnUsHFKSie/m1M8A+/0u+0Km29ae7/fIPfVhsdGYFF5bA+/PI
	 +jLEoZUAxN6y5Kw1U6LtjW/PkSQU9TkwZr4iZYgKnuJ2q4cY/N1CbBv5ADaRmSCE8bkw1
	 YnT4/P4Uu2GTatHVZODfMr3hXQc69q0Agv4weHY81Ou2Ucqqekog6Q5T6UK54g4pXew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qm1ZhksX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEAA606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEAA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qm1ZhksX
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c09dbe96b1so104771e87.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796403348; cv=none;
        d=google.com; s=arc-20260327;
        b=I8Bjnd4lmjtZuJDH7WHDWBt8RonECEU9/z72lMB7j58hBzxkwzWOW/rW29BKv01toh
         yaXTVLC+loz5w0fDrah71sBi27B9X8j/U8V5u42B0U3F8UORrVoJM+B+7lKwxGhqEKsa
         DQiC/LbKJ/d/bVF5Eh9MIc/QqqlWJjkmqrWF4sUM4/iYVczDSvi6Fbsc89NA/YYpPg4E
         E7e0InzLT4syf3Tq65RZ9uKojPXCsBm1oxI4NgS7lvC5FG2Bb8JXJs8etzYMLe88GpNA
         qAvacAyfjLCsyGPaJA9JCf1etcORlgiE6N1pBkmXkjwnfBtHwuW4vVzFIYWMf0Ohvqgf
         bJrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        fh=Gz9yO0ZmWr66UCl8XOEmRC0JTDRQILIJf+iKg57in1g=;
        b=R76RsHwGbYikrmO2j9vC82KhIBFYdtByO0bR3I9D35bwhCTwtBL8q19lZydmmRkeDQ
         jJ9ZPSnyMraoDoZ5r+RCZrGZ5XzUm4oEhDvbJ3vIrDJbb7JkUFBsCr7Dy6npTKmGmHFe
         ZS50qTOcmLW1sgeW+H3BeLxU+ugMWVy8Kn1whEnZBWjYt28ogXMKIkoePybiKeDW5AFp
         F22ipv+ryPKRMEmZdjuGubsi5whFs087yMrbjUKJi/nZxyNiluAtgHV2u2fJxUDJLw5r
         pnF1DwQ3IOrT5vh9s+VSvBNhtwVrzqVxivspebdy3got3PIHao0BFUm8vdXcHmVt9T7D
         VCuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403348; x=1797008148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=Qm1ZhksXCyT+ILAx4lKZxBPsr1+OYNlEovG3n5nuPpnZ7lqi5YcHkM7OgVK3zSLNJr
         51D9jwuQxgAU/UmOWDBkg577GM3/gcXmAAXDgcZBd4Bc8RP1EGK9bGz6asyX+T4CqOKz
         Z5tafZAXtPEDsMOCNF2MMvx68ewQ00c0UuIdDfXpsPr7h5IsY3wsR04nVYtXGpPr9Dnr
         D+QOGy9o10aTwWGaD9UNJHaT+O+N9XCp35ZVl0v58qalQgYA/6BWyqsKW3K+9MFYOSTC
         u6wogythafwsuYgyVErQ/kXB8rZSfISJpWTM0vlmTnbP4ZRTnSu/71uuFCLqk55HXEVk
         oMpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403348; x=1797008148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1DeAaJQI1P5ky655IFw8cgID6fCJWrrexZC3088NbrI=;
        b=C6HUiEZbBH0ud//MJrsFPHYi4mVOjii7+tIRetS4oV6IOOdnBsyh0Yf4QxrngCDap3
         KAUHIzppjzqKawtXb1P/xZiHF4M8ZojNvWoRj2doRFEJKlY/EjKfRtZQWD+fQbSgJnTD
         NVRZ4VxMsHRdmxVbUema1O+SZSdDWrC+B+xfRc5RkYBXXd3d6KxxSAY338VNdZD9p+Q2
         Lv6U7gd0FCdF2JWADEUdMU9dzlxFnv0BN0NyC1OBqtWQjdwuGrA7j7oMFlE6f1EqO8gC
         jDe4HCQYWalGmP2YQfCL3YIw5dL2h8DvLN0YBB3iNlRbsVNiKzpD7COdCFYxBuLXg5FI
         Kzlg==
X-Forwarded-Encrypted: i=1; AL+hErGFzs+iGEGoz5pQueEXoF4dz1ATuv00e8sdMGggzzVVpOBoinreIOBYmRhoX7ebK8PA+soQjHu3AGExqYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LMxinU/FSVvWtR8OSVYVzcEdY2AA8BZoCeTTAQNB7pbupkZz2
	zSf6xdJMRhV5xSZZICJ8KxUvBtEISG8rWzXa+wzt9to5rl0gQZRJQB0nchR0kdMHXCM5LIcSrSI
	YGEZ42KNyva78XK4C1u0Q68FtdLEe1EIPc5CAMxU=
X-Gm-Gg: AZFdTZcH4D6yS2ZuSpntjDEH+eWR2g/ZRHgIB9jpuLtgI9jGu5nh/CnIrIxDqHLQmj/
	b0Nm1Yv1AyGv/BsjYQvmPlfcuH0ZNb6DAlVsIa6u4gUEIRHAvCQNrzkRiY4igmMICfHTl+o42o6
	Eq27DrUSsN4jENA870S6onOJGv78vyo6BFHhc3ZxIQLY6bI1sOkeVn8Q2ZttUdyxZTn0w/qpDbb
	oqZpKYCu4kjH+dAqrTzxeEIo678jt/XJAKcRi8l1OocaLL/Uu93Idxj9A7UsJS51Bk/KgrQD8k2
	S6Zv3tcgbIVPcS0uf2ng8/X9Nor313L3Fvewq9tCAPNjdktzL2FeYsXLYBj9v0dTPgh2oiMviul
	by6msvcqimAvtvD+B0wPDRBaLaeoe2oQ7YNwR3Cuzv9DjzVaX3Vd6EixCFbs=
X-Received: by 2002:a05:6512:671c:b0:5c0:b5c:4084 with SMTP id
 2adb3069b0e04-5c38ba11e8cmr95049e87.1.1796403348063; Fri, 04 Dec 2026
 08:55:48 -0800 (PST)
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
 <axKhUdzhlqgs4DNY@gremlin>
In-Reply-To: <axKhUdzhlqgs4DNY@gremlin>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Sat, 5 Dec 2026 00:55:36 +0800
X-Gm-Features: Aa3M54pahp-597xAqJmdz7o1RsRLyqJKjM1XlcR5Ly9j98ETF6qktN9PdK-rQjA
Message-ID: <CAD0eUrYw41M5q_qhZVVftTcdb1siae+LXv27U8jHUmtw=fLsNg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/mglru: walk page tables under per-VMA locks
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Barry Song <baohua@kernel.org>, Zicheng Wang <wangzicheng@honor.com>, 
	Suren Baghdasaryan <surenb@google.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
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

Hi Lorenzo, Suren,

On Fri, Dec 4, 2026 at 7:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.or=
g> wrote:
>
> On Fri, Dec 04, 2026 at 06:43:33PM +0800, Barry Song wrote:
> > On Fri, Dec 4, 2026 at 6:39=E2=80=AFPM Zicheng Wang <wangzicheng@honor.=
com> wrote:
> > >
> > > Hi Suren, Chuanhua, Lorenzo,
> > >
> > > We hit the same stalls (140-250ms mmap/munmap/mprotect waits on
> > > SurfaceFlinger and Launcher) and have a measurement that may be
> > > relevant to the try_lock_next_vma() direction.
> > >
> > > In 3 dogfood user traces we picked for this problem, each with janky
> > > frames over 500ms, a direct reclaim task doing the aging walk holds
> > > mmap_lock for 140-250ms. Over 99% of that hold is spent runnable,
> > > waiting to be scheduled; the aging walk itself runs for less than 1ms=
.
> > > Each trace has thousands of direct reclaim events inside the jank win=
dow.
> > >
> > > A finer lock narrows who waits, but not how long. The walker runs wit=
h
> > > preemption enabled while holding the lock, so a round can be preempte=
d
> > > mid-way and the lock is then held for the whole scheduling delay.
> > >
> > > Since the aging walk itself is already fast (<1ms), could we simply
> > > disable preemption during the walk's lock-hold window instead of
> > > changing the lock? We are testing a ~60-line prototype (no new lock o=
r API)
> > > and will send the patch and data separately=E2=80=94mainly wondering =
whether
> > > you would prefer bounding that non-preemptible window at PUD or PMD
> > > granularity.
> >
> > Hi Zicheng,
> >
> > Disabling preemption for 1 ms is unlikely to fly upstream, as
> > that's simply too long. Now imagine 200 threads doing direct
> > reclaim, each in a different memcg. That could result in a
> > cumulative preemption-disabled time of 200 ms.
>
> Yup :) In general we don't disable preemption unless we have to, and in g=
eneral
> I think when you look to a solution like this it's typically indicative t=
hat the
> abstraction level of the proposed fix is wrong, i.e. you're asking the wr=
ong
> question :)
>
> IOW this suggests that holding the VMA lock is the right solution.
>
> Since (as I gather) Suren is looking to provide try_lock_next_vma() and u=
pdate
> the BPF code to reflect this (Suren - let me know if this is accurate), I
> suggest you wait for this work.

Suren, are you already working on this? I'd rather not duplicate it.
If you are, I'll wait and build on yours, and I'm happy to test it :)

If you haven't started yet, I have a version I've been testing. It is
modelled on the BPF task_vma iterator, takes the caller's vma_iterator
and an end address, and never falls back to mmap_lock. It is called
under rcu_read_lock() and never drops it, so the iterator stays valid
across calls. The VMA the iterator found is locked directly with
vma_start_read() instead of being looked up again from the root, and a
VMA that cannot be locked is skipped.

Once locked, the VMA is checked again. If it was detached, or no
longer covers the lowest address of interest (e.g. it was split), that
range is looked up again. If only its end moved, the iterator is moved
to the new end. So only a VMA that cannot be locked, or one mapped into
a range already searched, is missed.

vma_start_read() still leaves RCU on failure, so it takes a nested
rcu_read_lock() around it. Since Lorenzo's mmdrop_async() change, the
failure path only queues the mmdrop, so nothing heavy runs inside the
caller's RCU section. If vma_start_read() later stops dropping RCU on
failure, the nested rcu_read_lock() is no longer needed.

Converting bpf_iter_task_vma_find_next() to it removes the open-coded
retry loop. A debugfs microbenchmark of just the lookup and locking,
locking every VMA of a process in turn (one-page VMAs, so the worst
case), on an i7-14700, median of 5 runs:

 VMAs     before     after
  523      31 us     17 us
 5023     343 us    197 us
50023    3740 us   2272 us

That is 68 -> 39 ns per VMA at 5023 VMAs.

I could send just those two patches (mm + bpf), with no MGLRU changes.

>
> Another point to be cautious of here is that a pure-VMA lock walk of VMAs=
 is
> very fiddly - you control nothing about what the _other_ VMAs are doing
> i.e. have no stability on that, so you may observe unexpected things in a
> traversal.
>
> Suren has written a lot about this into the VMA lock work around /proc/$p=
id/maps
> (in both comments and commit msgs and what is asserted in self tests) so =
I
> suggest having a look at that code in the meantime to assess what would n=
eed to
> be taken into account in this approach.

Understood. I'll go through the /proc/$pid/maps work and its selftests
first. Before posting anything for MGLRU again, I'll write down which
concurrent VMA changes the walk can see and how it handles each one.

--=20
Thanks,
Chuanhua
