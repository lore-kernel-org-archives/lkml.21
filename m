Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798370410;
	b=xmkI2mx+Pquf9Yd6NzBT3oOqzA1egkTZhMugEB1IfdEkj4pppu9Ge7hU3zrnXgajjUDk
	 hILlaizrGXoUAYkSzDoGaXbKYtCTEAec6o3ZEAIFJsxHuxmPXeFKBr8I9p7DWAMChpznR
	 RtNrRsuBwCqxr1wyYGNyt33zN1tH0pLmalig83n1RjpV0TDXwNbJoyCSGqxQAY+fb98+b
	 gSLEPEwGwdwoEeJN/S0X0cMZ9LsyyAs4iJQLWUb74R326YwXmVFHdUddJeoUZ+bUuf652
	 P5SVkT1gYxOuw5v0II9TvK07iEgU6v/v4fJmZOTK8FFUKTiEogfYGbNMWrvZ5d13OjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
	b=fZcPf0Df33RDEwd8Nr7JqW3MV7fGt/zY2nXllj2EUCj3jRaE7gcN3qQTd0JuroIUh6rF
	 +EdbEBy9pTSzsllX1jz4IsMzgTIZVvvv2dMxxoTV2Jno9f6rouAA+3V4SZ1+ujGDTbsrl
	 3HWUCS7jwcGI1nk2ybryplF0WcsE/MAX3PJTMdTY+bH3cL30rwTve31of/LXigp24IC0I
	 KWaMYsJU5SBTAa2LracJI6ZhymJ5JzUfrFN+fVtOR2DBoMmZhCG0tHU063HtGTPhjT1Vp
	 vQoje8+jXIJVGG+QXeDZd8CqbgQfY7nDc89vaZU2br3wrdIlHo1Z21CuKRKyVxpCRGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7GioR5x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6F5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7GioR5x
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5ae7750edso3453873e87.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:20:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370409; cv=none;
        d=google.com; s=arc-20260327;
        b=OW0naj/9QdQobT5VyZO0n55NR6fTnhBJFWY1wHgsMjbrSZ0ZQYyLk6V7vTVsrEnlyl
         WU1vxCAWgzuz7hdCnWFVOyxOiSBNpCuYoXqb5zD5qYmWR84HXN2ZY/BmFXlwZyXmz+tc
         PeLCON2ObTTSfcpQ6WPxdgMj1Dkj84tElt9Hlz+++auSbD7ReqtCsZAsfKV8s/RZlQ05
         qxt7c7VgjoKFHiTJ/CsdmGtiQh3OOyjZU0JIXEc0Cy8zB4UsHJIVQjSULZcybZtfwH9M
         iqaRzjCe4pPlLQCHkaAYBCwhiB9+uHwI1E6PDVPMJuQsnWFOxP/d1pdEOelp/Q4vmT9f
         LAfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        fh=RsboRV33RwIny16gvOeH1QqBTzhZjcB4jGGZCZaajRQ=;
        b=G+41UfwqgT5mpfmKU2R901SeMHxmROkCGpyfLyXGds9pB48Rf+qm/bbzZIoFR5+rBG
         dYlP47z6pUbimSf0Xb/lAN2darb041rfj/KgMDI0e3PEZhn9gauzHQ7rZjFwLexawlgJ
         OQqGsGalPEg6g1fupYnH1RKOwLb70S7aibMG1tMqnKCi5s2lHRqzanZqtcBHGU4+ZMZq
         dFBJnRVAF82j4BrjnH177BRq6hDCsvRujJQ9fe4Cq+ywDIjMMMmzLuVZq3ZFPfYHiPwE
         JRuw2Dc/dM58+z6dPTsJwKLnXdmxdjjpmFIUrqjxWCFOpmFveS7d5sM4VJQCQLgGsgN/
         9W+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370409; x=1798975209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=U7GioR5xfXijP1FtQ93cYFFUjtWqRa/9TplG+2KRN7urLls+HBN11e+Sh1Smp3RXSf
         /1vsW5WAW3Rno0PRU1iPTDyWF6pbyKCbi+y9YTaSmpDwCe98EDqgwytP2gL4awDsUY5I
         ZqqzfVmp0ImIvgtJqxUhWbwbDs40xvfqLb09yj5QYnb/pvwPsyADgPCq6Hdib757XKWe
         GTn/9Yo4yvrmIv9Kx0JhHgAynqXU49BRy5G1n9IPyfK70uKslz57IEaOxWBjW64M+yeM
         5b5Z1RsMdPFlkIx1/Joo7Nt5RmCl9nL/cSuO26MAiNUs5lbVPZSHfiU9cWeosGBmoviW
         iBHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370409; x=1798975209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xT/skGIr/WPlxC3MzUcErMusdn4ovLzqF0g01xES6mY=;
        b=AYOHnCmQx9uFXNRWt28VRNy7wXXViPShdI9G9DRO96K98Dew+iLkoBoZ081EolSbaW
         wc3RZaKq8u0QpQtMU6fXySINocQwEyrtZVVVZ+P8T5DIBNBHTZUv+wlSRnUqVBC7gLmX
         D2tdblKliqi88qFB64PKkxBv17wOCaMhSnJ5XRe2R6BCybZ8ew7QexWB3EdUZtx2iY7n
         lEpZBx4hbMsZPK7ZHvZpvWkVapsqrAWXdkCh1SJK/+g5z8Fp5ixaH/NuSvhg6gO1355W
         WEFCOFLrMwv+V7geuik/sOwdzQz+sWbqY972THKxcfG/9Za7YiYsFG9TMGcbb7adzqcJ
         aARw==
