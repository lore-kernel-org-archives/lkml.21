Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137703;
	b=Osmx6HdDVy7CJnEI+B4JinHsEqSwH2htrq2locrbJMv3i+UzEjBI9REJjZCeenwcgUdx
	 EslWWM+ppWLpNYzyaiyOX/Ui7C0m/ng3QzZuzafw7p4yHIGfbn1petDrd1xaVuSsc4vfE
	 Zgzw3+p+ablIO4PyQvNkX4V2QxA/0uRuRqIX5LTQaS8AcZxz8YegewrA+RJmczLEWdmpY
	 H1IGAz1QRdKqlDROYxa5nw7ah9Me89v2deYWBj1Rso5tNfZRHsaSppoGmPsmY5sklyZZm
	 LNJXH0L/llqnev9zfkvv5kjw5fV6qsFbp1RqY0ciu9dHNSu+VnKuRx1n/AlG01a6zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
	b=v4A6L7uXeo3sLEN6J+EttdpFrPLfKaKMINrSI8rAQ7dLErzcq2IiGGXMIEWvMLo9qDm/
	 q4WoNC9E7OewExy/772ze3E4MD9BPDwXThBdNSqkpeFwuFMQ4VSfidwBLj069rHuvDnqM
	 lGrq9jEZr1Zs8ePgeXtsWvKBLUUDeqqZ7QswsDcFcrbMp6GHEyC9U4ZlOunRdRN3YVYRa
	 PS23S8cNcddhsoCgP12rFsdEvDL39cOlg2S+GHJQntK7BhHGsi8iIMfOKVqVcSF5a1XDw
	 jdVrJmFdeC/6yG8rHsLsalHvUDUm6l2wmdChkcRdg3Jrzy7zWseA08cwu12VXox23bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=etCAYc0o;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 482C360A3821
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 482C360A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=etCAYc0o
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso9670266a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137702; x=1796742502; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=etCAYc0oIQNkoj/o7NSbi0Sv12l2gMC4ijs5Gg9xNkNfYKK8QfIU4g+lBkuxashu0y
         lNG0DmlilZp5oPYUvywpSwQaTv0+GPeCYhNLDEuoOlr7ahqw6ff4mmoLFRSF5TX/5uil
         jOzdq+DAgb1Q8oEaudb0+Fj8gZKw54XEGPG6gEl3+Uq2EBOFuDGX5FFffjt71ykSe5Yd
         apnKx2Zc8UnSgW8DpvbvXIh+L1qhvp9vvc5KcIJK6pRznlouD+H0QhlO2tzvWJT8FbRS
         P7cHP4pZ9HEKjeXlnaXmkyKc6d21SJJkiXftu7pkJcfElLU+sZwIj5o6AU/S8u62bShG
         xMsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137702; x=1796742502;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc0UwOiPNy+kOvHlbVSJt+OGY5btzVcmtkJYP2iAXmo=;
        b=k22y/HH/AGtrY2aSFks3gxns+8LoG5XN5wWgJ2GqaaIjRA9sy2DdmoVWoYXPj/6/v/
         A338Di+u0qD8mJaljJ0gjqMAgRUuRNhBIvSmVUOcAScoBrjg7CLv2NPadITpcA1IQL2l
         x6NnaxLBYUHJY1NVgzhCz/CCL940WwsPtaX52szTOSeMWSk8chTXEpunUVVDCvSPf9LU
         3vOJAi5DdKdELNbEPIuhgSDkLqfFcuTlnIDG3YGvCMImdnWedx8xuwUA4uG6xkZ8/hMi
         lSePkH37zLuCNk+4BaUqw9SOtqZUoc8jrlQ6Q5xN6wydjsWVDuHa+204ovsbNI4XKQEm
         kekQ==
X-Forwarded-Encrypted: i=1; AL+hErH9Tq4DkcPjqtC1qRoVp8B6+6TN3PW5HL/qfIcE07ARnDxYbcH8Ypfi7rOa64OYW9hXWg6Tc1sR1QgZNhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d7Pc7mupZu5K5XL6HT0IbeAVc6i7FZkcyjgCz2mGiSu9stYRo
	G4eMVpi/qrB44dcNylTADcX0YS/86O/zCtzoHWv7oc3NSaGL3/yv+DFRHXmPO/vAoxoXCGWMfQm
	ktRVMSJvKH0sbBRP3iNvSaQ==
X-Received: from pjkk16.prod.google.com ([2002:a17:90b:57f0:b0:3b3:f7b5:a10a])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1a92:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b532db040emr10624244a91.18.1796137701950;
 Tue, 01 Dec 2026 07:08:21 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:59 +0000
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
Message-ID: <20261201150801.2239894-18-jthoughton@google.com>
Subject: [RFC PATCH v4 17/18] hugetlb_vmemmap: Add fault injection for
 in-place vmemmap PMD splits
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

Like vmemmap_update_pte(), vmemmap_update_pmd() may fail,
e.g. on arm64 when replacing the block mapping keeps racing with
hardware access flag updates. HVO handles such failures by not
optimizing the folio.

Add a fault-injection capability, fail_hugetlb_vmemmap_pmd, alongside
fail_hugetlb_vmemmap_pte. When a fault is injected, the PMD split fails
with -EAGAIN without touching the page tables.

