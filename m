Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539286;
	b=P2HiAmTyFzU9grzyyyTihB407JvmurfHuk084eAePv88JGSbA6a66Y7z+9oqedDWdAua
	 Jk2KieG7XTCki9mTO++aL9GcY6d/hIZvDIQq4t95byq+oI/zlcK/8lpB/QT1AaBVApsf0
	 SZmuPKimtcm9l1s59zzUBYO+qPzxrCtgHtvHxOJnXA9/AkQyiyEgxwBWjJWZBrxDlq31y
	 3TLF6hfVFyRl8Zmhl9t+m+AEDFzZIx7Uu1x2EyMW+ijrJlXjljdeTpGDl0mXQ9yTRMNmp
	 NSNhFMW6GDP1/Jnj/w4kJmy6VooIE7q8cqmd3Ri5YIMHbsN5KhSVeLaazoxkV8G2Pog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539286;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=1DTdhcDmNYHXV/yP+DBANSVn3w2UEQ/gvR80hPTFN84=;
	b=YRX1KlHNLatO+zQWIW7jhIM/LivMRlVppxNCwmU8wzs/2mPxgCWECjADVw0XpoDQkZaQ
	 58g0yyU7/ymJ8JEwTLnBGPuqJaAE91sE1KWVnKzIEKOEeL4uCe9/OipO6ZaY2pp8gFzA5
	 h2jzVfMzQbQ94Tv2Hk5cBFZl8SpEYUy1T0dF86v6twMJ1cUQiZfM1eA3rUTqtBKg+PrJ7
	 60MDwYl3+IIV00xe/vP/6wXxdKYiudjtyaBVVHbtHF3fhOS0Gsn2g5fwHfizBLBjVP8gm
	 7SXm5mE86hJEhXxLj7182YwEc9oh0ufq+fYJMjOAkOqyZopz+PmxzaZeBVqnx8Iy3mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=O7XAchdk;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADDF606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ADDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=O7XAchdk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797539286; x=1829075286;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1DTdhcDmNYHXV/yP+DBANSVn3w2UEQ/gvR80hPTFN84=;
  b=O7XAchdkNd+Cf+4PuMYt9rUGUAV7AweTenYCJdhjV4c7yFhEDP9sf3dq
   2jpzP19Mq8Q+zTpGMrd2KeCrosnbXcFMt+7hV/lqzhdDzu4lnSFyxfl0i
   rRD/YdXzkF+00IFmO+YNkqUSYlKv3b1zagPnftvDKudV8oc1l1xTM9zsq
   ux3LSD19dLfbyd8ik6LsgFNfDX48QGwsX8IhxqaVSmNx1/A9GFZEIT0KM
   /+UnZtQxQ2geY0hAuR/oGw9/dwbLSLA8z4n1IAS1rJYIMsYuqwDup9vP+
   uH5d3pPHbYKP0HJQBxH06Vikj7O1wl5Re69ovc7QZyFpsvfXBooaUTvvh
   A==;
X-CSE-ConnectionGUID: gr+aheOpRiqUDWMzV2T2Og==
X-CSE-MsgGUID: aZ18Ftz7Qre3Ql0l0YqLjA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37273174"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 20:28:01 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:25267]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 437d11b9-17f1-49dc-8248-34954a00795c; Thu, 17 Dec 2026 20:28:01 +0000 (UTC)
X-Farcaster-Flow-ID: 437d11b9-17f1-49dc-8248-34954a00795c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 20:28:01 +0000
Received: from dev-dsk-lshahed-1a-d9c3b839.eu-west-1.amazon.com
 (172.19.123.145) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 20:27:59 +0000
From: Ibrahim Elshahed <lshahed@amazon.de>
To: Lu Baolu <baolu.lu@linux.intel.com>, David Woodhouse <dwmw2@infradead.org>
CC: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, Anselm Busse
	<abusse@amazon.com>
