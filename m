Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764253;
	b=YbF2DrA0iQwNcyXAiGUdxGjI/4Tgi6XLK2XrOOMB2MmcwG7PXd4e6thgenctOUgRnX9f
	 GKPUhZ1p2siIxuib9CePIgWCVUFiNZVTKlY0IQxMm7pMRqzrWybNS99eNc6+l+xAcZn7N
	 PnQvyVcv0MjZ+24J8m366cyGiRtrhPxb8l1dx7rq2TiFCLqNbyydEEMYTqq2eCSaw6H0A
	 ofwUh3b1VjVOygww8h8J+W65QuZa2mEBPpOTtcGkBRnAfT6wB2jy9kItUxY39128HhTgl
	 HtRUgfFD+1/wq4RckEWWl1arxb00q1ZsHzZ+CJcfKaZnhzbFL1iIc/1j/omz172/AWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
	b=eWX7Z1/R1Ypopy7Ft4ryjviRhcXBpXWaC7nyMNm0OD4x5DtRF8plI0TWTmFVXnVdNUch
	 rKLuw2ZOUMgaEirWec1CuikiQ+8iYcpZX145g6YzGgDFkadZAKHKIyUoMNYdauQBlJxrm
	 j3OdxhAY00aKAzRJ6Snuu563zbmcgnie9qMGAoG0of18xyWfEPOCKm9+45/SCth/Yjq/Q
	 pXLXCVUyTWxsxSzbsi8gIYfQ/5jT25WiwHjeLhG82oxz2QSN8D57vbuIZKm61JgkE2G8B
	 6u1p1woNYWYVf7ObqfF/H70npZPB9k1vXYu+WxfDg5XTWDCjLWrcwiaVSpJQZ42zMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uuqVK5nw;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03447606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03447606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uuqVK5nw
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db3a48dc6so41518d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764252; x=1797369052; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=uuqVK5nwYD83UtiFF5DhRWVcomZyWtRSllDks7ljFXSH8SYFKldOFOzvx5FHIl3Qud
         DMitntu1k9/ZoCOtEj1ClnjtHBbQmafjjx3DS/nNZubONdxOmFKPyOWF5MH8BXeh6DJr
         nJzH5OZCs+ZYFLPLN/Gq/E4SwX7dzTgcgP/2Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764252; x=1797369052;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=ELBrL3noiAlsJ938KZM/wG8bQhprEkJlKNJ9K6nZizucuTcZ6SDpTA4dKB/ZD0fkmt
         7Wrr47G4YqIm6fPL93coG2YZMU4rOzx5QFZq6KAmj1orvs6C4yIdhILR+MmzdxqybYFg
         IKiVK7Po5Mq5kJGUxiI8q3HWzXK5A0CAZkEcl/DNGp/6JmsVq8G5RICwI5xI6sLQNFV4
         nSi9rzKhSJp24mQ8++/Y+Wzq+JM2hxOojaLnE//lo9mUjrhCr2s2RQZHhSkzNPxmUk6q
         zKxHwM1rUGg14DV2csszDC4Ey5kwxMyY+NY0EsgvNtXREOJJSMMM6r0jcMCoAP4VRx5U
         R5kg==
X-Forwarded-Encrypted: i=1; AL+hErHT3E/7EPncrLLBGgpC0GwlnPLnax89EVaaVZ4McScfVTIGuDu4DYVpPlHIaJFmytM3H8CAwaFj/zO4NM0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG48UYys5eGR84qsuzoEQUoq8iP+6UlriifQ1H5rRXfOYNJTf4j
	TCmFrNVVZkytDyfXYhvelsL3Lykh7N19YfQ+ZhBe1YlEG2Kwetb0LEyBHg+SoZMuHd4=
