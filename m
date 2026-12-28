Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455073;
	b=wqgrAODJMThQeDGY86gtrMyZD0Gsed9JXyVPI8iaTqCqHSW/PclHBreuIoCniPghHH3G
	 o7m6mEradzpdMxZAmeplX6PiezEHH5VOi6Ko3csDb90X0ZM4eEAqAy23HDHv/5Wnio/2J
	 NndeDxFS7Dc5yvYd+9OEuQlIWRVykWBdSyYWzvVK0OZ2363m1jz1f6isEys7m7W07EhTi
	 vZKyQe4KS2uxW7s0rPJAHDB1zRLgUZNsvaygdXPj+RGNWOqDqSIcqO9IdqH4m77HeGnB+
	 Qh3dI+prb8ztgaPKqOxlHzPc5f/UdftbsmGbO1cHnqNqdgD8JESia9/dJKN3LZbEb4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7bDqD7BI9/7T7v6yu/JHRyb3yHmtvFuGC/3EMtKUyOI=;
	b=J6ZLy1+I6mCyxe5JVnssmXMzw9a0K+gOyy6ZUxTyKEHMQc+SfmufEt7cPRwLXbPmZIWP
	 YcR+a+WxidOQ5GF7CM6qAgiCSjCI26Y2zBfTUpXuJOgWd125itFie4+DRRE1T2QPR+cWK
	 ZKZqLlyVPtoIgtjL5J3AQ1hjHmadzrsND/WI/zhvjv0alvGB+1BYwpWaH1lLdqFhqOT5A
	 5N43aGfsHV1SypobhxC+4ZjTuDiurXpiFU21fYpyZEum2VIPtM0/Ebg+R9eU9/f95c3tP
	 Mx28hNUYPLycBk6JioSKhD5yJItUrwSrjN/H+Cui34iSMv8fuLF7NUfXJEpfuCVs53Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ci+zEPmp;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73DF606A685
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73DF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ci+zEPmp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798455073; x=1829991073;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7bDqD7BI9/7T7v6yu/JHRyb3yHmtvFuGC/3EMtKUyOI=;
  b=ci+zEPmpKlO9RP3w+VYXlEuguqrLK8BOSHxXq4v6R+ftaGRKzEF4V13D
   MDKxmSLAf66TrxjuhqXvV19mueYVhbfCOsQbuziNIzyAUUr8LqdcUv8uL
   RsAkiBoNazQFbbSWKrh0JhEa3K4c1aoFT8AMH3PsxGwM5o1cYxEBzH5R8
   XfahnQf+3oeX0WiTSOODyu0mlxLKe5NgA2u2wE7GtKpv/j/2IItzjsHzS
   J5uOdQR9Pox+aJNmXS0UPdG31ntKoPjYLGEHcyns/ZdYOtnU6Gy2PnMd3
   Y/5wUPx81n9e5dRRYLz4pRgSeSCJ20/vQKSaR+3DzAXCX3DvhF8kJ76Ac
   w==;
X-CSE-ConnectionGUID: oj7udFl2Rm2i7RMhHe5Jlg==
X-CSE-MsgGUID: Q15KluJ4RGyhYP112LMkYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7409589"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7409589"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:51:12 -0800
X-CSE-ConnectionGUID: /asH8sIUShSBTLlHnN6inw==
X-CSE-MsgGUID: S0HmR96XRS2AxTBcSSHrcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="22150165"
Received: from fishhawkfalls-rfchamber.iind.intel.com ([10.223.165.159])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:51:09 -0800
From: Vinay Kumar <vinay.kumar@intel.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Vinay Kumar <vinay.kumar@intel.com>
Subject: [RFC PATCH 1/1] sched/fair: add CAS_PREFER_MAX_CAP to pick highest-capacity idle core
Date: Mon, 28 Dec 2026 16:11:09 +0530
Message-ID: <20261228104109.47191-2-vinay.kumar@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228104109.47191-1-vinay.kumar@intel.com>
References: <20261228104109.47191-1-vinay.kumar@intel.com>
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