It can be configured through debugfs or through the
fail_hugetlb_vmemmap_pmd= boot option. Since vmemmap PMDs are only split
once, the boot option is the most effective way to exercise this path.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 .../admin-guide/kernel-parameters.txt         |  1 +
 .../fault-injection/fault-injection.rst       |  8 +++++---
 lib/Kconfig.debug                             |  4 ++--
 mm/hugetlb_vmemmap.c                          | 20 ++++++++++++++++++-
 4 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 76bb05ce4332..6c31576bfd74 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1698,6 +1698,7 @@ Kernel parameters
 	fail_page_alloc=
 	fail_skb_realloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_make_request=[KNL]
 			General fault injection mechanism.
 			Format: <interval>,<probability>,<space>,<times>
diff --git a/Documentation/fault-injection/fault-injection.rst b/Documentation/fault-injection/fault-injection.rst
index 57bf3604153b..a0764354248e 100644
--- a/Documentation/fault-injection/fault-injection.rst
+++ b/Documentation/fault-injection/fault-injection.rst
@@ -16,10 +16,11 @@ Available fault injection capabilities
 
   injects page allocation failures. (alloc_pages(), get_free_pages(), ...)
 
-- fail_hugetlb_vmemmap_pte
+- fail_hugetlb_vmemmap_pte, fail_hugetlb_vmemmap_pmd
 
-  injects failures of the in-place vmemmap PTE remaps done by HugeTLB vmemmap
-  optimization. (vmemmap_update_pte())
+  injects failures of the in-place vmemmap PTE remaps and PMD splits done by
+  HugeTLB vmemmap optimization. (vmemmap_update_pte(),
+  vmemmap_update_pmd())
 
 - fail_usercopy
 
@@ -269,6 +270,7 @@ use the boot option::
 	failslab=
 	fail_page_alloc=
 	fail_hugetlb_vmemmap_pte=
+	fail_hugetlb_vmemmap_pmd=
 	fail_usercopy=
 	fail_make_request=
 	fail_futex=
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 6205508f1261..23a6ff0f5767 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2104,8 +2104,8 @@ config FAIL_HUGETLB_VMEMMAP
 	help
 	  Provide fault-injection capability for the in-place vmemmap page
 	  table updates done by HugeTLB vmemmap optimization (HVO), i.e.
-	  vmemmap_update_pte(). This exercises the rollback and
-	  partially-optimized folio paths.
+	  vmemmap_update_pte() and vmemmap_update_pmd(). This
+	  exercises the rollback and partially-optimized folio paths.
 
 config FAULT_INJECTION_USERCOPY
 	bool "Fault injection capability for usercopy functions"
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 99b40d4540e2..afd4ecec319f 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -47,6 +47,7 @@ DECLARE_RWSEM(vmemmap_remap_rwsem);
 
 #ifdef CONFIG_FAIL_HUGETLB_VMEMMAP
 static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pte);
+static DECLARE_FAULT_ATTR(fail_hugetlb_vmemmap_pmd);
 
 static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 {
@@ -54,11 +55,19 @@ static int __init setup_fail_hugetlb_vmemmap_pte(char *str)
 }
 __setup("fail_hugetlb_vmemmap_pte=", setup_fail_hugetlb_vmemmap_pte);
 
+static int __init setup_fail_hugetlb_vmemmap_pmd(char *str)
+{
+	return setup_fault_attr(&fail_hugetlb_vmemmap_pmd, str);
+}
+__setup("fail_hugetlb_vmemmap_pmd=", setup_fail_hugetlb_vmemmap_pmd);
+
 #ifdef CONFIG_FAULT_INJECTION_DEBUG_FS
 static int __init fail_hugetlb_vmemmap_debugfs(void)
 {
 	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pte", NULL,
 				  &fail_hugetlb_vmemmap_pte);
+	fault_create_debugfs_attr("fail_hugetlb_vmemmap_pmd", NULL,
+				  &fail_hugetlb_vmemmap_pmd);
 	return 0;
 }
 late_initcall(fail_hugetlb_vmemmap_debugfs);
@@ -74,8 +83,17 @@ static int hvo_update_vmemmap_pte(unsigned long addr, pte_t *ptep, pte_t pte)
 		return -EAGAIN;
 	return vmemmap_update_pte(addr, ptep, pte);
 }
+
+static int hvo_populate_vmemmap_pmd(unsigned long addr, pmd_t *pmdp,
+				    pte_t *pgtable)
+{
+	if (should_fail(&fail_hugetlb_vmemmap_pmd, PMD_SIZE))
+		return -EAGAIN;
+	return vmemmap_update_pmd(addr, pmdp, pgtable);
+}
 #else
 #define hvo_update_vmemmap_pte		vmemmap_update_pte
+#define hvo_populate_vmemmap_pmd	vmemmap_update_pmd
 #endif /* CONFIG_FAIL_HUGETLB_VMEMMAP */
 
 static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
@@ -107,7 +125,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	if (likely(pmd_leaf(*pmd))) {
 		/* Make pte visible before pmd. See comment in pmd_install(). */
 		smp_wmb();
-		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		ret = hvo_populate_vmemmap_pmd(start, pmd, pgtable);
 		if (ret)
 			goto free;
 
-- 
2.56.1.839.g22a8290db9-goog

