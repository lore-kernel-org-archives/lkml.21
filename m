Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909780;
	b=j09QktRDJHswUplHdyBKX6YLUlsFR8Q52TVcbXN4K2/pKu2Yz9BjBuJwjcesdRvNxaHV
	 MBe/22FTI6JlD9iY/UMOnsalAm9y+Gc1p2nTrk1H4DJRhzllIT0oi6EEq+pOhvb3WQXl8
	 kcaimJBIS8l0ijy/0YTpH89DXjktFccT2jAOT23R2UoA/4ZP+6YSzgCPL39CGqsRThhqH
	 bML7xsGLeng2fOzkoEi798xIKv42J+/GonjP6/tUF2CgU4vo7Kn/iATgiNFdsXMxe0fWP
	 3pq7GevHQ14vErKn9TQh6LKFnBXgk2ehttlyLv9a6kKFEwHGTEbiWu+TrrA6wlGGEEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909780;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjFv5TjcKIKHI/k5Flz14aG0Wy2ZDrEfH+gYAMgqrjg=;
	b=Tf1NCC92mXC/ASHcdXtkypReNPrWb5k7R7f9vbPqmETeg6aZd4rlc3dXoK4/EuRMG7BD
	 GHWimscEkcinRk3Kz7Dbf+yaEwhoz35J/54/roVaC39b7aqGxd34Q3uGxi26POxY59EfH
	 OwGn2d+qjgFiE6MetgRuZfhoIxaH2GmOAQ/3r1NzBuKI/qvU5drA0FcQxzF9Xi2pOB9AU
	 e4Zs2gylvQdZ7NMW+nurzCNbshosIFfXq6yDLHVejzgE43oGDhWl+2TyBhj942asfLl8p
	 s5ZutXl+wzXaGuuiaMz1wJZHMkC39C0/hdLfUZbq2EkqvfvG3taM9iM8/d6TiXeGkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oIF5Onek;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51445606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51445606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oIF5Onek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909780; x=1828445780;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hjFv5TjcKIKHI/k5Flz14aG0Wy2ZDrEfH+gYAMgqrjg=;
  b=oIF5OnekNc907hpAfHC7dYu3nt+FfazsXpPU8L9JjC5ZR7MVFTLC+uAk
   a8L4LqXuF+9ScxpuAQDntBRKTGx8OtH9V2osYckLTJwLsSyNI4khFud+U
   tTpHJMq5S0EBJrvL93Dea9nw85oBUCiHpzZY1ltbaco+84MrkfJmvtP47
   AxAY/sLuTRyCyQ0HDKIgCgxFg0u2Io5/CL5g3B1+hp7EvuxbP+9dlOAaG
   kRhLilOdbJ0N9kVRMsx5kCn3bXz6corZYcU76z3sJlBtmYvAZA7GXGTRc
   yLSuKxYw6A3GvKIwFcfAD7V3RGXeVtfLU3dj43ubu2TE7ykjVc9kinN28
   g==;
X-CSE-ConnectionGUID: eelc0uoMShqFTjg8BchU6A==
X-CSE-MsgGUID: WMVuN36eQ9O6MFwLhnPsSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891219"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891219"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:20 -0800
X-CSE-ConnectionGUID: dVexPjt6TgOHAIzgRZk5kQ==
X-CSE-MsgGUID: y+BzOtUxQGGUD0/FvP+4vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699382"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:17 -0800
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
Subject: [PATCH v11 11/13] x86/resctrl: Add the ERDT CMT scale
Date: Thu, 10 Dec 2026 21:24:51 +0800
Message-Id: <89bfc98bc2565d270e1792ce4fc577ef396c2bfb.1796906740.git.yu.c.chen@intel.com>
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

The limbo handler polls the LLC occupancy of limbo RMIDs and makes an RMID
available for reuse once its occupancy drops below
resctrl_rmid_realloc_threshold. User space sets this threshold in bytes by
writing to the "max_threshold_occupancy" file. The occupancy counter only has
the granularity of its scale, the number of bytes one counter unit represents,
so resctrl_arch_round_mon_val() rounds the written byte value down to a multiple
of that scale before it is stored in resctrl_rmid_realloc_threshold.

resctrl_arch_round_mon_val() uses the CPUID-provided scale. LLC occupancy read
via ERDT is instead scaled by the CMRC up_scale of each ERDT domain.
resctrl_rmid_realloc_threshold is a single global value, so one scale has to be
derived from the per-domain values.

A single threshold matches a value that every domain can measure only if all
domains share the same scale. According to the design, the CMRC CMT Counter
Upscaling Factor is architecturally guaranteed to be identical in every CPU L3
RMDD.

