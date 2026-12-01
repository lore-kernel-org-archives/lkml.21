Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137697;
	b=Hq3uN39Ouu8AGLcAqXrINR+NRo83kquEe+aRR9zdimXRFnySsDaCp12uJqwktsaDf55s
	 Ic/B3J7WCH6Dj3t9L39OIUys3hAlXg7EuV+FujYx7Ec6xQQ3iJ+oySuvahng5iAG1Cx5m
	 8GyieeQ7j9xqOv7IyRX8VM/40Ir9KcuM6Hfn1dPZIFCzuinVzJTwaLBP40iircwL+ETXm
	 lk89qDqm8ceNfNV908D8HdQXqffFyjYqtlfl275yyGohrcjDFylEbJqY2r76dFRuN7v6o
	 F1iHivsn2RGjWH0gwHryXGUSF6CiH466xTOEfcVMI4rdJqUdLjtmiZx047mvSmgzrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
	b=oiwBzuYJK2OKWEFkzSWoPopUbvAfAlITpDIPXp3nGpl7I3uzmkfHRF6qdNmlIdp6J1I7
	 4y6zs3QD2aSzSV5vhPLRQia3PMIBYi+AYBPM4sQftMLFpoYE8etOTVhnqXH4eKlqQ/F9O
	 gs6Lb6E3ioCSSein4xpTkPV1pZxaDSwsRslmxrsuyI6/ihEwizvLpZ7K2pJX6OSxhpOfN
	 XMXDMoYqyDiA7I89ixIWlQ+9IQECEkTJ/vQNXXepocPOvwReCwEdCpLtjjRvI/60zS6sr
	 JN+x/WCRKij0ZexvNsRE0pyQ1oGDbnnbt62DwgvP3CZf22P/kegaIIGZMH0VrqMJADg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FzMCt7BK;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6DB60A2617
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6DB60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FzMCt7BK
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efa9aea3c0so159500375ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137696; x=1796742496; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=FzMCt7BKyj0EEmYNJ/vNwqYtxvw9CpZCZRrK2weT5xgVEEGaRB97bjqyuPqSG276x/
         nk2/l4teQxAN3cBwkdH3H49252/JVFnaNPpqba5mFMKq6qPsyAz++Ts8q3ghj7EhAekb
         DSn25DdwXlnQyjuZRxo3dpylAPS6MPuM3JeRIYDJz9YCPbgZ+a6cLfAtE+CfpWMgOzmj
         b8xoDSEmnHb3WCnvXwVx44QJXEsJDSuPd9IG3mZRWJJ6CAqbP6hN8E7YDG8yYdZKoB0v
         AQayTTKcl/lm3fOmxBC5ZDA0ViIjFUNoLMbJzyXkyVAprl/7fySWB2RHN2+etjFRUe1Q
         ycPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137696; x=1796742496;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6YV/4uyJhth/kaV168gXeOYv+nCUks1qHs2WojToZg=;
        b=inlDeFR1B0LgJyXIV40b5Tl+yTdsh+IU6p9XwR9YAYC3jb9Ug8BsBaH6koV5mfzUlC
         ZHAUYBV8ObpdYbgDHcZV5Svoz+WD00/a3HJl61QCbmEqsy/hYCnChRMUxKt2sMHjlmcV
         R3UQsoL73Iwx/MyEic/kYCyfdZ2KUic/W7/C7dNsbgm13CwWr3snLxexNT8slJThUZOR
         VbnMwvT32jtzxBUYcGklMs5zNqVYw9rpqBdUFRwFxEjHy3uUHYTaxGwCaV7GAjaPVj3a
         RwylH0UsZ2MdWm9aRtgBFLm/qVzDOUX4V2OlklIpX3w4m44lz940oTBqNyI8GBcQN0SX
         H3rQ==
X-Forwarded-Encrypted: i=1; AL+hErHRIdkuipHDcnujAraC9u8u2X1pKGvW8DbqBdqZE8HbSKKDnO/a9NuUMN5ep8BBF5C5K/HasIa1sISYY4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qKSYmYb9yNSJYves12TpwqpOaZNjT0OdCdHi2l082dFhPtIeL
	rMwV5VAoIeysGEC5T6FqjycM5YtJV6RoIvMHI91QXyJhHlhzq01XzAZ+qr8D+nH9AimUIj07ZKC
	7x+eoynwQe3/uJ5zDj49cTQ==
X-Received: from plge8.prod.google.com ([2002:a17:902:cf48:b0:2e9:5b68:4b7d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:f683:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f11e939fd7mr141170995ad.49.1796137696242;
 Tue, 01 Dec 2026 07:08:16 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:52 +0000
In-Reply-To: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201150801.2239894-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201150801.2239894-11-jthoughton@google.com>
Subject: [PATCH v4 10/18] arm64/mm: Align vmemmap to maximal folio size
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
2.56.1.839.g22a8290db9-goog