select_idle_capacity() scans an asymmetric-capacity (CAS) domain for
an idle CPU that fits a task's utilization and uclamp requirements.
When it finds a CPU that is both a perfect fit and sits on a
fully-idle SMT core (or there is no idle-core concept, e.g. non-SMT), it
returns that CPU immediately instead of continuing the scan.

This is fine as long as every CPU within a given fit-tier has the same
capacity, which holds for classic big.LITTLE topologies where all
"big" cores share one capacity value and all "little" cores share
another. It does not hold on some asymmetric-capacity x86 platforms
(e.g. Intel hybrid client parts), where cores that are nominally the
same type can end up with different actual/max capacity due to
per-core frequency/turbo binning (hybrid_set_cpu_capacity() derives
capacity from the per-core HWP_HIGHEST_PERF MSR value, which can
differ core to core). On such platforms, select_idle_capacity() can
return the first perfect-fit idle core in scan order even when a
higher-capacity, equally-perfect-fit idle core is available elsewhere
in the domain, leaving some performance on the table for
latency/throughput-sensitive tasks.

Add a new rank, ASYM_IDLE_CORE_FITS, gated behind a new sched_feat,
CAS_PREFER_MAX_CAP (default disabled). When the feature is enabled, a
perfect-fit idle core no longer short-circuits the scan; instead it is
assigned the new top rank and the existing capacity tiebreak at the
bottom of the loop picks the highest-capacity CPU among all
perfect-fit idle cores found, rather than just the first one.

The feature defaults to disabled, so there is no behavior change for
existing users of select_idle_capacity() (notably Arm
big.LITTLE/DynamIQ systems) unless explicitly opted in. It is intended
to be enabled on platforms where idle cores at the same fit-tier can
have meaningfully different capacities.

Measured on an asymmetric-capacity x86 hybrid client platform: enabling
this feature reduced missed-frame/jank rates and improved frame-time
consistency in several latency-sensitive interactive and gaming
workloads, along with a modest reduction in input-event (keypress)
latency. Productivity workloads such as video streaming and video
conferencing also showed smoother, more consistent frame delivery,
alongside a small reduction in SoC power. No regressions were observed
in broader performance, power, or benchmark validation with the
feature enabled.

Signed-off-by: Vinay Kumar <vinay.kumar@intel.com>
---
 kernel/sched/fair.c     | 123 ++++++++++++++++++++++++++--------------
 kernel/sched/features.h |  10 ++++
 2 files changed, 89 insertions(+), 44 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..102361525710 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9041,13 +9041,23 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
  * Idle-capacity scan converts util_fits_cpu() outcomes into preference ranks,
  * where lower values indicate a better fit - see select_idle_capacity().
  *
- * A CPU that both fits the task and sits on a fully-idle SMT core is returned
- * immediately and is never assigned one of these ranks. On !SMT every CPU is
- * its own "core", so the early return covers all fits-and-idle cases and the
- * core-tier ranks below become unreachable.
+ * By default, a CPU that both fits the task and sits on a fully-idle SMT
+ * core (or on a !SMT system) is returned immediately and is never assigned
+ * one of these ranks. With the CAS_PREFER_MAX_CAP sched_feat enabled, such a
+ * CPU is instead assigned the ASYM_IDLE_CORE_FITS rank so the scan keeps
+ * going, letting the capacity tiebreak below pick the highest-capacity CPU
+ * among all perfect-fit idle cores instead of just the first one found in
+ * scan order. On !SMT every CPU is its own "core", so the early return (or,
+ * with the feature on, the ASYM_IDLE_CORE_FITS rank) covers all
+ * fits-and-idle cases and the core-tier ranks below become unreachable.
  *
  *   Rank                            Val  Tier    Meaning
  *   ------------------------------  ---  ------  ---------------------------
+ *   ASYM_IDLE_CORE_FITS             -5   core    Idle core; fits util +
+ *                                                uclamp. Only assigned when
+ *                                                CAS_PREFER_MAX_CAP is set;
+ *                                                otherwise this case returns
+ *                                                immediately instead.
  *   ASYM_IDLE_UCLAMP_MISFIT         -4   core    Idle core; capacity fits
  *                                                util but uclamp_min misses.
  *   ASYM_IDLE_COMPLETE_MISFIT       -3   core    Idle core; capacity does
