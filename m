Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909774;
	b=xXItEN9HaEfhLFGlkUHuOtZEbchWj7Xc6Aj4AmhlBHwWfOcbg4JI4X0uUpf1wrC+fY3T
	 H7zscfZ50NGcrN2+tmqZnGHFQ08XniZzWZB/UKzxgvaQhpOpEFLlAuRdcOzIp6InxsMai
	 9HHu6Yqhr02b17Dtg+Aju/teDwcAPNSv8Kd6aeVjuC/ybOQmROMZ7QvKkLaftseKpDE4W
	 v3sHdkF9nzSl1cqOXevICXwnFHSFivALmfQWVijwvJiGF4UpjZjUO5hnoaCyXqVE1XDLM
	 WtmnOcg+lNySpv6x4P1myDlWEnfO9nC1kH5pxFpUxKdyCAJ+LIJ341/wqhOkcJS+wHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909774;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G3ceegU1+LHxJDfU8rWPQQhReSN2NyB0aAa3bI2E7Ac=;
	b=E7RfZeZHJ5ZNwJyCHNtuvKqkwxYXASsbeQDH1Up5PwQ3NhLTdWyRTg2tkNvXwGbE3Vwv
	 RUkJOSvh437rF10WBsgxEX/0NNnfygtMZMXY9AOZyq6augEDaO/PC4S4JGUltoD1id/0/
	 tQ0lJm4OIoRpJfE+GRDPuzcTgc23cgUAknMT4dlSo5W3zUWOVqfgtl7KFuBEBne78UuPS
	 igBIoN1JvokPra67x/PtSWI83eJT8AbnvV0NOyvOnl9AGRAqiuxh0zMrpd+1UyOrNVwm/
	 oqVW0/O54hZMfC9c9B9SLA8cvdjrg0hkIoKqDEYY4gJMDognjTMsiu9CPQ5l5a+/LZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRoLEDiw;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D2B606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D2B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fRoLEDiw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909774; x=1828445774;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=G3ceegU1+LHxJDfU8rWPQQhReSN2NyB0aAa3bI2E7Ac=;
  b=fRoLEDiwYhAbzwtQ0Edt9au+Nk76yg+VWJenalpjgHBfrBh6PBC0ZWnD
   2jy0khYtEviZQkKAtTd09vpf0x1HzSj/2ap/QEBYacxbq+EWdhfWsbbl5
   iXZ5d1R0Xgg14BwtqrA6mN+8dWL1uNYOvIg+ypB5zI0CLhY5JVHJNR8es
   GnjsOgZQ1KPrFHDHIIjeNnw2s4C5U2YczJlMksZ/KPpVCZuHfWvnwAZ0t
   MHmxSv6GjvIlpdcpN9xZPe6TL6751yv90Kfv6pmYuChCH538aSAEzZSez
   L6WuEub38nP1Ho5QGIzL2zxLajF5nZplA7Ui7ZJ2SL2tLIVyvR2IsOlKy
   w==;
X-CSE-ConnectionGUID: KPTZRoHERYqbrHRWJkAJ7Q==
X-CSE-MsgGUID: MrlwUq0MQlSdRJG6pFbvpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891186"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891186"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:14 -0800
X-CSE-ConnectionGUID: rgvZAJ26Shy91MRSHw8QHw==
X-CSE-MsgGUID: 1NRdw6YITtOQiO7Wn5PlZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699338"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:10 -0800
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
Subject: [PATCH v11 09/13] x86/resctrl: Attach ACPI ERDT information to L3 mon domain on CPU online
Date: Thu, 10 Dec 2026 21:24:49 +0800
Message-Id: <d479fe04e166a980289fdbd978dd96e8cf4f727f.1796906740.git.yu.c.chen@intel.com>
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

With Sub-NUMA Cluster (SNC) mode disabled, as ERDT requires, resctrl creates
one L3 monitoring domain per L3 cache: CPUs that share an L3 cache form a
domain whose ID is the L3 cache ID derived from CPUID. Each ERDT domain
provides MMIO registers to read the monitoring counters of the CPUs it covers.
A monitor read is issued against a resctrl L3 monitoring domain, so the read
path needs the ERDT domain that matches it to find those MMIO registers.

ERDT enumerates CPU-to-L3-domain membership independently of CPUID: the
firmware CACD sub-table lists the CPUs of each ERDT domain. An L3 monitoring
domain can only be associated with an ERDT domain if both views agree on the
L3 domain of each of its CPUs.

When a CPU is added to an L3 monitoring domain, check that its ERDT domain and
its CPUID L3 cache agree, and bind the ERDT domain to the CPU's L3 cache ID. On
a mismatch, keep the CPU online but do not add it to the L3 monitoring domain's
CPU mask. Only L3 monitoring reads ERDT, so the CPU still joins the domains of
the allocation resources and of other monitoring resources such as AET.

