Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796638510;
	b=bU/qDnmsQMisRemDtm7XRG2NqmhKeydUA5zQTsNiwq+99C6bLT730I/BkEtA5N8U1BDH
	 rA32pY/FLg+JMqwZWMUyTKzWV9tT9RNLTjBVdn8a16+vJe5KFMwGDJCFSgHRWtie36GwR
	 wpFl0tNROZFG09q3koXp8KchR59EMLItZc9Be0Uvg1uzWvyU/xp/kGBsPtXqT41yWgnIF
	 cIXRuP38SQGm0OwPEaSBwhojo7CizBLvJftolg+RtAwPvikBRZD6OlOqC2hQU1PrL1CRS
	 EClPvvl6+HrFmESQOuOUAQWlWGfMa3AtJZfnx3MQ5NMR6LEcCxtxtZuaGkRDK6opAWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=HBQJhy1E2qoXRNSMdN9SghX2NfuRwbz9HV0RRcRx5R0=;
	b=KLFuBwKL6LdskvwuM1Yox6LfblOAJjQBPlWwXVpp2MjNjwYEtsFBOgQz9visQBYFSCfS
	 Q54Ut21JAS9N5UtFTUvaSaLYGYS+2r7PG1juhrRUJFdvRtdibD9k1iS30d4TpgObLnSRn
	 BLzeLDsPrvhhrQ0EPea279ZuaNEFBhjXpbvhyVGavXuS1fAw2nGnndQUnFgaiP9aMAwj3
	 MIUhxu5ItT6nkfIjTaECHL6on1/ByR4TrbK46tpG1WgAoUHKBvoRFZhbDgbrAQdpW+ssg
	 lFo02QjNkS5Z+cv6+XuEYTAr04sJVxdcEX+kSfBX6enr6caZ2eCsGeikhxY+v4BPiuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DCUu3BrN;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C71F606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C71F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DCUu3BrN
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76iQ2i3409932
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 02:15:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=HBQJhy1E2qoXRNSMdN9SghX2NfuRwbz9HV0RR
	cRx5R0=; b=DCUu3BrNkuhJxRGHIPE91mS8xJPJ6Cliw2BHTRzOGRK5IJCd4z7JC
	PHeJ8eYZUB0Cs3ugK8bLXEB2FPui+mIfrGj2RFmnxdH4LJEgJdK0wb/PJEmvG1iS
	2zAvYP9bz3y6b06lH/njIQrZfzdv1+5rJMPrv3I8/gQC3N6G02DL7dbWzs0xUtKE
	ueOxmdhdNcpifLZvAJ2ycCjv2taG7Qh0XS4jMu3zdBmlicXUcxK6CmipTvmMC86+
	oyN4KJJ/e4vTfXLKEeww2iiPuqk3UaHBSjmJSnr7Wfdk2e2kYTHTy/eXmX1mPiDs
	Z5XaCwDpLtEt8pP4cF9jx0iNJhgQj9EpQ==
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com [209.85.208.72])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch7gqus3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:15:08 -0800 (PST)
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6b3dc91781fso2711874a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:15:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638507; cv=none;
        d=google.com; s=arc-20260327;
        b=J5ZY6hcu0Iji3CKqT3cZMpJDDMl2Nb3YCbXxNK6d3pbGZE/onyfcH9YcYVkWfdTB8Q
         MrRzlmroiPPP11iJ0MJHfoI1O+EClxPZbA8gM6Ky0S6sG+epZs/x5/F698TK8/k0RAZB
         5N7H6kH4sK7Q43f2DnGCsHM2jTL+S1hqcEcQ55KTxf+kvgdyjZzpeL++pFl9Y/7FCE7m
         /X9b9FGo4A6hGscbfydYAl+N46HafaDouJ1LgyjQ6T62ZdWq/2NIJVNWeiBT8waqfyr2
         BuVdSsCirj888T8r+3UVZ+NYWyzinkAAXpFroTfnEi6AMSlarELY9jSz9ZYnM8o1crVN
         is0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=HE57eWe9WbAqjY/xOMD2ywOvcLu8+9t9Y6er8xGH2F4=;
        fh=q6P6qawezegUO6USYwRWmej5CItu1wYsATtPMVPCR60=;
        b=DK2hMQ3yLZv26gtl1u7BOufGeD6EQpr9dvhbuCqeoNekHfHnGkpgLPCEHS+J239VjG
         dK6RAzSI2Gkw+KKAccWdpAnXJobOY6M30xyfDaFiJ7HxsDJRH2edTEfqPpn22CYKdxzs
         SjD+JNiB2337oQNfCiCRblX5AH/rx29zxDsCznlD+CKCSsKIeljVjHz1ECtCKTw0IOuv
         0tIipSS/6/s5BU6OkYIFgYCLxOFpYCR6vILIvKLbGq9Tg2xv2i7B+icLRYQ2jtG7GYxY
         eWVlwL7fu637pHrNmAwLdT2Y77iqpFEh3JgGuJDeQeOmBFg4PU5txHoDpRTX/xBwTFQ1
         C3+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638507; x=1797243307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HE57eWe9WbAqjY/xOMD2ywOvcLu8+9t9Y6er8xGH2F4=;
        b=yvxCSndLlzsg+XcXW/gQJ64UOZqgrFT2pW7YF+hWDnzumnPM9XGdmd3wSbT/Mav/p1
         x3S7C1zrux3H7Jq47yllc23cQ+5mHy6/2KlPz5LG9fj/T2QsjEGXfi7Soc3kYX9SeJw5
         0bRNYGPPCUEbSM/dPd0S8UWGO8ObaZ87cc4QoAmdv01InuOqOvu2tUrkJsftDZTg5ymf
         M29/1cjVgUMaDEpHFs1IMsq4bGGxbP3oDdRwSHAcYCNSQwr3zDuNLqc3AgBFtXqMFW/b
         dGHg30+NNfuFQr2gQ7DV1GrKq/ZzBdGf4vb3qfMTmR1kvIFO3GRBc1f/b3ijP7o9Wkyk
         fSlw==
