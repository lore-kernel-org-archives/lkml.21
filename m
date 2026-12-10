Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873082;
	b=njPksIl5dYje9OZv//kudh0Dk//XY5pTWObU5haGcBkLDjLDJE0PPKcS2FZ/lZaMqO0n
	 eBPbdJFU15MQxkWpX1UBq7h8seSZEbqqava6sceUFmJO1bInLOo8VpcUJNhpP/dbCWsu9
	 2fsRvNUhMB5TljAqhMvmHm7KumXCzNrFieJKNwyx4YIw2/mOVTc7IBc22Jp+O4e60kxA5
	 idcVEceWLyA5oAKkA2SZRxDNPgnLutjRFxuoPBe3N1LWdsL3/P2rVIKDNIjDgxkVgeboq
	 MBUOprwKTYbViaAXiBX195yv5/CkPuSPW+SfMMjzu2uRxG0qkG8d1BEIYAb6XxJPtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
	b=kQfR/6FycEI64sB2mfz0PVdDmE86yp7jUgEkyL1Zpgz3UxLDA2tiIZf5nFW5BpAyrCsv
	 1n3xlBcJBg6XTwaeIePXeJbPuIfbWb5rc69szBEIqwQvuLVtRHjb53UYgq0Y8rycmQZIU
	 ntSsI2vab8xx4jYKcyAJ1iq4dym4+z9tAy9eD7HL9A0mH/TJ8qWKJHwVf1YmLJ9iRc10o
	 gSL35kQwcpqBrR1xU4koIQpIKLNTl5NzN4Ci9tO6l4XFsUPAXbO3asuFs3YvJWKTJCHez
	 Tp2oshS03HmhqxgwhUO6FIlFgXHclZqhgpdFT2xKN5JXbGaJYSeGKOw09DXbw1G/EHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anITevqZ;
	arc=none smtp.remote-ip=209.85.215.200
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7310F606A680
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7310F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anITevqZ
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce14038fce3so1085208a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873082; x=1797477882; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=anITevqZAcvxRc3qLfxgIObts+VgasNAfdIV/o/+7sFhr1kFh4ObtBOpMNW56Xonv2
         HxONLg1dWJV80yNH+Ooat/EjPE8chxo2EfDTfLdNe+IiTcTTPZ5rGyNFktw/zYA66TIU
         7jLNN36DkRMs/8z/XOLfHtiUG5/VEbgyXNl9RG/KkiYrOZKV5OIM7osNULUzIbRGZJRX
         0I5rxThLoP1FT7medyvIxEtd15V/PKFVr0n8K/qqPCK6mLzpc8uBGQDLz9fISfjftkAv
         Vpqks+ka5sJ0Oq5QN2WuPGZWV32qgHk1ibPtnRj5mPvoMrXWQNy5BBapB2/2bjA7jpMQ
         U80Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873082; x=1797477882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5Q0BYJIGi61instXsndvG0gAzNTkIedTxyYJI5pJ/g=;
        b=wbgFOsfZQCxXrTCzAptb+U/e+8vG/CZQFmkp+Wctx49KJ3dQmwKd/8bRwBHJMxtYAn
         Wb/6hZVNVSQr+4WwAaf+SfqzOCtJTRZ5Vh8XjGscjTUaewd6xBs/GNCK487Q5m8LzWAA
         JgzWk6gA6yNJrcyCPLDzgdujWAY4OvmyRdtF40DOM01Tepni6fqOBloBPc122swWDE4U
         UJ8RKPDwaMRbJ/zOdzLRg3STbPwNtPy9g+WpmgFKI1YU02u6kARL8ALUFeRcClYAIQz0
         ZEbeWtYIqtjZ3IulS5sstP3zxDO6LhbK4BJgSEH7+jvkU+iNcCES4ZnswzPgca0MZ28T
         AWjw==
X-Forwarded-Encrypted: i=1; AL+hErHOnYpOBNye8OAT/2KwIeqXO713tjUROGS36/lxyXbXwpHUt+FYTkmtnPWprs4sknXiML2DuuTSXVopsP0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HtvBh1X/5HaDsYzmzgcX40HC5VaiZ6jd3lYctoc2l+1yasKBG
	83fE6vaHuEUCyLebFzQqJx4XxkSdFEqgf+I1sKoJTNrjRqpywyt43x5tkvHjq4YMLDOaYuxWQ8x
	ThOPTVkniHq79vsqtX1eQpw==
X-Received: from pgbx13-n1.prod.google.com ([2002:a05:6a02:63cd:10b0:ce1:50cd:1de2])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:3d8c:b0:3e2:8f4:ce69 with SMTP id adf61e73a8af0-41c56ca502bmr4404234637.5.1796873081703;
 Wed, 09 Dec 2026 19:24:41 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:12 +0000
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
Message-ID: <20261210032427.1373164-5-jthoughton@google.com>
Subject: [PATCH v5 04/18] hugetlb_vmemmap: Use vmemmap_update_pte to update
 in-use PTEs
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