Subject: [PATCH v3] iommu/vt-d: Validate table addresses in dmar_fault_dump_ptes()
Date: Thu, 17 Dec 2026 20:27:47 +0000
Message-ID: <20261217202747.57794-1-lshahed@amazon.de>
X-Mailer: git-send-email 2.47.3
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

dmar_fault_dump_ptes() walks the root entry, context entry, PASID
tables and page tables of a device that has just taken a DMA fault.
It translates each page-table address found in those entries with
phys_to_virt() and dereferences the result, without checking that the
address is backed by memory in the direct map. The walk runs from the
DMAR fault interrupt handler.

If an entry is corrupt and points at an address that has no struct
page, such as one past the end of RAM, phys_to_virt() returns an
unmapped virtual address and the dump faults in the interrupt handler.
A recoverable device fault becomes a panic. Pointing a device's
context entry past the end of RAM and letting the device DMA gives:

  DMAR: [DMA Read NO_PASID] Request device [0000:00:03.0] fault addr 0x100000 [fault reason 0x03] Invalid context entry
  DMAR: Dump dmar0 table entries for IOVA 0x100000
  DMAR: root entry: 0x0000000100e0e001
  DMAR: context entry: hi 0x0000000000000502, low 0x0000000400000001
  BUG: unable to handle page fault for address: ffff9fb940000000
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:dmar_fault_dump_ptes+0x216/0x263

A struct page alone does not make the address safe either: a reserved
page inside a RAM section has one but no direct-map entry, and reading
it faults the same way. On 32-bit x86, PHYS_PFN() and phys_to_virt()
also narrow the address to unsigned long, so a corrupt address with
high bits set aliases low memory, and a highmem page has a struct page
but no direct-map entry.

Reject page-table addresses whose page frame number, computed on the
full 64-bit address, is not below max_low_pfn or has no struct page,
before translating them, and read each page-table entry with
get_kernel_nofault(), so a bad pointer ends the dump with a message
instead of a crash. Pass the faulting IOVA's page frame number to
pgtable_walk() as u64 so it is not truncated on 32-bit either. The
root, context and PASID tables are allocated by the driver and are
left as they are.

Fixes: 914ff7719e8a ("iommu/vt-d: Dump DMAR translation structure when DMA fault occurs")
Co-developed-by: Anselm Busse <abusse@amazon.com>
Signed-off-by: Anselm Busse <abusse@amazon.com>
Signed-off-by: Ibrahim Elshahed <lshahed@amazon.de>
---
v2: https://lore.kernel.org/all/20261204183842.3723-1-lshahed@amazon.de/
v1: https://lore.kernel.org/all/20261128121255.66061-1-lshahed@amazon.de/

Changes in v3:
- Compute the page frame number on the full 64-bit address and reject
  it if it is not below max_low_pfn, so on 32-bit x86 a corrupt address
  with high bits set or a highmem page is rejected before
  phys_to_virt().
- Pass the faulting IOVA's page frame number to pgtable_walk() as u64.

Changes in v2:
- Read the page-table entries with get_kernel_nofault(); pfn_valid()
  alone lets a reserved page that is not in the direct map through.
- Leave the PASID directory and PASID table lookups as they were.
- Reword the comment above dmar_fault_table_virt().
- Drop Cc: stable.

Tested on iommu/next with a test-only hook that rewrites a device's
context entry before the device DMAs, legacy mode:
- x86-64, QEMU and an Ice Lake bare-metal host: same results as v2.
  A context entry pointing past the end of RAM, at the local APIC, at
  a reserved page or at a 128 MiB block hidden with memmap= no longer
  oopses; page tables above 4 GiB are walked as before.
- i386 in QEMU (PAE and non-PAE HIGHMEM4G, and !HIGHMEM): v2 accepts
  0x0000100000001000 (truncated to PFN 1) and a highmem page, v3
  rejects both; lowmem tables and a normal fault are walked as before.

 drivers/iommu/intel/iommu.c | 49 +++++++++++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 1a44c438603c..b3293ea7b642 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -16,6 +16,7 @@
 #include <linux/crash_dump.h>
 #include <linux/dma-direct.h>
 #include <linux/dmi.h>
