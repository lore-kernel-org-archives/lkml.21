Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925153;
	b=vUra9r64H7Ni5RU23UhOFuhDtuxyFmBwxw4cftLF2hQ9W0YPkdl3i27gQ8EjT/nc0iol
	 RCyUjW872NxLk+v2V4gcos5Br3dqHI6nsGkoH/nObN1lpH9W9PpHTCiYwAfrs4+1W+z55
	 xyYjUfaSzyTa/30cRZ1EmQCCHwZKTpfZCazxAji27O+4Ptke4wn0ufZYVvQCmlbhA8DBy
	 OPBeFVB84owgT1kg5yI1vZeEkUJetHEyhC9Bn7SVQiF5yxKGTN5jcrgwwnsmrSb5ylEXB
	 jpu7jYNa43EG+bZuplEsSZZ72z8p7HlJjuTxXQ4gpFcsvQn4PowUb6SFaMXtfhEgK6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
	b=m6n4a6yshfg0aBXGcCgezCU73bdqQyyktKH6rcpnQ4ewc3qpaGRu/IncvO70RY/xVoRg
	 EAAk1kh3vdqw4O1uili9TsgkG86vR+mGoCoGskuouz0BDvcRtpjV9HHY008aJcOS0J3Qv
	 469g0z7kU6yirSbZPoo/ZhikiyNbmO3RYc7nWikh2ehp8FUz4AwD5ocJMiG9g/YC1J6eh
	 Kc6pECszKJqKzvfG/Cv455mOteTnYSAJ4tk0tw2HwUSrUYxPl2WP5dUNO8iy22tPKBhLI
	 IQ4kh78RlHjmiz4XlvLl95lqq225EDMEbk3chrhozzZH9PunoVVXbTwtBiHDqV612Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZcqNBanz;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDB660A2614
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FDB660A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZcqNBanz
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0fc747a7so19511f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925151; x=1797529951; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=ZcqNBanzpYlpMt8BxHMIigwUb0aog+zlBUpWuCAXBsLd2LSwCYdvrKrx94iabyofOU
         nKTR13RSS8WVBGNgiuR2Ky03ek4mLk7SSHGvKzPTBN7MdhL1bcKZ6osLSCQROJLbK+m4
         EYAtoiknEL32jsNCkelTl1TK+h3ZX06u/A33cm0s+yqGgeB5H7ZugR+qWKpX3JJpnU7E
         I0HAgXgo7XBBPUxi5h0g4eO+W7/Im2KR+CaBNUyIOlXCK0b+erfDr2PKrBoOFjy10VJX
         yKFVMrpnz4AFoa3Z0uZeTeQ7XHLwUt/TjeIaStT66UpApG7T7upgEqIclnitoulsjvbC
         sZ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925151; x=1797529951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=FvFKi1q8qxdBVDOgPEuw9peoikTRgIbMJ8zATjdQetBBeSVP24z40Y2QK0ZXmBq7N2
         d8zj8V3xK75N2LLdhwUA/CBsiim7txZ8NiqZ2GmUGzvR/Un/y52fqaNOJNHHa3qpu5cf
         cPa9Fwxhkj/UviScK89md8LRGW9+Sa1pbPOQk26etTVFbG4BbY36HYz41aOGNk1P2pvY
         uj8GUMo4EmupfdeVTPfApX+xrDP2vFXLOWMKuBfW3YlSgva/Cs732Z9f9Far7DI1hecd
         vD6wI/Ozg2+438FTJ4MsIv0DB/2oSFOFukf/G7r+fRRweGeGo4U2pBDjs+b+BfqqRrLR
         vQ5g==
X-Forwarded-Encrypted: i=1; AL+hErGbEe32GnfgP/GZepThf4o+euCMdgSuK5dCLN9GUySdeVAVfsgAO5ur5i0c5LhdFNZj8fSbh+ubEmwWGGI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z03tB6JUcf5BFtmFwYafWPYkm2DPvE6dhVHCes68WtGkDed2N
	5bLJxwFXGAqVN+fA/p5Sd+CY4y8MEYTgzDfBibMyzlgYvDxYoa5s1mnNaliP8pHa5wb5Jeea/G0
	+MdbPrTKj6E8QknOhmXcUow==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr1514815e9.31.1796925150787;
 Thu, 10 Dec 2026 09:52:30 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:08 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-9-vdonnefort@google.com>
