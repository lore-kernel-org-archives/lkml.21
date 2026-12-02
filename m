Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796205431;
	b=jLxFbNufoD3CpCdOnSKd2m4hSsR2XA24n25b2s549KWrQVpSpK76VTIs9BeLWuC3Ou+Z
	 5+gStutn1ze0DOQcC4DXqL3KK60FtmyEtY2uF2zF6iZ63xUQfTeIoIOiMYQVW8qnruHje
	 lld0BWzzghf8ywpFGuOtyjEAPpJOy+fXcOsKVb5BFqbjzfzOaT/ohzvgigP9nFqRz0nmX
	 nm4JRgFeotYrvd2tGbjKZzCk//6O5vAnZV0HTDO/jOFDoM7dF/GPwH0+wzr9nLZuRH/iV
	 PoFTsjjMv/0jkQMFj+U43YTGnpCbRUbKn9qYzn4i2BSFN1krQmJQLDwytp+tq4o+oqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=xnv2Hysu474Wmxnj8qNsBDq6g+l8xS+GTIpVNs94tSs=;
	b=ssI0I0+/Fy2KkcA7ADY3oJGc7Tvjiv8yH/xA90oXQboFZQxTQRSFfVS7LvcFgHE8Aj6D
	 j0WQQTApvflxdahdZ5jiqD7q7yWO6ro5/vbkYT6LClS16Zv2GOZYUeC2mE81eQISCN8bJ
	 hi6/iS2R9aYis0siW/tjo/m3UPwM3Hmg9Myaep2S2lz4zvA77v/9kww0YEKlI7yeRcy0a
	 jfeHEua/CjP8Q0oP/K6tLrcEiuHQmkDgyxeHt4kYXehrOMP6f3OM8/8kdT4P6IKQwm9VS
	 Y2/u9LiNFpvf8WpAzZJp51ITungWUMu6L0NtejaPDqHyDKQY6vAy/3sAKBzoC6tUcZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LOCIxOYz;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5037C606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5037C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=LOCIxOYz
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26oWxi1420499
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:57:10 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=xnv2Hysu474Wmxnj8qNsBDq6g+l8xS+GTIpVN
	s94tSs=; b=LOCIxOYzTeZh08PjA3vBvocs69bN4A6nk34Qn4PY1YnGpORY01xce
	O08UrJBtjIirJwJoFnXCzesickfG1nuOfT64YgJoJG4SXqKfyTiMLDDlKol+hB3q
	M+IYvunD0lSWZb//+3Z4J/WmvQkMCLlXRltfau0R9+LMRpKaxpaCXx0eNcig21do
	sTyZ+wX1hbFh7PkaJJwnUq503QwyAEZ2s6xkdYqn/imlnGjr8nBeaCe4kEqRbQhK
	0gcIirEJjda+gNglqEj8U7egGf51mwC/de4IoGZYze2Ts75BdMChKMEZXzmlpSC0
	XDKh9IGmKtG2AlMLvkue0XIAS+vq4lRjA==
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja37ywmyn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:57:10 -0800 (PST)
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso98714115e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:57:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205429; cv=none;
        d=google.com; s=arc-20260327;
        b=ejCM04vr/mO9M2nXfMpeo55q2b4HPeDVvBRaRvl/AzXe5lLatj19aoviepycaxA2RK
         naaH6+I7P8ESunQzqbsBHcF6lsvDBZQWAv27tGY2PgzuEUx1xOUA2u3H1JDRTQ0rOB59
         /Dnu5JBbeJZQwXtyvvGOe+fxPhAlpozPnbaR72VfBO5GYNCO0+w96cLaR//02UMbNII2
         hZqpazJdsf9DtTF6g74Xj2XikuAfZTEpG72mQhmKlHCzWKjibrF9M7tQpr+hfCtFf3oM
         BnbaR/6Nxgz6dBjWLrxsDjaoDMlv674FRqneTJMq+ouSJyK2NMb4RQqqENTqAOTG545s
         LP7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=xbn92Kb8GRRV6T2FlsovWwYKYnBuuY1G4N0AroGYBA4=;
        fh=KvCi+vdRQ61ODXqtRyjOGoX5eLjBuDFrMq0V5ABf/9U=;
        b=CqUDyNwwB9anh+OPumos/CEXksPUiMpodOHC25Kg+976R92B58Z4c7jcxKMTW9yIkR
         QaOMNZfnWdsynW3so0kCjcmQ5xKxT1LXi5PAP2ai7gPsBvYVpxow1JgHayzDWz006JFh
         sEzh6w9RGjg5K5sORHXRUNJB5bq2tPV9xn78a4k70MbVnr7h3BjxKQ/UAMAryBxJtCvN
         ZofV4Df4KBzutGnbjfpculI2/igCwU9sWzaCv4fYddipplSjG25p+5ciCtezEn5EWo0Y
         hINA2HA3Wgr0MSE+hYpTa9B2GUwfX4GPm78tSt4wpVqgtpB9xg1pGsVLFIdKeIPsVZVz
         sbkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205429; x=1796810229;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbn92Kb8GRRV6T2FlsovWwYKYnBuuY1G4N0AroGYBA4=;
        b=HOw4dqV7fwF9behVakHCpB3D9QmyWFUQtoBxLYhUMqiOhXGwH1Rv4QM66Qa4Nlkrs5
         nJw8OP+HXXWZB2u3U0IPUIhZRGxzsBc4FVVI6bcePdulyeGYoFI/tuUh+U4Px9c5KUVg
         H0r4HSforosqkW8TwnV8ESC1k9XguXCO5Jyi8+fmdT2cT6f6d4OzL4yMoP1pKsFlb5/X
         DEauqZlvaxCpqQNB8cnht/nTVuiZInrNmkghQs2QHr4wpI02GbTgjzOy33GNey5VgfP2
         dengHugad57Ey9S4S2Qq+V1nED8dZrNLkkg0XjUSTKtgwLe0NmE6fZCakrYM3q6YlOuB
         Aebw==
