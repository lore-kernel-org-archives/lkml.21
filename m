Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796307066;
	b=ULJ+Jes5aVSDmoSXJh3fDh+LCh3ZnC3/ZuYO/a1lnQBym0v1njbtWZpy0KlRM6lM/Mg9
	 5hPo6aBtT5SaizUowBrw1Cpifg6UxXxJGArlGZ37uNv/r+/ZTLlX9kvxJ6UMFvPf+SJcs
	 qJMohZY4CgHpvausjsW8bem9vQXVRKoup08YjHLL5+Y6LXBSeU9XLiyQ5Ym1gyBgyOS+l
	 OE0WC2yln/cVjU7tjxiOUUMgUWC6+FH2gsEmHdA1mWfD4Rnw86Ut3+mo6nmQGapUl6xO/
	 N1FM7cUztOI5z4KAm4iyYaBSzs5UEE7EJhUIlMCXD7D90b4ZrlgVQFNl3AQ9guGcX/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=sYQXEunUHY0Z4huin1/ZiP8j8ZySJsg/i4prTMzdJew=;
	b=uk2IdOupxcYIxes0M0W29BroaQZO2uh4Oyc63DJwD2OVlBvLPRkGihQO3jRaOpzHAl9U
	 /NNpDrEcTxHmY+UxjtPa+ysoZ7Wfh4ruQqnHRHWXIN+MF429gNzldYrQ64ul5qM5UI3+R
	 PNpJhmfwhaH4rBi0d7qTiAHJxIial4gtPXG6BSC3PMPvtDK7Y47CGFzNHoQxc73b6iUct
	 NLVs0iYpZt9faM8T7BDoa+mCN50xif+ozsSqOn6y20nX5U9REu3O996a0mp/QFqd1Qu2Q
	 Xs9aOzzRL2bQKwxvcuIJIkn6JF0mEZiyL5BaET3SiFlCHsuO3/Fg6cnI077zvtp+ChA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="Ht+xQ/F6";
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C7EB606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C7EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ht+xQ/F6
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAYZV2741577
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:11:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=sYQXEunUHY0Z4huin1/ZiP8j8ZySJsg/i4prT
	MzdJew=; b=Ht+xQ/F6aiqflt83NzXwwL6oz2Bm3Ty8G1ZbPua3UEwGRRe5kCf4y
	2FtyisLD07QWdHnzWzjzdXI7E8ZbY8hcTefRiuFpifPaLyMj313UC/L2aHYRqxjN
	SJ64BXtuJhgvejWWKCL725WsH8y/RMryzvw9aZiwnbcrvfvy53ucOSS33qouwZiY
	uaTMyPnphXtQpan67/pWhnnZvgR6IIUysg7DsGd9BgbEYU0YSedf1CEvEot2zRIw
	liI1DKzNfLBff3JoxfIbFrhyiAidE4bqSVYNwDiZOn/7xuF7k1tZyw814S/I/J4p
	+BkXnG8/mbb6lK2opE//zODTNMiYshBPQ==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by m0001303.ppops.net (PPS) with ESMTPS id 4jawr7uqhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:11:04 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6bb067d094fso916357a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307063; cv=none;
        d=google.com; s=arc-20260327;
        b=m9tn+GuDS2uiAaedR4gE+la8amCyGvh6j7qjP0krXhRid7uOZsi3zVCmEhISDtYWEo
         bghuT++Ccemfi/AwcFUfxJswYmTbUDXjRRlVnkM3/ax6DBxl1xh4L6HsF6O4BkEWPsjt
         FdkAOXWiFHaQySzqNfgPSUHVrDnrcy3BFvXerL0R1GJd251dkzGPl4sGpqacZw/FnYEc
         m801umSuWsAc84I8kV5uJjufc6/uyZg9uyWga2uVv+FRrTD+J5D+F1M8hDQSKHpPbrC2
         QpFlwwLUfwLI1acuPRyzI98xcBaQMXC6wLemGz1BR0VHz/ArJBiPsmkegbISjXFe7zM/
         HGKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=T09g0GG6c8u4329izPXCHab1gJgFCI6JfVS1qid95OA=;
        fh=IqwkJgHZOLi79ikP6QU3UGrjmsQ+IIej7pyfkjTImME=;
        b=Ks5DfomdbzOBt8YARZLm9M+x/hiGRuUJ/xPG+jfzXDhhWMKA3gapqpxFdfmwKssgl/
         c/507Q6Cnm607L/tAE/P5Ru8VSbChFC6z/2yDHRdiTT9RKUF4Irr+SISwsApKSGxGyLn
         J7OWYeSH79cqMpVGTt9BM/0ZKV4JnQ6IJ+Lk+8xB7z/v/ghhLHL0aGTvqjTm4r4y6cC5
         W9I/7a1EHzgDVNelmQTcx7aeMx/9cPrhTc3wEdG1ZSUtQkx3Jqb0XJbrzXfq3SHrm735
         s/TpVTCkeFypmx8H60yzWR5h5xnCPh4NpPPWctZoBowY55+TSxf+g2I8+OyVwiubuA0f
         vH4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307063; x=1796911863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T09g0GG6c8u4329izPXCHab1gJgFCI6JfVS1qid95OA=;
        b=E0U337aIX8S40X0lpDrO2YxWDRwZwH+LqE0qBmblS/YM7oKztDxLXL14FRvzyt/juC
         Iv2LW4+aW8aTkAd2VI9y+5i8Ac4Cii+672p+ntI/it44e6h2SFtcW4Pd0lSHq6SpZOhm
         /lUXFdR9NMEWW+w5v+atzB75fkxrMgPbSuav/aHcyDg2672S188zas2GqhEaBK2xV2Er
         N/qhO9h4qdWX1BVonbuk6VIWe9y/Z3xWZyHRnfLHBQ+H/j9sZVKgmH5NWwUWF2KDMm0c
         KDw5Rp/VmxplrqPLPaBil42i7RWRu4L/S8IwAFlVFyeoyPxOLlr4JkpuXCl6xKClVK1R
         zgoQ==
