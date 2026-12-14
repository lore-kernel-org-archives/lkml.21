Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266558;
	b=tlQ5mWd4JQimlbsKdnpvj+Hkw9xeWz3dSpHw1gub/Y0VbplzPqW8PjQn47rTOcirx2IA
	 ZJFEGj64Altf9xP3ecIUZYXYF0ZLUrPTyXBP66WeiPNL2RMwZsPEaLQXFuMe8S9nKIUaY
	 MvrLAyHplPmb4saM0HDwfWuj6Pxsv5qREalR5hyweUHGxw8TlVQhaSMmMouiN623gI1DF
	 /HNLhG98DGBHFFW1CWnincM7Jc2w55CID15ImdTYp43GFNmD1iQKXGRXV13F0FRWMrOIo
	 9psXxWINPK6+STunKbeB+r1sGKJTexBBWPkuGFSz0k19kFFsvH6ilW67dwdmm6KgGrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266558;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dx5aiF+TIeVa6+J9UJG+Pq1ncctzeFxtrcUBKqzl9Is=;
	b=3+fgExafLnQlTqBoZdDCTuDwA3w2869lh/DmnTmgzM576Gj0v8lPhrAs7F1VWcLE39ui
	 6sCRw2+qvhaZ+9rzshtOhcvnDaXQ3sNldMjTADi0NI8U9pYwlYBxjPratzr1j0LmXB9Rh
	 Fy1YaFJFNPErLozsncZqaAJZA3eEufkbj4vEtZWiYHNKc9OjBOGefB2d8OtR3KZahpqsQ
	 +HeJ690PZVBREs9NUptKNjE01WGIT14mr84NANP69A8wPZNyoPIuIXRIXYnd5Pe3NciZp
	 GnuRVLETuKW8E9NKbasnJQd0W7Ca8H2TeNQCOVaBkyDaAVEqOFoC/DjBhRpLbQVz9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTNktwTn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3B4560A2626
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B4560A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VTNktwTn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 89D791476;
	Mon, 14 Dec 2026 08:42:34 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CABB63F628;
	Mon, 14 Dec 2026 08:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266557; bh=P1JzoxDij49od3mcno/rfPHtPEP30gL0+Cfjq8cIzVU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VTNktwTnXiXnF3SkEWZolOJcKE13kG7pgdJCehKsGglaQv32VCck6rcJA8agHOKlw
	 SVphO5RgmkxDv2DtiVLZwY97O9G5/NG0dNeEjEultUE+O0vZY12cWyHy4nu/wtSSII
	 S+ohL91h6TMhftsFXuxRwwEQZ3QsLW1AfukYrOyw=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 09/14] mm: Track pending mmu_gather flushes per-VMA for break-before-make
Date: Mon, 14 Dec 2026 16:41:49 +0000
Message-ID: <20261214164156.176202-10-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214164156.176202-1-ryan.roberts@arm.com>
References: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On arm64, installing a present entry can require a TLB flush to satisfy
break-before-make. The range check uses the mm-wide pending count, so a
gather operating on one VMA can trigger an unnecessary flush when a
fault installs an entry in another.

Track pending mmu_gather flushes per-VMA and use that count for the BBM
range check. Enable this on architectures that require BBM and which
flush at VMA boundaries, where the count can be dropped after the flush.

The extra 4 byte atomic_t variable is added to the end of 'struct
vm_area_struct', which was previously padding (for defconfig at least),
so the struct's size does not grow.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
---
 arch/Kconfig                      |  3 +++
 include/asm-generic/tlb.h         | 25 +++++++++++++++++++++++++
 include/linux/mm_inline.h         | 12 +++++++++++-
 include/linux/mm_types.h          |  3 +++
 mm/mmu_gather.c                   | 11 +++++++++++
 mm/vma_exec.c                     |  2 +-
 mm/vma_init.c                     |  3 +++
 tools/testing/vma/include/stubs.h |  4 ++++
 8 files changed, 61 insertions(+), 2 deletions(-)

