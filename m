Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764256;
	b=Cv6Win4QcQ/M5SZ37r7NOH5BDEgCRzrWbhx0HMo1fij2PGP6BoKnoRv2u/HN4eV5fmeY
	 JTERd3f2dfZLtHBIH39m49mPtSPMu941rIl/aUFGALRXNFj8PmWYNAB79IZ/7tg4xUEZH
	 qptnl3yHNTknXBvqjuwbbiBbgJrNGKWg+lmMmTNR05mTXecXx0jq/AIUytmZSycc4dz5z
	 ketlLOJJ4hXOTNc10QXtcLWCRNV2QchYfmftLjKeajA4fx+5ELrrskax5rGRMr6WqHz4f
	 lI8S3MJGNREzoEP5Ti5SDlqN7S9vwoC1c/QqMBaxz38CAhgadDT6kTXLyiFuBOl07Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
	b=jHS55dlZneRe3kVQ6FJFTJ/3CNwAEF6R5OrczN7S+Imv11FFJ9N6Bo5mzhKmzyR4eMq9
	 VAuDoZM4xjnubO3VVx9g83SNLuKo4IliFEGCpDBzCWmVvzcfGJl1ZobXbAcfhuRWfccv0
	 uL92P2ROfoPLFAikj8AfSvAgW5BHX3hN9w6EhnTdxAqfjL4273U2lDsPVNlAAJgudOn0u
	 CY4y1rJR7JeO1R5lCIS0cx/RPZTucaeGukePpXLgzYS5pVdKMoTdO4cxEC35tfCFXNrgU
	 Mm0Td/eiwHuouItZSTlcEOlWz3AwkUP5DsqAhIywgIU7Ewd1YSm2yGAMzAD7yfttvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sAjnLDsl;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE74B606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE74B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sAjnLDsl
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e2fcc300so3413437b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764255; x=1797369055; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=sAjnLDslrZpn4gYkFy6es6QSX7ndA2vAL4XFqHJPzY/KPbTAt2ZYmEcgWwgD0GWlVa
         A4n4mvZnlfOoA3JFZ8CcaF1KWQRahp4/ZJaaflvropaDfPDtb+XYeATXF8IEIp6OKmWh
         bWgkM40Lml8RfbfbxU83cyaFkp+UbUXyn589w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764255; x=1797369055;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aoT5Z8BDaIGfkwVqbp8aJc4xTeoPt7gYJoNs6osDy4Q=;
        b=oQdor1K3015ybazNoU7+YUtwkueRlYBXXuVU2l+H3fWLD0f+6hzG/U/pAUso9oPkMl
         VpejT/Qb98MdkuC+4kAXXT4+sIYcDaIaKnRxi2J+VDffPs+6v0f4qW2ZcHwGNa6DMorv
         LIFxPXrJVYjJjhwHWuw00qfu/46dQi+cSP9J4EFjjA5O6UelNogckJ+kXs+PJuRj5vlL
         UPUHXAmavvQoohvZt81RudF43TC5pGYC92eX1+IZYn1sYqTa6ihWPwBrFpxU6lAb78wD
         w2Mc83L/f6LFS/T/Z22vFPKKa57mN8qqxAmJDJsUFWqOf3+UY5y/oAlz20eF/HAgEuqo
         BGiQ==
X-Forwarded-Encrypted: i=1; AL+hErHfFQ0WThxMgaGJacZonbDtiioaho03SpMJF5U9Rcn+z0/R/67aY5GJxEaRuo0rGM6dtL71IYq3eZs0Uig=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7uwBRpCor81DbzbVEKAQusjI0dGUhVE3SUgkqL2pDJxL3KiaU
	ud9cSK0/9jdcffmbwqDf1JLQrRQWrmW2q2OWBS4kqxV1qqRsvxZHbTXbZGJCSUG1qXw=
