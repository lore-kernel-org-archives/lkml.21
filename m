Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797302084;
	b=1x4yR93J21kwgVebgmA8i9H1ofYFE7e+R0DwivEHUNyvrHN8OAeFBvB86h4GdrIrS3yr
	 aH4khH1nBjet+7rWcTktlYe6GC153TTnxq855boq8fg/zmpi7aNYJhgnlbYEAGzQZrV6K
	 kWjvTFxqTROTlQoEB8kxhpmDMo/NEr88Zox2/hC57kaMK6XMOw2tnoOK9HbsPwykjvN+X
	 Kpvk1Bg4Nwf3bWqnp9M0vypIJKzNUwDmpgOtXSugQTlBjqU4Hl9f6qRJlYyKljqPkBDSa
	 Kb9t1hLS2XIm63BpgvX7+yYfZoyjntjjXBA4++eG9pY9VDA6N1FdUnN7knkSytE+SEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
	b=uE2Y2tJ99Gn8GQAzBEKyaL6XxehnYcLHtTUHZX28jjaModu99UXeH0EvmX615KYd7ln3
	 jJS6Y60pDNOKt5t0N0pcq1KjI8UAg0qfBQ+PevdXs0Od9a1rKw8uek+Siz9K0R61C2d5T
	 326mj/FjTDT8nfXbNL1vLe2nuXcBtWZGJzuL8Tdtr2R/hUZHT3Lr+B49JzhIPzpA5ylT1
	 cU1fly+P01faUtN6FpnKhQnP8B8nP6S8tKJWkegi6uBWIb9WlucQGQa/dv9GMquFL32p+
	 NccCd0/2V5MsnySnYjm9IeqEyDz06aZMC7mvkTXpnY0Md6vG/6U+/se1tRJo5uyqL/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6fIwb7s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34CF606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6fIwb7s
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso312896d50.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:34:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797302082; cv=none;
        d=google.com; s=arc-20260327;
        b=K/uyckdWy3tltTzazb8feRR2T4qECq5wkO5f0rq97+FBhrKSU/Fmv/msm8wMNKlx1O
         nGzlqk+8rUx9486Eubc5tCxg8Ndjs0eskmt02x6/Iw/mm5w+xtQUPi8paY3Iz4cMN7Lh
         zcQSknagFSwFBtFHgoMHPkwPJQ3t1m/5zl1FUcAptRs3R+LoeLbfZeP/75WO7Hemq4yE
         ZC0EDZKkFPTpE5nqmP8GTPd1XYU/FJEZ5voX2X7AO6xprmwDQPxosyJiOjcG7nCfLFyH
         qWEHTwO8IyRwHFRyzIbnBQ8KlTd9MOoahonHqUyURm+rWnSsCAwuQ0h5srBAv/y3eZr4
         ZWOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        fh=8KPHdAqrV8HLjb/E3dQjJE9eXsKd/5Q6zK0J5T/d+3g=;
        b=caMcRALufsBXk334oZkWq7KMZE0LH3E133Qr9yh+XgJvVVO/r2rfhbdY7l/x5fleEY
         /esz+y6xUgP4SsCTM/qJEYmHmndxAno7rOiJlcVcn9yLr8Y5rsuKrMpW/NYBzyGVYfLJ
         OD4+aYv85uEnxb1b5YMJhq0BltJfOf0w5bKx2wy11vXa0Fv2U1Y/AvbNPooKipycI2f2
         dX8s9FJb4UwIAJliIh1Oi+Gdt5LABbtHh0av7OdqWeWJi1pvONtsAvpa9hLm32rQl9s/
         RF1h5nUPbmtrElrvvcgAvivvRuV0Hu3jXSSu2AYqtyflxGaXL6PtkN70yWnfRFlmTgHw
         KYlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797302082; x=1797906882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=b6fIwb7sJr4MvK+rYdV9A3i0H53T3IguDsHB+SDW8rwYcchPfamIMJLy3l0Ys3Kain
         IgUvt9ApVEl1IE9GS0YvK4elJO3KElaDJw/R9qZCMKwa5PLHn9NWXDLwo+2SHKlcLIWz
         wTbyId6UVpW20lnZ+lFna3waYt8sSK4hwoQ2Zd0vdfBQgAtqhtdIrTcMAQSLBrEFsGvg
         OHsTjU4maa92lqeOoPAsRJOqlSehk9VVekGYeCtliHEhs3S6GEjDrtew0H7biQgKtcR0
         fs+oCB7SvGpjnNmWS0Bnc614mBKlNZJbUw66/sdOb2xcym9xF071r4tMHWRXyHa7jkoO
         6vRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797302082; x=1797906882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3VwLIN6ybLI7vKizZFK/h8x5GuYslZpLTcJINau6hw=;
        b=m0i6tXYAyMoBuThR455ru3qN7XoQPdBiOxKasKIqCmesnl42+uQ09LjrEhY02h+EMp
         ULlKi/YvRJ+3YW1FcqqI8suEss5fZb63R+tMfuT/ktAtk6jdz509SG3zLJvdgBOGlTsO
         EcroPDT95NKUL0J90jj37N2cpYDITfatBs/7gTDFEToeeJfIjJCmGdIsfIZi8ribWmJu
         HM1LsOmQzC4518MGpWgO74ZWp2F1UC+92409UHvZpYSVHWlJRUs1ORncUr0t+GJOG6/p
         vxz/c2wnMnu6FiCVc1MUIPYQK2SB9y+RdYToJD1gE1eYqnQ+HnTRG4LekAAFBEbGxMX6
         QaTw==