set_pte_at() cannot be used to replace in-use vmemmap PTEs on arm64, so
replace it with a more specific routine, vmemmap_update_pte().

vmemmap_update_pte() is used for modifying page table entries such
that there is a guarantee that no fault will be taken.

The generic implementation still uses set_pte_at(). Architectures that
cannot safely update in-use vmemmap PTEs with it must override
vmemmap_update_pte().

Signed-off-by: James Houghton <jthoughton@google.com>
---
 include/linux/pgtable.h | 27 +++++++++++++++++++++++++++
 mm/hugetlb_vmemmap.c    | 32 +++++++++++++++++++++++++++-----
 2 files changed, 54 insertions(+), 5 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index bc1353f03b08..d785dcd06a89 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -458,6 +458,33 @@ static inline void set_ptes(struct mm_struct *mm, unsigned long addr,
 #endif
 #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, 1)
 
+#ifndef vmemmap_update_pte
+/*
+ * vmemmap_update_pte - Remap PTEs used by the vmemmap.
+ * @addr: Base address of the remapped PTE.
+ * @ptep: Page table pointer to be overwritten.
+ * @pte: Page table entry to write.
+ *
+ * This function is only to be used to update PTEs that map the vmemmap. The
+ * only valid transitions supported by this function are: leaf-level
+ * (PAGE_SIZE), valid-to-valid. The pfn and prot bits may be changed.
+ *
+ * Implementations of this function must ensure that, while the update is taking
+ * place, CPUs will not fault on the remapped virtual address. Architectures on
+ * which set_pte_at() does not guarantee this must override this function.
+ * Callers flush the TLB after the update.
+ *
+ * Return: 0 on success, or a negative error code if the PTE could not be
+ * updated, in which case it must be left unchanged.
+ */
+static inline int vmemmap_update_pte(unsigned long addr, pte_t *ptep,
+				     pte_t pte)
+{
+	set_pte_at(&init_mm, addr, ptep, pte);
+	return 0;
+}
+#endif
+
 #ifndef __HAVE_ARCH_PTEP_SET_ACCESS_FLAGS
 extern int ptep_set_access_flags(struct vm_area_struct *vma,
 				 unsigned long address, pte_t *ptep,
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index ca36602cf131..a4fe5e835333 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -221,15 +221,19 @@ static int alloc_vmemmap_page_list(struct list_head *head,
 	return -ENOMEM;
 }
 
+/*
+ * Copy @src into the first page on @vmemmap_pages and return it. The page is
+ * left on the list; the caller must remove it only once it has successfully
+ * been installed in the vmemmap.
+ */
 static struct page *vmemmap_dup_page_from_list(const struct page *src,
 		struct list_head *vmemmap_pages)
 {
 	struct page *dst = list_first_entry(vmemmap_pages, struct page, lru);
 
-	list_del(&dst->lru);
 	copy_page(page_address(dst), page_address(src));
 
-	/* Ensure updates to @dst page are visible before set_pte_at(). */
+	/* Ensure updates to @dst page are visible before vmemmap_update_pte(). */
 	smp_wmb();
 
 	return dst;
@@ -251,6 +255,8 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst;
+	bool dup = false;
+	int ret;
 
 	if (likely(vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio)))) {
 		dst = folio_vmemmap_shared_tail_page(folio);
@@ -258,16 +264,27 @@ static int vmemmap_optimize_pte(pte_t *pte, unsigned long addr,
 			return -ENOMEM;
 	} else {
 		dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
+		dup = true;
 	}
 
-	list_add(&src->lru, walk->vmemmap_pages);
 	/*
 	 * Map the shared tail page writable intentionally. A lockless get that
 	 * read a non-zero refcount before the remap can still do its cmpxchg
 	 * after it. The refcount is zero, so the cmpxchg fails and leaves the
 	 * page unchanged.
 	 */
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	/*
+	 * We successfully overwrote the vmemmap PTE, so the page that was just
+	 * unmapped can be freed, and if we mapped a duplicated page, remove it
+	 * from the list so that it doesn't get freed later.
+	 */
+	if (dup)
+		list_del(&dst->lru);
+	list_add(&src->lru, walk->vmemmap_pages);
 
 	return 0;
 }
@@ -278,6 +295,7 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
 	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
+	int ret;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
@@ -294,7 +312,11 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 		return 0;
 
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	ret = vmemmap_update_pte(addr, pte, mk_pte(dst, PAGE_KERNEL));
+	if (ret)
+		return ret;
+
+	list_del(&dst->lru);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

