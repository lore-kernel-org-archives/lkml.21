Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137699;
	b=FbQOA77oC3y4Cy+Kh1G37jy+UfQYc1N6c0Di0QtQP3LZW/DQLp07qRC0JLog8CmtM96V
	 tFsGWOe7KHCY3xelQZE5C1/Ul5XxykiTdJvxR91e+TdSG3gEINACA8Qj7zbHgkwponp4m
	 N+RDJ8dohZn1UnIGb/oZFjSwsq+OwTK8u4LM+G3FqP0+DRPWCtgQaubYp1TJODT1XRz3u
	 MVQPF2EBktVzyvfA100lSgb+C/NTZj+zQSG30S0xpp2z6Dh6MaywKBerx1mW8jRJPE/K2
	 VMt1+iTCqp/8wEC+Zvocipx5anqmsWoNIV3etPZM2wYsed3MD0eZKWrenWGSf2gi5DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
	b=zxI08FDZCH5TJko1a+nrQ7+ThhF06bgGDDcTN5RgEXdfhm34JLvplj52nDLMXYNB4424
	 07v7Zfy8nWfEr0tU8bIkDDA63VtGiCfb8gaDIWE6fUoPuvQ0QXVgD9D5kYFGs4/zfBK3m
	 fDUzhyOsEfFeClZxPkFM0fiR7s+LTSiUiWzdj9d8BiI1bKF02+U+N+Nu256wUdOXSb+aY
	 Av5p/U8RiuaF5+jyuybg1LESHsyb7LL/9ZkGu5mNy/95JhEWSBroYQntsvXi1slqKdopH
	 su8UPZdHXmLn1qmkHqw7z/m7kAm+P/bpjA7mAikY4qsoVuocNMyzo5afrgG2+1aPdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU1arp2G;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D17606A69B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D17606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU1arp2G
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso9669922a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137698; x=1796742498; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
        b=XU1arp2GyPXaqNoVNFXcEAQwnOnGT1+iltDibolXSRbAUnemA3aSTAhlR7RMaNwd5X
         hvgCGNxJl0GQjuL0pJ75P1LGLztOxdyn3/yh7UsOxDFk5nMUBUkZ3UrTZaOlMfJrDHO9
         74BloBhhH14deCZNapJD874ru+6zpMfMv0hl/a0cV1nC5th3KO8r9Hm7l1+7a0J4yVmO
         9h7cPv9JgxAGA1rQdcAvnloAzWE+EOr4f1eMhJhJtfigJrCPlz48KEZ1GoL9QzuG2j0d
         aacP+agpQrNlzu/Wq7+4Y0nNRnlO+6AMSeRCHso+ywCSLfBaQrnddNFLTTQugyVuqtPK
         l+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137698; x=1796742498;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut+wdNdJQVuQ1jebi8OM+aaebDGarmHwPMM6yQjSGDw=;
        b=po9Xkm02ECE+LK717Fyb8cYKz9QcFG0stwaYBMiMKNsZLq7RDkdxb6xnlWymf4rll4
         oVvXp/W1MvsP2gCJDTJI4gCFPdAmU4Ad85o4Hzy2UK3MgTsp2h5Ng+MinitZiAvVx2VF
         qML8QZYZ+vv8cbIhyTnc+5onvNQvCcAjtOXM+QHbJ2lCVgVORv1Ab0vUmqgGx9pnfLC1
         6dCDI9aWcHVCbdISZ/Tva0FVV9AYt5bttXt2fUpDnHMP2dgyo/xaVZ09bM/Z7y93CfAQ
         VY1X4EhSPHft5pljbW6x1WIIPVMCky/dIkhkm5/Kehi6GhQajOrBmsfsSjz+HYjHPRF0
         V6dw==
X-Forwarded-Encrypted: i=1; AL+hErFmYg3skDlQtTL1XXpffBHRpZUlgIp2XSM35U+Gu1t1HJi87wmE22H2vigPwKS768KvJUuIvKuToC9LJLg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ITV1KssbRyIP0LsQVfkXo55FO64GCQTUy7I61r4rUmoYvI7aa
	n85QP+ZK2by1Oo20V5+tcdDIIDNM81Rm/SWm7ram8o+juUm/zNGS6JNcbgXf7ZCbhzG+Ngev/A/
	N/EzPMlusuV8csBy0HoFIVg==
X-Received: from pjnh20.prod.google.com ([2002:a17:90a:8314:b0:3b5:8d70:10ea])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2e8c:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b41c8df55amr25412296a91.11.1796137697793;
 Tue, 01 Dec 2026 07:08:17 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:54 +0000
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
Message-ID: <20261201150801.2239894-13-jthoughton@google.com>
Subject: [PATCH v4 12/18] hugetlb_vmemmap: Add fault injection for in-place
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
index dce9b8f3ae98..76bb05ce4332 100644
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
index 1cc503a22699..0f424093581c 100644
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
@@ -272,7 +306,7 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
@@ -311,7 +345,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = hvo_update_vmemmap_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
 	if (ret)
 		return ret;
 
-- 
2.56.1.839.g22a8290db9-goog

