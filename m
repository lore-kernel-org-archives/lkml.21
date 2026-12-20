Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797792012;
	b=wNTwBfTyziTPmHvYVy7ot6BpgCbB3zlrKykUNAt3IQRqE4tGYC6YDC0Dfbzn9I7WViMn
	 TOTAlZEmYKiWjwnjg3OGEt9Kb1vGut0nAf9QsIaqhDFDxZuWRZiYHwhp1YcFTrXzqSiAf
	 cbJEgSqpRNmDLdhLgBXNUN/sakTbZqaDW3teInefKRwZSPcl0/vLWrS7HKbFDrjQtYQFf
	 VU+9dLuQKFdto05KnqF6coPu2I3tUIfh3iQ6gLV2Vjs7Hwv0rJO3KyY/rLM6+B4MGE78w
	 +kKEMBRcrK3xyWycWi0jzzV9f6HtBgWsWVqRNKB6SdbLlcG0MPOuKx2F2V5H0GFH1lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
	b=HDEVEhvzscsaXp4euJAKd4hh5o/mRTOgGGkI1xL+sQiwbOEuhtE+ies0fWNViOxvkHr5
	 g5ESm0ZIaODxS0Js2TpUqU03IqXqyyTK1zelFGWWuMUoXzNYPwN2f9RGC2tbuWcpYcNiO
	 To2rwTyje7ABJTkytnYOPe/SoJ3JW50fIGyBu1lV+e9GMK9k/cOME+QQH3KhR217TyG44
	 jQYa70rFJu8AucDVHgVZbT4afsJKSPSk21ccMGfLOgxCa3IRYHiS0Q5pCY9jQLXwrwlCd
	 Rjp0dUymS6W3eGAqPI+rDkzE04BFh80G65vRVt91mYgojW7FMpO0/9xxqFQkeo66ADQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914FF606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjdzK2FC
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03ccb1e11so1103258e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:40:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797792010; cv=none;
        d=google.com; s=arc-20260327;
        b=cyaNeK2zslcsDSME72lhpfCGy2/Lh27SEmpBCm+nsWpwbgcsh/bQB7it6cG9tmhwZ3
         KAU/GSSU7RKxhEPq3U5G6xIhreF+B+NvJ38dE1WRCq6+9naTuqc25rbCpSUA5MG3XXkz
         FJAF/A6mfOG/U+YLXa+ve7OXs6ytMHgf1esZ+93kqjeu7LT+EC8i9OP4690r07VpdHqs
         N95dRYeBzsJ6lfg/qNjY/ZIDKmq7qC7PFd5Q+wXQu0K4Ar/c/mDFr4djljtEyzjsdWL2
         ulVGZfdt7B3YBaOaAtRmHZNv/qmaTsYuQbxe7nvUi2QTmTctzS9MTw4O38jWq68gE/mz
         crig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        fh=3cd9cqDH0mVQHdwPpQ0q5Qj9pbSuEibZsOuJycnHMaw=;
        b=MOTKHESl0KeMbu2IoIMIPy8ORiEg7ECGx1dZTTJ8NfWFDu76CFKjAp+6AOA1m2IXaa
         A/3NqEp9t/Y0UFLSZoiTDzdbj/eResls9f3GSG1x2qvXA1nYTZvnvguH0wwHdvR08VjQ
         IYLNiuZg7CX/DRgKsACpzKYVsrc9KI3H3oxi+K/Q4PlXHThgXiiaTFhGVr/2JvMbnJIW
         4r9mBccxpetJdCZVAoVOAAOjTM9rmow4L2JyDxeuQx/wSlab+gVWuNAlt1fM/ympPmJj
         jJfzGl6aQ5wU5QryKzmCDZ0HY4ay886h5MnNdhc72MYLaIiRr2JDoToR0BbRM52WxRxQ
         FOMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792010; x=1798396810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=KjdzK2FCXV6CYnIjZZJ5BlA1pimz43E8GyedqbzAgCoMQdV5pTO3QDFDLbVof8ZqwN
         3M/ztavkGqPCSDpmm9fygRsQ3XPh0dZ/GkrjuAOsM1JQvx9YtMFIrJEixi9Jl+E7DsPV
         WKzncv14Uux/dCkEDWZLO46rhrFOHgVMzWq6mGcBopX5pWmmUaBNfrXKorbovOfcCFY+
         GdPN+gNyFxCCPxEqIL27wWT4onVBfKL7M/Z4C1J7lAQHjqrjx91nxAvMUz1OOnTF8vBk
         HGMT7y8ffyrGWmLjhhaex+kspegi6BsNvKWQOttZIiu8GIc0V07eJY908IX1zosb4s2D
         u4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792010; x=1798396810;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mfG5pPOyZfp+hmw7ojOz/aIBlAdRvg3j0pd7dyoj+yQ=;
        b=glNgUYsFsyY4srHhU2Q65Y3r8Ht6I3QAgeaXrnSZ5QYYItVSq0Mm35avp1kMKEqylR
         9gMAdZZvsn5blW5fUTz+BenoVPhpCJWf+v+0xmjyj1m4OIqyjtWVsX4PaMTZfRbo4RSG
         AkgvYBQAtjwZrwkVJzNERG4rBMZRu6ZhU65SszTGvwGQo6XbaaHXsWD6CRHeVx1OjLQP
         oEgBRoJR1W1jHNCcwa+1G1gr6Cq1bCYSJj2IJuCJthairGlCpiYVDGpYevFlqU0n2wbz
         WoJI8lga2O6Ys7eQyp+9hDPWzPRZ9bM3JJYxjs9YQaCnBbamX7c1acfBsWylMcPTHcJa
         2hkA==
