Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796287537;
	b=zHM+BfF6LOsZyKgOR01m0VIeH0NQ8T6b11yDAwM5y12U+EU2amWsZERVF8yV4osyRDhp
	 N/LABwiRdzoH4O8CBGNeSffpJiKDZoVLmt++egPWl5TZNpfpwupq4sayS0FhJbA2b9T40
	 ZTzjNnRNMIVECfWFl6uykX9nHEa0/diO9y867ARTre74lunFYT583jXd1Q94ABn7b0L3H
	 lLLxLOMhas7s3onrNYjpZwsHkP+wzcwlGILtpcPGxDqXIHDwfQ6PhoMxI2flO5LDkpJLp
	 k76gmQZiwE0X/R1E8Ntz5tkLhX9inVYCYS94+584vb1MN07+lMcJou8IWWzDS+q58hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=eabOQoUhO1+ST3+g9cyZx2ns6jyLU8yeJZaBH+5pQhA=;
	b=XXUhnn7YCqAWJvtnMQuRj9SWIDT4RJHDFfO8Kwb/TfXUynwJLTXJKgduk4fryamM03fK
	 +NLhTChXz3DVWTrlgjl7AJH330urAadEvhKEhiFVeyYp9+qsKmNkFxL9dGi/SohIDdw2T
	 0pLW9xIoGEdzwx+Gg2Wejurj1hnkLtZDDnTqpKrEKjbrIICElSLdgXOmzYAUzyO6da1yd
	 CboYnEi3zFSOZTyGW9ib1rQjK8ib22X2bfo6u3S5SKevgF0ByIa9OUoJZrvtVCbEVh9+R
	 CBaVNvRa4a6zZU/lU3tUwryKgl7DAOCzl71ak2HmKPM3ndpZupq/4BieTUvMM5N3TqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WK08i5wN;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ACD606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8ACD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WK08i5wN
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jVhl869302
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 00:45:36 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=eabOQoUhO1+ST3+g9cyZx2ns6jyLU8yeJZaBH
	+5pQhA=; b=WK08i5wNkd0xpimL/mqLjidfZv0eECect423clWV6vrDzqESnp1dU
	x1AcgePnRNQAms4sdkU1lAabkbZiv45AAUMowCXr5BnFYX1NEAEgH9oC2Porqe72
	BX19SaV6KBQI9hl++u+08WyT6VZTVSh/IIQw+TJ672jvIrP3ByfdWaB3soZhNTEJ
	IOAI3ApFhKNS7iAIGGjIMEL5OoRUcjmPlUvAiVfvM3BtD5Jufy18RNFuucV5mlx0
	NcML0nWFWkYKTxckVweSgGMmbODW0kXO/6RfCK4ohF/haIHGC4dj+KcV06nQzsGt
	MKtCNX5aIHctwwnOq3Mguv6cw61f724rw==
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja652bhby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:45:35 -0800 (PST)
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50713860c0so1177828766b.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:45:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796287533; cv=none;
        d=google.com; s=arc-20260327;
        b=oCPWT2qSZ8diMqkX6Ng13Sg2byiVrMcZILYT8JH/C4eLYp8mivTKSusO5VYqSq+YNA
         o6/Knk0ouZkysrSm2gLJ8Zjluu3O5lXX7q4ARUjy6VWDGRVgTbQeHUEpgr7QpakNP1R3
         9lmZYowppcyex2MRiP/fAGKjzr4Ij/ZY/BrOkIaLlPtBbswlio4WT1ywfwevknGQEnPd
         UgcHi6CpeItMSirMpmYvBvlnoLH5t852DNLiGpCckQ4za3CgJOt3aBrtu49rsEW9YJ0E
         2xxaHRGXiRcpw5BU/RtLj6e8SuKFqAKTW0++DfiinrCZc8S11q1oRsXdjIDmHh7qIaB/
         o5qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=3DWZxoQQ1+Ygs8VQ3PsNtJ1SKdNAjUxvC7Qby5cK2e8=;
        fh=J1tWVtVX9lcUFDjtzxyPzod9Hq/3uasnt0S+w1lOIe8=;
        b=rFC1ws1Xk7eKEKYJVMCxuKAo8xXtxn8YVyd0DhFecXWQHi2VAaoLAyk1Vrf98BmY11
         olr/y6hPA3HesVPfWnXI9oFK5KVAl8aOWpXomrKO3wZU+6qJ3J3ipfzZbHw2i7ZzMcGJ
         7iaR8rPw9/pA5OWiDbg+ADXv2K/KvMlqxwcfUJjBmQ8eY1+h549wmSTsfTAf15CMp9Df
         h9F3Aj9gVaz0GAZyP+mtJ3dpI/CRnllpP5dtM/bBy2q1u6HYFsPfIKgY3fP1gRnHq3Ky
         Ajlk3t8A8/GEUicu5SINCLoyLyAXvlUj8BlJY4f+5IYwW2IR6PgCZ6b0NTTbOzJXnmEG
         +iQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287533; x=1796892333;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3DWZxoQQ1+Ygs8VQ3PsNtJ1SKdNAjUxvC7Qby5cK2e8=;
        b=haeiiDWVej5oEqoFzEBQAxQ4XOgYwTlJ7V48LzmZ2oKFCqztdYe/9GwZ5gHyKNbj5r
         C9GfPUSnlqRFEupDiucJ65AhssKV+QQlo/JojlR3yyisZJ0D/Q3XuhqtXLcFbG083lnC
         06ZWl3l8cE+VkvDLRr9oJvmqFq80drdmYcE0NItmbjY4uyrf6AUFbnPT773Tt4gwqx+u
         z7zEiTWz84qzoq8FMOg/BTLNgPitFjuvKk7ZIenEVxIrNhvxgRp3xshJDJAyIkbE0evb
         8s3cVOH5w8O3waPYz/17GaOevhOQGCbOriSbQtgYbnsMBwLagrFnIftFv2aI8VCVls73
         PcZg==