X-Forwarded-Encrypted: i=1; AL+hErFXF43mJy9Fd2LvEVKJjcYvyLgRjcxJszQ2z0LQsI7LcVQSTI2VFUyYwjvYgwVFX2h4Ms9porqHxTYdKZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9+qXvJLBF9pub8ZbELsg0qgcerlehAdt0kD4X8IrbBsOP3vDX
	dSa/6iLQWJ7HlQJFzUzg3BV3MYPT33RIhPBPOBdWYowoQqXm1zUzBgHYgq+h5uXVNzfq+8DKrma
	/eg7KHPQJ8CiZHYx6iHe9XpcGjNybmSSfrJaDR+XOB/v33kKClYY8qqAh96Sks2yy02sWRNGrth
	1ref0d4kKILEXZaPuVbvuOA6tQ8G7/NgybPdt1C3g=
X-Gm-Gg: AZFdTZfrMx629keI9e4sfEYurqyFSaTR89jBSFnqaeUjW/V5u2PkggeTGTi1Ebz2kcz
	kMdEmJ7gIVk6CFlY3uuqBROFWwtHcEgsXNsfaG/xZ9uU3OGOMNF8kcudsscufmnz5xEaFMoKD2n
	mE4/dut8tOKScOUjDdmAPFXfUlSv1QMNq9kA8z0SKQgB5BaIbvbYD1o/Qk/5fji69juxWXmZz4r
	uM9G+s1EPcaj1SpJg==
X-Received: by 2002:a05:6402:c9e7:b0:6b7:9ced:824 with SMTP id 4fb4d7f45d1cf-6bcc1c0ce10mr5898576a12.26.1796638507132;
        Mon, 07 Dec 2026 02:15:07 -0800 (PST)
X-Received: by 2002:a05:6402:c9e7:b0:6b7:9ced:824 with SMTP id
 4fb4d7f45d1cf-6bcc1c0ce10mr5898547a12.26.1796638506684; Mon, 07 Dec 2026
 02:15:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <20261204031611.7827-1-lance.yang@linux.dev>
In-Reply-To: <20261204031611.7827-1-lance.yang@linux.dev>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 7 Dec 2026 11:14:55 +0100
X-Gm-Features: Aa3M54o2CiduXug5fdNwPtSQvZY0qgFs_hLZdAsyWXWBcMycoMLE3o_ELMb8q8U
Message-ID: <CAEmasaXsHLFX5yUsmFmiVMMy+A2R7ZsYmcUW5v8PqTSqvuuL2A@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Lance Yang <lance.yang@linux.dev>
Cc: alex@ghiti.fr, akpm@linux-foundation.org, david@kernel.org, ziy@nvidia.com,
        baolin.wang@linux.alibaba.com, liam@infradead.org,
        nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
        baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org,
        vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, ljs@kernel.org,
        surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de,
        jannh@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfXz9UGuWXka9Le
 3G/XqxPEMl43oHbBNHucSrTm+MJIL9JrM543zgpNLpUUlCtNe/SJCSaa/hnNo2sXq0N1qT+/Trv
 T2Mwxh0x1nAdV5s8G7bVIXXjWDF7gSA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX5K4/CxCHF62K
 C03/E+9x0qbEuEd6LYxa1M7D08CeLvjiqeYH0S4mmq0t3KKrfxydZAti27EVrDUbZ1qeCkoQnd7
 OIFSRcVZ+pPwVxnRiHF/dTyMFNCAxA0ZK24I4BfF4YYPQUzkPuiSCjFsHPGPdtAPBg8bsUq+Umc
 uXHxGQ/DfV8AL9E1QByvkugPnzfI9Mw+vzAeBNlvsS4dxcX9f1J10wipDfYYfkSmD/p0JUxKAv2
 ygwg20skTNEPGFZVTbGnf9B/QztzRC1lPk7yQL5heY7SO87sqWpX1yB5sF/+gOaOw0Q6QAlgN5L
 w+tQcSpnAKmfd3inaiATz/cC30CYZbedH1K4WyAzWr7OlRzZGCPQFpyIRyV+oQOsyaj4nAlocKU
 DX/8eRRuIJMOGlQjuuWrDS4JIyI9KeGzVLoZI3Th2JBDJhED0cflcrtiuG43MojEubxx3g9vMJA
 r0C/mPcODkzjSDfkdaA==
