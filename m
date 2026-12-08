Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759454;
	b=J9zolZ+3QFH7pzTAP2Yojd40WL0eIv8OZpN1gDxTdSprZfWaohcTKOd9t7ZAPwukhmnr
	 r/SGPvK+t8t+E1bzjka+x6Kj5ziBQLgyIJ2Jtp3EIzyjUhh2/0R6Ge/Z5Uq1wvESkE6AM
	 fqep7BTF0X+yE9JmyeXlrnM9KQMHzL1TYYpFLhvk9Yrb5hLQOCp8HoHp5307PWBafeMcs
	 WX8lKYwRGnEUHqyXmlrxQE/kUZzy5YBtJ7qfBQSsQkZVeDtkX358AoQX05Yl+n+DzL0sK
	 Yb4kLk3gcxqozxTbyta1Zs+gr7X+jN7QEjqrwSrXTNXWljY5eydJi/xSGlKpnV8IaYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
	b=1N5euQP+FF51NYs0h+6h3dno+34Zv99zv7r+1oeS6YZ3fCRPHZ1yDa3uSwBexP8hE8W4
	 oXxaXZ7wXuX9a9+fxBemAFIuhP/VbVrIiZheg8Qeu05LNZ9zp+eo6dyGxd10bGS+15fhk
	 3JlnNuoURyzvT4kQ65gK4RoGYQzHuLZY3JEYothYrggJRQLXUmXCXoj/ejYuVOCoEHIW0
	 dMVOTvHW5WuFMlsjTGO5nic0tn41vaLfpG45AeBlbkJ+mkNNMt4GR8ljJpaGAj2qkOlNo
	 3D29E+yWsC//Q2CQfUeMiIIdPTD1zM72oHCLdBWGjxYinnav11h95UJWVWCe0d5yBcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ak6yIofH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88087606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88087606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ak6yIofH
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so121568e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:50:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759453; cv=none;
        d=google.com; s=arc-20260327;
        b=YCFl4gg9U3lUYaYonSjHKPhSR60921TK8cBhH9ditT1REB4M7vxMqcDSxaueEcgfl0
         C0o25EqdJfnxUeEbNIQiP/sgIrfUpxeglvkzxYE3WCwQUIHHs106RJR/YVTu25H+LV9Y
         uhHNUNoP9BEJoHHwT/SPYnkZVireZ6PN4eLcequOXdw+9QuynrVEX5AUhjlqaDAAzhA+
         +gcc+GCbhvHzuVfAWJNBDWksFUHfxeB1KY9HA9/z8SRZz2a8TbzEZGiV+s99mt1NuPi5
         vd/9UdZpeW6kYqOl+dFtriOVRlDSaV1GEQ/gY7xMIGCuD45FzgIO+IlQVKs7pH0W6Hjv
         1Peg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        fh=hTQblbExf0MKzLAAeGAvpAI98ajmmOxxUN8AROEyHYw=;
        b=B1UWXwf2oLzdDrc92ytiD7SJVpWg+x/Tp7B8se5qZGfyOOcgQjY5nDmRvHehVrvlFt
         ke+i5EgdcWLWPgbjzpVYvHELy6GuU2R/MOX8C6fFpE2VhY2sceelbYpMv90/4S3JQtxW
         oS2wflmKMtPL5zWXlvll84XtW4JYO0P3bZ7LVN196lq8NHM84JYum31m1owGlykMdYTV
         DRRJfgWITQITKuX0Vi2lxtAxrGg4lrKMOm+deELh6OOufmfGZm2eH/3wgU954NNaT8JJ
         UtaLcTg1wAkBveoJxqe/UA6TF7p4bWd4AoCpbpjDLMU4AkiAkU96DFCOL+uLhTA6Orrv
         hTBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759453; x=1797364253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        b=ak6yIofHsYZ7F/ePhUgz8NOmZXWH2/PU2sKGhEwXTyOthr14UgYDlCqTsNjPVuYBbl
         N1Z9bIqnN1WlxV4OGaAs5tGgjUvHeo/JKXMezMcQcG0x2x3Zr9vKqUBaS0MhU0g7z9Um
         uD1gvR9zvGwTLtlwHxjozOdTlQApN3nYX5eahp4MqpA6AA7P1MjzNpWq/8tUQYAGRdR1
         d8UIwAuBCV6HZp8ZZRgIsTo3W0cTGPKT8ti1MuZjglFHWHSrwReHoiv2LM9FTHWj5zgl
         ZUAklAkfARicTU4Jbjwah3ENFXfdaDhk09DGVbwhQiAJnwBvGwSoc9m8hDOt5e9TQFEW
         UFZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759453; x=1797364253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NWtxY2pXDHeEeaYHilMaO8QDkI54dJy2R4w7kraOdXY=;
        b=shN6+sR0imcraHqmfUvr8ixNGIIpMGk0n3qmL9GZbZkUK1bpN28kERgj8Cq3Jthcfg
         9ET6tAWiLbAG2TkRiPRVezQifuAnexBgG5512hrWj8WWhrxr4xLRgjsOZiiSvTg8BzB8
         gBh0J38Xb/W22bEdK8Ww6QKkh+NCS3URqQNzyvAWskzNXiWNuoDvDrFrvRjpkQCqSueY
         6FhmfXfhUZtMTtlGDuMn9FjF4aiRT0pP2fN8zoCAVAz5FgkVHKjGbnvsMSzDyzngb3bU
         9xTSKijv8aQ8JAAY7vthF2RDmuYpKxD5nCLEVUNXe9bFnbHfl3ozBJSo/UE0AtNcvfbw
         YwZQ==
