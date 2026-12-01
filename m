Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796117351;
	b=yg16xunfDkZeopgAXutFkpyIyqLdd8NJ9zco3wXig/AxV4O0LNe8VaLGE09tQAKM4urU
	 igzrE9OprDNZoaRJuvq7GRY05E3WglkLvi9rU+PnCkgzunnsxlDAJuku1dKA+Ob9Br/pZ
	 SQbxSXsa1VLDc72IeoYeWYjjvJTu8UN20ctJuzMaIHkx4jQrPdKkdlWmZ4fMEwAVi644I
	 xzJbRtxcfGXNniWu9kzYMQWv//4A4IpiZcUhlL8lst0Fupn1rJFtJDR4QBHWV/k6QQkEF
	 Mkkach7IhY0yiD2fEDVruG8x5V3lNAKKffK+xu84XMcJHBR7hwsClOSxygetk8Cqq4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Oz/lLXejdR1XJy3pLSyPTD1mK5g4nyiasgz29VrMRJ4=;
	b=1P06DiqHiGTgm7mUZrFRxOtB1cKyLZhtNiOZWMlrRP0BQrVoeIRbQB9VTyXUcAcYLmp/
	 dDfkzVyXb4G9UfLj3pT/N9ENPNAnNwd2MmWWJwXdIHvKkliiD6JHEwxmeqMsOILUm05MM
	 dkvOt2tRJgLaoH3IKCzxEuC85wReOyaZDr81p83/HsdLSNzSFwqhR5SPNU/BGbFcBP7d1
	 m39ATv+NA5eOw39EgXs6+q9XgElw82MyEBGPLt5ILnnlX3kgYpBB02PgJc3I6XeOEgyRg
	 9GJT1iTSiWOFib5zReSjxPows8/FlV+iIKM3uLSMO70PnVi4s2L33n1ArQF1oi1QvGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eogu5zpr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453F3606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=eogu5zpr
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b904d10882so4760849b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:29:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117350; cv=none;
        d=google.com; s=arc-20260327;
        b=qLATThxe7Ihe1M52gZwUjHypsrtcyVogg8aXvW60diLpHmte0Fg4W9Kc7oy6hGUYNg
         sYlNvuAhtiH6jcyJ57olMBcU9mINwl6/SOuIbPKZAxEAwvdKo64DlyLMatJSn9UJqaPp
         y8VYWM/rWPgmCYuQ6JlWt9Q1jbmMI9r6E6m8XdoKJMR5eu8Z4ue9IgF6b+HbrIwtjIzg
         PMdHFxV+C9/Lfv4yauM/hOia0wiKqUxFMwx2ZE+19rs5zvOul4ZOpptCICa9iZlrupdo
         QENfSX1hMhxiFkcgB64OBb3sZEMY9lehnZLiT1vyum5aJiVxHytc8sG3JU63hrtzkIZH
         zmJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Oz/lLXejdR1XJy3pLSyPTD1mK5g4nyiasgz29VrMRJ4=;
        fh=zP7OJbpNaFI4SWPIpzMvOeEYt1AgQZVjAAzjfl/0XU0=;
        b=P/fKMiYmu99IF9pfz53FTozI8RUi5hr/isXuKumDzPZ67LHQ5lOiWPnrKc/iak6gp7
         ICqLchYq2pqc8TDyLH/kAzdAjx3BPd9eIU2TPt+OgdZNOuewazxlgwKsPcywqWtF8Qu2
         8H6wdS0a0NJA1pGmw7O1XGnVp6oZykpN6+fBxMOWPmH5KSZ2YUDofA/GWBPxe7fc/r63
         bhE72TPmHhfIrT9NcKlAmyQGVn/ikxhZYiknRTeXUU4OUyYVNwLIhkkdEP0pt1lknto4
         MUnytz3qIjNgrtBhmDZywKMMMF5IbLLa1PPhdF6MAoqmeOyGrJXnPwmziAPHF/ylpGzx
         RG+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796117350; x=1796722150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oz/lLXejdR1XJy3pLSyPTD1mK5g4nyiasgz29VrMRJ4=;
        b=eogu5zprVouPqYNeyFkdcghcsGCQkoWaC2FyYu+/E5sxEfaBNOmQDY6wjNCM0wqziS
         7RXP9fEnRYOKukU4GNJgYiqh2cxU8XIFN9h48xDzuSyFCNg/nQIwU254idm6lDKw6Nef
         BhMVB/nq9HBcSidONj7pk7N5VAPRbChgOwASw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117350; x=1796722150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oz/lLXejdR1XJy3pLSyPTD1mK5g4nyiasgz29VrMRJ4=;
        b=HB5AO9AUXruI/mGkujGKfvNIOLXW4oLpEEbFJytyUoQ0vpievg2litDtXuFz5HojoE
         9l+4hYbSRa9GHxmOCZ0ppdGq49ZJwrVwHkktG7wRl63V69tpV9Q38qiTu2F8wYmhqn/w
         KNZElMGrN8FNHq/NQur5tNM+C6rumcbP9Wr2GsCGbP4tyqvt+0OppuHmRmMfRjwwyDL5
         emcU/8QTR/f8hJGOqgUUg8V81KMJJRBExxq9xQmpXfjS3bv0U01/I0OxZ2BXXNbVN5Lo
         sKIrNnEkksWBx+xbCPYxkKWEu8uU/6vtcoE+eQU5jtKgn/vrOzTHSi1sgnK1J/6PQiVf
         eC+g==
