Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796312206;
	b=jboKPFwhvbL51ZTMQ3P5+QLHDzSAg5e6S/udZCR77GIQUHq0ms64qgP5E2CZCPGPvv2J
	 nc0pXE1yzPLtWwibllmxlznAyNqpDwKgEQH1Dc2CcTsQ/HNS1bH3bZ1h8aDP3ZaFaTWVF
	 aDk5bp5GaDq9nYWQ/i/q/DV2XO5nChS3IjgdkmF/IbqpKftlyyuEb198hnK8LKgJ0rd1W
	 L3tlWFKvIyJglPljg3fZ27RhwTE6LsKN/dxHzb1O5RpaPbfkyMja6NE7Rxrn983XVsy+S
	 QeKUn45GsPT32c4Cfoi/J6g9zBOx0m9wG0xt4SnAmKlmcuX9qoFu5sXa937gEiTLlbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312206;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=oM5WrcV7gs0aW3tjeHSBePiMwmpXIAdjS5LZXDYM5qA=;
	b=SSEDD+kXTSypOiD3DqhBj8V+0f85S7ooVbW8pLL2lh4mxwemuDsavu3euksne4MtRJLX
	 1E1mGdfPNaXjvz3c+6p2a/1F1d9ofqvbGpJYb1tzwpx0KPk+tXSk2i/99JCX9Sqgn+zHZ
	 gjGZ75WnO8RORkB0ISnBbedK5fdPa2iSvuWB30FUfOgpJIwGKILTpkQECgAOhUAwKCaz/
	 fFTiThtJE2SvCTVuzChoLA3gd9JedARPatg1nRwFuIXP3zukl7XKnfo+PBea0NBASJkxx
	 ysIglgx1+odImDPX4Lrr4TanHnA6tAb/y38maI5t3VMYS1gP0Pq3HWEB8nviBs+vYOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RsIYNleR;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0281F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0281F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=RsIYNleR
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EuDTp313735
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:36:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=oM5WrcV7gs0aW3tjeHSBePiMwmpXIAdjS5LZX
	DYM5qA=; b=RsIYNleRwEKcOlyc2tHtEdqvgJDr980xN3lCWDu0T0wf+EVx+Ewil
	NdLjgvT9ykBGytc14LPTMucoiEOvsQZv/9ngog3LwyLjmUSd23eNFjw6iAYlOzJ1
	lzGrWbBY5hdqVMeOoOySWHMrJYWTCmaNqUBUpXiF7HrqPf4HR0XxOFvSq3i5tapu
	MmhgelGorCBHBiCsfvGFY/n8kfeVvQ+wf8S38brw63d+0UH8L4Um90e0n+csOhVZ
	iv0lIEIhMZHTZqBUnUKDSu5YiTwtE2wGCWHchwGzJR5WO4hnf2yAHii0roEZoi2D
	WdMUwyBWdfs675OkskRF5E5CtIngcXvHw==
Received: from mail-ed1-f69.google.com (mail-ed1-f69.google.com [209.85.208.69])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jb4crjbjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:36:44 -0800 (PST)
Received: by mail-ed1-f69.google.com with SMTP id 4fb4d7f45d1cf-6ba63cc6d3aso5490606a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:36:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796312203; cv=none;
        d=google.com; s=arc-20260327;
        b=XVdAu6umq4HOx/s47GawIwouLBe7vxw+hT2pxsKWIVKmIIQyGzDF8KHILh0vDn2nQ/
         6p8iw2/OESqcO8F7Z6RNp7GnEFwxW9pGgipcejh41iPiKZiGcLAg+homlv12bzpvIKKk
         7FN6EYECgTo44kdfNTKexXscSevLg+rjRLByyT0NZXsa1HwbokoRq4wUa+2pcDvYRz8J
         ABi0zQAPrKOXBpddHDEuq0h6/DMjlgPzkBrwZFYnh5Kb3nYFoWugcUUznUS+GXFHzGQa
         ETmOO+MkY0FaEvc1xrLkbH+2EF9ZJzzlJEq6i6m8GKBpghv3RWwAauUhuUWn9r6wY1X+
         5IyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=1haxmyBbv/KIe2DMDsvQuySU4RyJ4MfmvvpHcRd9TvQ=;
        fh=2NvR1y8jCIKhdqSl1smQLHAfV1nQ/4Q82aEbYMJDmGk=;
        b=ojTTIom5vLK+ghUyCZQoN18++shszOlTMikNNZL7AE7WAL8W0vVfoHUH0HIsLFVV1H
         +5l5PDtjKFCDGmNa7nYvNJkjWFziTlZYgGMjOuNzpqFS1HPZgfMKcJ3YJLmoDjf/liFn
         9qNM+CAp9bwd8bX6T/rWh8DV/NeSoYE9NQr7AfUT6ETObfUjTjNoX2OvCZi/I4YFvi9u
         S+FdK2liap++fP4nH0CF4g44PgNLO4/d0b1UiEDjgGD+lGXgFFDITeNFtcoTToGMUSnY
         l/P9XZdjbbWvVne+VODZSMFffUV2LdPWFnFZqW32mGIXNRtO2aeyphkNsV/e7NqF/OmE
         W03A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312203; x=1796917003;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1haxmyBbv/KIe2DMDsvQuySU4RyJ4MfmvvpHcRd9TvQ=;
        b=UG/lICgR+q1qJFcvSV/FZMF1zc/MmtwTQsqYPPQQnHVZOF3R84jyANQp2rdJvkJDs2
         +fQwd1iQ9WcFfl6+kD+6AWzmqz5t2q8TPGQoS8sNcZMeyIvemcZ4Bg9eLy7iE61Dk18j
         R7GusJiJEFdYvw8MqzeOiCy4FK62i7ECxO17SRYw8gdMq7DURjLVyIJakrAYZB3FZNnR
         NOnm6tVcNzxrtzqcFSoTmejlcI2PIcg/k46B6DH+oSDWgaNqiqOBMCjiCHt2IuFpgsl/
         86fivohS+2P22GC0zM1vrJKFhe5sJkYIwIpKHMvn+cgnOGnDIP12/ERWqDw7J94nej0X
         Hcrg==
