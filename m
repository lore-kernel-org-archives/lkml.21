Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536781;
	b=wYhY5txlomdCkw1Ac3OOoo5hIC5bjCAVZH0T87ccukScFdEmxptoQMDb80fWV4e+24dZ
	 tx/MfZO8Q88vmZlGR21nfBjxpa8ApOPfcuPv7sIid5Z5uck/Cq8LPRUftj01dQ9GzN86m
	 9qy6v4EF9MRFif93x3+hvjP5VIhXNod40HmBEgEJ9E+V9QuV92Z60/+gJ5OR46EwppHTo
	 KMX6+9sMlAQSMMUBSt2h9rgEmXyXcPNu+nDeMJ8xZ4J/+PTSam6jKLEhdSwOn2HxwPEe/
	 q6JNEG0j+nqhAt68LBT308kXG5vNQ3XtXL1rzGT+0t+5/fqWjAOvuu1ZVqyF1sYC+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536781;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zzeGdfhireM5bqWjKuGZ2cjcKcRFXKkNtAzlqMJVndM=;
	b=L7fQP+4KeAzcjsXZC4INE6sbSfpt2wcDEt2GX3TZSgzhxpIIKd9iAA5amu/UMCA2/FhS
	 B2zFXj+KeSu+41rtLsIDoIiN0sZASdm2y0ni9J9uya1VpgU4f7KbJpSIiERH2hMMhkX/5
	 VMgBq5rfQ8ezc5hN3/yDZ9YqNDeV6+8yYbQRYBnVEE0dyMdz3B7VTemMS++PNQmoNxjhs
	 rmeBx/gMgVR5eS64KyVHi8f7bupmKJFugCAj7SW3snVsoCSemToa4jde4GGO/rSzXIvIe
	 8L4Wq8VQGdyfNgTbRb7T03kwQvDosBGtJw1wWxipR1Uw1DOTB3dHmB7TqpbTx+/cI2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=i1M9rtLQ;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B23606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B23606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=i1M9rtLQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798536777; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=zzeGdfhireM5bqWjKuGZ2cjcKcRFXKkNtAzlqMJVndM=;
	b=i1M9rtLQbk5UogPH8Kt8q9fpr4u01zHUm90Frb8Gl9MBX4b5FJzyC/a9ewM1SqOR4aN2qoIMYyTVgESZNLHtWfRYXlvstpqkhw0G4ymIJ61NiyhoREldi3y7BICif2SfPm1FwcTWI6acU3O7LZIlePwadGUfHM4GUXLRQg0h7/M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R131e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065140142;MF=fangyu.yu@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XJ28FjL_1798536774;
Received: from localhost.localdomain(mailfrom:fangyu.yu@linux.alibaba.com fp:SMTPD_---0XJ28FjL_1798536774 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 17:32:55 +0800
From: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	anup@brainfault.org
Cc: david@kernel.org,
	muchun.song@linux.dev,
	jszhang@kernel.org,
	akpm@linux-foundation.org,
	rppt@kernel.org,
	fangyu.yu@linux.alibaba.com,
	guoren@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kvm-riscv@lists.infradead.org
Subject: [RFC PATCH 2/3] riscv: mm: Mark shared linear map table pointers global
Date: Tue, 29 Dec 2026 17:32:48 +0800
Message-Id: <20261229093249.78801-3-fangyu.yu@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
References: <20261229093249.78801-1-fangyu.yu@linux.alibaba.com>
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

The linear map is shared by all address spaces and already uses
global leaves. A page walker that caches non-leaf entries by ASID
can still fetch the same table pointers after an address space
switch. Which pointer helps depends on the leaf size and which
levels the walker retains.

With CONFIG_RISCV_NONLEAF_G, set G when creating a table pointer
at any active level of the linear map. Apply the same rule when
splitting a global PUD or PMD leaf. Leave existing pointers alone.

G covers every translation below the pointer. Check both ends of
the entry against the linear map and exclude the KASAN shadow.
On Sv57 the nominal linear map extends one PGD slot into the
shadow. Also require a present global leaf and an explicit linear
map request, since EFI can use the same VA in a separate root.

Signed-off-by: Fangyu Yu (XuanTie) <fangyu.yu@linux.alibaba.com>
---
 arch/riscv/mm/init.c             | 94 +++++++++++++++++++-------------
 arch/riscv/mm/pageattr.c         | 10 +++-
 arch/riscv/mm/pgtable-internal.h | 40 ++++++++++++++
 3 files changed, 105 insertions(+), 39 deletions(-)
 create mode 100644 arch/riscv/mm/pgtable-internal.h

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 3d4b5ebd89aa..836c49d31252 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -41,6 +41,7 @@
 #include <asm/tlbflush.h>
 
 #include "../kernel/head.h"
+#include "pgtable-internal.h"
 
 #if defined(CONFIG_64BIT) && defined(CONFIG_MMU)
 DECLARE_BITMAP(new_valid_map_cpus, NR_CPUS);
@@ -501,7 +502,8 @@ static phys_addr_t __meminit alloc_pmd_late(uintptr_t va)
 
 static void __meminit create_pmd_mapping(pmd_t *pmdp,
 					 uintptr_t va, phys_addr_t pa,
-					 phys_addr_t sz, pgprot_t prot)
+					 phys_addr_t sz, pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pte_t *ptep;
 	phys_addr_t pte_phys;
@@ -514,8 +516,10 @@ static void __meminit create_pmd_mapping(pmd_t *pmdp,
 	}
 
 	if (pmd_none(pmdp[pmd_idx])) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PMD_SIZE, prot);