diff --git a/arch/Kconfig b/arch/Kconfig
index d06e2e264a05..003b143263d2 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -539,6 +539,9 @@ config MMU_GATHER_NO_FLUSH_CACHE
 config MMU_GATHER_MERGE_VMAS
 	bool
 
+config VMA_TLB_FLUSH_PENDING
+	def_bool ARCH_NEEDS_TLB_FLUSH_FOR_BBM && !MMU_GATHER_MERGE_VMAS
+
 config MMU_GATHER_NO_GATHER
 	bool
 
diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index 8adcb60f4b37..b1dfc045fa80 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -338,6 +338,10 @@ struct mmu_gather {
 	unsigned int page_size;
 #endif
 #endif
+
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	struct vm_area_struct	*vma;
+#endif
 };
 
 void tlb_flush_mmu(struct mmu_gather *tlb);
@@ -503,6 +507,25 @@ static inline unsigned long tlb_get_unmap_size(struct mmu_gather *tlb)
 	return 1UL << tlb_get_unmap_shift(tlb);
 }
 
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+static inline void tlb_track_vma(struct mmu_gather *tlb, struct vm_area_struct *vma)
+{
+	WARN_ON(tlb->vma);
+	tlb->vma = vma;
+	atomic_inc(&vma->tlb_flush_pending);
+}
+
+static inline void tlb_untrack_vma(struct mmu_gather *tlb, struct vm_area_struct *vma)
+{
+	WARN_ON(tlb->vma != vma);
+	tlb->vma = NULL;
+	atomic_dec(&vma->tlb_flush_pending);
+}
+#else
+static inline void tlb_track_vma(struct mmu_gather *tlb, struct vm_area_struct *vma) {}
+static inline void tlb_untrack_vma(struct mmu_gather *tlb, struct vm_area_struct *vma) {}
+#endif
+
 /*
  * In the case of tlb vma handling, we can optimise these away in the
  * case where we're doing a full MM flush.  When we're doing a munmap,
@@ -513,6 +536,7 @@ static inline void tlb_start_vma(struct mmu_gather *tlb, struct vm_area_struct *
 	if (tlb->fullmm)
 		return;
 
+	tlb_track_vma(tlb, vma);
 	tlb_update_vma_flags(tlb, vma);
 #ifndef CONFIG_MMU_GATHER_NO_FLUSH_CACHE
 	flush_cache_range(vma, vma->vm_start, vma->vm_end);
@@ -531,6 +555,7 @@ static inline void tlb_end_vma(struct mmu_gather *tlb, struct vm_area_struct *vm
 	 * this.
 	 */
 	tlb_flush_mmu_tlbonly(tlb);
+	tlb_untrack_vma(tlb, vma);
 }
 
 static inline void tlb_free_vmas(struct mmu_gather *tlb)
diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
index 89b54b880f20..ebdf8c12c1c4 100644
--- a/include/linux/mm_inline.h
+++ b/include/linux/mm_inline.h
@@ -813,6 +813,16 @@ static inline bool mm_tlb_flush_pending(const struct mm_struct *mm)
 	return atomic_read(&mm->tlb_flush_pending);
 }
 