Associate an L3 monitoring domain with the ERDT domain bound to its L3 cache ID
when the domain is created.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- [behavior change] On a mismatch between the ERDT and CPUID L3 domain
  of a CPU, keep the CPU out of the L3 monitoring domain only, instead
  of out of all resctrl domains. Call erdt_try_bind_domain() from
  domain_add_cpu_mon() for RDT_RESOURCE_L3 instead of from
  resctrl_arch_online_cpu(), so the CPU still joins the allocation
  domains and the domains of other monitoring resources such as AET.
  (Reinette Chatre, sashiko)
- Pass the resource to erdt_l3_mon_domain_setup() and WARN if its
  monitoring scope is not RESCTRL_L3_CACHE.
  (Reinette Chatre)
- Changelog: rewrite as suggested, starting from the SNC-disabled L3
  domain layout. (Reinette Chatre)

 arch/x86/kernel/cpu/resctrl/core.c     |  12 ++-
 arch/x86/kernel/cpu/resctrl/erdt.c     | 130 +++++++++++++++++++++++++
 arch/x86/kernel/cpu/resctrl/internal.h |   6 ++
 3 files changed, 146 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index 1687ad0ead84..333c019670c5 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -33,9 +33,12 @@
  * The rdt_resource's domain list is updated when this happens. Readers of
  * the domain list must either take cpus_read_lock(), or rely on an RCU
  * read-side critical section, to avoid observing concurrent modification.
- * All writers take this mutex:
+ * All writers take this mutex.
+ *
+ * This mutex also serializes binding an ERDT domain to an L3 cache ID
+ * (erdt_domain_info::dom_id) when a CPU comes online.
  */
