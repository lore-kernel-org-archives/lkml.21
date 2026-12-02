Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796203564;
	b=QAeADB68TVeVgc6QIQr77Q2+t3mDAygojdsJ0+G+/lwRXV4bpqN3M6EMSU02QhrtzlMg
	 KSP13boUAqDhaNOHYwWqecgpSAoyyv129XSqjDtWoOlH5yBTezIQ6/kW/zE1UhGpjMK2v
	 lW3LnjG8Ur5xWrHWhsmxx5NbIEF4nOMWyNo6jzlcje+RQEmbyDTn37zgBCD1rjQ87Ch+T
	 X27Kr+jlDGtJhvOWVQDRmWAqm+i3jkgRecNhaxXOlsza5IkefURcq5g8PZGUXaSeid7We
	 YHY8v1RnA4DZKgDgksoJsIWibDAHyi6sHIWpLc//o5yemn3x29MrBnFX3fIcHM3Hyxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=Xq/QTCTMBtGBdJAvKofXD9VMp7lRhT9DzmMnjEZ5ua8=;
	b=VEU/yhMvRSmDJQRTPU2gx5UEWYDYW4JhbbZYTYZj9DEzeU4Ico9UvdSC84J5jH3r0LcW
	 ajSg/lgLZjJ5wCltl4i4sI25rvhGbHbMkQOT/qIund7RO70JNzQeH/3AZOOBT3COG7BBl
	 oRBCV++GmKiXxox+XJutFE1kgAPkXJ8G4YD8IQlVVusqfXqx+kc+6X+/9M8iJMen4d6h2
	 ss88S8embTLADYBntgQKFDGeI1rpw2LzW5ADoWBQR81u/D7h7toEl1ZTXP45bZNzemcf6
	 BPzxOltXBTX14sXjj/94RsfuZSSLt8oAtiRw5jXDaNhm5bzJXWSIIUYaCjNKiHGV0PA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BJe6NLs6;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E749E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E749E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=BJe6NLs6
