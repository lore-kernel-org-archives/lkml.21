Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797094004;
	b=uvSgYEScXfXQ2HO+mAcTkr0EZtAflJMxt7ASjV1MXutXFwERKmDLQpTZJBgMJ2Dji9Es
	 YGy8t1CGG6kb2SNsqiX8Y4waX0jX+mQ2HXb/OzcCj3PJwpOd3whLMVCjJuTiA7pOsVIuy
	 nZ0fc+nzSe7hTJu7ZiQYZTVutagZMvb+D4FRsE1Nm6X+GhjrD17BDiu8OoXDCM3va5MTD
	 Z9fzCvn67/el9fn/gjnaa20xLxi4suR6zK6mbGi6OFp1z7M6tZMnvZEnVmuSX6BAoLfJl
	 EE5jE99IT6vD8kFyfUoQJxcc52QlwVWYcejZaDXn4w3ztQ7BTiAKoI+PHJOVkYUpINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094004;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QVcvyY0y0uwJt+RO3yEbuR9V3QgH3G3REh+gwlxMRnw=;
	b=msIDevU6NodP/klufXr8thzCqm9yXbHENlySVltn8IcPpGsJggAPGs4YpgpYcUpClo0D
	 rhOYH7F6elT3mpks9cC8OMOnsFYBA/6D1+J5HvtK/l7LpKzfNg4SL+0hKnsm8KxGMUfs9
	 8WG0itDei3jtyfotcgd6+oGxoIqxYyC38bHLxZeRBUc2TiZ02ZC49I+02hNIpxdtn5XUI
	 OwenX86rQAsov0KLdLdGFvLVH4mxHpa335M2PyIwYD4qPvHK4JjkpQKp9FyNCOzmMUKQe
	 EbqsomAALeLABT0eF0Uxr5QbpNUgpgr4qNfvVFkRijCQwYvo+Q5K015sBoDbSDCVElg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewWWLga9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2426606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewWWLga9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDD0F1F00936;
	Sat, 12 Dec 2026 16:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797094004;
	bh=QVcvyY0y0uwJt+RO3yEbuR9V3QgH3G3REh+gwlxMRnw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ewWWLga9QxHsSZBzYku35UV9sicOh03le8LFabKMokJEHMpU/VD59qurTk50N/mnt
	 l/FyvcU7myhk41+gpkSpYWWTh8aPELDXK0C4EEtSS0PEpGz2ULRha33Vqe5Ti/rtXz
	 uswJUk774WtLuQ0UjTrD5EjM4LNuDjcZmkYxEizzDh0RgYdv0idFOOAOU2+KpysynB
	 4t5wsBrP9tnsdl1ExLwZYEoKtbYXjBZDpOP6IMSmEfZz6RG9Gqwa70KA6+tnG+S+fX
	 3PfmWJTCleenan2+6gSdRdV3+EaMiLj054VudoFCwuRc3YwA5rF/eLDMrAV25mj4gA
	 qJ2xVmnjiWf/A==
Message-ID: <3c745410-2573-452d-96a6-4229f977e652@kernel.org>
Date: Sat, 12 Dec 2026 17:46:36 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/page_alloc: simplify should_skip_kasan_unpoison()
To: =?UTF-8?Q?Pierre-Cl=C3=A9ment_Tosi?= <ptosi@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>,
 Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, kasan-dev@googlegroups.com,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 20:28, Pierre-Clément Tosi wrote:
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
> 
> Signed-off-by: Pierre-Clément Tosi <ptosi@google.com>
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
> @@ -1793,19 +1793,6 @@ static inline bool check_new_pages(struct page *page, unsigned int order)
>  
>  static inline bool should_skip_kasan_unpoison(gfp_t flags)
>  {
> -	/* Don't skip if a software KASAN mode is enabled. */
> -	if (IS_ENABLED(CONFIG_KASAN_GENERIC) ||
> -	    IS_ENABLED(CONFIG_KASAN_SW_TAGS))
> -		return false;

Getting rid of that should be fine as __GFP_SKIP_KASAN should map to 0.

> -
> -	/* Skip, if hardware tag-based KASAN is not enabled. */
> -	if (!kasan_hw_tags_enabled())
> -		return true;

I'm not sure about that one. We now rely on the caller checking for enabled
kasan at the right place, which sounds shaky or what am I missing?

-- 
Cheers,

David
