Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873101;
	b=hMOM8OwlNEpbYXkjOh5IyQZ9q7zuXwFoeYOYmBf3KOc0CMsinoYId2OCSI0oMZVTZ11s
	 mIFSbo1risfiZtAp42nz9clH2vgUB6ZZ/ZZUO1g4iGFGCkttv15/fTZPs5wiv11A3tcVg
	 pcs9ZZHcL4HKKYOievrt81lwEw07CmbAkHusPvhnTL2BXx0xpX0o7WSUPDEdJqzyxNxG3
	 a+Nin+OC0nMSew4hZOFe3rHLcqYHKIUBgxLNeGlg5gdKBZ8OSxSolbeE0LiUOf0RerZSe
	 j0SeYoCALbTh7Ic2vMk6BTo4B3Kn0O4bPaICFivOORU1BXWUSIjGqrQbwEjuhzDjy+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
	b=00XjDZCrqYXW0s9Dsuz+o4yLQlL1HVuTHuiotEUPmavCsTwjBz4Z5jacIf6mIygorXyi
	 dO6sxeZr7lMfcpfQkK84AHVE0uWHQhYteFty6Znu9z9571rkXWTkEV9eHTzH6o8CBiB4w
	 8YnvhOhn3oJHKIjnyYH1Rf5bD3zAy/dzELw2aC7+mxIgNbDHk7kHRwiLt8ppJnZUJvzDH
	 OkfhbBtzIioCwsM/HBu93shFsiWzC8xjVH2rMjY+mxnkumY/H7RuExZkNfXPejcyJBr1j
	 0hmbOSNooXorbMUCI3ngL8hcLdIazPkgv5fvruMiEhB7ROiBWwVSxt3onouWvUnWzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AxdFDoMl;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E60606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9E60606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AxdFDoMl
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso517852a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873100; x=1797477900; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=AxdFDoMlHyJebCtS3Lf4v1+cNseGi0+UnWinKxdI++Vf4AbIPFi6tVlU2gmWwg8Vco
         EFXWm7ZKzT/BuhK4Y5EzfxUv3fXcG+9TQj/YwOBPOhIQNxJAmyLdS/NJrCfqwYIXdT79
         OiM82dQMHKDkBYwGchSWWNfEdkVz8hIuemdKscu0deoMjny1680oTJ2QpvTXqxOVDdXH
         Jystqp//kCYR8Gtz0hhCpyDwTu0GTKwCbJfJlK3dBs/lSGwFetSKVU9Dthmck7C05pJQ
         zqrA/dVmPWKIvyLW/6nD2PRCkh+DbtdfzClZiTRY22Qq0zosJkBGmNa0nt4+EE1E51zs
         1u5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873100; x=1797477900;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/XFgX6MkbZoRAELA0WK03GKONdTWUyD+jjwf7Wr+djc=;
        b=aFWLNY/SbxLX7cTRGRlL0UhNh+gUhTSVRLxU1VwZBNDWrioW8fm72EBsYq8uMMotna
         YhjV7y+KzR095srvEZ4/rWz8dk8LARkub8XY1P0avLGZH02s5wUOUs+WlyAYJAMQzQ0r
         Mm70A6kLOtUz5wrdJN3/qMAQO3yMTqpzGwO8FgcfxMItNvhJMs0giS+3MGgi7teJF6o9
         HBJ24Zm6PnUpq2AnXqV0XnnJxs3ZyfCbfVKHvb5tyhXX6PmXdSkkVFQJ531ART5ROjsa
         3kt49BJQyZVzhwrU3h+N/+V+pMbRd/LnHWETh8ukhz9zPlRuCsIeU6yWokYApB8GaclK
         /5Fw==
X-Forwarded-Encrypted: i=1; AL+hErFzVysamWc1HCPH+gQf0EFUa/3gY2ZGL+CWy46zDE2+5OFMExVonejZsDzpbh9Ec088h6UtQUWJ4cp7wX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfdoKbVTc9tjvFGIO89c8nuTpv6JqeiuZnwF0uj6JvPFrw2/td
	2CrQkO87pso8tLvnymPFPJnlVrWt7qNso30aTeoMK2/nXeb46WFqTtwX2R0YGZ2Nh1Tb8lkWDA6
	AIsxRHx6RJCvD6PyHzthw4w==
X-Received: from pjbpm14.prod.google.com ([2002:a17:90b:3c4e:b0:3b4:2165:2e77])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4fca:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b89cffaf09mr799522a91.31.1796873099985;
 Wed, 09 Dec 2026 19:24:59 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:22 +0000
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
Message-ID: <20261210032427.1373164-15-jthoughton@google.com>
Subject: [RFC PATCH v5 14/18] hugetlb_vmemmap: Use vmemmap_update_pmd for
 replacing in-use PMDs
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

