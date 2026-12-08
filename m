Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760537;
	b=AhvrwO32bdtRm7FyD13xLAk3s1kmRUK6ADoOTCF+//B+T16OYsR3zQ1hs8Y2wC0NN2vU
	 WuIvFSeaF9TGTtRL8BJZyclKF5eAldeF6Upry4q+ROcnBZ7fo5i7YezzmNpGPjHjJrf5U
	 s1sswEIiBHK0iCyCZ8h236+Un7hCSSbxAEAp9c0XFcuOSIF0wlHT0qNxJZmKu30Z7bFNc
	 uDFbXRjAd+gih0H6x8336w6vJelVSqO6wRutLvtxymk86hm6JpgL1FIqIUZBFIpXeV6U3
	 cGxvX81GlPsQTBBeR5qKYYF3Q7kiaDTRyFWvd2TyhaLg92ijO4ZxOqZusEKpE6Jte3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
	b=wd2g7LsgNQCUo8rhSeCTqhAsIsJF/IKQF7oV/sqFTGLDXABz/9bv60MAjqCE2hPchHpA
	 XY85xOfW1fyV4/v3oY6qRIpyTqhQPoDANCDvnRoN/BEQNaKgw7OzjaVwr8KrOs28cRztd
	 ruh1E1JJaePmYk4OlrGko+pbZjxHCBj+61GJMAlamxAa5lSvjggQCp/7z9SBa5P40V3Qs
	 DB74FObSsNCzNrLAnVaCf0Pu9cxRCoK1BAhBBqdN6M8FYGu32/QHNARh342SktbXI1ekF
	 SHOVPCBx1fp9hVVIY3uoEciFm06pS7ZfdIiapmvpX+mGICGeWZxlgQfO0BxVvQdUNLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UEAETlht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF9E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UEAETlht
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso224755a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:08:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796760535; cv=none;
        d=google.com; s=arc-20260327;
        b=U8Jr9t/nJzqjIauzoC4/sm50YrMaLM2i/OXHNEgtt7GVMAKLznVKvediKmQfwl4Qi0
         JRirNwuLwjqnbkobxJvlKEHeWWwX0VWWPvK7AHaUP0nKFjMebZL3Lf7PzhiOyV01BpgU
         y8wNtNPBUR2Ti9at9gMNIIRUbqsfSMMz38l4WamfGNp5qE2Pl1Dm8HmAvtQTGHn8C2NP
         yDjABh34AatDS6mRvba2Au0clQwXl+hVfe77V+rWfFMyG8l5uaJpbdAPRtWtqN4burw5
         J6g8GbHcDaTVaLR+KNI3fQrl9zZP9o3mSHQfJ/aZQryJ4gefuRQz8Y4Mzo4BV8huwGQh
         qyPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        fh=4vaKpWddand3a/e79uUy/P0PGOsbobpQoDu6VAroEsw=;
        b=e1OkFoZf37gwkzodVlUmQ5afOoaVBgmIKY3Tr15GGsTZ6ZmgdDzG0yGILBBhIhrbKG
         GAkasrK4+gwAUmx4Z9LanPC2p7ZO97I8SFzsSA+zp7Rk+O05+P3u179KkA555KNQoQfj
         hnwafgZbS0wjGR4iu0m1alv+O56czAeBt0rnufjHfieiMU7+rizLJ8GEiBDPEe4QZPhp
         2/HZ2jlYP/9De8oWWm+MIaKk9hmTiX5DpIa/gGxbvqUcP5OP4rpTHMMNkcTXXU0DOgp5
         OyNdaeNmtnSIo9UzlCKq7BNItzzV/5wJTDHjoafRMCX0I6GKzEIqXgEpxRzqtCEfBQur
         0x0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796760535; x=1797365335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=UEAETlht8HSuM5eeV9zD01f+Tus1GrbKxLVdTPKtTvo3Mwf5uZl8kBVFsjCCjaeDcr
         K2TKJwcDM8wKq0Y6OGDeph3XPBhNSaJgjWBZR6g7N9FT0lBXa11j8oy38KSEkyJB1Gi5
         k7nXBwPyY3RtBdMa8RFv/AyCpvKAtFYJiDWgijQh3k9LtfgzPJq8W54Tiy0upI+B7qRR
         ZHutFpqYRO4bY4Bnn7dXHBDnKAxOYXEv6BcsrJSlcUvWn251IlfLo+1Tmwq9nWm4lg/v
         tp8QWSiYaBoDaonIHK7UuvcEYKVamO7C6mPrYQwYFCCsWzC9uQWCsLkboHDwhWLdFEtB
         TJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796760535; x=1797365335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDM0Xe37w3ZCqKclAYrDQh10EKjIVaP2v81/IesOymU=;
        b=SbAu38IiXRzsFKr32tC0eE/GSx3Gy+GwoGNsBIlxKck6wK04EjPelU/ihXXvT/lCwX
         P5DRKgRqvNAom0SpvDilxqqvcgWOTy6GXRViqA/4bi+ul/suYsrL7MWZImuMxXA5PKkO
         CM4/Id9hn600Vr4GCOdHQERysqBjgfVldV5vLCQIIKV/Uw77KXgWixnAx9UmhEye+VZd
         zfKNkBdl0Wh/ByLfT0GTR3g0iv+9xthYbrjN5fmGgKzLgD8aul0pRzpfVgGGHj6znKNR
         vYM5atRdbyIe46wHK0KbZmADBjtUoMLBn3+YojWR506SQymIi7Oj+t8wPCN7jAAaXpA9
         lTeQ==
