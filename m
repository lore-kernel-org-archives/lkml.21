Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797231555;
	b=oYPpQxum/6sWYmSR19x3EIGX6DdAzxSvwG6UewUMHK7A7LZfBajXsNBZcV5qpY8dKaJW
	 tmgkEK5j9V17DXJ0/sG9of7vwg7sTM6GEuZYvRoKRsX8ZwNXzvUeHZc4H2S36trRSXXNG
	 UjnIyO3ANGnxSEh2eYHcoXMXvjJ8etMwpapNz6vstkVkqZaLZwc5z7myC9DjQA7bvrIrG
	 +/7VyRhOcf5eO1B2hq8w7iBDCuGY0YU3XWARzKEuIHW6Au2fueEvvuTixL/hh5Ol6qAb9
	 dwdpY25KTKPGvniiKNBZ7qTMXT5EZ6aR5miEe6jksx5zs5UuLpWKDSJUwuk4aoUkRAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231555;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version;
	bh=jiNqs+2dhV1eO7VK52C0vq1k48DDTCfdGx7AGFS16mY=;
	b=KPKrTYpsKfnc8XDXAS8XLB/uo/TuXaNxNjQCAmG0EN6AHTGfl7DoJwMfDAZ6aqwkm083
	 UQX7yaPG0JFbf0tfg3yefGQJsk/RyDIbZuclwlkUqBq4iMyjg6SQ5byiAzv70Eobt/n9W
	 PffeNCnbUAEHx0NRXbLmvpk1ocV3iXVQU3OHbPKO7m8KEBuh7mtcck5Hyrsk6XgsYk+VR
	 Hr87m0e2IDFZV8LG6dp/P0q3irsqtrL/mjzZZTTrKAgWh1EnpQv08eRtmaSOACzxvBNiD
	 B14WxvBZSXBOWJehX9uCbpn2hvcnTHo57dUTAh8gcYnD6Dxmi0EFB5b64s+DjeIVLZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RPmooswu;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E162E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E162E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RPmooswu
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE4BUR51544970
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:59:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=jiNqs+2dhV1eO7VK52C0vq1k48DDTCfdGx7AG
	FS16mY=; b=RPmooswuCBKOjbW8CCu231SWdUkXYE718lgQhOnEBd05ua3rQLWGJ
	u9FhZjXu3Wl2nZvvpXxOmeg/lJo0T9VnCzjLXLipDllNSgBwXTZIgHCzatJW1ocD
	YB9Q5VRHhgCOnptA7UyG+iGlOwuFufrl/0pSzmHXm6CxpNV3YgeUu27MmJld3rP/
	ctQKQ3Wxomtzbrswb+Y1/UyFJPxkZPlMKMZmuCyKu/C7gwodOO2EeWUGaZtGuQny
	xaXebr9kLU+ke/NNDj3KY1bcPS0P5dfgZgQdbEuQnuZywNjTZNrY1o6obiUXXMaC
	tCxKcZxvRM2Lw63cLOycocCuG87G4CuuA==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhu5vb2yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:59:13 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6c368d49ae8so1236422a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:59:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797231552; cv=none;
        d=google.com; s=arc-20260327;
        b=R2ralB7N9lUtJ9j+VSQyPC8HSOs+vhRPCElE6FspAP4x4IB9iretbB/fHD7oOUMTr/
         CXmofcd39KNzrsND4CCiVLatNeh9gNOV9N399U2oyd7fjDbdzbbRkoojpCDtIq15GzBY
         v+cFvnbkX1aVL84r3o90iL0XdImd9gspnjz1xTBjS0WYusqySwjFFDWnWzDcF/4+fBiO
         cbvZ6HGDv9OVKsr69q5YAslMLVxJRhyhnPWG9YFo+Qmv1oXhe4orxDwGnmmbEafiw4qw
         Fg9gvHVNUR9uFGBaeVrdvhMM/nblU9NXW78iTTNENMpnUKFnGRKZnPdXrWHLNnwiCY9/
         Q1WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=zdw65oKUw6NZRDfGeHbq8vWP4+o3ukTcnaW8ba5HFGY=;
        fh=Rn1NlvPK/85ziE2798StztJ7aopuA4BPeYwieOo8DPs=;
        b=T5wKT0YcjAxMx37VbDlGJ6kIEB/W0EuyN5DXcYTg7xulB0HJ6HHAgGf3cvu8pe1NJ3
         wQa+bh5TIR0X5aGbFGDIqWfdPthSs2akjxn1s0yi+w18n8gOf9m36OGVgNfmsJfuyMd/
         MqiksHqGi05pqaisaLwWFueOH87fgOMCE9xmHyxirYwPCLHw8KfJSvtbMy4L1yV20isA
         X+1uFyGaKUxDqqzybxwfDrtde+cVoQmw+P449Uxe5JlCtAlRTikUh49b2tM5ieXS/xjm
         F+qkMrywifczGPbXuTfoQgTrSdQz/ZnnGZd7zVwIdVMLjzqKB9phgc3AGGw6p/HTOE25
         WJdQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231552; x=1797836352;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdw65oKUw6NZRDfGeHbq8vWP4+o3ukTcnaW8ba5HFGY=;
        b=ELng1AEHGydEA+nrTHKvzJB/XO59iYY4rEI1WRHiAYQhfnL+glGGPaw7581TJ2yLcK
         B3SExnwPxw66oMIf/5MeBv6LJmN41h/NmH1hP5fcJWTb1oIYckFWowivRjNpQJpzoRoj
         TCT2vbJGoMnBCVViGPoxxqAkrgDW7WV14pJI4S/3t7H6cE+dZKN6mLtJqNbKjTFGEhXe
         qVfSPBPt8IOYsn6oYDQYt0y6TNUTg4XYIxXLP3Z/PhQy5jrkBLWOexacCoy7CBDol5f0
         WlnXmOorWfq8CY/YUgHO8oJ4C20EXYPyk2jxmVSjrsa/eQInKCcZb/cg+o9Klg4//UjC
         b4OA==
