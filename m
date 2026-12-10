Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909771;
	b=cwOK7SgZbMaTC4P5xEsJNywN5zplK0io0H4zpKYM2e1EQnxXugCpDyDxYF1uiT6JrOEn
	 r6OfgulO4LwmgIgfZRfbEueiX4fAc9pcmzIdAPjLIF8A78SVcSybwR+oTPwAZPmzwbEhf
	 +2K9KiryCAvnzKdUMQOL7rKXm9qa0wRPJEGWMzi6p/NEXrP9L8glinPnyFzLnCaDJeCJb
	 HBT9fR73wId+PrM0YbAGE2EBvBn5HPDMaoIcwq4W0FKl25F7JrVfHUAbwWwIBfxFljP56
	 8QgtmwXG5ICYfBGmGoQqtU/68V3JHm1VPAy5RdZQHseIk6CwKsT0V0W13aqtlchNTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909771;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=c48wp5TqiIMVVYkyS6uZK9RVDKQIioXm8TDbi5tfTwI=;
	b=SbH/01mlnr3L3R70X87To9hMt50SSKiPWLzUrnrdL5bmVPpjbJRmX2aBxIGNtGZkG6v2
	 rd7wsUnuPGrWxzb0u5qCRnobd7Bu+A/sNMYlnbCX7tKF+7EfypTD/2iPMTwALxS9Jv0/Q
	 QGghi1M8D3VHtIjFzN6OQeepaBZdkPkwDoVLDBsnwxiWei9BrGVsZa0OqRaY7C0eo5ECj
	 6eUDP2iydBrsWL6k96F9sI/7WFJxsW1Wl1pKyK/UCQuG+dsTYls8P2VGIPN5zEDXgPcbz
	 Hu0IPftfoTjbLMvQkObcoLYJxfa7gV6RL3sqZzv59IMZkfKd89/MP/TRZj4B9QVg/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noWNM83P;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766CF606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=noWNM83P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909771; x=1828445771;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=c48wp5TqiIMVVYkyS6uZK9RVDKQIioXm8TDbi5tfTwI=;
  b=noWNM83P/zkj3ddHYVYb5Cxxhsu0eZzGow4TeGk5Qtvj+4Q/Fl38t66v
   fO0Xn8efkQrr7ug0+V9HmJTtzNbKN58Z6YnRH2y17w6x9k6Lp7MU+R3Zp
   wCOt9pYSP3dOan3Cb35nZ/blyTJG7mpQad+9cJMHH+sxVVz7fS5e4AS0B
   KD4PRRxkWIadvhEOddsK4w3tDzYpFqOHuC6vsp3QvcPz+lrut5AmiUcp2
   w5R6sBu7DFwJU/S6g+4BMG25w1nDcg57uXuQB+BmYOa0QBFkMR85e8ny2
   JK/Kcdi9XBh1KlsxZ5VqvAwijW0/u4DCtcNzaUwce9zAI56SMEOP2K6YD
   Q==;
X-CSE-ConnectionGUID: K9tHJ6TrQaGlr7n8m200KA==
X-CSE-MsgGUID: EKmF73UGQTiPreIcV7L8+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891165"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891165"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:10 -0800
X-CSE-ConnectionGUID: XMWchpw3S8+5RshocrG4bQ==
X-CSE-MsgGUID: eLNMxkcGQSeHBGZTGsYJGQ==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699314"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:07 -0800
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
Subject: [PATCH v11 08/13] x86/resctrl: Parse ACPI ERDT table and save CACD cpumask per RMD
Date: Thu, 10 Dec 2026 21:24:48 +0800
Message-Id: <207d9adde3ffec2c8a0e829119fdc8622cc5e8f8.1796906740.git.yu.c.chen@intel.com>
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

Enhanced RDT (ERDT) exposes per-domain MMIO registers for RDT monitoring and
control. A single per-platform ERDT ACPI table describes them.

