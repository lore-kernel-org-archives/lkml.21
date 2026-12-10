Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909764;
	b=s1WGz4qscXxc92e5WXiZcsvEZaTbEDhogguf2t6ym3DT9hSmJ7OXNs+o4rMNZdN5E8XS
	 oYmiLImuriM/cDy2iJv2q0t3cT05R15yChWnl68QLadsqWM0h2nLz2B79E44yuPEt+nU5
	 G7tUNjcChViCVCVxVlsLkLEPxmZDwu22j5qLBf4PU3HmpeKqVvOeAuh6BiYXwYcuePVSi
	 ILa6SMnx+qhnxKl25wXK1TIWTQkWqtDxnLCv43lWxHf3K9UOl+VS2DE5dd1jK4HS4cZfI
	 ITjJIgdJjB3N70BN6QFqM0P0MVPCa1KxzMs3DK5uUwoGNktKxq4WDAHHJRx6FOOdUFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Wg6oUs42c0W5/kwabxZgP00F40N8CUGcFBO0cao86KY=;
	b=u3FMw/kd+F8xnO7lNWv67ueb1A7MKlpcsIoS/4sO7QBwirvY4ffoHf94YVM58tVLNP7n
	 OZqiWEk5xVqGBOngQ0h708uba0REiGRnO+uVI9Xz4SYKQZrGCPIz7pU6beFMIUutTKl0t
	 Bjz9gI6nfSlHo2QkZR57/7rrxVlECYrcGhDVjKld6xb41QY0zVxoca5qOqYAtJhn/wU/9
	 GTocxtbUKtX1pV7zbTR/tSQkuhvGTOGw4bs0wIM4PTkO06PVaqPa3xRVnJMRlWd3NiEn2
	 g3raEh9/lbos0mcf+8wrRSsqLx5TDTlSj94RfIUcMXRvMb/b5+qldtJd/52/rnD6h4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BO6fhZWm;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1715606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1715606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BO6fhZWm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909764; x=1828445764;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Wg6oUs42c0W5/kwabxZgP00F40N8CUGcFBO0cao86KY=;
  b=BO6fhZWmf+0VGNz3YdtESmijJdGcGe10OjhCe2FgXhthqydZwxpy/FPI
   0pMDrvIioSlxURWyn0gfFVmF24WiC62RWS6q9W5OLhMJzEyG7kptWOkr2
   sTd/qA4J94vqU5pKyDacWVOt4OQ4Ie0yU1kJlANrC0jXEYvPVi7Z0c/n+
   XwbPxroAab7bXGLOYvfxwT2JemkFqRzlZ1dJuuna4mEuz5XTrzZhiPaBu
   7kTdCrRDe+CQSyMv/7BgoZC0b/dyoccOqUXiqU8HMtIDFxIFBLZva86dW
   2GLUwilt/0d/BLDI48is1dCs69wVXKC4i3XQY5cWbFARWPRAlRLMAmL6n
   Q==;
X-CSE-ConnectionGUID: FlXbVHJ7RFGUAJL1yTbZEw==
X-CSE-MsgGUID: GSB011DJTp2ETY5RV5pRZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891135"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891135"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:04 -0800
X-CSE-ConnectionGUID: nen4TvJ0Tyq+oI4C4iPK4g==
X-CSE-MsgGUID: l844ood1QIGr3nYOWXpN6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699272"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:01 -0800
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
Subject: [PATCH v11 06/13] x86/resctrl: Detect Sub-NUMA Cluster mode before enumerating resources
Date: Thu, 10 Dec 2026 21:24:46 +0800
Message-Id: <b1bac41d6fbb0c0107ae0c9c05a57a8183740b57.1796906740.git.yu.c.chen@intel.com>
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

The Sub-NUMA Cluster (SNC) configuration is currently detected only while
setting up L3 monitoring, so it is unknown to code that runs earlier during
resctrl initialization. Upcoming Enhanced RDT (ERDT) support needs to know
whether SNC is enabled while parsing its ACPI table, before the monitoring
resources are set up.

Detect SNC once at the start of resource enumeration so that its configuration
is available to all of resctrl initialization. SNC is now also detected on
systems without L3 monitoring, which is harmless because only monitoring
depends on the SNC configuration.

Suggested-by: Tony Luck <tony.luck@intel.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Move this patch from patch 4 to patch 6. No code change.
- Add Reinette's Reviewed-by.

 arch/x86/kernel/cpu/resctrl/core.c     | 3 +++
 arch/x86/kernel/cpu/resctrl/internal.h | 3 +++
 arch/x86/kernel/cpu/resctrl/monitor.c  | 6 +-----
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index 77cc2f987f6e..6e131088a202 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -51,6 +51,8 @@ DEFINE_PER_CPU(struct resctrl_pqr_state, pqr_state);
  */
 bool rdt_alloc_capable;
 
+int snc_nodes_per_l3_cache = 1;
+
 static void mba_wrmsr_intel(struct msr_param *m);
 static void cat_wrmsr(struct msr_param *m);
 static void mba_wrmsr_amd(struct msr_param *m);
@@ -985,6 +987,7 @@ static __init void check_quirks(void)
 
 static __init bool get_rdt_resources(void)
 {
+	snc_nodes_per_l3_cache = snc_get_config();
 	rdt_alloc_capable = get_rdt_alloc_resources();
 	rdt_mon_capable = get_rdt_mon_resources();
 
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index 9bb0407d6a23..102c891e1392 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -155,6 +155,8 @@ static inline struct rdt_hw_resource *resctrl_to_arch_res(struct rdt_resource *r
 
 extern struct rdt_hw_resource rdt_resources_all[];
 
+extern int snc_nodes_per_l3_cache;
+
 void arch_mon_domain_online(struct rdt_resource *r, struct rdt_l3_mon_domain *d);
 
 /* CPUID.(EAX=10H, ECX=ResID=1).EAX */
@@ -229,6 +231,7 @@ union l3_qos_abmc_cfg {
 void rdt_ctrl_update(void *arg);
 
 int rdt_get_l3_mon_config(struct rdt_resource *r);
+__init int snc_get_config(void);
 
 bool rdt_cpu_has(int flag);
 
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index b954371e00e1..47891d9c7383 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -34,8 +34,6 @@ bool rdt_mon_capable;
 
 #define CF(cf)	((unsigned long)(1048576 * (cf) + 0.5))
 
-static int snc_nodes_per_l3_cache = 1;
-
 /*
  * The correction factor table is documented in Documentation/filesystems/resctrl.rst.
  * If rmid > rmid threshold, MBM total and local values should be multiplied
@@ -385,7 +383,7 @@ static const struct x86_cpu_id snc_cpu_ids[] __initconst = {
 	{}
 };
 
-static __init int snc_get_config(void)
+__init int snc_get_config(void)
 {
 	int ret;
 
@@ -433,8 +431,6 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 	unsigned int threshold;
 	u32 eax, ebx, ecx, edx;
 
-	snc_nodes_per_l3_cache = snc_get_config();
-
 	resctrl_rmid_realloc_limit = boot_cpu_data.x86_cache_size * 1024;
 	hw_res->mon_scale = boot_cpu_data.x86_cache_occ_scale / snc_nodes_per_l3_cache;
 	r->mon.num_rmid = (boot_cpu_data.x86_cache_max_rmid + 1) / snc_nodes_per_l3_cache;
-- 
2.25.1

