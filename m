Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158210;
	b=mPlCB2l83fAWCG2aRV1fwMDdQC4964Hs0VX8EH7GkQE3aaFzUHKiDr3oy6zceLR2TQ5g
	 tyT6bKWYXdgqMCC8l3E+eYvdyBd0qpDsLQEYicHArG1qEpX9U55TNiFpY6uvWvlaNmTY5
	 kZ2iFVMe8Fn5nFeB9wHhfOgb5hdRFYlGeGsPEaJI8PhiHYcEFuxVr6y0fD+QzDf8mkdhm
	 RnKC4rO0fE4ob549ILlACANzYlLuApGjDVhGGP4NS1ocpGsYyvDhd2CPNeTA/HB43fLmR
	 RfF1IL4mS5bKJSQZ8dWoFedTn1LYufvMTLec6NpMTeXPuZrywVSgS1bFi7UqZgbdk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
	b=fOTGnTE4K0qVWLuEafUduk/kKJR0xkgbz17w0ImJRNQBn53gEGkOrf3zxx3hLer9KqNE
	 E575no7DYkwq5htEJB43tYyjsagPqDIGVWUaf27XFkr6JPAkPaKF28dzStJWnTrx9AQxW
	 4wDjsAfVkaEihwwqhZyRcagGLmOLtxBIRg3hJDlqKeGp/W3IsJFQSi8IR+6h6Dpbdmi+W
	 txc95feIYWyoiuW/Tq3d052O178ipTaodfoIaLA+7mb5GhNuBEtUY5mux5zt1lgEjnJdD
	 jvulomN3n33qJcn+nvlomCH143/t3IG16D+wdXU64wkeH1IsGNKRrGZldV5RE1n9NOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="ZOBvZM/t";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BABB606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BABB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ZOBvZM/t
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so1483466a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:36:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797158209; x=1797763009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
        b=ZOBvZM/tV7UZE/wgE6ML6aICKgf6czEAArJbuj3g+Cxb/erJBKW/qQdoQOZJwpLqVn
         hz3erOKye6kvwUkFhsKkBCEoZOSjU8x+N3yUnzYxSIw+smx36FtTvHJ4EUt7406aEraB
         yzCcFA7EUizsRgJDHMIBvoLRq1GBNxIWKRfKOTCZYvqt3airbFWREFcQH5xteEeNCEue
         xahXatr2pxe88dxrS+reZX8uw082AQjfcNxzpAbfOk1+CY/6PmWY0lZW5BRekUfmVCIV
         3ui+m9icWtrk1wHWcBE40HfC1HIebv2ePmJBdJ0D4Y1xLNwInsteSoW5LYg1NdwJ9f9S
         GIQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158209; x=1797763009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlxXs2zii7UyNgzPbtbpyx43OhUk1e9D+DyppL1FSEk=;
        b=dzDr6S8KAagGAOJQ9Ar+G0N0BJq+ILKuOysOnuUYeCBQK9uSQNWts81EOiUlZ0HsAy
         WO+LZjsOhxlzidLDqtswNmNfv/ABaE8mfVPcKkuQaS4Wfsw5Qako2NQXy86TdUgDXghT
         WjeOhZ45LJjHdT86fa8B1QMD+L1m/kkAtJJuo/M2M3b6r9Jf4a/u4fFFoHwu8UOlpdfM
         fvP8/ge02jGzsg3wJJpMCAUjJAwk3Pc54PZd7AR7MJn/qGTXKDNETbdYv/vXdsAQAbHW
         vjWDzpqyd043XseFjuVhqdPi35onRZcUOe793AKGi+OZCfFagCUMZdgKvRrd03DOkUE2
         RDUg==
X-Forwarded-Encrypted: i=1; AL+hErFjjH7QN1MQwLoInq3+RTznDU7nGmlpfkY4uS1WwNtCFeoRkRDasfHK6N7z/LEohqR9ikRiBChP6DYaCRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeLEP5uho4Qdzf8A3ehSw3OYlv9AudW5zCvlrZgt6xGKRdIGyc
	xAwyW6dVq1x2BHi/R1m5vlTIR553hKttknhXgCJetCarC5Szl+3Gm+DGsoClLk/65ufBE1l/1pB
	PgWY1