Each Resource Management Domain Description (RMDD) sub-table within the ERDT
table represents one resource management domain (RMD). When
RMDD_FLAG_CPU_L3_DOMAIN is set, it identifies the domain as a CPU-scoped L3
domain. The set of CPUs in the domain is listed by x2APIC ID in the CPU Agent
Collection Description (CACD) sub-table.

The hierarchy of these ACPI tables is illustrated below:

  +---------------------------------------------------------------+
  | ERDT  (one instance per platform)                             |
  |                                                               |
  |   +-------------------------------------------------------+   |
  |   | RMDD #0                                               |   |
  |   |   max_rmid                                            |   |
  |   |                                                       |   |
  |   |   +-----------------------------------------------+   |   |
  |   |   | CACD                                          |   |   |
  |   |   |   x2APIC ID[0], x2APIC ID[1], ...             |   |   |
  |   |   +-----------------------------------------------+   |   |
  |   +-------------------------------------------------------+   |
  |   +-------------------------------------------------------+   |
  |   | RMDD #1                                               |   |
  |   |   ...                                                 |   |
  |   +-------------------------------------------------------+   |
  |   ...                                                         |
  |   +-------------------------------------------------------+   |
  |   | RMDD #N-1                                             |   |
  |   +-------------------------------------------------------+   |
  +---------------------------------------------------------------+

Parse the RMDD sub-tables in preparation for attaching each ERDT domain to a
resctrl L3 domain. For each CPU-based L3 RMDD, record the CPUs listed in its
CACD sub-tables. Record the largest RMID that is valid on every RMD. Require all
RMDDs to have the same set of sub-table types.

ERDT is not compatible with Sub-NUMA Cluster (SNC) mode: ERDT describes CPU
monitoring resources only per L3 cache, while SNC divides an L3 cache into NUMA
node scoped monitoring domains. Leave ERDT disabled when SNC is enabled so that
resctrl keeps using the MSR interface.

Originally-by: Anil S Keshavamurthy <anil.s.keshavamurthy@intel.com>
Suggested-by: Tony Luck <tony.luck@intel.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- [behavior change] Only keep ERDT in use when at least one feature is
  backed by ERDT. erdt_init() does not parse the ERDT table when the
  CPU does not enumerate LLC occupancy monitoring or the user disabled
  it, e.g. "rdt=!cmt" (erdt_may_be_used()), and calls erdt_exit() when
  no feature ends up backed by ERDT (erdt_in_use()). Drop the
  erdt_exit() call from get_rdt_resources() accordingly.
  (Reinette Chatre)
- Update the erdt_enabled comment to "True when at least one feature is
  backed by ERDT.". (Reinette Chatre)
- Drop the ioremap of the RMDD control registers, which nothing uses.
  (Reinette Chatre)
- Add the missing __init to the erdt_init() prototype. (Reinette Chatre)
- Rebase on the latest x86/cache branch and use a tab in pr_fmt().
  (Reinette Chatre)
- Reject an RMDD that shares CPUs with another RMDD(local sashiko).
- Reject an ERDT table or an RMDD whose sub-table walk stops at a
  malformed sub-table, while still tolerating a trailing tail that is
  too short to hold a sub-table header(local sashiko).
- Return -EIO instead of -EINVAL when the ERDT table is rejected.

 arch/x86/kernel/cpu/resctrl/core.c     |   8 +-
 arch/x86/kernel/cpu/resctrl/erdt.c     | 263 +++++++++++++++++++++++++
 arch/x86/kernel/cpu/resctrl/internal.h |  15 ++
 3 files changed, 285 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index 10b1b339067f..1687ad0ead84 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -997,6 +997,7 @@ static __init void check_quirks(void)
 static __init bool get_rdt_resources(void)
 {
 	snc_nodes_per_l3_cache = snc_get_config();
+	erdt_init();
 	rdt_alloc_capable = get_rdt_alloc_resources();
 	rdt_mon_capable = get_rdt_mon_resources();
 
@@ -1122,12 +1123,15 @@ static int __init resctrl_arch_late_init(void)
 				  "x86/resctrl/cat:online:",
 				  resctrl_arch_online_cpu,
 				  resctrl_arch_offline_cpu);
