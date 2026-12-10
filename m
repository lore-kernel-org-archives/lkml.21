Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873104;
	b=4BC7vS6PHUIOinpvCXycep6jHXBukDlcuCxf8Tox5OdBgL0VuEbi+lplPUtM6BLFUPSm
	 M+ysfuwt5SJuWm2ddPVWYehyUWzD4svzSdGNsXCMmxx6P2XGimFtrTnOFuqbUOD3JkO/r
	 mdFoBr9DAw8DsINXyWjgdOuyFd3jRL89LA4mkTrJQtXPwezogzHvAvEZq083FtHDrajQ2
	 oZp5cc+8QJ7g/qmSeYtm49d5UNy1AqMCg//Z5a/TsWoCQSCcMpPJ1Z8kUPjQj5tC8C2H9
	 yrS785K021HC3dB8wIU+0dxBsV6KXlDgxsXHSReta50ypfAoAnksRJVtjAJLtfppv/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
	b=oDzMqX2MhxEue6vkDLDX6HCtAghbJBOB7pvFmLvVw4dv9LCwTds+OWswUlrrjc+7UZBM
	 ZVdGPEQdhFWEbnHSL8ZryCAZfP7AJccguIy9ek+FxYd7l5YCjIgl5oVkdbNr43k8R5yjw
	 L7sJblp6RBAz1CJft27Dxfn34JGsNyj+84t21cl4lNv45mjxAAwwabqXW8Gp+j60MKEzZ
	 bhT6Mw8UAwRC1SnoLJQpO5UWXuChSXqhvjgNfRzUZHiVG6IPRLfFT/7u266zGqEXKcVFY
	 7Y1HixamP4aItdkPgQfXXD2AbLLDKXw0LSyu84dTbc+K9JRDRuQ8QiwgmDRrENjURTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXKkoQvg;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CB360A263D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CB360A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LXKkoQvg
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso1507733a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873103; x=1797477903; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=LXKkoQvg1ldvkt5Kr60m96foUyDp6lpopWXEPjHt6dYTHQwWGVoEHbE+oJtEeUSMk8
         ZswsqY0lnUf/TyRYc91r2VjVp9SS2+86GtcZQC57V3qd193b+tauKRzfOWbdc0qXIXQw
         w2sWKYaMkhqro7XyWzlVAD0rFQLvJatAeM04WI7PLhN0qBmI8wC1fKkHeXTRHoufcQOj
         07lWTHfOoc6/WOnT89n0db1H+u7p7XNZYdHLeqlyvOR3rXY6/QD6z+5EsbdPGzEhyyyG
         PeT1wsXIMjZ8eJAkPw5vppXaJ4mDuLQ3hvdrD3EuJzhieY5YWmm5vuC/Vo62FE4+WRUP
         Q1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873103; x=1797477903;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CFBTJXzw3y+WJZU+bt29L5w8zdhsWvsnqh2ravpcxY=;
        b=u0Rsztgo/j85YYHXrGyMsdoEa4w1mruHVKYi2d9MeqC7gWo1yEanwE/SF1/w8rgJN0
         rY/RpR39GyeKltnW4PwhiiR6C/5q2Tm8QTo+n8oICycGJ7W+fN3spKRZbmpINJGYm6gz
         xvhxjNWEDNubHOXbrd0rVkYStZ91HPtv+ZJksUT2/SKsp7W4qwMa2OhdNAVRV6Vaon4u
         0IcGLnfYnRFVuTa8k6CCDTUWwk3P9BbPYxn2aPcmxqfstnZ8+ldVXvKxcD53UXXp5Ubh
         7uVsQI8mM+8HY7UhQd15seI0WmKlzlvLuDP1BmdWQPaNtB6JVrE9wBfnkCEyA5bQVrxC
         N6xw==
X-Forwarded-Encrypted: i=1; AL+hErE3DMT094zXPBkk6kk9LHTYiYGtfBlnjL3La+KH8XhjpuRNO0/rLIu1M7a13IsVh+bqNqf8E/bgHj2xt8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5Ugax59Uf17/GI7E5OraaQ+oLcZU9YBjvZWBoNkZnPZ3VY6Li
	3838pI2ywtWEWuADSu3MsbroAWHKD8DFKQaXDH0WZdencEQ8sScFau/zdv5KYVceSaTsfWH6DYj
	VW7peAM88LsK6HKwm0qq8fQ==
X-Received: from pjnz11.prod.google.com ([2002:a17:90a:8b8b:b0:3b6:321a:2d1c])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:51c3:b0:3b7:e613:3408 with SMTP id 98e67ed59e1d1-3b86f386a52mr4234624a91.4.1796873102806;
 Wed, 09 Dec 2026 19:25:02 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:25 +0000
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
Message-ID: <20261210032427.1373164-18-jthoughton@google.com>
Subject: [RFC PATCH v5 17/18] hugetlb_vmemmap: Add fault injection for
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
index 6f9e572d1a22..1136baa8cb78 100644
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
index 9d91d1717a87..358605dd8b92 100644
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
2.56.1.987.g2ec0ab4260-goog

