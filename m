Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796233200;
	b=A1UEDvoNOjkVleRj83k+fZJoEXOmFllZvQctVH5SMvp+GJD9wipP0yoG7W+LtHJtuoyJ
	 FeDgObrSy9LHbX7NNHGg5GLaUoKR7ZOGCMC2qy3MOdEdT4HxQGSC1/EhK12OQ8IiFIuEe
	 vV2gA+AFFkPcjXsGM+E/TiI6muXgXCrA6cJGTB0nv7gyUmLFzfJeRs/im0ppRTDE19NaH
	 qlKHA/eTThpIJPP4IqB1x8L/TVELaYuHeIHrzhIUyHiI+a3qqm5jeJ3RcdCQwpHa5CHOQ
	 CbEkbaDy3IThXnZSnfv9dndj2n6+wWjzRlDHBJyGcMlbgPOG/5BxrAPIsa0YN+uz3Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=69CUnCtboFvHutLiixGxJbCntfDUY8mbLMpWSBnY+Lw=;
	b=1oZCdX9hUpYn6XWX768yDTk8yHEAtZqedyIIOrh0Ru6T5hzDbNRDJJCI2lRRLwXtKdYN
	 K1j4UnnT6AfRn5csw1pNN4O2KdyRK6D1RmgIox0j2TF+iMkjzJt0534X0S1lqsC/JV72U
	 B7mZXKYDIJFZ7K3KOkyQY/tOTArfrxskYSjTb7+2KUBcqsJTXH1HLxEYsS0quGEiCP8pl
	 lmuQPzwwAW1qKDqjmpyQeHocFlg6tdZ2Wfhc7wRysiDBwC9g7OT0xrYdnga3gXqzI9bCf
	 8ocJW+hSejG7S5mIuVXGktAx/xCvavxTaWCEpFqztj40MvrtBpvl9hPNA1iBBAQPCXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FK4mx1lt;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED2F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ED2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=FK4mx1lt
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2HZfd5769944
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 09:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=69CUnCtboFvHutLiixGxJbCntfDUY8mbLMpWS
	BnY+Lw=; b=FK4mx1ltE9aD6PE5Jz2ZVN+GaQsidYeYp7GNllKY3kbkvfi+V7IDg
	xtVnu/zfSffeq5Lr5xLpPk+XcUYG9JUkKO070iFJh7YepTtiBLa+ZDgvmeKZiBgM
	4aZS3cSfWUgVwveihxPp0CTufNJzbOToFFTi8VeJ507SCffLmfkFOzKe9PtRDODe
	OXdfr2nAL2sEhl/lBkHppM0HJelwV+wGsJIqk6BlWDQm35y3sz8+Z408MHPflVWg
	MTz3UR1LD2B87/De3n1ZdYQ0RKg9bEdtU4lvEVenVHbq15/G9OLw+q9NFpXK/4lB
	2k7rDQ02S612z5rGS24cJKrLfAhBESXvA==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by m0089730.ppops.net (PPS) with ESMTPS id 4ja13wst4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:39:58 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b586b0a795so11016698a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 09:39:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233197; cv=none;
        d=google.com; s=arc-20260327;
        b=E7rpE7+xS4hm6JjpbSNzeFecaDVv6oG0OSDXpFvJeAC/7eWHiW2YOExo01yxx7Q7de
         owHLoxXixUpWbDhOnllX0YV0Nx4INs3Gl3VevrsUunsxWSjJn5eK9yXhEinKLABSkdzB
         2VRTic0NmTG0TrWh2lCbbMhJNvUS61hMNJNGD8I+nzcjsiSGB7qGQWH22I1jNYHCPr4v
         bTVs0X7qekFlB6rjUmDWUM+pBtlbDrBDZnQF2sPEHvdsGRKq5pwH7SJNva8SbTpJWwWc
         UATx7TmCibmUyh7SbdJFIjBXLY7f9pmOQKAXqCD8yt1x6ORyyMM6cV868g+M6vKmid15
         AnKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=ql4ZLt9ToHQgjqZ18SDlp5LwPUv1FhuJSEBdSD4qSe0=;
        fh=r8DX+EC5fbyfV4ihTbBheNFgEEV55M9S+C8UMgV+nUA=;
        b=LAO8y6kM0Hp3XHUuiVGzD4lZ5buQz5ZxR+WgbaU6ZfDshSVfPcOO1OjHmAiNjirkbZ
         jzIolDdJQYxwyO3dxXNarrBZLM0qd0nFa4qmeZBB9wiQWk6+MOBalXhVM0s3bfn6jeTx
         j7gbjghxhi1BMkHxdZPgLL8BTwZ5qRfS9SP6wYsu8fcr4qR1Qk0RQCE++s3qyPzhWJbV
         8K+AVHcH7bRhwedDuV2ZjyMsq0ul4bY/vpi/fTNGaFF04ZsWg1Xpv/l9FmroaFHwV1IV
         Q/Gn9/udF/Be5L7/lPky02s/g81LqeikqqTrsd2X2Fx/8LzvB11ZZV09gHsAXIsVeOir
         0Paw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233197; x=1796837997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ql4ZLt9ToHQgjqZ18SDlp5LwPUv1FhuJSEBdSD4qSe0=;
        b=kOVWfLYOkkioyXPCU6zobBInjpJD7+g2loCIn+qXTEXWvcZ24JZ61Iv2MwX8HZ+hYx
         Pal0oFe7kx/hVbvoYInkNA+O4t+UoOvo/BOADHtJHNoyN6o6Lret8kvv3rWpPqq9YFpJ
         +Ci15hT5eTVUziHNb1bVif4P6xVmTJ4RMY4nagEPuyhoYQ6g3ncLxLVoE0jbXSLroqpV
         fMBh96VOJiiYzDcFRkLQO1G+13PUM58DCLE8CnGJRBuVGQzq8+mRhZh58pL63VZ337VO
         MUoibdZLM8n8Ed3McPPvCdQ0jgjpJk4JT9JpvVJVfxKqp4s7zblxVtZ0+h8P33tvvTQ0
         JpKQ==