X-Forwarded-Encrypted: i=1; AL+hErF/G6RYd4R5uSGwjZH7/zXyFju29/T3JI/Ba1hgNyJP6SQsEdKGJwCscYmfdP8/4ve4+wzk3uCekS7jp8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KffKxOQ1x41HiAKGxA/FOcvC8LWA+kXRc2Hh/rEjOxJUHu9Q0
	p2AqZO8emUMFoau3C8XlMuCYj26SEeHSqvt/VTM1JxX/GyhDV7SpR3V894wvEBgIugYRw2AGis7
	USZPsaf9r5hzFJacKL8C/ZAfeP6/6Wpa5uoAjDSHi3ws8AkJzfa/K8J4zOBtRb4Q488CDttU6Hj
	xx4dX9LyvC5Xcf30ktfGv8CZhwz0RLG5utWu67q2iCSdYiLJyGNf1h
X-Gm-Gg: AZFdTZfOqH82nu/MAzZsbDe8JNzWJca47fL7801G+dSKUQQOIOwqtYH9OBV6EqUzn6k
	1EMnRL1Bs0LprdsgVYIghL0PSFa0FP/30AvJWPZ7TFxADFQ49ndippNPxE7nGSidqTvw542oLyJ
	BDNimhyOMnrJiFji9RaANf4GDR6tAszNVny3DmE0sR4+d7mFZYObiSbmuRs+9VRPIag4TTq2DvH
	5Yjhq9fBl/UmQe5Pw==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr146944955e9.0.1796205428844;
        Wed, 02 Dec 2026 01:57:08 -0800 (PST)
X-Received: by 2002:a05:6402:c88e:20b0:6bb:d63d:e31b with SMTP id
 4fb4d7f45d1cf-6bbd63de54dmr6074294a12.8.1796205000044; Wed, 02 Dec 2026
 01:50:00 -0800 (PST)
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
 <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
