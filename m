Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752702;
	b=kJBMEeftwK8oJNHhQ35vwNgkyOHYh69y2mxBqGxs072COEUU2uNdjrgygKvPgRl0ToD0
	 oDwFY3hhQxQE0PexS/t1RPSehTgoCEu6T+J/pECD8uDIFlMcvsGXlJaZV2vgeQZywjx7k
	 3jlwMyeXfr8RnwrqUZldGXTaPK06LWjkUr5h3u8DoF9YFRivKKixMmGgSY1fYoFoRTlJz
	 RTUAk/ReOHxD4y0Uja8LceJaLIg7FLhsZxu9i9UmxZhaR4K28fLcouOx0OZed5cvUBBEj
	 389bk5vBYDoNRXS8QF1RxunktUf0Dl4D02ZNzXGnUIaX7gqOae3NgEkC1rFQxCH+uzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
	b=i9fEsZveGWiJODNVZQUOdt9BOcH8d3NFOC4cE6PehjEbiX6/UMTPbhnAgnQCXed3kagn
	 BXC4YWMaq/zlQaK4EbjiVDVixk33ql6Jm2//IvKKwYUYUsCj6LFwZ+PQmhxlj5UcIMsD/
	 PY9RKQZ08WjPi1q19sShKa2+yiXPeO7kCBZJWsfSYhZt4D4Lh7ShBNS5n7jRUp2xVgO4I
	 k9NGpMmSo5r4ZVKyGjhWry6IIIdG3iaUvXB/2wN09IIejqXVybWeRA8E3k3wJkY7zrY8V
	 oCNCgk3O/9ya2LP2ejUWhD6t7ed+2RgQwsIS5r8FviZqq23h30iHAVYeDF3/hvlc9KA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpJyNYpS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14787606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14787606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpJyNYpS
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo73170f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:58:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752700; cv=none;
        d=google.com; s=arc-20260327;
        b=m2ilyUJIfLnIty01jXlDVXw4zQdSbkVpfPLiljo7p3DeLSS7/yzKPGiJmehoPf8TPt
         gz0YQqBQmIFYSDVs1ZjxZDoDvxtWc2z87qV68ag9D7nvIu8QEHturwJ7yTOwoCaCU8eR
         +s/jRha/GPgHLCMbHIM2tpMqhdQcvyd3N7wH5RtGlDMKWqYe9M63OsEApk2yQ2xazq1c
         WeP5uZvs4hnWn1AXtl36rqtPrXiaSd8FDsoxA6JIfABB4/lpIdu9G2YXW3Lg0PXpyMrN
         cRSeMjkcSfjKBDYMPaEFueF2iChmuhyBdb8bGZbuXncGHpAMEddVr7pwk1SZzlggDfop
         OJLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        fh=724VXAxX7B3M0v99uSKO65GjHQAY3EsrmAg/NdTAa2U=;
        b=SB0Pvn86hdD+EfAG86uc1XMK7wjp/G2HmzXG8geChQ6Lu9m0XMr/lbkDyNr28PPdfN
         rujaboWwlKHevHoFUpwX72EVrVisS8LOGyJgpsUGWHIXShip93YV87UP7BPKs2FXGHlV
         AWKjk2twxE0XrrpGByOgWTK6G19074dgSweED1oAU1vrk3OgHRrnvyU6mq1ITQ2n1mcS
         QNV2Aj6L37mdkcctFjSNOxEKQ7+TnvaMZ692sDHoJ2IVtd+4f/FEFzc2KM/jHdV25Wjf
         sN4ihycR7XPybrmFFb7b9jFb+O5UUxMYfAY3Hi3y3F0oKjmkQ0QsRsYkQBXz44D4hUYT
         k2nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752700; x=1797357500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        b=VpJyNYpSN3fDKqxyGBVngSMcjjQMggQqgv4whuNUklja7EfCfr74o2bpdGRUDxLBQ6
         MSOSX+79Gk2lnVTm+sA5kwoOCdhYs6dCLLOQlaCUyJgdo0NZ6Z4S7EfJW1GeLKe3SZz5
         n0nPLO1oXva1dfqwoVfVc+4nHLZLFiQvtknUlbPgYC5FDndmsnDL1YZ1svsZYt+Nc+2i
         0isy/aa1MrkIseqp+tJ1nlHZ0QKZ+vyvskRjNXFYGYLln88jkquWXRgpyG7sbD4K9Caj
         GAUUsv8s/Rnjhxu2tlnyHvoo/8tPgYAzETAzsEFYByoRHfM8mHgKpcH4YcJPwOMBeA8l
         dM9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752700; x=1797357500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+2cgl0yjYnqmHP4EZ0c5UOhhALmiKtcZ9IckLRnFXU=;
        b=gOEQLHrSoizUjzYkmYCoLgRYX6TkzrA+n2WrxiyKRvczq18NIcUM2KRN9KwOmDy8/I
         rybGGMo19GmG2DyX3kpiWrwnPxW2CZ5lXs88nMmvPOyMpfb5Mv/25cXxh0y5rGPzn8Mj
         PMn68Wf185T9r7LjyeiKrMLrUkuaOrkNlrNFfW6bvSK1/FU7pjoX2vzMaeJ3I7EMvRLh
         Jtz+FgSphtPGIWapUut9p6SSgu9xGynvwPvHNq1k351Oy+YcGjdWYCsDrW3/2FMtNJpH
         Y47enW+9mjHJJRA+eq2vI1AaABCkBLLfseFtwoel4xxTeQOyXpaBEgexIj+EGH6/hMP2
         BepA==