X-Forwarded-Encrypted: i=1; AL+hErEErqj8p3hBcK3o83Gig9PxhNXF+Iy5Ga0tACYksL/PwwTnYiciv8CrHLSCRJx9CgEzK0/AtDI8aei/enQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7NYYf7TE3U4dV7S1wNH4rLPqbuUIOgdKOZ+opaMbSXOlqF6ae
	U0QbIM91v1n32l1RdqBSxwNC0wSPPslgNWayKwNNEaQsrCz+6vi5M58zoxMie4zbqfIZCxpVyPe
	euaI38BWlI9G9xv+86WAYz6SjVcgUTz4l43v+0ep26zM394XAtRcClTxcenwpCsOz9Sp/YlKueh
	7I2cVrhcjcgDKrUriGjpQKXWBeWrpChAAQ9htbZQU=
X-Gm-Gg: AZFdTZfl0TQ+cC0KVanKvq7ZPNIt5rcFhhAbIid2VFyQKDVdeIzVBHfWtGbt3x+nN4N
	kUDbSCbhtbaaM7wmPvGek86jIrCy7onDHGI+CzQuVSesBY94e5hAAek+tnCWjAgD+OKieGxAgLy
	tmD5DeRBzF3BunXl/U+dNQKrgUFVnObck9mW7PQzEupekI22Kjk102ipCABBf3tl7j4vdndL2ll
	4OqoM4UAWFBUQg4gw==
X-Received: by 2002:aa7:d351:0:b0:6b4:86e1:cc67 with SMTP id 4fb4d7f45d1cf-6ba37ea0b91mr23059162a12.27.1796312203156;
        Thu, 03 Dec 2026 07:36:43 -0800 (PST)
X-Received: by 2002:aa7:d351:0:b0:6b4:86e1:cc67 with SMTP id
 4fb4d7f45d1cf-6ba37ea0b91mr23059141a12.27.1796312202688; Thu, 03 Dec 2026
 07:36:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202102818.1317130-1-alex@ghiti.fr> <axBclzdTGie9Szz2@linux.dev>
 <CAEmasaW1OYAiUaeDHXzK+sxsD_bPFD1wo-+dPLJ4BzNffABkmA@mail.gmail.com> <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
In-Reply-To: <axGEZylbb6Xx2sbT@pedro-suse.tail5790ac.ts.net>
From: Alexandre Ghiti <alexghiti@meta.com>
Date: Thu, 3 Dec 2026 16:36:31 +0100
X-Gm-Features: Aa3M54rVF5HCAwQTsCm9FQTydnk8Kbhr3yWI3yCkRHGy5eG-1X6geh6EvnUdl7s
Message-ID: <CAEmasaWFDjgPmnjjPd788BtyJDECGpg+JY3ctR=jqgXv2betMw@mail.gmail.com>
Subject: Re: [RFC PATCH] mm: madvise: don't split a PMD on partial THP MADV_DONTNEED
To: Pedro Falcato <pfalcato@suse.de>
Cc: Shakeel Butt <shakeel.butt@linux.dev>, Alexandre Ghiti <alex@ghiti.fr>,
        Andrew Morton <akpm@linux-foundation.org>,
        David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>,
        "Liam R. Howlett" <liam@infradead.org>,
        Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
        Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
        Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
        Kiryl Shutsemau <kas@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
        Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
        Lorenzo Stoakes <ljs@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Jann Horn <jannh@google.com>,
        linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX7epUIfBEg6d/
 6gQGHqCbjIxzXSMbDlz0bXKtjLAQRdRWTI5xp24wQyOGkuJLvtHOMCfvlXpf/+jwbhWMg3VbPKx
 W5MDFwW288CfX/zpqkzj+SDGiX9CUj4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX4LodqGPl01Ds
 4Krk0dB1giaJHYeFrVjRU8f8tuhtxJpk+CsVmyiZi7Yor2OZEb8GEcv6155GEqEI955u92+oS0J
 bZHJ1CWd4Dq5A++fwIm7BqV2fL+OrLJwaFwx3lUoj6WszrmhaIiyGnrAYu7eaPmD/V+Dt8WbvKf
 zXa6Kn/LiuricAQiJbP09/UzQlSgGGEcq4CiKpZEi7mJ41Fo/kjVmJR5RpJJiwIVPuDvZHQoLto
 uOMbh2bJLX6rDJ0usgR9wh6fXI+WMP9mq0IzX50devzRR0XngxYodQ2p/cj1NCqtl3IUyb2LSxE
 y/8S6TFuRQLGt22eLOCOVE+g/GVAAK783wwlVyIvdyRkrS3WiFDhuoz9DHZrxAUTFUIEYlvrTlH
 GF7WwEv02Rmb8/oDRe9/etJpRutRQpKa/nmRxJdRKIk1nPctc9VAUmCZ3PlCAgXyuHbuywKtGmD
 I4al8B9BPKIcRrrjjmQ==
