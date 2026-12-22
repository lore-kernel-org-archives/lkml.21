Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981432;
	b=OUJb1yGVBHaW1XfzPamS/kRUuLZi85jP0T/SUZrGMNzgK4KrAEMiV/7+FuZqipG4yMN7
	 7BgoUZPyzY7fcma5x+Dhs3OCCK0aL13zO9BBJbBNHoA9GFffcXVGkQ2YXnNnFIQw0o0GN
	 IE5bAzNqu9hiZArH9uGcIr7ADBtA2NpNY9Kq7bd8b8NzCBXqEX3m2mnpPSY6Cqzc1WiJ8
	 eQlJiyri+Vt6Y5++JjZL0r5dRZ5p7FlyoxelNzsM1GOwSurmCkzvvSFx2z/UIaiuF5hoD
	 wnNpqpXVc9sOpxQyhljAWvH3m2TFZlXfpJCOf5vS4wTQTByi7H1yL8HHTdHP6SASGcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
	b=o8E2mKWCbB/lTAJ0MNRRh8HAJI4DkyPHs+Flv1pewPLzQGLN136nLBI2hoPicFF4stv9
	 sPRsII51+ONFcXqujx5Zdyt17p2J+tjfxHGbj9C3Eu79KZAvik+Ng7CwH9DHJ9ARELDOA
	 K2H2Tebi11xzZ11v5S0kDIq1BCeQZw4wUv8wsqKwcVCFgf+r5+RaAUqvmENhR7B2Q2FgI
	 Mw7fbndMo2m/Xz9znu7n+0IkFYlqAlF//WZbXvxzDXRw4Jp07yqTKuFzX3AL2+Kw04CwX
	 izaTESzCFF1DWjUHH0HUzMePyGWc8SeJc8zdPf7sHmFPDNpIzJEc75o7dUXAP/AEKWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5q9ngeF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E240606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5q9ngeF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efdb556955so654610f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:17:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797981430; x=1798586230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
        b=r5q9ngeFrkvU1bgSqjClvdPwlNftyWKgIr4cz+G8VR3IsFVySqmKnJbCsIZPdcL50+
         rQLuDsDX8zyzTAS0ECCUOJdRgaWyadANub60EVeJCztPJoY6tqnzG0ZXsJWUfFlzbdAf
         AzyJAR5ZuMiINbW0xalAaB+hwwtnuEGKSEseK3jnfscwu9zUqjRro0t/B+ngsy90L4zx
         gJEY/CZ2fiHkgu6YYqgZBnNawDbGYfqtrDTcJI0tvAu7OHo/R6rZ1ZB4/pSxfs5AsCcP
         pn9DDV5BoOjEfE7ksPHsGynDoqp5ATlRyNDzyLy6D+DQbehSMeg70wg7UzWNAW6xtPQf
         wIgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981430; x=1798586230;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+9PfvSTPc6p02kslJNd2IyNXMUcqh9kj60jbIa6fM80=;
        b=LF3/a/DjmfxeqZe1nMb5mLQWQgnP0AraR4gnhaLPLLr5/x0z9uoQTHt0DKYIHaKF4x
         cHfCkcR/WefmOE3/E2qPJwHCl8wJU3iP023NusmIPl9ZGKbiZ5ZkFfkVJDPjX7YTznIC
         +uQ00Gqgj3Y570SEzDaVDZ++bqV+QxmsWNeRIzNN1OC13X2FhQS8ZaiF3vC0/8t/u2Cl
         eCGN6Akvvv+NvMKKnTaM5WHfrW6jFmh1n6gBzvF2jNYCjkHUlHmcBQ4nAoE6w2QCBbG9
         bi4CjCc39FaxcZihDecX0yr7yVEHLZMWudDxocl10DnOnd8zeKB7lI8wLUSO/lLJcQYX
         56oQ==
X-Forwarded-Encrypted: i=1; AL+hErHAQa8CQ7jKeDZLScXSmjU3Ha3aK7/7riQZymXzjataJwkwUygYKVQpuQ75Yu6Emm7P+bguCNZad/yO+p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrAcR21q/hOQKYr8za0ldm+afrVcSCrWBMZTfWbLzFqgq32Ot5
	wj3pBOAFj36Zjf81GpdhQ4paW0RK4okM3CJ8O3omMcubzVyTje8dHF03
