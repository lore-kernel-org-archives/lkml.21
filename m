Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909777;
	b=F2aPXR8OPOpasC4pFln4pHLETCqZgIhY5yo9EDTWcL5Lyx1zlR0pCLtIYO3RE6KJiKeE
	 BM4ydgP9DSrfYZmaFmMR63sWTMKCdHmnaBNKGav01zg9TErEcdjAmAB4Rm60zSgJB1ROw
	 GN1FCphq6kghfqNDkqEKTf/OmoXLBIOrQVDT97v9rWuNgaWHYQcwdGen2K5zFqdjgJqxz
	 hdo2npkbnpoA4DY1+xJbKLaF6dIYpYcCo9cumFSQKzmgL0mpkdxBMTQgEzo8vJw/gBC+x
	 yqRdnnkytrASuWkUkozobbFTlZlLCqTzueDJ5dIFijJhLmJzuCQGPpS48e/P09Ci4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909777;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xXgFhvCw4J5s1LF8hGypLEdpJniKZ3oApIeWm8reIkE=;
	b=dTHpC6/OltotlQj03aeOU5tSxqp2fOzOzn0M1V/zlH0H5FlBNTBrMyC/U98FbUgP5e10
	 +0JF+zPDEgTod2PGIqVoxyjj3eEFQsy52/PiMRZcVPe2svzkiqKi8q1SyrDzJQ9z7k5IT
	 RBOX+5n2YBxzoJ95uJJRmeQW4N44kNeVYoH5Vw9bpEo4Obz/rtafqaNKhqzMa2C1zVlem
	 Hs6gqEQ6RApmWrlnuoX+2LvtxD6OqCz8hjoxGIyfrBC2yHNf24jR4Au0WN4dsamhK0BEm
	 fpUdTTy3YqZ87KfscL0Ekixki8TsYmIrMWh8Yocw1BXrbfsW0Y7684oAwF3vHmXVflA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="I/l6gXcA";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17014606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17014606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I/l6gXcA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909777; x=1828445777;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xXgFhvCw4J5s1LF8hGypLEdpJniKZ3oApIeWm8reIkE=;
  b=I/l6gXcA4bnyoxojKSwuPb7I2GGXvzY1wPD4VRxHXuCBD/e2pEozw1ab
   Svehn5sGVKRHHlEj6Hok8E7vzcfS9x1lVlSMy5uf18ACC2gElVccSMu0k
   arzZlNioZEO5uXI0cSRJTXSs+3WxnNlC424+c91j8KFWdHqqk/UvgevC1
   JNbvbo3tw8AmP96ia7JwabfyYaPlIB4kbmnkbHupWv7Xnzc4QPPqjiwJp
   j2MoSGf8wMn+xDxRBd83bG5xaeJhsXLyHPc0IpFcL1NA5YRJseV5IY5DC
   7Zwfi6jJlHK6wOlwNfeAjkgT3s0xHJpNWdVHA25BJ5ZOHm8g7F8RJSKwQ
   g==;
X-CSE-ConnectionGUID: KBZrGvHgQcetVD247bCgMw==
X-CSE-MsgGUID: LRBGhnB4RSiCliuHY0+aQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891201"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891201"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:17 -0800
X-CSE-ConnectionGUID: rLlvTmFySYy0xI282yWjmQ==
X-CSE-MsgGUID: xCjRVdgHSrqjrjZ41KCGQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699358"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:14 -0800
From: Chen Yu <yu.c.chen@intel.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com
Cc: tglx@kernel.org,
	bp@alien8.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	babu.moger@amd.com,
	hongyu.ning@intel.com,
	chen.yu@linux.dev,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 10/13] x86/resctrl: Parse ACPI CMRC table
Date: Thu, 10 Dec 2026 21:24:50 +0800
Message-Id: <f5fba61e0b0d2b3c49583068a30bf265055967a7.1796906740.git.yu.c.chen@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796906740.git.yu.c.chen@intel.com>
References: <cover.1796906740.git.yu.c.chen@intel.com>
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

The CMRC (Cache Monitoring Registers for CPU Agents Description) sub-table of
ERDT describes the MMIO registers used to read the LLC occupancy counters of an
ERDT domain.

