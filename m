Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.194.229.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530195;
	b=C5lfLzudbjdO/21hxxm+ML8uaAnWf/o2ju2SYcmdamwvLUayK4vPkNGH/WGlN5ylxeR3
	 slUhjCLSRfstCKOUu8lIWXuNAOhhQlUYUntMKMdfZAIzqSd1gDzne3mrIG6jP1FB52aCY
	 Vg3zo4mF6SYyKDwiI5B23bCB0wz59RaH2lkLuL1w82rVsywZnf7Cp81e/uHSBHu9j/Uzj
	 WlCUlIJhaK8fZamMlnp4+HCuF6YNtSiOp0rr5ir61xWVt6Oq8weLu1tVPtdV4gsScp1WT
	 RbSYKIv92ipjxgA0ppxRlgmIbl5UfQITB9BR7z940eWIqR6hBhWYM2Bdtm8/Ws+1p/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530195;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:Received:
	 Received:X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=XV5Rf/w3TuQsGGPe0k7xInwvOCK8P+QoW96scsuGQUc=;
	b=tDM7/zOCKYbW9vzdDb0tGXRfLBrKVfo/7NqBUBBpVzcDHzubOu7FWGEqHy6Fr4lssJBF
	 Aac17jMgNT9ois+S7z2/96T0NhyJcAQQzKcf5ooixAJF5ttSDwabOaUFO8JUyF1mmH2MH
	 y7Npvl+03dB8m0wq8VF6Q0ZKSEkfyxL9gtyLLup3Vn0QpRhpwspIE8okv9wdY0euVuHPl
	 VM/lNeBNJ6FbqW8qqGlT/m7rDgNRmutOSXw0Y9kDS0o0iEXyvxXalD4U1Av5sT8wp+1HO
	 +qQxYyVEFIDnJt1mse5hMNDQANRdin5MFvVbCACCMZlC7XsHnTAUjrwHsrcN39vY7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=apache.org;
	spf=pass smtp.mailfrom=apache.org;
	dkim=pass header.d=apache.org header.i=@apache.org header.a=rsa-sha256 header.s=mail header.b=3bJFUxgo;
	arc=none smtp.remote-ip=54.194.229.19