+#include <linux/memblock.h>
 #include <linux/memory.h>
 #include <linux/pci.h>
 #include <linux/pci-ats.h>
@@ -552,15 +553,36 @@ static void free_context_table(struct intel_iommu *iommu)
 }
 
 #ifdef CONFIG_DMAR_DEBUG
-static void pgtable_walk(struct intel_iommu *iommu, unsigned long pfn,
+/*
+ * A faulting device's page-table entries may hold garbage. Return NULL if
+ * @addr is not below max_low_pfn or has no struct page.
+ */
+static void *dmar_fault_table_virt(u64 addr)
+{
+	u64 pfn = addr >> PAGE_SHIFT;
+
+	if (pfn >= READ_ONCE(max_low_pfn) || !pfn_valid(pfn))
+		return NULL;
+
+	return phys_to_virt(addr);
+}
+
+static void pgtable_walk(struct intel_iommu *iommu, u64 pfn,
 			 u8 bus, u8 devfn, struct dma_pte *parent, int level)
 {
-	struct dma_pte *pte;
+	struct dma_pte pte_val, *pte = &pte_val;
 	int offset;
 
 	while (1) {
 		offset = pfn_level_offset(pfn, level);
-		pte = &parent[offset];
+		/*
+		 * A table address with a struct page can still lack a direct-map
+		 * entry (e.g. a reserved page); read the entry without faulting.
+		 */
+		if (get_kernel_nofault(pte_val, &parent[offset])) {
+			pr_info("page table at level %d is not readable\n", level);
+			break;
+		}
 
 		pr_info("pte level: %d, pte value: 0x%016llx\n", level, pte->val);
 
@@ -572,7 +594,12 @@ static void pgtable_walk(struct intel_iommu *iommu, unsigned long pfn,
 		if (level == 1 || dma_pte_superpage(pte))
 			break;
 
-		parent = phys_to_virt(dma_pte_addr(pte));
+		parent = dmar_fault_table_virt(dma_pte_addr(pte));
+		if (!parent) {
+			pr_info("page table address is invalid at level %d\n",
+				level - 1);
+			break;
+		}
 		level--;
 	}
 }
@@ -621,7 +648,11 @@ void dmar_fault_dump_ptes(struct intel_iommu *iommu, u16 source_id,
 			return;
 		}
 		level = agaw_to_level(ctx_entry->hi & 7);
-		pgtable = phys_to_virt(ctx_entry->lo & VTD_PAGE_MASK);
+		pgtable = dmar_fault_table_virt(ctx_entry->lo & VTD_PAGE_MASK);
+		if (!pgtable) {
+			pr_info("legacy mode page table address is invalid\n");
+			return;
+		}
 		goto pgtable_walk;
 	}
 
@@ -659,10 +690,14 @@ void dmar_fault_dump_ptes(struct intel_iommu *iommu, u16 source_id,
 
 	if (pasid_pte_get_pgtt(pte) == PASID_ENTRY_PGTT_FL_ONLY) {
 		level = pte->val[2] & BIT_ULL(2) ? 5 : 4;
-		pgtable = phys_to_virt(pte->val[2] & VTD_PAGE_MASK);
+		pgtable = dmar_fault_table_virt(pte->val[2] & VTD_PAGE_MASK);
 	} else {
 		level = agaw_to_level((pte->val[0] >> 2) & 0x7);
-		pgtable = phys_to_virt(pte->val[0] & VTD_PAGE_MASK);
+		pgtable = dmar_fault_table_virt(pte->val[0] & VTD_PAGE_MASK);
+	}
+	if (!pgtable) {
+		pr_info("scalable mode page table address is invalid\n");
+		return;
 	}
 
 pgtable_walk:

base-commit: 10e6d57521eb1bf1f80748bafa2a3d65086b01b8
-- 
2.47.3