-	if (state < 0)
+	if (state < 0) {
+		erdt_exit();
 		return state;
+	}
 
 	ret = resctrl_init();
 	if (ret) {
 		cpuhp_remove_state(state);
+		erdt_exit();
 		return ret;
 	}
 	rdt_online = state;
@@ -1150,6 +1154,8 @@ static void __exit resctrl_arch_exit(void)
 	cpuhp_remove_state(rdt_online);
 
 	resctrl_exit();
+
+	erdt_exit();
 }
 
 __exitcall(resctrl_arch_exit);
diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
index f4b02be1a765..e53669f274a0 100644
--- a/arch/x86/kernel/cpu/resctrl/erdt.c
+++ b/arch/x86/kernel/cpu/resctrl/erdt.c
@@ -8,11 +8,274 @@
 #define pr_fmt(fmt)	"resctrl: ERDT: " fmt
 
 #include <linux/acpi.h>
+#include <linux/overflow.h>
 #include <linux/resctrl.h>
 
+#include <asm/apic.h>
+
 #include "internal.h"
 
+static LIST_HEAD(domain_info_list);
+
+/* True when at least one feature is backed by ERDT. */
+static bool erdt_enabled;
+
+#define ERDT_VALID_REVISION		1
+#define RMDD_FLAG_CPU_L3_DOMAIN		BIT(0)
+#define ERDT_DOMAIN_ID_UNSET		-1
+
+/* Bitmask of valid sub-tables found in the first RMDD, used to ensure all RMDDs match. */
+static u32 valid_subtbl_mask;
+
+/* Domain ID of the first RMDD that established @valid_subtbl_mask, for diagnostics. */
+static u16 first_rmdd_domain_id;
+
+/* Largest RMID that is valid in every ERDT domain. */
+static unsigned int erdt_max_rmid;
+
 bool erdt_support(int flag)
 {
 	return false;
 }