X-Gm-Gg: AZFdTZfJCRoHZc7Mg3ukMjCHIx0OSAllGj3yoO4JEYkDhxgDM2z2sI7dWVIVsZi7vr9
	nNc9vU3IfkVeubsQNxS/J9azLdIvlGB19JWupZaUB5/QiBH59ZTggxtKxDp0Uh1s0tLReL9fwoA
	eBHFhpqLjOOj+BdGfKpfoyiLwm27mBErSE07Lnv04le5hFiZeG2KbBVeV3am2jKyMrwpYRGBB9u
	i8u7FSjbLxxrU2vuXxRZHiFeefLEsKmQkEBGy9dCCTc6KZXsMem2kjkJ+GzqRWajWrb+RZh1A4z
	BLc/nEn539pY07/Cy1fgU98SqM4oRsLz0UaCOk14UW1H8GHjHfkWL6ltHaYKmfiHxV4nYIUYu9t
	LXd+6aOOBvZWPUj3iWQYi2uBmAHaoSsj4zpHUcw78jOmgUXbV9VqbT8FmkSpZl8ut4v+mQW2Ar6
	F7dVIvW1JcOivHpnKo/X1q+r/KZcv2DP5LuYa5b5EFCUV5po9Mat8QkEYLJVQc7BsxLK/ExIfJX
	nMRcaodQjQ/0OOSpJb9qcEeL9/9cn1gZWVEIMNYj9WkesAGmOEK9B2c7REMSUZ0y9XCOa5RQXRw
	XudyReVvxLIjDymD0WbPIjjcCrfsygw4F6zQ766BwJLOoTbAhqnxAssfRt/Vhoa+uOMgyoGNm8n
	rxehHPdgCNqqRJERrzFkmbZ4njWau8tf//xPPE5TCp3gJzrnpIWVtvoRAbWaaENfrJsZ/Qo1oD+
	Xt5RsJ/QmRJ3PfeZyHTi15BAbBSI71ruM0itRotHcSWidGqOUanIQvNzzYugEAei0=
X-Received: by 2002:a5d:5846:0:b0:4e4:13d5:d8b6 with SMTP id ffacd0b85a97d-4f00dc045a3mr7206541f8f.28.1797981430354;
        Tue, 22 Dec 2026 15:17:10 -0800 (PST)
Received: from fedora.fritz.box (p200300c58f494d002acd6003b0229372.dip0.t-ipconnect.de. [2003:c5:8f49:4d00:2acd:6003:b022:9372])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm25865306f8f.44.2026.12.22.15.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:17:09 -0800 (PST)
From: =?UTF-8?q?Colin=20Sch=C3=A4fer?= <colinwsnm@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/memory: avoid stack protector and double pte_val() in vm_normal_page*()
Date: Wed, 23 Dec 2026 00:17:03 +0100
Message-ID: <20261222231703.319357-1-colinwsnm@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 092836fedd82 ("mm: standardize printing for pgtable entries")
refactored vm_normal_page(), vm_normal_page_pmd(), and
vm_normal_page_pud() to store the raw page table entry in a local
variable and pass its address to __vm_normal_page() for
print_bad_page_map() error reporting.

This introduced two hot-path regressions on every call across all page
table walkers (munmap, fork, mprotect, gup, smaps, etc.):

1. Taking the address of a local variable (&entry) triggers
   -fstack-protector-strong, adding a stack frame and TLS stack-canary
   setup/check to vm_normal_page*().
2. Under CONFIG_PARAVIRT_XXL (enabled by CONFIG_XEN_PV on distro
   kernels), evaluating pte_val()/pmd_val()/pud_val() up front
   duplicates the PVOP_ALT_CALLEE1 call already performed inside
   pte_pfn()/pmd_pfn()/pud_pfn(). Because GCC emits pte_val()
   out-of-line, ALT_NOT_XEN only patches its body while vm_normal_page()
   still executes two out-of-line call/return-thunk round-trips even on
   bare metal and KVM.