+
 		pte_phys = pt_ops.alloc_pte(va);
-		pmdp[pmd_idx] = pfn_pmd(PFN_DOWN(pte_phys), PAGE_TABLE);
+		pmdp[pmd_idx] = pfn_pmd(PFN_DOWN(pte_phys), table_prot);
 		ptep = pt_ops.get_pte_virt(pte_phys);
 		memset(ptep, 0, PAGE_SIZE);
 	} else {
@@ -603,7 +607,8 @@ static phys_addr_t __meminit alloc_p4d_late(uintptr_t va)
 }
 
 static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-					 pgprot_t prot)
+					 pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pmd_t *nextp;
 	phys_addr_t next_phys;
@@ -616,8 +621,10 @@ static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t
 	}
 
 	if (pud_val(pudp[pud_index]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PUD_SIZE, prot);
+
 		next_phys = pt_ops.alloc_pmd(va);
-		pudp[pud_index] = pfn_pud(PFN_DOWN(next_phys), PAGE_TABLE);
+		pudp[pud_index] = pfn_pud(PFN_DOWN(next_phys), table_prot);
 		nextp = pt_ops.get_pmd_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -625,11 +632,12 @@ static void __meminit create_pud_mapping(pud_t *pudp, uintptr_t va, phys_addr_t
 		nextp = pt_ops.get_pmd_virt(next_phys);
 	}
 
-	create_pmd_mapping(nextp, va, pa, sz, prot);
+	create_pmd_mapping(nextp, va, pa, sz, prot, type);
 }
 
 static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-					 pgprot_t prot)
+					 pgprot_t prot,
+					 enum kernel_map_type type)
 {
 	pud_t *nextp;
 	phys_addr_t next_phys;
@@ -642,8 +650,10 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 	}
 
 	if (p4d_val(p4dp[p4d_index]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, P4D_SIZE, prot);
+
 		next_phys = pt_ops.alloc_pud(va);
-		p4dp[p4d_index] = pfn_p4d(PFN_DOWN(next_phys), PAGE_TABLE);
+		p4dp[p4d_index] = pfn_p4d(PFN_DOWN(next_phys), table_prot);
 		nextp = pt_ops.get_pud_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -651,7 +661,7 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 		nextp = pt_ops.get_pud_virt(next_phys);
 	}
 
-	create_pud_mapping(nextp, va, pa, sz, prot);
+	create_pud_mapping(nextp, va, pa, sz, prot, type);
 }
 
 #define pgd_next_t		p4d_t
@@ -661,12 +671,6 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 #define get_pgd_next_virt(__pa)	(pgtable_l5_enabled() ?			\
 		pt_ops.get_p4d_virt(__pa) : (pgd_next_t *)(pgtable_l4_enabled() ? \
 		pt_ops.get_pud_virt(__pa) : (pud_t *)pt_ops.get_pmd_virt(__pa)))