X-Forwarded-Encrypted: i=1; AL+hErEHzVNcP7e0lhWsvmKzY2jWcJeYVEFSYjta4QOJHxyw0uuvW7yXINgJ6Ro0grLb2WMz279RiiZwZBkjV20=@vger.kernel.org
X-Gm-Message-State: APuU4Z/foTZSii/egh8KfLsn4bP5Xbq+wCBjauuNC18QS0rUJr/01uMI
	fIY7vMuc4ebVyVE35C2r7PWR2WMCQbxvR6AgqtmqqVsM1TzSZ2o++c2IC302fjwWPtc678bXbTF
	qDb9lRjTJoY6efiyeZGLsfHktOJBsR4EjFgWuoDqghF1ERVb941xTAsGSgWJ6xTJKUpuaaVij9o
	QE90yDo9GS5iDZEuOn3Kd7qYd+a8M2vyjpVv1ddHs=
X-Gm-Gg: AZFdTZc5WPWo6FuhhlTZi2pm/rqcR9NNm+cktln6JIHe2dO8vWMPks6R2rbdkUROXON
	3N65BcCZSWIyz2yXsHOnjG8gORR3uCfDfWX4qr+oZQjaGzbDr4bN9/UbYRhohgKU9Z9v1dQt9T+
	sUIoon1fnRRMvPp/XAuTjQFFntwTU0WPMfAmg2FmFI3Hep2EYQQTcJ3SI0XCbvCy6Bj1JgelG35
	cGju1dLY8hhjDE4ag==
X-Received: by 2002:a17:906:9fcb:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c514ffada5fmr3135541166b.2.1796287533220;
        Thu, 03 Dec 2026 00:45:33 -0800 (PST)
X-Received: by 2002:a17:906:9fcb:b0:c51:4ffa:d934 with SMTP id
 a640c23a62f3a-c514ffada5fmr3135536666b.2.1796287532780; Thu, 03 Dec 2026
 00:45:32 -0800 (PST)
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
 <CAKEwX=PPfqKKDFUPSoxEqnbjywCJzXdNzUS8HcC7PgYVsHtM7g@mail.gmail.com>
 <CAO9r8zND4+r5WhixfvSfdYQ51GX+2m0G6E=e8Xf1nivvr91woQ@mail.gmail.com>
 <CAEmasaV911ikTVF2Tx1y8Rkd1Ewk5v9o4gri5mB+dpJgahy6gg@mail.gmail.com> <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
In-Reply-To: <CAO9r8zNNUN7tCbD41i6pbuLG2zirD899Fyw8oFAdCWR4kb2JXQ@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 09:45:21 +0100
X-Gm-Features: Aa3M54ogOXToUa4TCrOnKQ6je8PXOSTt-QxCkpxRCkL7dfjCIwt5au-9zPHxUfY
Message-ID: <CAEmasaU5CaUS3KqrFoEekrk7EHch03HUXFp4UW5mmHVLTW1kxw@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfX3FGIxtRzQPVA
 WXrrytTXXYQJm8aOlA9b9mRM1iQoKbboN2MbKVNHwlWSk2J2ttN6YQpBxUdw4x+4SiJz2TqwxVc
 +yQP/ibXZuUXKfe1agf+vfFhz8zLkMBpKoloBwQFqcZ6S0HnHd0vMGpXhTcNc0udJXDweB3eRHz
 UGrBmpyX50vyX8fbrokS7OxOCNDuDSC8+lyHlSiuVl+pXuiVteTTi1HJk1/myb6LcD0uED3lyC+
 2K0usZBnWf0ybdV5KlPUKNI82EI6sEbh92mcBiVfSt7fWIunP4+L3o0++GBJ4liwQW/W86rsLyl
 gE6CS/s2a3y8f1kfprMB4Qqr8hkvzjGsP0nraak+3V3iayhqJt3Gmgk/wp6t/evQUPAk1VJ1K4F
 gmVTlDoJj0LGJuX42JgNlaAz7wTzIRkXldUxd9UGsYoZo27Z3jM5US0Tm4JA6bk6MRXtRlEFfL3
 7EYhX1cOyeViyq0Dlew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNCBTYWx0ZWRfXwftV1STK0Nsz
 mtu1D06/RFMDRpzZzaiRwHLcXh5WLpw8AoILOHT1PYoxIViMywquYKdRaNQi5yVXDfbRWFomNT6
 QFFU4xpNOmd3WaVFpZr+onK5NeohIog=
