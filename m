Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434274;
	b=f2QiBp0GN10cZIX5BQh37QBzEGuH20brQVxGIZoxCZNAW+oBVUY7/tkLUNgZFftuZCi9
	 YCyAlQidWGqEOfg6+b1f3wXnRuJC3Z8rM4rsA+UFWM7X9c4bczwCr+F7CRcH/7M5H9shx
	 C4AYlounF/6caVTDPvhA3cGNc/nitSwqGiG7g/FaxJfBQOk2mohl+wRjOwwXCYGIvmv96
	 gZ0UO8hKyKEM5r7IauK9piqh4YNXUyMetcjzfTkBqOLj+lP56xKccA4aYsXSqP62HVl4m
	 6JMIK61xh5vkzUuz/SYFH8yZZVQCgy4HUrndJlQ7lGLaq1iT4LlOKGh+0aS7UpMKueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434274;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EvWuvb+5VWP4JZu9XIDDEj04W8EmBGlAvaAuRBvr64Y=;
	b=az1cvLBufr9P9deH1rxYCeLQX5HLbE/AyPmF40RqWT6Zk6BdiMZ1CAl4HZamKiOQDm+7
	 RlUmI8RkGYJtZZBvPvhHatnRF3FJLR+V6HOum66PjTvJADyKd9RzgOgJYx/yJ1Ftqk8/k
	 p4+l0r4CFrzfsXzxZS0gdvatGiFGJcaC8+7zYYIkTN4K11xd9vdv0j3t27tGgO6TUlZ8v
	 HMqOQVIm9Utd55V5kz7avCPIVBLXm/s6twtbSe+mSZKyjPjPhkEVBjuQnfhC1c5W3hRy7
	 iUA/LCtwA8Hn0a8LU0kcftxlyLHQmIZDDHodB+/74iBkpT6YD4uPeJ+QM91LjD/eMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ARJtzwG4;
	arc=none smtp.remote-ip=91.218.175.226
Received: from mta0.migadu.com (out-226.mta0.migadu.com [91.218.175.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AC0606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71AC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ARJtzwG4
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Es70iPrqOvCItVtUt2ik6LNXP18/BROfjOU4rg20ZX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434271; v=1; x=1798039071;
 b=ARJtzwG4JQDZtaC5F4kZF44k8V1eumHH+KpGQM3XRKuQaTh3avLie7jyC8se51mCwP52XSDk
 JwiXe/TccQmFt7A5Lk2+wrRHtxSm8j/86foh0NtH3kYBKk5njKlIj2ZnPBGgB3B4H5JY2B6mFaC
 TEe5vgiXz6Qvxy2jKlilunR4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1336a8bbfbfb1fb4;
	Wed, 16 Dec 2026 15:17:50 +0000
X-Mizu-Trace-ID: 1336a8bbfbfb1fb4
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 07:17:49 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Kairui Song <kasong@tencent.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] mm/swap: don't retry swap table allocation from
 reclaim context
Message-ID: <ayKrkgy2ZQQy98t1@linux.dev>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
 <20261216133440.3663947-3-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261216133440.3663947-3-joshua.hahnjy@gmail.com>

On Wed, Dec 16, 2026 at 05:34:39AM -0800, Joshua Hahn wrote:
> When swap_cluster_populate() can't allocate a swap table atomically, it
> drops the cluster locks and retries with GFP_KERNEL. Every caller of
> shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> the retry is unlikely to do better than the atomic attempt:
> - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
>   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> - __alloc_pages_slowpath() gives up before direct reclaim and compaction
>   when PF_MEMALLOC is set, to avoid reclaim recursion.
> 
> The retry also doesn't pass __GFP_NOWARN, so failures trigger page
> allocation warnings. Even with warn_alloc()'s limit of one warning every
> 10 seconds, these show up O(100k) times per day across the Meta fleet.
> 
> Skip the retry under PF_MEMALLOC and put the cluster back on the
> free list, as the existing failure path does. Callers outside of reclaim
> are left unchanged and keep the fallback.
> 
> In the worst case, shrink_folio_list() activates the folio instead of
> reclaiming it, the same as when the retry fails today.
> 
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