X-Forwarded-Encrypted: i=1; AL+hErGQpD/TI1Qp1+nDH2V40hqrRgk5Wt2+vNeveodM7E1Z+ejhwtRO2Fnkhq9OmKwV1+lUya0dqYy0cCnTX24=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DAvjRLwOg5CVu7YcwtBlINHcJRyn/lSXVd4PCl4ggF89EZ69T
	4D/Ua02VodIAj/XQBPa9ZsEGY4GK42ptg2mTmqlILxsYmSud5W/fnqiGPOJNJR3T1DTztm/m90M
	4X1WMSJhIX/1xNO3xorpTniuGycRi9ZWyQeW59AITs9oOdPFuz7HLb/kbZl99EmFbEAnZAdHV9Q
	+12cEZWYlDDyq/Uq99UgwMZF47GLg6SH5ze0GYWmk=
X-Gm-Gg: AZFdTZe/K9N5vfJEitJJwKbwlUAakqsF2ZlZ1pGrhMcdk2T6r5AZHQmiCDTBo50Hjep
	LAqNs33qJnZQpeUyhZBXvQzWm+ek3HwkdxAkiH6vecK4Q/z0Odd24UlEJ4mBWrvNtoCv8xgfXCX
	vlKCVlJxiwQhzOaA5SEpUzd7QDBghZ7raoxsTQhodqEKwCn995RYVh0dnlV5AJszmOKUJyBrwGV
	e5oqbuD307dAAPC/Q==
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6ba9b131d60mr22612613a12.16.1796233197506;
        Wed, 02 Dec 2026 09:39:57 -0800 (PST)
X-Received: by 2002:a05:6402:370d:b0:6ba:9b13:1726 with SMTP id
 4fb4d7f45d1cf-6ba9b131d60mr22612583a12.16.1796233197025; Wed, 02 Dec 2026
 09:39:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
