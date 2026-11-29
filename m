Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795952544;
	b=nwanK1/rpOqwuACVf41IdXVOxAwTQ5i/ysHPDSHkrvB3vxSp/vi8tAD0ByIDPtrGnYw1
	 QnHSnZtY+X3554C90uUScyMWxfvNXznB3I55wA/aY7oneEOLwpv75wit/0QRLHFBF5dDa
	 ib5+ywQBR+oD0hpsn5tkk0eZctnnJqJjVX3RJAqX9ytDIbZOJ7D9QCVuawcAnPYsk7XkT
	 tuzUt//CJYbpNWOEtx99nIBKDbQA5jBH5tJbqjU5aHsc67vHt7xDKkJodop5689I2UJRN
	 bCjeJG4SijglC41MOyjggrGVTltzJ9V8SQv2KSzKTkP0zg9pwlBeiWxXUI862qqEEIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
	b=aZAvfPtw4Eglq+/6S2Q8oaRT5ctIduUIQX5+Fj0XQUEujqcrxa1uPjG+Tp+N5zY94SX1
	 YvddZje4dj/zzvhb30dCuitmhzipA8OhGgXDHfVTnQBZrTfr7mw47Fms2Rvu94C1gPa71
	 Y7zPwKRuZey3ZRkAT7DRpUndZkiPIsvDAFeQ4dvN9aMlx6AVh0Hsmj5H+zmffs4I/Bjv9
	 1igbV9WsBUP/K7A697nut/nn5dgio0js4DXd21wfYaBKFjTzSdH1F7PE9NyRg6RIMTdMc
	 xXmalJeEVY+zXzB+qUHiYxEXi2st2ps0RsA1eK078GefyVrzgc4YGyD7izNT+6CVAfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANGe2ZG+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B42606A33C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B42606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANGe2ZG+
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1183448766b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:42:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795952543; cv=none;
        d=google.com; s=arc-20260327;
        b=LNyAxEvUQnRw+I3Tkl2I/7063RRGdeHgoWdPqEvwF1MZVKpSF+pCDjEdMS5E6iD9Sd
         vkAwT34N9rB/w+XGykB+waBJX46fqJzyVPnNA7QYSvjOje/6y3elKRPSZ3x1iJ/vpmrv
         o/Ml0inlfA2wTZs/x4j1IHw71oFdVKEeYf0bcRAWYsSe5uzbgVIwPFEDKj1yvUCa68xj
         1ZXigTNnDjM7ovDwNVHGdFQMqXe9nzncICOGWgZ7iaYJ187zmSIqh/HSXXyPrWtOEOyV
         KEzfl6i5tJcJtlNjpoo3sS/cneRbzA1+VI8DnPhZ2WJUlPf52VzNsJJQr5pSOwxtY0Md
         bxWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        fh=3wOCwYnZz+ui1xqC1plozWs3bdH3rAdCWdBTvPg6+VE=;
        b=fonu0ReX0NqvgrxWZnVM09HEfSRz6Qmh2btV9gJ+lYvs7w64t3RMjb3YVDgrGV1cs7
         7P7WPzquyMeTPaAwav/tvO0UjV4k+BaNeOHBjQYyQd1PEWa0j1sFl64dggGHogWRFG7s
         6majl6m5xn2pb6tFROxH1hTt8+X08QRyVlxmSRM7lmszdc0RwtFNivSVfG+S7ZQUdCUW
         DRpn6t1CA1vYJbC6qxzkTFwjBKiZrhCH7DnvidfrNeTMdDjHjwJSd5PNoM7PIJFdwSSj
         lgLzzEjyAKoXrDxVYFxVAwzVURZ5o947gfUKn5dZ+cOYSTPtMEVrVUW+B3kX8TS4KtPD
         sw3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795952543; x=1796557343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        b=ANGe2ZG+5Zna5NrH65f3id6qg4NoC3/9XJX0gPNOCkzanXhm+9O6K92yBQq+wYeGiw
         7DwEE38aofuFfjjAM3GGi+ZvIaq/YEjI41VIpxSP/JifOa+FEPNR5KB80S9gfBKW02xo
         TSHN70DZ10Nd0Pp7cWOMb1Ch5iIGo1I6i5K5kpqe6NDaB2Ma8Qux+4uDrh0uce8QHaru
         fKcJN1Dy7Le/GiApi+R5T8nQ1kSnimTFWyZKs+0tNg535RqmOV5d/EYMlJ6UpG+87a+A
         oxIEmrrPWVA8bO0i6D905NgoHdjNI4MdfQibQEXFDEUzs39jHp+SRLBU56/jX7tGvvkc
         lYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952543; x=1796557343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JjZXLuvb/OzqVxS8QeecNAsHzdB06Fh3XoZoT4kKrQw=;
        b=f2/dwd7Xc63NcPRdkQ6dNguJgOrvBXA2y3AL4fPOBNJbaJZHjkluFXpv6T6RSkhqte
         q5UlYCiH/JVaMNzopzz7PXLdJkB4xcaAUwNW5qpGyHIeFyuzmzBQn+4Nnr6r9/2Ltipg
         Nf9QuHXiMxReUjDuXrp+O2Qs3okYGgausqDU7pUd7bJQ97PB5WCW0t0MvBgQcHyuUug+
         J7OzXM7slclrINgsfYiGPy9iKCeKufa1izsDyZbsjKQWWgDEv8CJJCOjtobTtJBFmNsj
         Vd6BLDt4bnz/MLEfEEigI6oTNIulK0gafsL5sad2hADS9CVOFHzBn4MGUvk7qLEaEvvo
         MuWA==
