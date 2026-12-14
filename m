Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266574;
	b=cNe+7JRguUwbSYEyyON2QA6DSAJ42rL6WNis+V+MVoMmvDN3ZVN0T+OfapLBWjWmKYcA
	 KZc3zvcWsfTbfHpfdEEF4hK2UTmlZ8gg1IH9jitKVzKJWgakxxDIOGn2wKk2X7S53EUaT
	 qV8x3UrHmX2mfQcMCmxdk5RYaf/bof91C+azHCir6j/nFxMHs/fHKfzHbfleaThkhcHU6
	 L1s85Hpzlf5MfnfurA7Ohm1o/AHGm1sNUNIfZhyWwU9MK/BDE3vfgszJ0X8aUzecHVtyi
	 Bo3kJHgDSRw1yRmBSIufQRmx9bdiwGxu+bCzgLfItARDeQcQVOhZgkYWl9n16xuFTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266574;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ux19dI6VkD9HK5TqSjrlazusYu4pHSjZSiQ0MYgjGTg=;
	b=PPLAhUn9EMBxYRofNZYLrkj0g/9/x1EK8a+ZWi0WMw/Cs9UIOuf5SezhOMwNCMYdCLFr
	 eoMiLGZFyRh4ux6QmYfiq4qjisdeGjaQpFJkBHg86dSYJaT1qZUzBTLBdjSHzOmmCi+kB
	 6KWsYIdLhcjpxD2hG80R+Ygna5hvYt7lu/68fdp+wSPIMCrdmsCqjDuVJlZeVLrhe2DW2
	 cJrjcMLmfUk89njTvVGzNvKpfB8QixD5EKcJkOmN4gsg5GUZK8EBRcw6ZiiUv4S7qZ5qf
	 uRMES2BRXN/HEE+PSUEKDfBVZUmCIXce5fD+CREmqQM707eYZLDZu9GTAicG7Nnxf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=i9favMzE;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE66C606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE66C606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=i9favMzE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ux19dI6VkD9HK5TqSjrlazusYu4pHSjZSiQ0MYgjGTg=;
  b=i9favMzEa/a+bTpLj9X0K3yngBR02sgDVNQr/gEaucMO+rZAMILsrw8M
   Muxp3L+nTbyCzRiZ3yLDSoEbHw93T+Jl3ueIXdnjIzDSg+l+b9N3I6u0F
   0l2YeMhqvGixeFxWO0BSSXe+SUPpj5lh84O9KPKwlWbG0KHJ38mlPc1bV
   M=;
X-CSE-ConnectionGUID: 6tKwsQ75R0aQ7H0zl6VFDQ==
X-CSE-MsgGUID: fqK85XovTFOtq4a/NXv8Jw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; 
   d="scan'208";a="165647251"
Received: from nr-lil-536.grid5000.fr (HELO gros-106.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 17:42:50 +0100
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
	"Gautham R. Shenoy" <gautham.shenoy@amd.com>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Barry Song <baohua@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Tim Chen <tim.c.chen@linux.intel.com>
Subject: [PATCH v3] sched/topology: Fix sd_share_id of CPUs without a cluster domain
Date: Mon, 14 Dec 2026 17:42:21 +0100
Message-Id: <20261214164220.533352-1-keisuke.nishimura@inria.fr>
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
Suggested-by: Tim Chen <tim.c.chen@linux.intel.com>
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
For the second issue, this change may affect performance because the
result of select_idle_sibling() changes. However, I don't have access to
high-performance machines such as Alder Lake, so I have not tested the
performance on them.

v2:
- Use the SMT sibling mask for the fallback, as suggested by Tim.

v3:
- Document why the SMT fallback is limited to the base domain's span.
---
 kernel/sched/core.c     |  4 ++--
 kernel/sched/topology.c | 20 +++++++++++++-------
 2 files changed, 15 insertions(+), 9 deletions(-)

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
index 528897a58aff..7f5f2fdd392f 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -702,12 +702,11 @@ static void update_top_cache_domain(int cpu)
 {
 	struct sched_domain_shared *sds = NULL;
 	struct sched_domain *sd;
-	int id = cpu;
 	int size = 1;
+	int id;
 
 	sd = highest_flag_domain(cpu, SD_SHARE_LLC);
 	if (sd) {
-		id = cpumask_first(sched_domain_span(sd));
 		size = cpumask_weight(sched_domain_span(sd));
 
 		/* If sd_llc exists, sd_llc_shared should exist too. */
@@ -720,13 +719,20 @@ static void update_top_cache_domain(int cpu)
 	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
 
 	sd = lowest_flag_domain(cpu, SD_CLUSTER);
-	if (sd)
+	if (sd) {
 		id = cpumask_first(sched_domain_span(sd));
-
+	} else {
+		sd = rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
+		/*
+		 * Use the span of the base domain (rq->sd) to keep the
+		 * fallback ID within this CPU's sched domain partition
+		 * when SMT siblings are split across partitions.
+		 */
+		id = sd ? cpumask_first_and(cpu_smt_mask(cpu), sched_domain_span(sd)) : cpu;
+	}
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