X-Forwarded-Encrypted: i=1; AL+hErGV5IK8xfC9cEoAcLEUmzHmV7u4Xji7yvmM6k7KuIjIT8rndmsAMHMr3VlTahr/AAvyNzOLsafBTZX+iGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpdDegsvbxXQm16rr5cS1kTSjXfzZJAe/Y+lHV//5qITxYmBjG
	l0/SOXCZPe6XU0xW9TVXg8adJy0luTHKdRh0BB4miDjEm1lJDg2XEHMTv8qj+hyIlvv3BeTouRQ
	Sj2qCqtQlPCa4m+b13isXTtxETv85NYMJE9P3+ojwnjFnlDjOFokLp+qR95xDRSy9C+rWesxFhC
	HAWByGPG+GOayGGuIDbzjyNGtfdR/Yquez0GGCfcw=
X-Gm-Gg: AZFdTZfgQykc7AXFBDVYoaJ2sD7WhAwciIGnEOFzrmihHUNBTsKg9O6BByiRo5rDu1g
	GnKpQ6Qy4VDOYErhQ8PPTZqdmxs+/OXklbxRmDB9NO+rY73albaKJxTwCbDU9LGycbYIHciNKPZ
	7r+97I+q5t/S1f4gqIar4bpthnsLf0JOEauFDSntZoRVW0figbUMC88t0z42AuVb+TpTnAujYD3
	ojR/U7srw3pT9scOA==
X-Received: by 2002:a05:6402:42d5:b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6c36c195815mr2678932a12.19.1797231552459;
        Sun, 13 Dec 2026 22:59:12 -0800 (PST)