X-Authority-Analysis: v=2.4 cv=I7Dw19gg c=1 sm=1 tr=0 ts=6b118c8c cx=c_pps
 a=Tczdrg5if7+wQeIJmxD/XA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=kkcUborcUVj0H7zxAXTl:22
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=JRZsSiBIqqjZBLoJK0AA:9 a=QEXdDO2ut3YA:10
 a=1oAhN8tkTtOBK6_UvoHx:22
X-Proofpoint-GUID: -XqSg7jMPBT0wFnsnR44wk3YuOK8woWl
X-Proofpoint-ORIG-GUID: -XqSg7jMPBT0wFnsnR44wk3YuOK8woWl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01

Hi Pedro,

On Thu, Dec 3, 2026 at 4:08=E2=80=AFPM Pedro Falcato <pfalcato@suse.de> wro=
te:
>
> >
> On Thu, Dec 03, 2026 at 03:53:08PM +0100, Alexandre Ghiti wrote:
> > Hi Shakeel,
> >
> > On Wed, Dec 2, 2026 at 7:04=E2=80=AFPM Shakeel Butt <shakeel.butt@linux=
.dev> wrote:
> > >
> > > >
> > > On Wed, Dec 02, 2026 at 11:28:10AM +0100, Alexandre Ghiti wrote:
> > > > MADV_DONTNEED on a range that covers only part of a PMD-mapped THP =
splits
> > > > the PMD and zaps the PTEs of the range. The THP itself is not freed=
: it
> > > > stays allocated and charged as a whole, now partially mapped, until=
 the
> > > > deferred split shrinker splits it under memory pressure. Until then=
 the
> > > > process has lost the PMD mapping, and the TLB reach that comes with=
 it, for
> > > > no memory benefit.
> > >
> > > Isn't the actual problem higher and unexpected memory usage? Applicat=
ion or the
> > > malloc implementations do madvise(MADV_DONTNEED) to release memory an=
d expect at
> > > least decrease in RSS. Why not fix the cgroup memory usage as well by
> > > synchronously break the THP as well. See
> > > https://lore.kernel.org/all/20211120201230.920082-1-shakeelb@google.c=
om/
> > >
> > >
> >
> > The memcg charge is not the problem I'm facing (though it exists!). My
> > issue is that the allocator leaves many partially mapped THPs, even
> > when that memory may be reused soon after (which userspace can't
> > easily know), and the TLB benefit  goes away.
>
> I would say doing a madvise() *at all* is silly; at least every time a ra=
nge
> is free.

It doesn't happen every time, it only happens after some threshold
that needs adjustment.

>
> >
> > If the allocator stops purging hugepages that are only partly free,
> > the THPs stay intact (along with the TLB benefit) but RSS grows
> > noticeably, which is also unacceptable.
> >
> > So what I'm looking for is a way for userspace to tell the kernel
> > which parts of a THP are free, so that the kernel can reclaim that
> > internal fragmentation when the memory is actually needed.
> >
> > But since David says MADV_DONTNEED means zap, I'll try something else.
>
> MADV_NOHUGEPAGE? But that requires a VMA split, which sucks. I had the
> idea (from Kiryl IIRC) on my post-LPC list that splitting off these
> hints onto a separate tree (freeing us from VMA splitting) could be a
> good idea.
>

I thought about using MADV_NOHUGEPAGE indeed (and all the other
madvise flags)...The hint tree sounds like a nice idea indeed.

> Either way, you still pay the system call, which still sucks.
>
> *Something something *transparent* huge pages*
> (I didn't have time lately to work on this :/)
>
>
> --
> Pedro

Thanks for your comments!

Alex
