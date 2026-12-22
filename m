Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797962604;
	b=LmlOyt6oDbem1q3XcuaUaT6RjD/jf6NYKnjXGsyPyyWru575Z2s/q5e2tlDpHeNkn6lB
	 fzJW/Lo7gmrmO353PNcoNRln6pDIYpEXDwKojyz+ol301VAcP8sn1NN7m66geoTpBRLB9
	 M3yyaCH0CTQySbtsiOhUidCK0BM8NEW5GZhyfGuHOsGak6y/lSBdaTRmZWv/DlMlhDjWa
	 fI8wWEppsl1OEgjCQdH2f1pKndTPeDSbuyVvAFb7+Zd00reKbbc/2Owr6F9y2RNk6IwQI
	 C4djhER4D3eM7vjhvRiF0JhYuTSpcGKVpDSw7hp6ZfCt5Jvoz07ZeIAQmFlb9anVekw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
	b=V5jeYr/xYHyaRExPnnzy2dv+sfkfzadC/4t9vAZzotHsY3Tb5wBqBuQ8TRkIDZ+F322N
	 rPOfTbgpJA3CIGtZJzAnOFrc+LAZA16vISCTqO/xtM/DRsqtCIsqzbRTiJLDmq7PbkhD4
	 M1Xs+Pr6pcwnATjDS4W96rGhBIDVjK6xj/LwY9PPSe4NbarwXCME3wEEfSwiBGsQfWUGq
	 WVR2S43bMg5Aqec/z89IrTiXxDErtfTFK6d0zBbvzPSoh/X224IlXTZEBVDBS+k/AVvnx
	 FcvCAGLhnd35oEL7v9HC6qTKnXFMzLOhBzZn4LPKSLNuqHhG0a+i6F/xsJ4dc1PuomQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B90W7K4L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B65606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B65606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B90W7K4L
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-560713a86a8so321021cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797962603; cv=none;
        d=google.com; s=arc-20260327;
        b=QG09yvoUuyFMcp7ebBGwHXngRlQ+xjPbUTVUlXZjxVAp+TfOoVBUbV+1mt28nEzSUa
         jfIl7BXcGxgp8XcGgbKA/we4SJTab10nIuSZ4blUwkdos3i4QtGyKxfnMIn0DOvgJ9Iw
         lnjSWtFU1cSgqomsDL6unO/Y+3fBv1DalisjemBC/IArSil/nAC94AB0KUMTY3Z2yHsX
         OHDjyj4wsCKRK/RCW7KFSQxfxfYzXlrWEe9frhjYdxYhSbJnZQtflxRvrUy0blez9YXj
         /DhGOd4cfx4gaU6XzedvTLxF19AT/Z9msDS0JkmK5WzOpFHSM3dQrUQxTjoPkX1/SbUl
         C7uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        fh=nNHtZ+UZMHhhx9yKtgafAm+tfYBB0tfq88LFFWzWaqg=;
        b=W3jGRnCW2suXUL1Qhyq42JTsf88p2HVPpg4nBCyhoRfrkV91D+Qd7R46LqBHiVCCd2
         9yz4VTWKSvVpki5SbiXdmsiIPb+DaaFYyPmR45gt5iPkORFWbwX5UeslCWQA0xZ+twDJ
         DqjK7yJ2bWOQA8AH8ZkoRnN732s8ALQDQmxe4Fw1o72DcdJlhuG/bMwvtaPiKsxctFjz
         NKfml7f3zBtnqcvl/i9HB+XYjoW693bisX+cxj4ptxtP6RQIwjmo5PG8VYmwNo4Hizfk
         mXafyjOnD6Qae+1j3bkO/RS5gNRypmuGOiIcTZl/S1sAazgG4juI97HritxtCG2LYzek
         wyDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797962603; x=1798567403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=B90W7K4LVWNlDwlyM0kkS0fUJH2wY0yVJE2KObp7OIhTa0y590BzL44RS9bQcdi6no
         n3gmcITYY9iXW1npGQXXwKjLgwcGcVmcsIWZRLEsM2YFrY+jjhPiZL7yEys1+ONq9nGi
         sBhvy8AE0MygQyecJbdoCnTegR7xMgnous81oB69lol3LBZUtjNp1OKiYYTXjr1VR/uM
         OjBrUmMCMNTpdwEwxLGtNLhC68g5uKh8rpx1tRxYw5zOgOyu+9Zc0XlbtiK95f89Z4Dk
         P7mrdHCxVpxnKwEl/BoQp4PT0Pcd1un/ze+Rv4Bs2N2UoulaPCRA49pP0W3+N46V/GDH
         SNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962603; x=1798567403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQ00vmWCbqGzXDgxMLp0Xj9krdBJf0T+R04vTYNSF44=;
        b=rnpTaejsHzA+1A0Ua4O/Q5Va2CfeGrPD2qPZfjONnTCv/ABqHfgnZz2guAwtWfkN5L
         1LhCuuMcUT5DN8vGgrvyS0EyJaXESqYNfFkLA1Lf/qdEEIussYULH9x+EZM8MutcVjyU
         Pv4nBXWvmdtdfex0+RtTUmDuBBtJ8t/R4PS5Ymmq8LDHIFrav7VpnikdOcsGgBNeNvBI
         L5XTFscxwroleXAAvZ+bD/qDIPbgsp7jJ9ew+g4sX9U8MjckDYjsQy37ShxuYLMfLUmc
         kgjyUG6PNsJUQiXLqQrTSMFj8KAeL36zSMZajxiIi1gqDACu9ZKrzTWw/REhb7/a7ucX
         rQWg==
