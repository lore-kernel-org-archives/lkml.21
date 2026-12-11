Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009221;
	b=Z0J6DpaOwu9OPR+7lKEqLKRgQl2hVxtYFBeUu8Sj/LC0UkoFQIMBBqNs7NJ0MQi/g34Y
	 atNhLeu7HoqZy/EwQAcctuw3BZRi5VoobrJKAAH7P6yIyG3LQDuKpi45RBuZHcIU4kxvG
	 PhhI3Pbe32og3VyHpD5IcKoYIkqvyG95qlbrlkrya8EdJv8A5isqEyJ028ALepQLLvkCR
	 tUkRQXGIdXrYzGgG8SFEuyEacYN7TwLRKyx0bogBdCEWQQ4hDhLiaqT1qddNzpwGrZU4z
	 kgTnBmYInTO0eqrbpSLzEBDa7RFaRBkLyL3XvYyWNtLpsfOXjQFp8KKcICXuGCxjtjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
	b=I3pba8kIrU/5quEFyh7QrfpPJAtE8fIP2GYiBUnjxvjcnpHW9aTzQBlwKE8tbp80Pjpu
	 oPKq7tPZssaSzzX4N78OFv5XXcQPToc4cZ9nme0j4DQ1RO7/DbWftWBQHDBQkz5p9ETt8
	 gr0Kx/8STqeJpwoXQpzoKFOTlSRuT7Knv9cCws653U8uAwTe/nQY2f11dIt12Ccn6JZLv
	 CuR92pPsCAfs7YrCsTsFAvs7ehjle0cv7aw12Jt3WiIM18q44+GfuW+9vSzEk+9YzA9Ke
	 z/xRNHMgz1WlFkipeY+JoGOoyMxO5Bs/5Qzj9mQiAG2/xRvSOimxPMLm9TnRGG2L4lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjbWZRH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EBE606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EBE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BTjbWZRH
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-6804a308d57so975352d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:13:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009219; cv=none;
        d=google.com; s=arc-20260327;
        b=MhBAamXSFJ5hPXMOqqmTIFFQ+xPtSJuwByccSxx544NxMGSgV/oM1DgNW91cbwPlb6
         PuCY7oIBD8zADjDRbKCmSBRPbLJDQuuHEM9VECOhsqBb69+9oWBcDAhAcPzCAYvRO2gr
         6i5DEId4AHv2CMXI8y5THZRK43MDbHZIEdLAxUmUmXWScfGEb1SVSMLSJB4zTgbVHTuE
         kWHXEgY97sIY+huERQqDCBRleR9yh6xyvVD4zyeynN65WEbeSErQNSHY55YREhodHrAW
         20z4xY3YkToT7BA0XrsN03R+Ss7sg5UskxQ0ddxEZlrqzS4kih90Hqzy1Ds896gB2Qdc
         o+dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        fh=lOV29czIODKNI8EcpqM4XiqDJTQVjwSDI94QhBvqqFs=;
        b=mMLh5KigzCcoUSRFblGCgtNZg/+oavSL4fhcspZLWUE35ZXGBCumfLMiBL6BvIxn3V
         nw0pYKbKFwKreMTsMhkXtw410aGgBdLzGBI1wHumY6GGi83BoPpB+3Kh0rbQPKIxNFlQ
         Spg96WAojhnnrhKH3IivAJF27b/so3hmdeyPDQhrA53siwx38ow0zdkuZGyZccQ/5Irk
         TpvjTNnifby24cymptMkHnBZ4tWWupP0wP43izL/hUlkeGbtm7BivEqihfxeGtq1E9DU
         1ordCLZ1eNyDOrjXMkH9zI6fZzS6ZSrqQ6ejADDdKYnZb1iHZmoADQmI7fbw12JlQ4Kk
         UXVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009219; x=1797614019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        b=BTjbWZRH7xPFDfkoJyB46nQoeVsxU3gQyn1rBV4NO4E+2Ld5nnr28hecyoDQa/9/NF
         ujClIvJmqNxfXU7TovlEZ4B+hnTBeuxQ4KLhfsqEsg5j8T12ozqgl1cFd6YFtTojhDTH
         J7CYrwDBMzBg3N/PqWZP0P1HNfUWqBM/ip1gqg7z9HZmdgZB0RDAaAzB5HtQfDP6BIAz
         L6mjoPr0H+elZ/xzS4pn57B//H5qmJYeA+HtWDbs7bM3IW0wMHXjPm+t4ingoGK1jlzN
         xXF9WYqBa+Sa2Zia2J0MM6BWNWQ2V/z6Vd1W0aFMLORTklTFv4gcaeU2rjzftxLl2JxP
         rSvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009219; x=1797614019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DGri006IEKMJ5gDy/ivZ0arK9FLpKawaablNhS4xuE=;
        b=x3mzTV1zUXnbqCIvszBgRADP9TTGVCaVCYY4k/tq+sMIJu4jFHCmZ0gjkGnuUEv2PW
         RBCN4F2RxrSRVMjrH8Pfq8X8mf62Tn2dKMYzM+G4X209rJbKQLKDEG+nXN/1qMlL9UkP
         /eFODAV2K9dTf7vEHOP/LJqtbjWVJBmG0FuanpWCIlyWUhU9cWhy8K4Vs0Yrr0Ibp9Eh
         HlwVhdcfcKPuUqHY59k/aoL7oMw2/x4p59FMXHAjiXqQzsHG7JeXSAgGdKTtQuzmw0C+
         1bArxDiTfJ8/Lf6NG7DUzlJZNmq/7chRZ9GoZQ9/46Gx9bR19kDVrFV0I1HL8RQBxBVY
         ur9Q==
