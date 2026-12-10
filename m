Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909767;
	b=mKEBBBzNJIVsbJsneMaXmfSIEn2XzwoH9+pUY0LMOJBG/Igv89MrZ1+TQlEWDK77kp1o
	 tP+6oh4wo8q6NbGpczNCaDIUo3m1zheo3JPDVD9pfIVfU+IXoh71NvqdGENIr5kzhvKMz
	 iOVnM0ADD+hl0g5ozilQ4+W4zq5nyv37Ar/etHbZ7YYYDxN4qwu2Rm6QiHSDl/OA5rwuw
	 AInHBqLDQf8dHGboVRYoXqsmSsODdXISXXKTxhIIcKGy/8tPMCexZcvWT/vFPAJ/Z6F3b
	 ygOA0mxg6U65dqya5sC/cWM8Quqj59H043TzmIdAiRab0oPi75UWms/CnfWxiKEwGpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-Ironport-Invalid-End-Of-Message:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wfB/aufFl05p3HHfePsTesKf/G+UGRGje+A16fluqTQ=;
	b=0RUk1hzsPSz6WP5ROZRMRuE7jGvWAYcyeoHZVdIltjMUEia8HVH2vXKCfQd4OJaOezIF
	 zyN02FUWjY+RcMgOdWstNxd3+ZCtNPQ9y5G3NCN/igTz/1GdUjWvAsx46W9+ha6ZYX+xS
	 48prs0MctjuZNoylSCmRWgHGbNuELy5dBYN7H08iYwJtDnx9qjGtcLK1BEZOpJm8AtS+H
	 EIqvqXkhuSjutboHgiMapWphC3vwgmb/s5O/kTs0c2UgmFFIC7TFxuoA9mozFiNIN/mFK
	 leLdEN8V1nT/E8Vhsf8D+iXAMJD9p0SHTIiTVL22EbSlxMGQ+E8RXIKLG9UfxrtvRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OC9a5Nid;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0778606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0778606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OC9a5Nid
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909767; x=1828445767;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wfB/aufFl05p3HHfePsTesKf/G+UGRGje+A16fluqTQ=;
  b=OC9a5NidDBUR44Sy+afXVGIuw1F/CQSKVCryib0d+FXoOwp3Sx19/LIM
   Y5fJuWXGTM8TJvnXdGlVNxO4fCk/9oqYNOXuDfU1grorbVGrQnlG5eyec
   Q5O6CEym2pUkhWIStzGRRuDi9aXZbjV9haDKpaKezC3PFLdQL6jq6XaUP
   XRH97uh5QLg1BfwWBSui3O382UNMw+cZUghVl1gIouzcy9ILA6nk8YBD/
   qnFVzRYd7HlXM7B0hpUADNiTaUTA0jNTInHxCWOpRcoJ/k/MO+mWPqdZY
   FPo/MbML/x3tVEgX8kE3/dhtaUnUAUfaEulsEsZflQGzJLf29FFTTWp4n
   w==;
X-CSE-ConnectionGUID: vtPbiHozTDSUQykRQ8kcZg==
X-CSE-MsgGUID: K3hSkqtOTcmrtnm0H+KFLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891153"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891153"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:07 -0800
X-CSE-ConnectionGUID: FUPdzSHEQGGYcMwou6h0rg==
X-CSE-MsgGUID: 3NiOfS4uSaqGMMri+tS2Cw==
X-Ironport-Invalid-End-Of-Message: True
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699299"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:04 -0800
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
Subject: [PATCH v11 07/13] x86/resctrl: Introduce erdt_cpu_has() and erdt_support()
Date: Thu, 10 Dec 2026 21:24:47 +0800
Message-Id: <55f0fb85cfefd21f82f2da1dd099f91be0343939.1796906740.git.yu.c.chen@intel.com>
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

Introduce erdt_cpu_has() to verify if a specific RDT feature is backed by an
Enhanced RDT (ERDT) table. A feature is only reported as ERDT backed when the
CPU enumerates it via CPUID and firmware describes it in the ERDT table (and its
sub-tables). erdt_cpu_has() also considers userspace input like "rdt=!cmt".
Similar to rdt_cpu_has(), erdt_cpu_has() expects an x86 feature flag as
parameter.