Subject: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and restore_direct_map()
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When memory is lent to secure world (e.g. via Arm FF-A), fatal CPU
speculative reads can still occur while it retains a cacheable direct
mapping. Add zap_direct_map() and restore_direct_map() to allow modules
to unmap and remap lent memory. To zap the direct map, either the entire
direct map is at PTE-level (e.g. rodata=on) or the range lies in a
MEMBLOCK_PTEMAP region (e.g. "lendable-dma-pool").

zap_direct_map() guarantees no CPU access from non-secure is possible by
invalidating the lent memory and the TLB. It also protects against
hibernation until all pages are accessible again.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/Kconfig               |   5 +
 arch/arm64/Kconfig         |   1 +
 arch/arm64/mm/pageattr.c   | 232 +++++++++++++++++++++++++++++++++++++
 include/linux/set_memory.h |  18 +++
 4 files changed, 256 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..b466ae33e569 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -359,6 +359,11 @@ config ARCH_HAS_SET_MEMORY
 config ARCH_HAS_SET_DIRECT_MAP
 	bool
 
+# Select if arch provides zap_direct_map() and restore_direct_map()
+config ARCH_HAS_ZAP_DIRECT_MAP
+	bool
+	depends on ARCH_HAS_SET_DIRECT_MAP
+
 #
 # Select if the architecture provides the arch_dma_set_uncached symbol to
 # either provide an uncached segment alias for a DMA allocation, or
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..b551c8d5effa 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -47,6 +47,7 @@ config ARM64
 	select ARCH_HAS_HW_PTE_YOUNG
 	select ARCH_HAS_SETUP_DMA_OPS
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_ZAP_DIRECT_MAP
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_STACKWALK
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 07d3dd932459..697e77cbb2bf 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -2,11 +2,17 @@
 /*
  * Copyright (c) 2014, The Linux Foundation. All rights reserved.
  */
+#include <linux/atomic.h>
+#include <linux/bsearch.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mem_encrypt.h>
 #include <linux/sched.h>
+#include <linux/set_memory.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/pagewalk.h>
 
@@ -374,6 +380,232 @@ int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
 	return __set_direct_map_default_noflush(page, numpages);
 }
 
