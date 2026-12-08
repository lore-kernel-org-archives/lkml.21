Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759452;
	b=fr9WoK0FFJkzryb3N1OhtHneZ3/zuczV+MKkjyufrHT1FO1q91cDBruMFMWvVv0gEKtS
	 PtfO9E1CEn6ev+7b5bs3uopuGjXTvmE9PlyG6F0zaclMWbASLK7VdXTl992rzkIMy5Lc+
	 pDNx2oRL7fGTL5aNVcafmv2jWMUsD74N2znvRE3STm2BiA9+il8SbiptknAt95ph4i3PQ
	 2Tno+OwgtBkjLaHKrOp4eNJSXZ/iZe7cOem89sgNFN4Ki8f8PjykH1ZAEgco8WJpp2H4X
	 nMs/Z8yKqLehQUdc45GDz9xWzlEkHyMwDsW07/cpnepgw7F3gbigsN53QdJK6jT9F7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
	b=qkUBt8yfKRPvQDF7SLm6H4QcOCOSUJqBJ29gykI6ePcbzNapU3Aelw4A7ON29NWKwRAE
	 hCiWwdhMDNjviqaM31wNWps8MgVG+VJAstaCukwZuVASi6EfUgW2dTDjLiQIl+5WHdwJr
	 6SSwiahjVyonhnP3uq8mQO8DZZmLix7LVXJbS/wUTsxmIBV9uuoBZRMQjQkI4FhVIbPEa
	 U1ylZqo/sX/0fzF3mBXcMjACwznnMMVgItALD9EwOD3XFroqvhuMQPB/T7jKUtPORB9ES
	 4jniXRFmJh1G04sejvitkfFiVi5FbrCIKO9WXBky6YnAPPVcVyhA9MXBh0i9F4JnbBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKlM9O9y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A172606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A172606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UKlM9O9y
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b04277e6f6so360951fa.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:50:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796759449; cv=none;
        d=google.com; s=arc-20260327;
        b=qzO0ZtxcUkvq+VH5koIyIjS97hTst6A1uVJOLDSjEH4cIj6/55KiOL6Upf6Za0uR02
         05NlnF/7JjwmTXgShQzQvj3mOlKaHd0zXsaNACd7qwbg+Gj4tNRRUN8TmdDoxXWOTmmm
         KW1GYY1hzKgSV+ufbTTOKM8cMuiSZR1Sse8+Zu/6IeTl1DmA6PEcr++o2stF+a6lsB9I
         SepzM5jtJ/m00yOQ9ZgG/tknUyZXjEoz7PPRXsLB+w8wcW0w6Le2QukQPJcR0FiSBu9z
         kTNfDYLbZkDUTGwzQI6NSBi7803AqzLl+QP3nWEbHOqMIa851ia4DA9IHubH5mS8ilHF
         i3uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        fh=5wIE/t+NrW3m4ZIMreJd6rg8LoxWuJMZ+QClkqQEgOU=;
        b=AYQXscD6O15gJB/81QIPkSTBvRRjOjsq+MQTFu//MrcH3Y1gPufJmNzXiG8h0eVIVa
         h9zLMRVJnNqQiC3KAHW1DjfAsACJCYGZEEjaIasfbnHUOR0yRnmyiVVL4aDTSfsY/DB+
         xtCfW/+WZwVBDBJE7ECqeRbNO9g++yvDcWBOQzGVnfklSk0s8V693FQkOQHP+WpOdylm
         UvnlBnwhQNkmSTMjv5KmbsANgyInnorpSmHKgOMV0Nj0k50mOAatBu3QlwKO4jgl8fWo
         N0EybJ9E50L2VDlJCzf+L3u+tq4ndkpEq0uJsgXchcfhtPoOKuuI1zaz/R26fYv+wJCE
         S02Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759449; x=1797364249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        b=UKlM9O9yhPAuLDv8W4ydxzhNYoeYARPm/7qxVB2Lxi3tjRTXjw7pdwUKTc4UcUN6PM
         uuXLlFSC6XeuGABD6hDTIKGzlLu6zfOkJBq2NQWeBxdjYjoPcC6ESNADtBXIAW9ejbNH
         xaD0Ef20Rij5lubYbwAheHLD31oyr3ur4JNJ2YjvG+KMzC4YQB/CI3u8cWdIwDjZwfL8
         mLwHumeBWTvA8VbinGX6MAp1H/oIvqR7UEG2KYbJN+9tm8zhffyQU340a9EJR5LVnd5v
         ifHePrcF9qfwXPJSjQwrbleJnwy7nNKuuQYyGJvfUmVonIqTeCfBrrAMtDSV57+R0BV8
         mdzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759449; x=1797364249;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z0H0ZF3AP7OObidziN1WC2oSEOh3lUes33VMaPfOE64=;
        b=iO9RcRwr/lGQjpzO3vaC7U4M8i4ZKirl6jWCMZcNzLTju1r7dxRGIIujyhwkBj3tmA
         0O1x4ZS0OlSJKvQLKjm9rjyaM6gj1NCQsCj4wOX3WcIIR7Vr4qB1ye9Ja3DcWCR+THCy
         Qvd+4pjwHvNxS/vFZMTCw6qj6gk562NrV60obFGifNhAA1MvLHiNEUBZXH/+6478BVqv
         ufJvIz8FkMmJAEu747wdLnnJJ2zfzkj5sOnhh81Zuf576gW64EsMpfFrphNjr8RhNP6J
         +TMx/6q3CcBhJ3lp/4nmwd4/x3Wvs+gvYaGCjQT/3mS4rDkU5sZecshH1anzCqwgle5w
         V9Zw==
