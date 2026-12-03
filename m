Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796307909;
	b=D0B7KT9z4PjjXyK5fzSKlnCXiBT9ZyLrYUKwm9uFBb9oiDFQtQGeHRdKuUaLGVAIgTzg
	 /rOaAR74YGc7Lm3DRlzVfW5/tII6ZHnkhzIq+OD36PKSRqCeGZM94izCOJvpFUtSv1Oyc
	 4fVicpLLutTd0ulfvsws7yxK/6dBZJcpYwyTbZ+uHODV9ZZ2K5nrshLeeEpN/JpNFZc6I
	 KQhj7L5KSBl/Blh7bcrisxabVV/KxlQfv51zGOrOSuMxF48SscJ6f1TK9wSBfvw9EQ1nx
	 5YM3R+asIzTRY8hL9Hk/Z5QmCTs16H39yi8AsU4TVIX3UeErmQhN9ErN5dE8NogJLUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=gBcGjkQfwe8e37VxW6Wm7d9A9CU0rmG9CRSJhixVsBk=;
	b=oPTK31CU5+AukjQJOjGX5Z+4ziRf7MCwVrewgqHpS0Mm68yKJ13s5LWn185slYAxEfki
	 VjqrDUEbCG75swofESwmSImXCRLA6CQ939jmH/YDwkv4qJNDENGku5vjxYtPyBXL5CLko
	 RFLAJjRG37Qqx1/Onv5gbAvG2Iyq7ltMLoJfv7XaDTTw8hmC7Z94omFRwkYfWhvCPcSb9
	 6q06rI5QLaKJ+K7FhGaQNcd+zbujYEpDkBAYPovqH9xOoo2zOmWK3kvMMIfZrOTIOyL82
	 E47JeH21tPq4/lXTsZgbXV/5iUh23M68LWJRImmzw9YbeUh/7QnBNpOzFV0CDAx9GnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRW1V9Q2;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9460A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9460A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRW1V9Q2
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAZhC215929
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 06:25:07 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gBcGjkQfwe8e37VxW6Wm7d9A9CU0rmG9CRSJh
	ixVsBk=; b=bRW1V9Q2fsvlyfFKM2NyyBQq2UlKqBJvGYYRmDIta/SffdeE4EJtD
	x0WYHR4QoN1l4MsZGVBhDmdG6W/3pZgmDCB/S1keSCAiGX+Jwgt3TKiF5eiwq2pj
	PSTzaQQhztzjIJ56xwPfCNGz5Q+3i3h2zmKF2U5d6iEl9i0Eqe6MwYdZPFn6vEQ8
	i2oKxbqaqCwjwScOyY7Bm95Fe+xFmV/VK5nMjSBCx/OWLYIZTHGhoBY2Ik4DKgYT
	FaOWXkLve6oJgDlTHx+cjTvnw8ZQpQqqVfZDxLrmG/Az8U87DXmqnQv4WdMl4agS
	s+yMQDJ5W0TyhMrJiQZzamY14gWKIRrgA==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jb4crhuye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:25:07 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso5419352a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307906; cv=none;
        d=google.com; s=arc-20260327;
        b=czImgHzJxZ4R0HDgeUvGHQV23RE1XTxo5FkYC50p7asBmEZwLe3IHparT6oQ1VoCCI
         nRsBoePwDMrSOHKt6L+av+iqTtlqJTyNWyypbyE/OpOd6OIxbh6IZc7yyg6jpDyFy0Ed
         GW9cR4UfBT2UnQKHFxDdlG7zY9FFmai3qRqimAS6J/YJ7Ibgky+uh8ygOb0YTeAAZBl3
         Jl+vzaTDoui8pPoIZBZvEm6V8tdyfcbR9FoXEaGnwWIaTN9dEcH2IPqFu9cENg4kByWr
         7ewzU6v2aU90DxfB7U+cM3k3rRr4Yn4Bw0HPhP1d44RywOp1jEHRWhdHopsRBjQYKIsN
         AUww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=FkmkZz5Fh3cyEJLSayAl0E9YyECLUPp77EIt1lrJWck=;
        fh=p/k0fVeBO/7J2NsoA+NM6+RWz1wzDu44CKZNlFq+HNw=;
        b=VfrHkdiA54G2P7Z5tKB8FPA+AJ5G4fk23dBLw8are+KXJCWPmnZUXJmcLUDgIhlLRC
         JcajXUdZvDEruUjFLI5buVZL+r/1941VIBC3Ou0gxYwNgbcCtI44I8/36YpYVGb69tBh
         3TeRsJ0GUgRDNtQmXs2fDMkc8FMROFjWAKXVHL/ULAmrtUhAkLj7NIMSb3tCvBW4GAYu
         eyS8Sl/MMAbv5M2zlYfuQueItb33OqikQ+MFmexZlyNI+gHgYDRBV30aDRGf+4Wo5gRj
         Kp3anFjnwLeHlQ4bhFyW7cg5tVu5AseWtTTHf+JMyxwWMO3Ni0Ped3ArcpvXpKFsf/mN
         uOZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307906; x=1796912706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkmkZz5Fh3cyEJLSayAl0E9YyECLUPp77EIt1lrJWck=;
        b=wbfWYQhn0lrehxfSHYc0lg0kXMz/EK7dTuwNwOseJDysUW6TaLuN97l4W2WSAf5EO9
         zg4376dBSeR+6+QI01Ao/97Hfk6HuFZgG+JMDjj5BqWvwh13rnCii8ODU3YkHKC9s8e8
         XJCGwaqNC/8Y1nrQuYSLY1Z/Vyh+WQcy+3eyuYLWbkWNDbKLiF0+6/wJYclXk4iX0lan
         4EEyOWjza0ypw2vq3jmrez5+5rel9eNLV5uYKKyLI+aPM6MAnbvf5dJwOTeAgGup5nd8
         3o6+swUafWd0EC9R2oPg4jAn5ohFwAyinvdbzLR+0AOuQ76PALgcN+zFYyQmAh5nnmTw
         kr0A==