X-Forwarded-Encrypted: i=1; AL+hErFWgp3h8e2w/elzkSE6XAmK8J+dsnxPpqYXoDldRNM/FyLJHNCfEONix7omJxu9CJsddmVVZRWCYioXGGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CPeVDSdlXVgcsA1Jc9/5IfJbc+7yt7/l4eBdqb+S14IA8cQ2O
	I3lpGi/AUEZmOoT3PGCbpuQGxMhnyuSLeF0ah/4tIoGGtO6Hm64FoK2MFEK2rMOo86YSE63dFnB
	fuBUk4z/Un3lqh+SNopRH9qHfuhYyZCo=
X-Gm-Gg: AZFdTZdA/h/cNCarzpx/VkwsP7BcKTSieU1tgKWeULWY8KpMsfvN1+zziUBGmagoMzX
	RqAMh6PRDFiK/jdNAvlwuD8zPYFxwok9n/TUSE7zVJCrvHKPeNK4GN/e34jWzm63up3gDzcJBUm
	wXNp2Puv/Np+m/h+Yav3wYYGfdIEBBkjlG0ktnyCl3jamIWvpUtWkodcE9doOgRUmWrJiTb3S3A
	3dTqETHkWjgJZbcBCcPzHtRv9CN1S/Hxq4YHFd4slThXSv4dFDDpYGDLCIjXDNmQj/ZfySLkb7x
	aLtz0zH+K9TeUiHhB47Eqc8s79G7l7l4C39hOUkKWj+2URfqScHtYkIzdNsYfcv5lWaQ2LbIo1h
	mOhoFh6J26ceyERNTDXJzk/pWJmzqmZLoFsxOGwIGJQphayaLPGzHQ760CGIOJycLFoGEvA==
X-Received: by 2002:a17:906:4fc7:b0:c51:37ec:380f with SMTP id
 a640c23a62f3a-c513a1df6e5mr2350307566b.0.1795952542475; Sun, 29 Nov 2026
 03:42:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org>
 <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org> <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
 <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
In-Reply-To: <a4e42a3c-de26-40f1-8899-ae3f551ee3de@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Sun, 29 Nov 2026 19:41:43 +0800
X-Gm-Features: Aa3M54pgJVpgWf1LCFn8fd4Nf2RuJG4qziFAGDU9T8d_ZIsKHDpXXcjdeZDlG4k
Message-ID: <CAMgjq7BKmLDCAspgLhk=hsXV-qO07NXZRYAXXQ2dGVefgy19yg@mail.gmail.com>
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zhang Peng <zippermonkey@icloud.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, =?UTF-8?B?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>, 
	Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, 
	Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 7:30=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> On 11/29/26 12:20, Kairui Song wrote:
> > On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
> >> dirty bit to the folio and defers the TLB flush. Until the TLB is
> >> flushed, other CPUs might still access the folio through stale TLB
> >> entries.
> >
> > Thanks for taking care of this!
>
> Thanks for the review, I'm planning on sending #3 and #4 out soon.
>
> >
> >> Fix it by reclaiming folios in batches of up to 64 folios:
> >>
> >>  (a) Lock each folio, check whether we want to reclaim it, and unmap i=
t.
> >>      Keep the folio locked if any deferred TLB flush is pending after
> >>      unmapping it, otherwise unlock it right away.
> >
> > I'm not sure locking that many folios at once is safe under pressure.
> > Our first TLB batch flush series internally kept every folio locked,
> > but we found that unlock them improved performance further for
> > some workloads so we switched to the posted version from Peng.
>
> Yeah, I don't see a way around not destorying performance:
>
> I have further below.
>
> "Note that khugepaged and batched (async) folio migration already keep up
> to HPAGE_PMD_NR (e.g., 512 with 4 KiB pages) small folios locked after
> unmapping them with a deferred TLB flush; migration even allocates new
> folios, possibly entering direct reclaim, before flushing the TLB and
> unlocking them. Both also call MMU notifiers while keeping other folios
> locked, just like we do now."
>
> > But to fix the flush issue we do have to keep them locked though.
>
> Yes, unfortunately.
>
> >
> > There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
> > takes a plain folio_lock(), so a thread faulting a parked folio waits f=
or
> > the whole batch while holding mmap_lock, and the batch can be
> > blocked by any non-trylock part of rmap/splitting. The per-folio hold
> > time is much longer too. Maybe we can optimize other parts later
> > instead if there is any actual regression.
>
> Yes!
>
> >
> >> Allocating swap space can otherwise only sleep when allocating memory
> >> for the swap table, which cannot enter direct reclaim or compaction,
> >> as reclaim runs with PF_MEMALLOC.
> >
> > I'm trying to make the swap table allocation sleepless, so we no longer
> > need to worry about that :-D Lian and Chris are pushing on the swap
> > queue series and it should come after that.
>
> That would be nice" :)
>
> >
> >> +               if (!may_sync_discard)
> >> +                       return -EBUSY;
> >>                 if (swap_sync_discard())
> >>                         goto again;
> >
> > Hopefully the swap side can get rid of this too. The discard attempt is=
 a
