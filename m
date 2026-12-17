Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509909;
	b=ctpG/yCziJIX5uL0Q/X3WZAo4dnPBdaeTOA6Ea5C3NIMJs8E7EFwhtKRzJREjvi/8CVo
	 huClFEVlkbKu9gxuyyhpCRY33xTsGF4y98XZXMnBcyFlMxvJDDZz1195laZAReyyiYj8l
	 TRYqFF2FoSBZyOr86COa/3nAOBHmLN6mVm23pCI2JGIOza1Bxc8mNhZy6RjiMTDZn21jA
	 oqSMNQjeqME5IUHfV+437rK4HP3Ft+38TRj6TVRSU2XY8l5e/PnrrsQ8eG9m06uM7ih+M
	 sdjXJnAmElg2PXofQ7xHbmn2OuE5Bu6IzdU438wEapcCnr1g3XR3RVBKOeFTBR1GGiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
	b=LWxz8iSd9Sp4s5Fl4ssFe5x4IDIlrcWhN6qg0Ct5IOkFT4yH3muISZiVDVgIPT19tfIM
	 e2+2wpsmcRGefINF6jXwdElYtFeEO37oicLAbaCyXlwLEWPJhh1s5Gh1S+nqUtN3C8VNQ
	 NTybqVKVmWHRq7JdsGEjuXYIbLdAVM28+0KpQ0o9hU6qc9iJ7agxIg6D4PdvuxMlmkeyP
	 Dfv10AI0rbUARP9kGdAo55BcBfFP0EkfkRN0huiMRiGadBD2n8/R3RvI9NhW3ALDScbOg
	 yw6wK1IAsbmf+sh/vAlAYx5Olk4oJ5X+N0i16Vf76f82B5WD4t7sUalMMSbslqipYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yty1Ycmc;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF39B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF39B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yty1Ycmc
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so651891a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797509908; x=1798114708; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
        b=yty1Ycmcsl3vsT9fBFqJW/ums8d9vF4dSknHnUcnotTK4g6xLCA7vaNdCCe+1WfaZi
         b6Jj1RJNI11uBUqPYuGdBb3pR3ZA1rgk7jFrCk7IPslBHbv+GIpG6Uf++PQ825YLS9Jz
         PouART2pKCM7UX7GrPNEfvCq1xk0z0RHQXcj/uBvoQKcIOAv/6MpS272Hm9gXQS8egAZ
         JjFJi+XYowqIcleVIWUDpSSbDM5kGIvVWXeTl76WkKKAKZRmqz2sTi+VkN5Oo6eSTBsK
         xIon2RjEu9YaB4lobijq93a65ItRJaCw4yx6DHRFOviwOy18RMHHYrQiHzdpdbQdjthk
         WyqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509908; x=1798114708;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y9VAT5lJ2NBFMXCrliJk3IOj1Hb7FODqY8ftWe4f9bM=;
        b=LLBtMOeuJHF5pqt7gk3s+CxwuEjvhGR/UNO8tamcLWh8571jeTkNlI7pUXJLGMF8EM
         O0b+wqOXPFpM/P4FKwJhfcDqa3/Y4LSTn4Db05wN/UBzHKYOv6LNjAK9pS+NvnxnZN9J
         lTLpIcg9Uf0O27rcknjEDgWyFsQCilfSIhOfj9HzpCp/FqkMcxvjG58gEVM2iJAXJmLu
         uAay85t200dmoaWevKGnXRDYKMdXZL/CwbO61njvadZKKj1A4eQnVgAZ2/TS3IUbTuFU
         4NFvVpWgc+/YNCx97zC53eQOmaSLmPlW7RNUNzqI9L4WObV0CfVuSKdT7TFimbaO2Svv
         Bo4w==
X-Gm-Message-State: AB4q+uGlfqQxSrenD6GtqF5UWpNfNXzBk9/q9OcLDiHqTTloajpVAJmx
	wAPCMxBSNJPCVsP8Qr7YALWtkX5gdhZMpAB29rA+nGXGNNn5BHtbJz97WmZ3HhFNtoD6Fg==