X-Proofpoint-GUID: rBz-UeoByY9djIfXt-HKRuqcJ0KCoLVW
X-Proofpoint-ORIG-GUID: rBz-UeoByY9djIfXt-HKRuqcJ0KCoLVW
X-Authority-Analysis: v=2.4 cv=AbMkjHXG c=1 sm=1 tr=0 ts=6b112c30 cx=c_pps
 a=jJvPsHQLKLf2UdvVr97r4g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=3FmkP07T2Gxs72ePuNUA:9 a=QEXdDO2ut3YA:10
 a=q7aydO1c4wibL4nb3gNS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01

Hi Yosry,

On Thu, Dec 3, 2026 at 2:14=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote:
>
> >
> > > > > > Yep. We rely on swap cache as the synchronization point, so
> > > > > > unfortunately it will be a problem for all form of backend tran=
sfer
> > > > > > down the line.
> > > > > >
> > > > > > >
> > > > > > > Seems like both problems can be fixed if we can teach the swa=
p cache
> > > > > > > about a folio being added for paths other than swapin? Patch =
1 reads
> > > > > > > like it does this, but seems like we still need patch 3 to ke=
ep the
> > > > > > > shadow alive inside zswap on writeback. I think patch 1 only =
moved the
> > > > > > > refault out of the swap cache but kept allocating a new shado=
w?
> >
> > If you prefer, I can come up with a new variant of patch 1 that
> > teaches swapcache about swapin and other paths so it does not wrongly
> > count the refault during writeback.
> >
> > But patch 3 is still needed because otherwise a new shadow would be
> > minted when the buffer is freed.
>
> My beef is actually with patch 3, because I don't think carrying over
> the shadow belongs in zswap. How much improvement does patch 3 give us
> on top of 1+2?

Patch 1 prevents the refault counting at writeback.

Patch 2 prepares for patch 3. Patch 3 prevents minting a new shadow
when the writeback folio is freed, restoring the original one instead.
A new shadow makes the swap entry look "young" when it is actually
very cold (which is why it was written back).

>
> > > > > > >
> > > > > > > I wonder if both problems can be tackled at once if we handle=
 this
> > > > > > > within the swap cache, and if the implementation would be sim=
pler.
> > > > > >
> > > > > > Porting this solution to vswap kind of gives you the generic so=
lution
> > > > > > that you're interested in.
> > > > > >
> > > > > > In vswap world, we add a per-swap-cluster array for the backend=
. So
> > > > > > instead of moving the shadow to the zswap tree during writeback=
, we
> > > > > > will move the shadow to that array instead (and everything else=
 in
> > > > > > this patch series stay the same). That is plenty generic - it w=
ill
> > > > > > work for all form of backend transfer mechanisms that rely on s=
wap
> > > > > > cache as the synchronization point.
> > > > > >
> > > > > > (I'm not sure if we'll have enough tags in 32 bit systems thoug=
h -
> > > > > > might have to add a type field for that setup).
> > > > > >
> > > > > > So basically, this is another reason that you kind of need vswa=
p for
> > > > > > efficient and sound backend transfer :)
> > > > >
> > > > > I agree that vswap provides a better place for this, but I honest=
ly
> > > > > don't like shoving the shadow into the zswap entry in the meantim=
e.
> > > > > Would this be cleaner / more generic if it's done within the
> > > > > swapcache? We can always move it to vswap later as needed.
> > > >
> > > > What do you mean by "within the swap cache"? The swap table slot th=
at
> > > > used to hold the shadow now carries the swap cache folio, so we can=
't
> > > > really store it there. I guess we can tinker with the folio's field=
s?
> > > > Not sure if that's cleaner though...
> > >
> > > Hmm yeah.. I honestly wonder if we should table this (patch 3
> > > specifically) until vswap lands. More motivation for landing vswap :P
> > >
> >
> > Yes the virtual_table of vswap would be "prettier" (even though my llm
> > and I did not find an easy way to use it during writeback @Nhat).
> >
> > But as Nhat said (and unless someone has a better idea), this is the
> > only thing that would change with vswap, so it won't make it easier to
> > review.
> >
> > In addition, this fix then becomes totally un-backportable to stable
> > releases (this bug has been present since 5.9).
>
> I am not sure if this is stable-worthy to be honest. It's a
> performance thing and it has been a while, so I don't think that's an
> issue. Perhaps it doesn't look much better on top of vswap, but I
> think maintaining the shadow when moving a page between swap backends
> at least fits better there conceptually.

Ok, I still need to go through Chris's answers, but the plan so far is
to send patch 1 (I'll try to teach swapcache about writeback as you
mentioned earlier) on its own and rebase patches 2 and 3 on top of
vswap for later.

Thanks for your help!

Alex