In-Reply-To: <DNAE77V55ZSW.2R5MQMJS4U8ZL@nvidia.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 18:39:44 +0100
X-Gm-Features: Aa3M54oPMcjyfyHtBK3fR2iALOzyxXduTbfj5NqiLv6P9LPZkbzpAmP1sA_lfco
Message-ID: <CAEmasaXhPwzcq9y_69o_xHp2q12Mqk8wyo5K0xoG7G+pWSn7dg@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Zi Yan <ziy@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX+2E0FKG1wXcA
 j1yXcXDrden9bfCcSJwIAWq5elmhYp/GS9VFIgJbI6k4w3IzGoE21RaWKPYsskimeJ97tqmBGJ3
 JJlfvazVInKqf+3tsWEW5p5Qm7hYyZDfspp5EIymxLPB6lYYw/FkX/U7ucbBGtdoTNFlq4bhBpY
 yvzQQO+drWK0HxgKHACTvre9IbNVr3N00AKUhUEA9szf0iJj/kz827uMn3PCxGqRQCh6j+o9Svh
 3eaJojTwvt/t+0Zdmp2XDBJQOI+kAs0R+m9aTMffi9+Ovsfq12B4Tj1xWVBphz4j2NDmzkie8Wl
 DXjUWrg0sWKhOmBDhZI2rBlKHa9zmcmXzUV6rYr4AWdkcxhn+itfPMUvMMEB8IDPp6WpZRLaR5K
 7ojBtXnLpLfF39pS7ML8dp9Gd45pBUJxxqPnfjy5Ayr6rjIqwelpX4YYgdKZWB1NhoQh47CwVnE
 ZNnCGaiSQJzfonbFnEA==
X-Proofpoint-GUID: mhqcCHkQv9QglJempRyItAt6KYshjedk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MCBTYWx0ZWRfX7FVXZidKgtEY
 B/J9XChV1djgC/mtHojKF6iN3QmRSuthnCnrxE5XHDOOYC1BMZvdwSr5dkY8ES+JaGT2cvgoskv
 b1qMBeojCl2HjTiBFoduLsC1IwROdmo=
X-Authority-Analysis: v=2.4 cv=N9K8hG9B c=1 sm=1 tr=0 ts=6b1057ee cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=Ikd4Dj_1AAAA:8 a=bk7-KKVJhTdawYrioYQA:9 a=exo0XtXXlzUNWSuS:21
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: mhqcCHkQv9QglJempRyItAt6KYshjedk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_05,2025-10-01_01

Hi Zi,

On Wed, Dec 2, 2026 at 5:37=E2=80=AFPM Zi Yan <ziy@nvidia.com> wrote:
>
> >
> On Wed Dec 2, 2026 at 5:28 AM EST, Alexandre Ghiti wrote:
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Why would you expect the PMD mapping still exists after DONTNEED marks
> part of a PMD THP? I do not think it is reasonable.

Because the folio is not split yet and is still fully charged to the
cgroup, so let's keep the tlb benefits too?

> Could someone abuse
> it by always allocating PMD THPs and DONTNEED part of it just to get PMD
> mappings?

I'm probably missing your point but I don't see the benefit of doing
that, the thp would still be charged and RSS would not decrease.

>
> >
> > Besides, a THP is checked for being underused only once: it is queued on
> > the deferred split list when it is created, and the shrinker drops it f=
rom
> > the list for good once it has found it not underused. A long-lived THP
> > whose pages are freed later is never looked at again, so its unused mem=
ory
> > can't be reclaimed.
> >
> > When the underused THP shrinker can reclaim the range later, zero it in
> > place instead: it reads as zeroes, as MADV_DONTNEED requires, and the P=
MD
> > mapping stays. The THP is queued again on the deferred split list, so t=
he
> > shrinker looks at it again.
> >
> > For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no lon=
ger
> > leaves it partially mapped: the range reads as zeroes at once, and the
> > memory is given back when reclaim needs it, once the THP holds more than
> > max_ptes_none zeroed pages. Below that, the THP is not split even under
> > memory pressure, where the partially mapped THP used to be split: it ke=
eps
> > up to max_ptes_none zeroed pages, the waste khugepaged already allows w=
hen
> > collapsing.
> >
> > The range is zapped as before when the zeroed pages could not be freed,
> > e.g. with max_ptes_none at 511 (the default), or when anyone else may s=
ee
> > the THP, e.g. after fork or through a GUP pin.
> >
> > Results on a large production workload (THP=3Dalways, max_ptes_none=3D0,
> > allocator purging with MADV_DONTNEED), same allocator configuration bef=
ore
> > and after this patch:
>
> Since MADV_DONTNEED is slower, why is the perf not affected by it? The
> purge is done in the background?

