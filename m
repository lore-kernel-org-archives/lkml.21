Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750943;
	b=FNj1F60L/WQDCgKTDLqp2JTqrRKPHlPmnka87pHiwWzfSJBEUY9axV243/k52EUNPkG3
	 b4MyCdbcbCC0lsfCZ1I9annZ0hz0idc8ZGMXscuMj0sEq6auj8wewp6Rtql8/5PEdWf3o
	 /QBBwjiQslrxdYIN5U76acRKACbfh0L7tb0xXKiJMaIDkGd8GHj+vgp+LHUf2gZgWCYe7
	 0EXf9oeJ0Xd3Fm4hymt8ipvgQZRdy4AZl2/MKdGL7EFDg5Ek/jZb+Ib0aJKnuFw2YWAET
	 nAQaIYunyn6ZZ/SfpHCpokDJjuXie0kRA2502BosCzY5eDuVz2hldY7zxMhvua2YEVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750943;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=red8+vtVBlr03JR9qHryZkavvr1OS7AAMt0Kd68TUGY=;
	b=eiXyVD6KMP1yst/EOdjPE34MSC07k4J7rtfIK1IkG9CT4McP8FnKcqVWZnSbtwb791dW
	 OFCfgLfGWDtalQ/j/FlpTWTBWiuwPyolu9oiO782TSC3ujKEfMCL8Jn2qUDdg0vT8EIMB
	 EefjpIIukbNmPihrMoX1cenEAiMlJ6WhQIcVD5mDbKpfIsrWhOXD1x+yIUYcSQV8iz54M
	 V4SnTF4mjhd520PSuybuoV4hrYYC9281G0Tw/uj+fAG3BVNt8NE/OVznN8Eh89eJ4Is+U
	 vFHTiqhstCK5bpd5cp6y6Iwq4niQU2Yom3vPoD8DIvfeC65dlMSdbfxBwJZQrrzMOpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bGNtTqFz;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C2B606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C2B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bGNtTqFz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=red8+vtVBlr03JR9qHryZkavvr1OS7AAMt0Kd68TUGY=;
  b=bGNtTqFzLcDyWZL9vM4GOf6LhRIQXQE99bD4Gts1UHFFb0FmHKeSDSgH
   uKFpMJkWNoZvfZ9MY7skDCxwTuy59xKlM0t3orwf80yoHYeDD77esSGLb
   GfPsb7+LIu5liFP3vfCd8K4ILa85xkGrqZ6+q7vrQFyi3DsgQSt5wc4RV
   g=;
X-CSE-ConnectionGUID: WCX0K9LKR+6Woysc1EQsyA==
X-CSE-MsgGUID: SSYUZsnrSGuCZXUk/uwOEQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,85,1794870000"; 
   d="scan'208";a="165117744"
Received: from nr-lil-536.grid5000.fr (HELO gros-8.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:28:52 +0100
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
	Barry Song <baohua@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	"Gautham R. Shenoy" <gautham.shenoy@amd.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a cluster domain
Date: Tue,  8 Dec 2026 18:28:18 +0100
Message-Id: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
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
---
 kernel/sched/core.c     |  4 ++--
 kernel/sched/topology.c | 15 ++++++++-------
 2 files changed, 10 insertions(+), 9 deletions(-)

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
index 528897a58aff..4acb0b7a941f 100644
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
@@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
 	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
 
 	sd = lowest_flag_domain(cpu, SD_CLUSTER);
-	if (sd)
+	if (sd) {
 		id = cpumask_first(sched_domain_span(sd));
-
+	} else {
+		sd = rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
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

