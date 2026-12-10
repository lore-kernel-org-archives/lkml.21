Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872459;
	b=fa2HQQgt7G1NgcIZRGMg7Ip97C/yTSPXeTePD3WHmk3k2csTJxA1VwJiKEG9JB8ZGvWK
	 0d2hWHW7tXFIRyWTK3nibZ7CK6zvwxqIGN5eRPo1EXD26Y78I/b3j8gDAZ2Uqf8rVzdHR
	 UWLoDlp0dVwCluH6G1oMEf+xuNTq5eWA/qXmHfQtpN+3DeF5remqM38stcIue5dvp1JvD
	 cVpaqxzRv1tUJjooJ0g5Jn2CRRz8VaxaXCKqwo8l5+ZZJV6UFDVCPxdEsfxM8moL+Eruu
	 I6TrbLlzUrFTqi1ThCTISGU1TA6nGfCLYCCWszBhrOde41CJMP9wKdtnEpB5q/7quMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
	b=IBKwYLCav50iu0vRM1pNOWTjHXbh8L9jMoDUy8a/aFDyjaAy64zYXZpS32Pp/gE6KWVq
	 jgSEgAnSK5bfsLECO/T1SsoOhL5sHVK3OMbJstAVU0aYugV/0L+lPD3CBkD436qZ+A1Dq
	 4+peQA41dhAG9AdCk8C1jd0syVpiwUPxMmyVnQ4WJRTGF0//dlTfNpy7J2F2i6EkBVD+f
	 Xl3rr0y2K34QwYqkvl9LXVgL95ASx9wOb+4J0FxbGsobIvVHlDt3CE1oVIwAYWAbVNxzu
	 90Ysp7WaC2th6B16IMNPizrd96rj16rBr52psR1NxMreTn5K/+VYYCc7tgDkPPX32Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FUcWNyO3;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B73606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B73606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=FUcWNyO3
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53639b8903bso5669381cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872458; x=1797477258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
        b=FUcWNyO3J5+4f0vA0F36OUyh6NUFwdfG2WmCAUbpcWm0M547LtwkvRcKtkxOTRrlct
         8ITKdbK+qXrO6dOEJIJ1UeNmYKyTIBovdb9rkc/FhLyXqgAQnVcit2QfwpwJ02vhCvi7
         pWafiTm8opyO5voGTpRrR9g9aXVYkEI0dbmIjQgbXEjf8CDZRcvYJ29HBeKbPLM+toeG
         SrLvRLYUgfyaPbWzTQQiGlPd4QCpW7kxtwM0pZHk5DKGHqKCqQk6X0mj0dRle4H8RtcU
         M9Cp6sRaXlx/Lx79uwL2+Aw2y8fslxBHVCG5QC6HLxyNGLPDCToUW1BTW2MS/itWXzsC
         rVIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872458; x=1797477258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlXf1iR4gPFc72oBUI7u94+1ySp3wte+ebhB67DSdOk=;
        b=qN4OC5YKOm5Nm3eR33Vkpmns7Moza0I0maed75nME/xxFjsUMj6nyJ3kqCH2JceAJZ
         LYDK85aSHPdZgQg49CDpAeMGuIJKzxonvS6r13v2hodIfC3LdBZrrfyle9Px5DNKjNbr
         almcgAKx1x/6bPXTFiK8Fh90XRDd/P32hvCeSIJ1w7b4QsHYe07OZUsRBo+SJAACn+Jl
         FMqFzzUMp9NmwuCH1RV+uYcwJrg3kKhopZuvq3XPRgaDmW+MUh2NI1ZPdG2uHp6DLPB3
         uvcoDo4Bj3ukxPlBAm3DP9bWww29ER2NHR1dAaaWoRwrz6ldM2ZwjsjbtY+RTiBPv/BH
         KOLQ==
X-Gm-Message-State: APuU4Z9JqLnK9QAuu55rGLAp9AxQ5qP0gEKfSv5H8SxAMVDR1M8Vghxf
	bcDo1XdbIhYinBPFWFoMrd01Px+y/+NjEyiPpWPKt6tLKRPBAU1j+EvEgXv063qqJ0A=
