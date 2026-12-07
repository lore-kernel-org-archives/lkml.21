Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796641438;
	b=lMvIF5k/HhGsFrlH2vTlsMoWC/FLbakqB+1q1UbfLeY8PgVPe0O0d4dnjd+lV5SYNmf+
	 nXMfuAe0QENyt56WVFuvkFvxFTc17jA7FvyuoBDjY9SqPCbvUeaI7g4OqyMsXjyj68eyr
	 gEfhdbaKudQbm48nTKuaPqG4nw4auPQ9O/IT5ilOBfnZaa/7/TuEWohspDSBXSNjymYSm
	 FUv2Q9oONjrw6Jr6ODGyrmwVZxp5CEl7/veMeys82PR09tZXUxdH2rSaXjUHO9I3XOEMR
	 kqCHM5Ci732tWUTPVegwKnokEK03ex3gM5So7UsgaZQiUymQIx8FLrwQCA+ASWkMznA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=Yb54w5XsIDGYikS2ib0SM5IyAm7BBDGMZGgGHtU5u8s=;
	b=r4NiCtRopi5iIOc0gCRqbxRQPsk4uacLlTERuPVnBZsflkSjw/MitU4l9PLV3YZqD4dJ
	 vwi+joJlnD3/eEL8RA1RHXQhj4F44bkRzH+4wthzf2motrzZyADBh+2xYeInKia6AAXsQ
	 r1R7ok0zduFAvbITTg7FYVrxxfpZTlXJ7uMQ1ngJwLrH407F8HcwsecbzKbAGmxbYyp5s
	 axo6r4APg2n/0pUU91YAzFppN6syUQebILI2Ph6W+uvKXqL58KgvJXLm+nC2O6dGZDCQm
	 o0NqdnVqBjZM6w16Deacg1yHCe1CSRH/POnfL9EKQbX2uySlIYD8/9M1nHXkLChlLhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jzf1sjbI;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE4E606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CE4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jzf1sjbI
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7APZ541813386
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 03:03:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Yb54w5XsIDGYikS2ib0SM5IyAm7BBDGMZGgGH
	tU5u8s=; b=jzf1sjbI0zFrua9sELJWAbs6MdeJj2H8WlPEcXv9xTNz7VWxL37Y1
	/nIvwxeNYV7Gl4GIN8v9btJma3U3N4VJJPimi5oVfde6AK+/cxRXSK09PJy5yeT8
	7YVk0ryExg8PfIZCU0jPT00sHPOjFn1J8eBziYnoX5vYn5OW+rr+YeXojYSvzW1T
	G820y+n1vD8xVdo1bmsd+VD8nyIJhBegpLGuM0lf4POc/9TPNllL4UC8kfMi+q2L
	EEGHbGTWXdYjEqEMjsrVg15LNY98/BENVMRSAhvOny+Zm06rbkz5QJ209OJIjrf1
	nvkZcUXKKHnFuRhhuaMIEn6hg9+qy03xw==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jceysgdjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:03:56 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba810fb848so2390192a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:03:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796641435; cv=none;
        d=google.com; s=arc-20260327;
        b=MoUleKv8cxLtjrzO2V06y/88dd412HJsuf2zyphEbchma9sg4HTUoiEbeF4nswqF/d
         FAb5klTqMSwD9jNYzxQ11iyWpp4m+gZdq4BC7P7DVomRdJ8t/nUivtVTOZOZD4m1l2jp
         q/3RCCxs2+khB7D6brPL3frmTsECfQJEHA9MQNxSrjrIFHxKguJY5eH+51kkN5JBRNnx
         Lmt06lIEYGGvSVe3Bi6wUpzDbltuvZl1RmOjhS9mS9meCripB8WyNNvCerQ2OkoBqGYC
         ZUsVwxvp3zfoCEaMKGOQJX2Jo38m2lbJxwPmnoZQpIVUMQ1UgBOLwcKdBcmJfEnuNqw+
         TTBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=rwEha6GhguAnOQzl5ASoHBbY+9MVjffmwprLUlMOBA4=;
        fh=ecWrY4b7xYXy+HFjXJHwD4KJV6Jrga3Hn1XQPnOIAgs=;
        b=k6afIg+ofvTyFA+bP0i5kbJDvogSzbaaxkZhVwFGwihikmnMoLhmbNKXHJvN+tHsDu
         iSWneUMQLiDlYviw57BirIbDzIjOWs1GSaAQYKN9agAcHtDrNvlPvyScTYxZtZOjrAmz
         r0RhhJcGdpkul4RMJ/MR81mOSXEZRkHp70I3quTVQGta+C8/8fANxiSPAdkDa5TLOgcf
         X3wHOndKrIfEKbil2F3cjHUhsMhOE4S0zkSWs/SoqPGTzIE/alY+1owRkrtCcN2mzX3Y
         QKQmpOIsV8YjB0//cRJviGAGdORHLBrLljAFlMuTApwmJfdCLR2iH8ffoO+eKgaoin+G
         hd/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641435; x=1797246235;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwEha6GhguAnOQzl5ASoHBbY+9MVjffmwprLUlMOBA4=;
        b=mwgqHaiAfzH/Siw2RMgCbz6zhZz/wd4pEtKsO60xubS0sTHVy+qwOHw0RrMxVzrblF
         aiZtj2YS9jlPhxuRdKXWShB67wdNqn5RC42Nzg4mPyRbceH9jAaH/wFwyUAnCgqGLiCE
         yOyHzWPbw/tYIShypb9VlDt+wNgbvpgQqU38K6+7DdIVusfgzdelpz2zlbBLsprpzhBb
         joeOfqzid+zClagDL9DGL3wSo+pbdPi8j3UR9nJnRy9Q8ADdAJML7YupjwCptLHabxFM
         8iehZhLcBEj3Bn92bJMko07iInaloyV7vyb5Zu3nyLHy60XzrRAkfa9DuTCD1MhZfCe9
         gM6A==