X-Gm-Gg: AZFdTZck6G2maKmyuN5Iu+aY4CyHYdqA/h7FjnC1W6Ms6UmpUY9x9trA354Gj/Yk84d
	hDN4Tw6nAdXTcrlitSHSGKwZftJ7VeHnu9SuHM6rS9a8I2feMqSMGzm32MltBk36YWQjKcdiBra
	AvGn498KgIEGPJE6zKSZNO3qYkBA6RznfxCGzGla4hf6eTmd5Aga+l3KKHeqRpWVzkm5CXTKHJJ
	0rDiRff0hgObMraaGpeBdrL0Jxr/2b/QM/Gs4PrHKe07Q0Jg3rRQvI7m5fFJ2KkrEQLXKHgDBtc
	9B+wEblyYa3Km7KT4iY04ErqJ1/EMicmRGpHL/4lKK1/hP0DLWq/s4Z95O41iQNcleU+kuXBQcW
	BeXx8NzXaHW+sOxoYzFJ7uvq9DBqOUQcAWvPCNMBZJcKrFbgm1wc0RzKtl9tAvMjP5f1LzafOQs
	V7wkGTBuesybkYZWd57bRLnqFLwUpxk6G+Ld+TsnmnpQNly6OsDDTMOEwzgksvClaoNysrGd91L
	uvLXoF25p8vdv6az0UOfjc/bDvjbFCzlPuEgC6p0XLvJfXxSGK+G3rRT1QVSOTN46LbPvOCFyoK
	ryJQWx7cOgXLYPcg2a81r8Oahog/bniBXk0JcRAX45VyQSAAf6IXXTSkZK8kwILxTthnW4vX
X-Received: by 2002:a17:90b:5303:b0:3b4:1ada:3c89 with SMTP id 98e67ed59e1d1-3b8ea01c434mr2314389a91.43.1797158209253;
        Sun, 13 Dec 2026 02:36:49 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm11371967a91.8.2026.12.13.02.36.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:36:48 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>,
	muchun.song@linux.dev
Subject: [PATCH] mm/page_ext: skip kmemleak tracking for early sections
Date: Sun, 13 Dec 2026 18:36:41 +0800
Message-ID: <20261213103641.857677-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Boot-time SPARSEMEM page extensions are allocated from memblock before
kmemleak_init().  memblock_alloc_try_nid() with MEMBLOCK_ALLOC_ACCESSIBLE
registers each allocation with kmemleak, taking one entry from the static
mem_pool (16000 entries by default).  One allocation is made per memory
section, so a machine with about 2 TiB of RAM exhausts the pool and
disables kmemleak permanently.

Allocate these sections with MEMBLOCK_ALLOC_NOLEAKTRACE, matching
memmap_alloc() in mm/mm_init.c, and drop the now unnecessary
kmemleak_free_part_phys() from free_page_ext().  kmemleak_not_leak() is
only needed for vmalloc-backed sections, because section->page_ext
stores an offset pointer that kmemleak cannot associate with the
allocation.

Fixes: e662086a66a1 ("mm/page_ext: allocate page extensions early for SPARSEMEM")
Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/page_ext.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/mm/page_ext.c b/mm/page_ext.c
index 985595bdf4200..7dfc33205a62f 100644
--- a/mm/page_ext.c
+++ b/mm/page_ext.c
@@ -232,7 +232,7 @@ static __ref void *alloc_page_ext(size_t size, int nid)
 
 	if (!slab_is_available()) {
 		addr = memblock_alloc_try_nid(size, PAGE_SIZE, __pa(MAX_DMA_ADDRESS),
-					      MEMBLOCK_ALLOC_ACCESSIBLE, nid);
+					      MEMBLOCK_ALLOC_NOLEAKTRACE, nid);
 		if (addr)
 			memmap_boot_pages_add(DIV_ROUND_UP(size, PAGE_SIZE));
 		return addr;
@@ -258,18 +258,20 @@ static int __meminit init_section_page_ext(unsigned long pfn, int nid)
 
 	table_size = PAGE_ALIGN(page_ext_size * PAGES_PER_SECTION);
 	base = alloc_page_ext(table_size, nid);
+	if (!base) {
+		pr_err("page ext allocation failure\n");
+		return -ENOMEM;
+	}
 
 	/*
 	 * The value stored in section->page_ext is (base - pfn)
 	 * and it does not point to the memory block allocated above,
-	 * causing kmemleak false positives.
+	 * causing kmemleak false positives.  Boot-time allocations are
+	 * not tracked by kmemleak, so only the vmalloc-backed sections
+	 * need this.
 	 */
-	kmemleak_not_leak(base);
-
-	if (!base) {
-		pr_err("page ext allocation failure\n");
-		return -ENOMEM;
-	}
+	if (is_vmalloc_addr(base))
+		kmemleak_not_leak(base);
 
 	/*
 	 * The passed "pfn" may not be aligned to SECTION.  For the calculation
@@ -294,7 +296,6 @@ static void free_page_ext(void *addr)
 
 	VM_WARN_ON_ONCE(!PageReserved(virt_to_page(addr)));
 	memmap_boot_pages_add(-nr_pages);
-	kmemleak_free_part_phys(__pa(addr), table_size);
 	free_reserved_area(addr, addr + table_size, -1, NULL);
 }
 

base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
-- 
2.54.0