X-Gm-Gg: AZFdTZdkY/MRnMS5pt+cOkQq2TNoQC7f3wRavnpzTlB6JNCDIAzW1md/4UgGDoijrue
	lzJD4KXBQEpcChnn27nO785tkXZ3Hpg5EUVTUL6C9JWg75MwVCIyR/z53xEU5rJuyq1M+C3R2eK
	s64dJobN1JrV8egtbSDGbqq8EPw303uPMjU1zVByiPPcg8cbpcXEhyTbHlxt4NtaiRytOuueri7
	8PxvPusVMqGmIXxJER3GLSICaCyDqRghDWtJeP1AVartLB2RbHNB77Fcc1kG5dTmhqNKGinQGNG
	7GPXCTn8x/J58WQK9RihpFOrjercYAj4cEz5w/zh+P/7To5QGnsopgGI34/fJRu3oxHXSCSaKq6
	R3MAqpjTPxqMjk05y4cvPLhfOi/Yb43d5QJFdmQgSG/lClR81tQdVIMjO9UHd+uxpqopwKmPNv5
	jUTahiS1AXo8Kv8fmvoG4GLnwAfxRo71VVPOiElbz+KTUJECNn5Gq+ZtwxzHO4HrYncIdFaIBNG
	x5fn+GOXOExvo7WKc2usev2KLqTNmPagRgAAS/h68YpMpJMC3O3tS9u+Gha1ZB4DrJ2MbBPvM69
	RSJ8zzAreTPnN0q/1fY8O3CLTqnYXL47McjXlWGAMC8=
X-Received: by 2002:a05:6a21:e08a:b0:424:f464:c4c3 with SMTP id adf61e73a8af0-429e89a6c18mr1813988637.30.1797509907606;
        Thu, 17 Dec 2026 04:18:27 -0800 (PST)
Received: from [30.26.58.38] ([119.147.10.200])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm6111913a12.1.2026.12.17.04.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:18:27 -0800 (PST)
From: Olice Zou <zoucaox@gmail.com>
X-Google-Original-From: Olice Zou <olicezou@tencent.com>
Date: Thu, 17 Dec 2026 20:17:06 +0800
Subject: [PATCH RFC 5/5] mm: thp: partial: fix some pte leaks of partial
 folio
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-partial-huge-v1-5-9a3fbb223444@tencent.com>
References: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
In-Reply-To: <20261217-partial-huge-v1-0-9a3fbb223444@tencent.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, 
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
 Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
 Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
 Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>
Cc: linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-trace-kernel@vger.kernel.org, Olice Zou <olicezou@tencent.com>
X-Mailer: b4 0.15.2

Fix pte leaks as follows:
  1. zero page leak in a racing read fault
  2. dead loop in the non-index0 pte swap fault
  3. support remap for partial pte moves

These partial pte leaks could cause a CPU dead loop in the partial page
fault.