X-Gm-Gg: AZFdTZc/Zi1fKtQPM1QVSRkRyMl7m3FwAMLWL/L6K4hnMhELER6hk7paE2nKNMxMjo9
	PT0RsbnxcGeWVIcR+WtnAXI+C9WKkEALVpGZNANDIfL2/5k56M1Tz7KIUFBme+bD16cnrta0fdR
	G7GuS0ZQ6SSRm1Hw7/M9AqtyrNsaIeEpxn07wc3W03ZUbqJSNd+EBsVuVmHSdWrGDdtG6NxRQot
	fwtuvYCCRcZTjA158yE3D5A80F5q5ts3pfaRLipqyQ90kN/fd+LE2i6N1fny3bak2HFT28KJv0j
	la/5YpmtDl+16YIHx2fL94szXCJEVR+RCnN6lx53eBITZoVIIbnhvKCLelTr38y8k98MFAB9YQ4
	Y8+al72ByIZOiWZL7eKuHmtvottru9uce5NeQXfmaflYWGwbZNz9U1EHvvehAclN8GIbNXSZthn
	EUwtE95JUaZ4vn6NQ4N5bu5B3tyetjLK8tAwrM8EQhdQMfI3aE9/EDmoScfsJBCsUYhLdqjXUyE
	eIeTSyEt36jOmeEthLcq85JSqvji2sa1icuOK7oFn0NSP8fHyoJtZoKn4qKP75aA3UY550gq866
	oY+tY1DTizA5izLDtibZ8FfSNDXB4MP+qhxGvheTo4nvxxxq3swGeVIBwehIgVrK0SNthaDCVgN
	oDY0Jf8hBMW0oJ5MPb0OQHSF8RdRQ
X-Received: by 2002:a05:622a:5908:b0:55c:307e:c961 with SMTP id d75a77b69052e-55e8a87f326mr25284511cf.3.1796872457962;
        Wed, 09 Dec 2026 19:14:17 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:17 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	ljs@kernel.org,
	liam@infradead.org,
	surenb@google.com,
	vbabka@kernel.org,
	shakeel.butt@linux.dev,
	pfalcato@suse.de,
	david@kernel.org,
	jannh@google.com,
	akpm@linux-foundation.org
Subject: [PATCH v3 07/10] mm/madvise: separate PTE-batch folio processing
Date: Wed,  9 Dec 2026 22:14:00 -0500
Message-ID: <20261210031403.3567263-8-gourry@gourry.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210031403.3567263-1-gourry@gourry.net>
References: <20261210031403.3567263-1-gourry@gourry.net>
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

Each pass of the PTE loop validates the entry, batches the PTEs that
map one large folio, decides whether a partly mapped large folio must
be split, and ages or isolates the folio.

The split path also drops and retakes the PTE lock in the middle of
that sequence.

Move the per-batch work into madvise_lru_pte_batch_locked(), which
runs under the PTE lock and returns a folio that needs splitting locked
and referenced.

The folio lookup goes into madvise_lru_pte_folio() and the MADV_COLD
young-bit clearing into madvise_cold_ptes(). The loop drops the lock,
splits the folio and maps the PTE table again at the same address.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 151 +++++++++++++++++++++++++++++----------------------
 1 file changed, 86 insertions(+), 65 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index 66c69d2b020f..39279154856e 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -440,6 +440,77 @@ static int madvise_lru_split_folio(struct folio *folio)
 	return err;
 }
 
+static void madvise_cold_ptes(struct mmu_gather *tlb,
+		struct vm_area_struct *vma, pte_t *pte, unsigned long addr,
+		int nr, pte_t ptent)
+{
+	if (!pte_young(ptent))
+		return;
+
+	clear_young_dirty_ptes(vma, addr, pte, nr, CYDP_CLEAR_YOUNG);
+	tlb_remove_tlb_entries(tlb, pte, nr, addr);
+}
+
+/* Return the normal folio mapped by a present PTE, or NULL. */
+static struct folio *madvise_lru_pte_folio(struct vm_area_struct *vma,
+		unsigned long addr, pte_t ptent)
+{
+	struct folio *folio;
+
+	if (pte_none(ptent) || !pte_present(ptent))
+		return NULL;
+
+	folio = vm_normal_folio(vma, addr, ptent);
+	if (!folio || folio_is_zone_device(folio))
+		return NULL;
+	return folio;
+}
+
+/* Return a split candidate locked and referenced for use after the PTL drop. */
+static struct folio *madvise_lru_pte_batch_locked(pte_t *pte,
+		unsigned long addr, unsigned long end, struct mm_walk *walk,
+		struct list_head *folio_list, bool pageout_anon_only, int *nr)
+{
+	const struct madvise_walk_private *private = walk->private;
+	struct vm_area_struct *vma = walk->vma;
+	pte_t ptent = ptep_get(pte);
+	struct folio *folio;
+
+	*nr = 1;
+	folio = madvise_lru_pte_folio(vma, addr, ptent);
+	if (!folio)
+		return NULL;
+
+	/* Split a large folio that the range only partly maps. */
+	if (folio_test_large(folio)) {
+		*nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
+		if (*nr < folio_nr_pages(folio)) {
+			if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
+				return NULL;
+			if (!folio_trylock(folio))
+				return NULL;
+			folio_get(folio);
+			return folio;
+		}
+	}
+
+	/*
+	 * Skip non-LRU folios and folios mapped elsewhere. A large folio here
+	 * is fully mapped, so it is exclusive if its mapcount equals its page
+	 * count.
+	 */
+	if (!folio_test_lru(folio) ||
+	    folio_mapcount(folio) != folio_nr_pages(folio))
+		return NULL;
+	if (pageout_anon_only && !folio_test_anon(folio))
+		return NULL;
+
+	if (!private->pageout)
+		madvise_cold_ptes(private->tlb, vma, pte, addr, *nr, ptent);
+	madvise_lru_folio(folio, private->pageout, folio_list);
+	return NULL;
+}
+
 #ifdef CONFIG_TRANSPARENT_HUGEPAGE
 static void madvise_cold_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		pmd_t *pmd, unsigned long addr, pmd_t orig_pmd)
