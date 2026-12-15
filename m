Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317829;
	b=tBbt3PaOUO0kshOBWDJYFhsYykQIL/bn48MI/PV91cEfJd2OmiMdYrn8QmUqvdxfJn5b
	 zyBWXjkPj/AthL4hJt7198+f+Um+CildCYVWrdzlEdAkufhN82qV0BxvWQvX7EF6eUPgj
	 ZrsNIlYLLAOXm1bvrtAbHVP4d4JaS/56leZUByd7875bx0tA07tTDoi8f8ZV0UL0mdtHO
	 dyLD1GZ9SABHDt3YnTZj2kjVVEzccZ+iSE5gt6UrgxXbgPUpYqlaSHe6UJ9MhLmB0K2gA
	 r/jJXvNlONhgzKdq75+C8dO5lP0RWfCjRmd1lRXbnw6YBDROGsUDko4alOfOYCcWbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317829;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b3NSr+cQQVG4wk2g43in8T1NEWlKrCrWI5pUOqh14gM=;
	b=PvZlFJGe7XCB+d/uVJwn1Qjoi8JJ6pXD5LtUpWYIjS7RTit+bwZEeGtBMKolEGgxTFHP
	 YuPK4v8sGovi8CM1aE5Nlq5sghmnA7GpHkjPnahfOtYxAV1okElmXjm0fzjZ/aj4pgLel
	 nJr9hHiTY2UDSmO0kyEJdyA9XJl+wPhWrZpK40cVyIo2UdrWTRFVkVfapxToiqg0OLzR1
	 PxYNMukWeWXWxCJ0yXD/47ZTVyc6/ep8egC5LC2nu9XZ8HS3zh0iL2W8b5v+AMF7sTAO4
	 naORzew2Gkd1eygyYY1Qu9LyNBEMxBBUKJycI7vkmAuann259IuN/OW/YvqUuC6lnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Gip5/maO";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3265606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3265606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gip5/maO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 93A061692;
	Mon, 14 Dec 2026 22:57:05 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7F3B63F86F;
	Mon, 14 Dec 2026 22:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317828; bh=fgryoeXxMQIqy0EA6G2N2ZK6jwwPj4nroC6kRMD3iXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Gip5/maOPCUWxWiWjLBHlS/SvEs2uzMculYBFQIDZmMFjB+lwBe/17a6u/eaY1Ipf
	 VvE0M5k+qu2nSt2yYx4DEaIghczNbg5YpnrIbATwfogmrmCP7T8udPweeM6BAaF4q3
	 cF508cWj9FLcTh/wdHxWa8Rv1g3eCfDC0x05SCLw=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing file folios
Date: Tue, 15 Dec 2026 12:26:36 +0530
Message-ID: <20261215065636.3559103-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215065636.3559103-1-linu.cherian@arm.com>
References: <20261215065636.3559103-1-linu.cherian@arm.com>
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

A file fault racing with an invalidate would normally find the
folio in page cache. But then, an overlapping invalidate could
remove the now-unmapped folio from the page cache while the
first invalidation's TLB flush is still pending. A fault can then
install a new folio before the pending TLB flush gets completed.

Commit a643a82e27ee ("mm: flush stale TLB entries before installing a CoW'ed folio")
takes care of CoW paths. Extend the pending-flush checks to
non CoW file-backed PTE and PMD installation.

Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 mm/memory.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index b0d84acd5e22..94db0d0681a1 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5857,6 +5857,13 @@ vm_fault_t do_set_pmd(struct vm_fault *vmf, struct folio *folio, struct page *pa
 	if (arch_needs_pgtable_deposit())
 		deposit_prealloc_pte(vmf);
 
+	/*
+	 * Concurrent zapping might have dropped the PTL but not flushed
+	 * the TLB yet. Flush before installing a new folio.
+	 */
+	if (mm_tlb_flush_pending(vma->vm_mm))
+		flush_tlb_range(vma, haddr, haddr + PMD_SIZE);
+
 	set_pmd_at(vma->vm_mm, haddr, vmf->pmd, entry);
 
 	update_mmu_cache_pmd(vma, haddr, vmf->pmd);
@@ -5925,6 +5932,8 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_range(vma, addr, addr + PAGE_SIZE * nr);
 		folio_add_file_rmap_ptes(folio, page, nr, vma);
 	}
 	set_ptes(vma->vm_mm, addr, vmf->pte, entry, nr);
-- 
2.43.0

