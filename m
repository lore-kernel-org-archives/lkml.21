Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797496102;
	b=GXFEx7LwElPoBqh3uVk6YBC1Eajquf2LLA/8yrjYcuyVu9pujxEqInI3Ykgniqfno86B
	 3NwHnsyLrdjIMmJyGfI+JDSFzNtfjHKX8xfuNz+BFv/VkJQ1xEG901cHIr0QShMugJHtY
	 vMGCfJYh3VvO9uWKO5s3kGsJVzphPU2euJH6qfsAI+bFc2nj9XqPVZv4iD1YqzmDxajFs
	 lZBg2YAB1xCCCt/3IxKv1Kor7FXoXqjPf42xkDWVc/zVBNlxP2WKHHbsM2Jjoj8EfVVL2
	 XUQN+xBZB8KBCJSs0omvP2XLS9HpA9yEOF+iBzhkkeldkSAQjSgHr9M2zoQ16+cyxUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=/4Eyx2O+FdYn+trI2IWw1R/R/Lexc7/HEg2OXJXe964=;
	b=oXmn4hwd17TR79ptzuhiJy5/8KGg+sNJsbiF0vdGwYg3ei8s+4ZASgOv5VLwHG5XqzVk
	 VY8Vp8H4eCYmNpJkszs19DFrgIgax6H1xuDRvujoJUGJjrUAhqeZmO/fRfrPiRE72DMm7
	 pOCN6rTmp3DHQjNZ1L+45Fz+n9E9HjNAH8AVJVzTimgEdO7Bvrh/e1t06rICa2GoyEtax
	 UNa8c8UL/9kEHGvPxBPex1gjwwe7/cIeYRcOePRZd3NXNnMC+H+YqIcD5SCKLB4meXlmW
	 R+Z+Hwf10o//Rni01uxDf/O4qLyqtno0kOfTzrLFgCHcgZf7Y5EGCFC6Fz+M4GvY4Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MfI6pyih;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B31A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B31A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MfI6pyih
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7eSJn3698920
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:28:20 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=/4Eyx2O+FdYn+trI2IWw1R/R/Lexc7/HEg2OX
	JXe964=; b=MfI6pyihh0FJEFzasASye0NXNnN/InV6EJVmGyjpp0FdCCk6hEmnq
	F3zrqWO0fiXeSPkuEY7ViOaEAp00RiLaCwbTv+UZseNsWkh0aOe+gd7sUkY5gC1K
	64zWcimKwQcvU8OY3evMIJbjaIMQ5YgR24+FUuANTrqPyAtrY+iBAsgGp0bAOwtU
	bJB6dlgKAoFy9DkqtCLB/OiGdrbp+mCg/HXEZRBtaTbGje5TywS+W97XWlzpYjG8
	CKitm7PzAXDQhx9Ly2EyfjHB07pgVEBaxbPIirjZlnLw2H6cRZOCPy4/SrvQKLiK
	GdpnvPAQvAokDQYKj/7lBoP0g+SAJSmLA==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm57usvxv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:28:20 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba91bdc4abso348527a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797496099; cv=none;
        d=google.com; s=arc-20260327;
        b=itDq7ke8Zf6s9TRuNibdCEBGmmk5OatZvADc1JdzdsG3ZbS2l78iDSgSyCMRb7Umwl
         64802o8UizvixQvJmiErKns+KGcWDwfITL1lETQC6tbdSIuhcw2R+6/K0tMvBdegX/cN
         UxGzdgm+d7f9urHiTt/GTxXwMjDJc3BSKDNgn2qBHYjBh5aW3a6U0f92bOngtxqeIOzW
         Pp1f1NLmoD6w1jhhSfZJS3vXX5Gb/NVS9hry1/DIA8v9uHARceJGXPNu1LWcAD2Uztvr
         E40TAqtoQxR7exbDt1+8kWpjMHa8w6xaCY2pl6JiS4XvQuhrMp0Bt0Gi6K8IJMerc2Z6
         zZoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=5LjXMk5i+OJ682X7yLZkN13GxxMxJxX/ObK/KJJKVKc=;
        fh=t8eZJW9ScsYP65qX9t6LOtflBqJtCQsSqQbGaWa+1Uc=;
        b=Vy9xueWMMDu5vSxYHQ530fvSETiqvLHMYiTdstRadkyrZjH/2E59FVEILHDDTVz5VZ
         Y1v8cVcX+Sms8OtRfkUfJFsHfC3rIJK1jopm6VpREmwU1Ycw4A5OK2I/QRMsvRy0JZr9
         4L/TZ/f4gltOkWvlpVz88RJp6nfWAiHvxhgatXOHp9KRmjejr53DF0vDYb5LmZ2qYHC5
         EWSDdEvaudj/Ux1r0wagZJELiZxfQm0WKEumTd/TF2xYZWofSZ3UvD5b2YTn8J4w7DIA
         afZpiHHm7n0XvJZQ23IGl1aEqRK67kHi6j/nuIUlAWXiM25IUHpxlFa+G9mJEd6QTjM6
         MWxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496099; x=1798100899;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5LjXMk5i+OJ682X7yLZkN13GxxMxJxX/ObK/KJJKVKc=;
        b=RAu36mJxWS4imOXrJavGhBXxlxSHTXfxj4kueApCW/JX5jHWk4Zzjn+eYtsPrzhG+P
         FfEOEh9kIODSwRKGNmTt87Z6VnP1YFHhfgB0YhCMrom5IWLAu1Rx26JZFs4OGOsVfGOI
         SyG5PvvLTM8qFPDIpkzdpzgKSWzSCVGAkhBrQv2X6XWwrK8sxmpVASWHV2Z/Dsr9UzIX
         X1+rYWmhj22f83A7JJpkjmJy+MmHDDLbeKUkH+3DJXTk4r9Nv8bh8V0C7bibVR00YAjW
         HKvq5nkj9pfIH0tMp/6mGLaheoImBoQ+JjvSElVJr1InlNPFTcupApG29tCtEck7SQG3
         ZvbQ==