X-Gm-Gg: AZFdTZeTgTSDdSQTEEMXvkBoO6+ZEqt4bd241Hwd0woh1DsSBfU1YrvbEB2mvoiMVC6
	F+KptRrYRtf1jYzPLJ69BMnILXs3eXm1D4NIUW5Ywcw8sUFW42cGHtWSJN8AQOZXxHwgdzxdmAE
	CWUbV+OQsKe0Yn35X6wHyksJ2J32PCEAjbo9TJrxgb4Md9SoiCE0U/FukzOUsHPgI+rHMyb8QkP
	d86S4g/8VnVUSf7t+BOTXq5McgjSRD+03DAGz5X+9MrmNJWvDB6w3zG8R9qRKe6Ro9XFB2ROTp6
	gsPbHqbtfKWtRskSGLZip4O1YNZ3RW55IVxXKyEVKCVlEmCqzt64L0J6H8IgJvitBdwCQxGuXmN
	K4fylkFk2o662jimeSRu7hnehVwbNoshbKAabaeEVqX67/U3zZIISDpcsHurMWCFqqpM1g0ar4w
	pcR3TdH/43sQSs3HV/t40YWlTkzS5pllt5873q+lPoLwjj8vRX90N0JFuQdIIiKt1FUInnQyk/i
	TiHfIP+8jr/nXSkcmPBDfMJwAIsk6I4hcllmjJhlYvOGMf1PIheh0UQS3h/bB29mx6RMzhfwhLg
	8Z6iQdl1HY2MGLJ4DiuLzwSNAd8f3eoEZYZW5U634quqsLg5rLcxLPDNkVRDqm/dlUTAsLs57zW
	qcfATOpfWoHfMzq3lA7EAXWVHfj2NSSWudQdgZUNj/YoZ7Xptg0If+LlWrERgZV6SZ91gP9UAjL
	F5xHebA+oNbXQu+sVnHDDBD51DFr09GMUZQFroAYMTRvYO080NV+Kaw4zjpqIFEt53QksZNSvpA
	hDPSPZcN81sjUQEOxY=
X-Received: by 2002:a05:690e:190d:b0:67c:11e0:564d with SMTP id 956f58d0204a3-6802d973edemr160303d50.14.1796764251866;
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1227917b3.26.2026.12.08.13.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:48 -0500
Message-ID: <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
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

From: Suseendran Bhaskaran <suseendranb@google.com>

When single-range CMA allocation fails with -ENOMEM (for example, across
a memory hole) and falls back to cma_find_free_range(), the search
passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
mm_core_init_early() while kho_noprsrv_only is active and before
kho_memory_init() reserves preserved pages in memblock.reserved, so
ignoring choose_memblock_flags() can place multi-range CMA areas
directly over KHO preserved memory.

To fix this, honour the active memblock allocation flags so KHO
preserved memory is skipped, excluding mirror-only filtering since
free-range iteration does not fall back to non-mirrored RAM.

Found by code inspection.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
[cdown: update changelog for pared down patch and reduce to flags]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c      | 12 +++++++++++-
 mm/memblock.c |  2 +-
 mm/mm_init.h  |  2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..3e5f69f315db 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -508,11 +508,21 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
+	enum memblock_flags flags = choose_memblock_flags();
 	phys_addr_t start, end, size;
 	phys_addr_t max = 0;
 	u64 i;
 
-	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
+	/*
+	 * Only use memory that memblock itself can allocate from. After a KHO
+	 * kexec, the rest may hold memory that the previous kernel preserved,
+	 * and that memory is not reserved in memblock yet. Mirrored memory is
+	 * only a preference for memblock allocations, so don't limit the search
+	 * to it.
+	 */
+	flags &= ~MEMBLOCK_MIRROR;
+
+	for_each_free_mem_range(i, nid, flags, &start, &end, NULL) {
 		if (start < SZ_4G)
 			start = SZ_4G;
 
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..d81f2074e16e 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -172,7 +172,7 @@ bool __init_memblock memblock_has_mirror(void)
 	return system_has_some_mirror;
 }
 
-static enum memblock_flags __init_memblock choose_memblock_flags(void)
+enum memblock_flags __init_memblock choose_memblock_flags(void)
 {
 	/* only use KHO_NOPRSRV memory for kho early boot allocations */
 	if (kho_noprsrv_only)
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 9ee9bcb8e672..245baa769add 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -10,6 +10,7 @@
 
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/memblock.h>
 #include <linux/mmzone.h>
 #include <linux/jump_label.h>
 #include <linux/printk.h>
@@ -99,6 +100,7 @@ static inline void mminit_verify_zonelist(void)
 
 extern bool mirrored_kernelcore;
 bool memblock_has_mirror(void);
+enum memblock_flags choose_memblock_flags(void);
 void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
-- 
2.56.1