X-Forwarded-Encrypted: i=1; AL+hErFuGXwV+fRePQlrL0m9zhVQ3wT8zdgTfCOWt/kUJLdv4x7oIW5yVQqy0achIcpMKipI/va7d7SAJMEerAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2pMuNUfmUrsb6JxZtDWhGv5+KCfQ0c0qLEAIEcjpX4m41bGiK
	bamC8y7nZ3xVk4UbjMrySgJA9avLYvq9RnXuTDVKandrCcWouObvsm+IOYD5ZkOo7TJYqplR3MC
	6PJKscX6Mu/vpxpdSRoAS8cPIFlO/b9nQiBzGuQOs
X-Gm-Gg: AZFdTZfDIcTYZ2eERfv3sn5ivt0orzXhgzT+1FwVmaKxbCbqV+GcWmAek6oe+vum6MQ
	lcxk088WJqrXkIg2FOUWlIBZOv6Hi0Ss92ERpWN4Lc8qWHyoTzmRP0QgRi3ir9RiLNxXT/p1Ocw
	sQvSoce+znHlJzgMMvOa51VuuodNmUBllY/39UhGbRXWxAGXblQQlQRs12TAfzrGGHc/M/ll2yS
	PfC/iBspvzzREYYKHTuJTPbKvfq0yh2+H11y1bSzsa9kxlPb8A8R7AbRVyDlpCt3HMAZZYvGSkb
	r68E+xdnfOMIRYCD/+2dkOVdj7ZabC4PMshYRTnvHiS2AUpyGJ+P3skVVqc1qN0g3kihEBaJW1h
	UfwiuAV9zPsD5MFwU6xoRTPv4cVJvE8eHeWp8u558FDc3w6j9S3kgzm/kzgkjnY2eCu+9FuQywU
	IIsXrF7goJq/DZY6hu9IYt0wzmRlfkE9VebAatsJzSCYOWFr80O7v6o+VNDtNawCVO+F5HEA==
X-Received: by 2002:a05:622a:401a:b0:560:6ea9:5ea3 with SMTP id
 d75a77b69052e-5608e523a15mr9584631cf.23.1797962602334; Tue, 22 Dec 2026
 10:03:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217120221.4124777-1-hanchuanhua802@gmail.com>
 <9afaa6b5-851f-4df9-960c-7499ec84f885@kernel.org> <ayPzHjoPXMe8kEgT@KASONG-MC4>