Reading the LLC occupancy of an RMID via MMIO, rather than via
MSR_IA32_QM_EVTSEL and MSR_IA32_QM_CTR, requires the following data from the
CMRC sub-table:

 - Where the counters are: the base address and size of the domain's
   monitoring register block.
 - How the counters are laid out: the index function, clump size and clump
   stride, which locate the counter of a given RMID within that block.
 - How to interpret a counter value: the flags, which indicate whether a
   counter can report that its data is unavailable, and up_scale, which
   converts a counter value to bytes.

The LLC occupancy read path needs all of this data on every read. The limbo
handler also needs up_scale to round its occupancy threshold.

Parse each CMRC sub-table and reject it if it is truncated, uses an
unsupported index function, has a zero clump size, or has an up_scale that is
zero or does not fit the unsigned int that resctrl scales monitoring values
with.

Keep the monitoring register block of each ERDT domain, together with the CMRC
data that describes its layout, with that ERDT domain, so that the LLC occupancy
read path can quickly find the monitoring registers of the domain being read.

Suggested-by: Tony Luck <tony.luck@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Reject a CMRC up_scale of zero. (Reinette Chatre, sashiko)
- Introduce erdt_ioremap(), erdt_iounmap_domain() and
  erdt_domain_info::base[] here, as the RMDD control register mapping
  that used to add them is dropped. (Reinette Chatre)
- Reject an MMIO region with a zero physical address in erdt_ioremap()
  (local sashiko).
- Drop the explicit iounmap() when kmemdup() of the CMRC fails, as
  cleanup_one_domain() already unmaps the region(local sashiko).
- Changelog: use MSR_IA32_QM_EVTSEL and MSR_IA32_QM_CTR, and list what
  is actually validated instead of "validate the data above".
  (Reinette Chatre)

 arch/x86/kernel/cpu/resctrl/erdt.c     | 95 +++++++++++++++++++++++++-
 arch/x86/kernel/cpu/resctrl/internal.h | 16 +++++
 2 files changed, 108 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
index f4d260a61c2d..de5644c73ea4 100644
--- a/arch/x86/kernel/cpu/resctrl/erdt.c
+++ b/arch/x86/kernel/cpu/resctrl/erdt.c
@@ -10,6 +10,7 @@
 #include <linux/acpi.h>
 #include <linux/overflow.h>
 #include <linux/resctrl.h>
+#include <linux/sizes.h>
 
 #include <asm/apic.h>
 
@@ -21,6 +22,7 @@ static LIST_HEAD(domain_info_list);
 static bool erdt_enabled;
 
 #define ERDT_VALID_REVISION		1
+#define CMRC_SUPPORTED_INDEX_FN		1
 #define RMDD_FLAG_CPU_L3_DOMAIN		BIT(0)
 #define ERDT_DOMAIN_ID_UNSET		-1
 
@@ -38,6 +40,12 @@ bool erdt_support(int flag)
 	return false;
 }
 
+/* ERDT is in use when at least one feature is backed by ERDT. */
+static __init bool erdt_in_use(void)
+{
+	return erdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
+}
+
 /*
  * ERDT can only be used for a feature that the CPU enumerates and the user has
  * not disabled. Keep in sync with erdt_in_use().
@@ -47,14 +55,42 @@ static __init bool erdt_may_be_used(void)
 	return rdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
 }
 
-/* ERDT is in use when at least one feature is backed by ERDT. */
-static __init bool erdt_in_use(void)
+static void __iomem *erdt_ioremap(resource_size_t base, u32 num_pages, const char *desc)
 {
-	return erdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
+	void __iomem *addr;
+	unsigned long size;
+
+	if (!base) {
+		pr_warn(FW_BUG "Invalid %s phys addr 0\n", desc);
+		return NULL;
+	}
+
+	if (check_mul_overflow(num_pages, SZ_4K, &size))
+		return NULL;
+
+	addr = ioremap(base, size);
+	if (!addr) {
+		pr_warn(FW_BUG "Failed to map %s at phys addr %pa (size: %u pages)\n",
+			desc, &base, num_pages);
+	}
+
+	return addr;
+}
+
+static void erdt_iounmap_domain(struct erdt_domain_info *domain)
+{
+	for (int i = 0; i < ERDT_MMIO_NUM_TYPES; i++) {
+		if (domain->base[i]) {
+			iounmap(domain->base[i]);
+			domain->base[i] = NULL;
+		}
+	}
 }
 
 static void cleanup_one_domain(struct erdt_domain_info *d)
 {
+	erdt_iounmap_domain(d);
+	kfree(d->cmrc);
 	kfree(d);
 }
 
