Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872461;
	b=3O21lwsx8+sQ8PCkUtYoOaG3gFAe3PsdNU81e/oH2IdmIApXWWm39gfhNTX76COTwCOh
	 xoKFQhHkt3EjrWcN11Xh3f+7nx7gkY80Kpg3IWOrd7HS2VvzDr2whbONR4GixIqUDUPX3
	 EjD/lkbyHOyduop9apqXDoqWt3dy9qK9ZsYvXIVRZGI5KLPDIwPq0RMQ2OQSUnLShDENY
	 iW02dovKILd/1eXW4pqK07CoIh+wImBdglgyGbByvyDMnvnsUkq2OlmEH7pqskVF6rmPS
	 CCAfi7z+L0d2QeC5/K6fMU+kwzAOMv4AAmYR47P+QtxnLUC84JdZ+kDezCQq237nePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
	b=NrrH7zndy8ZGbruSFOY9O7TfRbOE8JTBzPj8m9YQ63bfJZzoKdbyDH+Cv+BHIjJFeedX
	 J7RL5e3naGSq2Bo5eFspRf419sBIWfcQ42K/T/Trklabyvtjh9DkVCTCo05VdUpuNRxPF
	 JBlBHY9C9K7rrsTdxkMhePJd9/+FctHFaE+wvlFIpZcpoyTnKnrqNcDY5ahNicfN/8pY6
	 eE1cc43rAfyVG+FyvgWsVCsEVE76m28ZuQc7GHGmvcmC5k76vfV7JYhkHXbIAA4vGdzsP
	 HxyLI3UgfrSb8I3rfdNOYmOkRBCmFNPTcVMBy31dHrl6mOL0gX5wzbH6/OH/OjvB1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HR+7cMcG;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70100606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70100606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=HR+7cMcG
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-53644b28706so19607481cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796872460; x=1797477260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
        b=HR+7cMcGS4gIaxEifEX8yAJdWgwWGpZFXN5GV2Oqf9bDlZj7sdz7jS8nt/g7CNgKty
         fbXWiD9dIuozY96aAthc9QdZlgmAoDKE8oMx3vMp+hicaK7kUo1XNj6xSyYY+giBGlcz
         eUxK22IAx9lPwfrb0QGeAEdoUOg0qZJtCIdzrhml2lHXoVoSbmkrt/Dko1SVPnXclCPl
         QQO0kol5zWV3vNEpqaWulNfTVE6YKGSsXrO5pkSVGVnxg9MMk8gOOa6Sb8JoU3GPKmWd
         wI07+jZ70+SQwB6Iqu2MCEnSCKbRJOksh4zaPqa4DN5JgL3fHMlh0kRdsq3IHIzX5oK0
         tVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872460; x=1797477260;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/88fyNoRb98ojVf7S38duIapmEXldr0zmyiPEPxpwgc=;
        b=yHQgWR+viVRUOEu33mUF5psGeJwveDOEL2Qll6k7rIpg05dSwX4Wxxw0GlxlkRRTfK
         3W3z56yNsPlAOf2G1dGavTYlNu6p/TAw7JozNjKic73+ApYVzLQN8gwwJCmcKVFtYMaj
         sTpvkke8n7NyjuiEAL6A8N4PU2c8tevrnTaI64y9TF4XQIND3kL2BpKWLgubKKlD8aH9
         QIrf9u/RsHp5BG8x6yH1dvyW5YWEm8keGCauJVq5waCcezfTCmuB+tkqcvTX9TSRx6sl
         sgd/p2Nr+cEh89sJ9X9PwtnMeUzzRs0hY76xVAU069eLkCun4CE7kBos2GYxDCdGDs9I
         Htug==
X-Gm-Message-State: APuU4Z/I6k19Uau4lHEHZpL/cEFVdhdPRoV7Nv5rXpb18qTPqyempZit
	/Ixzjh0Ss6emk/SuD/lc+QkiSW97OX3+oAA/7z1QPgAHMsVJy34mSf+Ix6WF19okE+M=
X-Gm-Gg: AZFdTZdPC+VLWeJIkTqcFq+sqRzUDcRXKjgpIXR8qsq2XVqVmLohAMalRqCKS7b1MH9
	NuDukWRZw3NwiXfWa1pBhG9HKC3sa9NhH4B4gMYUFircMc9A0wl9UNKqYNmnL69+Fge5IBtLxVS
	Y3cGQwJ9/oG3QnJ2yVxcbVYgWq/SG6C5h9YLbxT4+rZMvZ59WO8z6U7eefwFJcBxrdblRlsUe+R
	82cLZJyUQHUPJFMgitGXBKULCTp+3+CYe2cuF4cm7MzYCJLNhtDlLP4ji18PgzxpKTjyAVP298v
	rICU+CGk1lEyX97cyPJwgU9C8FyggKPPr0NUxCyyyBA4/JQQ6wCbb5TvCvJKtnQ/7Js1YKbGFPV
	plLzLJCJ6dfw7DkHolVFcVXdRJoaIoqXS0aJ8t7X9L+TUQthdyBWJ0LATmStGCc/5GOhHMFWE+M
	xZGTrs38dbx13G4BqThfnW9ql5BspVf0Rp4ICiJrQ05cwv8HC4Z43Vae/bP7+6dXH5sIbU8VjQW
	aPvL9bFPuuT5hzimye3N0EFbu9r4/qsNuXyxjwNdXApeXOPQ/j4GYifpGa5g+D1Q4S6tjI0+iL+
	9GCSG4E0IMd0xxslW4OYveDoJi66P4bFQYPffEkPPoXsIOgTKCu5KvZG6zj02VDp0+IEFToWJ0D
	6DqZsq6QN1whas05UPwz+d0DyBofL
