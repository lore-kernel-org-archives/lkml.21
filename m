Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797478287;
	b=FXR8kizmoHGS1cxqRJu7/zhyu8ntG78xgUWWl86hdM/k6UPUUFQLkFtJQmrwJQgcJXVq
	 baA74rHjHKnLV9r111iXdO6Y/Y0bxQOkZQzFwWI0nFMdmIC9Ucg46gXL2/o9rQUhLU71Z
	 atVy6SDGPYEdxqDcaDLQaCp+x4oHOXcrzfefyK3xH3Mjbi4IzfFSJUbzXObz1qgumi1Yy
	 Kbzwqy0pekRMcp9K49nhOULfo7zfQhxgmV+8HzNf3KSxxzZ2dBxaepjXZ8d8RAJibKT3W
	 99zeGbRcMAcnou23FCnZrknMyN/knIJtU4iQyq1TOkmL4nssEzqd44cTf+b6AEB+uMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
	b=11bSPmaNpIVI5+R+KVbvMLnyDgRfSouIUh13bEGfF5scMx7TvD0InE2CkJrljFzkhlhX
	 f8A8jITfiVYoPs2aP9oVKd8dyjGZHAXJwAs+AbttPbgiQDTJOWQyIdezKFezsfCWN9BGq
	 Wto5vzaeSAKFR6Rv0UvHLPgZHDNLGcfoB1Qv6SgdZHDRVtoV9Wfke3U+QVgYWMA92muJz
	 pGDaqO3e+doBe/AN1wBl+rLVGslXXJjiP5pszXE4FaHYg78qlJJ6T7M6v/42lXR8MIbm5
	 uEQ3+cBXbjg8VQXnZpaJAj3onAv8om9Lq6MBtYQMNG/j1YUgok2bgfPg7b1Y5dgSaqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHvFY5S7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B88606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iHvFY5S7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so106694f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:31:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797478285; cv=none;
        d=google.com; s=arc-20260327;
        b=bYiIxSDoFyl4RswNEdDGOCGIPpyWgi8hRg8aw+2HuOU50pSomZrGBM3BYq/APSoJRG
         J/+BMbrMwwIbrHRfjgJH4KAtMe2K7nso7dULyko/y3D2Byr4cEJWeKoUY5Q9/OAks1VM
         eWO/zIvNSgxliJZgbBvZO2SfD8fBYlkHPgf+m0JvA/n/SaiAFZTDVLWTWtgWnNeEc+2a
         7TtXgrODe94fn48UDlGS6/9OWKMWOrgFiKSQeTs+XnafBUZ4KzOAmB2zKMiu4kThSoE2
         6Ugok37lmwy/W3RoA7TCxCHh8W3tmDQsMy7CSzchsgJEUjpNqhpDqcHi93CaIS7PthEJ
         4PiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        fh=fFzVfDL2ofNNaNau6FZsBTwF13Jq2RN0/1J4VBH57s4=;
        b=C2F+cDeA0LbvdCkkFlrM6FkXmWmdczmtCuCCFHH8951Ygib0MJUJwl/jdQ7iCQ+v8e
         ffBNusUXAsIGJS27xUXaxOITz3xJqdV4mCNk4zlyQCYBJlQVy3ONUZhXapX8A5vN6X7U
         KlbyatzZItUk4+MP3749PRjWYS0/C1JJCSAbiDMVBOL4hJ3L83MHW0bTLdkb0E6gTEhC
         cSzJ0e14Z367qxShYc8S48J2VV3Uj0wXRJcpvmrLuuB9H4vXWdyLj3vyEWeKSHxBcMUj
         dDNrCzrLy/LCNxjiL+bUHqg2UXlcDKyegcFOKITY0DkS4G9Llp/kPCS8E64ZAyS15hAu
         cc5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478285; x=1798083085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        b=iHvFY5S7EDRydzTRFpR95OhkCktDZBrzuHPKAYB3h2+/7/J1WuMiJwkoudD2U5xvcL
         6LuypKmEyq7DtiAgExpUEcmV4gIpzfC1D3SXlnD7JHql3rnbFSpCZc8rAsrr2B9l83pV
         fEgDL0ImrmVZU5I+gWNiQ14oNNML7dO8cIQxyy2FlNY71xcQ4DFlrCROZJwRwBodWgaJ
         HRXSGIPvZZKdzDbbMBnhaL7L2YelkQXyE8t/wcOX+lKks40TQAtB3Ibg+VrE+ITGVm0Q
         DQKOGNPSgMMynqlTcl/C7gXDgoFG6pUSHZzwU7jCpIAvCHlfv/pAQ6K010N+Rhnx9cE1
         bwWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478285; x=1798083085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8Zrek3w019SqezLx6uz+6UrVBn6zmzfKDNsCagJTEI=;
        b=hhpcHsBPoKTrsXg7truaeVoSCg+c1qKliJdQa6/ipUf7zEH0dO2ubYI1uWdPvzgVIe
         FJBTy+ItKjja2m6tnW1EdwxT8STecNjSyqDSS4Vrf6yLTMqaw3leGecARv3qA0dKi/tS
         hGu4XXsndS99JVP7kFolLiHiNKv/B+kHNqivXjRnTRf4hpX0yETK6H9KRMfPP5QpmDcQ
         GYEAb/ADhl4S5p11AnmyduOoURWWHDymTAZtGIqXxl0ZaW7Cv8gmkNjmsKErVF5XY1fI
         zkF3tnlW7Q9h04AzukVzVUQSYvHrMQx1nz7MmRmpmTD3fEvc8IYnsBQgdv6/bdfqSUQc
         Bx4Q==