Received: from mxout2-ec2-ie.apache.org (mxout2-ec2-ie.apache.org [54.194.229.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1488606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1488606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=apache.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=apache.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=apache.org header.i=@apache.org header.a=rsa-sha256 header.s=mail header.b=3bJFUxgo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=apache.org; s=mail;
	t=1797530138; bh=XV5Rf/w3TuQsGGPe0k7xInwvOCK8P+QoW96scsuGQUc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:To:Cc:
	 Content-Type:Content-Transfer-Encoding:From:List-Unsubscribe;
	b=3bJFUxgo5aaMxhSnVQsdfS1FF3ezQ3WpCtJynOsy1+NDvg8eqGJzv+0E69NSwER6u
	 RpXvIJRSsRDT5L7PnyPLHcSBIiX73DzaASL3Ayxao+cnAouTcEDPzXuFjtEOdoulr2
	 s2S7Ob/ZsBbfd/t2OUS4oy3AKqJto7vHYzn2x2e1tahXnYVQiJY/O/WAZz0ZHTyZHK
	 9UVbS6r3GfXtnhNwKbwfMVV00X6aBnu5e3SfoX4G9irNvAfu9P+7t2iOZXsAOYlkNu
	 ntUpUE5gy+L75Gl03/fOcVcvWtupWB+TnHwI4ja4t+jEb4VqIUE1fqguEXx/Qg8Css
	 j/KKGykEDdU8A==
Received: from mail.apache.org (mailgw-he-de.apache.org [116.203.246.181])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mxout2-ec2-ie.apache.org (ASF Mail Server at mxout2-ec2-ie.apache.org) with ESMTPS id 4A9558FE17
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:55:38 +0000 (UTC)
Received: (qmail 1940080 invoked by uid 116); 17 Dec 2026 17:55:38 -0000
Received: from ec2-18-157-209-77.eu-central-1.compute.amazonaws.com (HELO mailrelay2-ec2-de.apache.org) (18.157.209.77)
 by apache.org (qpsmtpd/0.94) with ESMTP; Thu, 17 Dec 2026 17:55:37 +0000
Authentication-Results: apache.org; auth=none
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	by mailrelay2-ec2-de.apache.org (ASF Mail Server at mailrelay2-ec2-de.apache.org) with ESMTPSA id D04694038F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:55:37 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b315dd057bso6811027b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:55:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEmGi9YSNl6PYEB63x8EI9z1rrEzLucqzAmIGbM5ixpx+kUE2UwhKGzgaV0B4WUlTNiGw//bcgZbdTEJ2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGegruqKYF3aJBGoXpWaHw/1E2DQnVsaQZMpFxmm5PwczvPUHZO
	qMjehKl3ORU15t6pxEW0k5gzNLtC63ECgOyiPZKAR5pSE3IaCXojCrF4DmFvz2s+a/IsJ2r7JlA
	fz7rc3uKAQOUmWLpJQRWIDbywZ/AJFsU=
X-Received: by 2002:a05:690c:60c6:b0:8b7:ca90:24d9 with SMTP id
 00721157ae682-8b7d89ec8b4mr11608907b3.34.1797530136883; Thu, 17 Dec 2026
 09:55:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101160427.85701-1-maxmuzaf@gmail.com> <179502478384.194898.8139869410612997037.streamfolio@tychen.cc>
 <av3vMMhFbiaop7zA@KASONG-MC4> <20261119082441.196139-1-hi@tychen.cc>
 <20261121205953.30737-1-maxmuzaf@gmail.com> <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
In-Reply-To: <CAMgjq7DDUHrHEXiGDnPn6+keL6VxWWMabAr-BRrNM_bwsKPZnQ@mail.gmail.com>
From: Maxim Muzafarov <mmuzaf@apache.org>
Date: Thu, 17 Dec 2026 18:55:25 +0100
X-Gmail-Original-Message-ID: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
X-Gm-Features: Aa3M54pYFnY2LZGKHLDVV3ozvX6jNjG5WHYT54lDUpBOFCpNX_mAWgtN9UopkWw
Message-ID: <CADiQCWJDCSMUvQrvrL9pvNiONAkEeh=Fv2q06YxguAn1PuGE+g@mail.gmail.com>
Subject: Re: [RFC PATCH 0/1] mm/mglru: MADV_RANDOM page cache never ages and
 thrashes the oldest generation
To: Kairui Song <ryncsn@gmail.com>
Cc: linux-mm@kvack.org, Tianyi Chen <hi@tychen.cc>, 
	Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kairui,

Now that MGLRU-FG has been merged into mm-stable, I'd like to continue
investigating the refault distance approach and play with possible
workloads.

As all three promotion thresholds you tested resolve the regression in
my reproducer:

distance < tail
distance < total / 2
distance < total / 4

I'd like to find workloads that can distinguish between them and
better understand the trade-offs. Do you have an experimental RD patch
or branch on top of the latest FG that you could share? The version
you used for these experiments would be sufficient.

I'd also like to look at cases where the refault distance exceeds the
tail size and the workload falls back to MRU-like behaviour.

Thanks,
Maxim Muzafarov


On Fri, 27 Nov 2026 at 03:55, Kairui Song <ryncsn@gmail.com> wrote:
>
> On Sun, Nov 22, 2026 at 5:00=E2=80=AFAM Maxim Muzafarov <maxmuzaf@gmail.c=
om> wrote:
> >
> > Hi Tianyi, Kairui,
> >
> > Sorry for the late reply. There was a lot of new information for me
> > to digest.
> >
> > I've checked the reproducer you provided. It tests a slightly
> > different scenario from the one I mentioned in my first email.
> > However, I managed to adapt it [1] to my case and tested everything
> > with the same setup (x86-64 VM), and I also reproduced your results.
> >
> > The key difference [1] is that I added two new knobs:
> > - SCAN_PASSES (default 1, your value), how many times each scan page
> >   is touched
> > - SCAN_MB (default 96, your value), the cold scan size in MiB
> >
> > This is important because 300 MiB scan forces reclaim to reach the
> > pages during the first pass, which clears their accessed bits and
> > evicts some of them. The second pass then gives the scan pages a
> > second visible access. The reproducer from my first email also reads
> > the cold data twice (--loops=3D2).
> >
> > So the idea is to get the cold data promoted to newer generations
> > and watch whether the workload recovers while the oldest generation
> > is thrashing.
> >
> > With a 300 MiB scan and 2 passes, neither MGLRU nor MGLRU-FG5 can
> > recover. FG5 handles the 96 MiB scans and the 300 MiB single pass
> > scan.
> >
> > The Patch
> > ---------
> >
> > Kairui,
>
> Hi Maxim, thanks for looking into this.
>
> I reproduced your cases on latest FG (7.4.0-rc3, 1 GiB
> memcg, x86-64). Base FG fails 4/5 seeds: early p50 280-344 ms,
> late p50 364-375 ms, .vec 9-19 MiB, scan 288 MiB resident.
>
> Refautl ditance below seems fix the problem just fine as we
> expected.
>
> >
> > On Mon, Nov 02, 2026 at 02:02:33AM +0800, Kairui Song wrote:
> > > This code snip:
> > > + /* Set refault as active. */
> > > + if (distance < total / 2) {
> > > + folio_set_active(folio);
> > [...]
> > > That way, even a random folio will be put to the head directly instea=
d
> > > of keep thrasing on tail. And placing on head or newer gen will
> > > trigger aging.
> >
> > As I understand it, the refault distance series will break this loop
> > on tail. However, will the loop survive when the hot random set
> > is much bigger than half of memory? E.g. when its refault
> > distances exceed total / 2 and refaults land in the oldest
> > generation again? Should we in this case use the aging logic from
> > this patch as a fallback?
>
> Yes, that's expected when the hot random set is much larger than memory:
> `distance >=3D tail` keeps part of it in the oldest generation, and that =
is
> intentional (MRU-like). It's not part of your case, but it is a real futu=
re
> case.
>
> > Anyway I'd be happy to test the refault distance implementation as
> > part of this work when it's ready.
> >
> > I also rebased the patch onto mm-new (25fee5b1762b) [2] and on top
> > of the MGLRU-FG5 branch [3]. The patch applies unchanged to both.
> >
> > Please, let me know if I need to send v2 of the patch to this thread.
>
> Let's wait a bit: the per-generation counter could trigger unnecessary ag=
ing.
> If the active working set is well protected in the newer generations,
> constant eviction of rarely used folios should not trigger aging; otherwi=
se
> it may push the working set out of memory and cause a regression.
>
> > The full results are in the gist [5].
>
> Thanks! I also tested the refault distance design below, and it looks goo=
d:
>
>     distance =3D lru_distance(lruvec, token, LRU_GEN_EVICT_BITS,
>                 lru_gen_bucket_order[type]);
>     tail =3D lru_gen_tail_size(lruvec, type);    /* oldest MIN_NR_GENS */
>
>     if (distance < tail) {
>         /* It would still be resident if it had been kept. */
>         folio_set_active(folio);
>         __folio_set_lru_refs(folio, min(refs, LRU_REFS_PROTECTED));
>     }
>
> I also swept the promotion threshold: tail, total/2, and total/4 all fix
> this case; gating on refs does not (refs are 0 for MADV_RANDOM).
>
> Results (300 MiB / 2 passes, 1 GiB memcg; base/RD 5 seeds, aging patch 2)=
:
>
>                           early p50    late p50    .vec late
> Base FG                   280-344 ms   364-375 ms  9-19 MiB
> FG + RD                   5.1-5.4 ms   2.7-2.9 ms  117.2 MiB
> Your patch                7-51 ms      2.9-4.3 ms  117.2 MiB
>
> And your tests covered the other parts too, so I think FG + RD is the rig=
ht
> approach. I'll keep this case covered and Cc you on update.