> > historical thing to avoid OOM on super slow discarding devices, reclaim
> > throttling (which is being unified for MGLRU) can handle that instead.
>
> Ack!
>
> >
> >> +struct staged_folios {
> >> +       /* Locked folios, waiting for the TLB flush. */
> >> +       struct list_head unflushed;
> >> +       /* Unlocked folios, after the TLB flush (if required). */
> >> +       struct list_head flushed;
> >> +       /* Number of folios in the current batch. */
> >> +       unsigned int nr_folios;
> >> +};
> >
> > Using a list is usually bad for performance IMO, Peng used a folio_batc=
h,
> > which I'm also a bit concerned about stack usage-wise.. The overhead
> > could be trivial though, I tested this series and it's working
>
> Yeah, if a batch is a better fit (and we can tolerate stack usage) we sho=
uld
> ideally optimize it on top of this here.
>
> >
> > Ultimately I think we want just one or two unified batches for the whol=
e
> > reclaim loop: from the very begiing of the call stack,
> > SWAP_CLUSTER_MAX is 32 which is the typical starting budget
> > under pressure, close to the folio_batch limit 31 already, and
> > we have a few of them already too.
>
> Ack.
>
> >
> >> +       /* Collect more folios until we have enough or there are no mo=
re. */
> >> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio=
_list))
> >> +               return NULL;
> >> +
> >> +       /* Flush the TLB and unlock the folios that waited for the flu=
sh. */
> >> +       staged_folios_flush(staged);
> >
> > folio_list can get repopulated from shmem (pageout() passes it to
> > shmem_writeout()), so the loop can leave N already-flushed folios behin=
d and
> > get NULL from it. Should be fine, but it blurs the two stages.
>
> Yes, I didn't find a simple way to improve that without reshuffling the c=
ode
> massively.
>
> >
> >> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged=
)) {
> > ...
> >> +               folio =3D staged_folios_next(&staged, folio_list);
> >> +               if (folio) {
> >> +                       nr_pages =3D folio_nr_pages(folio);
> >> +                       goto reclaim_staged;
> >> +               }
> >
> > This looks... really weird; it will be much cleaner with Peng's cleanup=
 I
> > guess.
>
> Yes, please do cleanups on top once we have it fixed. This all needs to b=
e
> separately cleanly into stages.
>
> >
> >> +reclaim_staged:
> >> +               if (!folio_trylock(folio))
> >> +                       goto keep;
> >> +
> >> +               /*
> >> +                * We failed to unmap the folio, or it was mapped agai=
n while it
> >> +                * was unlocked.
> >> +                */
> >> +               if (folio_mapped(folio))
> >> +                       goto activate_locked;
> >> +               /*
> >> +                * While the folio was unlocked, writeback might have =
started, or
> >> +                * it might have been poisoned.
> >> +                */
> >> +               if (folio_test_writeback(folio) ||
> >> +                   folio_contain_hwpoisoned_page(folio))
> >> +                       goto keep_locked;
> >
> > The writeback part may better at least have a folio_set_reclaim() so th=
ey
> > don't miss a rotation? Better if we can reuse the pre-stage checks by
> > splitting that part out properly.
>
> Is that something you want me to change in this patch?
>
> >
> > I tested this on x86 under pressure (40 GiB in one process with
> > swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
> > concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
> > Clean page cache seems unchanged, and on arm64 nothing changes
> > either. Really nice result!
>
> Thanks for the test! That's what I was expecting in the common case. It t=
ook a
> while for me to figure out how to have the patch minimal and yet not harm
> performance ... and while it even improve performance for the dirty case.
>
> >
> > So it looks good to me, just a few nits and a lot of cleanup to be done=
.
>
> Thanks! Yes, I hope you guys can figure out cleanups on top of this.
>
> Is there anything specific you want me to tackle in this patch before I r=
esend?

I just noticed the folio_list issue was also pointed out by Zi, with
that fixed I think it's good enough.

The folio_set_reclaim part is kind of trivial as the window is really
short and worst side effect is some barely measurable reclaim
performance hit, we can handling that by reusing splitted parts of
shrink_folio_list later I think, that's much cleaner and handle
throttle as well.

Thanks!