X-Forwarded-Encrypted: i=1; AL+hErEi/Vyef2r4elZJ0DDfYAvZQGvjfTPlnRROLDyQUW/4u3QAKn+QzQuTpvjllgAOzP+sGXPVDSheYsCITSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P8KIxJhUaTQb5TOKBg5eHUkVcUTIL8UfFw6lW08/1yrkLi3qd
	P3AYzuGPNjeVylxOLkfzUCSFMlAz51r4pSJA5Fptq2vN+V2IpmQgffh3fC7lbsCH+evOSM2UjhZ
	mpJj5HnQfAcB3xazRYZOmS/CM7RLp9PT15f1PNGsGonbpCZPa+5D+34EYnTdpGkFT9SouGwQGVv
	ai0aHJUk0xYPjbOYxJsUzgxoH+v7l/xbLDpH57SbY=
X-Gm-Gg: AZFdTZfzUxTsVJ1BkrKE+/+OsNEfIiDjIMa4Nz4Zlt9nklyD3EvJgfz26+5MgjJgeJx
	rpuMrEI3nF+Ljo/bVWDZYmdVj5voYcr//NxBM9grInjM8XbaEAZ1gCcWLZkBqXpnkHcSP1YkwCN
	Y4F8aGiumXpPSERcrCMzHdZhVfYtvl/w3V4XqCR0QuOyjulfnXgwD7pgNZKNn7yu652XlNSLEvN
	0jc/im3lsdAllRr+w==
X-Received: by 2002:a05:6402:a592:10b0:6b1:da03:d01d with SMTP id 4fb4d7f45d1cf-6ba37ebfc70mr23388690a12.34.1796307905436;
        Thu, 03 Dec 2026 06:25:05 -0800 (PST)
X-Received: by 2002:a05:6402:a592:10b0:6b1:da03:d01d with SMTP id
 4fb4d7f45d1cf-6ba37ebfc70mr23388660a12.34.1796307904837; Thu, 03 Dec 2026
 06:25:04 -0800 (PST)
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
 <CAEmasaXP8O9WYzfGZTDBOyVsrd7pjvvg0AX_Q0fO6vAhjKSH6w@mail.gmail.com> <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
In-Reply-To: <CACePvbWhyeromPDiyy6dL=O0P7RyY-sg+eTXTrstBt4fpdQHOg@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 15:24:53 +0100
X-Gm-Features: Aa3M54r7_Ayse6Wa5m2aU2cCEJ6zucgifPCio1bA0O5p40BAIzJDJ5PYCuxsGaU
Message-ID: <CAEmasaXiZ3-0d82pWfwxuVJGURdGB0o+FO0KDGfk0er2Zr3X5Q@mail.gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX376mUH3MVgpr
 +Ch0uOLdtY2oHEfmw7BA8g8vkL0DPUcWva3RUytVS2+b5553uenaBZHYukK4XpMQvQzkb2uTo7E
 rWQGEVgLkTSQRhRbBagMNsGvu8hgNP4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXwInoMn9f6qxN
 r9QE5SjpCfe6w4830UzmU827iuG4MWf0KZZsiuWzRci+noDK6ob5feMR1H+6LKVS8QeJYQtYvcM
 WUgsyYgt7C+KH6iObZaL6NdgKzRAjgRPXPptlFb/IvGxEHN/3OVZrFkht5PpzJ13LJghHz7EI1h
 +TW8BVAR9mAn+riyAUYLhUb1Gyb/abMMMJavZ2i7QrxWGsBW2vTR5eKYWO0GjO9jPFPVuTmxLjJ
 0WSFw0eNrcnnOjFF560KK/jXClGgnwnyLwLGIQMHhv9RKYs4Iyg2lSiyDU/Qp58EPF5DXzoPIvh
 zudl3mnOLTNb31137bcegJM/gVJbC2j3xJle68YspFLDKU4HejMmEHyCRBW8UXohg8wzsmrV15P
 vMe+xAutxr4dB+FO5vuI2XPsrF/BJGX+n9oSdGypnBV51p4ifOMlhNMaLEgDjtRS7kuf/Po1PRl
 lJNDaBBDOiz6Hnh6cAA==
