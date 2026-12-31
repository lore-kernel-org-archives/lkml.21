Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798736133;
	b=WxO5SfrjLvgQFC/IYzJ8fC5C+8l8E2mcL2pFS40HHXHUFREyG6N0N5VaLWm0Muk3FXLO
	 eyfUZCYtbgF4I7KfjptbBV9A/rTbUbxDdHsoWgLqgZLbU41BVzvcS75Rh21pW3q+e6ZdT
	 uVlux0EZVKm4YSQ+aCzCC5axPR/0BIeG75KHOAF7XGR6CZ/v9Lw9InxsurLilc2po+tOS
	 Lp51Tq/x8KXMCJxtGJnIPvZIK2A+29BeGSGh+w0lv/vna/pZCHI4Gb3Wrk6ItDeYdFcHy
	 sFe8b4R9U39T1GVtDhY9gc+Epuy7BPvQiUqu8FBgP6Fs/aff4cRJgxwdr1b5yrJixGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798736133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
	b=13o4/gZQ5wyaBBWUu9Na9UPlKilkkuUJB+Ss4MEoCjfe+t4PPxah7Jb/9QzdjmYGRnP3
	 1pIgEawpRtSKK50fuRABYyMxY7g3EtnRvlX/njhUHm/OGqajw9cV2unqcHS0l7Aiib8kG
	 Ssf40DW/bhRA/VWM2P18VWOSB3wBoB4CRIGQyrhvYyDdRkT76+sWL7/XpaN1ZV1EhsTAe
	 iCkbBBf7qvs7I7aRq3wnT/82djZy3pqx2lEPfwHQl87fFyP+3z2nTQwJtoyyEl2FrbVY+
	 1l25tZfwUG79S8JtUh0PKWqtW6QB8+SsqxkjzpsaHBW+wibOgQuMWDNy0QAYdRvoiHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=drpetric.com;
	spf=pass smtp.mailfrom=petric.cc;
	dkim=pass header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=Mqn+ZoTa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784B4606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=drpetric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petric.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=Mqn+ZoTa
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68264140deeso3121146d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:55:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798736132; cv=none;
        d=google.com; s=arc-20260327;
        b=X/QGAwiEbmIV0QXoC1E82yfD9F4riyAwPb6lpI2MkqKdNhlRrhOYwZpBVicgYc9/q6
         5c7FVFjKQhBVdkVuLf0aY3kYRlY9nSsDie6wfuzqopGbSmbpT0aLUHxVBg4jT+QNV7jv
         aSClnu6ihty1hQO8jEeJKZGG/eRSGfiyV65iZllZv5vsIMlAFIR0kbJlBssGCBqV/UGt
         X8qG9FFx54mZWhtiM2zgtcRV4igVzfDe/xwVoQHyLw66JTbbJtb7lzypvs+zS8kdJs4D
         JxgiBQv3P0wShNZz5HkbPRlVDWUdRCnu2CYWG1ZGANvH40sKVG9hvVODGZN9cXyv+uW+
         5Kmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        fh=PB7/r5IO+HUuZdQwrT0Uz7wSF2kWfDCocJpHcSpbAPg=;
        b=js1cXmXzrLjf3panclQ89jZuN9zUGWQerRRiGjq4C2EwHQFUMKQOl6D3PpDiLLYeZ3
         Cs/8W4nZqjOfIKxV/GEX4B1JVDZb+r2wP/6CzRD03EHHSPZGv5aKD3/IitSkFsIIiyRa
         V5hZu9lGEzFukuUCFZhzVu8CC5jZnZQueh6m906pSjpdU5Qo4hvDKoMm6i0NNS16oNLA
         WIT04gve1DGbRwaPTg+MUNNU6+zW15abt9THUQ5Ggl+7h5n5Fb7vccQ+Z55MeMpU3q+o
         1mSrC1LZ18+uYaxv7/rliMt4gs/0WAWZgoK14xvYoDlpF7NkHINTq5o4uu7MV4jN4b97
         4hXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=drpetric.com; s=google; t=1798736132; x=1799340932; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        b=Mqn+ZoTaLbJ13E+T+cl7Y1q+Zg4UGLZ6qd2CJhpK0s9lxRJs1W7fRiiz6Da4F14v70
         dUkxoFdcxkruAWESVEp7PxTYnww0YpvD0/unc1bGTm9e3ToWZd9t64oQoqJXib13KpaY
         e74ou6Oh4clLgyX2LOgKuwGWZaZjepzK2m9zoIsBHEz1LpdZ5R6oItuvjHA3YXZvJzt+
         aBxjD4ZjcYte4N7ImLGTTtUaLPKu6s9zvrMPGJamFIv+zXkP7DXUpFGthL1jA090B353
         aWUmlebtw6SLduwkhf/4Be3YvxReNhYARMi4haEpsuZm06gPC/pREk8S0ic5Eo0SNh/i
         j7ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798736132; x=1799340932;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nzSsgIWGGsw0Sze5mIhDzH3NRy5HKhkQAikNYkgPovA=;
        b=vPQUcf71L5CgBOBPYYZrpGLb4WsFaX/s4h3xJJl0LQPFkB3+1MAHCUfOiYjE7zx7Ym
         w0+vQANNf9qe+0f0liGmy/6oUSx8+nwWr1QriSZK6MAgZ9tiWzOIEKzvLpZNmzWoq4DR
         VnaYzDnkgfXXdPVPhh6HDsaAJDEZjI8RW0fLIB9FvnHx661KvDQFXGFrKvk/J4zJ8uqX
         d9c9iVPvj6akFXGHBgCOGD30G/gpGLx9Gua8pSvTCFw0Fq6X6beQbedyv3ghD/G6XMfL
         A1B5ZNOz7DzZvSyISFxxld4jclcD9UYPSUq6zXc5xnZauRsc02aLaqRVcKmP4C0QTwug
         mFMQ==