Received: from pps.filterd (m0109333.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26odbl1612158
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:26:03 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Xq/QTCTMBtGBdJAvKofXD9VMp7lRhT9DzmMnj
	EZ5ua8=; b=BJe6NLs6IkPTxe1G4yxsqyCd+wmZqU4gZdgYpycpp4KFxmRdqmyhN
	v2F5Dh4l15jxvqncMpLY2fmRPIu/vRdwwxHYy8gd2JduesdqQZur/z368hejDvbX
	+FnPOaWRl1wuWRKvo/X5o2VOGFx4vCN/MMwEXmquirj7Yb2CcOARGB/Nlbg6ujB6
	aBXL/qgpDzC7Fs2dnN5Rkv5jWz1b1Ika0ekav/i49fO7DUHJmJYZsPzMON9R3xYj
	mf49i0skbjBk10K8JteLJ65fRUDFpzWJOzZ+AdNN4ivBFq1La1ejPjRG0nm2tCK0
	eul5U6OL0Rj/G9qpvtUd+P0viniHstqUg==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja1vkwvwm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:26:02 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bbeb078044so3938666a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:26:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203561; cv=none;
        d=google.com; s=arc-20260327;
        b=UeIqBjI0/UiJdLlq6DoPN4l+sp9EBWp+VQgcDcD/Bv5bmfNlnaBbnRJd+ap2RRwrrt
         +Ard+INqP6L3pI3aMchgoZ1EcQklAAiAHmSkFv0b7NJLVTq1B+T6jCLb72iMX0GNe/YB
         T9Iy32BYzv+ggv5L0jg6j/VgRL1cWkBmEPro7diXmkjmOS581oREjfY1wi6ltg/eO9uj
         2/2kujR8swwTai8EyVi17GGit4sAxZoUbPbmkmVlVnDQxI/EwuTy0aSiAvWXcX27XoRm
         5J1PPBvvJEmGFj7PiyGLJtE2v77u6NVDUmnkWgb81Txy4i3z64aj7cC2UKlUURP9RTx7
         F+Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=GmkwY8SbpYY0Zja0gc9z2Haw70klq6bzHbUPmsu7RmM=;
        fh=abMxTl7djL6AdWll812ZwNTXaDeB0FuHGqF4N3jLdO4=;
        b=qfLBMdq+dWJNegtk5gs/s3jerRCT7N+JKWMRRq/nSS8SLR/LeXVG2mha/sDVDXPVmI
         LzVUxbIgHRjDLd9hS3bI3hFMVis6B6J9fsJEjQsy9I3e7kuYpTzK6C581d8wDUJvPoH3
         YUYObl3mOa1ZdsaDA43J0RtmQbXQW0Clgrfb5SxB/vw1t/CShV0HqD4s7QcaccNmm4nX
         J5NDmJGww4CHg16Gh7KnrcS0nJtygMxUd8kMg6Kx945fn5nD7F7Scj2amFZpFVqK7oJF
         WSyF8/4VlMcg85aDb7XHQwXsH3kKmv2mDTuguBLX/YDT72IjHZeCtV5dx5EWFHCqrWIM
         vTNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203561; x=1796808361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmkwY8SbpYY0Zja0gc9z2Haw70klq6bzHbUPmsu7RmM=;
        b=wgbvdYh6sb6aUEvOF9JeZQBImPEDubsSdblBHXtZ2yHbkhIiIiAXEomi1c/9eV6I90
         taI2czxm8qZxaaFitt1nwYOjiRtkwdA6LRJUvnq5imXt/Ygu54k2VvUlN2YY6JnlZ88B
         YZS+dWxsLke3eUmLmgTzJ3QGRHXfR0K8BAx2GQKh25f1M7vynryPWoRcWKEBcDQUby+o
         QtTsmfgXyl8v/pmpa8AclAUtIOsdGOiJJjDy+ZJmz5EsqUMMeIykdGKRleBw+2YWx0pz
         dYucKJMpV08ZVofNT+6R74WlWeweEHPmiDnO7lEzGNfNyIYT10pGFGtqqASO9xTAaX+2
         Nnbw==
X-Forwarded-Encrypted: i=1; AL+hErGGVcBEihEi3gxP1e4OpD17VZZ6wZo0s3H4rV47FanjJQpRofJrjopa+8BwMgW6ApA5kJ3o5FGb9AWC8yo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VGeg/dHk3DsN/JGKoc9nT7uWTpPxtAZoxmZhclxHovRmGJPdJ
	P6Wk6K38NgbT+X6NjxMzvxYT/lrATjzJu6GBTNMbEo4HSdh/8ISoXVZkhph2KOlRHKTXJ8gw7Fg
	NMWcjB8h4ORxs0VuBO5ocnEtr+ApjcjKNsGsQKDOWGuaYhcykfXTB96A6VJue62r6KriMjHfNmX
	i0Hh/VVVewpgaXuyjJeF0Knm0q4/+RKHHEpcWcidY=
X-Gm-Gg: AZFdTZesyIgdScsfiqT9VajEuGRv/SrrDwB3atv93rvZ4qnwHUMy2sJ6ywhg0OQQKnW
	Z6GR+wl9OimGEjNrWxXEMwI/0dAKXghjpd1vS4+l45ktvHPq3YxTc++43wuYVjzGR1y04AN1bue
	eRXwBXzttY74zoE/3wZ2U3pLDyfyDoN1vTCzU0vbSKHhmnSgAXx7cax5hwnGxV4GjzUAvCKNz1h
	mC962TQhb/EHLNwNg==
X-Received: by 2002:a05:6402:1ec9:b0:6ba:38c1:57e7 with SMTP id 4fb4d7f45d1cf-6ba38c16228mr27508335a12.24.1796203561353;
        Wed, 02 Dec 2026 01:26:01 -0800 (PST)
X-Received: by 2002:a05:6402:1ec9:b0:6ba:38c1:57e7 with SMTP id
 4fb4d7f45d1cf-6ba38c16228mr27508314a12.24.1796203560939; Wed, 02 Dec 2026
 01:26:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
 <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
 <CAO9r8zPqGhpkwXaWj4Odxf0Pd4aLpMEyctnGqYLerVbyjHU6LQ@mail.gmail.com>
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com> <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
In-Reply-To: <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 10:25:49 +0100
X-Gm-Features: Aa3M54rweSi8Wube25rV1GydChAM3ZnlfOt131BDH_tw8AtmBCYE3LxZstuK3Kc
Message-ID: <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Nhat Pham <nphamcs@gmail.com>, Alexandre Ghiti <alex@ghiti.fr>,
        Johannes Weiner <hannes@cmpxchg.org>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>,
        Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfX4PdOMffck+tW
 Ka1rk/IoXKh1XZXca1yiEcL474IIP46RkBDwC9W5T6VSsH5zGCDFmJfHROdfJdtlgOcNHrbIBd+
 0tq4vOulF4RjOF6Ts3WN8QT2HMArivQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNyBTYWx0ZWRfXx+77IZTndy4M
 5cpS151a6PpeP/kD4QoU+B5IOmwXGBoQ2WZ5t9aw5AIjI4o9/FRCAufHBI3sAn0o4RHU92cXjRF
 qn10CrwA5psh9NN5X/1voYbC3erq15VBbIZYm7YSY+v0Org7U2mgsj9CchoDopxbah7jb6IF9xu
 8N+lTww/N02G8KoA7IlLJxFaL0wlbTL21mJz9wzUvTgm9RomAcxVr1bAqtx3FHHgEL2nFkLaI9i
 jR7GGZ66WbWP5KAyIpzM5d1V2sMHO4345i3TWGybC5T3XU1TsG0SRUXqLoFvfx9EZTYpaCGcttt
 dSTrHoLO1fo4nlU7cZ1cPt5SCu01utDaIr7urcm5zAYzW7WIHShGLwFW0s6pkmMNOPSNp4tKyde
 LV0mrxQhSmbjlGChEOEroWimJ9bE+D+AMetL/sNeKNUbs70JHBzkFzr01BX6QUhzKPwQYABH4/c
 z2yEd4FG7UkFYf94K8g==
X-Proofpoint-GUID: 7NRSOTaZliwm2HWsQViTTNtaHWnRtvu8
X-Authority-Analysis: v=2.4 cv=N8O8hG9B c=1 sm=1 tr=0 ts=6b0fe42b cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=tpM8CJlwf7uhpglF1g9U:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=kLUFpcPoxPfhWMfyzkAA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-ORIG-GUID: 7NRSOTaZliwm2HWsQViTTNtaHWnRtvu8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01

Hi Yosry, Nhat,

On Wed, Dec 2, 2026 at 5:59=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> On Tue, Dec 1, 2026 at 8:40=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
> >
> > On Tue, Dec 1, 2026 at 9:33=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> w=
rote:
> > >
> > > On Tue, Dec 1, 2026 at 7:33=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> =
wrote:
> > > >
> > > > On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.o=
rg> wrote:
> > > > >
> > > > > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghit=
i.fr> wrote:
> > > > > >
> > > > > > When an anonymous folio is reclaimed, workingset_eviction() sto=
res a
> > > > > > "shadow" (the eviction cookie) in the swap slot so that a later=
 swap-in
> > > > > > can be recognised as a refault and, if the refault distance is =
short
> > > > > > enough, the page can be re-activated. This is how anon workings=
et/refault
> > > > > > detection has worked since commit aae466b0052e ("mm/swap: imple=
ment
> > > > > > workingset detection for anonymous LRU").
> > > > > >
> > > > > > zswap writeback breaks this in two independent ways:
> > > > > >
> > > > > >   - Over-count at writeback: the shrinker allocates a buffer fo=
lio in the
> > > > > >     swap cache, and the allocation path counts that folio as a =
refault.
> > > > > >
> > > > > >   - Lost eviction cookie at reclaim: adding the buffer to the s=
wap cache
> > > > > >     overwrites the slot's shadow, so the original cookie is los=
t; when the
> > > > > >     buffer folio is finally reclaimed a fresh, inaccurate cooki=
e is minted
> > > > > >     in its place.
> > > > > >
> > > > > > This series preserves the shadow within zswap itself, without a=
ny new
> > > > > > swap-table or swap-slot state. At writeback, instead of erasing=
 the freed
> > > > > > zswap entry, the captured shadow is parked in the zswap tree in=
 its place,
> > > > > > so it outlives the writeback buffer folio.
> > > > > >
> > > > > > Finally, the refault evaluation is moved out of the swap-cache =
allocator
> > > > > > into the swap-in callers, so allocating the writeback buffer is=
 no longer
> > > > > > miscounted as a refault.
> > > > >
> > > > > I admittedly did not look at the individual patches yet, but this
> > > > > seems to be too invasive. I also wonder how this would interact w=
ith
> > > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > > generic problem whenever we need to move a page between swap tier=
s, we
> > > > > have to allocate a folio in the swap cache, but we want to keep t=
he
> > > > > shadow intact and avoid reactivation.
> > > >

Yes it is invasive, I never found a less invasive way to do that!

> > > > Yep. We rely on swap cache as the synchronization point, so
> > > > unfortunately it will be a problem for all form of backend transfer
> > > > down the line.
> > > >
> > > > >
> > > > > Seems like both problems can be fixed if we can teach the swap ca=
che
> > > > > about a folio being added for paths other than swapin? Patch 1 re=
ads
> > > > > like it does this, but seems like we still need patch 3 to keep t=
he
> > > > > shadow alive inside zswap on writeback. I think patch 1 only move=
d the
> > > > > refault out of the swap cache but kept allocating a new shadow?

If you prefer, I can come up with a new variant of patch 1 that
teaches swapcache about swapin and other paths so it does not wrongly
count the refault during writeback.

But patch 3 is still needed because otherwise a new shadow would be
minted when the buffer is freed.

> > > > >
> > > > > I wonder if both problems can be tackled at once if we handle this
> > > > > within the swap cache, and if the implementation would be simpler.
> > > >
> > > > Porting this solution to vswap kind of gives you the generic soluti=
on
> > > > that you're interested in.
> > > >
> > > > In vswap world, we add a per-swap-cluster array for the backend. So
> > > > instead of moving the shadow to the zswap tree during writeback, we
> > > > will move the shadow to that array instead (and everything else in
> > > > this patch series stay the same). That is plenty generic - it will
> > > > work for all form of backend transfer mechanisms that rely on swap
> > > > cache as the synchronization point.
> > > >
> > > > (I'm not sure if we'll have enough tags in 32 bit systems though -
> > > > might have to add a type field for that setup).
> > > >
> > > > So basically, this is another reason that you kind of need vswap for
> > > > efficient and sound backend transfer :)
> > >
> > > I agree that vswap provides a better place for this, but I honestly
> > > don't like shoving the shadow into the zswap entry in the meantime.
> > > Would this be cleaner / more generic if it's done within the
> > > swapcache? We can always move it to vswap later as needed.
> >
> > What do you mean by "within the swap cache"? The swap table slot that
> > used to hold the shadow now carries the swap cache folio, so we can't
> > really store it there. I guess we can tinker with the folio's fields?
> > Not sure if that's cleaner though...
>
> Hmm yeah.. I honestly wonder if we should table this (patch 3
> specifically) until vswap lands. More motivation for landing vswap :P
>

Yes the virtual_table of vswap would be "prettier" (even though my llm
and I did not find an easy way to use it during writeback @Nhat).

But as Nhat said (and unless someone has a better idea), this is the
only thing that would change with vswap, so it won't make it easier to
review.

In addition, this fix then becomes totally un-backportable to stable
releases (this bug has been present since 5.9).

Thanks for the quick feedback though,

Alex
