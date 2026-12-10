Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873094;
	b=z0kALu0o6THd+BiR8QsSfq35ltlyA3IQD2XDKtca4BdoR32KnCiFajDU7fAhedF8+19x
	 lBxcSApoDY0NqFhAhjIYVJZljoUN625gSNebSNctBPfigiihh783+F0GnbNjLQg6wCWIl
	 o3Ez+NUQ+asl6DHiu+/IZ7NCQ0BlsWmVfIoYZm7BAhM/ASxYDeQT4qZx6iEp5bHz+9f8E
	 udnixX3MK1olIAYLBKqid8Cn1QWpA71GuXhqi2MGCyycGiiNv/OPDlF6QVjByy2q4vPLE
	 ecKJNZyuBU34gKAnWyerr74buFmj3Zx6NPk3u5+Y2AMHW5PGe798dPHYgtvvFZyspfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
	b=H+LSF7juyJH5sHduwBCTHfxZWE+Eo92pAjYDhkyO1cmNDfSJPd4Uj2U5lNn1D2gWrLrF
	 hzt0Y7N5nIvdAit8E8TLyO/eBrHymTU1Wta1idaJXUsylQ4VwlFaZjWCtzz1Xxq+zQqKV
	 5BauExsO3I0RuDLfuX9a4IsfCVBxE9mHcYcCrqdVOHnJLw/w4gtGBwHWErbc2Y50Um2Fd
	 j8jd/4PM5I4ugLgO57rnNPl2lW96rV3x41OYiMtZNXZIKlXNAc1UbCUuP0eK2LnmU/4oh
	 u4Zxj09395R27XflZ1yQ54Riem8Rtu9tfR8oaBG/mnLhU6j9+hhu7uwcDESFkLDa/pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FiKLqnqV;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994F460A260E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994F460A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FiKLqnqV
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce17e0975abso725585a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873093; x=1797477893; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=FiKLqnqVNeEl6+Nx7cGaDN27JHCpLzfoquLq+9Nj+qhqjYFJDyfCSqUDSYN8PqzkaM
         F3pHu1Kbwb5I/7sNav/R8+9gmMebYac834Y0OXIbkaT020hBR8Ja0TL4YokjiX3u2A4R
         K5BvnQX0rVW0Vw4ti6VN2fG6WG+1/x1aZuBqUcz0kgF8yBwBCEA0EzWvmgrF1Gj/CECV
         eZyl5ri0DupAlUe/0YFNUVlHZFNgrPfd5m1xBIkZIB497goR5Tnth32C5694VmoXDPbf
         wbjHVU3bKd7wGpy74wkgSOiwQChjNJE+tSkQxWtB/sbIu18Xj8WiAfDgqddZunO1r01v
         vUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873093; x=1797477893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSSOefpSbD8sVpjkpWw//cDN0aKgvGwKNBHFdIn6L2A=;
        b=lrlD+oDE4TYIUSg15L835zLNZcFBLEdX1F99ZFwuSkb7/9pVSQF+kLZXhALr3l4t8U
         EWU6FF9zfmFJ/osrjywwiSpzbaIiX91x9BFxAF1+ca1OBICqbCjbv3dPs0XmhhCYpkBX
         uKSr4Kod7c9pUCuDz3ylFitS+J4hThwqk01zWHCauRFRe0ur++qNHdFvpp3fgE0rL8qs
         wFe3ETCjpdUSpaJFYzSeDSHA9TTC4oJjCW9cZpv6WjtgAhr2FHSZZRIcDIMbKm2e88Gn
         kGK9PI1tJTPtBWPIZgzLQgRSdPHIIZiLS8Jv0v2n1nhPIEeHH+splagnjQql/WEaom98
         UpvA==
X-Forwarded-Encrypted: i=1; AL+hErEUiXIRnaq8Jofv+5bkNNTsXE6iCQ8UcbjtLLu/PUYEBGtmgUy1jUVJsrskBbaEnWUkzgojOGzAKllPq38=@vger.kernel.org
X-Gm-Message-State: APuU4Z8micgDBbj+DfmkTOCvb09E2cAT9jKns7ggOmLwV+xz2O2kH8JL
	eJUJJlAJBiNs0HxfzY4Fob1NlYsOn0wQVrZ+G/7v8ktNNVCodJijXxI5bZ5ufDTrx0yhXqSTg9l
	z3f2cZG4XmNbvKv3LQ8Qc0g==