X-Received: by 2002:a05:622a:5448:b0:537:f05d:6ae9 with SMTP id d75a77b69052e-55e7da31b6bmr72374561cf.13.1796872460319;
        Wed, 09 Dec 2026 19:14:20 -0800 (PST)
Received: from gourry-fedora-PF4VCD3F.home.arpa (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45c701sm36947781cf.17.2026.12.09.19.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:14:20 -0800 (PST)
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
Subject: [PATCH v3 09/10] mm/madvise: make cold and pageout PTE lock ownership explicit
Date: Wed,  9 Dec 2026 22:14:02 -0500
Message-ID: <20261210031403.3567263-10-gourry@gourry.net>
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

madvise_lru_pmd_entry() maps and unmaps the PTE table through a
restart label and an out label, so finding where the PTE lock is
held means following every goto.

Move the PTE path into madvise_lru_pte_range(), whose loop takes
the lock at the top of each pass and drops it before splitting or
rescheduling.

madvise_lru_pmd_entry() now only checks for a fatal signal, computes
the anon-only filter and dispatches to the huge-PMD or PTE path.

No functional change intended.

Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/madvise.c | 91 +++++++++++++++++++++++++---------------------------
 1 file changed, 44 insertions(+), 47 deletions(-)

diff --git a/mm/madvise.c b/mm/madvise.c
index f79c2015a49a..27e2ab72b312 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -625,64 +625,61 @@ static struct folio *madvise_lru_pte_range_locked(pte_t *pte,
 	return NULL;
 }
 
-static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
-		unsigned long end, struct mm_walk *walk)
+static void madvise_lru_pte_range(pmd_t *pmd, unsigned long addr,
+		unsigned long end, struct mm_walk *walk,
+		bool pageout_anon_only)
 {
-	struct madvise_walk_private *private = walk->private;
-	struct mmu_gather *tlb = private->tlb;
-	bool pageout = private->pageout;
-	struct mm_struct *mm = tlb->mm;
-	struct vm_area_struct *vma = walk->vma;
-	pte_t *start_pte, *pte;
-	spinlock_t *ptl;
-	struct folio *folio = NULL;
+	const struct madvise_walk_private *private = walk->private;
+	struct mm_struct *mm = private->tlb->mm;
 	LIST_HEAD(folio_list);
 	unsigned int batch_count = 0;
-	bool pageout_anon_only;
+	struct folio *folio;
+	pte_t *start_pte;
+	spinlock_t *ptl;
 	int nr;
 
-	if (fatal_signal_pending(current))
-		return -EINTR;
-	pageout_anon_only = pageout && !vma_is_anonymous(vma) &&
-			    !can_do_file_pageout(vma);
-
-	if (pmd_trans_huge(*pmd) &&
-	    madvise_lru_huge_pmd(pmd, addr, end, walk, pageout_anon_only))
-		return 0;
-	tlb_change_page_size(tlb, PAGE_SIZE);
-restart:
-	start_pte = pte = pte_offset_map_lock(vma->vm_mm, pmd, addr, &ptl);
-	if (!start_pte)
-		goto out;
-	flush_tlb_batched_pending(mm);
-	lazy_mmu_mode_enable();
-	folio = madvise_lru_pte_range_locked(pte, &addr, end, walk,
-			&folio_list, pageout_anon_only, &nr, &batch_count);
-	if (!folio && addr < end) {
+	tlb_change_page_size(private->tlb, PAGE_SIZE);
+	while (addr < end) {
+		start_pte = pte_offset_map_lock(mm, pmd, addr, &ptl);
+		if (!start_pte)
+			break;
+		flush_tlb_batched_pending(mm);
+		lazy_mmu_mode_enable();
+		folio = madvise_lru_pte_range_locked(start_pte, &addr, end,
+				walk, &folio_list, pageout_anon_only, &nr,
+				&batch_count);
 		lazy_mmu_mode_disable();
 		pte_unmap_unlock(start_pte, ptl);
-		cond_resched();
-		goto restart;
-	}
-	if (!folio)
-		goto out;
-
-	lazy_mmu_mode_disable();
-	pte_unmap_unlock(start_pte, ptl);
-	start_pte = NULL;
-	if (!madvise_lru_split_folio(folio))
-		nr = 0;
-	addr += nr * PAGE_SIZE;
-	goto restart;
 
-out:
-	if (start_pte) {
-		lazy_mmu_mode_disable();
-		pte_unmap_unlock(start_pte, ptl);
+		if (folio) {
+			if (!madvise_lru_split_folio(folio))
+				nr = 0;
+			addr += nr * PAGE_SIZE;
+		} else if (addr < end) {
+			cond_resched();
+		}
 	}
-	if (pageout)
+	if (private->pageout)
 		reclaim_pages(&folio_list);
 	cond_resched();
+}
+
+static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
+		unsigned long next, struct mm_walk *walk)
+{
+	const struct madvise_walk_private *private = walk->private;
+	struct vm_area_struct *vma = walk->vma;
+	bool pageout_anon_only;
+
+	if (fatal_signal_pending(current))
+		return -EINTR;
+	pageout_anon_only = private->pageout && !vma_is_anonymous(vma) &&
+			    !can_do_file_pageout(vma);
+
+	if (pmd_trans_huge(*pmd) &&
+	    madvise_lru_huge_pmd(pmd, addr, next, walk, pageout_anon_only))
+		return 0;
+	madvise_lru_pte_range(pmd, addr, next, walk, pageout_anon_only);
 
 	return 0;
 }
-- 
2.56.1