Introduce erdt_support() as a helper called by erdt_cpu_has() to check whether
the ERDT firmware supports a given feature.

erdt_support() deliberately claims no feature yet and returns false. Features
should be added to erdt_support() as their MMIO implementations are introduced.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Move this patch from patch 10 to patch 7, before the ERDT table
  parsing, because erdt_init() now uses erdt_cpu_has(). This patch now
  creates erdt.c and adds it to the Makefile. (Reinette Chatre)
- Changelog: spell out Enhanced RDT (ERDT).

 arch/x86/kernel/cpu/resctrl/Makefile   |  2 +-
 arch/x86/kernel/cpu/resctrl/core.c     | 13 +++++++++++--
 arch/x86/kernel/cpu/resctrl/erdt.c     | 18 ++++++++++++++++++
 arch/x86/kernel/cpu/resctrl/internal.h |  3 +++
 4 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 arch/x86/kernel/cpu/resctrl/erdt.c

diff --git a/arch/x86/kernel/cpu/resctrl/Makefile b/arch/x86/kernel/cpu/resctrl/Makefile
index 273ddfa30836..4f206add01a1 100644
--- a/arch/x86/kernel/cpu/resctrl/Makefile
+++ b/arch/x86/kernel/cpu/resctrl/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 obj-$(CONFIG_X86_CPU_RESCTRL)		+= core.o rdtgroup.o monitor.o
-obj-$(CONFIG_X86_CPU_RESCTRL)		+= ctrlmondata.o
+obj-$(CONFIG_X86_CPU_RESCTRL)		+= ctrlmondata.o erdt.o
 obj-$(CONFIG_X86_CPU_RESCTRL_INTEL_AET)	+= intel_aet.o
 obj-$(CONFIG_RESCTRL_FS_PSEUDO_LOCK)	+= pseudo_lock.o
 
diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index 6e131088a202..10b1b339067f 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -832,9 +832,8 @@ static int __init set_rdt_options(char *str)
 }
 __setup("rdt", set_rdt_options);
 
-bool rdt_cpu_has(int flag)
+static bool apply_rdt_options(int flag, bool ret)
 {
-	bool ret = boot_cpu_has(flag);
 	struct rdt_options *o;
 
 	if (!ret)
@@ -852,6 +851,16 @@ bool rdt_cpu_has(int flag)
 	return ret;
 }
 
+bool rdt_cpu_has(int flag)
+{
+	return apply_rdt_options(flag, boot_cpu_has(flag));
+}
+
+bool erdt_cpu_has(int flag)
+{
+	return apply_rdt_options(flag, boot_cpu_has(flag) && erdt_support(flag));
+}
+
 bool resctrl_arch_is_evt_configurable(enum resctrl_event_id evt)
 {
 	if (!rdt_cpu_has(X86_FEATURE_BMEC))
diff --git a/arch/x86/kernel/cpu/resctrl/erdt.c b/arch/x86/kernel/cpu/resctrl/erdt.c
new file mode 100644
index 000000000000..f4b02be1a765
--- /dev/null
+++ b/arch/x86/kernel/cpu/resctrl/erdt.c
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Enhanced Resource Director Technology (ERDT)
+ *
+ * Copyright (C) 2026 Intel Corporation
+ */
+
+#define pr_fmt(fmt)	"resctrl: ERDT: " fmt
+
+#include <linux/acpi.h>
+#include <linux/resctrl.h>
+
+#include "internal.h"
+
+bool erdt_support(int flag)
+{
+	return false;
+}
diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
index 102c891e1392..d36acfe067bd 100644
--- a/arch/x86/kernel/cpu/resctrl/internal.h
+++ b/arch/x86/kernel/cpu/resctrl/internal.h
@@ -260,4 +260,7 @@ static inline void intel_aet_mon_domain_setup(int cpu, int id, struct rdt_resour
 static inline bool intel_handle_aet_option(bool force_off, char *tok) { return false; }
 #endif
 
+bool erdt_cpu_has(int flag);
+bool erdt_support(int flag);
+
 #endif /* _ASM_X86_RESCTRL_INTERNAL_H */
-- 
2.25.1