X-Forwarded-Encrypted: i=1; AL+hErGgEANAXcbrc6Z142U+bLudpGaQMc1DD5b87+6PrOinWd+3Q2ns/6+Tmr7ZaiTlsf6haPSD8Sp+Pu2EoKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5GRIuMTql+kSgz/ZXWt8JhZaiuyqAzhLN50uGJKW7HIbX44Oq
	3f2e4xqpryvYhvZ+R1ceVBUO/WQuNw6WUgrN/BtMoZRMqSD/aYSHHdURfwGBW9wW7OAi8SQUMy6
	hvLyFJ780IHSsTIICKd2mynaZuCz61EsWOL0rRTr4
X-Gm-Gg: AZFdTZeM17LnTsTLmXB9yZJCHT+E3jTrPKQ8xImK+rbh1h0xdNwWjqPyns/l8jvV2bw
	rWJnuUrHpJbjHqkiuyjtKjd5VmCMiWsrx8lobFZ5dmUXx1F9gajnzsxt4sDdTXtQoiF6+Q2IDI6
	izZb4ca1A2rWaZ0hFUVD3g/Xp03zK9v8IbvpAQjRTXbg8tzKWCAbOi2r7Xeb+J/NyQETFv6Etz/
	NEXTWzzJS55Wy0QklyBbRjyT9j9AA2m6aHW8MxP0zfuAMz5iKBeop/jXdKSyAtAxV0O4PmGC8dO
	LgNokcNFUyI4NYRti9A9rNfGhtqPa/hL+H+4vwmGOd4c7xnXBZ3X8fwRfNn+uMwDfjr76l8Hcfb
	pSWGBB28MGSKe4lp2o9jkFbXdJWzBZQ13KIcq7aeBFcj+NTeF2O2/rr3gOS9x8GtCEA8qvrJsGq
	7MigKI7a0/aIQet8WjsfF9gr7APJkUHRMFYzjT3BeecFPApmWr1VlUKEMsujPryku4ZJB4U6cjp
	l5I6i/Fl4R5qAfrXnP1JA97RS0iWCHsTNz5Zq94ZnG6+6tAG6bW/g==
X-Received: by 2002:a05:6402:e08:b0:6b6:e808:9703 with SMTP id
 4fb4d7f45d1cf-6be5d67d763mr178874a12.4.1796760535013; Tue, 08 Dec 2026
 12:08:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
 <20261201150801.2239894-7-jthoughton@google.com> <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
