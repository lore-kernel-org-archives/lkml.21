Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275408;
	b=rf6hrpP6Ga38eJQ9fAfd/7dQGLLQdW1572MriYabCSN/xtPihnT1OxTNNjHMuWmnnAfl
	 OUSTXNdMsOcTqYhrkAsJZ1gZq/Gs+5LY5N656X6qp4cJGBM51WNn0RMM20xhkD+rMSttw
	 bAHfoqEsxX469v8LLyxUcaYSZIlyCpL6SooBe+d5IqYOj+qQcPtSte1ImeLRRMK2x6Wk9
	 2cB0dd4yjF4I8bPrpOCAEcK0LxJbt5+fojnEyw4PK8YS/C739cahCtV+m8CW5X4QAkFQa
	 eC6zuPlLVih1a/39fkkmZg0xkuJ2SRP0gGqrw02s/SlUrKg/CQb5bhQgd7BENHOu9/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
	b=km8WRDJ8XriDOlkNK3hsYZNnGNYKOJM75oA1wBwz6PwggZc6j9e9BXy0a9eDI7Ztf8qB
	 UNRZXfRZ62lUmdyP73FBZo1vxqwPnMpflxKYKfnvMCjM9sPjJSqVHC9/jTP40ucP+ZDBq
	 y0FE+pLAUHxLVV/0BBppvQGMI8I7hIQ8SsRQUMmUizG6xggG7p1CRaoi9AmVWzsQko3h9
	 t0jZUBsBgHN2iHwGuHdiXPPjL027DXiZdjObHC38UNdMgbheO5ooNOyCtSZiBEMfWhbGz
	 11G0NB8GG+pVdjCyylU6XYKRn4m4Oy2MY3sU8TnFTtBmKwWuG3MKohyvuHqiBWKhAnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRhMqyET;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08124606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRhMqyET
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-675ee8fe788so631d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275407; cv=none;
        d=google.com; s=arc-20260327;
        b=ErafJ648JSV/Gal18+HugV0H+mv9waU8hMKSwvP1Id3h6+DdlnqQm/UFa5tbvARB3P
         WjOrB0dwPApO2xRNgPSNJvRc/lRVVWR5oy/WXhPuxPOCgKbvwXSKrMPx1tx6dgDEPNu5
         slAZKy/q+EoLho3EsiZ1HA6L7ciLRukAO64Of16PZMugrvd1xqMKB45ypIWgp5oukMrV
         GD4ZqescUZU36FL7Rd8Kx6J3sMr56CwqnoFoE/oHOTSk1Yxle8PEDHxBBaKToIvLW0Jg
         +4npuatyaIOCK3RUmTFNzTNh88HBkn0QwzBvqT7Odw3NzXnASIK0qHBazquODKLe0Wb/
         5h8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        fh=DAsWEApPtRQ/l3yyZyCzFldyfF+zhBZICnVEPv/oihQ=;
        b=Nxjihzpxr+IBsROT6xWa4guucxAWgwzkcEILASrXOAaZ+b6TEiY5TY5oIhgvOdhLR6
         qsX31ObOOyxOkZ/gQTkR1u2af3/dGUR6d1Z96h1ndxxjVQXcDw6pREvPRcMaBNDluJQG
         Y5acesihMpX3L7mXv8uYoy73dLuPujreso3ucuDDnbpu7zuCvW2Xneo7t8PZ/5eFb33n
         aSSXqXBEqLfO3QB2XX6kBZyK0GaLHHYOrno8aNizdWq2vzixgaX6GZ3U4c+pGn6P8Jpy
         wmOu1xr6F491MB81vAZdeH8yRc0YnyjwESnEHNqBx5HDlKF8BG49k6UbVaeRwDi5HbtA
         WyGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275407; x=1797880207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        b=pRhMqyETUdUNsIYz2aRTthHrA3+KEXY99RdQb7xDRyl9My7hEP7OWy8DcIDj3YSx7h
         wjXDLuCn8r2E4fhLJwwwZ4Cmp5AcFMFVESwYnkzA2k83tJIl6LpdLUTiFvc2vgDbEZxG
         CVO2VEmhdQjifyS+kPhAH2wckRpVUnFGT31O0wA97qw5Qm/yyiLrjKX00MnkXVs2tU8d
         hcjLKCQSi8KypJP6YbiQNnUw25/05u03Gdj+6lqcMfTrHDC2TxUB0kwkAKZeUIPgq0a0
         KPjRFK27MEBoOOyPHAcCFSujDmf/JZFNaIo0wgPNoWhjGyGnne4Wh2Mbgt41/Wuvn6Gs
         5rEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275407; x=1797880207;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=685suqQHIEdRYIf3MHb0D8nSfg47f84gRN/0tMlwbig=;
        b=BqzxvLp6ZfSkCLSFzsfm/NU4LYM9eOgtBvrA2rOD6c4GoX+Ik69O7hrU3bi5gHvV/a
         7UqaP8Tp2o3k4DPgupt7Cz+rXn5LZT2hvfk3URrMlyLBQvlgAgHhPHo4KcF6WwtyqwJ1
         0o9jU7aifba3/hBrNy6w7lY0PoeTABYu0/AT/cvolyYPmuJpMKz1aJN/6H/D6ij6YD8d
         LSOX1aImmJYfuPpaVQ55Hk7m4cC+aACtd75gtrReGugiRFMC72kjqOQKR/kjj2tn5GjH
         rxzb160kiQnFEPkW/Ka2EzzMvVbh6VyeOHkkS6Qe2TpqVY11e/BT1zftHr3ezUNDYBz4
         Atzw==