Round the threshold with this common scale when LLC occupancy is read via ERDT.
Treat ERDT domains that disagree on the scale as a firmware bug and do not use
ERDT, so that resctrl keeps reading LLC occupancy via MSR with the
CPUID-provided scale.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Require the CMRC up_scale to be identical in every ERDT domain, which
  the architecture guarantees, instead of using the largest one. Treat
  domains that disagree as a firmware bug and do not use ERDT.
  (Reinette Chatre)
- Add a comment explaining why truncating the u64 up_scale to an
  unsigned int is safe. (Reinette Chatre)
- Changelog and erdt_cmt_scale comment: drop the incorrect claim that a
  larger scale yields a lower threshold. (Reinette Chatre)

 arch/x86/kernel/cpu/resctrl/erdt.c     | 33 ++++++++++++++++++++++++++
 arch/x86/kernel/cpu/resctrl/internal.h |  1 +
 arch/x86/kernel/cpu/resctrl/monitor.c  |  7 ++++--
 3 files changed, 39 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
index de5644c73ea4..3cfb0a119231 100644
--- a/arch/x86/kernel/cpu/resctrl/erdt.c
+++ b/arch/x86/kernel/cpu/resctrl/erdt.c
@@ -35,6 +35,15 @@ static u16 first_rmdd_domain_id;
 /* Largest RMID that is valid in every ERDT domain. */
 static unsigned int erdt_max_rmid;
 
+/*
+ * Used only to round the global resctrl_rmid_realloc_threshold for the limbo
+ * handler. resctrl_rmid_realloc_threshold is exposed to user space as a single
+ * global value, so ERDT uses one scale derived from the per-domain
+ * cmrc->up_scale values, which must be consistent across different
+ * domains.
+ */
+static unsigned int erdt_cmt_scale;
+
 bool erdt_support(int flag)
 {
 	return false;
@@ -55,6 +64,14 @@ static __init bool erdt_may_be_used(void)
 	return rdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC);
 }
 
+unsigned int erdt_get_cmt_scale(void)
+{
+	if (!erdt_cpu_has(X86_FEATURE_CQM_OCCUP_LLC))
+		return 0;
+
+	return erdt_cmt_scale;
+}
+
 static void __iomem *erdt_ioremap(resource_size_t base, u32 num_pages, const char *desc)
 {
 	void __iomem *addr;
@@ -283,6 +300,21 @@ static __init bool parse_rmdd_table(struct acpi_subtbl_hdr_16 *rmdd_hdr)
 	else
 		erdt_max_rmid = min(erdt_max_rmid, rmdd->max_rmid);
 
+	if (domain_info->cmrc) {
+		/*
+		 * The u64 up_scale is truncated to an unsigned int. This is safe
+		 * because cmrc_init() rejects an up_scale that does not fit.
+		 */
+		unsigned int cmt_scale = domain_info->cmrc->up_scale;
+
+		if (!erdt_cmt_scale) {
+			erdt_cmt_scale = cmt_scale;
+		} else if (erdt_cmt_scale != cmt_scale) {
+			pr_warn(FW_BUG "Inconsistent CMRC up_scale across different domains\n");
+			goto cleanup;
+		}
+	}
+
 	list_add(&domain_info->entry, &domain_info_list);
 
 	return true;
@@ -434,6 +466,7 @@ void erdt_exit(void)
 	valid_subtbl_mask = 0;
 	first_rmdd_domain_id = 0;
 	erdt_max_rmid = 0;
+	erdt_cmt_scale = 0;
 }
 
 static __init int enumerate_erdt_table(struct acpi_table_header *table_hdr)
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index cda86ab46db1..c5fc099fb7a7 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -295,6 +295,7 @@ static inline bool intel_handle_aet_option(bool force_off, char *tok) { return f
 
 bool erdt_cpu_has(int flag);
 bool erdt_support(int flag);
+unsigned int erdt_get_cmt_scale(void);
 __init void erdt_init(void);
 void erdt_exit(void);
 bool erdt_try_bind_domain(int cpu);
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index 47891d9c7383..cca25978fd96 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -417,9 +417,12 @@ __init int snc_get_config(void)
 
 unsigned int resctrl_arch_round_mon_val(unsigned int val)
 {
-	unsigned int scale = boot_cpu_data.x86_cache_occ_scale;
+	unsigned int scale = erdt_get_cmt_scale();
 
-	/* h/w works in units of "boot_cpu_data.x86_cache_occ_scale" */
+	if (!scale)
+		scale = boot_cpu_data.x86_cache_occ_scale;
+
+	/* h/w works in units of the occupancy scale */
 	val /= scale;
 	return val * scale;
 }
-- 
2.25.1