+
+/*
+ * ERDT can only be used for a feature that the CPU enumerates and the user has
+ * not disabled. Keep in sync with erdt_in_use().
+ */
+static __init bool erdt_may_be_used(void)
+{
+	return rdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
+}
+
+/* ERDT is in use when at least one feature is backed by ERDT. */
+static __init bool erdt_in_use(void)
+{
+	return erdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
+}
+
+static void cleanup_one_domain(struct erdt_domain_info *d)
+{
+	kfree(d);
+}
+
+/*
+ * Save CACD information for this RMDD:
+ * convert the x2APIC IDs to CPUs and save them in a mask.
+ */
+static __init bool cacd_init(struct acpi_subtbl_hdr_16 *subtbl,
+			     struct erdt_domain_info *domain_info)
+{
+	struct acpi_erdt_cacd *cacd = (struct acpi_erdt_cacd *)subtbl;
+	unsigned int num_ids;
+	int cpu;
+
+	if (cacd->header.length < struct_size(cacd, X2APICIDS, 1)) {
+		pr_warn(FW_BUG "Invalid x2APIC ID CACD table\n");
+		return false;
+	}
+
+	num_ids = (cacd->header.length - sizeof(*cacd)) / sizeof(cacd->X2APICIDS[0]);
+
+	for (unsigned int i = 0; i < num_ids; i++) {
+		cpu = topo_lookup_cpuid(cacd->X2APICIDS[i]);
+		/* Skip CPUs not in the possible mask, e.g. excluded by nr_cpus= */
+		if (cpu < 0)
+			continue;
+
+		cpumask_set_cpu(cpu, &domain_info->cpu_mask);
+	}
+
+	return true;
+}
+
+static inline struct acpi_subtbl_hdr_16 *next_subtbl(struct acpi_subtbl_hdr_16 *subtbl)
+{
+	return (void *)subtbl + subtbl->length;
+}
+
+static inline bool subtbl_valid(void *end, struct acpi_subtbl_hdr_16 *subtbl)
+{
+	/* Ensure the header is within bounds before dereferencing it. */
+	if ((void *)subtbl + sizeof(*subtbl) > end)
+		return false;
+
+	/* A sub-table must be at least as large as its header. */
+	if (subtbl->length < sizeof(*subtbl))
+		return false;
+
+	/* The entire sub-table (including body) must fit within the parent. */
+	if ((void *)subtbl + subtbl->length > end)
+		return false;
+
+	return true;
+}
+
+static __init bool parse_rmdd_table(struct acpi_subtbl_hdr_16 *rmdd_hdr)
+{
+	struct acpi_erdt_rmdd *rmdd = (struct acpi_erdt_rmdd *)rmdd_hdr;
+	struct erdt_domain_info *domain_info, *d;
+	struct acpi_subtbl_hdr_16 *subtbl;
+	u32 subtbl_mask = 0;
+	bool ret = false;
+
+	if (rmdd->header.length < sizeof(*rmdd)) {
+		pr_warn(FW_BUG "Invalid RMDD length %u bytes\n", rmdd->header.length);
+		return false;
+	}
+
+	/* Quietly ignore non-CPU-based L3 domains */
+	if (!(rmdd->flags & RMDD_FLAG_CPU_L3_DOMAIN))
+		return true;
+
+	domain_info = kzalloc_obj(*domain_info, GFP_KERNEL);
+	if (!domain_info)
+		return false;
+
+	domain_info->dom_id = ERDT_DOMAIN_ID_UNSET;
+
+	for (subtbl = (void *)rmdd + sizeof(*rmdd);
+	     subtbl_valid((void *)rmdd + rmdd->header.length, subtbl);
+	     subtbl = next_subtbl(subtbl)) {
+		switch (subtbl->type) {
+		/* An RMDD table has one or more CACD sub-table(s) */
+		case ACPI_ERDT_TYPE_CACD:
+			if (!cacd_init(subtbl, domain_info))
+				goto cleanup;
+
+			subtbl_mask |= BIT(ACPI_ERDT_TYPE_CACD);
+			break;
+		default:
+			break;
+		}
+	}
+
+	if ((void *)subtbl + sizeof(*subtbl) <= (void *)rmdd + rmdd->header.length) {
+		pr_warn(FW_BUG "RMDD %u has a malformed sub-table\n", rmdd->domain_id);
+		goto cleanup;
+	}
+
+	/* A CPU-based L3 RMDD must have at least one CACD sub-table */
+	if (!(subtbl_mask & BIT(ACPI_ERDT_TYPE_CACD))) {
+		pr_warn(FW_BUG "RMDD %u has no CACD sub-table\n", rmdd->domain_id);
+		goto cleanup;
+	}
+
+	/* Quietly skip an RMDD without any CPU, e.g. all excluded by nr_cpus= */
+	if (cpumask_empty(&domain_info->cpu_mask)) {
+		ret = true;
+		goto cleanup;
+	}
+
+	list_for_each_entry(d, &domain_info_list, entry) {
+		if (cpumask_intersects(&d->cpu_mask, &domain_info->cpu_mask)) {
+			pr_warn(FW_BUG "RMDD %u shares CPUs with another RMDD\n",
+				rmdd->domain_id);
+			goto cleanup;
+		}
+	}
+
+	/* Require all RMDDs to support the same set of sub-tables */
+	if (!valid_subtbl_mask) {
+		valid_subtbl_mask = subtbl_mask;
+		first_rmdd_domain_id = rmdd->domain_id;
+	} else if (subtbl_mask != valid_subtbl_mask) {
+		pr_warn(FW_BUG "RMDD %u sub-table set does not match the first RMDD %u\n",
+			rmdd->domain_id, first_rmdd_domain_id);
+		goto cleanup;
+	}
+
+	if (!rmdd->max_rmid) {
+		pr_warn(FW_BUG "Unreasonable RMDD max_rmid 0\n");
+		goto cleanup;
+	}
+
+	if (!erdt_max_rmid)
+		erdt_max_rmid = rmdd->max_rmid;
+	else
+		erdt_max_rmid = min(erdt_max_rmid, rmdd->max_rmid);
+
+	list_add(&domain_info->entry, &domain_info_list);
+
+	return true;
+
+cleanup:
+	cleanup_one_domain(domain_info);
+	return ret;
+}
+
+void erdt_exit(void)
+{
+	struct erdt_domain_info *d, *tmp;
+
+	list_for_each_entry_safe(d, tmp, &domain_info_list, entry) {
+		list_del(&d->entry);
+		cleanup_one_domain(d);
+	}
+	erdt_enabled = false;
+	valid_subtbl_mask = 0;
+	first_rmdd_domain_id = 0;
+	erdt_max_rmid = 0;
+}
+
+static __init int enumerate_erdt_table(struct acpi_table_header *table_hdr)
+{
+	struct acpi_table_erdt *erdt = (struct acpi_table_erdt *)table_hdr;
+	struct acpi_subtbl_hdr_16 *subtbl;
+
+	/*
+	 * ERDT describes monitoring resources per L3 cache domain, while SNC
+	 * splits an L3 cache into NUMA node scoped monitoring domains. The two
+	 * cannot be matched up, so leave ERDT disabled and fall back to the
+	 * MSR based interface.
+	 */
+	if (snc_nodes_per_l3_cache > 1) {
+		pr_info("ERDT not supported with Sub-NUMA Cluster enabled\n");
+		return -EIO;
+	}
+
+	if (erdt->header.revision != ERDT_VALID_REVISION) {
+		pr_info("Unsupported table revision %u (expected %u)\n",
+			erdt->header.revision, ERDT_VALID_REVISION);
+		return -EIO;
+	}
+
+	if (erdt->header.length < sizeof(*erdt)) {
+		pr_warn(FW_BUG "Invalid table length %u bytes\n", erdt->header.length);
+		return -EIO;
+	}
+
+	for (subtbl = (void *)erdt + sizeof(*erdt);
+	     subtbl_valid((void *)erdt + erdt->header.length, subtbl);
+	     subtbl = next_subtbl(subtbl)) {
+		if (subtbl->type == ACPI_ERDT_TYPE_RMDD &&
+		    !parse_rmdd_table(subtbl))
+			goto cleanup;
+	}
+
+	if ((void *)subtbl + sizeof(*subtbl) <= (void *)erdt + erdt->header.length) {
+		pr_warn(FW_BUG "Malformed sub-table\n");
+		goto cleanup;
+	}
+
+	if (list_empty(&domain_info_list))
+		goto cleanup;
+
+	erdt_enabled = true;
+
+	return 0;
+
+cleanup:
+	erdt_exit();
+	return -EIO;
+}
+
+__init void erdt_init(void)
+{
+	if (!erdt_may_be_used())
+		return;
+
+	acpi_table_parse(ACPI_SIG_ERDT, enumerate_erdt_table);
+
+	if (!erdt_in_use())
+		erdt_exit();
+}
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index d36acfe067bd..cf7f0beeabbe 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -28,6 +28,19 @@
  */
 #define MBM_CNTR_WIDTH_OFFSET_MAX (62 - MBM_CNTR_WIDTH_BASE)
 
+/**
+ * struct erdt_domain_info - L3 domain ERDT information
+ * @cpu_mask:	CPUs belonging to this resource management domain
+ * @dom_id:	L3 cache ID shared by all CPUs in this domain
+ *		(ERDT_DOMAIN_ID_UNSET if unset)
+ * @entry:	Links into the global domain_info_list
+ */
+struct erdt_domain_info {
+	struct cpumask		cpu_mask;
+	int			dom_id;
+	struct list_head	entry;
+};
+
 /**
  * struct arch_mbm_state - values used to compute resctrl_arch_rmid_read()s
  *			   return value.
@@ -262,5 +275,7 @@ static inline bool intel_handle_aet_option(bool force_off, char *tok) { return f
 
 bool erdt_cpu_has(int flag);
 bool erdt_support(int flag);
+__init void erdt_init(void);
+void erdt_exit(void);
 
 #endif /* _ASM_X86_RESCTRL_INTERNAL_H */
-- 
2.25.1

