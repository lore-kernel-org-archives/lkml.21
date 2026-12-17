Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797531450;
	b=FKoEmr826QeFI/S+x6F3ggDCQuWpOnU5gcF37kaGu4uJU/CM/XDSKs3uu+Sx7auQZnSd
	 zL8JN0JK/o0R2siXDLGIEZ8HjkxDkQSQCExLFbxQl9pXLmbw77bwcxE32z8INNwR5DKtf
	 B3Z3i2llSQdb1E7TT+Xat8ltzkPQgxzFVbrl9aexLCyunEJDq8VQ5Lwe/jUaJGqH9r9AX
	 wtbmi+XIr/LsgYtYDmLh4CRDt8jCjERKbss9+NGvk5i83kG/4CxrNVw0chef80TrzLkrF
	 UqLI3qhQG6dyzPxiRB6lKvnhB8ZU4FG4XMhsRBvOlDZPYqg2tpXGSuNaoO6IaEPv+QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=iTFg+ntZXXQPoQDYiPqzzJ7G26nUhqGFErYEkDrsXDY=;
	b=u00gdH3RlvEvi4KqVq6uU71+C/jQGI5z2xbjxMt0dIlii/Zh8oyjD9dRTPyaI5gBKoH6
	 04p69orKjV3Wa/TuHWjknq2R/K/xOVt+fktbIZ8jIGGTKOS5/bjP8ujIAF7xBUy+3Noxh
	 h8c4CxGnXpmOtG+wZcaC65DgtCjtblu1uNesZqTaibSExp0vQTuU/If+xU99/anjlC9sL
	 soFf9T9IjH38S1kJL9fuTjy8hh3ja+CPXId2lvl5r8Kftj/0kxXc77kCYoZa71v+22T0M
	 KM/GP8YcX/Y7Pum28iEM4fGbzkMz0Gq1p+LbY2RD6KEhMNZdagPbhjM9a7r2UB/yHMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XmUkjWOA;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29929606A689
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29929606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XmUkjWOA
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4MA04096716
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:17:29 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=iTFg+ntZXXQPoQDYiPqzzJ7G26nUhqGFErYEk
	DrsXDY=; b=XmUkjWOAZ131WiZ6oN98nX4Tq5te8d6XlcpdBiwxYjlrVkOHYup5s
	+a7rRQ/IWmBy/vS8zihylAUV7UftB36QOGOOnvAj0toZCzms2h/ppD8tlaAAQPdz
	ndmVhYeBExlIZszZmUkIMjPI6FNa9INJWvdcN4if++8rA9Rj4XbVqD682YatmOUs
	Se/CBZsyavUvWctdzCiQdV50lpa/mzaw1hV/xRJYQQtFthLZOPR6ZPC871GTo5W+
	usKTGNlhqjjwnFzUJljMsdLhPz3/ahZuYfnKwl7zoJuL71O+V3PQmChPVbgfLKWK
	FzWbBvPzuZN89fWa1LvHT3dckNStUVR0Q==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jkpxd3pdh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:17:28 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so938410a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:17:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531448; cv=none;
        d=google.com; s=arc-20260327;
        b=ULe06tXvExo9o52VhPNu6gZhbb37hUt0qxkwINczPn2c5XSohLp2vpgheGiO5YFRf0
         FutgWge3lfDcDOqdFWghbChc4P09QdeP9XRYrIKmFQc+xIbiGsPdfAdiRrU6Y4iSuRlK
         fB7WPOS7ZzYDg3wXq/x6+sI1HuC7bOh4X0NzgVsNiB6YoZE25+Lzu39kek7cOVWJQ3G7
         QhDiULiUp1VJg7xX7RHupW/YekUGdgINaMDmhGv845VvuphXhk5bY6wxPVCAD2P0AP45
         miszvAlI1wKavdMkczeleaFFQz8rr1wmk5roAJYqgH7vhUn7CLCpbwhcBQhCUt4BPITR
         B9LA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=+TCoqX/BBAWiu6KmwDBX94ZKwe3I+p0C3bSU8K+U2QA=;
        fh=KHJPtqK38Q3WIKzTCnv9YMA6e1PV16tI+abQyOl4hEc=;
        b=UJqJludD+D3mnrC33bSyVZWPMf79iERjbcWqBU25hp0UHW0u7KEfKH1m9ZnPcPAis4
         dTRjiiKH/UfeK0HSYNoyL4RBnkRd2ZnDWGrgyCtLjW7Bd1pT3i4RBcB8O9tu9+QL1W9S
         5L7ri9Gr4A2YmgnEDa8f3LnEGFIi8jJ4UImO0leff+bdYV2ScOWSittbZdL97l3tKJMV
         +ElTDpZVjpTR33nRaMAtCUcvLlHUmp2OOZcKnqpousz1JOE+cHTzAiJ2H6COeDaAk4Fj
         TNZvHLUAOZfDW4d6693sDr6fdk+I+tJujCBUdCsHUzAc2c/yyfox8u0uwG/+uWch4grw
         IcyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531448; x=1798136248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+TCoqX/BBAWiu6KmwDBX94ZKwe3I+p0C3bSU8K+U2QA=;
        b=Y5X2aeIdw4iDT3xvef2Ug3FLfvJpy13hMAlNQe9x3X1l/3gefmMU8kRF0T5sWcVu02
         1FY14mzTXelU2M8Qsys48PnuCQfgj6NLpZ3Nqul0jexzIW0Z9NeEQMLepLRm3x0rLSk+
         kWu0wbwJazYuK+f+5YotCilr2Rsbsf3ZgDaxcf5pEEJnmZJUqlOjjUjgGUebYKOV9dg+
         p70C3QBzDJUBktRJRTAv2TkwhKWbt1Nb3V/egJfdB+otjLErqL/6gaIWbr0XYZ7usjV6
         mXOTlyqYXySyt+MtkY3Vc6PSURgUDnBWl4HBOMP1CJCu9HxKgylaZPBOdlhNsgM3eg8t
         7fmg==
