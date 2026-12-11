Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796976043;
	b=z7yGdmN8AuMtvUC09tux9k02dcbl4BiKEBlqx3yZy4jdkZQkYoPH2yS+nta5/+JDlToM
	 /2+9BBHSMNeCI5qa3Depr1Gm1GPqre3U1XPI5skc56kI/X+CHOLu7xNSwQXOuwadMoInJ
	 TietOX0skC8f9TduUwUN8vewfCNqRF3DaFCckxTtu58v0nyjP6hDzBxEqPVZSXU6NpCpE
	 hTsaNvl5NdfvtHKtcVFbN4joxur9BrIAuBddzjWtMBafjfNU3+aBD1+vrbmxBd4/7L4/9
	 pQwOmxtTsa5OsDhumQGBJf4GiQGVP8BRvi8DIaLxpNPx9mRO2wj3aERVtRtPFLx/gNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJRaUjPc=;
	b=t22BvYHukucell1TX2tR+Ww+jagyW/eguBU2yeOYe4QbnQZHf+GOnafok8thqWSWDYQb
	 tOBeTf8jy+AjXQU4iBZvh2z2JHXWdDzMKLiK5AKTEmnGicyMecSOeLKesFtRYh6gGDRzd
	 pIHauY0Ssx7177uGcGf9DOSHEZwM9JSFPbTaVXPmfFshfCll8UhLoSm1y1198vZbfNxwL
	 Ek1v3XwbE5TZYAEIBukw72+97Qk3zvmmLgzyyoyVLIN4hf4wRjcfC2twmjWQRQXJTNa1V
	 MsUe142VhS1r1rdbP1ZmxtbOZAJFC+gFhpv5X6QxAwywNYPoN1xiGmr8I3DLDPZlkDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="f/U3P0I4";
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C1A4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C1A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=f/U3P0I4
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4tUYZ2654065
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:00:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=B3Yp7LMp1v+PFXEavrKAYv6ofzuPzFHV99BGJ
	RaUjPc=; b=f/U3P0I4yME0f/+waHUuzOLw4+5N4zsu8bsbYrXp2kvfR9vRes5f+
	14WOLLslFIWpmMTWePqfo7wlNLgs696jox/8Fqftuv1Hxuh3M6tvt6YaSnXbduTz
	YU8AxhM3HHX0u/zP379Yk5gDvIYdlS1ukEFi+Z6+frRoDxOOqmUbpED+4LpXOxPN
	83qiWnFk64kNm2sdgczR1nY2Ky1UsY3v5GnfuZq30dxYzFhRg0HWfm1b1vBRv6DH
	EexlLZgHEBlDzALho0J8b3ShZLISukcX8nLAm/jz/B9HMWT2bSk0bcroLtMRrlTy
	SN2o3xqdiwgGtcMkYGvyLmr4vv8bHCfUQ==
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jfr3786th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:00:41 -0800 (PST)
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6b8b0fffdb9so352757a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:00:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976040; cv=none;
        d=google.com; s=arc-20260327;
        b=ECOwPPHV4MQpw2lYNtYXh/3EE+FZLk5zj2GIBC+hsrZI+7hQu4+uaWKnQUeUlz/YOc
         uBluj5BKvP2QrhC4+RLs2zhNE8643NKTQAs2cZju1YQ6rpS5XUJCiX1I1e3z8jhlFjjP
         3Adscc8UjMwmLgv2TFrpI42eM0NVYOxxKwlKxKuWgy5Zl7ACk3SeJwjyCaNaiE/fWHku
         Sc5xeITw4bpCq+e75SMM4kLzBh9H6GdYVkCC16d7AVpyGPida8u1WzVXD5fS6ahuABuY
         pCGqwcupahUy1QCv4VA06p50/JfmnrC9utA7XHFN3DrI/CF84vwJ3xfjJYwtTXgHugzW
         XuXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        fh=dV1uEeP43mqBd5FKH2894+QjB8PTalPg9+eprKzP4+w=;
        b=NSeloO2eekeL47d8miZozfpjffmqKjPYmYREk3E5wp++QPbMrgKx5x3N21zIkpbfmV
         NSib1DCrqgp0zTShh4/bfItKt8If3z/oWV4JPG20GLIpb/ZbXmk7/6yysfJ9DcbWDL9O
         J5XktMJaRwgIDG8zT6atFIHhPlD7jIvZEpmFnKri/CKj4OHIMK57AUzrXZqOQRsA0ltz
         NRhvwQi9TNKvDhIJoONm4RcbQq7OWTPxt7iUVr95I0y6BceAUhra50rkM5VQxQfpF1xN
         XXaZ6bgJAiOUB7CIgK2Xw7LnJQupYkQwUIi3zLnYa/vfYvbofXffl3ErM8jM67dz+2nm
         qhqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976040; x=1797580840;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=STs3jm2EElTwlSjBXI7td8nT1g/eZiNqhZ7ssi88XrI=;
        b=yxdi3mYfY5kreGhc3K7ifV+1MtsTy9qr7xTEnjMfHtdC9Ud3JgqKgNS9cSV9tQnk7k
         C6aQDg/8c22PzdxMmbtm9izXPOcD0AZJbzzpOW/oFo3wbefE0X2MgLZot5G2Mce0Aoke
         Psv0UIr8LJtvSCIweru0+WmVxPNJlO2cteqDnMACwGrcRLy7aiM6kxj4Ouz6f9KV7QiV
         2eAn5lHv/3mG61COUjjcFdPkm7xNALMz8zIy88H94KGDdfDfnm4oZUFy5XfuGlRJiu9h
         2+k06QouxwWDElKbE2FKZQkyxc1CmdQtrrfn9f7ihWE921Wj7+qFWBBcWpCZrUkqtmn2
         5Vjg==