X-Forwarded-Encrypted: i=1; AL+hErEtmyyPpbw7zOOV90K+5/DetaI6BaZql1urGn2RCe3t0u7n5ETtoRQ00t4Xg9cd8kjcYiKbbMPXkb4u6mY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJW2+A3pSZrgCBffcf0kGjsPN49kB/jP99gxXSe5O1u62V5QMT
	RbZN6TmyBKdn4OrBNj50ZAucrG0JImKfvlKrcjgaSOiOHIYuqRUjcuWdmRZUHviky7TyRC1Ss32
	RkDvC4Dc3u0synof6IJSV4orxoG6qM5o=
X-Gm-Gg: AZFdTZc+kDjPVj6N/Jt/AwYlgY2iG6BCF7uGIcXnQ7MbSNB6GN3bNLOsjdV5XY8wtAN
	4GBAad+1A67jqRh1NfrUXIWLEsqJJn6LSV8On4o6dqc0qsil0ampXsgR5AeBtnR8L0oWxnnWxF7
	w8s0wy+H79ZwfBb2tVa8iuIvhh72H4ppCZzRdLcxz08H7zTGFvtGVwPGaQoOhYeALmGACPiqNo+
	/7tsSkAYfbecs3xyby+Q0emICAylIQ4Vql3/fIy27Fqgch34eKNFVO365iminOh/xOrpGLeKpaC
	n3vfVPA1BhxrPBPxTKxY1xLCDkbejevlOGkgo8Aj5RMmVdmO34pbUv8C3FJ9Kn7y33a2ocyFmCb
	mWDNcFnBuxarldws2QkEMICKXGk8ae+u5VfpB5cbtp9k2EYHnYN3RBJP/7YIrucbnjBq1RlnaVQ
	lCSCebRvQCVFrnpuiowcQYnV2R3Yffmm1w7dzh/zx3IdgRpSxdPs3a5IiZShqEwB5HazhB51JN6
	A==
X-Received: by 2002:a05:6000:4a16:b0:4cd:bca9:56d7 with SMTP id
 ffacd0b85a97d-4e048f421b0mr165049f8f.22.1796752700192; Tue, 08 Dec 2026
 09:58:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
 <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com> <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
In-Reply-To: <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 00:58:08 +0700
X-Gm-Features: Aa3M54rJCNn7fMQFtBtelB_Z5a1UFf-0n-I-ztoq0XlNgJzr87f4xLhgiPtfKkI
Message-ID: <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, baoquan.he@linux.dev, baohua@kernel.org, 
	youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, yosry@kernel.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:54=E2=80=AFPM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 08/12/2026 02:13, Nhat Pham wrote:
> > On Tue, Dec 8, 2026 at 5:04=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> >>
> >> On Tue, Dec 8, 2026 at 4:07=E2=80=AFAM Usama Arif <usama.arif@linux.de=
v> wrote:
> >>>
> >>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> >>> synchronous devices") made the allocator take free clusters before
> >>> nonfull ones on non-synchronous devices, so that the slots of a recla=
im
> >>> batch are contiguous and their writes can be merged.
> >>>
> >>> With zswap, swapout normally doesn't write to the device, so there is
> >>> nothing to merge. But slots still pin metadata: a cluster keeps its
> >>> swap and memcg tables until all 512 of its slots are free, and the
> >>> zswap xarray needs a node for every 64-slot range with an entry.
> >>> Preferring free clusters spreads long-lived entries across the device=
,
> >>> so the metadata grows with the device size rather than with the amoun=
t
> >>> of swapped memory.
> >>>
> >>> On a Meta production host with a 256G swapfile behind zswap, replayin=
g
> >>> two hours of swap slot allocations and frees with free-first populate=
s
> >>> more than twice as many clusters as nonfull-first, ~180M of extra
> >>> metadata, and it is still taking fresh clusters at the end. Left
> >>> running, it would populate the whole swapfile, for 640M of swap table=
s
> >>> alone.
> >>>
> >>> Let's treat zswap like a synchronous device and fill nonfull clusters
> >>> first when it is enabled. Discard devices keep spreading their writes=
.
> >>> The cost is that pages zswap still sends to the device, on a rejected
> >>> store or on writeback, may merge less well.
> >>
> >> Guess who predicted we would need this? ;)
> >>
> >> https://lore.kernel.org/all/CAKEwX=3DML2oK4+8aaz89GFNgq=3DAwmEdXusG_Et=
kDNY8cbLbGtAw@mail.gmail.com/
> >>
> >>>
> >>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> >>> entries, free-first ends up with all 384 clusters populated; with thi=
s
> >>> patch, 129 are, against the 122 needed.
> >>>
> >>> zswap_is_enabled() can change at runtime, so evaluate the policy once
> >>> per allocation attempt. Otherwise, a toggle between the two checks in
> >>> cluster_alloc_swap_entry() could skip the free list entirely.
> >>> ---
> >>>  mm/swapfile.c | 21 +++++++++++++++------
> >>>  1 file changed, 15 insertions(+), 6 deletions(-)
> >>
> >> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
> >
> > Aaaactuallly, on second thought.
> >
> > Say we have a system where some tenants use disk swap and some tenants
> > use zswap, relying on cgroup control to select the backend (so
> > zswap_is_enabled() =3D=3D true).
> >
> > Would we disable Alex's optimization for the disk swap tenants? Do we w=
ant that?
>
>
> They would lose it, yes. I looked at a per-cgroup check, but I don't
> think it buys the disk tenants much.
>
> The policy only matters when a CPU picks its next cluster, and that
> cluster is then shared by every cgroup reclaiming on that CPU. With
> both kinds of tenants active, a disk tenant's batch still lands in
> whatever cluster the last zswap tenant picked, holes and all, and the
> zswap tenants' long-lived entries still strand the free clusters the
> disk tenants took. A folio-based check makes the outcome depend on who
> happened to need the next cluster, and adds a memcg hierarchy walk to
> the allocator for that which I have seen to be costly in other places.

Hmmm I would think there is some degree of per-reclaim-batch (which
will belongs to the same cgroup, i.e same swap backend)
CPU-stickiness, no? Otherwise Alex's optimization wouldn't work in the
first place...


>
> The disk tenants also don't end up worse off than before: from
> 9a42aed48421 until Alex's fix, every device without discard was
> nonfull-first, so on these systems this keeps what 6.18-7.3 did.

Yeah it's no worse off than before Alex's fix. Would be nice if we can
get best of both worlds though :)

>
> >
> > I wonder if it's worth it to do a per-cgroup check here? We already
> > passed the folio to cluster_alloc_swap_entry(), so we might be able to
> > do some best-effort check here?
> >
> > (This is indeed getting really annoying to fix without vswap lol).
>
> The mixed case is what vswap fixes properly, since zswap entries would
> no longer take physical slots at all. It is the proper fix for this
> problem and I feel something we really need for swap overall.

Yeah no arguments from my end :) The core of the issues is really just
the weird coupling of backends which have completely different optimal
allocation strategies. Vswap (assuming we set it up right) just solves
it at the root of the problem...