X-Received: by 2002:a05:6402:42d5:b0:6c2:a9a0:a69d with SMTP id
 4fb4d7f45d1cf-6c36c195815mr2678924a12.19.1797231552048; Sun, 13 Dec 2026
 22:59:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141555.1093608-1-alex@ghiti.fr> <20261211141555.1093608-4-alex@ghiti.fr>
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
In-Reply-To: <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Mon, 14 Dec 2026 07:59:01 +0100
X-Gm-Features: Aa3M54rSHEWnsE654l0KuWKsITc7iDR7APTIUj8p_UFKylzOIKjJJQ0Xcr6SgHQ
Message-ID: <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>,
        Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>,
        Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>,
        Youngjun Park <youngjun.park@lge.com>,
        Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>,
        Chengming Zhou <chengming.zhou@linux.dev>,
        Usama Arif <usama.arif@linux.dev>, Kunwu Chan <kunwu.chan@gmail.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R. Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        Hugh Dickins <hughd@google.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
        Axel Rasmussen <axelrasmussen@google.com>,
        Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, Kairui Song <ryncsn@gmail.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: lB-x1Ro8h7vYdZpj0llHQ4uFQ8KDrI_c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNyBTYWx0ZWRfX/UkMozivFyxN
 9DhMFvYNspYqdlDClvbu23Zm6Yro8YdMpjqjoi8P1wLtta4Bknu6RlIUyZkJ/c465zZcrge4nWw
 gc93YiGQs8bD01XK9iAzIk2yHc4OmrM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNyBTYWx0ZWRfX8bciTevb9Kik
 QYcJKn2GlOq0OxyOqfXTv+mQ/EKGJYXINvNZrr55W4NfoHqAgyUmAElg6yj557K7qv9ybvigaFJ
 c8Qmop+NkqG58ZAI6IrOXaCsyt96fGJCh67tOwGsXUA7d2POEUWJRH9T/zxU6pyypulWuNfMmxv
 bLPgzS/qU/EdQeeM1U/M/LHjai1VeLVeK101lhvy5l9ipYbqSHn6OENcM7FKW1SrQvyUqSCujEr
 ZX+cPSPNQKzYUSAxIK7uVJuGhHB2FTqyAJB/jW1zcOhxqyhi0M+TUtWBqfTg5ULHIqa6M8T34XT
 UwmmA8nEiRi3s7MNsotL7bu7v82vzVOMRSFmA9HHmqKsRQfxUdfaL/ioxUoDBbhao9dzPaglqc7
 WH4IuYBgBgzWGWP9UzqqH99kKpUJzLXkd6FdNxxYFdQHrNKZ13Ig+oxYdgs0GlRnoqzRU6X3n8w
 uoIB1I5Jr3A8N5bKFmg==
X-Proofpoint-GUID: lB-x1Ro8h7vYdZpj0llHQ4uFQ8KDrI_c
X-Authority-Analysis: v=2.4 cv=TYUDJhQh c=1 sm=1 tr=0 ts=6b1f93c1 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22
 a=VwQbUJbxAAAA:8 a=y3LYQBjneai8c6kWpBwA:9 a=QEXdDO2ut3YA:10
 a=j5kO0B45gQVIxiUYEfTy:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/11/26 15:15, Alexandre Ghiti wrote:
> > A zswap writeback buffer displaces the swap slot's workingset shadow, a=
nd
> > a new shadow is minted when the buffer is freed, at writeback completio=
n,
> > or by reclaim if the completion could not free it. The slot then looks
> > recently evicted while it holds cold data, which is why it was written
> > back.
> >
> > Keep the displaced shadow in the buffer's folio->index field, which
> > nothing uses while the folio sits in the swap cache unmapped: it has no
> > ->mapping, and its swap entry lives in ->swap. When the folio leaves the
> > swap cache, give that shadow back to the slot instead of minting a new
> > one.
> >
> > But folio->index of an unmapped swap cache folio is not always free: a
> > folio shmem swapped out keeps its file offset there. So use a tag on
> > bit 63 of folio->index, which a shmem file offset cannot reach on
> > 64-bit. To make room for the tag without reserving a bit of the shadow,
> > i.e. without requiring that its bit 63 is never set, store the shadow
> > shifted right by one: as an xarray value, its bit 0 is always set, so
> > dropping it loses nothing.
>
> Yuck, abusing ->index this way is really disgusting.

Ok so what's your take on this issue:

- should I find another way to use ->index?
- should I use the zswap tree to store the shadow (cf previous versions)?
- should I wait for vswap (but even there, after discussion with Nhat,
the issue is not easily solved)?
- should I give up the shadow of a written back folio? I mean instead
of minting a new shadow when the folio is freed (as is currently
done), just leave the slot without a shadow, so that the refault of a
written back folio is still counted but never activates it.
- any other solution?

Thanks,

Alex

>
> --
> Cheers,
>
> David
>