@@ -9071,11 +9081,21 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
  *   ASYM_IDLE_THREAD_UCLAMP_MISFIT (-1) + BIAS -> ASYM_IDLE_UCLAMP_MISFIT   (-4)
  *   ASYM_IDLE_THREAD_MISFIT         (0) + BIAS -> ASYM_IDLE_COMPLETE_MISFIT (-3)
  *
- * ASYM_IDLE_THREAD_FITS (-2) is never rebased because a fully-fitting idle-core
- * candidate early-returns from select_idle_capacity().
+ * ASYM_IDLE_CORE_BIAS deliberately shares its numeric value (-3) with
+ * ASYM_IDLE_COMPLETE_MISFIT: that is what makes the second rebase above
+ * land exactly on it. ASYM_IDLE_CORE_BIAS is only ever used as the addend
+ * in "fits += ASYM_IDLE_CORE_BIAS" above; it is never assigned to fits nor
+ * compared against it as a rank in its own right, so the shared value is
+ * not ambiguous at any comparison site in select_idle_capacity().
+ *
+ * ASYM_IDLE_THREAD_FITS (-2) is never rebased because a fully-fitting
+ * idle-core candidate either early-returns (CAS_PREFER_MAX_CAP off) or is
+ * assigned ASYM_IDLE_CORE_FITS directly (CAS_PREFER_MAX_CAP on) in
+ * select_idle_capacity().
  */
 enum asym_fits_state {
-	ASYM_IDLE_UCLAMP_MISFIT = -4,
+	ASYM_IDLE_CORE_FITS = -5,
+	ASYM_IDLE_UCLAMP_MISFIT,
 	ASYM_IDLE_COMPLETE_MISFIT,
 	ASYM_IDLE_THREAD_FITS,
 	ASYM_IDLE_THREAD_UCLAMP_MISFIT,
@@ -9143,41 +9163,53 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 		 * Perfect fit: capacity satisfies util + uclamp and the CPU
 		 * sits on a fully-idle SMT core, this is a !SMT system, or
 		 * there is no idle core to find.
-		 * Short-circuit the rank-based selection and return
-		 * immediately.
-		 */
-		if (fits > 0 && preferred_core)
-			return cpu;
-		/*
-		 * Only the min performance hint (i.e. uclamp_min) doesn't fit.
-		 * Look for the CPU with best capacity.
-		 */
-		else if (fits < 0)
-			cpu_cap = get_actual_cpu_capacity(cpu);
-		/*
-		 * fits > 0 implies we are not on a preferred core, but the util
-		 * fits CPU capacity. Set fits to ASYM_IDLE_THREAD_FITS
-		 * so the effective range becomes
-		 * [ASYM_IDLE_THREAD_FITS, ASYM_IDLE_THREAD_MISFIT], where:
-		 *    ASYM_IDLE_THREAD_MISFIT - does not fit
-		 *    ASYM_IDLE_THREAD_UCLAMP_MISFIT - fits with the exception of UCLAMP_MIN
-		 *    ASYM_IDLE_THREAD_FITS - fits with the exception of preferred_core
-		 */
-		else if (fits > 0)
-			fits = ASYM_IDLE_THREAD_FITS;
-
-		/*
-		 * If we are on a preferred core, translate the range of fits
-		 * of [ASYM_IDLE_THREAD_UCLAMP_MISFIT, ASYM_IDLE_THREAD_MISFIT] to
-		 * [ASYM_IDLE_UCLAMP_MISFIT, ASYM_IDLE_COMPLETE_MISFIT].
-		 * This ensures that an idle core is always given priority over
-		 * (partially) busy core.
 		 *
-		 * A fully fitting idle core would have returned early and hence
-		 * fits > 0 for preferred_core need not be dealt with.
-		 */
-		if (preferred_core)
-			fits += ASYM_IDLE_CORE_BIAS;
+		 * Without CAS_PREFER_MAX_CAP, short-circuit the rank-based
+		 * selection and return immediately - this is the default,
+		 * unchanged behavior. With CAS_PREFER_MAX_CAP, rank it above
+		 * every other state instead and let the scan continue: the
+		 * capacity tiebreak below then picks the highest-capacity CPU
+		 * among all such perfect fits rather than just the first one
+		 * found in scan order.
+		 */
+		if (fits > 0 && preferred_core) {
+			if (!sched_feat(CAS_PREFER_MAX_CAP))
+				return cpu;
+
+			fits = ASYM_IDLE_CORE_FITS;
+		} else {
+			/*
+			 * Only the min performance hint (i.e. uclamp_min)
+			 * doesn't fit. Look for the CPU with best capacity.
+			 */
+			if (fits < 0)
+				cpu_cap = get_actual_cpu_capacity(cpu);
+			/*
+			 * fits > 0 implies we are not on a preferred core, but
+			 * the util fits CPU capacity. Set fits to
+			 * ASYM_IDLE_THREAD_FITS so the effective range becomes
+			 * [ASYM_IDLE_THREAD_FITS, ASYM_IDLE_THREAD_MISFIT], where:
+			 *    ASYM_IDLE_THREAD_MISFIT - does not fit
+			 *    ASYM_IDLE_THREAD_UCLAMP_MISFIT - fits with the exception of UCLAMP_MIN
+			 *    ASYM_IDLE_THREAD_FITS - fits with the exception of preferred_core
+			 */
+			else if (fits > 0)
+				fits = ASYM_IDLE_THREAD_FITS;
+
+			/*
+			 * If we are on a preferred core, translate the range of fits
+			 * of [ASYM_IDLE_THREAD_UCLAMP_MISFIT, ASYM_IDLE_THREAD_MISFIT] to
+			 * [ASYM_IDLE_UCLAMP_MISFIT, ASYM_IDLE_COMPLETE_MISFIT].
+			 * This ensures that an idle core is always given priority over
+			 * (partially) busy core.
+			 *
+			 * A fully fitting idle core would have returned early (or been
+			 * assigned ASYM_IDLE_CORE_FITS above) and hence fits > 0 for
+			 * preferred_core need not be dealt with here.
+			 */
+			if (preferred_core)
+				fits += ASYM_IDLE_CORE_BIAS;
+		}
 
 		/*
 		 * First, select CPU which fits better (lower is more preferred).
@@ -9192,9 +9224,12 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 	}
 
 	/*
-	 * A value in the [ASYM_IDLE_UCLAMP_MISFIT, ASYM_IDLE_COMPLETE_MISFIT]
-	 * range means the chosen CPU is in a fully idle SMT core. Values above
-	 * ASYM_IDLE_COMPLETE_MISFIT mean we never ranked such a CPU best.
+	 * A value in the [ASYM_IDLE_CORE_FITS, ASYM_IDLE_COMPLETE_MISFIT]
+	 * range means the chosen CPU is in a fully idle SMT core (the
+	 * ASYM_IDLE_CORE_FITS end of that range is only reachable with
+	 * CAS_PREFER_MAX_CAP, since otherwise that case returns early).
+	 * Values above ASYM_IDLE_COMPLETE_MISFIT mean we never ranked such a
+	 * CPU best.
 	 *
 	 * The asym-capacity wakeup path returns from select_idle_sibling()
 	 * after this function and never runs select_idle_cpu(), so the usual
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 8f0dee8fc475..ffd28904b587 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -142,3 +142,13 @@ SCHED_FEAT(LATENCY_WARN, false)
  */
 SCHED_FEAT(NI_RANDOM, true)
 SCHED_FEAT(NI_RATE, true)
+
+/*
+ * On asymmetric-capacity (SD_ASYM_CPUCAPACITY) domains, select_idle_capacity()
+ * stops at the first idle CPU that fits the task on a fully-idle core. When
+ * enabled, continue scanning past the first such core and use the existing
+ * capacity tiebreak to pick the highest-capacity idle core instead. Useful on
+ * platforms (e.g. Intel hybrid client parts) where idle cores at the same
+ * fit-tier differ in actual capacity.
+ */
+SCHED_FEAT(CAS_PREFER_MAX_CAP, false)
-- 
2.53.0