X-Forwarded-Encrypted: i=1; AL+hErHZF7XbTHt4QyTY+PYFeRsikqdMuMaUdJrjA4DTuZcNcjFFn4usWxX27bBoSVRrssf5k85/etKxNqwBaf4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGNPbmbK6TIJavKj4s/pk1Q76UEnJwHsYsdIWVPIb+byd+s44O
	QZCxzKRcbal7idMW2z7KtQX6tWZhpRYoKybrq7eNAA731EsclHEKrTSpC5zLY09LaJUS4i1uc1C
	SwL9lLW+/xwBTAtLiBhmFt1sofbJYF71tQsA6C5GZTfWVeij1vh17QivPh0xq8X8uCQ41rYMeuT
	3sl4Pn2iY6b/7CU+JwAxHiqYkOIw80PmU1oYzYIQk=
X-Gm-Gg: AZFdTZdYfM9V60G8HXcCr3b4IhHpyRt8UYeDqWHVoFkMjwSBtpGjRwX5sAzDnnj/UId
	cY+XjRYWfMDhFvY0v4m4cZqI5Eo+DApSougv8xxnSMtWYzGNXhdtjn6szPgUyMxjIv98v0vZWCf
	ZSy5h0AriB+4sOXq7qLNntLRp4ULZbuPRgjIDHPHiQYef+tGv1QRwwCcXPRu4NKIC34mnB72den
	BN0IXM6KSmsFZDdsQ==
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id 4fb4d7f45d1cf-6c16caa579amr1186287a12.28.1796976039763;
        Fri, 11 Dec 2026 00:00:39 -0800 (PST)
X-Received: by 2002:a05:6402:274b:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6c16caa579amr1186262a12.28.1796976039206; Fri, 11 Dec 2026
 00:00:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAEmasaULEpetxxiWCPJuvMHsRQ+4tvCaNLPRC-PKjF4NWMFz7w@mail.gmail.com>
 <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