X-Forwarded-Encrypted: i=1; AL+hErFtmgRaMPFJR/p+6PL+/tr5moc3E5Dy4/2EOAIuOyjHZTK8tRLQquZ/NXvMt1PIv7uUYjL3UKAUvt/RPhw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg9vbywOCN0ze5TmyjtzCGVRsUCPTA1CY5Fdrfemla0Z2FrW1P
	rrbxSgW5pMoCtnXKHV5EYPrJUukIQnoW45eGOh2JlozaaklCCbE5FASAB1PQU+rCkKG97HRaeEg
	9rlYetT4n/cfcXZySLKzQt/yZ6NdYON5HF0Wuhf3b8g==
X-Gm-Gg: AZFdTZfiwkR+qNCn7z9nnnNV6re/EQxrHxBZtuBvuioOikDt+xrakOXr2BQiendDswQ
	boguHZ2hqDQqMMetO3eO5RpNNmZKgOWWBnmMnpJiZFzKGa5mdrJsQuU4LmrToPqnmiIMaTv1wsm
	Bl/b8zRhm/5xBqRdynkdi2Y4pGQ5JpvChM7ezSy3AF1xlH7ynPWQIn3qLTRLbcZsk1+WpPoxSlc
	K6ny2aH4JrvR8JAQAFy0SlQPhYHTsBi05sRiYNUZX8qJb8tke1tQ317GTV5JBVukYsRkzeP6d90
	4iZ7IOSBQqlO8DWEhYCLqYMQFbY0neWTkOrgIa+d7xlEHDeMOQshNeobgv1GKnwyuibW7UuFVGE
	93gNPc3QD8m8J9tzIdi+sO5CLPvxXNXO4IKuD+KCa++ut4BaErXc9wSEt60bdNo7kPC8bQTW4q7
	PwGek664DpdAFGCtFUzccyXBhrXLiohBvvecDUlQrhNEOq9J2s8qFYIorZ6JFcXyBbSRiiJEQ/e
	X9XpJEXRhrXVuMx9WTGThuJIPwbhO+v9ZpWfMS6mz/B3PhxD717qRB1bplT2/QmJ67j4LpHurN2
	H1YwerknHY/3O2CpRzZ4Oh+qiGUJbHYlvFyUsj6bPwzJW/60BHTVSSSTjVkVL9UX9vmVPibqtmE
	=
X-Received: by 2002:a05:690e:400e:b0:682:f9d:4549 with SMTP id
 956f58d0204a3-6820f9d54c2mr8143490d50.6.1798736132411; Thu, 31 Dec 2026
 08:55:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
 <20261231103156.2993071-1-sunjunchao@bytedance.com> <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
In-Reply-To: <31c145fd-3594-4f67-8592-b43ae75ea8c4@gmail.com>
From: Vlad Petric <vlad@drpetric.com>
Date: Thu, 31 Dec 2026 11:55:21 -0500
X-Gm-Features: Aa3M54q2MlWDqnfrqpVlJeh1H9Xk9mvdoAZpniWREV1f5NAvqHA7FkIoktI6Dbs
Message-ID: <CAJuH0wC_RM5RYb3VR63RDk7p-U-UHPeS2q7uwhtYxNdW4rzD+Q@mail.gmail.com>
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10,
 delalloc + dioread_nolock)