X-Forwarded-Encrypted: i=1; AL+hErHT3ziU8DFgSQz6FVjeRct3a4NKwymvXnO59z4jsXMQ5ZNN8f2a3LUcAbvZQohlavWNreQOie7l3nadBA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2tasyWUoiSOFq4cdjqTfJ9uUDJ9fgT2/9PQgDAOnJ8oTUY8pS
	GHTqzUlQr5tJ4n6QgPpHb8C50J3roLSAyt8o2oqnLVCxh8SMSGOJMR8VhvGevWrjioA5kPyG7Zt
	X8KEb+a5AdJnwRVSoxVR40YKiCrJ+Qq4=
X-Gm-Gg: AZFdTZfxdVovk4FWDFc3QFjkp9dSe9A3WiLdSYM2aEXWe0xvaomPN2QGR50AdEWbDT9
	pgO2/X7UDnMSj4A7y8sJ/R/7C1jy/uVB/FRWiqOjQ0hfFd5yzE1+Zxkwm40kLDHZ2OmpjuL5+D8
	UYYTJPW2ELAaCfefPw2OFlnbqs0X0cmGIuKMlmCjHhdUBGgetPvX79z6gBIerUS/HDHPWB+0MxJ
	4emik8Z9BXahu+eJpCoL8uXZtUU23ndzzG9AXAbM4a/9oB154AGvikMjNOaeLV1Drx/tZ2FOo5S
	b5RMwAqeUXUraFT9CXwVILYCNWlSpFRm1IOzvgZBgZR96hcQW6fhYfnwHGqPEGjIrpC5OM/B0Kz
	0MBF3kWJAARiGQsFfIROyCRTw+ZpYSTHPgPP/Kq9ouEkDVqpooytOGgfRY3A+8BgThGBgBYZaKs
	QImJmmb4ZCRTvVukUFls0yAk8YafzVFqaepILSQNHp4DaahH7NQyqqSX+FPBTBO2hai3fKsnrVd
	vY=
X-Received: by 2002:a05:6000:2c04:b0:4b7:7db4:2cd8 with SMTP id
 ffacd0b85a97d-4ec1f1ac119mr812635f8f.35.1797478285417; Wed, 16 Dec 2026
 19:31:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEmasaXtmnpxcP8aWRfrYQ-L1oX=ubD=AbVDtKYCWRXCek-Y6A@mail.gmail.com>
 <20261216201442.3233098-1-usama.arif@linux.dev>
