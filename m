Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455053;
	b=mgcumIQoPjzMkcja5BNfdAcZZeUC2AXG3PMCoFplUaPaIIB0YH1pX4avzpMqV68wbWW8
	 /PmZ8KJDFycUhVu/7OfdqThrFG0z2Dxr/Wzi/8A68D7aVd22hr/Fq7v/vz1lKoE3tJUYV
	 5xj8AYxvjRQBhABm6DZfw/Oc1Om8P6AoEJZVMC6wfggFlo5DClMtrYBII2vAQ6h68mlBj
	 bLhIYMvIR5zzrs7qQQgCttCpe1cgSkknhMqxxQLquZVdEE6exdwg6/X3zv78R9xkjnMsz
	 dMGCs9XG8O2bFnVHvkL+uhaaLjbGVMI11FxJtg5iPhZFgC+A8zeFQviFncdTqEx/hHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455053;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O/zhuQwK7UQwlU4AlCJB5DwRaLGnQGvgSC16/SKV3Ns=;
	b=0t5B47hplIJMxstjITkU28K8glkU3xFYnxaWD+kexECR840rF4UPvC9cN7L6DV0x1avr
	 uZG4LKCyPbpULAvlNgsz+9msnANmU4TCBf11Tw1dzrZkg6B4lfyFRCVZlr/R2cRIvi/hn
	 aTPSYrKoeEMEF4rKRfWxYjbIothukHRqaBKnPA+m5giOLwv1WBi4aHoGUdcobf3HSh0sT
	 gaXIpBah034oRZSlJKhfmSpjErgFzGZcgLXQJL/J2LTcUER6ADzeAYXTptYpcRL3+09v+
	 /4s1jAaWIOJLlpViLC+Up6T1IkKEoyUaurRLLPzfTgX7Lv/8JsGpBRy1mskRZlUl7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6zXcext;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA9A606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D6zXcext
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798455052; x=1829991052;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=O/zhuQwK7UQwlU4AlCJB5DwRaLGnQGvgSC16/SKV3Ns=;
  b=D6zXcext0SMaaf0NA8p3edexQateXlFXrV1kV1Xa8EQon/OWmqK+qW0F
   9CJi0Hf/70bT7sfq0J7Ab1SMF2xkiNVcrxD/cprOepJhYdkDbN5GLx8+j
   go6uBtnZUjnTsIorzB46YQf4dmf8ssGXfsb5InVioSDP3wuzh64YDGfWJ
   51jL7ZClqy9PSO0brPknmlbaMWE8P4yLPWghBqu0jfigEc+koal0ccSo+
   77VLdSl7nn8dgDykh74HtZ0VhR+Gjino0bgnxRTpgEnb9lPx7dXNw/EvD
   zkCiNHCyUa7DcfuYEoCHF7+69tmu6Mc5LZGVt7n9gh2siUk4vige0QSdV
   Q==;
X-CSE-ConnectionGUID: 3O0hMAqLTsKrEc4XULpN+A==
X-CSE-MsgGUID: prFoAzPvT1SXjZddoqcelg==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7409578"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7409578"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:50:51 -0800
X-CSE-ConnectionGUID: qPYEuxiwSGu0DTSc6DlWdA==
X-CSE-MsgGUID: fpS6wnMbRYCz788MiNs4jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="22150105"
Received: from fishhawkfalls-rfchamber.iind.intel.com ([10.223.165.159])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 02:50:48 -0800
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
Subject: [RFC PATCH 0/1] sched/fair: prefer highest-capacity idle core on asymmetric-capacity (CAS) systems
Date: Mon, 28 Dec 2026 16:11:08 +0530
Message-ID: <20261228104109.47191-1-vinay.kumar@intel.com>
X-Mailer: git-send-email 2.53.0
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

Hi all,

This RFC adds an opt-in sched_feat, CAS_PREFER_MAX_CAP, to
select_idle_capacity() for asymmetric-capacity (SD_ASYM_CPUCAPACITY,
a.k.a. CAS) domains.

Motivation: select_idle_capacity() returns the first idle CPU found
during the domain scan that is a perfect fit for the waking task's
utilization/uclamp requirements and sits on a fully-idle SMT core (or
is the whole CPU on a !SMT system). This is correct as long as every
CPU within a given fit-tier shares the same capacity - true for
classic big.LITTLE/DynamIQ topologies where all "big" cores (or all
"little" cores) share one capacity value.

It does not hold on some asymmetric-capacity x86 hybrid client
platforms, where nominally-same-type cores can end up with different
actual/max capacity due to per-core frequency/turbo binning (e.g.
intel_pstate's hybrid_set_cpu_capacity() derives capacity from the
per-core HWP_HIGHEST_PERF MSR value, which differs core to core). On
such platforms, select_idle_capacity() can return the first
perfect-fit idle core in scan order even when a higher-capacity,
equally-perfect-fit idle core is idle elsewhere in the same domain,
leaving performance on the table for latency/throughput-sensitive
tasks.

Patch 1 adds a new top rank, ASYM_IDLE_CORE_FITS, to the existing
rank-based idle-capacity scan, gated behind CAS_PREFER_MAX_CAP
(default disabled - no behavior change unless explicitly opted in).
When enabled, a perfect-fit idle core no longer short-circuits the
scan; it is ranked instead, and the existing capacity tiebreak at the
end of the loop picks the highest-capacity CPU among all perfect-fit
idle cores found, rather than just the first one in scan order.

This has been running as an Android-only (ANDROID:) commit in the
Android Common Kernel for internal evaluation on an asymmetric-capacity
x86 hybrid client platform, where enabling it reduced missed-frame/
jank rates and improved frame-time consistency on several
latency-sensitive interactive and gaming workloads, with a modest
reduction in input-event (keypress) latency and a small reduction in
SoC power; no regressions were observed in broader performance, power,
or benchmark validation. Full kernel build (x86_64_defconfig) and
checkpatch --strict both pass clean.

Sending as an RFC rather than a plain PATCH because the capacity
differentiation this relies on - per-core HWP_HIGHEST_PERF (CPPC
highest_perf) values that differ core-to-core at the same nominal core
type - is, as far as I know, specific to current x86 hybrid client
SoCs. I'd like feedback on:

 - Whether this is a generally meaningful/stable enough signal across
   the broader set of CAS-capable topologies (e.g. Arm big.LITTLE/
   DynamIQ, where same-tier cores are not expected to differ in
   capacity) for this ranking to live in core scheduler code, versus
   being better expressed some other way (e.g. restricted to x86, or
   folded into EAS instead of the CAS-only wakeup path).
 - Whether the rank-ordering approach (new ASYM_IDLE_CORE_FITS state
   slotted above the existing ranks) is the right shape for this, or
   whether a different integration point in select_idle_capacity()
   would be preferred.

Not currently Cc'ing anyone beyond what get_maintainer.pl reports for
the touched files; happy to loop in anyone else who should see this.

Vinay Kumar (1):
  sched/fair: add CAS_PREFER_MAX_CAP to pick highest-capacity idle core

 kernel/sched/fair.c     | 123 ++++++++++++++++++++++++++--------------
 kernel/sched/features.h |  10 ++++
 2 files changed, 89 insertions(+), 44 deletions(-)

-- 
2.53.0