-#define create_pgd_next_mapping(__nextp, __va, __pa, __sz, __prot)	\
-				(pgtable_l5_enabled() ?			\
-		create_p4d_mapping(__nextp, __va, __pa, __sz, __prot) : \
-				(pgtable_l4_enabled() ?			\
-		create_pud_mapping((pud_t *)__nextp, __va, __pa, __sz, __prot) :	\
-		create_pmd_mapping((pmd_t *)__nextp, __va, __pa, __sz, __prot)))
 #define fixmap_pgd_next		(pgtable_l5_enabled() ?			\
 		(uintptr_t)fixmap_p4d : (pgtable_l4_enabled() ?		\
 		(uintptr_t)fixmap_pud : (uintptr_t)fixmap_pmd))
@@ -677,16 +681,13 @@ static void __meminit create_p4d_mapping(p4d_t *p4dp, uintptr_t va, phys_addr_t
 #define pgd_next_t		pte_t
 #define alloc_pgd_next(__va)	pt_ops.alloc_pte(__va)
 #define get_pgd_next_virt(__pa)	pt_ops.get_pte_virt(__pa)
-#define create_pgd_next_mapping(__nextp, __va, __pa, __sz, __prot)	\
-	create_pte_mapping(__nextp, __va, __pa, __sz, __prot)
 #define fixmap_pgd_next		((uintptr_t)fixmap_pte)
-#define create_p4d_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
-#define create_pud_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
-#define create_pmd_mapping(__pmdp, __va, __pa, __sz, __prot) do {} while(0)
+#define create_pmd_mapping(...) do { } while (0)
 #endif /* __PAGETABLE_PMD_FOLDED */
 
-void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
-				  pgprot_t prot)
+static void __meminit __create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa,
+					   phys_addr_t sz, pgprot_t prot,
+					   enum kernel_map_type type)
 {
 	pgd_next_t *nextp;
 	phys_addr_t next_phys;
@@ -699,8 +700,10 @@ void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phy
 	}
 
 	if (pgd_val(pgdp[pgd_idx]) == 0) {
+		pgprot_t table_prot = kernel_table_prot(type, va, PGDIR_SIZE, prot);
+
 		next_phys = alloc_pgd_next(va);
-		pgdp[pgd_idx] = pfn_pgd(PFN_DOWN(next_phys), PAGE_TABLE);
+		pgdp[pgd_idx] = pfn_pgd(PFN_DOWN(next_phys), table_prot);
 		nextp = get_pgd_next_virt(next_phys);
 		memset(nextp, 0, PAGE_SIZE);
 	} else {
@@ -708,7 +711,22 @@ void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phy
 		nextp = get_pgd_next_virt(next_phys);
 	}
 
-	create_pgd_next_mapping(nextp, va, pa, sz, prot);
+#ifdef __PAGETABLE_PMD_FOLDED
+	create_pte_mapping(nextp, va, pa, sz, prot);
+#else
+	if (pgtable_l5_enabled())
+		create_p4d_mapping(nextp, va, pa, sz, prot, type);
+	else if (pgtable_l4_enabled())
+		create_pud_mapping((pud_t *)nextp, va, pa, sz, prot, type);
+	else
+		create_pmd_mapping((pmd_t *)nextp, va, pa, sz, prot, type);
+#endif
+}
+
+void __meminit create_pgd_mapping(pgd_t *pgdp, uintptr_t va, phys_addr_t pa, phys_addr_t sz,
+				  pgprot_t prot)
+{
+	__create_pgd_mapping(pgdp, va, pa, sz, prot, KERNEL_MAP_DEFAULT);
 }
 
 static uintptr_t __meminit best_map_size(phys_addr_t pa, uintptr_t va, phys_addr_t size)
@@ -860,18 +878,18 @@ static __init void set_satp_mode(uintptr_t dtb_pa)
 
 	create_p4d_mapping(early_p4d,
 			set_satp_mode_pmd, (uintptr_t)early_pud,
-			P4D_SIZE, PAGE_TABLE);
+			P4D_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pud_mapping(early_pud,
 			   set_satp_mode_pmd, (uintptr_t)early_pmd,
-			   PUD_SIZE, PAGE_TABLE);
+			   PUD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Handle the case where set_satp_mode straddles 2 PMDs */
 	create_pmd_mapping(early_pmd,
 			   set_satp_mode_pmd, set_satp_mode_pmd,
-			   PMD_SIZE, PAGE_KERNEL_EXEC);
+			   PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(early_pmd,
 			   set_satp_mode_pmd + PMD_SIZE,
 			   set_satp_mode_pmd + PMD_SIZE,
-			   PMD_SIZE, PAGE_KERNEL_EXEC);
+			   PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 retry:
 	if (!is_vaddr_valid(set_satp_mode_pmd))
 		goto out;
