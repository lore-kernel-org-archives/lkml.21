Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170813;
	b=2lMQPCHxsdGvIa0It+QEIhworQ2UdmdN4HjVNnDdTSb6Umov7CXAwk17FoWHbMBLevln
	 U9RoTcHhLL+pivEeSiB+irkHMd+lcxVUBQAXzt4Mmy/fAEWYpPdrZ9nvW4nj1GraY3IeU
	 YIz8wJxD+URGfyZfSvovsydJtxa6pZbuif5Tohx/1osEfGP82l1z5ZMKy7X2mJTZE9JzI
	 xCB3sYKi9uo5QnN5Dv2m//knBxB3ZKsvERR0vjXQUt3g1ajq/6vajADmhiD4B1fBUyFC0
	 f/wIVy54rJ9TfvtGGZfWArpYm/1WIyZGCffqlL7yXWPTv/ZfnOfSsAQ6zSdJqengeUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
	b=YE2W4VFbKmIK/3SSzJlfs4riVmCi51htkgYsVaFYbX802ZnBreH+yFlshLocDxAmG9KB
	 Wb92taj/mxSptAVqhbo3N6S3tixFAB4eM5WY+VCREBiMcJpMU94XzxDKm3SNaBN6ATnxX
	 4K6WcajnJe36VSf4/eFnoTAJL5YDrWOO54r7xWfciExuXUy1jT2BB2WbO3XU7rHRW2dvj
	 MURteEK+MdSPwzr9hYWnwYr5qok46mfI9UrfJDs62cUzCQxqHOh4ZvPBk2reD6E7d4Zzk
	 jo5be39mO8zvDkynl+8oknM5T2UwQXvWwDldRoHi+cuy72+KFh5ts5SjRuymhygW9tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HolOw+ld;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77897606A6A1
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77897606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--suseendranb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HolOw+ld
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a079256596so8918964b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170813; x=1796775613; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=HolOw+ldV4EjkvLdH7gP9LVXM3JV3t5uAfjgeKwjuOoSK4MmYC1/06buRJOXXfUVRI
         sMbTf6/9QwY0K3DbOXpAWlELF2/TPwKwjdr/WbVudkC6OdJ9zhrSBjjQ5Xi7Shj216SX
         eNz0htQXUU/GXZMjH12VA7BrFlqpof4KHhheMw42YiCUm8WPlVngZhgePOT4JFGffZ9q
         /In2mDZIWqLe2Ve2SqbIyKEgxPaW8fN9dhflcwKRI3lAiFGbV4wJakW7nT5O5rJsd8Hq
         07J4B9IN+AsLxDEhKxNSL0RMzq4pgo4KobSSgCrGoex3TflQphlSnUH/sRcqlp8k2YKz
         /iiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170813; x=1796775613;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s2fOAdrtVYvagjfkHMsyc9kLqHnKU5hBzdExalqpdFg=;
        b=0NHSxGrkfIn0DStdzaYwBbFZZqtCtDZZu0IA5+XrPGIeS26fWKXPzi15u+vbyXyX/3
         BW/Lp/AuMhg/T1ui+9oZ2g4BAezMu/p8n/Hr4oNGZOij5vAPsEOhWKH21L6PQ1cq21Wf
         UieURbw3GbJYanGRfVewADXVTflumhntHVN/SpInbo2WlV5iCR5aHhFbmdRopJVDvfNu
         GxUOiJPd5EKibKgtMn6M1/3529P6RFtbl5on2Y8VjEx+deS2JHQbyPLvtxXjfR0V3m+/
         vxvrtpkT1kQ9EnHz2t2BRc5K4VR+le8y+sUHcHgxiDOFg9tmzH5sfpRUwD0k+urNVK6w
         0AjQ==
X-Forwarded-Encrypted: i=1; AL+hErF+4YmyEWBLjSwsByxpAYwMStEfoaJgz4NXqLLUxTYhNd6hS6nBsbn4qYMixAa5mAwboEAweE7hfc+dawc=@vger.kernel.org
X-Gm-Message-State: APuU4Z97zFgK05hoNTMe8DLNXw2DaWb/aEIfb3cUsMtkKy9d+dW4nwIW
	sk5sqauWRiPcjaTye18pfg1rBvCd5EgotZbEzf72zu1fKfPLJ5g9eJa5uv52lrPv2LqsvJXNWjD
	qN+tRyX4XPr2da68mKS8KH8Vx3A==