+#define DIRECT_MAP_ZAP_DISABLED	-1
+
+struct ptemap_range {
+	phys_addr_t start;
+	phys_addr_t end;
+};
+
+static struct ptemap_range *ptemap_ranges __ro_after_init;
+static unsigned int nr_ptemap_ranges __ro_after_init;
+static atomic_t direct_map_zapped;
+
+static int ptemap_range_cmp(const void *key, const void *elem)
+{
+	const struct ptemap_range *req = key;
+	const struct ptemap_range *r = elem;
+
+	if (req->start < r->start)
+		return -1;
+	if (req->start >= r->end)
+		return 1;
+	return 0;
+}
+
+static bool is_ptemap_range(struct page *page, unsigned int nr)
+{
+	phys_addr_t start = page_to_phys(page);
+	phys_addr_t end = start + ((phys_addr_t)nr << PAGE_SHIFT);
+	struct ptemap_range key = { .start = start, .end = end };
+	const struct ptemap_range *r;
+
+	r = bsearch(&key, ptemap_ranges, nr_ptemap_ranges,
+		    sizeof(*ptemap_ranges), ptemap_range_cmp);
+	return r && end <= r->end;
+}
+
+/**
+ * zap_direct_map() - Remove a page range from the kernel direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Cleans and invalidates caches and removes the memory range from the kernel
+ * direct map to prevent speculative CPU accesses. Must be paired with
+ * restore_direct_map().
+ *
+ * Context: Process context. May sleep.
+ * Return:
+ * * 0		- Success.
+ * * -EINVAL	- Invalid @page or @nr is 0.
+ * * -ENODEV	- Direct map cannot be modified and no MEMBLOCK_PTEMAP regions.
+ * * -EFAULT	- MEMBLOCK_PTEMAP regions exist, but [@page, @page + @nr) is
+ *		  outside them.
+ * * -EBUSY	- Direct map zapping is temporarily disabled (hibernation).
+ */
+int zap_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+	bool in_ptemap;
+	int ret;
+
+	might_sleep();
+
+	if (!page || !nr)
+		return -EINVAL;
+
+	in_ptemap = is_ptemap_range(page, nr);
+	if (!in_ptemap && !can_set_direct_map())
+		return nr_ptemap_ranges ? -EFAULT : -ENODEV;
+
+	/* Provides full ordering */
+	if (!atomic_add_unless(&direct_map_zapped, 1, DIRECT_MAP_ZAP_DISABLED))
+		return -EBUSY;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/* Flush any lazy vmap TLB aliases left from a previous use */
+	vm_unmap_aliases();
+
+	dcache_clean_inval_poc(start, end);
+
+	if (in_ptemap)
+		ret = __set_direct_map_invalid_noflush(page, nr);
+	else
+		ret = set_direct_map_invalid_noflush(page, nr);
+
+	if (ret) {
+		atomic_dec(&direct_map_zapped);
+		return ret;
+	}
+
+	flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zap_direct_map);
+
+/**
+ * restore_direct_map() - Restore a zapped page range in the direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Restores the default kernel direct mapping and invalidates caches for a range
+ * previously zapped with zap_direct_map().
+ *
+ * Context: Any context.
+ */
+void restore_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+
+	if (WARN_ON_ONCE(!page || !nr))
+		return;
+
+	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
+		return;
+
+	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
+		return;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/*
+	 * In zap_direct_map(), between dcache_clean_inval_poc() and the TLBI,
+	 * CPUs still have valid cacheable mappings and can speculatively
+	 * allocate clean cache lines. Invalidate them before the memory is
+	 * reused.
+	 */
+	dcache_inval_poc(start, end);
+
+	WARN_ON_ONCE(atomic_dec_return_release(&direct_map_zapped) < 0);
+}
+EXPORT_SYMBOL_GPL(restore_direct_map);
+
+static int direct_map_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *data)
+{
+	/* Prevent hibernation while unmapped pages may be inaccessible */
+	switch (mode) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		if (atomic_cmpxchg_acquire(&direct_map_zapped, 0,
+					   DIRECT_MAP_ZAP_DISABLED))
+			return notifier_from_errno(-EBUSY);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		atomic_cmpxchg(&direct_map_zapped, DIRECT_MAP_ZAP_DISABLED, 0);
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block direct_map_pm_nb = {
+	.notifier_call	= direct_map_pm_notify,
+};
+
+static int __init zap_direct_map_init_ranges(void)
+{
+	struct memblock_region *r;
+	unsigned int nr = 0;
+
+	for_each_mem_region(r) {
+		if (memblock_is_ptemap(r))
+			nr++;
+	}
+
+	if (!nr)
+		return 0;
+
+	ptemap_ranges = kzalloc_objs(*ptemap_ranges, nr);
+	if (!ptemap_ranges)
+		return -ENOMEM;
+
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+
+		if (!memblock_is_ptemap(r))
+			continue;
+
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
+		if (start >= end)
+			continue;
+
+		if (!direct_map_is_ptemap(phys_to_page(start),
+					  (end - start) >> PAGE_SHIFT)) {
+			pr_warn("direct_map: ignoring %pa..%pa: not PTE-mapped\n",
+				&start, &end);
+			continue;
+		}
+
+		if (nr_ptemap_ranges &&
+		    ptemap_ranges[nr_ptemap_ranges - 1].end == start) {
+			ptemap_ranges[nr_ptemap_ranges - 1].end = end;
+		} else {
+			ptemap_ranges[nr_ptemap_ranges].start = start;
+			ptemap_ranges[nr_ptemap_ranges].end = end;
+			nr_ptemap_ranges++;
+		}
+	}
+
+	if (!nr_ptemap_ranges) {
+		kfree(ptemap_ranges);
+		ptemap_ranges = NULL;
+	}
+
+	return 0;
+}
+
+static int __init zap_direct_map_init(void)
+{
+	int ret;
+
+	ret = zap_direct_map_init_ranges();
+	if (ret)
+		pr_warn("direct_map: failed to initialize PTEMAP ranges: %d\n",
+			ret);
+
+	register_pm_notifier(&direct_map_pm_nb);
+
+	return 0;
+}
+early_initcall(zap_direct_map_init);
+
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 {
 	unsigned long set_prot = 0, clear_prot = 0;
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..202d90115864 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/errno.h>
+
+struct page;
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -164,6 +168,20 @@ static inline bool can_set_direct_map(void)
 #endif
 #endif /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 
+#ifdef CONFIG_ARCH_HAS_ZAP_DIRECT_MAP
+int zap_direct_map(struct page *page, unsigned int nr);
+void restore_direct_map(struct page *page, unsigned int nr);
+#else
+static inline int zap_direct_map(struct page *page, unsigned int nr)
+{
+	return -ENODEV;
+}
+
+static inline void restore_direct_map(struct page *page, unsigned int nr)
+{
+}
+#endif /* CONFIG_ARCH_HAS_ZAP_DIRECT_MAP */
+
 #ifdef CONFIG_X86_64
 int set_mce_nospec(unsigned long pfn);
 int clear_mce_nospec(unsigned long pfn);
-- 
2.56.1.987.g2ec0ab4260-goog