In-Reply-To: <CAO9r8zPq9fzQba_BOd7Pb0LFaoJPNaOzu5swkXC+phpU0SgEBg@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Fri, 11 Dec 2026 09:00:28 +0100
X-Gm-Features: Aa3M54qT_8VmwGd1ySl-8JbOTE4jAAoBl_np7Tb92eYZfzFUCn0AfbDkXZ916gE
Message-ID: <CAEmasaWKJ6=Nnfcm2BzVcNxe8jvHo=rUuYR4r9yC34KGGYB4JQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
        Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>,
        David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Chris Mason <mason@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfX+zU09n8HS/28
 W0kDaERpuJ6lVehLI9bcAqJxCsX8l5lrbtH8Cu6WoLyX1zmAScPbu1UFSylL6pD+j34+g2nrPc4
 FU5XIurWtwa2+pSe6EMV4NTIuv2gjwCXsGoSrBNScKtYMmiADOe5f4Zh7wkyIGf6aFZh4hWdgY8
 dNygRZQb7UnVXOCqlZg/CW1Lj01KW7hwursr+T3qZvr26MikhdTJOZ1hbthFS7OHU7PXo18wuiS
 5082zU5bTl/1KecFO3eLRr+CFrOwtv1Kcu6B0Ieo/VrYrievGcDON/vZCNwixgS9mq1coKiS+qy
 RQS68eoW/D21PPcTt+GHDg8z/49Tp/l0lvTGNe5KrgfbeoG8okn12HUr6djzHPmvzQt8mqiRnOw
 dJi9NI407ngDRixxWI1r/STDwr2EEdZX5cXwRy2Y96py5YfLZfKRBhPMrVEqKkff5DNzwZMgy+6
 eviR/ppTvPausQlglJA==
X-Proofpoint-GUID: xAQobdcoFc1r-yFCDi1GH5n4aStgbJST
X-Proofpoint-ORIG-GUID: xAQobdcoFc1r-yFCDi1GH5n4aStgbJST
X-Authority-Analysis: v=2.4 cv=f5bdl+yM c=1 sm=1 tr=0 ts=6b1bada9 cx=c_pps
 a=CYpx6mtW7qE8U/l5VCnCPQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22
 a=VwQbUJbxAAAA:8 a=4OgE2WNpP8yww339eGMA:9 a=QEXdDO2ut3YA:10
 a=22KAYETGZJnyhCxlFjxL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMSBTYWx0ZWRfX1h8PMPLsSaDS
 SP7LJed5dVvO3lg4rM9s0yz4wZhskVjx6OxxgEus5QctQ852l5wqh8MArAjcJGMO+xzcKpo4Dcu
 WiXtN1sfvlIsS2NitqxYstDiaLL0CmA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01

Hi Yosry,

On Thu, Dec 10, 2026 at 7:14=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> >
> > > diff --git a/mm/zswap.c b/mm/zswap.c
> > > index 811e240d71c8e..75635319314a9 100644
> > > --- a/mm/zswap.c
> > > +++ b/mm/zswap.c
> > > @@ -1094,8 +1094,14 @@ static int zswap_writeback_entry(struct swap_i=
o_ctx *ctx,
> > >                 return -ENOENT;
> > >
> > >         mpol =3D get_task_policy(current);
> > > -       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL, BIT(=
0), NULL, mpol,
> > > -                                        NO_INTERLEAVE_INDEX);
> > > +
> > > +       /*
> > > +        * Avoid OOM kills, reclaim will fall back to other memcgs or=
 using disk
> > > +        * swap if possible. Otherwise, an idle cgroup at its limit c=
an be
> > > +        * randomly OOM killed from writeback.
> > > +        */
> >
> > This comment could be a bit clearer by explicitly stating that only
> > non-reclaim paths can cause an OOM, but since that's already in the
> > changelog, it's fine.
>
> Hmm I think the key point here is to avoid "remote" OOM kills. Reclaim
> paths happen to avoid OOMs because of PF_MEMALLOC, but if they didn't,
> I think we'd still want to use __GFP_NORETRY to avoid them here.
> Otherwise, global reclaim can cause the same problem and cause an
> unexpected OOM kill in an idle cgroup. Right?

Yes, I agree, we wouldn't want remote OOMs in the reclaim path either,
so your comment is right.

Thanks,

Alex

>
> >
> > > +       folio =3D __swap_cache_alloc_folio(swpentry, GFP_KERNEL | __G=
FP_NORETRY | __GFP_NOWARN,
> > > +                                        BIT(0), NULL, mpol, NO_INTER=
LEAVE_INDEX);
> > >         put_swap_device(si);
> > >
> > >         /*