X-Forwarded-Encrypted: i=1; AL+hErGgvLoPia1bqRAe5qX5TQqbD5jA5yUZUpH/oEzkAGLgqSZQz1QzcaXYJaLJGh29kHOAv4EIwclrG1O2xYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoAaXp/6JKpDHR/e3oCIGjPDWcpjMbpHlqPZSlhT32ncZhnQIm
	t7UGwBcGEYKqDYbNSpJyYanU+DrXzxI+fOh45QE1DH8uveZLVOHXUcOCBjXoh9jiByz/JaLmLN6
	YtoJImw8euGl/H4eoVb/FFYul9drVzwg=
X-Gm-Gg: AZFdTZdIlQj1DaF52+qR0iy/i0e/GiQKS0alTqjV634W1VLPwBdvVez+zXri6G2cqsz
	SjAlMrCaahg/0bxtY13egKBZZuj/oOFRmNmHD7OD6FTFY6u/CmcbIASiU/fGqbmucHt8CK2TdRv
	9l/hkFm7gXoYgGmOocGSsyGJHDl1MP/U+MYTqJRiPborEc5mMXpYMw5eboAKK89/5POmr8V7/YN
	xMogQ9N8+9RC8Jmmip7FDP5fCm2FppLucv8yY8yyW13gAg8X6JHyjJlNS+iylGWXFSV/FTUP5Ix
	xfZ5YQ4TT2EWZSkjm81ixbV1RFe7Y3rVdGorfhja6vRyR0GF81Xkfr+26lyb10tO3q0PwvSnzOB
	M+5Ikk04mbSDakrO5UtnDMRgK+5tdltAOU6mIovOlzqHORpU+Bphm0p9Dl4E0JlqEeCHe
X-Received: by 2002:a05:6512:3994:b0:5bf:b7d8:dc0c with SMTP id
 2adb3069b0e04-5c3b4b7d0femr86625e87.56.1796759452472; Tue, 08 Dec 2026
 11:50:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com> <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
In-Reply-To: <20261201-kasan-poison-pages-v1-4-6b262a1e4c2f@google.com>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Tue, 8 Dec 2026 20:50:38 +0100
X-Gm-Features: Aa3M54qi2lPFHz-B9aTdHROKvrwhHeaouDUU4ksdmYuJxDutk7A1h7H-wFGinyM
Message-ID: <CA+fCnZenGVUkpvcn6PigumRk=aAG3CnZTRZnFHuFj2bXsOn8Cg@mail.gmail.com>
Subject: Re: [PATCH 4/4] kasan: unpoison vmalloc with page-granularity
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>
Cc: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:00=E2=80=AFPM Pierre-Cl=C3=A9ment Tosi <ptosi@goog=
le.com> wrote:
>
> Use kasan_unpoison_pages() on the leading whole page(s) of ranges that
> are page-aligned, which is very common with vmalloc() allocations.
>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
>  mm/kasan/hw_tags.c | 15 +++++++++++++--
>  1 file changed, 13 insertions(+), 2 deletions(-)
>
> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index 8efe6b1f88a7..c25268b76569 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c
> @@ -331,6 +331,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>                                 kasan_vmalloc_flags_t flags)
>  {
>         bool init =3D flags & KASAN_VMALLOC_INIT;
> +       const void *pos;
>         u8 tag;
>
>         if (!kasan_vmalloc_enabled()) {
> @@ -374,16 +375,26 @@ void *__kasan_unpoison_vmalloc(const void *start, u=
nsigned long size,
>
>         tag =3D (flags & KASAN_VMALLOC_KEEP_TAG) ? get_tag(start) : kasan=
_random_tag();
>         start =3D set_tag(start, tag);
> +       pos =3D start;
>
>         /* Unpoison and initialize memory up to size. */
> -       kasan_unpoison(start, size, init);
> +       if (PAGE_ALIGNED(pos)) {

Do any callers pass unaligned start? If not, shall we WARN_ON() on
unaligned start and then always do kasan_unpoison_pages() for the head
part?

If unaligned start is possible, we can still use the optimization for
the middle page-aligned part, right?



> +               unsigned long nr_pages;
> +
> +               size =3D round_up(size, KASAN_GRANULE_SIZE);
> +               nr_pages =3D size >> PAGE_SHIFT;
> +               kasan_unpoison_pages(pos, nr_pages, init);
> +               pos +=3D nr_pages << PAGE_SHIFT;
> +               size &=3D ~PAGE_MASK;
> +       }
> +       kasan_unpoison(pos, size, init);
>
>         /*
>          * Explicitly poison and initialize the in-page vmalloc() redzone=
.
>          * Unlike software KASAN modes, hardware tag-based KASAN doesn't
>          * unpoison memory when populating shadow for vmalloc() space.
>          */
> -       poison_redzone(start + size, init);
> +       poison_redzone(pos + size, init);
>
>         /*
>          * Set per-page tag flags to allow accessing physical memory for =
the
>
> --
> 2.56.1.839.g22a8290db9-goog
>
