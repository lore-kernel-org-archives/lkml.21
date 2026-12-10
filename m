Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873096;
	b=cxqJQjLVFEwTu8N/n/JisbYYZp6+2NSgpCSvFr1jR7e+JMGxb3xqhaEjsH97XbALsFYU
	 3WRE03Jcd+sA1sfPr7qxhmYN32wp4VwDyAc43AxhYHbVFwgCluMn0DSmI6wW+qDsVlp4W
	 dtgTZ5/9tNboMofYxtAR1CDEMleWnrJctKkSyQNyGZCgcBjCnSrYvJndvNWKzCRaFbMo0
	 TEW+7utqqvJPLLosW/Jt+vfhDcm4JkNZdYO8u34fbF0UYvInU0m4lvZQ5LSj/qi1IFkwP
	 i3IjHmU4lYfAOQYtjUc3skS3Iknh5bvGLsqaq4LFfreC8uhrRkpQAMY8NUztSZxpz7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
	b=SUErU/+Mv7c90qkQhgpk9WhLc+lmG4SlAAi3xkrAJHHx+58skJLOk21VHPe8JFkYrUv+
	 JceMiKZPGEuviWKaXVTlRQLRIHxB9O+mFk0zSOJ3mnWSih0JiwE4Jf5BF0CL9Unfeo16p
	 18oBDmOA26NByeR+K58Z0yQGCm06g4FP0O1T2Its4RzqMg/P6zVqF0/zMEd75TndJ1XBa
	 Efc9Y3WPnOWP6yeOH0njegzehlblg/i/9b6NuBb0oRYWOL4SOCcybcy8XFNzgzk0bs/0i
	 Li4yOSxWAyF29YBSGMBS3LPyTKcQNuCA6ippJuup7fi621lfA2pn7b8rGV4NqOrtRGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n7WLNcMs;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBFB60A2614
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBFB60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n7WLNcMs
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so1359713a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873095; x=1797477895; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=n7WLNcMslofffQ932QhmpfNFTW4lSeJaz6WLEZ0Z4pDGPpPMt4Lj6D0lxBNohtos0J
         Y73UMsgnouSaPabTaHKwLUXKEIkkfOzgqx8tizyt33MBHsHFw7fHW96wXQ4qFhYb3AXd
         4xf2zGt4/Jr7aNRzkWUI/T9xIEGqD5diW4l4cvsgJaJVS7u5StoP6nKR9UCazmRwHoM8
         t0Bs72USl9WV+ZWqsQ3HFQvQ0gYCASubezMAR+MlH7xadV8OYGjZX98B8cGOmbCejSZL
         NPMuhmymDkcUz+d6Z+M3CMvWYplnHZ2zThhHL4e/74j0ZNrRPCQDtKRTjL6UOjTmQcPH
         TCBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873095; x=1797477895;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FRZKsIpjQH+llFupzbY5fOXT+WuGwiTN9SfhxPcXmw=;
        b=j2PS1ncx8WBSArfWQQtYsOeZa4sAbcqSBc6InoArYtL8wR4NUapOAg/AqpNovqp/Eh
         egDHBuWo4Jz/+9Wiyez6PNtpksV9yADRKq+q/UT13NnTqixLFkyImMN1OUoQHCc1pf3y
         oF5CQhXmVS0sC7nlmuURCNsISHbln+CRGb5RdvUXljAb7wQL6HmFyJ6tHaSIsyqa+fke
         oTHcDjoUHNIKu6wvCESIleXN4equ0+tg7o+UdONOCLJ+zs+0hyfJbxZAZaFecMJDk0dV
         e+TtIUAqPj/n0fx38sOe0IuPtj93JrHSvMgcJ6MgkoL82YVY6GqocCGyERV/bFP4HjfP
         ryLw==
X-Forwarded-Encrypted: i=1; AL+hErGt6b/PWn83JCMJLutSS/o0W4SCcHS80ZfmRHxrTybKF6VvjviRQ+yKuk363LhJrBYcsO7L6RVYRQnqDZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfp0LeD70N23AOf4drnOcCzWsi5q8HAltwPYF6IUPpWqhOS4mw
	m734rf6+egw7QuQl7mQbPdgyEcIAcW44/Nj3lnejWTnQo/qEM5f6FW60vM2GJT+O+4VKQ/9P285
	j2VAyQztvBXuV0ATVc4RQIw==