X-Forwarded-Encrypted: i=1; AL+hErEcnqRs4CSxXMiD5GdUuAwe3f/5RtyVdvaNwTMN/7DtWi5vynIT7wjLzEGAHLxsFOopAIeqIUFtl5gAM/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Bngx8IoNTCwptP6JLtlUQILHvHk2IKtYiDNnjRM7zSH692OB
	5AIg2HxOEh8Gic6koIX1R5sjpf41ZuKxP6LjBk84lzXc3Ze8J/gxpcScZqQJiaz/M/Tio4X5rpZ
	76BARbGx4Dlwl8qzjz7oU1o03rpuK4ck=
X-Gm-Gg: AZFdTZdEbttPxVCQYX9hLukzxFELGNPNtExuxvs/EIMV7i7uiju6QIGl9pbCos6zVyC
	PARrvOAlTaWgcnsHsNVwm9VJ0WHlFrlacN2pYHGxqxxaFxWngCeIhEvbg1OfsdHZOtDN+rONQO5
	5b6nR6oDrbEDCgXZvHxm0wQEbYvVshS1dCEYKOoLiyezmojFB8LZIiLOESMhqlw6crWAwYnUpN0
	euv6tyadOFQkkQcN/TvfnpgtlXhyayyFWifvgxknzZo5lfYD5CjB6SePzhUTO7p/Vk/TXSxAytU
	nOn5oSR7mg+eSDMwDb/zw3oi0xPtwDhHFcNbGPjaO6XYBpD0Oa6GbGkHor0F0gtdsAKaPFeFQ3V
	oAYjY1HxnMO2g7651b/eA8pCxdyMzLtDyk5E08ms8rhW89FtWVfHqrm+lMIhD5G0AC7+ve0Lsq0
	GFhJaEEQtskK9B809pGnQb2sszKToZsEkCcE2qU8mn83h/vMI=
X-Received: by 2002:a05:690e:1443:b0:680:2aab:9ff5 with SMTP id
 956f58d0204a3-680502937famr2100349d50.97.1797009219509; Fri, 11 Dec 2026
 09:13:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com> <axvmBRqFQdi6CKmu@minisforum>
 <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com> <axwlNCzYz4JnTyQ6@thinkstation>
In-Reply-To: <axwlNCzYz4JnTyQ6@thinkstation>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Sat, 12 Dec 2026 02:13:28 +0900
X-Gm-Features: Aa3M54pNcFfNCpGRZFnBmLZUm32Xd7k07YJkvCw4C2iWJ6WomglxDOtCParmwFM
Message-ID: <CABFDxMG=Wgsm5PtumZ48K2UWOhqW0sQzqdYgWHD_NfmUE6Nthg@mail.gmail.com>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 12=EC=9D=BC (=ED=86=A0) =EC=98=A4=EC=A0=84 1:46, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Fri, Dec 11, 2026 at 11:18:23PM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 9:=
23, Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > > diff --git a/mm/slub.c b/mm/slub.c
> > > index 947cdc1f6b4f..7f37bb7464e5 100644
> > > --- a/mm/slub.c
> > > +++ b/mm/slub.c
> > > @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void =
*p, DECL_TOKEN_PARAMS(size, token),
> > >                         return NULL;
> > >
> > >                 if (!ZERO_OR_NULL_PTR(p)) {
> > > -                       struct slab *slab =3D virt_to_slab(p);
> > > +                       struct page *page =3D virt_to_page(p);
> > > +                       struct slab *slab =3D page_slab(page);
>
> claude flagged this will silently break in v6.18 as it applies cleanly
> but page_slab() doesn't return NULL on v6.18.

Thank you for sharing this. I missed that too. 2bcd3800f2da ("slab:
Reimplement page_slab()") # 6.19 change the implementation, so you're
right.

> So I kept it as:
>
>                 if (!ZERO_OR_NULL_PTR(p)) {
>                         struct page *page =3D virt_to_page(p);
>                         struct slab *slab =3D virt_to_slab(p);
>                         size_t old_size;
>
>                         if (!slab)
>                                 old_size =3D page_size(page);
>                         else
>                                 old_size =3D get_orig_size(slab->slab_cac=
he, (void *)p);
>
> However backporting it to v6.12 would still need more care. Ugh :)
>
> > Looks okay to me as well. I'll address it and send another v2 patch
> > which only includes this single patch.
>
> Since it is pretty tight I am queueing it to slab/for-next now.
> I'll post the adjusted patch, please take another look to make sure
> it's correct.

Okay, I'll keep an eye on the backport patch too.

> Again thank you for fixing this, Sang-Heon!
>
> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
