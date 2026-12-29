Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504730;
	b=RpK477EzYu5hx4buVH/2W+OlMSNo5+oiLvduHn+dfbcSKmNwbZu/tS1E+HcrRIdYCAAx
	 iw+MzO0+SYzMdJ1XNUJrg30ok/AuNp5wTenQbP8x1FeOsGJtwbAxlMxTZbbC5zXWbs1iK
	 KMIGJ3lGmXiTGedVZ5yFB8Co+uU6/gy8/ft7sr/sfFVxlQW9Al1HXqUMNLTs0QaWTmc8r
	 sQXNGO8fglzEw6gHWKFEyiqt1KTYBKRds+KctGAAIyL2Vh2X1diY/wsbdEWNP4Nd9enZv
	 3rqzndLuGeN+9Cx9BUQQlmw0fdmmPvfy4OjI6nSVNnuqylfjWwc5n45P6rKa3y0Ko0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504730;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7lA/mFgkZwd6vEeJ+8d4QPsCinxMbcEEyi5MzOLy8u0=;
	b=Ugs5KTjZhU4Ycyk5R4Ao8JtbuP1DCLeGwC2qmkDsBrHM81DvfVHOemGK74zwwldI5+Pd
	 cuIf6SgHGy+eLQjgnd5ra4cGsHxbWnrV2tyJfvgoCAHscQtGnat05Wdihw8XBnLRc9CAc
	 GduRZtWo2aPZfct3jfevjYjQ/owd8H8axi427+7Fv9IdGyRDrnu5ZeUQZOFETfsJL6VSO
	 czA4viIQAMrMHfoqyt3PEZHBV+OBPwnpkR7koswRFg+Q0bdw/uGo2Y9oQxjS2X/Wk0cbo
	 +vYym49S4rnRa0u7Vn8Mp2J9FCJyzu9WSyDqzINjIalaXZGLoi9q3fbrx49V9Ktrlsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mro7GgCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D67606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mro7GgCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91EBF1F000DB;
	Tue, 29 Dec 2026 00:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504729;
	bh=7lA/mFgkZwd6vEeJ+8d4QPsCinxMbcEEyi5MzOLy8u0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Mro7GgCwav161vYrE7plJR04eVsQRY0hN2sraPDwP1RLPWO4/JasB8mX6qciFfOeg
	 KmndgfLiX6JnW5b20FjenBiuKElkS/P58j/T0UCJEZsIAmBZZ4Yn5e4V7xJDgOg/od
	 Scnwqe9HGPhlEJgR6iUvlC2fKaprzvf5QVX/DDMOhn1T89IcA54x2Yz0eaBACQdYuo
	 frTFMXu3LWgTZ5N2JxMI7fIn41sW4przt6drTV+DYx3x50AVCSMfcX7LT0hgkfDfP2
	 5kpRn4g3sLJGanA08CbC5UywcaDQdTCChxhY28SMte4WCfylHZtP67QekoJmEpYbec
	 7gVzUJ/db5g4Q==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id E30EA198004A;
	Mon, 28 Dec 2026 19:38:44 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 19:38:47 -0500
X-ME-Sender: <xms:FAEza3dCiISWVZj_7QwfwuI3h8a78dYtAhB08En2fRj9uojJmyRjFg>
    <xme:FAEza-7Ry-TZElymbLwn_0VypkZlUN5ruNTaWH2-27iuItIkHho0CZlNNmu9DK5xj
    9s2fwwLwhbtcMHVteD314G5YGgyS3k-xQQ15v3MyNL8OAKcwKYvEOE>
X-ME-Received: <xmr:FAEzaz_nynFvg0v1X03JjbLJAvh8-CqTMpZuX0SvJRckUEEcO_XZF25RTw>
X-ME-Proxy-Cause: dmFkZTEy7egWdqLv6datj9IpRHXgZ4BZ8sl0URkHB2Sh50xUD2UcS7W5sqOhdWGqV8TgOI
    wT0/m1nRYtFN81dEBAhyWqREBemiBg+7Rrr25jila5hj8wwtzTf9uBh8Q2nGi0+oYn2aPj
    GYHlr4Yn0BbX0OcF+OKBqfDcxIUl7YMlHf/Eiz742+BauTEaD3t8TbWpfIDqm3P+RQHyTo
    g4vwYvA2a6Nltop7uYbPzbPkDkdzPT8iVKiVciPMaDoEY8IDTIR4QuMf33CNbGU4Fv6f75
    jaHXZZHvxBPpiXaTU6bKCuBLW9JN2kWgtCYZrarTkPQ1vig/MU0R8eD6kKOsaPvCMCy5eA
    NLUGNfdGkyI+UTKn/JJwBwkv1TmYllax7KbOS/OXMFqqCa3wdLhBcGz9ozboZ0dqDTgyn9
    GU7LdKW7BVJK4XfKEu6TKaWhOt5FivarfyeoGXIicSZNJZESXm4MsgLfBRezgrWfJ4HlwG
    VZRzsVnsqjHYcCPYa8CURFeDe3Cuon9MkGkEEKZt7wRQ5q2IH4oXgxoNR28VfQ4WyAmOru
    8C9kxICy0TrYoejWL/YL5josum7nrj8IZpJyor9RQWkosD7J39PUGTtjFlQwn796IUNgD0
    cYYIBcRx9XzqTzEkGqdNh2UPQDP2I2UorcTA6EGUb5/QMqBAkAMGqY6XT+dg
