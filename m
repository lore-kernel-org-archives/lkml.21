Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873080;
	b=XmxPpBXuRU37vrqnW4IRUPa+evBB6iSpwmLebeM/mFpIShRAFRnTd5WVT1XU/u8RFZ96
	 m0Sow189h4ynocP/VQM0rEZExZ8pUzb8fKTgu9kDgEzHZLInogTEkeFDsK4YQg160CtJl
	 d7GXDVDmeY8Hk9C31rkrb+HsEEYVSGGVxC5kvncveBIChddPeX68h9xXyFmS84ySAnlXp
	 pf0sj2pGfyI98qRv73Bgt6jr+bQCSeVGH8dIxNjHN+6CnUJ4S4kYQCnc7nFGZHWKblN2X
	 gYYEupuFutZhO3XLBLKWMLEOXbmbUjXHCvp0nGR/f286JgDhSB6PwwKBIRE8aWDfV4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
	b=tSzSv8gaJc9f5KIzJ/ld5i4AR/jTo2zjpkEWAFpoTntpYNz0qM2755R0lYW57g/2wKdS
	 EkjQd47zDzO+eo59LRU1iyoDJXR477YOSTDGCgu5BSjDe/QzOetlBW7iSaj3yXe3t2TZV
	 +zXwQLJ3NT+HlpqfhZObmYHBUjXJpxEEIF4X3B3YzriIG1sYX3HoZa+4YzcA2Egjmyv7T
	 7UzWN8gT5bVfS+1Hnlqm5i2SsDLJHbebcnthpDw2toBw+gAKyMT0LE1cuaWcHu+TvjlLP
	 r+2QKHo6JeA2FNT6uRkbC4EcFN/XhbGNaISviH6db7nYuwWEG0E19GtsgI9jhpdiJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoJlC+w2;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB53606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB53606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoJlC+w2
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-57f0cbbac11so756155b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796873079; x=1797477879; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=JoJlC+w2WrxMci8Izl3bex9f0nlE3islMqp/f4QLQXIvcbo5z40rK/94TIwYTPw0tn
         mgRC73K/aWNa7xSp0Vofji9aJnQTvo4QtZoGuXc46TllDeLNs0xK5U2YtcaZaZaPpvDp
         JcwDYR6tT7KAW4VyXZ5joVfb5l7yP5lDe+Y5mWHl1TrNb1Q2cPXxoZdHELDh08mn8cvv
         1XxVYmn468YCLwi4MEv2CF88lDI1Tf4JvEV+6e5FKDq/qVzuwGMh9sW3LuPUymGcyafw
         GkKtPnrHOx/dVh9k+5r04bCqETzSkl62q8otetHncKldOHft1IJjwB9nWxXOvymALX4R
         iQPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796873079; x=1797477879;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lDBygUADfUf60vWtd1+bFdPtdNUug2JjH8v+N+TNBgA=;
        b=XTNvRQu7vMdyZ0vQiLVmoJUiW0ND2TLM2dZaTMkPuWuy5csOpBY+5JALHLPBpSXsk2
         c9qSQL0PORd6G6Lo/SOY3O2zu8vCx2sKErR6ZhntEANhRsDltSdccektYEgh6gGYRZMm
         6T9v5BK5IAWe2CUXSO3nIMNVtaLBr8LWjUo0zOYGIJ1v6ObCa0B72P0RY0edSCgiwaJU
         FXS2KOxrxvJy6PmzL5VHbHwC41NFtUzv4QfMYHfyMUQXMrpdyxxCt9q4JRDiuso6m0zj
         tHoQaO7LiyutTVgnctOBdoZLI8Ljhp/EEhLwjaNtVAPo9quR6HYfLTLNLj40cBw/nx2c
         8CCQ==
X-Forwarded-Encrypted: i=1; AL+hErFHne8O0B2HuMW24qHnSsRsQuwn7PKEwm5giwjL2jG1mLSoc2nZmz4FG9YlYPsfGFQojQRfExTS3zTu0Jo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JAMjYBZjS/2sK0ris27LViOgE7UBvmNUOXB7A2XQX0swS1vfz
	bxIVWAJNK8NXWEm0zZWXzeZqEZhQq5gp3M7xlDnumZKfghElylFCUTo7/5VPIVHy5ecaApQ8ocG
	8PqXN+uk/xvwbgL0Qd5Fwog==
X-Received: from jabjt8.prod.google.com ([2002:a05:6638:a088:b0:621:aeff:7855])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3187:b0:4fb:b543:dc3c with SMTP id 5614622812f47-57faabf896cmr1290219b6e.5.1796873078752;
 Wed, 09 Dec 2026 19:24:38 -0800 (PST)
Date: Thu, 10 Dec 2026 03:24:11 +0000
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
Message-ID: <20261210032427.1373164-4-jthoughton@google.com>
Subject: [PATCH v5 03/18] hugetlb_vmemmap: Leave pages partially HVOed upon
 restore failure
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

When vmemmap_optimize_folio() fails partway through, it rolls back the
PTEs it has already remapped with vmemmap_restore_range(). Right now it
is assumed that this rollback will not fail; that is, if we fail to fully
optimize a folio, it is assumed that restoring the folio's vmemmap is
guaranteed to succeed.

