Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909755;
	b=FlSaF7deipOuXVA/kl90mfIiSXV3sSr/KyM7yY5gSTSwhsW7CV+CU6rRyBU4mfkAFFAo
	 TJCzJKk8OTOTZcs9uz2IGZotWGbJfkFrGQswu/nPIDAksqA4H+R03iUdmMcrRk9GTejOr
	 D3vDvv/Qzv3DAEzMmhwhucPb/9Mjuz9o/opBuPvAlzb+TxHesNumKP2qVgOOKYMYP+Pu+
	 gKzjxZJG5FfGx+PGxHXwIYLLxQa62QLZ78XEvKhneKqO2xmZBXRz9MDYE89pg9OcVyS8d
	 FXu8RqBKOZDcI4Zsui8JPhSviCU3pW2wS6ERTF3tLn8Q7WYM0BhmesTuCYnjZwFOmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909755;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mBeMK0Q2VVkPtUzgceo5a9HdwZgBBI4FXmOYBPOM2ss=;
	b=c/i97a1zjU5CTNQHVxEBeMXgJ1V6iAs0+4wahfbQH7f2Wr0LPkwQziM6JRnMRiDS2MXE
	 cNM/Uedu1QrHW3r6uBKsXhG29EO12cMi/ppkl3brjuHESDxj59I/lOZGhZUIpxDRjqdFi
	 xT/AXAlIxvNLFivHOiH45KXTEpNsb3WvU9oEkwfM0PoFgs7gx/7Fr4AMNF4wZ4XyzJQCu
	 UCBV3g4xnnrzg4USlUthaM7Z6f4wM5jJtSLpp1usE1X15NYPx0nvu8/GZ49mmZDB+XlOh
	 1SAILMsUgKQj5ywGv3Iv5FKS0Qt9VJcM0H8rVTwT+UaYNijhMoqYQEkYKpLny0wIu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbFN9V4e;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89656606A330
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89656606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbFN9V4e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909755; x=1828445755;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mBeMK0Q2VVkPtUzgceo5a9HdwZgBBI4FXmOYBPOM2ss=;
  b=MbFN9V4eO5TsxsnPfE7XH4XuaRv9MsyC/4LWMDD1p9DkygqD0rsHCvUr
   yV6UV4NsxfF9sXnscRtRxPcPEqAIDqar8ZgfM6MCTif69ZXPB/DU2fDPs
   z5C1h/mN/WJ30CA27hqQT1gTgm3voiL+VuTJMBEWCR7cILRPods8Tjp4B
   Dm6dMVbw5j/aVB9IOxTtATOFcYKluMeK1pkcgoLaBxTw2i2BYALErYwPO
   /rbc6O6JODSNcAUNGrb0qBPVJSW6glH62cV2sbRi9RaBplsw4e9cDsevT
   MnIFQtkDVoN2iKm6lQRPbuTKTXJlBX44ZXgsx/T0qIdXpItcQsyKRmldv
   Q==;
X-CSE-ConnectionGUID: hdq6VR7+R1GIET/utEpgMQ==
X-CSE-MsgGUID: j0DddqGtTci9dIb24zh9NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891097"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891097"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:35:54 -0800
X-CSE-ConnectionGUID: +3MltANhRmajK+P1/90X0w==
X-CSE-MsgGUID: W7FcgsrXSvmi1ZbN+g/Sbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699192"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:35:51 -0800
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
Subject: [PATCH v11 03/13] fs/resctrl: Do not invoke smp_processor_id() in preemptible context
Date: Thu, 10 Dec 2026 21:24:43 +0800
Message-Id: <37c363d0e934359adf560b5837d9125c415bac2a.1796906740.git.yu.c.chen@intel.com>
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

From: Tony Luck <tony.luck@intel.com>

An event flagged with mon_evt::any_cpu is read directly in preemptible task
context instead of being dispatched to a CPU of the monitoring domain. Only the
Intel Application Energy Telemetry (AET) events set this flag, and they all
belong to the PERF_PKG resource rather than to L3. An any_cpu L3 event is thus
unexpected, so __mon_event_count() rejects it with WARN_ON_ONCE(). This lets the
L3 read paths call smp_processor_id() unconditionally to check that the current
CPU belongs to the domain being read.

