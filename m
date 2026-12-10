Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873097;
	b=ZP6uYaMJ0bjzcQRstdtkt9Ek+azJX7g+yWESKp0LdrsM7RUZ3lC9cJP6grCUE7tg+S/L
	 qITa7GGyzG/5TqoGTlkll4JMhKtWBAIb+lfxERvpo2sdoC3FwAxDF5zYhuPK7++qzyly0
	 uD0/YP8ygNC8hU/29fu95hpAxI++DTdD81ul70X8midZOIRC/urjpOQAu9o382Vy8XjGC
	 3F0yLJEGcRlUdQMQhKVkSelTUBCkJkpymTSYLKcykOQHMHv0tGBPGDyvSo4JV83TSl+bS
	 lbj9cI0mFhZBSegylVenV8ped3iKeWcX8e6alUbXDxi+5dipnAoJJA2LxEnRUVpgGPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
	b=1A39S9A6UL58qpK036TkfpSpFR4jVPBcHHv6Meil6KKY0kKnIpS2dwvP0Hl0hXo2iKWo
	 ps3hKfyI/vwCrVvl1AHBoiO4buC2t1tbtt070Vuu/goyeICWFId3VG1unsrGdfgOBGGnV
	 U3DVsSa3ZTMkxDRImajWSAuzF1N8JO9MuG72bcm9UcBT/8dYcEw9p0ZsEjucAON9EWHyk
	 auB9taZAlnyB2SJLM0Ct+60SsWk+Wuz7qMcOlRlvvzAGhv4byrIfjx0kwNwfuy0g2c91Y
	 LueLAbSO42NftjSOIIYFtScETHhbFpIAGXCkPp0TkYZI9ahLNjLmVLIoog+uSFFStpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6P2NtDz;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA9F606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BA9F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K6P2NtDz
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1e7e3d078so2793305ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873097; x=1797477897; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
        b=K6P2NtDzKPNooDcDvVmYzP6xhenKZvjpHm+QBG/4fqpEoqNsjEBCTuMBEXwjJznAJC
         CqpdiS0GSFW+cuWfW49MdQynMJ2x9HYGb/3M0CovogugKY5xwYNbwO5w9J/BK2I1pcJx
         61TT1Z2qSxTTndZGvQg1K9jiV7B0Q0zhdp67xZbJ3CQAAXCPakoWYeAbxYuyvpvSq4L8
         /QM+K2/KbztCWT3knohvr2O79eBAI4dt6cNmV4DpPNpaRfMi6GZjCXkfgpsRdeL5mASX
         xY0EmgVp6ZkD/c/DHhKWYG4MwupXnCrjoPID1NBWke8hikdyAqTD7/qFAbuY21yu8cSs
         NL1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873097; x=1797477897;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTXDV2/98Rw4I1VPJOGellddFTVAbxv1xVofQE64oRs=;
        b=mjwFRyI5ugtoiqEODoCQWudkgKTg9QZG+M4a33YjfYbs9BUTfuZNGjINggDXY5bH8Y
         P2EjBS//S2P/EdnDDDOQu54yr6CJc+ppBzo7KeIsyZZPuuAWlKVaxVaADObkNb48PpRJ
         uFodpMJakpPym0a09PuOe3t62s6cQeEoHe2cpFCQ9eajxDyAbd6eGfCusvPdzR45V+V/
         2sL614PI4F73SRsbJXUtqk3Y/7aJAMmFdhkUXWhkqEZ4VnZROIuHyM+6HN2V2LCr59Ee
         k0Lbx/iZEsIZod5W/fci2v7hI7H4RmgorXeCS4TokOOTvI8Ze8cN0+g6hjm8gp4AN9Er
         lKSA==
X-Forwarded-Encrypted: i=1; AL+hErHCaYR2n7I1kd2urSUFx6GgwGesEdvWs9+6X/V/5PdsEwID0Yxy/nBO/B4ouJoJFMRxbxEN//xFiubEc/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxuVX4kYM1AJCmcKbbYiDuJP2BM8R2+L4FVP2adl4mloyGpk2W
	RNBbc1z1QnEyH4L+hbHzZFyXLhfCyec+ot883suYwIQ9XAmd2g4k4on+L4nC8q9ZfV758+o5MVb
	KJyamKamY3/07swaqQUmCTg==
X-Received: from plma8.prod.google.com ([2002:a17:902:7d88:b0:2f0:bc7e:63f1])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41cc:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f42c586649mr53149435ad.39.1796873096442;
 Wed, 09 Dec 2026 19:24:56 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:20 +0000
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
Message-ID: <20261210032427.1373164-13-jthoughton@google.com>
Subject: [PATCH v5 12/18] hugetlb_vmemmap: Add fault injection for in-place
 vmemmap PTE updates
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

vmemmap_update_pte() may fail, e.g. on arm64 when the update keeps
racing with hardware access flag updates. HVO handles such failures by
rolling back the optimization, or by leaving folios partially optimized
if the rollback or a later restore fails. These paths are rare to hit
normally.

