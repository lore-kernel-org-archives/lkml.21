Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592911;
	b=Kaeh0iz/pF7JrMUwZURB796fxp8C6fmAnYqt6LoKc1ATCvYfEk312NA92wLC+P/a8SHd
	 B7kaLT9nRULojKrTw1Fo/2kcyXtTnNIoTE8FXk/8zQmOqoeuLW4goqbishxV8Abzw3us+
	 thjMUByYkL4TLhM5mr0RrnWH3SAWUegy4ZlM0bXIwTXIl8f53u5k7q/lgu8u8z9A54dAd
	 37JA0J8ik5xKmlBg8UPDOFaQkz7IPnNszvwtc7G8ggi54csxPujYpnmNhfrCxa3fuDfMU
	 rJMfYuDI9C/5f3AM4GuiYU3KW1w/z8jISZBsu3ac7AwgpTJombHaioWiSqbR49XjeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
	b=HYfP+J7UAdx6UhuYJRJCqtzGeOiJ6Rw2nHce9h+ij79X6Gs0wzBc1Q6S66BF05eDSNYL
	 ixDJ3lqvU3MbmvjoxJw80pnW/IdF+qGN7EL3NGbTQ5hIzMSk32HIgW2A7V3W0XGRP6bSq
	 YZyw/WwW4oggWmAUa1UgqZ+CEeN+xsskTrXHmWXVKUT1kpQqp8virQU7D1pvlaY6e3Alr
	 JOIPk2uEfwIAHu++6DiEa6VFL+1L5tOU368pDVwGuylnZRkqBwFopIlpU082+3iEcYqhA
	 63Z3J2sSawCNVqiGBEWdL9p2SSa5kLwQuMyRpPtKDtvvGdONx27+MQuh4qSyPBayacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=prUxpdxf;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D35606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=prUxpdxf
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0d126f631so20856657b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592910; x=1797197710; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=prUxpdxfhA4B80wrWcqopo9q/z2pq/dENXwpIaxn5/rD09TrvAIUsMqRO/VefO3dJu
         k7Fu6NyEvuH6oEpsalQVHstEElQsKei0L/FpzEXdOUgPFQvy7nMbljwDG7om9c2Fz6xC
         YbfrZRpsW/PxNeVo+E+KbUiUcGAVATH2x6P/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592910; x=1797197710;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=fhO8FF2JFTYupz35YPzhame2DsaNpvHzS/Hp+Y2aoxgEctHGyOc3gGnxRdsnNmEKRZ
         K01wRDPqCd2b9pRiqG+DVsh3T7E44YTr1w4MG1u2hyTC+N7kf81W1aVvC1mf0utmKa/h
         LdeNSCXDBGmboiMiv0y4YU6OBVRpgcpkKDCZw6EF5gF3fkzSosZGJ9rfV1Hp37H8Qq3V
         RoM1SG7NBmivneOnM1XrEvMTLmNpAWumVPG3xPGX0ihuGTSlICJiNbenKY3nk/pH5HN3
         NlOIo1GAz/yjK+fF5W8KSN3QnDr/Vytj3rn3rheU7+AbeyX2UPiEz04bId9uFRIx6W/M
         BgYQ==
X-Forwarded-Encrypted: i=1; AL+hErF+EprsDOb51/En9/0pmlnCNL+T8QiTcz4rkHgxnEUPlhNSIRC1yacHc3dAZ3gyviuY42ABW6PZFsTg6FY=@vger.kernel.org
X-Gm-Message-State: AB4q+uESpCayyafMBYLqkrr9lSYcKyema9tiKb15WnXYLZHgtdUYk6Js
	7dpEJmiEvK5Zh9vqGSs+qpvY/c1CDC4lV8wZO3xP9e9VzwworExsa5N2xJBPc/sfpq0=
X-Gm-Gg: AZFdTZe/9V1WdnTKhqTwK84v+5LX1iuDLoJJnShdITAVIKsTDCIDdbpMH+0vUSxIWfw
	ZXhSjL/y5FvHo+9kwgcVvrDjXvuLU4rZRACRyDIsoLGzqOzCpgz7TcFHP1z6uRvQYT3WouH1tdA
	bAY8n3JLSiE+y57Q51xyb43ZsFflbQi54dNV3Vk6TmS9PicjR1TTjyLJ2Eplhv00Dw27qkNjEj1
	tdO/x8IQGOAcHFpwaNmhj5jmew1inuFY7GPuvETOjPjTgj9Kgictt2dlj5XvQ7DHjEfQnV6Uytv
	scWrbZmCUP/bUw/WQViVTd1F6EFYiGvDQtNBsENx1my54bTkTNvFpk8dKL9dhJrGBuGrCAroDKr
	GwnDSWPYKnHsVE3r4qXdKlAZ+PuMe7u8W/kBaBMWVKwQyJcB7V1NTmEkaGbnXpeX8hdrVqYFzI1
	PGd5ZFkuvsOhZDK/4CvCIimZyJKPRTau4hp0Q4ZswJWjVoFkLsM4TbxfJ1U8z3Y8EGK+18pz3Ri
	7l9J3yGntZmz95+JenqqsBRaI6PHqdBeYT6mDgjagT9BPUP11Qp+bkYviNav85N6clSRf5EWYSK
	E9uxO93nHJyQ5fUm1dUI/DeQYiH8mO3jGZBlN+DSOLfBbw+iiUeuuOckIxyggsri4CssnBJ9vms
	3y2XlD03vs17uciYqHLriJZmEE8gBOE0TKwKgCOZhoOjgd2YsSJvDNc3XIjszrrE2JpG4MUimR1
	R5DQgk4H5wlKaLR8MFNW3iO3y6MTRcZZRBdsTuBBBMhB4fyDOKdcenv9WgexVWf2fRvjd/m11FJ
	+FDfV3wswnAupK2K5iO6iBv
X-Received: by 2002:a05:690c:6611:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b660e070demr37214547b3.69.1796592909962;
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm37496967b3.37.2026.12.06.13.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:06 -0800
Message-ID: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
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