X-Forwarded-Encrypted: i=1; AL+hErEpXqY7W0/UiUVF8ax4er3UJyOZg+Nh9nk4vsQ8BotW3i0abOjt9GL12Y2oIojJ/fT/YuH0nwJ1YPj2zio=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAqeuF8dPGDDqyUof3v3tFEMjnYuOUhSFjYqZ6vrQZtmTuNseK
	PQwbfmm/APgVJ5mYSezkTqljsfQO3/HXgjjRZfhpRvYVdLzxcrU4TQ098B0qukqXXlfl4jhL17u
	GY0OU6v38AY/ZM2eCTnhsW2w/99NHTrA=
X-Gm-Gg: AZFdTZf2DJQIeF76hLf/TDKlR4tYA/dC/GiPhDiG8AtMjVvj1NxnEXJBVp5TAk/SSqL
	4Ipu9qTsxU0HOPEMzcv6XnNDDn5OyzXba/TpBkGS6sxhR2tfpv4QhPvy4MFIUQ7tZwnMfGx+hVZ
	lza/9uMsHxiWywpk9W4l6OgkYE5N4KTuJbSSnzU7/eQMZ0Da4rtg7j/DClRpncNRl6fL2bKXEge
	/S075W/OkNsot70FAzeRvYu+DAl36n7Xgiwahd0eLBCJ1MXyh4is1tYvCGR0nI4YrYMdnlQMq9J
	VrU3W4sgEt9FozT8TRyhZdyly7jwPqICzuzykm9bV4K6jhJXfTQho895xccimy5TQuZVgk4sekf
	OjU2wKKs2pfeCm0bS8CzszH5t0r0hYA7Olvn6S0fYd2zstSi6yu9oV4vuQw1cg5aOZ1I6
X-Received: by 2002:a05:6512:3988:b0:5c1:4f8a:8f5 with SMTP id
 2adb3069b0e04-5c3b4bbc6b2mr90149e87.25.1796759449218; Tue, 08 Dec 2026
 11:50:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com> <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