In-Reply-To: <ayPzHjoPXMe8kEgT@KASONG-MC4>
From: Suren Baghdasaryan <surenb@google.com>
Date: Tue, 22 Dec 2026 10:03:11 -0800
X-Gm-Features: Aa3M54qaCPlQUpVGMurPSBd2CrmGb7dE9PcpswVvEcve9mC2K_GGF7e0xED7B9Y
Message-ID: <CAJuCfpHYp0=KYgfjCxKcbMm3S8XWyP_G3sJq=02xEswGSd1b2Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/4] mm/mglru: walk page tables under per-VMA locks
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Chuanhua Han <hanchuanhua802@gmail.com>, 
	Barry Song <baohua@kernel.org>, Baoquan He <baoquan.he@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Chuanhua Han <hanchuanhua@xiaomi.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Michal Hocko <mhocko@kernel.org>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Matthew Wilcox <willy@infradead.org>, Yu Zhao <yuzhao@google.com>, 
	Kalesh Singh <kaleshsingh@google.com>, Hugh Dickins <hughd@google.com>, 
	Ridong Chen <ridong.chen@linux.dev>, Zicheng Wang <wangzicheng@honor.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:25=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Thu, Dec 17, 2026 at 03:21:20PM +0800, David Hildenbrand (Arm) wrote:
> > > Series layout> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  1.   Preparation, no functional change: should_skip_vma() takes the
> > >       VMA and the walk, so that the new walk can call it directly.
> > >
> > >  2.   Walk each mm under per-VMA locks instead of mmap_lock.
> > >
> > >  3.   Keep the PTE lock across a handoff at the PTE level, instead of
> > >       dropping and retaking it for each VMA in the table.
> > >
> >
> > There is a lot of hand-crafted VMA lookup+walking code in there that ma=
kes me a
> > bit uneasy.
> >
> > Does it really make sense that vmscan.c implements all that itself?
> >
> > I mean walk_trylock_next_vma, walk_mm_per_vma and get_next_vma_rcu.
> >
> > From a quick glimpse this is open-coding too much in vmscan.c
> >
> > VMA (lock) maintainers, please have a look if/how it should be done cle=
anly.
> >
> >
> > Last but not least, it was raised in the past that we don't want to mak=
e MGLRU
> > ever more special. What's the plan here?
>
> What I have in mind is, for the page table walking part, it can be
> merged into the generic walker, and optimize the generic walker instead,
> so others can benefit too, while de-bloating the code. I had a try locall=
y
> and it worked fine, with even better performance for some cases, while
> removing the burden of re-implementing page table walking in vmscan.c
> competely.
>
> Once mentioned this somewhere but not every one reads every lore
> discussion...
>
> https://lore.kernel.org/all/CAMgjq7DzLFcznTqVaRneoN+qa9StPTvcBwHMdLM52Zbf=
Z-ffEQ@mail.gmail.com/
>
> But I think it better be done after the recent cross memcg promotion
> from Barry and PUD filter from Baoquan, there will be a lot of conflicts
> with them, and the implementation may have to change a bit after that
> two series.
>
> Also add Barry, Baoquan here, how do you think?

Sorry for the delay. I went over the patchset and I'm also not happy
with the amount of custom code used to walk the VMAs under VMA locks.
We do such walks in other places with the difference that they fall
back to mmap_lock while in here we just trylock. Have you tried making
the fallback versus trylock behavior an attribute of the walk and
reusing the same mechanism?

Another detail that seems very fragile in this series is walking the
VMA tree while dropping mm_users. AFAIK we never walk the VMA tree
this way anywhere else and I think that conceptually doing this is
wrong. You explain why it is safe today with regards to exit_mmap()
path but this sounds like a side-effect of the current implementation
and could easily break.

While looking at the series I also realized that trylock_next_vma()
should have an end parameter so that we don't lock a VMA past our
search range and then realize that we overshot only after the fact.
I'll incorporate that in the next version.
Thanks,
Suren.