Avoid both by having __vm_normal_page() return ERR_PTR(-EINVAL) on
corrupted entries and deferring print_bad_page_map() to __cold noinline
per-level helpers (print_bad_pte(), print_bad_pmd(), print_bad_pud()).
Because __vm_normal_page() is static inline, ERR_PTR(-EINVAL) folds into
direct jumps to the cold error path while preserving arbitrary page
table entry widths.

Benchmarking /proc/<pid>/smaps_rollup in QEMU/KVM (-cpu host, 2 vCPUs,
AMD Ryzen 5 7600, GCC 16.2.1, CONFIG_STACKPROTECTOR_STRONG=y,
CONFIG_MITIGATION_SRSO=y, median of 40 runs):

With CONFIG_XEN_PV=y (CONFIG_PARAVIRT_XXL=y):
  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.857 ms   0.736 ms  -14.1%   0.235 -> 0.199 ms
  anon_4k_sh4_128M    0.893 ms   0.768 ms  -14.0%   0.250 -> 0.224 ms
  sparse_4k_256M_50p  0.892 ms   0.769 ms  -13.8%   0.252 -> 0.227 ms
  shmem_sh4_64M       0.453 ms   0.391 ms  -13.7%   0.128 -> 0.118 ms
  pfnmap_sh_512M      2.047 ms   1.510 ms  -26.2%   0.497 -> 0.446 ms

With CONFIG_XEN_PV=n (pure -fstack-protector-strong overhead):
  workload             before      after    delta   (mitigations=off)
  anon_4k_priv_128M   0.608 ms   0.568 ms   -6.6%   0.186 -> 0.174 ms
  anon_4k_sh4_128M    0.657 ms   0.609 ms   -7.3%   0.211 -> 0.200 ms
  sparse_4k_256M_50p  0.647 ms   0.590 ms   -8.8%   0.210 -> 0.196 ms
  shmem_sh4_64M       0.328 ms   0.297 ms   -9.5%   0.108 -> 0.098 ms
  pfnmap_sh_512M      0.945 ms   0.741 ms  -21.6%   0.324 -> 0.266 ms

mm/memory.o .text shrinks slightly (65758 -> 65724 bytes, GCC 16.2.1).

Google Antigravity (Gemini) assisted with perf/disassembly analysis,
patch drafting, changelog writing, and the QEMU/KVM benchmark harness.

Fixes: 092836fedd82 ("mm: standardize printing for pgtable entries")
Signed-off-by: Colin Schäfer <colinwsnm@gmail.com>
---
 mm/memory.c | 71 ++++++++++++++++++++++++++++++++++++++---------------
 1 file changed, 51 insertions(+), 20 deletions(-)

diff --git a/mm/memory.c b/mm/memory.c
index 124b816b066c..a9a3cf0722e0 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -641,23 +641,40 @@ static inline bool pgtable_level_has_pxx_special(enum pgtable_level level)
 	}
 }
 
-static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
-			  pte_t pte, struct page *page)
+static __cold noinline void print_bad_pte(struct vm_area_struct *vma,
+					  unsigned long addr, pte_t pte,
+					  struct page *page)
 {
 	auto entry = pte_val(pte);
 
 	print_bad_page_map(vma, addr, &entry, sizeof(entry), page, PGTABLE_LEVEL_PTE);
 }
 