Add a fault-injection capability, fail_hugetlb_vmemmap_pte, under
CONFIG_FAIL_HUGETLB_VMEMMAP. When a fault is injected, the PTE update
fails with -EAGAIN without touching the page tables, as if the in-place
update had given up.

It can be configured through debugfs or through the
fail_hugetlb_vmemmap_pte= boot option, the latter allowing failures to
be injected when optimizing bootmem folios.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  1 +
 .../fault-injection/fault-injection.rst       |  6 +++
 lib/Kconfig.debug                             |  9 +++++
 mm/hugetlb_vmemmap.c                          | 38 ++++++++++++++++++-
 4 files changed, 52 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..6f9e572d1a22 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1697,6 +1697,7 @@ Kernel parameters
 	fail_usercopy=
 	fail_page_alloc=
 	fail_skb_realloc=
+	fail_hugetlb_vmemmap_pte=
 	fail_make_request=[KNL]
 			General fault injection mechanism.
 			Format: <interval>,<probability>,<space>,<times>
diff --git a/Documentation/fault-injection/fault-injection.rst b/Documentation/fault-injection/fault-injection.rst
index c2d3996b5b40..57bf3604153b 100644
--- a/Documentation/fault-injection/fault-injection.rst
+++ b/Documentation/fault-injection/fault-injection.rst
@@ -16,6 +16,11 @@ Available fault injection capabilities
 
   injects page allocation failures. (alloc_pages(), get_free_pages(), ...)
 
+- fail_hugetlb_vmemmap_pte
+
+  injects failures of the in-place vmemmap PTE remaps done by HugeTLB vmemmap
+  optimization. (vmemmap_update_pte())
+
 - fail_usercopy
 
   injects failures in user memory access functions. (copy_from_user(), get_user(), ...)
@@ -263,6 +268,7 @@ use the boot option::
 
 	failslab=
 	fail_page_alloc=
+	fail_hugetlb_vmemmap_pte=
 	fail_usercopy=
 	fail_make_request=
 	fail_futex=
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..6205508f1261 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2098,6 +2098,15 @@ config FAIL_PAGE_ALLOC
 	help
 	  Provide fault-injection capability for alloc_pages().
 
+config FAIL_HUGETLB_VMEMMAP
+	bool "Fault-injection capability for HugeTLB vmemmap optimization"
+	depends on FAULT_INJECTION && HUGETLB_PAGE_OPTIMIZE_VMEMMAP
+	help
+	  Provide fault-injection capability for the in-place vmemmap page
+	  table updates done by HugeTLB vmemmap optimization (HVO), i.e.
+	  vmemmap_update_pte(). This exercises the rollback and
+	  partially-optimized folio paths.
+
 config FAULT_INJECTION_USERCOPY
 	bool "Fault injection capability for usercopy functions"
 	depends on FAULT_INJECTION
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 7c43af7d1ec5..5033dc23cada 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -17,6 +17,7 @@
 #include <linux/pgalloc.h>
 #include <linux/rwsem.h>
 #include <linux/vmemmap-optimization.h>
+#include <linux/fault-inject.h>
 
 #include <asm/tlbflush.h>
 #include "hugetlb_vmemmap.h"
@@ -44,6 +45,39 @@ struct vmemmap_remap_walk {
 
 DECLARE_RWSEM(vmemmap_remap_rwsem);
 
+#ifdef CONFIG_FAIL_HUGETLB_VMEMMAP
+static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pte);
+
+static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
+{
+	return setup_fault_attr(&fail_hugetlb_vmemmap_pte, str);
+}
+__setup("fail_hugetlb_vmemmap_pte=", setup_fail_hugetlb_vmemmap_pte);
+
+#ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
+static int __init fail_hugetlb_vmemmap_debugfs(void)
+{
+	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pte", NULL,
+				  &fail_hugetlb_vmemmap_pte);
+	return 0;
+}
+late_initcall(fail_hugetlb_vmemmap_debugfs);
+#endif /* CONFIG_FAULT_INJECTION_DEBUG_FS */
+
+/*
+ * Inject failures as if the in-place update lost a race too many times
+ * (see the arm64 implementations), without touching the page tables.
+ */
+static int hvo_update_vmemmap_pte(unsigned long addr, pte_t *ptep, pte_t pte)
+{
+	if (should_fail(&fail_hugetlb_vmemmap_pte, PAGE_SIZE))
+		return -EAGAIN;
+	return vmemmap_update_pte(addr, ptep, pte);
+}
+#else
+#define hvo_update_vmemmap_pte		vmemmap_update_pte
+#endif /* CONFIG_FAIL_HUGETLB_VMEMMAP */
+
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
@@ -273,7 +307,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
@@ -312,7 +346,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
-- 
2.56.1.987.g2ec0ab4260-goog