To: Zhang Yi <yizhang089@gmail.com>
Cc: Julian Sun <sunjunchao@bytedance.com>, vlad@drpetric.com, linux-ext4@vger.kernel.org, 
	tytso@mit.edu, jack@suse.cz, libaokun@linux.alibaba.com, yi.zhang@huawei.com, 
	ojaswin@linux.ibm.com, linux-kernel@vger.kernel.org, 
	Zhang Yi <yi.zhang@huaweicloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yi,

Thanks for the explanation! If I understand correctly, you and Ojaswin have
this covered, so I'll leave it with you.

In case it's useful, I ran my script on 7.4 with Ojaswin's v3: there are no
more silent zeros, but syncfs() still fails with ENOSPC conversion errors i=
n
the log (your issue 2). With Julian's patch 2 on top, it's clean.

I'm happy to test the next version. And thanks to Julian for the quick
patches!

Happy new year as well :-)

Vlad

On Thu, Dec 31, 2026 at 11:19=E2=80=AFAM Zhang Yi <yizhang089@gmail.com> wr=
ote:
>
> On 12/31/2026 6:31 PM, Julian Sun wrote:
> > Hi Vlad,
> >
> > Thanks for the clear report and reproducer.
> >
> > I reproduced this on v7.4-rc7 and traced it to two issues:
> > 1. ext4_convert_unwritten_extents_endio() falls back to zeroing
> >     surrounding blocks on split failure, silently overwriting live data
> >     written by an adjacent io_end and marking the whole extent written.
> > 2. Uncommitted freed blocks (s_mb_free_pending) are counted in
> >     s_freeclusters_counter immediately, allowing regular data and
> >     non-reserved allocations to drain the buddy bitmaps below
> >     s_resv_clusters and trigger transient -ENOSPC during end-IO extent
> >     splits.
> >
> > I just sent a 2-patch series to fix both issues:
> >    https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunch=
ao@bytedance.com/
> >
> > With both patches applied, your reproducer passes 25/25 rounds cleanly
> > with no dmesg errors. Please feel free to test if you have a chance.
> >
>
> Hi Vlad and Julian=EF=BC=8C
>
> Thanks for your reports and fixes.
>
> AFAIK, there have been quite a few regression reports on this issue [1].
> The problem was mainly introduced by ea96cb5c4ae3 ("ext4: don't split
> extent before submitting I/O"), specifically:
>
> Issue 1 (i.e. the one you hit here): After ea96cb5c4ae3, when splitting
> an extent at endio fails due to insufficient space, zeroing out the
> extent corrupts other I/O within the same unwritten extent range,
> causing data loss.
>
> Ojaswin is trying to address Issue 1 by marking in-flight I/O ranges, so
> that when endio hits ENOSPC, zeroing is avoided for unwritten extents
> that still have in-flight I/O [2].
>
> Once Ojaswin's fixes are merged, the probability of endio
> unwritten-conversion failure due to ENOSPC will increase (Issue 2), and
> this also exposes two other problems. Issue 3: It widens a pre-existing
> problem, an inconsistency between the buffer_head and the extent status
> after conversion failure during endio, causing subsequent writes to
> succeed but the data still not to be persisted. Issue 4: exceeding the
> quota hard limit also increases the probability of endio
> unwritten-conversion failure.
>
> I am currently working on Issues 2, by adding ENOSPC retry and by
> deducting pending space when calculating free space, so that the space
> reserved for metadata is not exhausted by normal allocations.
>
> Ojaswin is also working on Issue 4 by allocating extent-split metadata
> in nofail mode.
>
> As for Issue 3, it is relatively independent. Yuxiang recently posted a
> fix patch to the mailing list, which is still under review [3].
>
> Please see the following discussions and patch sets for details:
>
> [1]
> https://lore.kernel.org/linux-ext4/d400205a-0d3d-4ec3-a916-6c0a085841b4@l=
inux.dev/
>
> https://lore.kernel.org/linux-ext4/20261230143000.417029-1-kurath0307@icl=
oud.com/
>      https://lore.kernel.org/linux-ext4/20261225213152.13218-1-haru@ten.j=
p/
> [2]
> https://lore.kernel.org/linux-ext4/20261220-ext4-endio-zero-bug-v3-0-4c55=
cd5fb5ae@linux.ibm.com/
> [3]
> https://lore.kernel.org/linux-ext4/20261230064411.4064260-1-kurath0307@ic=
loud.com/
>
> Thanks,
> Yi.
>
>
>