Signed-off-by: Olice Zou <olicezou@tencent.com>
---
 mm/huge_memory.c | 25 ++++++++++++++++++++++---
 mm/memory.c      | 28 +++++++++++++++++++++++-----
 mm/mremap.c      | 11 +++++++++++
 3 files changed, 56 insertions(+), 8 deletions(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 2fffa1b471bb..fb3ebeceb877 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -5800,6 +5800,7 @@ vm_fault_t partial_meta_transfer_huge(struct vm_fault *vmf, struct folio *folio,
 		ClearPageAnonExclusive(folio_page(folio, j));
 
 	folio_clear_partial_thp(folio);
+	WARN_ON_ONCE(folio_ref_count(folio) != HPAGE_PMD_NR);
 	/* Adjust refcount: 512 PTE refs → 1 PMD ref */
 	folio_ref_sub(folio, HPAGE_PMD_NR - 1);
 
@@ -5843,7 +5844,7 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 	struct page *page;
 	pte_t entry;
 	pte_t *pte_base, *index_pte;
-	pte_t pte0;
+	pte_t pte0, cur_pte;
 	spinlock_t *ptl;
 	swp_entry_t swp_entry;
 	int index, faulted;
@@ -5890,8 +5891,26 @@ vm_fault_t partial_meta_fault(struct vm_fault *vmf, bool is_swap)
 		return is_swap ? 0 : VM_FAULT_FALLBACK;
 	}
 
-	/* Target PTE already present — nothing to do */
-	if (pte_present(ptep_get(pte_base + index))) {
+	cur_pte = ptep_get(pte_base + index);
+	if (pte_present(cur_pte)) {
+		/*
+		 * PTE present but not writable — need to fall back to
+		 * normal fault path for COW (do_wp_page) handling.
+		 * Clear partial PMD so subsequent faults go through
+		 * the normal PTE path directly.
+		 */
+		if (!pte_write(cur_pte) || (vmf->flags & FAULT_FLAG_UNSHARE)) {
+			WARN_ONCE(1, "partial_meta_fault: read-only PTE, "
+				  "flags=0x%x pte=0x%lx addr=0x%lx\n",
+				  vmf->flags,
+				  (unsigned long)pte_val(cur_pte),
+				  vmf->address);
+			pte_unmap_unlock(pte_base, ptl);
+			clear_partial_huge_pmd_lock(mm, vma, vmf->pmd,
+						    pmd_start, false);
+			return VM_FAULT_FALLBACK;
+		}
+		/* PTE already present and writable — spurious fault */
 		pte_unmap_unlock(pte_base, ptl);
 		return 0;
 	}
diff --git a/mm/memory.c b/mm/memory.c
index 094dd709bc0f..1031ba50ddcb 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5640,6 +5640,23 @@ static vm_fault_t do_anonymous_page(struct vm_fault *vmf)
 				vmf->address, &vmf->ptl);
 		if (!vmf->pte)
 			goto unlock;
+
+#ifdef CONFIG_PARTIAL_THP
+		/*
+		 * Re-check PMD partial flag under pte_lock, same as the private
+		 * page path below. create_partial_huge_pmd sets pmd_partial_thp
+		 * atomically (under pmd_lock) together with pte0, but only fills
+		 * pte0 — the other sub-page PTEs stay none. Without this check a
+		 * concurrent read fault that entered while the pmd was still
+		 * none could install a read-only zero page into a partial-THP
+		 * PTE table, which later forces a spurious partial teardown on
+		 * the first write. Bail out and let the fault be re-routed to
+		 * partial_meta_fault.
+		 */
+		if (pmd_partial_thp(*vmf->pmd))
+			goto unlock;
+#endif
+
 		if (vmf_pte_changed(vmf)) {
 			update_mmu_tlb(vma, vmf->address, vmf->pte);
 			goto unlock;
@@ -6737,14 +6754,15 @@ static vm_fault_t handle_pte_fault(struct vm_fault *vmf)
 		 */
 		vmf->pte = NULL;
 		vmf->flags &= ~FAULT_FLAG_ORIG_PTE_VALID;
-#ifdef CONFIG_PARTIAL_THP
-	} else if (pmd_partial_thp(*vmf->pmd)) {
-		if (!partial_meta_fault(vmf, false))
-			return 0;
-#endif
 	} else {
 		pmd_t dummy_pmdval;
 
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*vmf->pmd))
+			if (!partial_meta_fault(vmf, false))
+				return 0;
+#endif
+
 		/*
 		 * A regular pmd is established and it can't morph into a huge
 		 * pmd by anon khugepaged, since that takes mmap_lock in write
diff --git a/mm/mremap.c b/mm/mremap.c
index 70b7264aa6bf..fc855a470e08 100644
--- a/mm/mremap.c
+++ b/mm/mremap.c
@@ -845,6 +845,17 @@ unsigned long move_page_tables(struct pagetable_move_control *pmc)
 		if (!new_pmd)
 			break;
 again:
+#ifdef CONFIG_PARTIAL_THP
+		if (pmd_partial_thp(*old_pmd)) {
+			/*
+			 * the partial-THP huge page being demoted by an
+			 * mremap move, clear the partial pmd
+			 */
+			split_partial_thp_pmd(mm, pmc->old, old_pmd,
+					      pmc->old_addr);
+			/* Fall through: now a normal PMD of order-0 pages. */
+		} else
+#endif
 		if (pmd_is_huge(*old_pmd)) {
 			if (extent == HPAGE_PMD_SIZE &&
 			    move_pgt_entry(pmc, HPAGE_PMD, old_pmd, new_pmd))

-- 
2.34.1