X-Forwarded-Encrypted: i=1; AL+hErELpQqMmCtDcuHh7ATThTEvrtqGFz34fMsk5W5j4cDByOa4aCmazUlBy0X9olxToR+b/s4YhEJON+EzhwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBStosHwRdFskcS2Wjjt85F3aDMncJ7NGllwGL2gOYIyYQxroP
	TDsZLpHx9YJEF+ExA0zN0ErWeA5Pq2zEqPtegdZBMIcQtywTcTI0yiuE3uAv/crcdLa3ex2Q0mc
	owkD9cHKn+6LCdmxRhxBQR3OL1k0af2+rNahqaSWJpRuJohfJc2wRTBY4u9VrYejalhSi9dlTDk
	jzSnS8JNrxXJkA+7+d8zp6G9LdDdpDPoXyq8pAQgU=
X-Gm-Gg: AZFdTZe/EsKYeqMxwatPH+e4dINwlJqfWHMJmfvKHfRRBZFG1aEkvGCAmzgSxcNmLBn
	Gw5t28o4FpzK96ub1f9uodGdkvSN7daOEBCdOfqzrwJD8TgGjQauAiGKixawMS2j68BL4EiTXR4
	R4hyRgSzcESmSxVUtjlmg97lmzTqqNqduEC58e4/CKD9/R/Ia/x9qy5RizyWnnHY0vHT9CPa2zp
	TISTZcxU/q1ecQp88j6mueSkXX4
X-Received: by 2002:a05:6402:c50a:20b0:6ba:1347:5cf with SMTP id 4fb4d7f45d1cf-6cb31ed6ff4mr1276927a12.2.1797531447690;
        Thu, 17 Dec 2026 10:17:27 -0800 (PST)
X-Received: by 2002:a05:6402:c50a:20b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6cb31ed6ff4mr1276914a12.2.1797531447280; Thu, 17 Dec 2026
 10:17:27 -0800 (PST)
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
 <f783433f-e61e-4626-983e-52bb243fe49e@kernel.org> <CAEmasaVA2Q-Qffk4+WRccx6BxfWSgTbub-U+sRPbmSdsBoA2pQ@mail.gmail.com>
 <1c69cfb6-7bc0-4aaf-8722-2dd8fd75780c@kernel.org>