X-Forwarded-Encrypted: i=1; AL+hErGO5TaQRoBS8lfJG23/maTqBUpl9laPyT4LaZsWU+hMmwkPppCh+Czv/vL5KDMqGHypEGjiNU9A4EfIW4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wWeYnW3c8dPDZmJMYT3nJ1Ns0/WfdF76DyqYzzAML/X/g5cdX
	c13Sd1hKls/bnu2YtLDTIcrneqrpv51ULckE/GIEKKC5pxiioHVqWRcFqTXyO4iqW9gmA0BTRiu
	e0/qfKk7mfs6ntTKhJGA92yea+bLlnABSx48rUukF
X-Gm-Gg: AZFdTZfZH9QOBq3or3FqFC1HPqoCThuWuuj5l3i3dly0kI5znpqZn4HXPbRdlQCUpp1
	wqhTTdB53H5TL13uwQJo6p/4PuhbfJnKcH1TF8k7erM13e5xinfcvYzzICvFLxoJZGgWiqiRnHI
	o7APNpDaNrJQHdRmXww0uONdEJ7tth7i1WP7v1j8voko65tyXBvFim3ECfXCnWqu7dE1w3KYnou
	IcDSBqbIfgQILynbu2LXmTMAU+CbmAaG0mRl2Ku0bvBL3uQB3Ehvdl48XRdF1u7+wNctMT2Lve9
	/eoLpSxPzuxV2ODcEEpbw67JVUr/kDNNbN1tSULoKKfZVBfylOcT5a2fDSL98+rKas0tfiCGrB9
	g4V8BTQ6ZQipq20/yzt5+fklA2IJpRUF8zSl8FhNqv3TuReV4sFGfl6iTgOpuvzDVH/D0Th/A88
	nMTdP2spzJdsgb/gapdcxbGLYE4zLMbgXt4JI4THeTzDy6+gCpoK5znbXASKTC/9PM5L4m9wEQO
	4l2uRjczQ==
X-Received: by 2002:a05:6a00:94fb:b0:891:3049:8ef8 with SMTP id
 d2e1a72fcca58-8c87d5169c8mr33130877b3a.47.1796117350420; Tue, 01 Dec 2026
 01:29:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124040208.13282-1-ljp1205831794@gmail.com>
 <7ecbb59e-d985-4b75-9240-ce83bcd87175@redhat.com> <143b8cc0-44c4-4a93-b936-a66677c1a0bd@gmail.com>