X-Forwarded-Encrypted: i=1; AL+hErFmWFXKp2TEtdccAn5n7Bs7T3qXd7UO3bfte3tGlgMuWU8w1MTh1sYusJOeAIoaePLRp4zFJ4BuznEIFww=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8ToHHrddm+AbhRyAmZU5IzZ3g0i2UlBy9Pm5qUcCdueABHZw2
	Rtps2Cn1TXFUBZ8FE7a5kvfV8tkl3Sq8i41NMEWzWhgA5xkY2Wf6U/r9Mv9Nsl7O46uuiTXdrPI
	SY517NxIMn5anFyqqpSveO3Txw8+zF9k=
X-Gm-Gg: AZFdTZcIvXenGjbH7BUcvwktNvv6LHR/EYkq7hRc9agzHMkowlScfTAkTTveTnoL3xB
	WzjrOMS9W2K9CDAdX61yAyEFZb3EsYQp4Pnbpcskh1ySNe4D7fXNJznuIIslObys4i+omkZwTEZ
	ggp+9KLXrpoVyxpiibie0fsyPjF6TWEdhmTP9dQ4PHve6Jag3ByJ3jgw9VyIQI9n4LxmXhuqdJQ
	bHdxtTRjcEdYdL3qOmapw3oM+lQjJSiGdhoSzhciWUnwMoeMwFARiuXy2uf93LL3EfB4oapgsmC
	+hvibknTdLSEYvw1N/dwfZjy0DSaxz0rasOCMB2v3MH39kwcKqV3aPtCHa9TjIS9BaczqlWSRks
	zpAHC4GFD99N2KtPxRfFKxRRn9L8Qx4Z9xa1AeeFoK1gZVeKZs29rmVrppv8NGUw67BrTL6yvGy
	D02Bv9ihiFYNT/caC4E1UAU7Qo7Yxsuj77wcFtICJz7igpBEFISmpNFlHNdnPwkg55klrw
X-Received: by 2002:a05:690e:4791:10b0:67b:e78c:43da with SMTP id
 956f58d0204a3-68067e1f8a1mr1705653d50.122.1797302082331; Mon, 14 Dec 2026
 18:34:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <20261214174009.95841-3-ekffu200098@gmail.com>
 <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
In-Reply-To: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Tue, 15 Dec 2026 11:34:31 +0900
X-Gm-Features: Aa3M54rhNzsvn47M3X09URhP5H7j9CSse7iIl4Y_HYsQUw0Xihiak3DuOjkayTo
Message-ID: <CABFDxMHJm3EzA8oZGZUXfuqM2f8Pha366MdLA2-d+P46X+z0UQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Liam

2026=EB=85=84 12=EC=9B=94 15=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 7:35, =
Liam R. Howlett <liam@infradead.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> > reserve_crashkernel_cma() prints the requested size, but the reserved
> > area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> >
> > For example, crashkernel=3D128M,cma on arm64 with 64K pages prints
> > "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> >
> > So print the size of the reserved area instead of the requested size.
> >
> > Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> This just for a backport?
>
> I think this conflicts on mm-new?

Oh, I just missed the conflict with Usama's work [1], which is already
in kexec-next. I don't think a backport is needed for this. Please
drop this patch.

Sorry for the noise and Thanks for the review :)

[1] https://lore.kernel.org/all/20261106165142.2847916-1-usama.arif@linux.d=
ev/

> > ---
> >  kernel/crash_reserve.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> > index eee37a11380c..84b8d31cfc55 100644
> > --- a/kernel/crash_reserve.c
> > +++ b/kernel/crash_reserve.c
> > @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long l=
ong cma_size)
> >                       crashk_cma_ranges[crashk_cma_cnt].start +
> >                       cma_get_size(res) - 1;
> >               ++crashk_cma_cnt;
> > -             reserved_size +=3D request_size;
> > +             reserved_size +=3D cma_get_size(res);
> >       }
> >
> >       if (cma_size > reserved_size)
> > --
> > 2.53.0
> >

Best regards,
Sang-Heon Jeon