X-Forwarded-Encrypted: i=1; AL+hErFbMon5oD6V5pcgAKjecmHrTSInKB9CrecIwl1XGNdM4j5j6cvFK6+88/blXdYfXnSpxzwYfdNkVlNvUuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xT40RNC4Fbc9noMg/k1lHk5LghnxqImfOfwHFNZppucLDwbMG
	M0sZpKFpult0Z5Hesgn3zc1ulw5sVFVjptLJo7onzcvDKTkoO88YoWeYQxZ0V2vvBcc2JVOaOLo
	hoA9jqzHCxd1yfY28dW7HMcJc6vySdDRrXVM42rex8PLNm//yrYX/S08SRvvG+EWhdXqNbbpyqN
	r9DOsU0LWYrQMNSgiNe4+bMY0ERZ1fKBgte02ECE8=
X-Gm-Gg: AZFdTZdGfT5KzFIm8tcHj5WtS3LDgL5+I/fakc5bQzovbTohMeV1k43fN2jFkV+xQ6s
	4w9P1RMG9NoWKSH2sIM4xV84U9OWgm+mZJlr+yfmJyT/vFWtd0sEX6cW27i+hOHvvX6VJDOBjTe
	ZmILbTK7go/qf3lqhrXraFCwS1nSD7jLNm48uC2DM6HHFGJ6wcs0hz0klUf30oOFWqrcd0do2OJ
	o291m8yXwCSSw7Yug==
X-Received: by 2002:a05:6402:d0b:b0:6bb:579a:c506 with SMTP id 4fb4d7f45d1cf-6bc997bf98emr1451002a12.2.1796307062821;
        Thu, 03 Dec 2026 06:11:02 -0800 (PST)
X-Received: by 2002:a05:6402:d0b:b0:6bb:579a:c506 with SMTP id
 4fb4d7f45d1cf-6bc997bf98emr1450969a12.2.1796307062167; Thu, 03 Dec 2026
 06:11:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <aw_5scncVDiSIJmU@gremlin>
In-Reply-To: <aw_5scncVDiSIJmU@gremlin>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:10:49 +0100
X-Gm-Features: Aa3M54qqHMQblRO5Mbzc0kzipN9v7LvWenYeiRrbSk4GkYn90w8OZizEyEBU7Oo
Message-ID: <CAEmasaUFoGkFVC9jPch4peuxBejbPL3O=5Ak4d+fRKdZbKbjpQ@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Suren Baghdasaryan <surenb@google.com>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX4jopN1p2jNrB
 vjzsRlT8EkZJsz/09UrLgzncztGygZbvX+26bTqnmGLedU2Muh48Gxv5212ucWwHEVJuf7eSzVA
 kRIRkiUrX5IL4tYj8Eq5Bn6fmMxjtqM=
