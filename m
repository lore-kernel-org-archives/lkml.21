Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796221604;
	b=nC1flCSxO8keo5cYujnoVmqsHDjcc5n+cF6qWvuG9OFL36NuyT9SIRpPcnmp53M6+SUW
	 53vuMJNYWvFO/H3QQbfMfLZR64DR+B+L4/KiUog/TCHDpmYgb+TsjfoGTiqq7uQx4/dX4
	 Sqowx6QjE/Es7KS/vD4sefqYOab70q00z2BZYuvJ8Dl8oyXlZMyZ2kpN0TaLSNdz5YxL0
	 Z6BHaODTtCcwyRjv8Ou4cg/u2+YzSjhY2w1vgsXwU8J3UkYBGSQ5//4KT+uzrtsQS5z+S
	 ZQ6n/NTg+fIJCfOp0Rb1ePmWNBh2jKgYVEdNZmF3stwm5r5XzmNvP2cdZKuo+LI0LPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=4WCf0ot7IPM0LE/BmgE4X8HwHGvze5jxBi/+OEwAH00=;
	b=i5brlipaWsd7ewe7ad9i2A9hGEOztQ2SH6nBpEaCYiC2o19iHoGxY9Eno7F/BmLCj6V9
	 0xQOrFLHEF5JWH/TXQ6MSGSeWLHjyoxMcuGeh+6oV2Uhd7J506DBxoZmBxZqNsQB7thm9
	 5c+B+MKhquQ2kkSeLXHjZ7GdD5mQR/JGpJmFPDJfjDEoHG1bN6gtCuVxgKitmEXIE+2mO
	 mydfdSyVzB64dVfHLiOLTNJpqxOb2PL0eScaE/mNBlM1yrFrpcYpNMCMwNL0KZteX+Jm2
	 mAi/TtygH+1a0jkuPM2IUxpweH3+9wd2xjdqbHQgcZ1EXrQPHQIM5GrLLqxOCXEav4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UOfjkT1Z;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA59606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA59606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UOfjkT1Z
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQGtP1533558
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:26:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=4WCf0ot7IPM0LE/BmgE4X8HwHGvze5jxBi/+O
	EwAH00=; b=UOfjkT1ZYHh7jzHvQVVdf6XIS7y7VcezJhheMpPKgLSftoQlB+KdU
	OUT1Pc7tLyiSyADNu9tRNOEs1lUcmZnw+xjYbDf846PTBaP6vvTuFq7JddLX7ZKe
	KbnFv4E7Pbgr7FryCIVEIMMp7lwvs2h/Pq6kXBMNsIgufZrmkwi8vN/ZYNO+AuiR
	AULlahglAtaxxWmpM8Vn6KUB5XBAsadyeIljgaDfqUF4n/Jr6xa4wxpQeosIo7+F
	y3Pph2UDZlFgVWEuQCaYU12BP8RzGwRVAtUgnlpZFPv/fBdNXICBmMX/7TlOcTWJ
	vAfp0UG/SF41ZKS3cYsXbvV9Ujr+JNE6A==
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja472xd3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:26:42 -0800 (PST)
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c505ee610feso1069459766b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:26:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221601; cv=none;
        d=google.com; s=arc-20260327;
        b=HZQ7f7EuqH7lFrkH/8dX8L2g3piST3oUx292ODHSj3lWxYwEx5wsgGYpmM/xoBB1Wz
         FIPwMFauxUXLlYzA9UlwhTXjwsbRQYHG9oJCEOYJh1SiUEUZHTnYicSxXWvSnTL0I7WR
         7N6LgcDI6WCUIKNuqQbYw3wknSd5ewtIVRQNt8lnbqYzkc1gU7IszrKxk6mfhRRA+YhK
         1AKBBhWsyuf0klYj/pykVpBwGK0sQxZ6QNCj4Xxak6DJrjMtp37Tvnanhccx4xFXpsEc
         CQAxmizNr67KbBZOE3a898nYMCNe/loFiRwuODRWRnT1Cmg2Ma7Vz2V8jDpeEWAF5EEl
         Nd7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=O+ilaNBMWlK3zutSsEq2Y6Y6rFisxr/HiTVYc7QgkF8=;
        fh=kUi9cL6vROFlEBvy6oIOV+iIYPbzj81XdPTifzCL49g=;
        b=hoj2BsUsxn12vPLaKlbUZMDlw8S1HuzyrynBJfmNV7gK7hny1eBNWA+rx2Uch6lGN9
         h4TFUKKu5nowRG1UL0UEx3+SSlQVUIqfPs2r196sFEN63Sizz5Sw5Pr2h6XwG+BkdMRh
         8X+8uFcUy5o96AWRVouw2A8Ef5nenr/P7mykBxsK1ZglM2SVxWMeFPmmxcrnjXkAO3kO
         VqnpJjzUk8lg1HPEwfAfPaH1KoSfwiwsMQBLbfT6xqji9/2lBRFg3k5spvKI71wKJCt/
         4e7vYmiIxDH91EHkJax/2ZMbSgB/+UwqBW3/8RLXs7wO/LIiay44hs4hwOFQMgnKXFy8
         gIww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221601; x=1796826401;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+ilaNBMWlK3zutSsEq2Y6Y6rFisxr/HiTVYc7QgkF8=;
        b=X6jL9oHzdhtRo12XIbhwM6pVi5fNTncFEZCee3A+6c53PDCuAyuFbI137JJ1qQwYZ7
         MQqLd0Y/U7n2Xs2qb7tW/hJEpKuHfjT9vGH0a2u3NduiiM8LRVkq0UBBG4yP8qiCWt/Z
         xX8kig1gkCuTr53+dn78+BAkj1NT0R4sqE53iOCgBV4C7UNfH5aDbOcGMq11OJGVVqZm
         n4mQPpwHt8ihi715whWiYvs8S7m6VI8gXtd0UbQYXc3sviq0KBHnk9T56rqjiemargyI
         44fL3mxLgZk1cQNw3yZawJgy2+D6E4lc25U8FGp2Kmq8NSv+bMyHf+3iZRCbVIeTxi3/
         bjZA==
