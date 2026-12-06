Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592915;
	b=k5YXXM+LiqoQpT0Z0jpBaeniNhVM9rc1NgtN0spjV+BVOHZDxc/hgRWOYZmDQCBkGBt2
	 xvrnWFq/YY8XBm+Tl15vXntCx9kp765MIKELsO2ld1bSDsi7umvRPDJcv4tELvd4w9UL+
	 RmfFz002ej4k5uzwOYikDgEFD+CXHzUdbJbHMyKQlmKTtDo6HMgKrO3FCd5o038O9bOy9
	 s6PECBL3GAcIX9b6kGxnbBxk6JbC8u77V9PinrgNKw7S174gpxFNa/eMsbudbzSUp7HwR
	 H5DucaXdbEilvmai1ECdburbfKJQJt4AH/X7UtMEyX8aNL2rs/evG8BiL7WV/IImE6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
	b=PsGL2At18sijvTKJbtRFmK5ukjtCeU/pXhE9JbwZhsPsmmLgkZq28L1737o200U785AC
	 1svbiMm6nCUCp4tEhmM+y5sPI3GGjDjbmaEhlK9NGXxAgg6YPucXuR6IAYpvAVwo6U06r
	 nIr4Fa5fwwUBXWMHrtpeWrhW1h5izk4OOaytQcZpZT28hGDJ0dxys/6sgkHaPiN1ALKNv
	 82iAnU+1m/mJk8RaZmrE2hxizDq7YOT9kV9xBMMqgNB1d+JHtU34jElz0DHQIh/zfzGN6
	 Z9GQHrQc1pTEURob8KrRthVgmC1aENmWKT8bmSfuWSkreURoCv/0qoBsl+pCy3koocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=R18W3zLF;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65492606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65492606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=R18W3zLF
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4cd576f2aso19328217b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592914; x=1797197714; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=R18W3zLFuqoQewO0iLf1rRsz9n/5sJhCt8WxWeHhMj1yoorZAmemzPtnWcLCsr1oPz
         Oav6Tdtjhv50e6zIjTthwssJpr4POrgkQIzHQ3gkH6tJRsLoZBPFb0cDlOEwu3e4RLZV
         ojtYhz6+l8LA9JVBiTzJbQ5BKyEodiumD6dRU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592914; x=1797197714;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei3SY2QiEcR3Wyk8RikZdz0wiagnNWv+ULFt8W0bAOA=;
        b=Dd/T9sAGjuaQMwDySoTsLRXqGXYJ8ZynCLQoqSi5KH+6zoLM82pmYm2NgmZ0q4Gero
         cXUlcUMvEuE1ZJdwopAMhJyj3c54CpZu6Kz8RSUt4JMB6oBLRh6rGhotireVxCmrHMNY
         1BLtKP7M6ZpIGpCtYCtWAQW/cG2DlMSit3nw0tNdX6BUXhmRG0Wwa2OJiIXMiNzzlkIS
         LchZoTg7aM+ZV+Su3FxdV8cIbLDvr7q2O0Pm4w/SR0bLphp8lgMVBsjO1cfAuxR3f923
         i/CRBU6Dyo7hflViHP46DzHUEXX2ubwajvXpOLXzVHvgUh5YFllmPYtLjxsi8yEZBs9p
         f12Q==
X-Forwarded-Encrypted: i=1; AL+hErGBRh8Y0R4mRqUz9DzsUFsK3fcrEYGIa4BZg6yQ78Qg5WxGkcPSHexiwskbny/TfzInRPndgUzzoNOkA9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNp80DKzJmL14qsxaYxG3cmaePawdtghLArNlFE4z4iHLp3VzC
	WzfCZ+Gte0UqyEwSq8yBeN0TcgioAvw9VS3ioqLhm5MvDp37ilQcbDwZtj41FkmGMfQ=
X-Gm-Gg: AZFdTZcsGA8/9OnoXc/UQoVyL6GasZ2HR4u65K0VTh1FrQEHHVHwUMHz1Nl5PCP1ywS
	nKkqooyQoI12IZI1oRintXRLORu0XGftcKmOeZimzO2wm8InHNWvaNUsDlSkrPLyVJvP8IsR9pE
	7yEs4C1op1o+UNsl2SFznJV05A+pgRAmd4Tk9Kg3DzKRMwBX20Y8BZlEFEldWRsNApx01ttkQ9n
	ySGAIek7PlDj9OvZuQf/UMBvituX+Ud6eh4xCxai4I8Ce4+CS+GwVOHhImsBFs3/BTTPe51mFj6
	rl7sh+N/hTO774U1fVVIgExTWer8g7VN7KFqn9QbHm9Rmcv70yRqEDHkcOXC3MFUJ+WQIyhRx4/
	zXfTar3qhwKSs3RQmpfT9afSLL9APx8fp6vhU8YwZS662g2PKvBLQ6KY78ckOJvrAmnKLtfV494
	S8SY5vUnmYLaLSEDb6vugdtV5shQgDfHradaE7wa35P408TH/hFYCSl9nGk9zJk8MlniqGzZUrO
	mz++kxqQUCf/AOPgE/J2fbevBREPoRWHOnmuKqiGYZjfOq+6D8LdaOGfWBQ6w9spoPIqukpSVm+
	1paKnD3ATS3arhemEkwKpE7ZC2yDz2srz0+0Ux7jNxsQBBK3cuDeIqO7wYN3vv9o66bzePSxInD
	klmy7zK22vYoBrDpSTFUr/f5l7Js5vWwnV0pbnw+25o4PBzV35dAcdAUm2U7+1OLF6EVWYB7NMy
	n8Scm1+xknFtlDgSqd62qHz4w30jMR4FNufMlxxs6kArT1iVWpMYP9lGq6NdKAXPLDlp9UxPGvv
	vB243YjxTThQnXZ0A/06TQ=