X-Forwarded-Encrypted: i=1; AL+hErF0NGuPSc0uYMsFHVgia4yOCTBSTb1QPm/n5Axi5eaDeF6mmQkqS2wF8KzudCek/+12XpaHIBYSFSHFy7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDGz/0okUeZw74SVNH9NjDzk+N4ZB+hOfNBfNruhEaCUM2Yei5
	3We0i0q652vMHfGhlmVSbz6nKDQFTXzSUNSbEqFYiq4dr/yDyGvs4AzzvJFpswFyjoV82yn/7R/
	Z32CISQj2+oIVlN9OiCiEADORQyXvUbJeelwvcNRQTwEqxugHuJ5VXixY36zwfPuB4VPNGt0DPk
	4NGekwivEZTzcekORjcbN7mJQUD1OX3Hq15Aj/aXs=
X-Gm-Gg: AZFdTZdJ2Sek+6HdEr88VNMtjUSr+xkpgkGfetqPsdb3bjX+H1sGuIo/PmTbB5nNEW8
	Gpp6OqtAM+jCF92PVBRANVkAws7jVqeGHHyoDsdVmA3yXkfJnVPPOsBvZFrsq52rTHADmhOYCTd
	f+ZVfPcYAfN0eA0NrWk2lGvIgbbudJTYUHFOtjgkSVUShd8ug0wCgy9HSXPm//T7WS7qZK/O8g4
	4UyX8mHeaYf9jkkeTJC/xIxRSDY
X-Received: by 2002:a05:6402:1d4d:b0:6c8:b1b2:d3c2 with SMTP id 4fb4d7f45d1cf-6cb3529514bmr643021a12.20.1797496098762;
        Thu, 17 Dec 2026 00:28:18 -0800 (PST)
