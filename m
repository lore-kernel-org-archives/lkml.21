Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137698;
	b=wINb3krNHRI1AUlLPziWk/RD7elzhT4jxYvmi3ZBy1pbmNwirUOCsR8WVkX3xMJsE3cF
	 3VbS/MvvF7KHA/Og9SsYbMq+OFIdrzKq1viQTZJJZCnh9I2/yusNTtS9hJqoMjbamGINS
	 W8xP1MxEAlQg5k85Ri+vX1KMH8T1fQNZcCEQ/XME++iOLmouZtquVI6iOy1ajYrfQUuj6
	 lOQT5BAp7nr53N2bHldyfF1cE2G4P9/uxjf8dlJH/VAaUBHlX5Bg2DAQ0A7U+ZHDSdTYM
	 0tqF8YJUzUrHbuS9Xq58FXOoD7SRIuSIq4nP46KQxdXyUTxykRQ6uEMLt0sPl5ycMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
	b=sEmIReEvkyBAnsDeCY1HP0benJQmNOJ/2NpZT5HaAvdzuYi0JZUvdqutDICdcOP9iakl
	 U23+RBEUwNJOLs51brs5g59nqaiPa5gmSl4K7Eq+sAmKGst+nQpR2mOMZDTsRauE62ctN
	 tCdT898fhU3aslbPO++cCKye1cX/oYrhq8tb8cfXtfsRGXF40hOlXEgeHKQI50qmAaFhl
	 UED60LFIrLtPTbWSCPArWOhklSlKYWnm7vglvT6uzTZ4KFOOedX/2F8FRDc7qAuLqhwvd
	 IqAc/p3z8QWF12jNHVaPANzGjOUm7nVVDgRTcbwyr9kiBvgNtUVs8hefjWLo+o3K8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mB1tJTP/";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA7D606A6A1
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA7D606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mB1tJTP/
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efa9aea3c0so159500525ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 07:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796137697; x=1796742497; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
        b=mB1tJTP/wgTkJmWBplHjcGic7yU7EVTF68Dn3gB/B8eB0+/ysJSS75Ur0ur9YdMdfG
         4x6eXQwDsPicmYV97BALX5KO6OKkak5SdstYqDiVydKNWg/dACSfTzAiqDnGPB9qblul
         eND9pvH/SsRJ7wNHWx4TaFDmLozRX6uNVbLFstfqgUz62j7KEIRexhp8kRNJXFyhw/md
         hsjiUzhGHLAYrjKCk+XTH+ohrXp3mfBOMDzA+t22FHF62Tswj0wLR8GVgc1bzxW+796Z
         Vo12CuXtIfM/+THLvb7bps2knEt9QQMmY9/H/YH5gJkdtIX+CJs9l0BqQOxJDRc2Qu3a
         K8Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137697; x=1796742497;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzqRfGJF6L+GLZP/cq02Yvms4a/cPKqaoMdRu1x+FIo=;
        b=DduQbyIdTRmh7DFLi0Qwtxa21o5i34hKrpNzuIXGAeM8nf7YaaSpq2FcYWyc0vMOaX
         fsEz+h3WO9WdKrVd0hve8+wpvkRa9jwBIw1a4Ljy1GJPIOom+iAsPXQ57VthlDKxSuvm
         jk0YVdAKfgfl4S2Eq30UqYRacyw5Q8l/zs2y5yr9wP2VX4GrJAdq42/xIIGP8oV5U0p1
         HILkFuuSya8KGj+iUNzyoxkffr0MRtqCMsHX/dzv7iLIR2V8RlHUp1mUTBAGW4YIv1qI
         n5fIGk3z6uHI1IXjWBUw8JykhPrg+KUdrQrV1tqk99SnX5JFvVLaWjKzfPzvq/gt2oMH
         AMnQ==
X-Forwarded-Encrypted: i=1; AL+hErHoH2I2JVNz+W8Twau9Igvgyj0JWQv7hJ0gyZZKwpn0TkHs5ZPS/8dk3u7XsjHnq0coSTi4t+78Y81T2So=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eFkVQ9QKi6TW4mAKlAsKL4/S9eZbZwgLjIZLeo66KgqDCNqNr
	YmcBB+pJEwhYCJj5PqKwyKgoRV+F1Y5ScsAzOsmVtKnxXt1b01J7Pz38daqDd/kUjH7Fuloz4nI
	IOHwXDhLfmByHQBUUecDH8A==
X-Received: from plri16.prod.google.com ([2002:a17:903:32d0:b0:2ed:de1d:fc13])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:e845:b0:2ed:379:159f with SMTP id d9443c01a7336-2f03f0fcd59mr355256815ad.20.1796137696969;
 Tue, 01 Dec 2026 07:08:16 -0800 (PST)
Date: Tue,  1 Dec 2026 15:07:53 +0000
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
Message-ID: <20261201150801.2239894-12-jthoughton@google.com>
Subject: [PATCH v4 11/18] arm64: Support hugetlb vmemmap optimization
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

Because HVO support is only known after the vmemmap has been populated,
disable the section-based vmemmap optimization in vmemmap_populate(), as
LoongArch and powerpc do. Boot-time HugeTLB folios are then optimized
when they are gathered.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/Kconfig               | 1 +
 arch/arm64/include/asm/pgtable.h | 6 ++++++
 arch/arm64/mm/mmu.c              | 9 +++++++++
 3 files changed, 16 insertions(+)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 4cce60c2de66..b13618f0ace5 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -95,6 +95,7 @@ config ARM64
 	select ARCH_WANT_FRAME_POINTERS
 	select ARCH_WANT_HUGE_PMD_SHARE if ARM64_4K_PAGES || (ARM64_16K_PAGES && !ARM64_VA_BITS_36)
 	select ARCH_WANT_LD_ORPHAN_WARN
+	select ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP if ARM64_HW_AFDBM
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
2.56.1.839.g22a8290db9-goog