@@ -961,9 +979,9 @@ static void __init create_fdt_early_page_table(uintptr_t fix_fdt_va,
 				   pa, MAX_FDT_SIZE, PAGE_KERNEL);
 	} else {
 		create_pmd_mapping(fixmap_pmd, fix_fdt_va,
-				   pa, PMD_SIZE, PAGE_KERNEL);
+				   pa, PMD_SIZE, PAGE_KERNEL, KERNEL_MAP_DEFAULT);
 		create_pmd_mapping(fixmap_pmd, fix_fdt_va + PMD_SIZE,
-				   pa + PMD_SIZE, PMD_SIZE, PAGE_KERNEL);
+				   pa + PMD_SIZE, PMD_SIZE, PAGE_KERNEL, KERNEL_MAP_DEFAULT);
 	}
 
 	dtb_early_va = (void *)fix_fdt_va + (dtb_pa & (PMD_SIZE - 1));
@@ -1137,24 +1155,26 @@ asmlinkage void __init setup_vm(uintptr_t dtb_pa)
 	/* Setup fixmap P4D and PUD */
 	if (pgtable_l5_enabled())
 		create_p4d_mapping(fixmap_p4d, FIXADDR_START,
-				   (uintptr_t)fixmap_pud, P4D_SIZE, PAGE_TABLE);
+				   (uintptr_t)fixmap_pud, P4D_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Setup fixmap PUD and PMD */
 	if (pgtable_l4_enabled())
 		create_pud_mapping(fixmap_pud, FIXADDR_START,
-				   (uintptr_t)fixmap_pmd, PUD_SIZE, PAGE_TABLE);
+				   (uintptr_t)fixmap_pmd, PUD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(fixmap_pmd, FIXADDR_START,
-			   (uintptr_t)fixmap_pte, PMD_SIZE, PAGE_TABLE);
+			   (uintptr_t)fixmap_pte, PMD_SIZE, PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	/* Setup trampoline PGD and PMD */
 	create_pgd_mapping(trampoline_pg_dir, kernel_map.virt_addr,
 			   trampoline_pgd_next, PGDIR_SIZE, PAGE_TABLE);
 	if (pgtable_l5_enabled())
 		create_p4d_mapping(trampoline_p4d, kernel_map.virt_addr,
-				   (uintptr_t)trampoline_pud, P4D_SIZE, PAGE_TABLE);
+				   (uintptr_t)trampoline_pud, P4D_SIZE,
+				   PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	if (pgtable_l4_enabled())
 		create_pud_mapping(trampoline_pud, kernel_map.virt_addr,
-				   (uintptr_t)trampoline_pmd, PUD_SIZE, PAGE_TABLE);
+				   (uintptr_t)trampoline_pmd, PUD_SIZE,
+				   PAGE_TABLE, KERNEL_MAP_DEFAULT);
 	create_pmd_mapping(trampoline_pmd, kernel_map.virt_addr,
-			   kernel_map.phys_addr, PMD_SIZE, PAGE_KERNEL_EXEC);
+			   kernel_map.phys_addr, PMD_SIZE, PAGE_KERNEL_EXEC, KERNEL_MAP_DEFAULT);
 #else
 	/* Setup trampoline PGD */
 	create_pgd_mapping(trampoline_pg_dir, kernel_map.virt_addr,
@@ -1215,8 +1235,8 @@ static void __meminit create_linear_mapping_range(phys_addr_t start, phys_addr_t
 		map_size = fixed_map_size ? fixed_map_size :
 					    best_map_size(pa, va, end - pa);
 
-		create_pgd_mapping(swapper_pg_dir, va, pa, map_size,
-				   pgprot ? *pgprot : pgprot_from_va(va));
+		__create_pgd_mapping(swapper_pg_dir, va, pa, map_size,
+				     pgprot ? *pgprot : pgprot_from_va(va), KERNEL_MAP_LINEAR);
 	}
 }
 
diff --git a/arch/riscv/mm/pageattr.c b/arch/riscv/mm/pageattr.c
index 5b3cf326455d..a4e6f91c33fa 100644
--- a/arch/riscv/mm/pageattr.c
+++ b/arch/riscv/mm/pageattr.c
@@ -10,6 +10,8 @@
 #include <asm/bitops.h>
 #include <asm/set_memory.h>
 