In-Reply-To: <1c69cfb6-7bc0-4aaf-8722-2dd8fd75780c@kernel.org>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 19:17:16 +0100
X-Gm-Features: Aa3M54odRpeKA7TvVduygS4_079ghREKl3DXioIkVdRa2mS-88Zas1KvOp3j7Ao
Message-ID: <CAEmasaWga9-7Lpf_nFThAE1A589vzxqU-P0T6=mq8njdvwisEw@mail.gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX86PYcy5buvFM
 5TqUw3tcKrxGtj8h6oO5a9mMmSaofgFcyhicd5frVqI58GJmKoUITI90Qu/WKlInT0gx2IM6CJC
 9RuwoowySmUiW4oNc2+zprv9rmUCArVMZ2IOX9l2vJlFISaC7Djz9ZNUc2Myvxm5TJ56TZQeAss
 v9ilMv6qJd432ckdfZpJItVwjD4yHnIuc6HserS5mnK3wuQ0XA1pi/voVUeaZaBycphuwHoyv6C
 NjHa+veZAHLDJ63ZLkAJ4jvuY4qYGI8D0S8HNtCmO0iCRVQmufAz6+3KQ2Oug1GGcW8l0OqB/x5
 hnJ2rODCMPASDvUnT7/4qhOae2GjWq8Et+9UP9BWLyzVLFMf410ZgGqvrqyjGKvXSRhsssKk0OZ
 +VOMnrvtIDFx4vKqkBjZCFuHDjvHBaBuPxtmXYGyBse+Lp1zMfomx7OPOUSwqLdeO9fnTnbsygj
 UtcIh5FYZ4h2IMkiaPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX9TAofqPBst8d
 oYF7DMidFx3c8PO+Hb9Ri1BBNvUKJfKmKIqYihnjA7jGhmdf3sm11qKTPFEqpZp2yVYpxo4T26B
 V8Re0nLw9dlYN094YKDmlpWwLy51GWc=
X-Authority-Analysis: v=2.4 cv=a9+lZkSF c=1 sm=1 tr=0 ts=6b242738 cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=VwQbUJbxAAAA:8 a=ryU1XuhjH-UeJikQ4tQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: drO7_Bbz3bA6MBGfOFkmAmIGG1OlUPjo
X-Proofpoint-ORIG-GUID: drO7_Bbz3bA6MBGfOFkmAmIGG1OlUPjo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

Hi David,

On Mon, Dec 14, 2026 at 11:06=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> >
> On 12/14/26 07:59, Alexandre Ghiti wrote:
> > On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> >>
> >>>
> >> On 12/11/26 15:15, Alexandre Ghiti wrote:
> >>> A zswap writeback buffer displaces the swap slot's workingset shadow,=
 and
> >>> a new shadow is minted when the buffer is freed, at writeback complet=
ion,
> >>> or by reclaim if the completion could not free it. The slot then looks
> >>> recently evicted while it holds cold data, which is why it was written
> >>> back.
> >>>
> >>> Keep the displaced shadow in the buffer's folio->index field, which
> >>> nothing uses while the folio sits in the swap cache unmapped: it has =
no
> >>> ->mapping, and its swap entry lives in ->swap. When the folio leaves =
the
> >>> swap cache, give that shadow back to the slot instead of minting a new
> >>> one.
> >>>
> >>> But folio->index of an unmapped swap cache folio is not always free: a
> >>> folio shmem swapped out keeps its file offset there. So use a tag on
> >>> bit 63 of folio->index, which a shmem file offset cannot reach on
> >>> 64-bit. To make room for the tag without reserving a bit of the shado=
w,
> >>> i.e. without requiring that its bit 63 is never set, store the shadow
> >>> shifted right by one: as an xarray value, its bit 0 is always set, so
> >>> dropping it loses nothing.
> >>
> >> Yuck, abusing ->index this way is really disgusting.
> >
> > Ok so what's your take on this issue:
> >
> > - should I find another way to use ->index?
>
> I would definitely advise against overloading the meaning of ->index by u=
sing
> magic bits in ->index.
>
> > - should I use the zswap tree to store the shadow (cf previous versions=
)?
> > - should I wait for vswap (but even there, after discussion with Nhat,
> > the issue is not easily solved)?
> > - should I give up the shadow of a written back folio? I mean instead
> > of minting a new shadow when the folio is freed (as is currently
> > done), just leave the slot without a shadow, so that the refault of a
> > written back folio is still counted but never activates it.
> > - any other solution?
>
> I am clearly not swap expert. Which of the variants would be the simplest=
 one
> and wouldn't require us to deal with things like "On 32-bit, a file offse=
t can
> use every bit of folio->index, so the
> shadow is not kept there. "
>
> ?

As I answered Kairui, I'll dig deeper into ->index without any magic
as this is the most straightforward to me, I'll get back with results!

Thanks,

Alex

>
> --
> Cheers,
>
> David