In-Reply-To: <CACePvbWLoSo5d4XuEavM2_oeuPfy5whs6v6=j3tT-pGOgOQd8g@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Wed, 2 Dec 2026 10:49:47 +0100
X-Gm-Features: Aa3M54qms3FZ5VPwhOkPj1sSaqG1N6KLpL_aYTXIejHBDgp5DDTmNWZuPOYkPOI
Message-ID: <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Chris Li <chrisl@kernel.org>
Cc: Yosry Ahmed <yosry@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Kairui Song <kasong@tencent.com>,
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
X-Proofpoint-ORIG-GUID: 7lpj-Cog39D7YntviDft0kCwjyGF3Kcb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX4JsWNLmIalBn
 PG/JaTFUHrvgqArF62uTR9q9mjmJ0tkSsTu5IzS6TA5SeOwp95MlpE0U4XSJuZOLUVdXrIwBGky
 HUOaOxhRv/PFMNfmS4rL2pTuyE+hObBpJsY904nzHwS0zhy+v76v5ohaGqWE8+eve4IX9cWoZYc
 15dOzB7s+vxaOH1L6dbDRy6Pl8XCxu6y25x5jUceRSZhzSkZU4YEHdPPywF0Q6Tm7KtAkWp91XY
 jgB1FCpB55OTfq7BrSHpHhT5i01kR83j1wAOcPwMtaI+uYRj8GYir1tVSuC71dFyQ9eDfUp/oX7
 911diR4nWnJFhzquK2S+/Sg4j2svtHKuQJP3zPufHaOQGH5/4UQVW3/L1k8yM+OMRTiv5/m4TJ2
 MwDGLhEo1fka3tEK3AjX/N8RfYw0N8nJQ8te95qWIY6cNk1VU1ymnZyqJeqNgtBIWcGZQPPsb8V
 RzfRKzDatU8jP5YdrNw==
X-Proofpoint-GUID: 7lpj-Cog39D7YntviDft0kCwjyGF3Kcb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8GtvMIkkdWON
 kW6WMn9bmOei7WXZD3rtgxgxL6Zld46E9SKdsYF98/wbKJc2tAab2pFCYZS+3RippMVnReVQXMh
 wSzsfkqGbQ0M5vWcMlzj8qtyJ11GRi0=
X-Authority-Analysis: v=2.4 cv=ELWTQFZC c=1 sm=1 tr=0 ts=6b0feb76 cx=c_pps
 a=ocXdEHcuFBd2kx0v6vcWqw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=xtH7KyWI9dI7BmFOsl-x:22
 a=VwQbUJbxAAAA:8 a=VxisnaHVafaIRAWcx58A:9 a=QEXdDO2ut3YA:10
 a=XRP02QYyWapGEjE7oHHB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01

Hi Chris,

On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wrote:
>
> >
> On Tue, Dec 1, 2026 at 10:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> =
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
> >
> > I admittedly did not look at the individual patches yet, but this
> > seems to be too invasive. I also wonder how this would interact with
> > incoming vswap and swap tiering work. Seems like it would become a
> > generic problem whenever we need to move a page between swap tiers, we
> > have to allocate a folio in the swap cache, but we want to keep the
> > shadow intact and avoid reactivation.
>
> I feel it is too invasive as well.
>
> >
> > Seems like both problems can be fixed if we can teach the swap cache
> > about a folio being added for paths other than swapin? Patch 1 reads
>
> I am actually thinking the opposite. How about we avoid loading into
> the swap cache if it is not a page fault? The swap cache's folio
> loading assumes it is for a page fault; there are other counter side
> effects as well as shadows. If we keep it that way. During writeback,
> let zswap load into a folio, mark the zswap entry as writing back, and
> submit it to the block layer. Then when the io completes. There are
> two case. If there is no page fault for this entry, free the zswap
> entry and you are done. If a page fault occurs, the page fault handler
> can notice this zswap entry is writing back. Serve the swap cache
> normally by installing a new folio into the swap cache, but don't
> delete the zswap entry until the writeback completion callback. The
> data on the block device is outdated (useless).
> Do I miss any race condition with this approach?
>
> This fits into my original design where the swap cache is the top
> half, tightly coupled to the user page fault. Moving data between
> backends is at the bottom half of the swap entry.

Nothing seems to prevent your approach: the races we (my llm and I,
mostly my llm tbh) found (the slot freed and reused while the write is
still in flight, a second write to the same slot after a fault,
load/invalidate freeing an entry under writeback,  swapoff waiting for
in-flight writes) can all be fixed.

But wouldn't that defeat the purpose of the swap cache as the
synchronization layer? We would have to reimplement that
synchronization inside zswap.

Thanks,

Alex

>
> Chris
>
> > like it does this, but seems like we still need patch 3 to keep the
> > shadow alive inside zswap on writeback. I think patch 1 only moved the
> > refault out of the swap cache but kept allocating a new shadow?
> >
> > I wonder if both problems can be tackled at once if we handle this
> > within the swap cache, and if the implementation would be simpler.
>
