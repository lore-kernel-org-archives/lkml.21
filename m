Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909751;
	b=4A9sl8wgzZDC3H2meOwJhiGR5ScABacA5qCzaRtBi+h0geN4niY/xj3waGoT4Dl2zyms
	 SIhsN+mHRim3AqwTOB1RQoXuszrLFMudSpb6D7e1fDnfpQOF/l4kbEZJd5+0ogxnuVcc+
	 KdlDAUoREn4W2fAJB1RrcXKdnWJpFFRUKQTlLfA7kXj6zdlCPjwDSgg7jqE1+EL5QP2EA
	 tZdcDdeJil8L2toL10rGgFYIUJMfzwOYyxkeX74ISSzOcq6Hk3YXWk3Jff16U1i9Jjpxy
	 wB7fn+AXrGnP7AhquvlBv9f5IjB1yKbDh0LK5DU04e1gmG7wAVue+JZgbM5+t53fzxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bKxnLezPVxUiSZIWCEca0AdTd1I9VMEnIo2Xv4Ivy/A=;
	b=ak4YOj+lxhIcFpm7hJUKRYd06axZ2yTlf1DmSUK3B15QCLBXVU3AUSFRiO1a1o8F29c9
	 Aa5Ef8Vm9u2Ht/QjMtCiFj6NnJe192Vkno65Jl+StDm75CotT9u2/RyWSol6PPGt3wyzl
	 R0YXE72l98FoIDncuqwoxbPFSYTqn79vXTytJlEDPA62cn1ICTnulxJU3au6azHM7UH2G
	 9WcO+QopPfGkrTkgkLVsWyU1FcBsT+0wl7nF2e6rGpJZhAzvxqwLscRyX6j4rFDD774YM
	 miLeOUibPUCO80qn2EzmXAvUdxlRpEcOURfG13IdCvdSMVm17a1DT3Yy3DC3Rz6/t3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MBlVCwpE;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453A8606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MBlVCwpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909751; x=1828445751;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bKxnLezPVxUiSZIWCEca0AdTd1I9VMEnIo2Xv4Ivy/A=;
  b=MBlVCwpEoy2wilkEzyDL4vHywG07seBZAtbj/f0u065PpSYXZybrX55e
   IPznowK5nGTeJIyQD+UkPNd6CGJ2Am8Ziqj1CxWCb0MjcIDHqHUKiC8kL
   uC3rsjTp5z+Iqf1jg2o50VoZT97Ga731fIuFkjSPfsJ0FrzTTK5lhNv+I
   AaFpd7+Kyl6gwIBNPWv9GiexfqrKi/c4qpCkLiCaLM1DSa4zZcrCGOfQW
   N9rkBsBUjcvalknT/Hzmf8wyS0qdwBijwZVMpS3yqoqP90mHCcxV5IBFM
   4xv7cYxTilkZonKWQ/iGzZoLNB7ms4Z5nI0PaGJ2u13LimqlhtQoFKXQU
   w==;
X-CSE-ConnectionGUID: 67oneVkSTg6Sm+vlSb4llA==
X-CSE-MsgGUID: jSEBejNIRSSLbbSOK+m+Ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891086"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891086"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:35:51 -0800
X-CSE-ConnectionGUID: uRY+7iQuRKmrioJ8mQHw/Q==
X-CSE-MsgGUID: GpNR8qLaSyG/dcwssppN0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699162"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:35:48 -0800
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
Subject: [PATCH v11 02/13] arm,x86,fs/resctrl: Move resctrl_arch_round_mon_val() out of line
Date: Thu, 10 Dec 2026 21:24:42 +0800
Message-Id: <b65a41c254711973d5b140f0cd49e765308cecd1.1796906740.git.yu.c.chen@intel.com>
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

resctrl_arch_round_mon_val() is an inline function in the x86 and MPAM
architecture headers. It is only called during resctrl initialization and when
user space writes "max_threshold_occupancy", neither of which is a hot path that
benefits from inlining.

Upcoming ERDT support needs resctrl_arch_round_mon_val() to consult
ERDT-specific state. Keeping it inline would force ERDT prototypes into the x86
asm header, fragmenting the ERDT code into a header where it does not belong.

In preparation for ERDT support, declare resctrl_arch_round_mon_val() with the
other architecture interfaces called by resctrl so that resctrl no longer forces
architectures to implement it inline in a header. Move the x86 and MPAM
implementations out of their headers.

No functional change.

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Acked-by: Ben Horgan <ben.horgan@arm.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Changelog: reword the last paragraph to describe the change at a high
  level instead of narrating the diff. (Reinette Chatre)
- Add Reinette's Reviewed-by.

 arch/x86/include/asm/resctrl.h        | 9 ---------
 arch/x86/kernel/cpu/resctrl/monitor.c | 9 +++++++++
 drivers/resctrl/mpam_resctrl.c        | 5 +++++
 include/linux/arm_mpam.h              | 5 -----
 include/linux/resctrl.h               | 1 +
 5 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcdcfd87..738de74235bd 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -130,15 +130,6 @@ static inline void __resctrl_sched_in(struct task_struct *tsk)
 	}
 }
 
-static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
-{
-	unsigned int scale = boot_cpu_data.x86_cache_occ_scale;
-
-	/* h/w works in units of "boot_cpu_data.x86_cache_occ_scale" */
-	val /= scale;
-	return val * scale;
-}
-
 static inline void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid,
 							    u32 rmid)
 {
diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index 3fcc1947de8c..b954371e00e1 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -417,6 +417,15 @@ static __init int snc_get_config(void)
 	return ret;
 }
 
+unsigned int resctrl_arch_round_mon_val(unsigned int val)
+{
+	unsigned int scale = boot_cpu_data.x86_cache_occ_scale;
+
+	/* h/w works in units of "boot_cpu_data.x86_cache_occ_scale" */
+	val /= scale;
+	return val * scale;
+}
+
 int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 {
 	unsigned int mbm_offset = boot_cpu_data.x86_cache_mbm_width_offset;
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..3576dde8608e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -143,6 +143,11 @@ void resctrl_arch_pre_mount(void)
 {
 }
 
+unsigned int resctrl_arch_round_mon_val(unsigned int val)
+{
+	return val;
+}
+
 bool resctrl_arch_get_cdp_enabled(enum resctrl_res_level rid)
 {
 	return mpam_resctrl_controls[rid].cdp_enabled;
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..f8fcdc7e7a63 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -76,11 +76,6 @@ static inline void resctrl_arch_disable_mon(void) { }
 static inline void resctrl_arch_enable_alloc(void) { }
 static inline void resctrl_arch_disable_alloc(void) { }
 
-static inline unsigned int resctrl_arch_round_mon_val(unsigned int val)
-{
-	return val;
-}
-
 /**
  * mpam_register_requestor() - Register a requestor with the MPAM driver
  * @partid_max:		The maximum PARTID value the requestor can generate.
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5190..7338226b67a2 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -411,6 +411,7 @@ static inline u32 resctrl_get_default_ctrl(struct rdt_resource *r)
 u32 resctrl_arch_get_num_closid(struct rdt_resource *r);
 u32 resctrl_arch_system_num_rmid_idx(void);
 int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid);
+unsigned int resctrl_arch_round_mon_val(unsigned int val);
 
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
-- 
2.25.1