Although vmemmap restoration may never fail in practice, properly handle
such failure cases now. This will leave folios in a partially HVOed
state. In a follow-up patch, failure certainly becomes possible.

In the event we end up with partially-HVOed folios, make sure to:
  1. Leave the HVO page flag in place. vmemmap_optimize_folio() now
     returns VMEMMAP_REMAP_INCOMPLETE in this case.
  2. Free any replacement vmemmap pages that vmemmap_restore_folio()
     did not consume.

Because a folio may now be only partially optimized, vmemmap_restore_pte()
only restores PTEs that still map the shared tail page (as returned by
folio_vmemmap_shared_tail_page()), instead of warning about PTEs that
map anything else.

Signed-off-by: James Houghton <jthoughton@google.com>
---
 mm/hugetlb_vmemmap.c | 46 ++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 15c87c001f40..ca36602cf131 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -95,6 +95,9 @@ static int vmemmap_split_pmd(pmd_t *pmd, struct page *head, unsigned long start,
 	return 0;
 }
 
+static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
+			       struct vmemmap_remap_walk *walk);
+
 static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 			     unsigned long next, struct mm_walk *walk)
 {
@@ -133,6 +136,15 @@ static int vmemmap_pmd_entry(pmd_t *pmd, unsigned long addr,
 	if (!head || ret)
 		return ret;
 
+	/*
+	 * A leaf PMD cannot map the shared tail page, so there is nothing to
+	 * restore. This happens if a folio is only partially optimized.
+	 */
+	if (vmemmap_walk->remap_pte == vmemmap_restore_pte) {
+		walk->action = ACTION_CONTINUE;
+		return 0;
+	}
+
 	return vmemmap_split_pmd(pmd, head, addr & PMD_MASK, vmemmap_walk);
 }
 
@@ -265,12 +277,22 @@ static int vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 {
 	const struct page *page = (const struct page *)addr;
 	const struct folio *folio = page_folio(page);
-	struct page *src = pte_page(ptep_get(pte)), *dst;
+	struct page *src = pte_page(ptep_get(pte)), *dst, *tail;
 
 	if (unlikely(!vmemmap_optimizable_pfn(page_to_pfn(page), folio_order(folio))))
 		return 0;
 
-	VM_WARN_ON_ONCE(folio_vmemmap_shared_tail_page(folio) != src);
+	tail = folio_vmemmap_shared_tail_page(folio);
+	if (WARN_ON_ONCE(!tail))
+		return -EINVAL;
+
+	/*
+	 * The folio may be only partially optimized, so restore only PTEs
+	 * currently pointing at the shared tail page.
+	 */
+	if (src != tail)
+		return 0;
+
 	dst = vmemmap_dup_page_from_list(src, walk->vmemmap_pages);
 	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
 
@@ -316,6 +338,7 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
 	return vmemmap_remap_range(start, end, &walk);
 }
 
+#define VMEMMAP_REMAP_INCOMPLETE 1
 /**
  * vmemmap_optimize_folio - optimize the vmemmap backing of a folio
  * @folio:	folio whose vmemmap pages should be optimized.
@@ -331,7 +354,8 @@ static int vmemmap_pteify_folio(const struct folio *folio, unsigned long flags)
  * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is deferred,
  * the lock must remain held until the final TLB flush.
  *
- * Return: %0 on success, negative error code otherwise.
+ * Return: %0 on success, VMEMMAP_REMAP_INCOMPLETE if the folio is incompletely
+ *         optimized, negative error code otherwise.
  */
 static int vmemmap_optimize_folio(const struct folio *folio,
 		struct list_head *vmemmap_pages, unsigned long flags)
@@ -368,7 +392,8 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 		return ret;
 
 	end = start + walk.nr_walked * PAGE_SIZE;
-	vmemmap_restore_range(start, end, vmemmap_pages, 0);
+	if (vmemmap_restore_range(start, end, vmemmap_pages, 0))
+		return VMEMMAP_REMAP_INCOMPLETE;
 
 	return ret;
 }
@@ -398,7 +423,12 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return ret;
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
-	return vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+	ret = vmemmap_restore_range(start, end, &vmemmap_pages, flags);
+
+	/* Not all pages may have been consumed */
+	free_vmemmap_page_list(&vmemmap_pages);
+
+	return ret;
 }
 
 static bool vmemmap_optimize_enabled = IS_ENABLED(CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON);
@@ -498,7 +528,11 @@ static int __hugetlb_vmemmap_optimize_folio(struct folio *folio,
 	 */
 	folio_set_hugetlb_vmemmap_optimized(folio);
 	ret = vmemmap_optimize_folio(folio, vmemmap_pages, flags);
-	if (ret)
+	/*
+	 * If ret == VMEMMAP_REMAP_INCOMPLETE, the folio might be partially
+	 * HVOed. Leave the HVO page folio flag in place.
+	 */
+	if (ret < 0)
 		folio_clear_hugetlb_vmemmap_optimized(folio);
 
 	return ret;
-- 
2.56.1.987.g2ec0ab4260-goog