X-Forwarded-Encrypted: i=1; AL+hErFxXjva8dlNggfJrIfHyepS0W3hpuBBU6Bm64ymjloLwQkI9JHU1m3fQGM4Z/wmwXKfVItzjzMunHAdJ58=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT/GpQ23gjp0uvKaanlftMumUktV9jx3VNI5H0NWSBcW3eX1BI
	C/YZOPRiuSqpIwu+qVhG5uI0NjuJQClZao4m56PX9TA43LDLFi87NfxaAm/piYlnb8isspbS+Y9
	oFoOjmh9Fq2/Qmkc4FZc4kXhfnxvuNvikMTLAFactOFudwkOaIaPZy8shCdAgiHlcMK3skMgHCX
	DGk+BLSCt+zIOZRY5xDjNqFOwVxEg0nOl/Tnud9Gc=
X-Gm-Gg: AZFdTZdJA9UM7PrNpnfvnqz3frF+oS7Jye9XQqdSFy9T9o+hlx3UEZVR8/eJmD+AYt5
	8VczpLKyJyqhTHo5s1X6SbtJkHWA83GoVveCFFqdgAGMt/As5H2iz6BS0dRVhmqdxOkBQUNb/a4
	HjcEy58SvpvU+JKjKzvsJOlaL1esW8/mC5IyTPGOQupRo436+OkWXoapEkP/gCZ5zD9KXrj4Vlr
	HEZ+HSHMZtigxgwog==
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id 4fb4d7f45d1cf-6bcc125e654mr5543403a12.43.1796641435373;
        Mon, 07 Dec 2026 03:03:55 -0800 (PST)
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6bcc125e654mr5543355a12.43.1796641434908; Mon, 07 Dec 2026
 03:03:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
In-Reply-To: <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 7 Dec 2026 12:03:43 +0100
X-Gm-Features: Aa3M54q6d0CaZhbuwR6yuKtmZKKEcMtZvh5dQQOMImHa2hjV6ebNuPxR5u4oKls
Message-ID: <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Kairui Song <ryncsn@gmail.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>,
        Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CM2/zhrD c=1 sm=1 tr=0 ts=6b16929c cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=pGLkceISAAAA:8 a=I5vSYJZm1N6lZevQSfsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX3ptkuslKafCQ
 7eoyIALja9kyxx5cM0sRaTCzD1V+bkczK+UwyIk4NbQb0eUuHBND17sEAgDXoUs5SMV+/x0ZfPK
 377JyXCUbH8EV/sL+1Mf1taaCuqIedI=