-static DEFINE_MUTEX(domain_list_lock);
+DEFINE_MUTEX(domain_list_lock);
 
 /*
  * The cached resctrl_pqr_state is strictly per CPU and can never be
@@ -529,6 +532,8 @@ static void l3_mon_domain_setup(int cpu, int id, struct rdt_resource *r, struct
 		return;
 	}
 
+	erdt_l3_mon_domain_setup(r, &d->hdr);
+
 	err = resctrl_online_mon_domain(r, &d->hdr);
 	if (err) {
 		l3_mon_domain_free(hw_dom);
@@ -551,6 +556,9 @@ static void domain_add_cpu_mon(int cpu, struct rdt_resource *r)
 		return;
 	}
 
+	if (r->rid == RDT_RESOURCE_L3 && !erdt_try_bind_domain(cpu))
+		return;
+
 	hdr = resctrl_find_domain(&r->mon_domains, id, &add_pos);
 	if (hdr)
 		cpumask_set_cpu(cpu, &hdr->cpu_mask);
diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
index e53669f274a0..f4d260a61c2d 100644
--- a/arch/x86/kernel/cpu/resctrl/erdt.c
+++ b/arch/x86/kernel/cpu/resctrl/erdt.c
@@ -203,6 +203,136 @@ static __init bool parse_rmdd_table(struct acpi_subtbl_hdr_16 *rmdd_hdr)
 	return ret;
 }
 
+/**
+ * erdt_try_bind_domain() - Validate @cpu's L3 domain against ERDT and bind the
+ * ERDT domain containing @cpu to that L3 domain.
+ * @cpu: CPU that is coming online
+ *
+ * Find the erdt_domain_info whose CACD lists @cpu, then bind that ERDT domain
+ * to @cpu's L3 id. The binding fails if that ERDT domain is already bound to a
+ * different L3 id, or if another ERDT domain is already bound to @cpu's L3 id.
+ *
+ * For example, the CACD sub-tables report:
+ * domain0: CPU0, CPU2, domain1: CPU1, CPU3
+ * while CPUID/cacheinfo reports the L3 cache is shared by:
+ * id0: CPU0, CPU1, id1: CPU2, CPU3
+ * With the CPUs coming online in order:
+ * - CPU0 binds domain0 to L3 id0.
+ * - CPU1 is in the unbound domain1, but L3 id0 is already bound to domain0,
+ *   so binding fails for CPU1.
+ * - CPU2 is in domain0, which is bound to L3 id0 rather than CPU2's L3 id1,
+ *   so binding fails for CPU2.
+ * - CPU3 binds domain1 to L3 id1.
+ *
+ * Return: true if ERDT is unused, or if the ERDT domain containing @cpu is
+ * bound to @cpu's L3 cache ID, whether that binding already existed or was
+ * created by this call. false if ERDT and CPUID cannot be reconciled into a
+ * one-to-one binding, in which case no binding is modified.
+ */
+bool erdt_try_bind_domain(int cpu)
+{
+	struct erdt_domain_info *d, *cpu_dom = NULL;
+	int dom_id;
+
+	lockdep_assert_held(&domain_list_lock);
+
+	/* Without ERDT there is no firmware topology to disagree with. */
+	if (!erdt_enabled)
+		return true;
+
+	dom_id = get_cpu_cacheinfo_id(cpu, RESCTRL_L3_CACHE);
+	if (dom_id < 0) {
+		pr_warn_once(FW_BUG "Cannot find L3 id for CPU%d\n", cpu);
+		return false;
+	}
+
+	list_for_each_entry(d, &domain_info_list, entry) {
+		if (cpumask_test_cpu(cpu, &d->cpu_mask)) {
+			cpu_dom = d;
+			break;
+		}
+	}
+
+	if (!cpu_dom) {
+		pr_warn_once(FW_BUG "Cannot find the ERDT domain which has CPU%d\n", cpu);
+		return false;
+	}
+
+	/* This ERDT domain is already bound to this CPU's L3 domain. */
+	if (cpu_dom->dom_id == dom_id)
+		return true;
+
+	/*
+	 * This ERDT domain is already bound to a different L3 domain. Rebinding it
+	 * would leave two L3 domains reading the counters of one ERDT domain, so
+	 * fail instead (CPU2 in the example above).
+	 */
+	if (cpu_dom->dom_id != ERDT_DOMAIN_ID_UNSET) {
+		pr_warn_once(FW_BUG "CPU%d's id=%d not equal to CACD domain(%*pbl) id=%d, skip this CPU\n",
+			     cpu, dom_id, cpumask_pr_args(&cpu_dom->cpu_mask), cpu_dom->dom_id);
+
+		return false;
+	}
+
+	/*
+	 * A possible new binding. Check if another ERDT domain shares the same
+	 * L3 id. If yes, this is a conflict (CPU1 in the example above).
+	 */
+	list_for_each_entry(d, &domain_info_list, entry) {
+		if (d == cpu_dom)
+			continue;
+
+		if (d->dom_id == dom_id) {
+			pr_warn_once(FW_BUG "CPU%d's id=%d is already used by CACD domain(%*pbl), skip this CPU\n",
+				     cpu, dom_id, cpumask_pr_args(&d->cpu_mask));
+
+			return false;
+		}
+	}
+
+	/* Eligible new binding, assign the L3 id. */
+	cpu_dom->dom_id = dom_id;
+
+	return true;
+}
+
+/**
+ * erdt_l3_mon_domain_setup() - Associate ERDT table information with an L3
+ * monitoring domain.
+ * @r: Resource whose monitoring domain is being created
+ * @hdr: Header of the L3 monitoring domain being created
+ *
+ * The CPU creating this domain has passed erdt_try_bind_domain(), which bound
+ * an ERDT domain to this CPU's L3 cache ID. ERDT only supports L3 cache
+ * monitoring scope, so the L3 monitoring domain ID is the L3 cache ID and a
+ * match is always found and hw_dom->d_info always points to a valid ERDT
+ * domain while ERDT is enabled.
+ */
+void erdt_l3_mon_domain_setup(struct rdt_resource *r, struct rdt_domain_hdr *hdr)
+{
+	struct rdt_hw_l3_mon_domain *hw_dom;
+	struct erdt_domain_info *d;
+
+	lockdep_assert_held(&domain_list_lock);
+
+	if (!erdt_enabled)
+		return;
+
+	if (WARN_ON_ONCE(r->mon_scope != RESCTRL_L3_CACHE))
+		return;
+
+	hw_dom = resctrl_to_arch_mon_dom(container_of(hdr, struct rdt_l3_mon_domain, hdr));
+
+	list_for_each_entry(d, &domain_info_list, entry) {
+		if (d->dom_id == hdr->id) {
+			hw_dom->d_info = d;
+			return;
+		}
+	}
+
+	pr_warn("Cannot find ERDT domain for L3 ID %d\n", hdr->id);
+}
+
 void erdt_exit(void)
 {
 	struct erdt_domain_info *d, *tmp;
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index cf7f0beeabbe..6bc45f41ff46 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -85,12 +85,14 @@ struct rdt_hw_ctrl_domain {
  * @arch_mbm_states:	Per-event pointer to the MBM event's saved state.
  *			An MBM event's state is an array of struct arch_mbm_state
  *			indexed by RMID on x86.
+ * @d_info:		ERDT table information of this domain
  *
  * Members of this structure are accessed via helpers that provide abstraction.
  */
 struct rdt_hw_l3_mon_domain {
 	struct rdt_l3_mon_domain	d_resctrl;
 	struct arch_mbm_state		*arch_mbm_states[QOS_NUM_L3_MBM_EVENTS];
+	const struct erdt_domain_info	*d_info;
 };
 
 static inline struct rdt_hw_ctrl_domain *resctrl_to_arch_ctrl_dom(struct rdt_ctrl_domain *r)
@@ -170,6 +172,8 @@ extern struct rdt_hw_resource rdt_resources_all[];
 
 extern int snc_nodes_per_l3_cache;
 
+extern struct mutex domain_list_lock;
+
 void arch_mon_domain_online(struct rdt_resource *r, struct rdt_l3_mon_domain *d);
 
 /* CPUID.(EAX=10H, ECX=ResID=1).EAX */
@@ -277,5 +281,7 @@ bool erdt_cpu_has(int flag);
 bool erdt_support(int flag);
 __init void erdt_init(void);
 void erdt_exit(void);
+bool erdt_try_bind_domain(int cpu);
+void erdt_l3_mon_domain_setup(struct rdt_resource *r, struct rdt_domain_hdr *hdr);
 
 #endif /* _ASM_X86_RESCTRL_INTERNAL_H */
-- 
2.25.1