X-Received: from pfbmy11-n2.prod.google.com ([2002:a05:6a00:6d4b:20b0:8be:87fe:7950])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:4405:b0:880:e4a7:b1aa with SMTP id d2e1a72fcca58-8c87daf2130mr38481456b3a.55.1796170812514;
 Tue, 01 Dec 2026 16:20:12 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:39 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-5-suseendranb@google.com>
Subject: [RFC PATCH 04/11] arm64/mm: support unmapping boot carveouts from the
 linear map
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"

paging_init() maps all initial mappable memblock RAM into swapper_pg_dir
before NUMA setup. If memory carved out after NUMA discovery stays mapped
in the linear map, __create_pgd_mapping() hits BUG_ON() when a driver
later calls arch_add_memory() across an existing block or contiguous leaf
(on FEAT_BBML3 CPUs or under rodata != full) or with incompatible
attributes (such as pgprot_noncached(), or pgprot_decrypted() in CCA
Realm guests).

Implement the boot carveout unmap hooks for arm64:

 - Use PTE mappings in map_mem() when boot carveout unmapping is active
   on a !FEAT_BBML3 boot CPU, leaving runtime arch_add_memory() block
   mappings intact.
 - Split straddling boundary leaves via split_kernel_leaf_mapping_locked()
   when !force_pte_mapping() && cpu_supports_bbml3() (otherwise guarding
   against unsplit leaves) and unmap carved ranges via
   __remove_pgd_mapping() before SMP bringup.
 - Free PG_reserved early page tables via free_reserved_page() in
   free_hotplug_pgtable_page().

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/arm64/mm/mmu.c | 54 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..e99c8b21f603 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -19,6 +19,7 @@
 #include <linux/memblock.h>
 #include <linux/memremap.h>
 #include <linux/memory.h>
+#include <linux/overflow.h>
 #include <linux/fs.h>
 #include <linux/io.h>
 #include <linux/mm.h>
@@ -776,6 +777,8 @@ static int split_kernel_leaf_mapping_locked(unsigned long addr)
 	return ret;
 }
 
+static bool linear_map_boot_unmap __initdata;
+
 static inline bool force_pte_mapping(void)
 {
 	const bool bbml3 = system_capabilities_finalized() ?
@@ -1205,7 +1208,8 @@ static void __init map_mem(void)
 
 	linear_map_requires_bbml3 = !force_pte_mapping() && can_set_direct_map();
 
-	if (force_pte_mapping())
+	if (force_pte_mapping() ||
+	    (linear_map_boot_unmap && !cpu_supports_bbml3()))
 		flags |= NO_BLOCK_MAPPINGS | NO_CONT_MAPPINGS;
 
 	/*
@@ -1495,7 +1499,10 @@ static void free_hotplug_page_range(struct page *page, size_t size,
 
 static void free_hotplug_pgtable_page(struct page *page)
 {
-	pagetable_free(page_ptdesc(page));
+	if (PageReserved(page))
+		free_reserved_page(page);
+	else
+		pagetable_free(page_ptdesc(page));
 }
 
 static bool pgtable_range_aligned(unsigned long start, unsigned long end,
@@ -2147,6 +2154,49 @@ static bool addr_splits_kernel_leaf(unsigned long addr)
 	return !IS_ALIGNED(addr, PAGE_SIZE);
 }
 
+void __init arch_boot_carveout_enable(void)
+{
+	linear_map_boot_unmap = true;
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long vstart, vend;
+	phys_addr_t end;
+	int err = 0;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !PAGE_ALIGNED(start | size))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!page_alloc_available || num_online_cpus() > 1))
+		return -EBUSY;
+
+	vstart = __phys_to_virt(start);
+	vend = __phys_to_virt(end);
+
+	if (!force_pte_mapping() && cpu_supports_bbml3()) {
+		mutex_lock(&pgtable_split_lock);
+		lazy_mmu_mode_enable();
+		err = split_kernel_leaf_mapping_locked(vstart);
+		if (!err)
+			err = split_kernel_leaf_mapping_locked(vend);
+		lazy_mmu_mode_disable();
+		mutex_unlock(&pgtable_split_lock);
+		if (err)
+			return err;
+	} else if (WARN_ON_ONCE(addr_splits_kernel_leaf(vstart) ||
+				addr_splits_kernel_leaf(vend))) {
+		return -EBUSY;
+	}
+
+	__remove_pgd_mapping(swapper_pg_dir, vstart, size);
+	return 0;
+}
+
 static bool can_unmap_without_split(unsigned long pfn, unsigned long nr_pages)
 {
 	unsigned long phys_start, phys_end, start, end;