X-Received: by 2002:a05:6402:1d4d:b0:6c8:b1b2:d3c2 with SMTP id
 4fb4d7f45d1cf-6cb3529514bmr643001a12.20.1797496098181; Thu, 17 Dec 2026
 00:28:18 -0800 (PST)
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
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 09:28:06 +0100
X-Gm-Features: Aa3M54oTz6UL6t9bEuUsAVa88ZR3hIgWrwQMq_GjlvY87fc7cR1qHRfNRYMqSQ4
Message-ID: <CAEmasaUv48acdmF-HgX5OQ8qrWtKd+MdfUxwq-jtQdYnwDKRqA@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
        kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
        baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
        alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org,
        chengming.zhou@linux.dev, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX22TxUYsqm1dg
 8WuYz0CM2v19zjHhHEP6ckt3hhpX37GnkSYwwpQ+ZqxdgHPbL7HQT2yzb8VpZGMYaVvQQDRaAxI
 7dmVToHW72IlFnIQVfCAkX9KlpwoOV0=
X-Proofpoint-GUID: TzZ-jQsLviMRRzDjm4Es99vHCBSrGEMp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX/qj5EZ3F1u82
 SyfNuqQDoTltqn5VCf4OLHP+xQFivjt4suuDpM16j6YdpTb7laDfOdxGTzrfhnhdgVweQIj+CZX
 BdD2CxYbtmVEdaLPnhkNCATek9zzfQOq7pNUQvpejxd/r6v5NYZQX0sQQzFBQOujhIjmZDkJ6+V
 nNfsKC0cg0IURSSVeAC9OpCd73l/KBTFzJsZHIPLDq5SKfOQBn5BWRdMXVZQQvn3fnK6JPL4+km
 yutd9EGz9zYWuWI/WFPvN4vYOHwaelvNFjIjvV1StlYDsVigUJZqn2JF5SYjoBweZ0pLGWf0XjY
 wdb3V6+0z49V4vt38SACWl8iCrPeHygAi8Zgq+RudQOoS0CbePK+p4NUv5VDPrZOUkaKPWzXx6E
 3ejxJ6hIzYgs17/tiwTqgbbKOjx9TVOGGuMXAlb9GNIES721b3MG+B3ot3FB7Oi397T7M3VDfuU
 uU1I7lykVCmqqySZ8uw==
X-Authority-Analysis: v=2.4 cv=Zox4uN7G c=1 sm=1 tr=0 ts=6b239d24 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=VabnemYjAAAA:8 a=8bdKc0dmBMyd5iKKIYEA:9
 a=QEXdDO2ut3YA:10 a=1oAhN8tkTtOBK6_UvoHx:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: TzZ-jQsLviMRRzDjm4Es99vHCBSrGEMp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01

Hi Usama,

On Wed, Dec 16, 2026 at 9:14=E2=80=AFPM Usama Arif <usama.arif@linux.dev> w=
rote:
>
> >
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
> > > Preferring free clusters spreads long-lived entries across the device,
> > > so the metadata grows with the device size rather than with the amount
> > > of swapped memory.
> > >
> > > On a Meta production host with a 256G swapfile behind zswap, replaying
> > > two hours of swap slot allocations and frees with free-first populates
> > > more than twice as many clusters as nonfull-first, ~180M of extra
> > > metadata, and it is still taking fresh clusters at the end. Left
> > > running, it would populate the whole swapfile, for 640M of swap tables
> > > alone.
> > >
> > > Let's treat zswap like a synchronous device and fill nonfull clusters
> > > first when it is enabled. Discard devices keep spreading their writes.
> > > The cost is that pages zswap still sends to the device, on a rejected
> > > store or on writeback, may merge less well.
> > >
> > > In a VM with a 768M swapfile and a mix of short- and long-lived swap
> > > entries, free-first ends up with all 384 clusters populated; with this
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
> > >         unsigned int order =3D likely(folio) ? folio_order(folio) : 0;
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

Swap was ~26% full on average and ~28% at peak.

>
> I plan to keep free-first while the shrinker is enabled for the next
> revision. In the same VM it is indistinguishable from free-first.
> With the shrinker off and nothing written back, it still keeps the
> populated clusters at the minimum (254 vs 2445 with free-first), at no co=
st.

Ok makes sense!

Thanks,

Alex

>
> >
> >   [1] https://lore.kernel.org/linux-mm/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAw=
mEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
> >
> >   Thanks,
> >
> >   Alex
> >