X-Forwarded-Encrypted: i=1; AL+hErEBdNSI4C68RhdVSIpaFFcp+KDyJiNVMVwQZ1o/7YpbOw80qI+ngRTBZzje5XLjTAuXhIsKQRJ0i45DHXU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9TVCvFWGyrOloApA6K02U7vNaHXrB3LIB0w0yt7TVq+QRbwLn
	C+1oHhigIqd40F2DU2/EyddB9gQdpNydIU78ZZ4HTvvDfCpxdhXj9Rj2mvRcZtZek/qY9/H/01P
	xQHj/vQa4klWWk46kRjr5gead+Gk1sAkek5OBAdmyC/exglvouK+OSQsZLGI/PrRLdXM2SP95FY
	lZgidN/DS/5QwldL7NCAGFKatiUf0BranlW5C5qn0=
X-Gm-Gg: AZFdTZdIAlIyK7wNkN1bzj7fMUDCfj7vM8DdxGPkJPFo2sz0/zagoZxy+RIgxaXdq5N
	1/bkd1yQVHLn/ovmvSGe1w4zSDrimYwvGCTGZVvgm49z6DWna7t9/g+hBKxrOF+Sn+kIRk0EYCm
	GyBtVfMESlL8TdslzqrjglAKnvQHzg6nxJcRuasNY9GHSENZiXweej4ltfgZGMDxWjNvgXWU0wv
	EFJH/2kAQiwG1nt/w==
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id a640c23a62f3a-c513aacd82cmr3348864266b.10.1796221600927;
        Wed, 02 Dec 2026 06:26:40 -0800 (PST)
X-Received: by 2002:a17:907:a890:b0:c41:266:68a7 with SMTP id
 a640c23a62f3a-c513aacd82cmr3348860366b.10.1796221600330; Wed, 02 Dec 2026
 06:26:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
In-Reply-To: <d613d0af-f924-4da8-803d-3c955870214e@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 15:26:29 +0100
X-Gm-Features: Aa3M54r5vrL-XHd4EfqNGAwPpSCVTE1TRtnXwl8T_kSuKza8TrDfsmauBRGz6FM
Message-ID: <CAEmasaXHshPc4tOap+QfJHje8nSaLLyydabeXpML37LOTsSdog@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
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
X-Proofpoint-GUID: IvJjQxEuoT6gEl0w8qZI52ahZRMXzyqB
X-Authority-Analysis: v=2.4 cv=Valir1p9 c=1 sm=1 tr=0 ts=6b102aa2 cx=c_pps
 a=edIAN7ErZTGbxav20d8A7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=jCddH8ec0KUNCymVuxII:22
 a=VwQbUJbxAAAA:8 a=ijyvdVqPOxiXapKr-pMA:9 a=QEXdDO2ut3YA:10
 a=nIuFr-8touD1a-RngYHT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfX6l84GJevZoLt
 Z1PcabWywcTkDt7N6tsExegXqXB89DayQbL3AXaNw7A2SxAxFkn9D7JLLo4phf9M4m7SMohhg0p
 yeM1DN6ignB+4ybc2UBk31XxabzO4nqaXT6ZvI5enKtDAVUSEtwwvdsCmtHCyT2DXOQYqGpLE1p
 zM3/OQMViJPcWKUfLGVdYgYsp9g3bvVu4hdgwl9SQLNJMDcVfdcPsrCfdqZo08KXZqbKjUztXBA
 GrGQrm0DGDsIB+PEftXS9PCmzfFRKLusE+J5JxhrACXq3iQ50Gxi0Z3Zl0Pi85EtAE9FvFmC/1z
 SUHfhcIeCdsDNPh4zFtYunOSLqfG32lJJBOk5lSJZBoVCl8WJk0xHEQkm/yMULGrhvQPL201NHD
 x0W+kGA5lqy4RA3cO8hFiIgK5d0fi7hgeOTPLrrKRTp9uoHnTElON7NZjJw4I+6Wnzcb6QTSWPP
 IuBhWTQuwUhUdG9/6Zw==