In-Reply-To: <143b8cc0-44c4-4a93-b936-a66677c1a0bd@gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 1 Dec 2026 04:28:58 -0500
X-Gm-Features: Aa3M54rpBp-oz0xUmvSGn93vu6UIl5Rjmdn4wIi27hFhPsZp5Sd4msNUm7PRNUA
Message-ID: <CAM0EoM=HCGh-ePzG2V7RSwbh7v69zzVh+0qf+O6K0HHw+qefaQ@mail.gmail.com>
Subject: Re: [PATCH v2 net] net/sched: sch_qfq: bound backward slot rotation
To: Lin Jiapeng <ljp1205831794@gmail.com>
Cc: Paolo Abeni <pabeni@redhat.com>, jiri@resnulli.us, netdev@vger.kernel.org, 
	Lin Jiapeng <jiapenglin@tencent.com>, TencentOS Corvus AI <corvus@tencent.com>, kuba@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, paolo.valente@unimore.it, 
	linux-kernel@vger.kernel.org, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:22=E2=80=AFAM Lin Jiapeng <ljp1205831794@gmail.com=
> wrote:
>
>
>
> On 2026-12-01 1:22 a.m., Paolo Abeni wrote:
> > On 11/24/26 05:01, Lin Jiapeng wrote:
> >> From: Lin Jiapeng <jiapenglin@tencent.com>
> >>
> >> QFQ+ keeps aggregates in timestamp-ordered slots and rotates the
> >> occupied-slot bitmap when a group's start time decreases, avoiding the
> >> need to move the aggregates themselves. Insertions are capped so that
> >> occupied slots leave room for a later backward adjustment.
> >>
> >> A stale aggregate can make the decrease larger than the slots can
> >> represent. Rotation can then drop occupied bits or alias distinct logi=
cal
> >> slots onto one physical hlist, and a later removal can clear bits in t=
he
> >> following slot-list pointers or leave stale bits. KASAN reports a
> >> slab-use-after-free read of size 8 in qfq_choose_next_agg+0xd04/0xd90 =
by
> >> task repro/92 after the corrupted group is selected, followed by a pan=
ic.
> >>
> >> Limit backward rotation using the highest occupied bit so every occupi=
ed
> >> offset remains below QFQ_MAX_SLOTS. If the decrease exceeds that limit=
,
> >> move the activating aggregate's S/F and rounded start time forward by =
the
> >> same slot-aligned delta before rotating. This preserves its service
> >> interval and the logical-to-physical slot mapping, including repeated
> >> rotations, while leaving representable rotations unchanged.
> >>
> >> Fixes: 462dbc9101ac ("pkt_sched: QFQ Plus: fair-queueing service at
> >> DRR cost")
> >> Reported-by: TencentOS Corvus AI <corvus@tencent.com>
> >> Link: https://lore.kernel.org/all/20261116121710.77403-1-
> >> ljp1205831794@gmail.com/
> >> Signed-off-by: Lin Jiapeng <jiapenglin@tencent.com>
> > @Jamal: could you please have a look?
> >
> > It's totally unclear to me how the aggregates become state and if
> > the issue could/should be addressed flushing such stale entries
> > earlier.
> >
> > /P
>
> Sorry for the unclear description. By "stale" I meant old timestamps on
> live objects, not dead aggregates that should have been removed.
>
> The PoC works as follows:
>
> 1. Group D remains unserviced while q->V advances, so D->F stays old.
> 2. Aggregate A is reactivated in nonempty group g, and
>     qfq_update_start() assigns the old D->F to A->S.
> 3. This causes a large backward rotation of g's slot bitmap.
> 4. A subsequent class change removes aggregate B, whose rotated offset
>     is now beyond the 64-bit bitmap.
>
> For example:
>
>    old D->F =3D 8, g->S =3D 55, B->S =3D 83
>
>    A->S =3D D->F
>         |
>         v
>    rotate g by 55 - 8 =3D 47 slots
>         |
>         v
>    remove B: offset =3D 83 - 8 =3D 75
>         |
>         v
>    __clear_bit(75, &g->full_slots)
>         |
>         +--> bit 75 is outside bits 0..63
>              and overwrites g->slots[].first
>
> All involved aggregates and groups are still live. A still owns a class,
> and D is a valid ER group, so flushing them earlier would remove valid
> scheduling state rather than clean up stale entries.
>
> The PoC uses only packet sends and class changes; no race is required.

I will let Paolo decide if he wants to take this as is - but you
should always describe how to reproduce in the commit.
Here's the order i use in the commits:
1) How the issue was found
2) What the issue is (include KASAN etc)
3) what the fix is
4) Conditions to recreate

cheers,
jamal