X-ME-Proxy: <xmx:FAEza4wFquh0tfK-IviF9x1JPIAI_AVUc0sRTKxqwG_ozNq6FIrQDg>
    <xmx:FAEza6GB3Fq1dMTensFD3wOuxTKT9bWJ5eX9w06MBXrsLeNMbNz9PQ>
    <xmx:FAEza7NWqAuWSzZY5spwAPBZVKzv1GZvBMtnJGpXTCYSWHWKVyavtQ>
    <xmx:FAEzaxfDbbJ-zyLuJe4t9F4YVt_A2hAPm2i6_ZT2ojmIEa0UJd5B4A>
    <xmx:FAEzawRy50jPlezCfsJcPK2GysVZxU8ckfvK6E2E6N0X4PSt5R3m6Z4b>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:38:43 -0500 (EST)
Date: Mon, 28 Dec 2026 16:38:42 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Pankaj Gupta <pankaj.gupta@amd.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Farrah Chen <farrah.chen@intel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	pankaj.gupta.linux@gmail.com
Subject: Re: [PATCH v2 0/2] mm/page_alloc: fix lazy memory acceptance before
 watermarks are set
Message-ID: <azMA0aGB3txCpPiH@shutemov.name>
References: <20261211131648.280549-1-pankaj.gupta@amd.com>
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
In-Reply-To: <20261211131648.280549-1-pankaj.gupta@amd.com>

On Fri, Dec 11, 2026 at 07:16:46AM -0600, Pankaj Gupta wrote:
> Lazy memory acceptance should accept memory only when it is needed.
> Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
> watermarks gets initialized"), a page allocation accepts one
> MAX_PAGE_ORDER page (4 MiB) whenever the zone has unaccepted memory,
> until the zone watermarks are set in init_per_zone_wmark_min().
> 
> Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().
> 
> Patch 2 accepts memory before the watermarks are set only when an
> allocation cannot be satisfied.
> 
> Testing
> =======
> 
> SEV-SNP guest, 19 GiB of memory, 4 online CPUs, 4 and 255 possible CPUs
> (QEMU -smp 4,maxcpus=4 and -smp 4,maxcpus=255) before and after this series:
> 
>                                 4 possible CPUs      255 possible CPUs
>                                 before    after      before    after
> CONFIG_DEFERRED_STRUCT_PAGE_INIT not set:
>   accepted before watermarks    3.0 GiB   20 MiB     13.6 GiB  48 MiB
>   unaccepted after boot         13.6 GiB  15.0 GiB   3.0 GiB   14.8 GiB
>   boot time, total              5.4 s     4.4 s      11.0 s    4.6 s
> CONFIG_DEFERRED_STRUCT_PAGE_INIT=y:
>   accepted before watermarks    1.0 GiB   16 MiB     2.3 GiB   44 MiB
>   unaccepted after boot         15.0 GiB  14.9 GiB   14.2 GiB  14.8 GiB
>   boot time, total              4.7 s     4.3 s      5.8 s     4.7 s
> 
> CONFIG_DEFERRED_STRUCT_PAGE_INIT reduces the impact, as most of
> ZONE_NORMAL reaches the unaccepted list only in page_alloc_init_late()
> (Kiryl). It does not remove it: page allocations between
> page_alloc_init_late() and init_per_zone_wmark_min() still accept one
> MAX_PAGE_ORDER page each. With the series the result is about the same
> with and without the option.
> 
> The alloc_pages_bulk() changes in patch 2 were not exercised in early
> boot in any of these tests.

Thanks for the numbers, they make sense now.

Do you want this in stable? 800f1059c99e was tagged for 6.5+. If yes, put
the fix first and the rename on top, so it is easier to backport.

Either way, for the series:

Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