X-Forwarded-Encrypted: i=1; AL+hErEAqcq4iIG11kzgY8wnsutmNYUJSEqP6juUZjphK3d058vlEbPTosdnFA7Qmfcncfd4uOGQVyg4NSL9qA4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+VqmElArmSoO9oEec/ywdIMioSqzalYPdupKSgiyPHeOMDvS
	5WxBBJvyvuw9Beemacl6JwI2j7bSY9Uiv1bj2g32YFsWRHhNStoCn//D0bSBfo0wH4eogUB7L7W
	MEM0wrcG+h/JKQ4hEZuGf7u+4fzyX4mc=
X-Gm-Gg: AZFdTZclVVUQMOOMJcQOdSN9S3e6A2RsU5L+MZ5jUVMmEAv+fF+iepjj1M/vJYldgyN
	FzWIev+4fljSBUFwetFdCRM5I8FPk8xvgk4Jr417dLfTvfbN29Dv2ZUfeTyqza+MBvNf4F32Zmm
	aPSMnhIym+DNJl6DI3BZawouCu+/y8Zp4yuM5+MgWpeLkAjVALDERPobMuN88jea9yJV3/tqOJA
	m8eQhalWx32c0hoZdqDYF8GLUdj9d/bm9iGUxW/Bt5wRfU1bja3wSG/LUtdMjCI9lNIyk4p09kE
	MsbwCEdi10i76CVfE/2jrG0TPdydJyWQIPiM+ygpNmy1uIC9GbFJAWs90B1YlCJGFUI8oEuljxb
	c5F1LGZ+7Su8szaraUPQen0Nf/tf6w1uzWY64xDHwUWc9HcNrqb4mEV7Z7g==
X-Received: by 2002:a05:6512:3b2b:b0:5c5:14ec:cd96 with SMTP id
 2adb3069b0e04-5c5a3ae49f3mr2941863e87.9.1798370408315; Sun, 27 Dec 2026
 03:20:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-5-kanchanapsridhar2026@gmail.com> <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
In-Reply-To: <CAO9r8zMYN3JKwxx2CgiBQ7w+ctUsN-kXUXDkPU7Peab6AiaAtg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:19:55 -0800
X-Gm-Features: Aa3M54oRcsWB8lVUS7UMMT5twWJxZj0pjD4r2uyXIF_jbrZ4yfAhNAxrrNJ90S0
Message-ID: <CACpmpocp6axNPRazbLgF7fDzfG66sS5HGVjCA7Dua1zgR2ENjQ@mail.gmail.com>
Subject: Re: [PATCH v8 04/10] mm: zswap: Batched objcg charging/referencing
 and pool referencing
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:02=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wro=
te:
>
> > diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> > index f077e59a339f..13bbbaf5b75f 100644
> > --- a/mm/memcontrol.c
> > +++ b/mm/memcontrol.c
> > @@ -6348,16 +6348,22 @@ bool obj_cgroup_may_zswap(struct obj_cgroup *ob=
jcg)
> >  }
> >
> >  /**
> > - * obj_cgroup_charge_zswap - charge compression backend memory
> > + * obj_cgroup_charge_zswap_many - bulk charge compression backend memo=
ry
> > + *                                from compressing a batch of pages.
> >   * @objcg: the object cgroup
> > - * @size: size of compressed object
> > + * @size: total compressed length of a batch of compressed objects
> > + * @nr_pages: # of pages that were compressed to store in zswap
> > + * @nr_incomp_pages: # of incompressible pages to store in zswap
> >   *
> >   * This forces the charge after obj_cgroup_may_zswap() allowed
> >   * compression and storage in zswap for this cgroup to go ahead.
> >   */
> > -void obj_cgroup_charge_zswap(struct obj_cgroup *objcg, size_t size)
> > +void obj_cgroup_charge_zswap_many(struct obj_cgroup *objcg, size_t siz=
e,
> > +                                 u8 nr_pages, u8 nr_incomp_pages)
> >  {
> > +       unsigned int nr_whole_pages;
> >         struct mem_cgroup *memcg;
> > +       size_t rem;
> >
> >         if (!cgroup_subsys_on_dfl(memory_cgrp_subsys))
> >                 return;
> > @@ -6367,16 +6373,26 @@ void obj_cgroup_charge_zswap(struct obj_cgroup =
*objcg, size_t size)
> >
> >         VM_WARN_ON_ONCE(!(current->flags & PF_MEMALLOC));
> >
> > -       /* PF_MEMALLOC context, charging must succeed */
> > -       if (obj_cgroup_charge(objcg, GFP_KERNEL, size))
> > +       /*
> > +        * PF_MEMALLOC context, charging must succeed. Charge whole pag=
es
> > +        * directly and pass only the sub-page remainder to obj_cgroup_=
charge()
> > +        * to preserve the per-CPU obj_stock byte cache (which is u16-b=
ounded
> > +        * on 64KiB base-page kernels).
> > +        */
> > +       nr_whole_pages =3D size >> PAGE_SHIFT;
> > +       rem =3D size & (PAGE_SIZE - 1);
> > +       if (nr_whole_pages &&
> > +           obj_cgroup_charge_pages(objcg, GFP_KERNEL, nr_whole_pages))
> > +               VM_WARN_ON_ONCE(1);
> > +       if (rem && obj_cgroup_charge(objcg, GFP_KERNEL, rem))
> >                 VM_WARN_ON_ONCE(1);
>
> This is something that should probably be handled within
> obj_cgroup_charge(), and perhaps have it depend on the u16-bound
> directly.

Done.