X-Proofpoint-GUID: daeEIxPjNq4leujjHp-oGQ1kCgBXnYjn
X-Authority-Analysis: v=2.4 cv=Woy+otfv c=1 sm=1 tr=0 ts=6b117878 cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=QAe3uNRbGF2Qzqz5BLcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX2rYRJOQ7/7EP
 WG1VPozEQwoaGDRh4iW1nHNCRvHq2Ta/5Aa6VvRHxLxlW7H+wi35I0/mraGcpwRWw2MivAL2AUe
 V2q8KNFaHlI/P8vlR1HH01uxVPLOoOBnxmsvJGcW7wCZX6WJHvQ4zqhOtlPfq39zulgytcGaMoq
 1wJ55zDG06zMSBugZ0ve0n+7XrOOvvPdkFFf5wpCA/LoPfVAto5UPYk+CfaiiMYoqMlpMx/jvIZ
 eNhp5EuQ5yZ5eN1sHo8n90TOsLR9Ix+2j7VZDUST777ppC50OcIXohzd2LE7nwB5H5Maz+4mKAX
 eReWQj0uFtctgZS8jgM+qRHOixpa3hvfsajcd8ebH+18je/tL2Rq/PWKtBNnMzI53teW1da3Z+g
 zqu2TYAJjUNQGvLKsj4WMIUtlCY7S3YN3sIdoWva8NRroXKpiCBJ9+HeKuRX7abgU4OrtvDyERb
 mSpOCJDy6sjnXpPsOQw==
X-Proofpoint-ORIG-GUID: daeEIxPjNq4leujjHp-oGQ1kCgBXnYjn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01

Hi Lorenzo,

