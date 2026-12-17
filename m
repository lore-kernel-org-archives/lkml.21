Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797531351;
	b=3ulWQYzOBm+kwwwebk+YTcjiqpr69jY/Ww0hPCQnHLTYYTI1pA9DJHoyiB9izpesxaK7
	 74neYLJr7QDr7685liIrC0SdgQOq1tmlUi76fbDIgg6l+7owHtYaZgoCGrT2uofC2aKTV
	 BBm9QCnHDZ8cGg4+bvdhlaHYNyT42pxKZexMjl9cib/UL/7tCCEtOPVcwTdtz8EUj1L71
	 VVZWIyd0KIMBqI6SyincAV52B0CH7oTn2hyhWrjlry5p9vhxFHgSJN+ZCWRiEmGhFM+dW
	 Gs0XzVuepZh3eFpE2vzunNWwTTpW7xiUC/bizSxyihuwJSmlHtPOTl7nX0LHMjXFLSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=RqZIkDNV1xsqtQOPXWFvm/N7Dt1C/IyYlXTotB7N0RI=;
	b=DP/AfCTVoK0Hq/2VFyMpgbfCanr+4kQklheTuvkYE51g8DaD2C42+Hcv55WWt1Rre/t7
	 AQb6DEob9mTGgnaab84f0inhVCEdtJ1DUyACUm0QbFMuPOxSaHn4UDyUWDVz7nsM3DkJd
	 vbcQ6BtrI+idsvStUXyQGDc9HucHVTIQDnrwg02iE40bmfAK9B2TVATbS3fodQa0BUJtH
	 wHyYk0r92fN3fDGYC9xRqiH0vlRp9ogHGG8t82Ppopr7z7sawl5r/b8nQ8o1h5eGfoxrn
	 dO8XYlCSNSout1bLgLKNcHlvoA1VyW8L2W3rhlCM4+Ti7gOF6kMR15tvNOwmCpaW1DQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ilrKO1uK;
	arc=fail smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD86606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ilrKO1uK
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH4TjH2010775
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:15:49 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=RqZIkDNV1xsqtQOPXWFvm/N7Dt1C/IyYlXTot
	B7N0RI=; b=ilrKO1uKvVBduxu/baImhrbSfFzW+kIdP6Czz0xkqtDw7NQ30l5O/
	YPV+6cWDrFH+oHYDFCgxHCcJLR9uY2aXDbMPYPOwqw4l08w3SspK1fDPdORquww7
	v9fHkryiwskCRWic9keFryZyjmzbumVAr+j4WOrkXhRBW88N3vaHM9rC5aRmyTu0
	AFD0SUpGB0Kogo3UI5zfOsOXYpSSAvtjLeiCji0uKgI+I1xOmMdTTLRrzufuV0A0
	xqQIY4+U4+E4h7Dx6tWyQFQ6ENoseWNE9gwq0Bs9uNYzcZw5ezYRU00bxtzo6Xzl
	xrnLFTQLFH4D+MMKTzezfwo2HwRPBdIag==
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm85uv9jv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:15:49 -0800 (PST)
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6bc4889feefso887250a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:15:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531348; cv=none;
        d=google.com; s=arc-20260327;
        b=SrwygXVCSdb3mr/jLEhkETf4hlNwnsc99U2MNhGm9IjeUaowuN7NWn3U80j63dhFte
         u8pAEr7OklZd2J61r/g5yjkhf6etYqRhET/8c7Jit/dNFwquaClJI37j6raAQt3effyK
         5nenCHrlD/kvyofrUDMHf6WGMgi8QKAIAzpliBAwcGZml3fERRQVVIjqBmpBJUIGZL9Z
         eXeHLWaiVUZWWPkRwr3NMmrFTw4KCwNpdCbskCINp0Tgo3+FfHb3AOMuR0Ul/U+d0qI3
         nxwJQAyeeJYJYjE9bdtcF0L9wJL4996eqZTe9pYN3SNQqjha6TrApp2Pj+Vy6DOzkj9X
         jDaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=nWi/WwbwUqq2Dms4JozDUJpFEwBsH1OiCFtRqdsocvI=;
        fh=o9n9ktKYDdog6Rx8ohwxRGAGgswdxhtgs26tYObyGfc=;
        b=sJbhq6PtnjcbXCDAlllqEEklvEz2eWpVgJgQeLuHdelsiFc0/gWdTz91aXiRCLgufn
         EFo3rP5Ob5RSagFqPYRXANguYV9UkZDvqx4OjKzDtCxIWOclsuWBa/0kzorp9AFQXTuK
         ibqf77OOlQpXglpYct+jQYzXYzcQzS+rrhuYFtgWkYJJoQi6ube9j+sbWR3kMQymm9sm
         A6cJUXtJPkr9H/j9Ne+Alos9jgJrReGpj5+e7IAUmP7sxLx2fHtkfptc4zlqGOKrqC7n
         69Dx023nD/+vGplH16q8FLD1JTr6MaRt7Or+wFZE4PXukVadzeLpVslvyhcNHPclk8kS
         38LA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531348; x=1798136148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nWi/WwbwUqq2Dms4JozDUJpFEwBsH1OiCFtRqdsocvI=;
        b=2WeaftAtXZ3dJyj2obncf3vDLKt80gIYQRzVGWiM+jiq81N+8JFT03tQ2uXTooegsZ
         AHRhKejsorRDJGIM5pV75wLefe76uXCexf20omyulTE40CwYuXWPX36mib7ZnHk4VjNE
         OWED5pu9faMvQtQ4Q4djGPG8IjydlNXPMwkGChL6LPI5Yq5wcTc5VlGzcQRwdC1AGC/n
         Q6tVCpeSiThqPXVa2z44ojhdL0zIqm8T/N3djIMHe1rz/IZAEJ2RdLQA85RynXVFHOYK
         8GeplipkvuxiR6r0/PBSEb6Gtj/n/vgQBhIdN/Gutdpe7lOF+Q9gNHknSv61H823ihtu
         EghA==