X-Received: from pgbdp14.prod.google.com ([2002:a05:6a02:f0e:b0:ce1:7808:f30c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:400f:b0:40d:5157:feeb with SMTP id adf61e73a8af0-41c565bd0femr5267891637.10.1796873092835;
 Wed, 09 Dec 2026 19:24:52 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:18 +0000
In-Reply-To: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210032427.1373164-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210032427.1373164-11-jthoughton@google.com>
Subject: [PATCH v5 10/18] arm64/mm: Align vmemmap to maximal folio size
From: James Houghton <jthoughton@google.com>
To: Will Deacon <will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Andrew Morton <akpm@linux-foundation.org>
Cc: Kefeng Wang <wangkefeng.wang@huawei.com>, Nikos Nikoleris <nikos.nikoleris@arm.com>, 
	Linu Cherian <linu.cherian@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	David Hildenbrand <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Nanyong Sun <sunnanyong@huawei.com>, Yu Zhao <yuzhao@google.com>, 
	Frank van der Linden <fvdl@google.com>, David Rientjes <rientjes@google.com>, 
	James Houghton <jthoughton@google.com>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"

With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() derives a tail page's
head by masking its address. This requires the head struct page of every
folio to be naturally aligned to the folio's vmemmap size, up to
MAX_FOLIO_VMEMMAP_ALIGN.

On arm64, the vmemmap is offset by memstart_addr, which is only aligned
to ARM64_MEMSTART_ALIGN: as little as 512M with 64K pages, where 16G
CONT_PMD hugetlb folios exist. VMEMMAP_START itself is sufficiently
aligned for all supported page sizes and VA sizes.

Raise ARM64_MEMSTART_ALIGN to cover MAX_FOLIO_VMEMMAP_ALIGN, and assert
at build time that VMEMMAP_START is suitably aligned. This is a no-op
until arm64 enables HVO, which selects CONFIG_VMEMMAP_OPTIMIZATION.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/mm/init.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/init.c b/arch/arm64/mm/init.c
index 4e7682dfe366..c3e937b842aa 100644
--- a/arch/arm64/mm/init.c
+++ b/arch/arm64/mm/init.c
@@ -35,6 +35,7 @@
 #include <linux/kmemleak.h>
 #include <linux/execmem.h>
 #include <linux/arm-rsi-cmds.h>
+#include <linux/vmemmap-optimization.h>
 
 
 #include <asm/boot.h>
@@ -92,11 +93,22 @@ phys_addr_t __ro_after_init arm64_dma_phys_limit;
  * in the virtual address space.
  */
 #if ARM64_MEMSTART_SHIFT < SECTION_SIZE_BITS
-#define ARM64_MEMSTART_ALIGN	(1UL << SECTION_SIZE_BITS)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << SECTION_SIZE_BITS)
 #else
-#define ARM64_MEMSTART_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
+#define ARM64_MEMSTART_BASE_ALIGN	(1UL << ARM64_MEMSTART_SHIFT)
 #endif
 
+/*
+ * With CONFIG_VMEMMAP_OPTIMIZATION, compound_head() masks the address of a
+ * tail page to find its head, so the head struct page of every folio must be
+ * naturally aligned to the folio's vmemmap size. The vmemmap is offset by
+ * memstart_addr, so memstart_addr must be aligned to the largest folio size.
+ */
+#define ARM64_VMEMMAP_OPT_ALIGN						\
+	PFN_PHYS(MAX_FOLIO_VMEMMAP_ALIGN / sizeof(struct page))
+#define ARM64_MEMSTART_ALIGN						\
+	max_t(phys_addr_t, ARM64_MEMSTART_BASE_ALIGN, ARM64_VMEMMAP_OPT_ALIGN)
+
 static void __init arch_reserve_crashkernel(void)
 {
 	unsigned long long crash_base, crash_size, cma_size = 0;
@@ -218,6 +230,8 @@ void __init arm64_memblock_init(void)
 	/*
 	 * Select a suitable value for the base of physical memory.
 	 */
+	BUILD_BUG_ON(compound_info_has_mask() &&
+		     !IS_ALIGNED(VMEMMAP_START, MAX_FOLIO_VMEMMAP_ALIGN));
 	memstart_addr = round_down(memblock_start_of_DRAM(),
 				   ARM64_MEMSTART_ALIGN);
 
-- 
2.56.1.987.g2ec0ab4260-goog