X-Proofpoint-GUID: yVdFXm9329a-b-ToUfG0s_6b2vZPn46d
X-Proofpoint-ORIG-GUID: yVdFXm9329a-b-ToUfG0s_6b2vZPn46d
X-Authority-Analysis: v=2.4 cv=N/i8hG9B c=1 sm=1 tr=0 ts=6b16872c cx=c_pps
 a=DTy5UCxgudPLKrSn28m7Kw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=rkphG_ADZ9jF2knf3u8A:9 a=QEXdDO2ut3YA:10 a=VzYV69SsQLkmnS9OQLw-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01

Hi Lance,

On Fri, Dec 4, 2026 at 4:16=E2=80=AFAM Lance Yang <lance.yang@linux.dev> wr=
ote:
>
> >
>
> On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> >MADV_DONTNEED on a range that covers only part of a PMD-mapped THP splits
> >the PMD and zaps the PTEs of the range. The THP itself is not freed: it
> >stays allocated and charged as a whole, now partially mapped, until the
> >deferred split shrinker splits it under memory pressure. Until then the
> >process has lost the PMD mapping, and the TLB reach that comes with it, =
for
> >no memory benefit.
> >
> >Besides, a THP is checked for being underused only once: it is queued on
> >the deferred split list when it is created, and the shrinker drops it fr=
om
> >the list for good once it has found it not underused. A long-lived THP
> >whose pages are freed later is never looked at again, so its unused memo=
ry
> >can't be reclaimed.
> >
> >When the underused THP shrinker can reclaim the range later, zero it in
> >place instead: it reads as zeroes, as MADV_DONTNEED requires, and the PMD
> >mapping stays. The THP is queued again on the deferred split list, so the
> >shrinker looks at it again.
> >
> >For an exclusive anonymous THP, MADV_DONTNEED on part of it thus no long=
er
> >leaves it partially mapped: the range reads as zeroes at once, and the
> >memory is given back when reclaim needs it, once the THP holds more than
> >max_ptes_none zeroed pages. Below that, the THP is not split even under
> >memory pressure, where the partially mapped THP used to be split: it kee=
ps
> >up to max_ptes_none zeroed pages, the waste khugepaged already allows wh=
en
> >collapsing.
> >
> >The range is zapped as before when the zeroed pages could not be freed,
> >e.g. with max_ptes_none at 511 (the default), or when anyone else may see
> >the THP, e.g. after fork or through a GUP pin.
>
> Nice work (looked pretty good at first).
>
> >Results on a large production workload (THP=3Dalways, max_ptes_none=3D0,
> >allocator purging with MADV_DONTNEED), same allocator configuration befo=
re
> >and after this patch:
> >
> >  THPs and memory                       change
> >  ------------------------------------  ------
> >  THPs partially mapped                   -97%
> >  memory mapped by THPs (AnonHugePages)   +29%
> >  underused THP splits                   +145%
>
> Emm ... some work may shift from workload threads to deferred split, I
> guess :D

Partially mapped THPs do turn into underused THPs indeed.

>
> Afraid overall host CPU usage could go up even if workload p99 latency
> improves ... right?

I guess it could in certain workloads, in this case, cpu usage did not
increase (kernel cpu actually decreased ~4%).

>
> >  PMD splits                              +10%
> >  workload anonymous memory              +0.2%
> >
> >  Performance                           change
> >  ------------------------------------  ------
> >  p50 latency                            -1.7%
> >  p99 latency                            -2.3%
> >  throughput                      within noise
> >  dTLB misses per instruction            -0.4%
> >  IPC                                    +0.2%
>
> And yeah, I understand why you want to keep PMD mappings intact. Some
> workloads may already rely on MADV_DONTNEED zapping mappings (a partial
> discard splits a PMD mapping into PTE mappings).
>
> FWIW, An opt-in flag for process_madvise() or a new madvise() advice might
> make more sense, just saying ...

Thanks, I'm exploring other alternatives!

>
> [...]
>
> Cheers, Lance
>

Thanks,

Alex