X-Forwarded-Encrypted: i=1; AL+hErGozK3pzDkNIHObCaGUyr3oyS8/GuxS1vLNRNgO44XqAO6+RpYQ7olZ2Ix5cCR54TdvzTtQuxcjsyW95Bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbNi/OQEVGfeIPnxJCc/1yhqNPvDpIIw5y8Gm7ohE+PRFCBav/
	VrGaJDliGNFaaWQyjyJOzSYZDJ/BifaEB0N0ZjAremNw9/72v0Ayq1EkdNJaosFAFhHdS0V5Wfe
	y3SWhrhqSS6nub5P2O1JQqI/0lQiwiBY=
X-Gm-Gg: AZFdTZeSjd11CD9h3uWPBRS/cMXzqhEJR6wPjeJ2PlGTDy28j1R3E+KQ7vpjlow5uXa
	FLeAWKMr++dOKFFx7Lrs0RygRI4Vx3WfqhYju5IcX2S5iRuquClbpL8wIpk94ZvoV/0wpTYMJQX
	QFWZGqkFJq12BH/HwOhbGvhOO+AvNAdZKqQJNPBT1EV07ni9J+mdrDYcpyuIYvBIeB7UCMBVTTY
	P6Kj1TepUYruFDgej0JUYsgoHGv+67KlZ6lhSeMe0bO8pj5XQFM8DEkKxDKVRzj1wNsezd+IbcP
	6Z5RYXi5rWNJXqGnAbFFgWV618oQiKb/ST5WA0qUN7jZsNvaM5JvTPTmIHgDpKlSm4NmRjvMBOp
	/oOhUAjBMrSzg4k/k7YKbhTV9ZBgCpg10AE74eWtMIpg+Q+9fBvY8L/mw