@@ -535,7 +606,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	bool pageout = private->pageout;
 	struct mm_struct *mm = tlb->mm;
 	struct vm_area_struct *vma = walk->vma;
-	pte_t *start_pte, *pte, ptent;
+	pte_t *start_pte, *pte;
 	spinlock_t *ptl;
 	struct folio *folio = NULL;
 	LIST_HEAD(folio_list);
@@ -559,9 +630,6 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 	flush_tlb_batched_pending(mm);
 	lazy_mmu_mode_enable();
 	for (; addr < end; pte += nr, addr += nr * PAGE_SIZE) {
-		nr = 1;
-		ptent = ptep_get(pte);
-
 		if (++batch_count == SWAP_CLUSTER_MAX) {
 			batch_count = 0;
 			if (need_resched()) {
@@ -572,69 +640,22 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
 			}
 		}
 
-		if (pte_none(ptent))
-			continue;
-
-		if (!pte_present(ptent))
+		folio = madvise_lru_pte_batch_locked(pte, addr, end, walk,
+				&folio_list, pageout_anon_only, &nr);
+		if (!folio)
 			continue;
 
-		folio = vm_normal_folio(vma, addr, ptent);
-		if (!folio || folio_is_zone_device(folio))
-			continue;
-
-		/*
-		 * If we encounter a large folio, only split it if it is not
-		 * fully mapped within the range we are operating on. Otherwise
-		 * leave it as is so that it can be swapped out whole. If we
-		 * fail to split a folio, leave it in place and advance to the
-		 * next pte in the range.
-		 */
-		if (folio_test_large(folio)) {
-			nr = madvise_folio_pte_batch(addr, end, folio, pte, &ptent);
-			if (nr < folio_nr_pages(folio)) {
-				int err;
-
-				if (madvise_lru_folio_is_filtered(folio, pageout_anon_only))
-					continue;
-				if (!folio_trylock(folio))
-					continue;
-				folio_get(folio);
-				lazy_mmu_mode_disable();
-				pte_unmap_unlock(start_pte, ptl);
-				start_pte = NULL;
-				err = madvise_lru_split_folio(folio);
-				start_pte = pte =
-					pte_offset_map_lock(mm, pmd, addr, &ptl);
-				if (!start_pte)
-					break;
-				flush_tlb_batched_pending(mm);
-				lazy_mmu_mode_enable();
-				if (!err)
-					nr = 0;
-				continue;
-			}
-		}
-
-		/*
-		 * Do not interfere with other mappings of this folio and
-		 * non-LRU folio. If we have a large folio at this point, we
-		 * know it is fully mapped so if its mapcount is the same as its
-		 * number of pages, it must be exclusive.
-		 */
-		if (!folio_test_lru(folio) ||
-		    folio_mapcount(folio) != folio_nr_pages(folio))
-			continue;
-
-		if (pageout_anon_only && !folio_test_anon(folio))
-			continue;
-
-		if (!pageout && pte_young(ptent)) {
-			clear_young_dirty_ptes(vma, addr, pte, nr,
-					       CYDP_CLEAR_YOUNG);
-			tlb_remove_tlb_entries(tlb, pte, nr, addr);
-		}
-
-		madvise_lru_folio(folio, pageout, &folio_list);
+		lazy_mmu_mode_disable();
+		pte_unmap_unlock(start_pte, ptl);
+		start_pte = NULL;
+		if (!madvise_lru_split_folio(folio))
+			nr = 0;
+		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
+		if (!start_pte)
+			break;
+		pte = start_pte;
+		flush_tlb_batched_pending(mm);
+		lazy_mmu_mode_enable();
 	}
 
 out:
-- 
2.56.1

