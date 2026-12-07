Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664147;
	b=AcmddDfF/+w6UyMBBNMjt37wIUc15tBCz8GkD8YyZ34lfW7JWCbx4933T7M/5l1IgGmf
	 om4MEdK4odi4I2EV2JeiNPSsBAYQZxKSkQ0WP20AvNnzJ+VeTXLqNnDulU3DJsOVXPCjR
	 Mp+e+EdnF6wDqvE7zDOcq/gWBT+C8HXhLwxFaE2afrSNoNZ9NNptQ58PrqMXTSQnAu4Mt
	 aE2HVzk/1VnnJI4E7JRtS15m8gO3qYbyOwF3BUZEcv/84A5ojy7NFo28IRMjHLzTTWvIJ
	 YYi3OfcnmF9TkRWkYVSI2+4V1cLDJq8SQ5cDk3m2mAIuLCDOPAcSg9bHzGYyPcNu+iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
	b=wRl4vK8n7TsMuqXc7ycmVyzMEQCuebXdz2BSfULcfv6f1Qav0021SSWNp/SFtUueg3qo
	 pi6iUtumt6NCIrenXjyUNbli6QGMKKQbFGJ8hnooSmcGo5TVlvgFjVe3fK4RTruZ1hIcc
	 MV+o8gI/Hog2aohsy+M/MHgPLCgLqUdGrqoaBQajPo8fr7ECo0m5pVP/nm1vsYzsjEEvc
	 Q9s4Hu+cCFBzzmqhlJYcupWcRa31slC6jFP5eOztIS6iBGBZvJw7RUv3QqOsaWjUyrXu1
	 EMAo9Eggn/rlcENBeymKoWGXObks3LSY0LZS3VpZPRyiAgCQQy95qW+7zb6wuhdfkYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q01yo+G6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BEC606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q01yo+G6
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso3969465a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:22:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796664145; cv=none;
        d=google.com; s=arc-20260327;
        b=LQEoY7VKq7vbzT6AaoMbItelfSoFMslD5sFK/OfJO6beKDEBHaHgtFNyP8AHPOBug/
         JP7TmeDeR+bdtAMq8JFR1xCquVQTLZbppETC2Q3dBBS13xbPvP3YSghT8+SJhll1wfyV
         YnKtKX9zY0oYRGCgqjwcfm1kYibKWPovy48VLaR38/VOMJoKX47AMolVmNiCXLUUIz57
         8DnkdOz5zJl0JZi7sMHLvZiFgQam94NVr4UcHRY9hVrwF6dDVFSxaNqHT9HpKkbTT+fo
         sGG4u48jUlU4EG+T+YgFbgAo7zLvBfvKbBubRxGtVsxiPBOtGxZ6YQiV5RhTup2x12NY
         if/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        fh=0Fgp4V+nmIOAJEdw+/jGgzqNFjqY+giyvYJ0OnfEXWU=;
        b=IocKcPEVyZtnmMlLadGRp8F3thK6t09yZ2zrXWnDbCQoSMZjOo8T3le1WDwCJWFrTK
         G+ye5YEEpfOglzVv93kA2yEIcljcqZy6m+8qArPuxhA+D23rKbZOPR/SfInL/jO/7lJT
         hIG3JTcj/8mqme3rbVZHCBwS7mgzQDJxhCa0Ers72kBgu2HjDu30MXh1so6gJ9+iFhRE
         RyR4MdcB7pUBD299PSZSsvv8nxL3xYOaNBiiYKNptsJKdU3Pv43NVBu9MajoYGDGDq5/
         B1xM87pqrOEd6DHC65bM0KVzDuSprzOm74+ei8GT65qAJoNWWlc6/rD3uV0BJHXSbunN
         1jfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664145; x=1797268945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        b=Q01yo+G61uiaJuLS6ReKHjSHaudsLxgUpdxKUWbn+YI3bd8evLeCzk5jekg4QoWIBi
         eHwxZJrxP/r7eHUT4E8CAKVh9WSHeo88Unan5dkFpJ1HUhqAJxwhQooEZjQz+bZBMqLE
         bVaifMnxCTlFh01dqP+tzlSMFtiGB9qvxq/eyMNksItlgvlYbLjXFWRuTQYwSDNtDLNB
         ipqWNG2EzITqJHpU/yfzjrqaekjxA7DhqG0e+1Z6atiPSG8DfMJE9hAfFRafCrUChyaD
         VCAveH72Vu4DAtYNmQ2ppxYdYjXBzWk7Uy8AI9b1XHW0apeYL80gwQWXX7KNiZxj7oWB
         lSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664145; x=1797268945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub+EtpVIoM6kBIfTpBs0lBdjNKmeu7jB/LYZ5L+dBqk=;
        b=PCrIIv7SCpGJAaLkJZJfPxO95vE7G/3aULmhb39eGFXq1BTcsVZRbrrlkUfc7478Cb
         Lt4DBVwy09DOm2vNqnv74qm6EGmRByjP95iTGCn0oG/aYsuEf8/U4fszSTqLGaMbUM+8
         FU5yxjlpvGbFyQFL2jyjf+mxgB3DEMFJTuHBoxC4qQAAmuaeXgDZki5Z9CO3nTM+Ui+m
         ST9CgOzZ+4GTIap0ldo5cQyc0wTDbOA4JVSsQloLgyj0UoPcsoZ42gOm2FUl12DaNNcS
         CQp+yTjt3GdsCHh0cq5Qm2EImJ4MBFe3wwsAoXhRZAzUg02Oryj0lBqAtma+9XBV0TZT
         +QAA==