+#ifdef CONFIG_PGTABLE_HAS_HUGE_LEAVES
+static __cold noinline void print_bad_pmd(struct vm_area_struct *vma,
+					  unsigned long addr, pmd_t pmd)
+{
+	auto entry = pmd_val(pmd);
+
+	print_bad_page_map(vma, addr, &entry, sizeof(entry), NULL, PGTABLE_LEVEL_PMD);
+}
+
+static __cold noinline void print_bad_pud(struct vm_area_struct *vma,
+					  unsigned long addr, pud_t pud)
+{
+	auto entry = pud_val(pud);
+
+	print_bad_page_map(vma, addr, &entry, sizeof(entry), NULL, PGTABLE_LEVEL_PUD);
+}
+#endif /* CONFIG_PGTABLE_HAS_HUGE_LEAVES */
+
 /**
  * __vm_normal_page() - Get the "struct page" associated with a page table entry.
  * @vma: The VMA mapping the page table entry.
  * @addr: The address where the page table entry is mapped.
  * @pfn: The PFN stored in the page table entry.
  * @special: Whether the page table entry is marked "special".
- * @entry: The page table entry value for error reporting purposes only.
- * @entry_size: The size of @entry.
- * @level: The page table level for error reporting purposes only.
+ * @level: The page table level.
  *
  * "Special" mappings do not wish to be associated with a "struct page" (either
  * it doesn't exist, or it exists but they don't want to touch it). In this
@@ -713,11 +730,12 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
  * order to support COWable mappings.
  *
  * Return: Returns the "struct page" if this is a "normal" mapping. Returns
- *	   NULL if this is a "special" mapping.
+ *	   NULL if this is a "special" mapping, or ERR_PTR(-EINVAL) if the
+ *	   page table entry is corrupted and the caller should report it.
  */
 static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 		unsigned long addr, unsigned long pfn, bool special,
-		const void *entry, size_t entry_size, enum pgtable_level level)
+		enum pgtable_level level)
 {
 	if (pgtable_level_has_pxx_special(level)) {
 		if (unlikely(special)) {
@@ -730,8 +748,7 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 			if (is_zero_pfn(pfn) || is_huge_zero_pfn(pfn))
 				return NULL;
 
-			print_bad_page_map(vma, addr, entry, entry_size, NULL, level);
-			return NULL;
+			return ERR_PTR(-EINVAL);
 		}
 		/*
 		 * With working pte_special()/pmd_special()..., any special page
@@ -761,8 +778,7 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 
 	if (unlikely(pfn > highest_memmap_pfn)) {
 		/* Corrupted page table entry. */
-		print_bad_page_map(vma, addr, entry, entry_size, NULL, level);
-		return NULL;
+		return ERR_PTR(-EINVAL);
 	}
 	/*
 	 * NOTE! We still have PageReserved() pages in the page tables.
@@ -787,10 +803,15 @@ static inline struct page *__vm_normal_page(struct vm_area_struct *vma,
 struct page *vm_normal_page(struct vm_area_struct *vma, unsigned long addr,
 			    pte_t pte)
 {
-	auto entry = pte_val(pte);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pte_pfn(pte), pte_special(pte),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PTE);
+	page = __vm_normal_page(vma, addr, pte_pfn(pte), pte_special(pte),
+				PGTABLE_LEVEL_PTE);
+	if (IS_ERR(page)) {
+		print_bad_pte(vma, addr, pte, NULL);
+		return NULL;
+	}
+	return page;
 }
 
 /**
@@ -831,10 +852,15 @@ struct folio *vm_normal_folio(struct vm_area_struct *vma, unsigned long addr,
 struct page *vm_normal_page_pmd(struct vm_area_struct *vma, unsigned long addr,
 				pmd_t pmd)
 {
-	auto entry = pmd_val(pmd);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pmd_pfn(pmd), pmd_special(pmd),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PMD);
+	page = __vm_normal_page(vma, addr, pmd_pfn(pmd), pmd_special(pmd),
+				PGTABLE_LEVEL_PMD);
+	if (IS_ERR(page)) {
+		print_bad_pmd(vma, addr, pmd);
+		return NULL;
+	}
+	return page;
 }
 
 /**
@@ -874,10 +900,15 @@ struct folio *vm_normal_folio_pmd(struct vm_area_struct *vma,
 struct page *vm_normal_page_pud(struct vm_area_struct *vma,
 		unsigned long addr, pud_t pud)
 {
-	auto entry = pud_val(pud);
+	struct page *page;
 
-	return __vm_normal_page(vma, addr, pud_pfn(pud), pud_special(pud),
-				&entry, sizeof(entry), PGTABLE_LEVEL_PUD);
+	page = __vm_normal_page(vma, addr, pud_pfn(pud), pud_special(pud),
+				PGTABLE_LEVEL_PUD);
+	if (IS_ERR(page)) {
+		print_bad_pud(vma, addr, pud);
+		return NULL;
+	}
+	return page;
 }
 #endif
 

base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71
-- 
2.56.1