MMIO-based LLC occupancy counters can be read from any CPU, so the L3 read paths
have to tolerate an any_cpu event. Move that check into a helper which returns
early for any_cpu events, avoiding smp_processor_id() in preemptible context.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Move this patch from patch 9 to patch 3, right after the other
  fs/resctrl change, as it does not depend on any earlier patch.
  (Reinette Chatre)
- Changelog: spell out Intel Application Energy Telemetry (AET) and state
  that all AET events belong to the PERF_PKG resource, so an any_cpu L3
  event is unexpected. (Reinette Chatre)

 fs/resctrl/monitor.c | 47 +++++++++++++++++++++++++++++++-------------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..5bc9e4d5a2d6 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -422,9 +422,36 @@ static void mbm_cntr_free(struct rdt_l3_mon_domain *d, int cntr_id)
 	memset(&d->cntr_cfg[cntr_id], 0, sizeof(*d->cntr_cfg));
 }
 
+/**
+ * cpu_can_read_event() - Check if the current CPU can read the event.
+ * @rr: The rmid_read structure containing event and domain information.
+ *
+ * Context: Preemptible process context when @rr->evt->any_cpu is set.
+ *          Non-migratable process context (via smp_call_on_cpu()) or
+ *          non-preemptible context (via smp_call_function_any()) when
+ *          the event must be read on a specific CPU.
+ * Return: true if the current CPU can read this event, false otherwise.
+ */
+static bool cpu_can_read_event(struct rmid_read *rr)
+{
+	int cpu;
+
+	/* Any CPU is OK for this event */
+	if (rr->evt->any_cpu)
+		return true;
+
+	cpu = smp_processor_id();
+
+	/* Single domain. Must be on a CPU in that domain. */
+	if (rr->hdr)
+		return cpumask_test_cpu(cpu, &rr->hdr->cpu_mask);
+
+	/* Summing domains that share a cache, must be on a CPU for that cache. */
+	return cpumask_test_cpu(cpu, &rr->ci->shared_cpu_map);
+}
+
 static int __l3_mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 {
-	int cpu = smp_processor_id();
 	u32 closid = rdtgrp->closid;
 	u32 rmid = rdtgrp->mon.rmid;
 	struct rdt_l3_mon_domain *d;
@@ -457,11 +484,6 @@ static int __l3_mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 		return 0;
 	}
 
-	/* Reading a single domain, must be on a CPU in that domain. */
-	if (!cpumask_test_cpu(cpu, &d->hdr.cpu_mask)) {
-		rr->err = -EIO;
-		return -EINVAL;
-	}
 	if (rr->is_mbm_cntr)
 		rr->err = resctrl_arch_cntr_read(rr->r, d, closid, rmid, cntr_id,
 						 rr->evt->evtid, &tval);
@@ -479,7 +501,6 @@ static int __l3_mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 
 static int __l3_mon_event_count_sum(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 {
-	int cpu = smp_processor_id();
 	u32 closid = rdtgrp->closid;
 	u32 rmid = rdtgrp->mon.rmid;
 	struct rdt_l3_mon_domain *d;
@@ -497,12 +518,6 @@ static int __l3_mon_event_count_sum(struct rdtgroup *rdtgrp, struct rmid_read *r
 		return -EINVAL;
 	}
 
-	/* Summing domains that share a cache, must be on a CPU for that cache. */
-	if (!cpumask_test_cpu(cpu, &rr->ci->shared_cpu_map)) {
-		rr->err = -EIO;
-		return -EINVAL;
-	}
-
 	/*
 	 * Legacy files must report the sum of an event across all
 	 * domains that share the same L3 cache instance.
@@ -538,7 +553,11 @@ static int __mon_event_count(struct rdtgroup *rdtgrp, struct rmid_read *rr)
 {
 	switch (rr->r->rid) {
 	case RDT_RESOURCE_L3:
-		WARN_ON_ONCE(rr->evt->any_cpu);
+		if (!cpu_can_read_event(rr)) {
+			rr->err = -EIO;
+			return -EINVAL;
+		}
+
 		if (rr->hdr)
 			return __l3_mon_event_count(rdtgrp, rr);
 		else
-- 
2.25.1

