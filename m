Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274515;
	b=RqACArxeIeLqf6bSRNSsEkzmyBd5QHwCiWTmP2HLDYCFadWpizRFQ/g233NhZDGQ7+Eq
	 23KymUTUOYHoAiSxnHIyVI6Y8gAwbgpzYsdzr/i4vKixo1LWmC8STP8VAi2Qxndxwyk68
	 19Yd68iLdiiYfqGuJ1PBTO6QsUav/pc54kTaj1ZGUEWWYoNU2T6+9Gk8E2s9robeCPezP
	 6VsmHspYX/n3uiVsJIHAfzbMWEvI29k4uzclR+SHqxWyoeHK3XymyTo5uJjzyzk3oDYeE
	 VvZ7J6isK849xRzKRTKmyJgskJwHYRZnmuL+wqn1L+zBORzsj4CRSShX39DKtITh4kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
	b=HdyKlyB9ikCoKWX0rrD6FBWa8eiAXoizKQGuMXgqz8gVqvkGRtHEdHbgAaknpsshD41P
	 rvs4QAIkPkcG594ivwzlgdsuA3nmMkeDwYTKz8Ft+Oj6Yktvp+4418GBV3gHg3FAvFLaA
	 TIujqQf5HsF8yTHbSvVVUEtXw/WfJckQA0+YH8q1v9nHlhn/QpkT6kRCaS4X7ZUaff51N
	 biLqiyIUL2mylsMgqsjsca2ur0kXCaMDtOGtG3XFrNpOZDI7S2hAVutIbDIUOW2xp3ymS
	 8CqlufttdG3O8dIlNxoujGve7i9GGSC8iFHBJ9FyFpmFLknU2s0KCgaFrXzvLihzM2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMmM11uN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C99606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3C99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMmM11uN
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4c8472c01so3007267b3.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274514; cv=none;
        d=google.com; s=arc-20260327;
        b=XkTpNYfu5M55UphmwEbfcjk25VVkf2MZnYgWZ4aX+sD/LTW+giJfCydT2FA0LsP5vk
         Qy/peF5UYtCYdK4WlheNGydGlV+Mp51xyg8X6HQ/OO+yRnjI1rHBhEncFEGTGMsLXfiS
         At/Qliqz+e4uACpINlVWose6JwwRE9A75+bjXVRP+iYDG+Rj2UWhn7NnmGd5GbDD69/Y
         qLiMzGzBaG6f0+HOybHyZo5LEgYtEjwI4X+fxatGhtn6lLs+MtICqolJG8CfbCMsaybY
         iwcs/ztEpnFMiOCm215zunVkPVDw7iYMMPtAvuzU1DOV0GuzJz9Ro7z3av39j1wJ96sl
         +nbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        fh=rv2czhPEtsVeo7OxNgvIThc6bHGIwv7Tq8zexgB33PM=;
        b=FxofiZFmsagugOjO+TQhi60zB5joQMsZFZmV1h8pEU7Eh8Hl6yMW2ObJdSXGMpVVAQ
         Qv4SR4gWCUt4QeZvaWQZQRraAcGO5DaBvPqROAQHWAnYdoVbbXqnx8g6iMPHZ7KgEyMB
         UaAqVjJA9/GzPppUUc2EO2isLizIPszZd1ChFBtmhWZbdQpsNYgYEYLq3r3r95R0uwRT
         nxuY/0YxPcsNHYTLropk9J77pb1tV3SMLqpmBf23yOlMGGQNEL+BVjWaLxAX7zTGkDdK
         KDs84ddV8GIsNbLD9iUtplnGpkcpl8eBxUmleC4xNKXc7t+T7Jmg8+TPKDO6/k+gsSN0
         8aEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274514; x=1797879314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=JMmM11uNeTXsYLSk3RHgtzbDLz7CSvKWZoilrIgSFDr4EBNmVR1oOPaMAN0BkGRRf0
         v2CGasjQJWAhpQpljiSzL0vu0LwrK1+rUAT0riya2kPgh8NFIChmvVokOGe5c7Bqsb4a
         Os0ZbUGA/uzaH/GZZQh7RoQ3Tp/rO3LHPUc2DfiMTHpL6KHadcDmDEKxlW5rONl2+ZF3
         EgGcF6PU6k+QkZjeDumPDkQOdIqGl53iKLuWXEDtVAM4+1BZKRq3G4llwdouUWK7t6W2
         VG9yHZR4N8pIS1KlWJwyOoCC7f9pStwo7rlOzlt+j4HB75BsFgP1/POpaABNtN9Cutug
         FeGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274514; x=1797879314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alrdS8o9x/CtHzdRxTruvnXBOmFwrfGOlce7AdJ3cno=;
        b=Ib5sfgbqCDs6Xe4a3pTOT5Jt0Py73OPvaFV0oS8fhUzQaRinFQqm5wnMsuNiMWipjH
         oNyLU6s3LWUFVkp+ZLxU71BXwKLQtkC1SDpgP+6X+gmWuYHzua0EOfkX7QgAkvg9ji2J
         3wjl5qRXWgQlWbQgAPSsofVBqQrsbG29SVAJEK2bYhnhPP8wpaOas5omw8yzPGqg2IWn
         1qYJSSz/nISo9k3q2PlXxIqojyTfNynTcI+UxJrTb4FQKXd2xjFe+jiHKJCEbGHjvVcU
         oPRwM9cLao3+FiudcqT30aJzxVAs5YLMYWGGkjWBVIszwk1GdVo7mizaVmCdXy5tGUpZ
         8j0A==