X-Gm-Gg: AZFdTZdP9bUsQoweLET6K+gN5OkQM0MSV5tyU5H+UpkmufSj8aznMkvTJ1CeIPfACsU
	k0qHHSPg/esBVq/3RZoGDzEOJ771EB7/rlF5JMfTcoOYgx3X7kuqJ0VtZCzzaFhWxw7BU5ZMAAD
	ZZLEOqTnS/NGmOES296Sp6/0Y3X6XQv6T70cj1EczYAlb5Ca5yupJnMyjun2jqyNsI3PwJHh+Tg
	ST5Q+CTcyyPBpER8uveDT7y6U35R1uS8t18516d9fnJo+YEOxnjHMlFGXKkM1hu9V2OZkxZ/9VE
	MCcjJybkQUDgl37wluv5+Wa8VglbMVeBM3uAF244Nr25OPBnVMo1n3WE1Okl2nsOelErvtv7fUh
	u9x/mVt2HthFCr+TCxST0UDmxBwbEnLjdAr2yVKyBSQpdEn7kHK9KaykkTvE+iAG4luuUIUilVf
	haHDru+1IssaugrARPH9PAJst/oENq21cCgtfYKBn3bEpi4PDfFRKB7FMkU+5+EyxSayxWNSuEj
	Fd+Wi8VFxyL5exdjo2NJQwEodoxXwLtKF6ERwEpmLYhYr+cJGF1qEylNC+Z+e4FxV/w4EdF9ORR
	mYh+aONVwbqp7wd4mKzf0JJKt/R+uYJveveGftUXOmImJCfLkbc6LVpHbsUiGAWKmvK6kDEOVx1
	1sYDYhgFkniGgY5l/5WlKnTRw2QNDeI/ErkClult3cf+BOCyjLwN9c4W9PcnA/OyaEbnUyWwQMC
	+R3fZQCoccYVFCkaJS83PgRpFEoIdIkvdg6wCz5fovljwREnaV2Rr7yu1D27+jzrfQpw7o8I4KL
	uRWRba+gs2BjLy5Pr0=
X-Received: by 2002:a05:690e:14c1:b0:67d:c50e:566d with SMTP id 956f58d0204a3-6802da59cd9mr155800d50.19.1796764254722;
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6b9sm362048d50.12.2026.12.08.13.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:54 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:52 -0500
Message-ID: <1e07fd2938225bcbf5db495c0734b02b41ea9d27.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 3/3] mm/cma: keep hugetlb_cma areas out of KHO bootmem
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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

The multi-range fallback is not changed. Its ranges are reserved with
memblock_reserve(), which doesn't mark them MEMBLOCK_RSRV_KERN, so they
have never been counted when sizing bootmem. They can still come from
bootmem, and since the single range no longer can, a KHO boot reaches
the fallback more often. That is only safe with "mm/cma: honour memblock
flags in multi-range search" applied first, because without it the
fallback can build the area over preserved memory. Making the fallback
skip bootmem as well would fail the reservation in a case that works
without this series, so it is left as it is.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c | 47 +++++++++++++++++++++++++++++++++++------------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index 3e5f69f315db..d91a2b37161d 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -362,8 +362,26 @@ static int __init cma_fixed_reserve(phys_addr_t base, phys_addr_t size)
 	return 0;
 }
 
+/*
+ * For hugetlb_cma, memblock_phys_alloc_hugetlb() retries when a candidate
+ * overlaps KHO bootmem, so the area stays out of it. It also marks the
+ * reservation MEMBLOCK_RSRV_HUGETLB, so KHO doesn't count the area when it
+ * sizes bootmem for the next kernel. Other CMA areas are allocated as before.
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
 
@@ -378,8 +396,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -398,15 +416,15 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -414,8 +432,8 @@ static phys_addr_t __init cma_alloc_mem(phys_addr_t base, phys_addr_t size,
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
@@ -477,7 +495,8 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 		if (ret)
 			return ret;
 	} else {
-		base = cma_alloc_mem(base, size, alignment, limit, nid);
+		base = cma_alloc_mem(base, size, alignment, limit, nid,
+				     hugetlb);
 		if (!base)
 			return -ENOMEM;
 
@@ -560,6 +579,10 @@ static int __init cma_range_cmp(const void *a, const void *b)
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
@@ -577,7 +600,7 @@ int __init cma_declare_contiguous_multi(phys_addr_t total_size,
 	 * First, try it the normal way, producing just one range.
 	 */
 	ret = __cma_declare_contiguous_nid(&start, total_size, 0, align,
-			order_per_bit, false, name, res_cma, nid);
+			order_per_bit, false, true, name, res_cma, nid);
 	if (!ret) {
 		pr_info("Reserved %lu MiB at %pa\n", size_mb, &start);
 		return 0;
@@ -683,7 +706,7 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
 	int ret;
 
 	ret = __cma_declare_contiguous_nid(&base, size, limit, alignment,
-			order_per_bit, fixed, name, res_cma, nid);
+			order_per_bit, fixed, false, name, res_cma, nid);
 	if (ret != 0)
 		pr_err("Failed to reserve %ld MiB\n",
 				(unsigned long)size / SZ_1M);
-- 
2.56.1

