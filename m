Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430747;
	b=irb9VwzGc4CHshMWt+XgXYuADv7MnxnLkcD9+Hb10exAqmPFl5JRl/nB/mu3bIGB7r+6
	 Sw1x9aqBXm3DMRGbzjBHGQvV/8YqWPhp0lxO2ZzipUuFHNbkOFYv83tpa8tT6Za4gBRu1
	 yjiAXVrXDIuRNjXbT5OOG5Mr8dZDPMUCwYnC0IN1hLkOVFwG8HoDPc6/Y8x++f5uHBdTA
	 U1nJyw0EJwHhmGxbmp7jSrjEFp4zYoULjZ/a/PG8uegIEUbjYzdw8BwZLq2xpNSvFc38o
	 mdH4MbYHuYm1ulzA3j0/xzcMdcKr5PcMMoYIW/IL3xelZMVhpAqelcRbX4ToQeMOiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mzcmjGBw0gGTxi/c6FTU8i/s+BjGP5V39p+mLL71ZB8=;
	b=eXu82/EKwFvVm0dyxf9km2xnWNBiHyaa8RweItu32SG5bDEOuHFLoQPBeHmWhprwK0uc
	 n51n6+B6jLL1kkeYTZtk8KfIfeSl6NnvmrIMF9WfmjAU5XcxMVwqbHGgwNN/fB3TgvSKa
	 nWrBkCDSDPN+WOdUKcBFxRw77UjxWv+Uxw++x1k4fkUyb4ewhn8dTxMQT+ZW1WS2z4MTP
	 S2WKSDKGLNCPsWT7ncWZEOH7ULvUrfAOgOjubePKf6pCpTxK0lTJdSmoCOEnZg3EuUQWR
	 90bh2EDikxF5tMu6lqpPHajhW03NBNIEpFZVNtTp1ps+RPnoSNN0advbitBxdPQLDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T4XwASY5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AB43606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB43606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=T4XwASY5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8965B143D;
	Wed, 16 Dec 2026 06:19:03 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 80C253F628;
	Wed, 16 Dec 2026 06:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797430746; bh=beFrj/nXzeb6/oqNcFBonBtaDcdD+WENghn/oFuJEtM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=T4XwASY5LzTuakopLai+NZwa/nHAQdCmVWKOW+URGQ9TqfqFJXzU2k9hGx2Tug0xG
	 tpJ444TnesiqrrWSzgtG4ekxQlT8Ql7wicW/d7qAe82BKq3Wupnq+77C59cE1DbjK2
	 aGLVIpLEjca9tiJE0lFya2w6Mz3DunxFCVTO2U/I=
Date: Wed, 16 Dec 2026 14:19:02 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Muchun Song <songmuchun@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>,
	Alexander Potapenko <glider@google.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, muchun.song@linux.dev
Subject: Re: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Message-ID: <ayKd1qyZLzkpyg_7@arm.com>
References: <20261213103641.857677-1-songmuchun@bytedance.com>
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
In-Reply-To: <20261213103641.857677-1-songmuchun@bytedance.com>

On Sun, Dec 13, 2026 at 06:36:41PM +0800, Muchun Song wrote:
> Boot-time SPARSEMEM page extensions are allocated from memblock before
> kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
> registers each allocation with kmemleak, taking one entry from the static
> mem_pool (16000 entries by default).  One allocation is made per memory
> section, so a machine with about 2 TiB of RAM exhausts the pool and
> disables kmemleak permanently.
> 
> Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
> memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
> kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
> only needed for vmalloc-backed sections, because section->page_ext
> stores an offset pointer that kmemleak cannot associate with the
> allocation.
> 
> Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

The change makes sense.

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