X-Forwarded-Encrypted: i=1; AL+hErGDDfxg/fiP5cuS6ZBZIUziB8/l8dbhYjNv5RFLlfTokGPg9gEyBz+2djf6gjhh85rLZbQWjxwClDQwcGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGviZaj4wRvFiKxV784yM9irHoPiOL/puHAUqBA46ICThalyBu
	yY0HjS7rYfPV4F9kOQL6i2CeGJcOg2FkGmRnscIVo6H2UcOMYMZzc4WFikjx1aPBliYX+ZO6Y2G
	A5SMrIP2tDzqi0abA4ExOOxKRNZt5OFY=
X-Gm-Gg: AZFdTZehcx5FHk/tfoSbuBvDhymZor4Dksh5igNwb9iSRiw9isdEOkVggdkF7hcXhi4
	bfKZw5DzZkdHGMK3Ndlkji/pYj007dL6Kw483GWTsurOptO4+31u3nB+fUfvk0i37bZhwG8EI/A
	31uQWYRy28nukae5At83/Q9CSXjlQSQbpHfKrXaC5QdVJpjUus7swHrH+trxNgDYEKWUBuPF8aV
	gZ2kzK5/a+1mW2Q+H7KlMeHR2hH9++iRzx23Lt+KFv/XIEBScosspDEixRW0BU7V3xWtYtBJVCl
	YnKU1IotYLTqm7SdpL8fD/FTATfAt21lqS2Bp9OvEatz1Uxl0p/l/9KNYEFINNFCyVt8eyVkOUc
	sTk/BLplpMKssST9TZrumujLAN8dwAcMu33XgurzjYH14QkOlPNhy8ecZ7FjtOgIAXFaEyZI=
X-Received: by 2002:a05:6402:159b:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6bcc1f30bf2mr6116999a12.44.1796664143334; Mon, 07 Dec 2026
 09:22:23 -0800 (PST)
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
 <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
In-Reply-To: <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 8 Dec 2026 01:21:45 +0800
X-Gm-Features: Aa3M54rp5FVPIhn9vJir0M50TWdMq6NWSAnpi1aZRsVdeHqaU7RE1T2nZfpLk5U
Message-ID: <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alexghiti@meta.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 7:03=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.com>=
 wrote:
>
> Hi Kairui,
>
> On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wro=
te:
> >
> > >
> > On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
wrote:
> > >
> > > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > > "shadow" (the eviction cookie) in the swap slot so that a later swap-=
in
> > > can be recognised as a refault and, if the refault distance is short
> > > enough, the page can be re-activated. This is how anon workingset/ref=
ault
> > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > workingset detection for anonymous LRU").
> > >
> > > zswap writeback breaks this in two independent ways:
> > >
> > >   - Over-count at writeback: the shrinker allocates a buffer folio in=
 the
> > >     swap cache, and the allocation path counts that folio as a refaul=
t.
> > >
> > >   - Lost eviction cookie at reclaim: adding the buffer to the swap ca=
che
> > >     overwrites the slot's shadow, so the original cookie is lost; whe=
n the
> > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is m=
inted
> > >     in its place.
> > >
> > > This series preserves the shadow within zswap itself, without any new
> > > swap-table or swap-slot state. At writeback, instead of erasing the f=
reed
> > > zswap entry, the captured shadow is parked in the zswap tree in its p=
lace,
> > > so it outlives the writeback buffer folio.
> > >
> > > Finally, the refault evaluation is moved out of the swap-cache alloca=
tor
> > > into the swap-in callers, so allocating the writeback buffer is no lo=
nger
> > > miscounted as a refault.
> > >
> > > Results
> > > -------
> > >
> > > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup s=
ized
> > > so the dataset and InnoDB buffer pool both overcommit it, with the zs=
wap
> > > shrinker on so entries are continuously written back to an NVMe swap
> > > device (classic LRU; MGLRU off). Anon workingset counters over each r=
un,
> > > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs wher=
e
> > > mysqld aborted, which happened on both kernels, are left out):
> > >
> > >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   =
-29%
> > >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   =
-71%
> > >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   =
-79%
> > >
> > > Normalised per transaction, the reduction is -34%/-73%/-80%, while th=
e
> > > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so t=
he
> > > reduction is not from doing less work. The run-to-run variance of the=
se
> > > counters drops as well.
> > >
> > > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94=
,
> > > within the run-to-run variance.
> > >
> >
> > Hello Alexandre,
> >
> > Sorry I joined the discussion late again :P. was busy with a few other
> > things. But as I took a look, this one is really not just a zswap probl=
em.
> >
> > Swap readhead also suffers similiar problem
>
> Oh that's interesting, indeed swap readhead folios get "refaulted"
> during readahead even before they are actually accessed. And if not
> accessed at all, they get a new eviction cookie when reclaimed.
>
> But then it's all about what the cookie means: is it the time of last
> eviction from memory? Or last access?

It's called refault distane so, refault -> reaccess, I think... And
readahead doesn't mean the folio is really used or useful.

Same for MGLRU, the refs count means accessed. And I did see
performance gain from the design I described below at that time.

> > and about 3 years ago I
> > tried to implemeted something like hold the shadow in page->index
> > until the folio is added back to the VMA (actual fault) and it worked
> > internally. Because when the folio is still in swap cache and being
> > mappingless, it's folio->index is compeletly idle. And given the fact
> > that folio->index is suppose to mean the offset in the mapping, when
> > the folio is in swap cache mapping, it's offset is swap entry which is
> > in folio->private already, folio->index then can be used for something
> > else. IIRC that's not hard to implement, but it might be a bit ugly
> > unless we find good definitions for helpers and structs and need some
> > smart tricks to handle a few corner cases. We moved away from that
> > during the rebase because the gain was trivial for ZRAM, and since we
> > mostly use ZRAM, we tried pushing that upstream, but it's very
> > outdated. But will something like that work better? And maybe we can
> > work on a similar approach? So we can reuse it for both ZSWAP / common
> > SWAP readahead.
>
> So I implemented this solution and I have to admit that it's much
> cleaner, requiring fewer zswap additions and less zswap-specific code
> inside core mm.
>
> I can send an RFC and take the temperature if you want.

Thanks! My only concern is that if people think it's a "abuse" of
folio info, we may do some discussion and RFC on that to figure out if
there is a cleaner way to do it I think :)