+/* As with mm_tlb_flush_pending(), query after taking the relevant PTL. */
+static inline bool vma_tlb_flush_pending(const struct vm_area_struct *vma)
+{
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	return atomic_read(&vma->tlb_flush_pending);
+#else
+	return mm_tlb_flush_pending(vma->vm_mm);
+#endif
+}
+
 static inline bool mm_tlb_flush_nested(const struct mm_struct *mm)
 {
 	/*
@@ -866,7 +876,7 @@ static inline void sync_tlb_flush_for_bbm_range(struct vm_area_struct *vma,
 						unsigned long start, unsigned long size)
 {
 #ifdef CONFIG_ARCH_NEEDS_TLB_FLUSH_FOR_BBM
-	if (unlikely(mm_tlb_flush_pending(vma->vm_mm)))
+	if (unlikely(vma_tlb_flush_pending(vma)))
 		flush_tlb_range(vma, start, start + size);
 #endif
 }
diff --git a/include/linux/mm_types.h b/include/linux/mm_types.h
index 2db9b6b6bf1d..45e37d6c2f07 100644
--- a/include/linux/mm_types.h
+++ b/include/linux/mm_types.h
@@ -1113,6 +1113,9 @@ struct vm_area_struct {
 #ifdef __HAVE_PFNMAP_TRACKING
 	struct pfnmap_track_ctx *pfnmap_track_ctx;
 #endif
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	atomic_t tlb_flush_pending;
+#endif
 } __randomize_layout;
 
 /* Clears all bits in the VMA flags bitmap, non-atomically. */
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index e4f57cba833b..a63b01f24438 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -439,6 +439,10 @@ static void __tlb_gather_mmu(struct mmu_gather *tlb, struct mm_struct *mm,
 	tlb->fully_unshared_tables = 0;
 	__tlb_reset_range(tlb);
 	inc_tlb_flush_pending(tlb->mm);
+
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	tlb->vma = NULL;
+#endif
 }
 
 /**
@@ -489,6 +493,7 @@ void tlb_gather_mmu_fullmm(struct mmu_gather *tlb, struct mm_struct *mm)
 void tlb_gather_mmu_vma(struct mmu_gather *tlb, struct vm_area_struct *vma)
 {
 	tlb_gather_mmu(tlb, vma->vm_mm);
+	tlb_track_vma(tlb, vma);
 	tlb_update_vma_flags(tlb, vma);
 	if (vma_is_hugetlb(vma))
 		/* All entries have the same size. */
@@ -541,5 +546,11 @@ void tlb_finish_mmu(struct mmu_gather *tlb)
 #ifndef CONFIG_MMU_GATHER_NO_GATHER
 	tlb_batch_list_free(tlb);
 #endif
+
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	if (tlb->vma)
+		tlb_untrack_vma(tlb, tlb->vma);
+#endif
+
 	dec_tlb_flush_pending(tlb->mm);
 }
diff --git a/mm/vma_exec.c b/mm/vma_exec.c
index 1ae5ee2b1ea6..b97f021f8c00 100644
--- a/mm/vma_exec.c
+++ b/mm/vma_exec.c
@@ -74,7 +74,7 @@ int relocate_vma_down(struct vm_area_struct *vma, unsigned long shift)
 		goto err_unacct;
 	}
 
-	tlb_gather_mmu(&tlb, mm);
+	tlb_gather_mmu_vma(&tlb, vma);
 	next = vma_next(&vmi);
 	if (new_end > old_start) {
 		/*
diff --git a/mm/vma_init.c b/mm/vma_init.c
index d661f229a734..d43db68507ef 100644
--- a/mm/vma_init.c
+++ b/mm/vma_init.c
@@ -80,6 +80,9 @@ static void vm_area_init_from(const struct vm_area_struct *src,
 #ifdef __HAVE_PFNMAP_TRACKING
 	dest->pfnmap_track_ctx = NULL;
 #endif
+#ifdef CONFIG_VMA_TLB_FLUSH_PENDING
+	atomic_set(&dest->tlb_flush_pending, 0);
+#endif
 }
 
 #ifdef __HAVE_PFNMAP_TRACKING
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index 59c124bc3451..b552a426702c 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -419,6 +419,10 @@ static inline void tlb_gather_mmu(struct mmu_gather *tlb, struct mm_struct *mm)
 {
 }
 
+static inline void tlb_gather_mmu_vma(struct mmu_gather *tlb, struct vm_area_struct *vma)
+{
+}
+
 static inline void update_hiwater_rss(struct mm_struct *mm)
 {
 }
-- 
2.43.0