@@ -88,6 +124,49 @@ static __init bool cacd_init(struct acpi_subtbl_hdr_16 *subtbl,
 	return true;
 }
 
+static __init bool cmrc_init(struct acpi_subtbl_hdr_16 *subtbl,
+			     struct erdt_domain_info *domain_info)
+{
+	struct acpi_erdt_cmrc *cmrc = (struct acpi_erdt_cmrc *)subtbl;
+
+	if (cmrc->header.length < sizeof(*cmrc)) {
+		pr_warn(FW_BUG "Truncated CMRC sub-table\n");
+		return false;
+	}
+
+	if (cmrc->index_fn != CMRC_SUPPORTED_INDEX_FN) {
+		pr_info("Unsupported CMRC index function %u\n", cmrc->index_fn);
+		return false;
+	}
+
+	if (!cmrc->clump_size) {
+		pr_warn(FW_BUG "CMRC clump_size is zero\n");
+		return false;
+	}
+
+	if (!cmrc->up_scale) {
+		pr_warn(FW_BUG "CMRC up_scale is zero\n");
+		return false;
+	}
+
+	/* resctrl scales monitoring values with an unsigned int. */
+	if (cmrc->up_scale > UINT_MAX) {
+		pr_warn(FW_BUG "Insane CMRC up_scale value 0x%llx\n", cmrc->up_scale);
+		return false;
+	}
+
+	domain_info->base[ERDT_MMIO_CMRC_BASE] =
+		erdt_ioremap(cmrc->cmt_reg_base, cmrc->cmt_reg_size, "CMRC base");
+	if (!domain_info->base[ERDT_MMIO_CMRC_BASE])
+		return false;
+
+	domain_info->cmrc = kmemdup(cmrc, cmrc->header.length, GFP_KERNEL);
+	if (!domain_info->cmrc)
+		return false;
+
+	return true;
+}
+
 static inline struct acpi_subtbl_hdr_16 *next_subtbl(struct acpi_subtbl_hdr_16 *subtbl)
 {
 	return (void *)subtbl + subtbl->length;
@@ -144,6 +223,16 @@ static __init bool parse_rmdd_table(struct acpi_subtbl_hdr_16 *rmdd_hdr)
 
 			subtbl_mask |= BIT(ACPI_ERDT_TYPE_CACD);
 			break;
+		/* An RMDD table supports at most one CMRC sub-table */
+		case ACPI_ERDT_TYPE_CMRC:
+			if (subtbl_mask & BIT(ACPI_ERDT_TYPE_CMRC))
+				break;
+
+			if (!cmrc_init(subtbl, domain_info))
+				goto cleanup;
+
+			subtbl_mask |= BIT(ACPI_ERDT_TYPE_CMRC);
+			break;
 		default:
 			break;
 		}
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index 6bc45f41ff46..cda86ab46db1 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -28,14 +28,30 @@
  */
 #define MBM_CNTR_WIDTH_OFFSET_MAX (62 - MBM_CNTR_WIDTH_BASE)
 
+/**
+ * enum erdt_mmio_type - Index into erdt_domain_info::base[] for each MMIO region
+ * @ERDT_MMIO_CMRC_BASE: CMRC monitoring register base address
+ * @ERDT_MMIO_LAST: Last MMIO region type
+ */
+enum erdt_mmio_type {
+	ERDT_MMIO_CMRC_BASE,
+	ERDT_MMIO_LAST = ERDT_MMIO_CMRC_BASE
+};
+
+#define ERDT_MMIO_NUM_TYPES	(ERDT_MMIO_LAST + 1)
+
 /**
  * struct erdt_domain_info - L3 domain ERDT information
+ * @base:	Array of ioremapped MMIO region base addresses, indexed by ERDT_MMIO_*
+ * @cmrc:	Copy of the ACPI CMRC sub-table for this domain
  * @cpu_mask:	CPUs belonging to this resource management domain
  * @dom_id:	L3 cache ID shared by all CPUs in this domain
  *		(ERDT_DOMAIN_ID_UNSET if unset)
  * @entry:	Links into the global domain_info_list
  */
 struct erdt_domain_info {
+	void __iomem		*base[ERDT_MMIO_NUM_TYPES];
+	struct acpi_erdt_cmrc	*cmrc;
 	struct cpumask		cpu_mask;
 	int			dom_id;
 	struct list_head	entry;
-- 
2.25.1