No, the purge is done inline. But I measured roughly that the split of
a PMD costs at least as much as zeroing ~128 pages, so we can come up
with a "good" threshold: this patch does not make MADV_DONTNEED more
costly.

>
>
> >
> >   THPs and memory                       change
> >   ------------------------------------  ------
> >   THPs partially mapped                   -97%
> >   memory mapped by THPs (AnonHugePages)   +29%
> >   underused THP splits                   +145%
> >   PMD splits                              +10%
> >   workload anonymous memory              +0.2%
> >
> >   Performance                           change
> >   ------------------------------------  ------
> >   p50 latency                            -1.7%
> >   p99 latency                            -2.3%
> >   throughput                      within noise
> >   dTLB misses per instruction            -0.4%
> >   IPC                                    +0.2%
> >
> > Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>
> > ---
> > Open questions:
> >
> > - MADV_DONTNEED now zeroes the range synchronously, up to a whole PMD
> >   minus one page (2M on x86, 512M with 64K base pages on arm64). Should
> >   zeroing be capped, falling back to the split above some size?
> >
> > - A pin taken while the range is being zeroed goes unnoticed, as neither
> >   GUP-fast nor GUP takes the folio lock: a device write through it (e.g=
. an
> >   O_DIRECT read into the range from another thread) can land after
> >   MADV_DONTNEED returns. Only a process doing I/O into memory it is
> >   discarding can see it; pins that exist when the THP is checked fall b=
ack
> >   to the zap. Closing the window would take a PMD invalidation and a TLB
> >   flush per call, which this patch avoids, or GUP backing off on a folio
> >   being zeroed. Is the race acceptable?
> >
> > - RSS (and so oom_badness()), /proc/pid/pagemap and mincore() keep show=
ing
> >   the range as resident until the THP is split, where the zap made it
> >   disappear at once. memcg usage is unchanged: the THP stayed charged u=
ntil
> >   its split before too.
>
> It affects userspace apps checking RSS stats. What is the impact?

It's hard to know how userspace uses RSS, OOM victim selection uses
RSS (according to my AI) so this might make a process more likely to
be OOMed under pressure?

But note that the production workload I'm mentioning is a huge
partially-mapped consumer and you can see that it only increased RSS
by 0.2%.

Thanks for your feedback!

Alex

>
> >
> > - The cow (THP_RUN_SINGLE_PTE), khugepaged and transhuge-stress selftes=
ts
> >   use a partial MADV_DONTNEED to split a PMD, which MADV_DONTNEED never
> >   guaranteed. khugepaged sets max_ptes_none to 511 first, but cow and
> >   transhuge-stress keep the host's value: with a lower max_ptes_none th=
ey
> >   still pass, while silently testing a PMD-mapped THP. They should pin
> >   max_ptes_none or split the PMD explicitly (MADV_NOHUGEPAGE, mprotect(=
) or
> >   debugfs).
> >
> > PTE-mapped large folios (mTHP) are left for later.
> >
> >  include/linux/huge_mm.h |  2 ++
> >  include/linux/mm.h      |  2 ++
> >  mm/huge_memory.c        | 69 +++++++++++++++++++++++++++++++++++++++++
> >  mm/internal.h           |  3 ++
> >  mm/madvise.c            |  2 +-
> >  mm/memory.c             | 14 ++++++---
> >  6 files changed, 87 insertions(+), 5 deletions(-)
> >
>
>
> --
> Best Regards,
> Yan, Zi
>
>