X-Proofpoint-GUID: TvLLvN5b1rDt7u5tc9ZdQusRZ1y23Zvp
X-Proofpoint-ORIG-GUID: TvLLvN5b1rDt7u5tc9ZdQusRZ1y23Zvp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX8eU8Up9B+VxB
 t1VccMkF63nYml1EYIsWj3nUL8E3t273G192Hu1SP3m8/WmbAO0yKx6RiCRqMprI6rg6mzeaHnf
 mBzT492p5bLNFuexwLzNN0606+OEGNO24s5a+NUHmP4E8/c96PmQrbSX1MxMYrxKABPPhT0w5JQ
 RD+r6h8YYX2AfNeRU/iN8VjHXEbWQZodTeqGHrRZHvA/sK2XaLvUp3zmbvTK56FMfdYhBVp1qbs
 7xOdyIHD9RjVADLB/cHxt8sBiWAcJ0vRPhXCYiabRANGCNeCSXm/vbNBAMzl22iSjvgnpoS18Uq
 GJI5l4MtK5F0kdM9wQ2jSFSDj7yLqvo/5NfOrn0yvyognEQqugYGWb9UVE2Bi0TqAPaTj4KIOE9
 tiyTLtKouHE17dWWwXQNpZdNIFQ3+d/v6Ax4mJWpVfbp4YDstRCb7CBG/GjiCg7dkFYiXdVCR3j
 NBPKL51vkhfrMCAzjeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01

Hi Kairui,

On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrote:
>
> >
> On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocator
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
> >
> > Results
> > -------
> >
> > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup siz=
ed
> > so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> > shrinker on so entries are continuously written back to an NVMe swap
> > device (classic LRU; MGLRU off). Anon workingset counters over each run,
> > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> > mysqld aborted, which happened on both kernels, are left out):
> >
> >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -2=
9%
> >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -7=
1%
> >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -7=
9%
> >
> > Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> > reduction is not from doing less work. The run-to-run variance of these
> > counters drops as well.
> >
> > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> > within the run-to-run variance.
> >
>
> Hello Alexandre,
>
> Sorry I joined the discussion late again :P. was busy with a few other
> things. But as I took a look, this one is really not just a zswap problem.
>
> Swap readhead also suffers similiar problem

Oh that's interesting, indeed swap readhead folios get "refaulted"
during readahead even before they are actually accessed. And if not
accessed at all, they get a new eviction cookie when reclaimed.

But then it's all about what the cookie means: is it the time of last
eviction from memory? Or last access?

> and about 3 years ago I
> tried to implemeted something like hold the shadow in page->index
> until the folio is added back to the VMA (actual fault) and it worked
> internally. Because when the folio is still in swap cache and being
> mappingless, it's folio->index is compeletly idle. And given the fact
> that folio->index is suppose to mean the offset in the mapping, when
> the folio is in swap cache mapping, it's offset is swap entry which is
> in folio->private already, folio->index then can be used for something
> else. IIRC that's not hard to implement, but it might be a bit ugly
> unless we find good definitions for helpers and structs and need some
> smart tricks to handle a few corner cases. We moved away from that
> during the rebase because the gain was trivial for ZRAM, and since we
> mostly use ZRAM, we tried pushing that upstream, but it's very
> outdated. But will something like that work better? And maybe we can
> work on a similar approach? So we can reuse it for both ZSWAP / common
> SWAP readahead.

So I implemented this solution and I have to admit that it's much
cleaner, requiring fewer zswap additions and less zswap-specific code
inside core mm.

I can send an RFC and take the temperature if you want.

Thanks,

Alex

>
> Oh and, we need to carefully handle the usage of folio_add_lru(),
> refault evluation must be done before that. For readahead and folio to
> be actually installed later, we need folio_mark_accessex(). (This is
> somehow related to my recnent work with MGLRU-FG, but for now let's
> just use folio_mark_access, later we can use a flag to tell LRU that
> it's a mapped fault and not a common FD fault, LRU_REF_MAPPED there).
>