In-Reply-To: <bc41f99b-b52f-4ce9-9448-32cfb320abd5@huawei.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 15:08:17 -0500
X-Gm-Features: Aa3M54pTeZOfJvB5m9A3ao3zNFPEbRHhtmltB1YuLzfQEUdiCMWW6hu8V6I71HM
Message-ID: <CADrL8HUp_K1tS=HDr2u+MXWro-fc1+xuy5adGUfDSispOHUruw@mail.gmail.com>
Subject: Re: [PATCH v4 06/18] hugetlb: Optimize bootmem folios that were not pre-HVOed
To: Kefeng Wang <wangkefeng.wang@huawei.com>
Cc: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 8:47=E2=80=AFPM Kefeng Wang <wangkefeng.wang@huawei.=
com> wrote:
> On 12/1/2026 11:07 PM, James Houghton wrote:
> > Boot-time gigantic folios are expected to be pre-HVOed through the
> > section-based vmemmap optimization, so the bulk optimization pass for
> > bootmem folios was dropped.
> >
> > However, arch_supports_vmemmap_remap() may not yet
> > return true when bootmem folios are allocated (e.g. on arm64, where
> > support depends on a system-wide CPU capability), while it does return
> > true by the time the bootmem folios are gathered. Such architectures
> > disable the section-based vmemmap optimization in their vmemmap
> > population path (see section_vmemmap_optimization_disable()), so the
> > folios are not pre-HVOed and would never be optimized.
> >
> > Optimize such folios when gathering bootmem folios. Their tail struct
> > pages have all been initialized by memmap_init_compound_page(),
> > as they were not pre-HVOed. Pre-HVOed folios are skipped by
> > vmemmap_should_optimize_folio().
> >
> > Also restore the early return in hugetlb_vmemmap_optimize_folios() when
> > no folio needs to be optimized, so that systems where all bootmem
> > folios were optimized through the section-based optimization (or where
> > HVO is disabled) do not take vmemmap_remap_rwsem for write and flush th=
e
> > TLB twice for nothing.
> >
> > Signed-off-by: James Houghton <jthoughton@google.com>
> > ---
> >   mm/hugetlb.c         |  7 +++++++
> >   mm/hugetlb_vmemmap.c | 15 ++++++++++++++-
> >   2 files changed, 21 insertions(+), 1 deletion(-)
> >
> > diff --git a/mm/hugetlb.c b/mm/hugetlb.c
> > index 6a4af46ddded..54c1dd955a29 100644
> > --- a/mm/hugetlb.c
> > +++ b/mm/hugetlb.c
> > @@ -3364,6 +3364,13 @@ static void __init prep_and_add_bootmem_folios(s=
truct hstate *h,
> >       unsigned long flags;
> >       struct folio *folio, *tmp_f;
> >
> > +     /*
> > +      * Some architectures do not support section-based vmemmap optimi=
zation,
> > +      * so their bootmem folios should be optimized here with folio-ba=
sed
> > +      * optimization.
> > +      */
> > +     hugetlb_vmemmap_optimize_folios(h, folio_list);
>
> This could lead to NULL pointer dereference of hstate if folio_list is
> empty, eg, without hugepages=3D or can't alloc bootmem huge page on some
> node.
>
> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 08e278c398b3..acd82aa7a702 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c
> @@ -639,10 +639,10 @@ void hugetlb_vmemmap_optimize_folios(struct hstate
> *h, struct list_head *folio_l
>          if (!READ_ONCE(vmemmap_optimize_enabled))
>                  return;
>
> -       if (!hugetlb_vmemmap_optimizable(h))
> +       if (list_empty(folio_list))
>                  return;
>
> -       if (list_empty(folio_list))
> +       if (!hugetlb_vmemmap_optimizable(h))
>                  return;
>
>          down_write(&vmemmap_remap_rwsem);
>
>
>
>

Thanks for catching that! I'll go ahead and make the change you
suggested. It would probably be better not to call
hugetlb_vmemmap_optimize_folios() with a NULL hstate*, but I'll just
leave that for now. I'll send v5 today or tomorrow.