X-Forwarded-Encrypted: i=1; AL+hErEJVU+vh/VowDNYzwRs+SqLXlS7dPnqfcCkaYrKn4WwNf7FkF7xW6NLDr/6iGu2X+Y/0VzFb1Ap4EN32rY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqi/e7iNHdLyM5R6o6x/Hk85KPsrRuAQsGsWx6dsbsDLA02Or/
	m87gq8ED184WnzOYBarUnrZ8eQVH0hX/eU8e9FlH6av1ASweO7IS4PZqsP9lEShudVgaweaMEOT
	MtYs4zj+1B9w8UQ9OaSd//IJXZHcKG5UAk/z/4BOtwdFHCBUmshZ5H8pWowm8MvG/9hBpqMbbx5
	HCAvCAMNruT1SoNtBXggTt9vqMhsTwOSfbs+dedeM=
X-Gm-Gg: AZFdTZe9qXO8uREtW8pT6FFuQSNLKaF7STjCX6tE4vlI8mn0YJEPpDrRLZXuYoV+X2Z
	FNTo95shvJ1GPnqOZXPcMh/QUoRMIvFc14Mnlcm/vBQgD14G5dI5ynDjOjGHpNehHKangS0GWfK
	2gud/UtVEAiBF/aP8oZH/Q0GqEQZmXzD0ouSHaR8Y3DfBZJdggZiZeM3C06jEseHCqPS9YixFec
	K/OfNkAZlb3EYP5d61Q2O6FNIP7
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id 4fb4d7f45d1cf-6cb34d8fd0dmr1703675a12.7.1797531348120;
        Thu, 17 Dec 2026 10:15:48 -0800 (PST)
X-Received: by 2002:a05:6402:1d53:b0:6c6:2dec:7013 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd0dmr1703592a12.7.1797531345884; Thu, 17 Dec 2026
 10:15:45 -0800 (PST)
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
 <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
In-Reply-To: <CAMgjq7Df+VP39HdY4Eo=cGOdY4cPNP93Vq3PEviqvM0wLEHToA@mail.gmail.com>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 17 Dec 2026 19:15:34 +0100
X-Gm-Features: Aa3M54o9iJWO5di-Eb9wszMacTNlttUq6cj3cRP53vAZFPOvcXkVDzKBjPNzTD4
Message-ID: <CAEmasaXmS+Pv35-giW6nvQv3aQ4A+mjXz_AbQYVaH9zy0V1mDQ@mail.gmail.com>
Subject: Re: [RFC PATCH 3/3] mm: swap: preserve the shadow displaced by zswap writeback
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
        Alexandre Ghiti <alex@ghiti.fr>,
        Andrew Morton <akpm@linux-foundation.org>,
        Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>,
        Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
        Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>,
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
        Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfX2FAOUpJGDb+h
 rqxeBIqqg4WwoQLt2o3Oi/9EXZG0LUF6hkDg1KwExWFHyEq6gpfwlWwgDLnMqajcEa+GZMblz8x
 N/0XgG0iKY1oW8wjqSOpx8K0HfedHfw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MiBTYWx0ZWRfXwo+21jSE7gUx
 J+yLHpzVNY9qACxhHNk3zfc0IrexdmiHR4PsrydqjXJjVFGNZbKEReg/NW/5c1wCen73VsC9LVo
 pbhqfxVQxe0H8L0CPV/QzBljtO+6m4dBiS+TGwJYCcmap6Htls/BsjQGD/9AXgT3rR8e50lsALP
 o0M5IziXw6IJyOm8D+HbcrlnHMGMMhGdoPnxb5igGGvJU1Skmab+pzQtLKRWrvI4Pw9b/uY7f1p
 lAGWoUoV3vCnaW7FqzyfHEZ2pCUK6y7QJubFEpyc84zoOsIFCXlu8ZynIquFEc+REMuYlWn2ZbV
 q7kFFYcE/QKZ2xmZGEkPThfmDKc0Xatdq4FwUP+QLAUfWRgYqhkiOg46nKlnpA9F2rV4Hm7B+li
 CTV6TTgNTDjcaolSgxZfvXlSX1fXiafkOjfbs7dA0o5n5HfraaA5JQnrh1wHeddwoI5Qa9a3iFV
 YDhkUZCetwM3y9Xdz8w==