X-Received: from pjbpv2.prod.google.com ([2002:a17:90b:3c82:b0:3b3:e838:829d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2644:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b86f7084d2mr4513714a91.41.1796873094747;
 Wed, 09 Dec 2026 19:24:54 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:19 +0000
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
Message-ID: <20261210032427.1373164-12-jthoughton@google.com>
Subject: [PATCH v5 11/18] arm64: Support hugetlb vmemmap optimization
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

Support HVO if HW AF and BBML3 are supported. These are the required
features for the vmemmap to be modified in place: HW AF is needed to
remap in-use vmemmap PTEs with the AF trick in vmemmap_update_pte(), and
BBML3 is needed because HVO shatters in-use vmemmap PMD block mappings
into PTE tables (see vmemmap_split_pmd()). BBML3 allows this block ->
table transition without break-before-make.

On arm64 systems that do not have the required hardware features to
support HVO, the HVO sysctl will not appear, and any attempts to enable
HVO (either via the command line or via
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON=y) will have no effect.
As HVO cannot be enabled after boot on arm64, the sysctl also does not
appear if HVO was not enabled at boot.

Because HVO support is only known after the vmemmap has been populated,
disable the section-based vmemmap optimization in vmemmap_populate(), as
LoongArch and powerpc do. Boot-time HugeTLB folios are then optimized
when they are gathered.

Don't support HVO with 36-bit VAs: VMEMMAP_OPTIMIZATION raises
ARM64_MEMSTART_ALIGN to the maximal folio size (16G), which is half of
the 32G linear region in that configuration.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig               | 1 +
 arch/arm64/include/asm/pgtable.h | 6 ++++++
 arch/arm64/mm/mmu.c              | 9 +++++++++
 3 files changed, 16 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 4cce60c2de66..4ec36379d705 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -95,6 +95,7 @@ config ARM64
 	select ARCH_WANT_FRAME_POINTERS
 	select ARCH_WANT_HUGE_PMD_SHARE if ARM64_4K_PAGES || (ARM64_16K_PAGES && !ARM64_VA_BITS_36)
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP if ARM64_HW_AFDBM && !ARM64_VA_BITS_36
 	select ARCH_WANTS_EXECMEM_LATE
 	select ARCH_WANTS_NO_INSTR
 	select ARCH_WANTS_THP_SWAP if ARM64_4K_PAGES
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 199ca086b430..b7bf3d5c0855 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -1931,6 +1931,12 @@ static inline void clear_young_dirty_ptes(struct vm_area_struct *vma,
 
 #endif /* CONFIG_ARM64_CONTPTE */
 
+#define arch_supports_vmemmap_remap arch_supports_vmemmap_remap
+static inline bool arch_supports_vmemmap_remap(void)
+{
+	return system_supports_bbm_through_af();
+}
+
 #define vmemmap_update_pte vmemmap_update_pte
 static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
 				     const pte_t pte)
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index a61464cf7367..ac89c8438df7 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -30,6 +30,7 @@
 #include <linux/mm_inline.h>
 #include <linux/pagewalk.h>
 #include <linux/stop_machine.h>
+#include <linux/vmemmap-optimization.h>
 
 #include <asm/barrier.h>
 #include <asm/cputype.h>
@@ -1843,6 +1844,14 @@ int __meminit vmemmap_populate(unsigned long start, unsigned long end, int node,
 	/* [start, end] should be within one section */
 	WARN_ON_ONCE(end - start > PAGES_PER_SECTION * sizeof(struct page));
 
+	/*
+	 * Whether HVO is supported is only known once the system-wide CPU
+	 * features have been finalized, which is after the vmemmap has been
+	 * populated, so the section-based vmemmap optimization is not
+	 * supported. Boot-time HugeTLB folios are optimized later instead.
+	 */
+	section_vmemmap_optimization_disable(start, end);
+
 	if (!IS_ENABLED(CONFIG_ARM64_4K_PAGES) ||
 	    (end - start < PAGES_PER_SECTION * sizeof(struct page)))
 		return vmemmap_populate_basepages(start, end, node, altmap);
-- 
2.56.1.987.g2ec0ab4260-goog