X-Received: by 2002:a05:690e:12cf:b0:67e:5ab0:9900 with SMTP id
 956f58d0204a3-6805e8964c2mr7648203d50.5.1797275407084; Mon, 14 Dec 2026
 11:10:07 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 19:10:06 +0000
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
References: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 19:10:06 +0000
X-Gm-Features: Aa3M54qO0AtXD3A_HhAsE5wkWbJ1k9RVaW6rufFIMOdzVdJ73iVJFrim6RGFjuo
Message-ID: <CAPAsAGw_FLK9mqSi51eont3dYU6tXD7c4aqMeT=e_nWfXCZg1g@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: simplify should_skip_kasan_unpoison()
To: =?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, David Hildenbrand <david@kernel.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

"Pierre-Cl=C3=A9ment Tosi" <ptosi@google.com> writes:

> Commit 53ae233c30a6 ("kasan, page_alloc: allow skipping unpoisoning for
> HW_TAGS") introduced should_skip_kasan_unpoison() to guard a
> void-returning kasan_unpoison_pages() using !kasan_hw_tags_enabled() and
> init_tags (__GFP_ZEROTAGS), so it had to explicitly return false for
> CONFIG_KASAN_GENERIC and CONFIG_KASAN_SW_TAGS first.
>
> Since then:
>
> - commit 6d05141a3930 ("mm: kasan: Skip page unpoisoning only if
>   __GFP_SKIP_KASAN_UNPOISON") removed the init_tags check,
> - commit 44383cef54c0 ("kasan: allow sampling page_alloc allocations for
>   HW_TAGS") made kasan_unpoison_pages() return false when KASAN is off,
> - commit 0a54864f8dfb ("kasan: remove PG_skip_kasan_poison flag") folded
>   the sole call site in post_alloc_hook() into:
>
>       if (!should_skip_kasan_unpoison(gfp_flags) &&
>           kasan_unpoison_pages(page, order, init))
>
> Furthermore, __GFP_SKIP_KASAN is already 0 when !IS_ENABLED(HW_TAGS).
>
> Therefore, remove redundant guards from should_skip_kasan_unpoison():
>
> - IS_ENABLED(CONFIG_KASAN_GENERIC) || IS_ENABLED(CONFIG_KASAN_SW_TAGS)
>   is covered by "flags & __GFP_SKIP_KASAN" folding to 0,
> - !kasan_hw_tags_enabled() is covered by kasan_unpoison_pages()
>   returning false when !CONFIG_KASAN or !kasan_enabled().
>
> This removes one redundant static branch in post_alloc_hook() under
> HW_TAGS and keeps the assumption that __GFP_SKIP_KASAN is HW_TAGS-only
> centralized in its macro definition.

I believe the intention for that static brach was to avoid additional if-br=
anch
on allocation path when KASAN_HW_TAGS=3Dy but disabled via command line.

However we can move check for GFP flag into kasan_unpoison_pages()
under "if(kasan_enabled())".
This would leave only one static branch and no additional if-branches
on kasan disabled path.

>
> Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
> ---
> (Based on mm-unstable @ commit 6e0881316159)
> ---
>  mm/page_alloc.c | 13 -------------
>  1 file changed, 13 deletions(-)
>
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..0bed264f4da4 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -1793,19 +1793,6 @@ static inline bool check_new_pages(struct page *pa=
ge, unsigned int order)
>
>  static inline bool should_skip_kasan_unpoison(gfp_t flags)
>  {
> -	/* Don't skip if a software KASAN mode is enabled. */
> -	if (IS_ENABLED(CONFIG_KASAN_GENERIC) ||
> -	    IS_ENABLED(CONFIG_KASAN_SW_TAGS))
> -		return false;
> -
> -	/* Skip, if hardware tag-based KASAN is not enabled. */
> -	if (!kasan_hw_tags_enabled())
> -		return true;
> -
> -	/*
> -	 * With hardware tag-based KASAN enabled, skip if this has been
> -	 * requested via __GFP_SKIP_KASAN.
> -	 */
>  	return flags & __GFP_SKIP_KASAN;

The better way to simplify this would be consolidating all
kasan-specific stuff from
post_alloc_hook() in kasan_unpoison_pages().