X-Received: by 2002:a05:690c:6383:b0:8b3:5121:3d7d with SMTP id 00721157ae682-8b660d4aaabmr38033377b3.30.1796592914332;
        Sun, 06 Dec 2026 13:35:14 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660869004sm37285157b3.10.2026.12.06.13.35.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:12 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:10 -0800
Message-ID: <1551e5c9a0655c307015b88380590c8bdb86c891.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

In Meta production, we have seen KHO set aside about 30 GiB of bootmem
on 64 GiB hosts and about 42 GiB on 256 GiB hosts, all of which boot
with hugetlb_cma=6G. Those totals are from a kernel without "kho: fix
bootmem sizing", where each GiB of hugetlb_cma costs 4 GiB of bootmem,
so about 24 GiB of the 30 GiB on the 64 GiB hosts comes from the area.
With that fix each GiB costs 2 GiB, which is about 12 GiB for
hugetlb_cma=6G. On a one-node test guest with hugetlb_cma=1G and that
fix, the total bootmem is 2564 MiB without this patch and 516 MiB with
it, the same as with no area. Bootmem is released to the page allocator
as MIGRATE_CMA, so unmovable allocations can't make proper use of it. In
our case we have seen allocation failures, and in at least one of them
memory was stranded in CMA.

To fix this, let's allocate the area with memblock_phys_alloc_hugetlb().
cma_declare_contiguous_multi() only exists for hugetlb_cma, so the
single range that it tries first is allocated that way. This has two
effects. On a KHO boot the area avoids the bootmem that the previous
kernel handed over, since the allocation retries when a candidate
overlaps it. The reservation is also marked MEMBLOCK_RSRV_HUGETLB, which
KHO leaves out when it sizes the bootmem for the next kernel.

The area also stops preferring mirrored memory, with or without KHO, as
memblock_alloc_hugetlb() already does for HugeTLB pages. On a
mirror-capable system that doesn't use KHO, hugetlb_cma can therefore be
placed somewhere else. That is intended, since the memory is for
userspace.

The multi-range fallback is not changed, so its ranges are still sized
as bootmem. But the single range can no longer overlap bootmem, so a KHO
boot reaches the fallback more often. That is only safe with "mm/cma:
honour memblock flags in multi-range search" applied first, because
without it the fallback can build the area over preserved memory. Making
the fallback skip bootmem as well would fail the reservation in a case
that works without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 45 +++++++++++++++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..c035e67e9353 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,24 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * Importantly, we mark the reservation as MEMBLOCK_RSRV_HUGETLB which keeps the
+ * area out of KHO bootmem.
+ */
+static phys_addr_t __init cma_memblock_alloc(phys_addr_t size,
+			phys_addr_t align, phys_addr_t start, phys_addr_t end,
+			int nid, bool hugetlb)
+{
+	if (hugetlb)
+		return memblock_phys_alloc_hugetlb(size, align, start, end,
+						   nid, true);
+
+	return memblock_alloc_range_nid(size, align, start, end, nid, true);
+}
+
 static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
-			phys_addr_t align, phys_addr_t limit, int nid)
+			phys_addr_t align, phys_addr_t limit, int nid,
+			bool hugetlb)
 {
 	phys_addr_t addr = 0;
 
@@ -378,8 +394,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 #ifdef CONFIG_PHYS_ADDR_T_64BIT
 	if (!memblock_bottom_up() && limit >= SZ_4G + size) {
 		memblock_set_bottom_up(true);
-		addr = memblock_alloc_range_nid(size, align, SZ_4G, limit,
-						nid, true);
+		addr = cma_memblock_alloc(size, align, SZ_4G, limit, nid,
+					  hugetlb);
 		memblock_set_bottom_up(false);
 	}
 #endif
@@ -398,15 +414,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 		 * memory in case of failure.
 		 */
 		if (base < highmem && limit > highmem) {
-			addr = memblock_alloc_range_nid(size, align, highmem,
-							limit, nid, true);
+			addr = cma_memblock_alloc(size, align, highmem, limit,
+						  nid, hugetlb);
 			limit = highmem;
 		}
 	}
 
 	if (!addr)
-		addr = memblock_alloc_range_nid(size, align, base, limit, nid,
-						true);
+		addr = cma_memblock_alloc(size, align, base, limit, nid,
+					  hugetlb);
 
 	return addr;
 }
@@ -414,8 +430,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
 static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 			phys_addr_t size, phys_addr_t limit,
 			phys_addr_t alignment, unsigned int order_per_bit,
-			bool fixed, const char *name, struct cma **res_cma,
-			int nid)
+			bool fixed, bool hugetlb, const char *name,
+			struct cma **res_cma, int nid)
 {
 	phys_addr_t memblock_end = memblock_end_of_DRAM();
 	phys_addr_t base = *basep;
@@ -477,7 +493,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +577,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
  * Create CMA areas with a total size of @total_size. A normal allocation
  * for one area is tried first. If that fails, the area is assembled from
  * up to CMA_MAX_RANGES of the biggest free memblock ranges above 4G.
+ *
+ * This is for areas that HugeTLB pages are allocated from, so the one range is
+ * allocated as HugeTLB memory, see cma_memblock_alloc(). The multiple ranges
+ * are not, so they can come from KHO bootmem.
  */
 int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 			phys_addr_t align, unsigned int order_per_bit,
@@ -577,7 +598,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +704,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1