This routine is to be used for updating in-use, leaf-level PMDs in the
vmemmap without introducing a window where vmemmap accesses might fault.

Because vmemmap_update_pmd() can fail, the split_page() call needs
to be moved to after the PMD update. Because both split_page() and the
PMD update are done under the page table lock, this rearrangement is
safe.

Only leaf-level PMD to non-leaf PMD (mapping the same physical pages) is
the only transition that needs to be supported.

Collapsing a non-leaf PMD to a leaf-level PMD is not used by HVO, so
vmemmap_update_pmd() need not support it.

This patch allows arm64's implementation to replaced with one that does
not require BBML3.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 arch/arm64/include/asm/pgalloc.h |  9 +++++++++
 include/linux/pgalloc.h          | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c             | 21 ++++++++++++++-------
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/include/asm/pgalloc.h b/arch/arm64/include/asm/pgalloc.h
index 1b4509d3382c..421e07545cfd 100644
--- a/arch/arm64/include/asm/pgalloc.h
+++ b/arch/arm64/include/asm/pgalloc.h
@@ -121,4 +121,13 @@ pmd_populate(struct mm_struct *mm, pmd_t *pmdp, pgtable_t ptep)
 		       PMD_TYPE_TABLE | PMD_TABLE_AF | PMD_TABLE_PXN);
 }
 
+#define vmemmap_update_pmd vmemmap_update_pmd
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	/* BBLM3 is required. Its presence has been checked. */
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+
 #endif
diff --git a/include/linux/pgalloc.h b/include/linux/pgalloc.h
index 9174fa59bbc5..eb71141af306 100644
--- a/include/linux/pgalloc.h
+++ b/include/linux/pgalloc.h
@@ -26,4 +26,31 @@
 			arch_sync_kernel_mappings(addr, addr);		\
 	} while (0)
 
+#if defined(CONFIG_MMU) && !defined(vmemmap_update_pmd)
+/*
+ * vmemmap_update_pmd - Populate a PMD that is in use by the vmemmap.
+ * @addr: Base address of the remapped PMD.
+ * @pmdp: Page table pointer to be overwritten.
+ * @pgtable: Pointer to the page table that the new PMD will point to.
+ *
+ * This function is only to be used to update PMDs that map the vmemmap to
+ * point to a page of already-populated PTEs that map the same pages.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address range.
+ * Architectures on which pmd_populate_kernel() does not guarantee this must
+ * override this function. It is called with init_mm.page_table_lock held,
+ * so it must not sleep.
+ *
+ * Return: 0 on success, or a negative error code if the PMD could not be
+ * updated, in which case it must be left unchanged.
+ */
+static inline int vmemmap_update_pmd(unsigned long addr, pmd_t *pmdp,
+				     pte_t *pgtable)
+{
+	pmd_populate_kernel(&init_mm, pmdp, pgtable);
+	return 0;
+}
+#endif
+
 #endif /* _LINUX_PGALLOC_H */
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 5033dc23cada..9d91d1717a87 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -82,6 +82,7 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 			     struct vmemmap_remap_walk *walk)
 {
 	pmd_t __pmd;
+	int ret;
 	int i;
 	unsigned long addr = start;
 	pte_t *pgtable;
@@ -101,8 +102,15 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		set_pte_at(&init_mm, addr, pte, entry);
 	}
 
+	ret = 0;
 	spin_lock(&init_mm.page_table_lock);
 	if (likely(pmd_leaf(*pmd))) {
+		/* Make pte visible before pmd. See comment in pmd_install(). */
+		smp_wmb();
+		ret = vmemmap_update_pmd(start, pmd, pgtable);
+		if (ret)
+			goto free;
+
 		/*
 		 * Higher order allocations from buddy allocator must be able to
 		 * be treated as independent small pages (as they can be freed
@@ -111,9 +119,6 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		if (!PageReserved(head))
 			split_page(head, get_order(PMD_SIZE));
 
-		/* Make pte visible before pmd. See comment in pmd_install(). */
-		smp_wmb();
-		pmd_populate_kernel(&init_mm, pmd, pgtable);
 		/*
 		 * Modern MMUs allow overlapping TLB entries with different mapping
 		 * granularities only if they map the same physical address. So
@@ -121,12 +126,14 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 		 */
 		if (walk->remap_pte || !(walk->flags & VMEMMAP_DEFER_TLB_FLUSH))
 			flush_tlb_kernel_range(start, start + PMD_SIZE);
-	} else {
-		pte_free_kernel(&init_mm, pgtable);
+		goto out;
 	}
-	spin_unlock(&init_mm.page_table_lock);
 
-	return 0;
+free:
+	pte_free_kernel(&init_mm, pgtable);
+out:
+	spin_unlock(&init_mm.page_table_lock);
+	return ret;
 }
 
 static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
-- 
2.56.1.987.g2ec0ab4260-goog