On Wed, Dec 2, 2026 at 12:22=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> >
> On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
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
> This whole thing reads like AI, too dense, too may words, not to the poin=
t,
> not for humans.
>
> It needs human rewriting to be succinct and sane.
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
>
> OK I see this is an RFC, I will leave it to the THP maintainers for an
> architectural review, but the code needs rewriting for it to be
> in any way upstreamable.
>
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
>
> This reads LLM-generated and packs a ton into each paragraph. Can you wri=
te
> this for humans please?
>
> >
> > PTE-mapped large folios (mTHP) are left for later.
>
> Is that the plan going forward? Weird to have a million words on open
> questions above then nothing on this :)
>
> >
> >  include/linux/huge_mm.h |  2 ++
> >  include/linux/mm.h      |  2 ++
> >  mm/huge_memory.c        | 69 +++++++++++++++++++++++++++++++++++++++++
> >  mm/internal.h           |  3 ++
> >  mm/madvise.c            |  2 +-
> >  mm/memory.c             | 14 ++++++---
> >  6 files changed, 87 insertions(+), 5 deletions(-)
> >
> > diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
> > index 087920c38163..4ca675435856 100644
> > --- a/include/linux/huge_mm.h
> > +++ b/include/linux/huge_mm.h
> > @@ -28,6 +28,8 @@ bool madvise_free_huge_pmd(struct mmu_gather *tlb, st=
ruct vm_area_struct *vma,
> >                          pmd_t *pmd, unsigned long addr, unsigned long =
next);
> >  bool zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma, =
pmd_t *pmd,
> >                 unsigned long addr);
> > +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> > +                      unsigned long addr, unsigned long end);
> >  int zap_huge_pud(struct mmu_gather *tlb, struct vm_area_struct *vma, p=
ud_t *pud,
> >                unsigned long addr);
> >  bool move_huge_pmd(struct vm_area_struct *vma, unsigned long old_addr,
> > diff --git a/include/linux/mm.h b/include/linux/mm.h
> > index 00abd4d250a9..d28ba827f1d5 100644
> > --- a/include/linux/mm.h
> > +++ b/include/linux/mm.h
> > @@ -3413,6 +3413,8 @@ struct zap_details {
> >  #define  ZAP_FLAG_DROP_MARKER        ((__force zap_flags_t) BIT(0))
> >  /* Set in unmap_vmas() to indicate a final unmap call.  Only used by h=
ugetlb */
> >  #define  ZAP_FLAG_UNMAP              ((__force zap_flags_t) BIT(1))
> > +/* MADV_DONTNEED: zero part of a PMD-mapped THP in place instead of sp=
litting */
> > +#define  ZAP_FLAG_ZERO_PARTIAL_THP   ((__force zap_flags_t) BIT(2))
>
> Do we really have to expand this horrible interface any further?
>
> >
> >  #ifdef CONFIG_MMU
> >  extern bool can_do_mlock(void);
> > diff --git a/mm/huge_memory.c b/mm/huge_memory.c
> > index 4fc888ddfb69..121da9397194 100644
> > --- a/mm/huge_memory.c
> > +++ b/mm/huge_memory.c
> > @@ -2623,6 +2623,75 @@ bool zap_huge_pmd(struct mmu_gather *tlb, struct=
 vm_area_struct *vma,
> >       return true;
> >  }
> >
> > +/*
> > + * MADV_DONTNEED on [addr, end), part of a PMD-mapped THP: zero it in =
place
> > + * instead of splitting the PMD, and queue the THP for the deferred sp=
lit
> > + * shrinker, which frees the zeroed pages once the THP is underused. R=
eturn
> > + * false if the caller must split the PMD and zap the range instead.
> > + */
>
> This comment is horribly schloppy. The functino name has nothing to do wi=
th
> it, and this is now a function you're exposing to a header called 'zero
> huge PMD range' but the comment talks about a use case?
>
> Horrible sorry.
>
> > +bool zero_huge_pmd_range(struct vm_area_struct *vma, pmd_t *pmd,
> > +                      unsigned long addr, unsigned long end)
> > +{
> > +     unsigned long haddr =3D addr & HPAGE_PMD_MASK;
> > +     struct folio *folio;
> > +     spinlock_t *ptl;
> > +     pmd_t orig_pmd;
> > +     bool ret;
> > +
> > +     /* With max_ptes_none at 511, no THP is ever underused. */
> > +     if (!READ_ONCE(split_underused_thp) ||
> > +         khugepaged_max_ptes_none =3D=3D HPAGE_PMD_NR - 1)
> > +             return false;
>
> This feels like it should be abstracted.
>
> > +
> > +     if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
>
> Why are you using the legacy VMA flag interface in new code? And why
> explicitly reference an x86 feature?...
>
> These are all signals that you didn't abstract things correctly.
>
> > +         mm_forbids_zeropage(vma->vm_mm))
> > +             return false;
>
> No (SHORT) comment to explain why these are excluded?
>
> > +
> > +     ptl =3D pmd_trans_huge_lock(pmd, vma);
> > +     if (!ptl)
> > +             return false;
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     if (is_huge_zero_pmd(orig_pmd)) {
> > +             spin_unlock(ptl);
> > +             return true;
> > +     }
> > +
> > +     folio =3D pmd_present(orig_pmd) ?
> > +             vm_normal_folio_pmd(vma, haddr, orig_pmd) : NULL;
>
> Err what? You just use vm_normal_folio_pmd() no?
>
> > +     if (!folio || !folio_test_anon(folio) ||
> > +         !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio)=
 ||
> > +         folio_contain_hwpoisoned_page(folio) ||
> > +         folio_ref_count(folio) !=3D folio_expected_ref_count(folio) ||
> > +         !folio_trylock(folio)) {
>
> This is DISGUSTING :) I'm sorry. 7 conditions all in one continued line of
> varying types.
>
> You need to abstract the code in such a way as to avoid something like
> this, it's totally un-upstreamable and isn't what kernel code looks like.
>
> THP code is horrible enough let's not make it worse.
>
> > +             spin_unlock(ptl);
> > +             return false;
> > +     }
> > +     folio_get(folio);
> > +     spin_unlock(ptl);
> > +
> > +     flush_cache_range(vma, addr, end);
> > +     clear_contig_highpages(folio_page(folio, (addr - haddr) >> PAGE_S=
HIFT),
> > +                            addr, (end - addr) >> PAGE_SHIFT);
>
> Why is this function now exposed? Also _horribly_ open-coded shifted
> values.
>
> > +
> > +     /*
> > +      * Mark the PMD dirty, and soft-dirty, as a write through it woul=
d. If
> > +      * the PMD was split meanwhile, let the caller zap the range inst=
ead.
> > +      */
>
> Where are you marking it dirty? Also please don't mention soft-dirty it's=
 a