X-Forwarded-Encrypted: i=1; AL+hErHlotM/5qrTXpF7ekcnmkjgL/PrJnDhlgHgi/T34o7QWBbRHB7+5SJYH9zm+/kwQ4K8ceVyPVn2CAzzPPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeg2JU3NqHq0O3kPFJViXWfEcxxNTpzMkKUPEYeZNiRhx8723m
	HM/RTft7dc+OxM9tYZTdCR7mi3dUjoNCP9v1616TnRnBrjgodS2rgBv38Baguoi3cOSv56+pK/h
	kCyWPJtWo2EW386Y7/QVhAdfG0TH0mk4=
X-Gm-Gg: AZFdTZfZYzvQeI59i+HOn4VvMNVkqdXUKqlWQ5BUyQGoEr7mI7ZW7lozLieCbhgf6wi
	5fbBzHKFt5kwJEZyUnF89WEuyaYx2pkIk2cCUjwG/Viyy4IhYU+Jw9D8cT/e8Z8kGmVbtunyXei
	e4tdXPpiJyqQgLcwYPoA+ApNFMyKIjOzDzu46jp+dd0m6U/MOURRzIzGgPcd6mYTd/5i+6RiNw6
	442kQcF6AzdB5+QmkfYT85qkWgGgzP06XvZKpZa/iknH3A0wzZhjOl4X0fESdBugXGzrtM3N8NU
	//AFySnZUIFyYYSHD98m/VKcmsCgj3lQm0T/Ppt8ynq8Eze7SH8QB66zHAJbK5K491+eFI/Xl0a
	v/pONacncTnwEbRzEKYqMBnsyo2SuC4Zt87bu4uRr2+XZ/M1gsAeV9ohw
X-Received: by 2002:a05:690e:bc2:b0:67c:3a93:624b with SMTP id
 956f58d0204a3-6805e7bc981mr7554942d50.4.1797274513922; Mon, 14 Dec 2026
 10:55:13 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:55:12 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
References: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:55:12 -0800
X-Gm-Features: Aa3M54pmFixezHJG7HUdDdN0rhLAlmi5OM8FhQhm-2IM7_AtncwLdcp07qiiuW0
Message-ID: <CAPAsAGx09qnjDOddqL16S3tvsShonC1NuOpej88B8uZRSML-mA@mail.gmail.com>
Subject: Re: [PATCH] kasan: fix resampling of mempool page unpoisoning
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver <elver@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
> tags sampled allocations with a random tag while skipped allocations
> are marked with KASAN_TAG_KERNEL.
>
> When a page-backed mempool caches an allocation in add_element(),
> __kasan_mempool_poison_pages() already skips unsampled pages. However,
> a later remove_element() ends up rolling kasan_sample_page_alloc() a
> second time, from executing __kasan_unpoison_pages() through
> __kasan_mempool_unpoison_pages().
>
> When remove_element() rolls a "no-sample" on an element previously
> sampled by alloc_pages(), it skips unpoisoning and the region stays
> tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
> the random tag. Any subsequent access to the allocation (or returning it
> to the mempool) triggers tag mismatches and false-positives such as
>
>     "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"
>
> during mempool_free(), under
>
>     kasan.mode=3Dsync
>     kasan.page_alloc.sample=3D2
>     kasan.page_alloc.sample.order=3D2
>
> Note that in this illustration, mempool then drops the element (as it
> should for genuine double-frees) which leaks its pages, permanently
> shrinking the pool's reserve.
>
> Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
> remove the double-sampling, as likely originally intended.
>

I wonder whether "sample once and keep the result" is what we want for
page pools.

The alternative is to treat a page leaving the pool like a fresh allocation
and sample it again. From the mempool user's point of view there is no
difference between a page that was just allocated and a page taken from
the pool. So it seems right to handle both the same way:
honour __GFP_SKIP_KASAN, sample, and then either unpoison and tag the
page or reset its page tags.

It could also make the code simpler. The stale tag is there because
__kasan_mempool_unpoison_pages() does only part of what post_alloc_hook()
does: it samples, but doesn't reset the page tags when the sampling says
no.

We could let kasan_unpoison_pages() do the whole job. It would take the
gfp flags, check __GFP_SKIP_KASAN, sample, and reset the page tags when
it doesn't unpoison. Then post_alloc_hook() and mempool's
remove_element() can use the same function (kasan_unpoison_pages()) , and
kasan_mempool_unpoison_pages() is not needed anymore. For that,
remove_element() needs its gfp argument back. It was removed as unused
in 8cded8668e1f.

OTOH, your patch is small and likely will be easier to backport.
Also mempool_alloc() takes elements from the pool only when the regular
allocation fails, so in practice the difference is small.

Probably it would be better to implement my proposal as patches on top
of this one,
so:

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