X-Proofpoint-GUID: mamNJ5iiWQ69P5KhkwEptPinRHWTXvfq
X-Proofpoint-ORIG-GUID: mamNJ5iiWQ69P5KhkwEptPinRHWTXvfq
X-Authority-Analysis: v=2.4 cv=Y+ttIReN c=1 sm=1 tr=0 ts=6b2426d5 cx=c_pps
 a=9KvDgq78n9V61H3VJbnhTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=crHB47gyY4rKiduisYu9:22
 a=pGLkceISAAAA:8 a=VabnemYjAAAA:8 a=VwQbUJbxAAAA:8 a=dRL8G1bYXlyfdf5bYFAA:9
 a=QEXdDO2ut3YA:10 a=j5kO0B45gQVIxiUYEfTy:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

Hi Kairui,

On Tue, Dec 15, 2026 at 7:20=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> >
> On Mon, Dec 14, 2026 at 2:59=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.c=
om> wrote:
> >
> > On Sat, Dec 12, 2026 at 5:43=E2=80=AFPM David Hildenbrand (Arm)
> > <david@kernel.org> wrote:
> > >
> > > >
> > > On 12/11/26 15:15, Alexandre Ghiti wrote:
> > > > A zswap writeback buffer displaces the swap slot's workingset shado=
w, and
> > > > a new shadow is minted when the buffer is freed, at writeback compl=
etion,
> > > > or by reclaim if the completion could not free it. The slot then lo=
oks
> > > > recently evicted while it holds cold data, which is why it was writ=
ten
> > > > back.
> > > >
> > > > Keep the displaced shadow in the buffer's folio->index field, which
> > > > nothing uses while the folio sits in the swap cache unmapped: it ha=
s no
> > > > ->mapping, and its swap entry lives in ->swap. When the folio leave=
s the
> > > > swap cache, give that shadow back to the slot instead of minting a =
new
> > > > one.
> > > >
> > > > But folio->index of an unmapped swap cache folio is not always free=
: a
> > > > folio shmem swapped out keeps its file offset there. So use a tag on
> > > > bit 63 of folio->index, which a shmem file offset cannot reach on
> > > > 64-bit. To make room for the tag without reserving a bit of the sha=
dow,
> > > > i.e. without requiring that its bit 63 is never set, store the shad=
ow
> > > > shifted right by one: as an xarray value, its bit 0 is always set, =
so
> > > > dropping it loses nothing.
> > >
> > > Yuck, abusing ->index this way is really disgusting.
>
> Which is also why I did post this years ago :P
>
> > Ok so what's your take on this issue:
> >
> > - should I find another way to use ->index?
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
> Just a idea, can we give folio->index a real value when it belongs to
> swap cache mapping? We call them mappingless now, and we have
> folio_mapping -> swap_address_space, make total sense to me that they
> have a real offset pointing to where they are within that mapping
> (swap mapping here), just like what we are doing with folios in actual
> VMA mapping / File mapping. And no more magic bits, actually we don't
> need magic bit to begin with, when the folio is actually installed, it
> will have to reset the offset, right?

The catch is that some page cache code reads folio->index before
taking the folio lock (see find_lock_entries()), so the swap cache
cannot take control of ->index easily. But I'm looking into it, trying
to check the current lockless readers and prevent new ones in the
future, I'll get back (I still think ->index is a good solution if we
can get rid of shmem/32bit oddities :)).

Thanks,

Alex
