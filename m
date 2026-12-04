Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397192;
	b=rUkGTvzjHrRxp+fJS04idfqN3+03tINJt4ldi1y60WQ6tsBX22wSI7GJuTRd4eqVLoLv
	 yh5WbH06nsIJrYX5ymcKyJ/+/KxPqL0MJ66IjbcWJMB8uu9HK7PnpjDAyQ6BwS5obEnfV
	 3q1bHUC5UjKYEEzZNUTnxsz+Ch5DKaqQbKqmYTLeA7AujnKvg4i+c8Cpii+CYyysJ021o
	 kvoqz7CSEC7vayJg+oFhREzunX3JQrbaUh5hNszpt9eRDiAcOnWJcdIbhwG2R3BtqUy4g
	 UcaRHVISOBe1WCG1qjTj1UYUKIFextfIs+yr9mxJYBBkdvavGsnl3hn6W7L41G4JnIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xppEgpoPTVn1bu+P83GI7eAXDmuvpuGnHFgHFWQDCkQ=;
	b=3EhT1T7G7Af4d2YrSiZ++gJksoB/SWcpf5GHwXLkLLzH73pYMIoaH23z4C9phziMc/VA
	 G8wtD+jFvftWBnXJtyU55HabyL+7LIL+f6Eu31Bn9CtkMB1iREvktz1cwt9+7NVw54P22
	 aux7jhpgavGUw/eJU3vxamdFnxRg4DckWg3itpKycPNiZgNcas/rUftLC2si0jo/YeHu/
	 ICSZ6YE2ZEHbcJdbMJF3S9NWEtF6q4o9lTR3CoL5hyp+G2vFNeaTNfkgQtE/RvKYMIDOr
	 +zxTciCCaZa5WKPUR0RxESz5IeeoRCbatEfEmrfKPSZKa83jk4kjEH+GiAK7YzfQ7vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SflMvjZP;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAFA606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FAFA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SflMvjZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xppEgpoPTVn1bu+P83GI7eAXDmuvpuGnHFgHFWQDCkQ=;
  b=SflMvjZPyWHYtGrkj2GQdD+M4YXTJB7gkCiwkD/CpPFH4u/3RgNoQExd
   BIqVlVXf4AzUkJ3C+jEY+2HLPNZ2lIN4fmSHf71eBeJFLRBjVRmCPKepI
   W9pHlFWg5LiVIZN7LkUa95MWFYk1f30Uh4zj4IcaRBecesKvKaJSd3HZV
   Q=;
X-CSE-ConnectionGUID: v9NbCoOhTuaq/wJYMjMk3g==
X-CSE-MsgGUID: e5/3DGgLRoKBsizo+hwZBw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,78,1794870000"; 
   d="scan'208";a="164792517"
Received: from nr-lil-536.grid5000.fr (HELO gros-110.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 16:13:00 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Barry Song <baohua@kernel.org>,
	"Gautham R. Shenoy" <gautham.shenoy@amd.com>,
	linux-kernel@vger.kernel.org
Cc: Barry Song <song.bao.hua@hisilicon.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] sched/topology: Fix sd_share_id of CPUs without a cluster domain
Date: Fri,  4 Dec 2026 15:52:54 +0100
Message-Id: <20261204145254.145557-1-keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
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

When two CPUs have the same sd_share_id, the CPUs should share their
resources. If a CPU has no cluster domain, the id falls back to the
first CPU in the LLC. This id is only used by cpus_share_resources(),
whose callers check sched_cluster_active first. The current
implementation has two issues.

First, if a CPU has no cluster domain but there are clusters in the
same LLC, the id may be the same as that of one of those clusters.
Consider the situation (CPU 7 is isolated/offline):

  CPU                    0   1   2   3   4   5   6   7
  L2 (hardware)         [------][------][------][------]
  cluster domain        [------][------][------]
  LLC domain            [--------------------------]
  sd_share_id (current)  0   0   2   2   4   4   0
  sd_share_id (patch)    0   0   2   2   4   4   6

Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
uses the first CPU in the LLC as sd_share_id, because the cluster domain
degenerates into the SMT domain. Then, cpus_share_resources() returns
true for two CPUs that do not share an L2.
Consider the situation (e.g., Alder Lake):

  CPU                    0   1   2   3   4   5   6   7
  L2 (hardware)         [------][------][--------------]
  SMT domain            [------][------]
  cluster domain                        [--------------]
  LLC domain            [------------------------------]
  sd_share_id (current)  0   0   0   0   4   4   4   4
  sd_share_id (patch)    0   0   2   2   4   4   4   4

Fix the two issues by using:
 - the first CPU in the cluster, if available,
 - the first CPU in the SMT, if available,
 - its own CPU ID.

The ids on non-cluster machines change too, but should not change the
behavior. This is because cpus_share_resources() is not called there.

This issue was found through random testing on QEMU. I used coding
agents to help write this patch.

Fixes: b95303e0aeaf ("sched: Add cpus_share_resources API")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
For the second issue, this change may affect performance because the
result of select_idle_sibling() changes. However, I don't have access to
an Alder Lake machine, so I have not tested the performance on it.
---
 kernel/sched/core.c     | 4 ++--
 kernel/sched/topology.c | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ea89471d4743..8eaa79ff6bda 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4098,8 +4098,8 @@ bool cpus_share_cache(int this_cpu, int that_cpu)
 }
 
 /*
- * Whether CPUs are share cache resources, which means LLC on non-cluster
- * machines and LLC tag or L2 on machines with clusters.
+ * Whether CPUs are in the same cluster or, without a cluster domain, the
+ * same SMT core.
  */
 bool cpus_share_resources(int this_cpu, int that_cpu)
 {
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index 528897a58aff..d53eefd1d489 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -707,7 +707,6 @@ static void update_top_cache_domain(int cpu)
 
 	sd = highest_flag_domain(cpu, SD_SHARE_LLC);
 	if (sd) {
-		id = cpumask_first(sched_domain_span(sd));
 		size = cpumask_weight(sched_domain_span(sd));
 
 		/* If sd_llc exists, sd_llc_shared should exist too. */
@@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
 	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
 
 	sd = lowest_flag_domain(cpu, SD_CLUSTER);
+	if (!sd)
+		sd = lowest_flag_domain(cpu, SD_SHARE_CPUCAPACITY);
+
 	if (sd)
 		id = cpumask_first(sched_domain_span(sd));
 
 	/*
-	 * This assignment should be placed after the sd_llc_id as
-	 * we want this id equals to cluster id on cluster machines
-	 * but equals to LLC id on non-Cluster machines.
+	 * The first CPU of the cluster domain, or of the SMT domain
+	 * without one, or the CPU itself.
 	 */
 	per_cpu(sd_share_id, cpu) = id;
 
-- 
2.34.1