> distraction and no need to point a niche thing out (begs question as to w=
hy
> you didn't mention anything else niche).
>
> I find the comment actually quite confusing here in general. Needs to be =
cleareer.
>
> > +     ptl =3D pmd_lock(vma->vm_mm, pmd);
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     ret =3D pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> > +           pmd_folio(orig_pmd) =3D=3D folio;
> > +     if (ret) {
> > +             touch_pmd(vma, haddr, pmd, true);
> > +             deferred_split_folio(folio, false);
> > +     }
>
> Again this code is just utterly horrible. Also you already checked for
> pmd_present(orig_pmd) above...
>
> THP code is horrible enough without just piling on more horrors.
>
> > +     spin_unlock(ptl);
> > +
> > +     folio_unlock(folio);
> > +     folio_put(folio);
> > +     return ret;
> > +}
> > +
> >  #ifndef pmd_move_must_withdraw
> >  static inline int pmd_move_must_withdraw(spinlock_t *new_pmd_ptl,
> >                                        spinlock_t *old_pmd_ptl,
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 8942e57744a9..afa301cf8eaf 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -281,6 +281,9 @@ static inline int mmap_file(struct file *file, stru=
ct vm_area_struct *vma)
> >
> >  /* unmap_vmas is in mm/memory.c */
> >  void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
> > +/* clear_contig_highpages is in mm/memory.c */
> > +void clear_contig_highpages(struct page *page, unsigned long addr,
> > +                         unsigned int nr_pages);
> >
> >  #ifdef CONFIG_MMU
> >
> > diff --git a/mm/madvise.c b/mm/madvise.c
> > index 66600e82605c..35114546008e 100644
> > --- a/mm/madvise.c
> > +++ b/mm/madvise.c
> > @@ -888,7 +888,7 @@ static void zap_range(struct madvise_behavior *madv=
_behavior,
> >  static long madvise_dontneed_single_vma(struct madvise_behavior *madv_=
behavior)
> >
> >  {
> > -     zap_range(madv_behavior, 0);
> > +     zap_range(madv_behavior, ZAP_FLAG_ZERO_PARTIAL_THP);
>
> No explanation? So somebody reading this 'just has to know'?
>
> >       return 0;
> >  }
> >
> > diff --git a/mm/memory.c b/mm/memory.c
> > index 82e1ec8e44e7..36a43b7ece84 100644
> > --- a/mm/memory.c
> > +++ b/mm/memory.c
> > @@ -2112,9 +2112,15 @@ static inline unsigned long zap_pmd_range(struct=
 mmu_gather *tlb,
> >       do {
> >               next =3D pmd_addr_end(addr, end);
> >               if (pmd_is_huge(*pmd)) {
> > -                     if (next - addr !=3D HPAGE_PMD_SIZE)
> > +                     if (next - addr !=3D HPAGE_PMD_SIZE) {
> > +                             if (details &&
> > +                                 (details->zap_flags & ZAP_FLAG_ZERO_P=
ARTIAL_THP) &&
> > +                                 zero_huge_pmd_range(vma, pmd, addr, n=
ext)) {
> > +                                     addr =3D next;
> > +                                     continue;
> > +                             }
>
> This is also UTTERLY disgusting lord above. And no comment, obviously...!
>
> Don't indent like this, don't put so many conditions on one line, _refact=
or
> code_ to accommodate your change sensibly, don't just add technical debt
> into open-coded bits.
>
>
> >                               __split_huge_pmd(vma, pmd, addr, false);
> > -                     else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
> > +                     } else if (zap_huge_pmd(tlb, vma, pmd, addr)) {
> >                               addr =3D next;
> >                               continue;
> >                       }
> > @@ -7674,8 +7680,8 @@ static inline int process_huge_page(
> >       return 0;
> >  }
> >
> > -static void clear_contig_highpages(struct page *page, unsigned long ad=
dr,
> > -                                unsigned int nr_pages)
> > +void clear_contig_highpages(struct page *page, unsigned long addr,
> > +                         unsigned int nr_pages)
>
> Why are you exposing this?
>
> >  {
> >       unsigned int i, count;
> >       /*
> >
> > base-commit: 0bbbdf85abf48b019cb8dd7a6e87f0a8995fdcd2
> > --
> > 2.53.1-Meta
> >
>
> --
> Cheers, Lorenzo
>

This RFC will stay at the RFC-stage I'm afraid.

Thanks for the thorough review, I'll keep all your points in mind for
future patches.

Thanks,

Alex