X-Proofpoint-ORIG-GUID: IvJjQxEuoT6gEl0w8qZI52ahZRMXzyqB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NyBTYWx0ZWRfXwNuHZIPdz+ZR
 6R/thLe3dHqlXEZO2LORnHQ+O+RLZCMIM4zCuOfouLoJt/mK2BtQFUq2XQRXzwL5DyqjqllA1Lw
 G+goiyQrawg3UrB1/uPNchhSFdKTTvw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

Hi David,

On Wed, Dec 2, 2026 at 12:22=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/2/26 11:28, Alexandre Ghiti wrote:
>
> Hi,
>
> > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP spli=
ts
> > the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> > stays allocated and charged as a whole, now partially mapped, until the
> > deferred split shrinker splits it under memory pressure. Until then the
> > process has lost the PMD mapping, and the TLB reach that comes with it,=
 for
> > no memory benefit.
>
> Right. User space should avoid doing stupid things.

I think it's hard for userspace when a hugepage becomes partly used,
it can either keep it whole and waste its free memory, or give the
free pages back with MADV_DONTNEED and lose the PMD. I see
MADV_DONTNEED as an honest hint from userspace: "I have used this THP
for a while, but I'm not sure I'll need all of it in the near future,
but I'd like to keep the TLB benefits as long as possible. But under
memory pressure, the kernel can take it."

>
> >
> > Besides, a THP is checked for being underused only once: it is queued on
> > the deferred split list when it is created, and the shrinker drops it f=
rom
> > the list for good once it has found it not underused. A long-lived THP
> > whose pages are freed later is never looked at again, so its unused mem=
ory
> > can't be reclaimed.
>
> The job of the underused shrinking is to detect over-allocation. Not "use=
r space
> used it and then partially freed it".

I thought the goal of the underused shrinker was broader than just
over-allocation, which raises these questions:

- do we need to detect *underused* THPs? I think we do, to reduce
internal fragmentation over time.
- for now, zero pages are the only way to detect them, so should the
kernel clear the freed pages or should userspace? Userspace already
uses MADV_DONTNEED to tell the kernel that the THP is sparse and can
be reclaimed.

>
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
> > +
> > +     if ((vma->vm_flags & VM_MTE) || userfaultfd_armed(vma) ||
> > +         mm_forbids_zeropage(vma->vm_mm))
> > +             return false;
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
> > +     if (!folio || !folio_test_anon(folio) ||
> > +         !PageAnonExclusive(&folio->page) || folio_test_mlocked(folio)=
 ||
> > +         folio_contain_hwpoisoned_page(folio) ||
> > +         folio_ref_count(folio) !=3D folio_expected_ref_count(folio) ||
> > +         !folio_trylock(folio)) {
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
> > +
> > +     /*
> > +      * Mark the PMD dirty, and soft-dirty, as a write through it woul=
d. If
> > +      * the PMD was split meanwhile, let the caller zap the range inst=
ead.
> > +      */
> > +     ptl =3D pmd_lock(vma->vm_mm, pmd);
> > +     orig_pmd =3D pmdp_get(pmd);
> > +     ret =3D pmd_present(orig_pmd) && pmd_trans_huge(orig_pmd) &&
> > +           pmd_folio(orig_pmd) =3D=3D folio;
> > +     if (ret) {
> > +             touch_pmd(vma, haddr, pmd, true);
> > +             deferred_split_folio(folio, false);
> > +     }
> > +     spin_unlock(ptl);
> > +
> > +     folio_unlock(folio);
> > +     folio_put(folio);
> > +     return ret;
> > +}
>
> There is not a lot I like about this code :)
>
> Why can't user space just do reasonable things instead?
>
> --
> Cheers,
>
> David
>

Thanks for the quick review!

Alex