In-Reply-To: <20261201-kasan-poison-pages-v1-3-6b262a1e4c2f@google.com>
From: Andrey Konovalov <andreyknvl@gmail.com>
Date: Tue, 8 Dec 2026 20:50:35 +0100
X-Gm-Features: Aa3M54r8n2etk-8UDM_eXCVBawweWJ1fyJhVkFxhzsaDtF35NUXt4GZPrhSH5bw
Message-ID: <CA+fCnZfuFwJbn9ZBNewDLH1UiuF_hyGLAuHi8RT7VbhRS=-1Pg@mail.gmail.com>
Subject: Re: [PATCH 3/4] kasan: factor out __kasan_unpoison_vmalloc redzone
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
> Add a dedicated function for tagging up to the next page boundary.
>
> Dedupe flag accesses with a more concise local 'init' variable.
>
> This prepares for a change to __kasan_unpoison_vmalloc, to improve
> both reviewability of that patch and readability of the final code.
>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
>  mm/kasan/hw_tags.c | 27 +++++++++++++++++----------
>  1 file changed, 17 insertions(+), 10 deletions(-)
>
> diff --git a/mm/kasan/hw_tags.c b/mm/kasan/hw_tags.c
> index a848eb2f9910..8efe6b1f88a7 100644
> --- a/mm/kasan/hw_tags.c
> +++ b/mm/kasan/hw_tags.c
> @@ -9,6 +9,7 @@
>  #define pr_fmt(fmt) "kasan: " fmt
>
>  #include <kunit/visibility.h>
> +#include <linux/align.h>
>  #include <linux/init.h>
>  #include <linux/kasan.h>
>  #include <linux/kernel.h>
> @@ -316,14 +317,24 @@ static void init_vmalloc_pages(const void *start, u=
nsigned long size)
>         }
>  }
>
> +static void poison_redzone(const void *start, bool init)

Let's name this function as poison_vmalloc_redzone (or
poison_page_redzone?) to align the name with the other
poison_*_redzone() functions we have.


> +{
> +       size_t size;
> +
> +       start =3D PTR_ALIGN(start, KASAN_GRANULE_SIZE);
> +       size =3D (size_t)(PTR_ALIGN(start, PAGE_SIZE) - start);
> +
> +       kasan_poison(start, size, KASAN_TAG_INVALID, init);
> +}
> +
>  void *__kasan_unpoison_vmalloc(const void *start, unsigned long size,
>                                 kasan_vmalloc_flags_t flags)
>  {
> +       bool init =3D flags & KASAN_VMALLOC_INIT;
>         u8 tag;
> -       unsigned long redzone_start, redzone_size;
>
>         if (!kasan_vmalloc_enabled()) {
> -               if (flags & KASAN_VMALLOC_INIT)
> +               if (init)
>                         init_vmalloc_pages(start, size);
>                 return (void *)start;
>         }
> @@ -348,7 +359,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>          * For non-VM_ALLOC allocations, page_alloc memory is tagged as u=
sual.
>          */
>         if (!(flags & KASAN_VMALLOC_VM_ALLOC)) {
> -               WARN_ON(flags & KASAN_VMALLOC_INIT);
> +               WARN_ON(init);
>                 return (void *)start;
>         }
>
> @@ -357,7 +368,7 @@ void *__kasan_unpoison_vmalloc(const void *start, uns=
igned long size,
>          * The kernel doesn't tolerate having the PC register tagged.
>          */
>         if (!(flags & KASAN_VMALLOC_PROT_NORMAL)) {
> -               WARN_ON(flags & KASAN_VMALLOC_INIT);
> +               WARN_ON(init);
>                 return (void *)start;
>         }
>
> @@ -365,18 +376,14 @@ void *__kasan_unpoison_vmalloc(const void *start, u=
nsigned long size,
>         start =3D set_tag(start, tag);
>
>         /* Unpoison and initialize memory up to size. */
> -       kasan_unpoison(start, size, flags & KASAN_VMALLOC_INIT);
> +       kasan_unpoison(start, size, init);
>
>         /*
>          * Explicitly poison and initialize the in-page vmalloc() redzone=
.
>          * Unlike software KASAN modes, hardware tag-based KASAN doesn't
>          * unpoison memory when populating shadow for vmalloc() space.
>          */
> -       redzone_start =3D round_up((unsigned long)start + size,
> -                                KASAN_GRANULE_SIZE);
> -       redzone_size =3D round_up(redzone_start, PAGE_SIZE) - redzone_sta=
rt;
> -       kasan_poison((void *)redzone_start, redzone_size, KASAN_TAG_INVAL=
ID,
> -                    flags & KASAN_VMALLOC_INIT);
> +       poison_redzone(start + size, init);
>
>         /*
>          * Set per-page tag flags to allow accessing physical memory for =
the
>
> --
> 2.56.1.839.g22a8290db9-goog
>