X-Forwarded-Encrypted: i=1; AL+hErEpqPCYby8JtWctu31REFHluMj+t19rKART3EBt+hOJ7DE6uoo7OSSwyhH34JSCOEX6KACiH/E0AV0HV84=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2oJZbm4PmAbNJvNre5S9SvMHhEwJFXLjhQsGEBKl4oKOwkMYj
	/jrlE698S3fyQ/JfKzuGOj1E7a0QWDobFPuZBNUFMzSccp64xv2Dc3W2pGIeezvkRD0YvF5pBGu
	u4lMihIgjiF5L6+hLtbIHVpX48wsVYVA=
X-Gm-Gg: AZFdTZfNA2kIIk9DKIk57EilUNvVHZhPatC1sjHZfVKN6vCpiJhi2lRM7w+q5dezxtg
	1bRMm8W2KkrQ0d+cfK7ViD/t1DTM/2NqSsE41IAjje08a2n4bI6EizpYnvWaKqjzMPgvqP0DsFZ
	fISKRM4QOMwiynf5fOqjq0TKMG7Uof+5jMQlpiGZW07L9SuMRed3TdBubTqXdVod7eIYhjLVnv0
	c/S+AdDpGFjyI4PCBr6wJKMTwXogEbPdtxF2riWBCWnTh2rbvuQAzEcIupXBt/DBO/PB2gDprGN
	yWLTMiB4u2mIFNDYZukmInEP+17GZe+r1JnJtsHNfo07IJyJMbcC/ln5mYvbxL39cIMysXXS1mU
	SvO46HJlNq3HqffFLcMOJtSRBECeD7R3pnFylW0fUcRU8Q/xp3Xdi7/5KcU9wKi+jvjiWR+Ctmq
	g5DdUK2rNqZJFGxw==
X-Received: by 2002:a05:6122:2893:b0:5f1:cb48:3f54 with SMTP id
 71dfb90a1353d-5f1d9f08318mr1268736e0c.16.1797792010595; Sun, 20 Dec 2026
 10:40:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 21 Dec 2026 02:39:33 +0800
X-Gm-Features: Aa3M54pvu4cqoWwEshn7kDkt0Zbswillgtgf-wGcl_Q-rM989vw9nIiVxpLOy5I
Message-ID: <CAMgjq7C+5F+GOk238r8gOpPaUJ_xqSGFYzZsAd058iEvNQd_og@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> ---
>  mm/swapfile.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/swapfile.c b/mm/swapfile.c
> index 697ee88f7010..b3dfe68d81f7 100644
> --- a/mm/swapfile.c
> +++ b/mm/swapfile.c
> @@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t devic=
e, sector_t offset)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>
>                 if (device =3D=3D sis->bdev->bd_dev) {
> @@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
>         for (type =3D 0; type < nr_swapfiles; type++) {
>                 struct swap_info_struct *sis =3D swap_info[type];
>
> -               if (!(sis->flags & SWP_WRITEOK))
> +               if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
>                         continue;
>                 *device =3D sis->bdev->bd_dev;
>                 spin_unlock(&swap_lock);
> --
> 2.43.0

Looks good, thanks!

Acked-by: Kairui Song <kasong@tencent.com>