In-Reply-To: <20261216201442.3233098-1-usama.arif@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:31:13 +0700
X-Gm-Features: Aa3M54oFAavVhODXMdAPRJ3Jkg6-NzR9d_Z9BPb-w9c1cQWHJ1m-odgGC3aFi0Q
Message-ID: <CAKEwX=PfqHrt_ZeY5Rze3OO0zwqytHrEPQw7gkLc9pRjhy_peA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:14=E2=80=AFAM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> On Wed, 9 Dec 2026 10:11:05 +0100 Alexandre Ghiti <alexghiti@meta.com> wr=
ote:
>
> > Hi Usama,
> >
> > On Mon, Dec 7, 2026 at 10:07=E2=80=AFPM Usama Arif <usama.arif@linux.de=
v> wrote:
> > >
> > > >
> > > Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> > > synchronous devices") made the allocator take free clusters before
> > > nonfull ones on non-synchronous devices, so that the slots of a recla=
im
> > > batch are contiguous and their writes can be merged.
> > >
> > > With zswap, swapout normally doesn't write to the device, so there is
> > > nothing to merge. But slots still pin metadata: a cluster keeps its
> > > swap and memcg tables until all 512 of its slots are free, and the
> > > zswap xarray needs a node for every 64-slot range with an entry.
> > > Preferring free clusters spreads long-lived entries across the device=
,
> > > so the metadata grows with the device size rather than with the amoun=
t
> > > of swapped memory.
> > >
> > > On a Meta production host with a 256G swapfile behind zswap, replayin=
g
> > > two hours of swap slot allocations and frees with free-first populate=
s
> > > more than twice as many clusters as nonfull-first, ~180M of extra
> > > metadata, and it is still taking fresh clusters at the end. Left
> > > running, it would populate the whole swapfile, for 640M of swap table=
s
> > > alone.
> > >
> > > Let's treat zswap like a synchronous device and fill nonfull clusters
> > > first when it is enabled. Discard devices keep spreading their writes=
.
> > > The cost is that pages zswap still sends to the device, on a rejected
> > > store or on writeback, may merge less well.
> > >
> > > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > > entries, free-first ends up with all 384 clusters populated; with thi=
s
> > > patch, 129 are, against the 122 needed.
> > >
> > > zswap_is_enabled() can change at runtime, so evaluate the policy once
> > > per allocation attempt. Otherwise, a toggle between the two checks in
> > > cluster_alloc_swap_entry() could skip the free list entirely.
> > > ---
> > >  mm/swapfile.c | 21 +++++++++++++++------
> > >  1 file changed, 15 insertions(+), 6 deletions(-)
> > >
> > > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > > index d59fa82208620a..76cae521135cee 100644
> > > --- a/mm/swapfile.c
> > > +++ b/mm/swapfile.c
> > > @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(stru=
ct swap_info_struct *si,
> > >
> > >  /*
> > >   * Prefer a new cluster over a nonfull one if the device needs disca=
rd, to
> > > - * spread out the writes, or if it is not synchronous, to keep the s=
lots
> > > - * of a swapout batch contiguous so that its writes can be merged.
> > > + * spread out the writes, or if swapout writes directly to an asynch=
ronous
> > > + * backing device, to keep the slots of a swapout batch contiguous s=
o that its
> > > + * writes can be merged.  When zswap is enabled, swapout stores page=
s in memory
> > > + * rather than submitting contiguous device writes, so reuse nonfull=
 clusters
> > > + * first to avoid fragmenting swap tables and zswap XArray nodes acr=
oss the
> > > + * entire swapfile.
> > >   */
> > >  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
> > >  {
> > > -       return (si->flags & SWP_PAGE_DISCARD) ||
> > > -              !(si->flags & SWP_SYNCHRONOUS_IO);
> > > +       if (si->flags & SWP_PAGE_DISCARD)
> > > +               return true;
> > > +       if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
> > > +               return false;
> > > +       return true;
> > >  }
> > >
> > >  /* Try use a new cluster for current CPU and allocate from it. */
> > > @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         struct swap_cluster_info *ci;
> > >         unsigned int order =3D likely(folio) ? folio_order(folio) : 0=
;
> > >         unsigned int offset =3D SWAP_ENTRY_INVALID, found =3D SWAP_EN=
TRY_INVALID;
> > > +       bool prefer_free;
> > >
> > >         /*
> > >          * Swapfile is not block device so unable
> > > @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >         }
> > >
> > >  new_cluster:
> > > -       if (swap_prefer_free_cluster(si)) {
> > > +       prefer_free =3D swap_prefer_free_cluster(si);
> > > +       if (prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(s=
truct swap_info_struct *si,
> > >                         goto done;
> > >         }
> > >
> > > -       if (!swap_prefer_free_cluster(si)) {
> > > +       if (!prefer_free) {
> > >                 found =3D alloc_swap_scan_list(si, &si->free_clusters=
, folio, false);
> > >                 if (found)
> > >                         goto done;
> > > --
> > > 2.53.1-Meta
> > >
> > >
> >
> >   For the record, Nhat suggested the same thing on my patch [1], and I
> >   measured it at the time but never posted the results. That's why my
> >   patch kept free-first for zswap: when the shrinker is enabled, most

Yeah I can see that when shrinker is enabled we can still win with
free-first allocation policy, although I suspect it depends heavily on
access patterns. If we punch holes in the zswap lru I doubt we'd get a
lot of wins.

I was thinking of tenants who only use zswap. They'd be unnecessarily
incurring metadata fragmentation.

> >   stored pages end up on the device anyway, written to the slots
> >   allocated at swapout, and nonfull-first regresses the workload under
> >   iocost.
> >
> >   The test runs mysql/sysbench in a 256M memcg, with zswap and its
> >   shrinker enabled (it wrote back ~90% of the stored pages) and iocost
> >   on an NVMe swap partition. Nonfull-first relative to free-first, 5
> >   runs each:
> >
> >     throughput                              -3%
> >     p95 latency                             +10%
> >     iocost wait                             +9%
> >     device write requests per transaction   +8%
> >     device read requests per transaction    +13%
> >     pages per write request                 -8%
> >     pages per read request                  -12%
>
>
> Thanks for the numbers. Your cgroup has writeback enabled and the pool
> isn't full, what the current version does is fill nonfull clusters
> first even though the shrinker writes most of those pages back.
>
> I could reproduce it in a VM, with a DB-like stand-in for sysbench in a
> 256M memcg, the shrinker writing back ~90% of stored pages, and iocost
> on an emulated NVMe. How much it costs depends on how full swap is. At
> 25% used, nonfull-first needed 1% more write requests and lost about 1%
> of throughput. Once swap was more than half full, so that every swapin
> frees its slot, it needed 14% more write requests and 6% more read
> requests, and lost 6% of throughput (1-4% with iocost off, depending on
> how busy the device was). The memcg size didn't make it smaller: 1G to
> 4G memcgs at the same overcommit gave the same results as 256M. How
> full was swap in your runs?

If I read this right, basically non-full-first always regresses when
shrinker is enabled - just differs on the scale of the regression
depending on how full the swapfile is?


>
> I plan to keep free-first while the shrinker is enabled for the next
> revision. In the same VM it is indistinguishable from free-first.
> With the shrinker off and nothing written back, it still keeps the
> populated clusters at the minimum (254 vs 2445 with free-first), at no co=
st.

Yeah that could be a cheap-ish compromise, if checking cgroup is too annoyi=
ng :)

Once vswap is in, I'll just have us do non-full-first on vswap
allocation, always. For physical swap allocation it will follow the
physical device's rule (which is free-first, most likely, except for
zram). That way we'll get the best of all worlds: virtual swap address
space are tightly packed, and once these entries are written back we'd
favor contiguous physical swap space for IO efficiency.
