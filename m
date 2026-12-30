Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652455;
	b=N6zQLlclLh2YuqH2LT5iHFFHpKy8wNzHyqmg6FPCcko/7TX04+S4+W3xKmcPDYXQcPIK
	 m0sFwCIEp++Nv2Er99uiJaY7d2o+Hyey5tquQ3PFDcdG0JHVGQ6LyMzHT79EMqF9F1ToA
	 FMFTM6zhl1tHaUSVhs0phHNrW2RkiygjMqsMrAXHP866wJ34t9dmJAQi3C9pOHiiZRwYB
	 7g6lBWGtTZ5LpRa96aBLN1jAh26tbH9kpaCKgwgnjHFiz2UT157gBFYUKL7kGre0porFG
	 IrSNXW/caRycaIlzbxlREspfvlM5bcbn16tJWHqFqDd5KN74ZjihC5VEk9ps+Kwbv2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oj8MUpZCzSHD5nNJKfV9XeVR15qU7yAqFchYMtohgSg=;
	b=gbYiXIQfZJgMjA6teIPz1RN75gUvKv7bBF/CN273aSMongcbj2SZxXsfksRFoEHt3EKu
	 Iy732jTJ2U6HMgx0vh4vh1qMVy9sIf7V2ElPKWUtDV0Hn30mbCAn07/5wOgEhQ920ZDVz
	 z0aF5aIUk+3tPxv+GxCqz2tSpU14osrYBRsYw5n3ufCwgi/mJvtMxz2mPIPa72V055VWm
	 Otc4TNNSqEkXz0zp1WxNyjDDfT3eA7gmy2hLz5y1jjGXlWKU/mmkZjRP9drBFBDGArOz6
	 VUXO5VhjaC5a10u6p5DcVHzqv56qHeVOH6yE+LhnzXwjBDbt8NPnhb93BMfgmI0cwpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN4wxRw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CC0606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fN4wxRw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4EB1F000C2;
	Wed, 30 Dec 2026 17:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652455;
	bh=oj8MUpZCzSHD5nNJKfV9XeVR15qU7yAqFchYMtohgSg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fN4wxRw60Pyq1gV7tNLA0CBP9jo0d8b1mTlHd2FztbrlQZbuk0UDPl0DKvaZyfw+a
	 WNhSfmGB7rpRLWcBuAFJMqSgurTsex7FqrzppSYMzVhBVeamhrdnSe2DKSiJLvR/Qq
	 DLcTUxBn4WpymOoLHEHwFWuxOweChf9GCbQyzqSupTTNWkfJpF64Ro2iQKVFKRP+j3
	 dE2iqJNUIBOeqrEQU0gs4Fsdv6rYA0KLK2L7p5cp4WCd3qmGnaUGrbJitbpgj2wzjV
	 EVXy6R2JibX9siYsfI1yH39JZFQNiCMRj6wjFlfnTTw3VCPBW6bhw6OEjZsN8SGTaM
	 qroKsRbMma5Lg==
Date: Wed, 30 Dec 2026 09:40:53 -0800
From: Harry Yoo <harry@kernel.org>
To: zzallirog@gmail.com
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
Message-ID: <azVAZIa8orCs-E-e@kernel.org>
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com>

On Tue, Dec 29, 2026 at 05:12:38PM +0200, Ivan Bush via B4 Relay wrote:
> From: Ivan Bush <zzallirog@gmail.com>
> 
> Freeing a compound page calls free_tail_page_prepare() for every tail
> page, which is 511 times for a 2 MB folio. The function has one call
> site, in __free_pages_prepare(), but that one is inlined into four
> callers, and gcc 16.2 keeps free_tail_page_prepare() out of line. For
> all tail pages but the first three it only runs a few instructions,
> with page checks enabled (init_on_alloc=1 does that) and without them.
> 
> With Safe RET, the SRSO mitigation of AMD Zen 1 to Zen 4, every return
> is mispredicted by design, so the loop spends most of its time on
> these returns.
> 
> Mark the function __always_inline, like __free_pages_prepare() which
> contains the loop.
> 
> MADV_DONTNEED on faulted anonymous memory in a guest on Zen 4 with Safe
> RET, CPU cycles per folio, median of 12 boots per kernel. The change is
> the median over pairs of boots, with its 95% confidence interval:
> 
>                            before    after    change
>   2 MB,  init_on_alloc=1    21440    11654    -45%  [-48, -44]
>   2 MB,  init_on_alloc=0    15968    10441    -36%  [-44, -34]
>   64 KB, init_on_alloc=1     1804     1492    -18%  [-19, -16]
>   64 KB, init_on_alloc=0     1607     1433    -11%  [-17,  -7]
> 
> There are 511 fewer branch misses per 2 MB folio. A whole cycle of
> fault, clear and free gets about 4% cheaper with init_on_alloc=1 and
> stays within the noise without it. With spec_rstack_overflow=off the
> difference between the builds is within the noise.
> 
> The kernel text grows by 1.6 KB.
> 
> Signed-off-by: Ivan Bush <zzallirog@gmail.com>
> ---
>
> Built without new warnings: x86 allmodconfig (objects under test),
> allnoconfig, tinyconfig, i386, W=1; arm64 and riscv defconfig with clang
> (mm/page_alloc.o). With DEBUG_VM, DEBUG_PAGEALLOC and PROVE_LOCKING

> a tail page with a corrupted ->mapping is still reported.

This sounds bit scary.
Could you please take a look at what went wrong here?

> The mm selftests
> split_huge_page_test, khugepaged, madv_populate and transhuge-stress
> give the same results before and after.

-- 
Cheers,
Harry / Hyeonggon