X-Authority-Analysis: v=2.4 cv=I7Dw19gg c=1 sm=1 tr=0 ts=6b117bc3 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=X6d4i-uh0woigkoJgOEA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: OfEOYOzYHd7oqqynAiitiruzbVN2Twdh
X-Proofpoint-ORIG-GUID: OfEOYOzYHd7oqqynAiitiruzbVN2Twdh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01

Hi Chris,

On Wed, Dec 2, 2026 at 7:55=E2=80=AFPM Chris Li <chrisl@kernel.org> wrote:
>
> >
> On Wed, Dec 2, 2026 at 1:57=E2=80=AFAM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Chris,
> >
> > On Wed, Dec 2, 2026 at 8:30=E2=80=AFAM Chris Li <chrisl@kernel.org> wro=
te:
> > > > I admittedly did not look at the individual patches yet, but this
> > > > seems to be too invasive. I also wonder how this would interact with
> > > > incoming vswap and swap tiering work. Seems like it would become a
> > > > generic problem whenever we need to move a page between swap tiers,=
 we
> > > > have to allocate a folio in the swap cache, but we want to keep the
> > > > shadow intact and avoid reactivation.
> > >
> > > I feel it is too invasive as well.
> > >
> > > >
> > > > Seems like both problems can be fixed if we can teach the swap cache
> > > > about a folio being added for paths other than swapin? Patch 1 reads
> > >
> > > I am actually thinking the opposite. How about we avoid loading into
> > > the swap cache if it is not a page fault? The swap cache's folio
> > > loading assumes it is for a page fault; there are other counter side
> > > effects as well as shadows. If we keep it that way. During writeback,
> > > let zswap load into a folio, mark the zswap entry as writing back, and
> > > submit it to the block layer. Then when the io completes. There are
> > > two case. If there is no page fault for this entry, free the zswap
> > > entry and you are done. If a page fault occurs, the page fault handler
> > > can notice this zswap entry is writing back. Serve the swap cache
> > > normally by installing a new folio into the swap cache, but don't
> > > delete the zswap entry until the writeback completion callback. The
> > > data on the block device is outdated (useless).
> > > Do I miss any race condition with this approach?
> > >
> > > This fits into my original design where the swap cache is the top
> > > half, tightly coupled to the user page fault. Moving data between
> > > backends is at the bottom half of the swap entry.
> >
> > Nothing seems to prevent your approach: the races we (my llm and I,
> > mostly my llm tbh) found (the slot freed and reused while the write is
> > still in flight, a second write to the same slot after a fault,
> > load/invalidate freeing an entry under writeback,  swapoff waiting for
> > in-flight writes) can all be fixed.
>
> Thanks for checking and raising the swapoff case, that is a good
> point. I am thinking zswap writeback can just add a reference count to
> the swap entry for the writeback and release it when done. That
> ensures the swap entry will not be freed during writeback. Then most
> of the races you mention for swap entry shouldn't need special
> handling.  Swap off is different, draining the page table is not going
> to free those swap count own by the write back. Because swapoff is
> very slow and writeback is very fast in comparison. Mark the swap
> device as not in use then wait for outstanding writes to complete
> before trying to unmap the swap entry, we should be good? Can you
> check on that?

I prototyped your approach with my favourite llm to see what it takes,
and three things stand out:

- the zswap entry has to stay until the write completes, so every
writeback now holds both the compressed and the decompressed data at
the same time. Since writeback is called under memory pressure, this
is to me the major negative point.
- struct zswap_entry needs a refcount (a racing swapin must not
decompress from an entry the completion frees) which makes the struct
grows from 48 to 56 bytes
- the swap count taken by the writeback conflicts with exclusive swap PTEs

Regarding swapoff, your idea works: stop new writebacks to the device
and wait for the in-flight ones before try_to_unuse(), otherwise
try_to_unuse() finds nothing in the swap cache to wait on and keeps
retrying.

Is this something we want to pursue? I can spend some time cleaning up
the prototype (my LLM wrote most of it) and post it as an RFC.

Thanks,

Alex

>
> >
> > But wouldn't that defeat the purpose of the swap cache as the
> > synchronization layer? We would have to reimplement that
> > synchronization inside zswap.
>
> Swap cache as a synchronization layer is designed for page fault
> synchronization, which is the tricky case to get right. That is why I
> don't want unnecessary complexity in the swap cache. It still
> synchronizes page faults for the write back case, independently of the
> writeback itself. Zswap, or the swap tier layer needs to manage the
> writeback lifecycle anyway. In your original approach, when writeback
> finishes, it needs to install the previous shadow back.
>
> Another point is to consider more advanced writeback, such as writing
> back compressed data. In that case it shouldn't need to touch the swap
> cache at all. That is a very useful feature because it reduces SSD
> wear.
> I argue that keeping the swap cache off the writeback path might be
> simpler and more optimal overall.
>
> Chris