+#include "pgtable-internal.h"
+
 struct pageattr_masks {
 	pgprot_t set_mask;
 	pgprot_t clear_mask;
@@ -112,9 +114,11 @@ static int __split_linear_mapping_pmd(pud_t *pudp,
 			struct page *pte_page;
 			unsigned long pfn = _pmd_pfn(pmdp_get(pmdp));
 			pgprot_t prot = __pgprot(pmd_val(pmdp_get(pmdp)) & ~_PAGE_PFN_MASK);
+			pgprot_t table_prot;
 			pte_t *ptep_new;
 			int i;
 
+			table_prot = kernel_table_prot(KERNEL_MAP_LINEAR, vaddr, PMD_SIZE, prot);
 			pte_page = alloc_page(GFP_KERNEL);
 			if (!pte_page)
 				return -ENOMEM;
@@ -125,7 +129,7 @@ static int __split_linear_mapping_pmd(pud_t *pudp,
 
 			smp_wmb();
 
-			set_pmd(pmdp, pfn_pmd(page_to_pfn(pte_page), PAGE_TABLE));
+			set_pmd(pmdp, pfn_pmd(page_to_pfn(pte_page), table_prot));
 		}
 	} while (pmdp++, vaddr = next, vaddr != end);
 
@@ -152,9 +156,11 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
 			struct page *pmd_page;
 			unsigned long pfn = _pud_pfn(pudp_get(pudp));
 			pgprot_t prot = __pgprot(pud_val(pudp_get(pudp)) & ~_PAGE_PFN_MASK);
+			pgprot_t table_prot;
 			pmd_t *pmdp_new;
 			int i;
 
+			table_prot = kernel_table_prot(KERNEL_MAP_LINEAR, vaddr, PUD_SIZE, prot);
 			pmd_page = alloc_page(GFP_KERNEL);
 			if (!pmd_page)
 				return -ENOMEM;
@@ -166,7 +172,7 @@ static int __split_linear_mapping_pud(p4d_t *p4dp,
 
 			smp_wmb();
 
-			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), PAGE_TABLE));
+			set_pud(pudp, pfn_pud(page_to_pfn(pmd_page), table_prot));
 		}
 
 		ret = __split_linear_mapping_pmd(pudp, vaddr, next);
diff --git a/arch/riscv/mm/pgtable-internal.h b/arch/riscv/mm/pgtable-internal.h
new file mode 100644
index 000000000000..3742dc048ad5
--- /dev/null
+++ b/arch/riscv/mm/pgtable-internal.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _RISCV_MM_PGTABLE_INTERNAL_H
+#define _RISCV_MM_PGTABLE_INTERNAL_H
+
+#include <linux/pgtable.h>
+#include <asm/kasan.h>
+
+#ifdef CONFIG_MMU
+enum kernel_map_type {
+	KERNEL_MAP_DEFAULT,
+	KERNEL_MAP_LINEAR,
+};
+
+static inline pgprot_t kernel_table_prot(enum kernel_map_type type,
+					 unsigned long va, unsigned long size,
+					 pgprot_t prot)
+{
+#ifdef CONFIG_RISCV_NONLEAF_G
+	unsigned long flags = pgprot_val(prot);
+	unsigned long start = va & ~(size - 1);
+	unsigned long last = va | (size - 1);
+
+	if (!(flags & _PAGE_PRESENT) || !(flags & _PAGE_GLOBAL) ||
+	    !(flags & _PAGE_LEAF) || (flags & _PAGE_USER))
+		return PAGE_TABLE;
+
+	/*
+	 * G applies to all descendants. Require the entire entry to lie
+	 * within the linear map and below the KASAN shadow, which can
+	 * overlap the last nominal linear map PGD slot on Sv57.
+	 */
+	if (type == KERNEL_MAP_LINEAR && start >= PAGE_OFFSET &&
+	    last < PAGE_OFFSET + KERN_VIRT_SIZE && last < KASAN_SHADOW_START)
+		return __pgprot(_PAGE_TABLE | _PAGE_GLOBAL);
+#endif /* CONFIG_RISCV_NONLEAF_G */
+	return PAGE_TABLE;
+}
+
+#endif /* CONFIG_MMU */
+#endif /* _RISCV_MM_PGTABLE_INTERNAL_H */
-- 
2.50.1

