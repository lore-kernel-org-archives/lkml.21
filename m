Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909947;
	b=FdYg0N0tvRhwZnUiGjEWHvy7xpgp79lg0PMmF2d2Gq8Zr9mEc+w/Ck1tAwQNab5jjIDC
	 e5uCHA1OkW8eAELHbFi6C1qi3jLN9EFAE9Ot3znGtnGrrwr0XIPDZsfrspWMJSpCMVVMA
	 2fnkwVyLw2Y/dmrg0gPkvwqRr0se0qEXXMMHY88yBmfE3bhOWOHBVVp4VD0Y55ZZENXDQ
	 FaTtHl/EMWYkfCOBG0dauZjNOSTx4zbKxXAfKENIy0CPA16M7LhF0AkKl9tXoA2gdGv/C
	 39LZWNDXG2uh8pvg3T3HqRDWpq/x3F0jeTeSJ6zFGAq1FQatVtNnuJOENW1uz/VDwng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909947;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Sl80hVb0HWRShlHouUnanBwWpxCXkjZGs7Ii4Y+GU7U=;
	b=APkkyxCnavhVvsdw+2QkJuY3g6tUiv7rlnQxTqymGFaXcv3OxR8zDoY1guxQ+c2UKgyZ
	 HpIaEgA7IJzuuOOnz3U9u9kuTydggPr2sa63Kuwmn/gs6TapJTTGeFhZOdCQuoUM8smmu
	 cOLc2yu8nSKuMq9vbZ2S6LYudem4Y/fEb7HSaL/RTezYCf2SXLdCmsCA5HVd/JbBHR9Y4
	 8V1kr0rvrQFYzLsD9dGmhjxlf4Y5WfLgPNB0E75enIEalbxRECXEoB51nq1rGhfwkmNj1
	 9aCZ+vK0Z7ssaNR4P6iB6Q/P4TKS7RFuEcjisCwVMsChlTBMvwwz6/IwqQSRyJGUQBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6F8606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A6F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 57728832fdb711f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a2d1e335-66c6-4477-952b-d7aca7d31bc0,IP:-15
	,URL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-40
X-CID-INFO: VERSION:1.3.19,REQID:a2d1e335-66c6-4477-952b-d7aca7d31bc0,IP:-15,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-40
X-CID-META: VersionHash:7db8b62,CLOUDID:7a2194aea7de5086b1715d8ca03c4dc4,BulkI
	D:261222112533I8CSE35I,BulkQuantity:0,SF:19|66|72|78|102|127|865|898,TC:ni
	l,Content:0|15|50|99,EDM:-3,IP:1,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC
	:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FSD,TF_CID_SPAM_IBB
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 57728832fdb711f19a56ed5b684f684d-20261222
X-User: limuzi@kylinos.cn
Received: from lmz-pc [(123.150.8.42)] by mailgw.kylinos.cn
	(envelope-from <limuzi@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 417308380; Tue, 22 Dec 2026 11:25:31 +0800
From: limuzi <limuzi@kylinos.cn>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Valentin Schneider <vschneid@redhat.com>
Subject: [RFC PATCH] arch_topology: Keep MC/CLS masks within the NUMA node
Date: Tue, 22 Dec 2026 11:25:28 +0800
Message-ID: <179790992896.1337878.12157455470055895687@kylinos.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

A QEMU guest can be started with 96 possible CPUs, 92 online CPUs,
two sockets with 48 cores each, and two NUMA nodes covering CPUs
0-45 and 46-91.  PPTT then describes socket0 as CPUs 0-47 and
socket1 as CPUs 48-95, while SRAT describes node1 as CPUs 46-91.
CPUs 46-47 therefore belong to socket0 but to node1.

cpu_coregroup_mask() picks the smallest of the NUMA node, the
package siblings and the LLC siblings for each CPU independently.
For this topology it returns 0-45 for CPUs 0-45 (node fallback),
46-91 for CPUs 46-47 (node fallback) and 48-91 for CPUs 48-91
(package subset).  The MC masks 46-91 and 48-91 partially overlap,
which topology_span_sane() rejects before building the sched
domains.  build_sched_domains() then aborts, leaving the system
without any sched domain and therefore without load balancing.

Keep node-clipped copies of the MC and CLS masks for the scheduler.
The intersection with the local NUMA node guarantees that non-NUMA
masks are either identical or disjoint, while the sysfs topology
still exposes the hardware package/cluster masks unchanged.

Reproducer:
  qemu-system-aarch64 -M virt,gic-version=3 -cpu host -m 4G \
    -smp 92,maxcpus=96,sockets=2,cores=48,threads=1 \
    -numa node,nodeid=0,cpus=0-45 -numa node,nodeid=1,cpus=46-91 ...

Without the fix the guest warns in build_sched_domains
(topology_span_sane), /proc/schedstat has no domain lines and 96
busy loops all run on CPU0.  With the node-clipped masks the
non-NUMA masks are 0-45, 46-47 and 48-91, so the sanity check
passes and all 92 CPUs can take the load.

Reproduced on Kylin V11 6.6.0-32.7; the patch was compile-tested on
the Kylin V11 6.6.0-81.112 kernel and rebased onto mainline v7.4.0.
The same logic was boot-tested on a downstream 4.19 kernel.

Signed-off-by: limuzi <limuzi@kylinos.cn>
---
 drivers/base/arch_topology.c  | 70 ++++++++++++++++++++++-------------
 include/linux/arch_topology.h |  2 +
 2 files changed, 47 insertions(+), 25 deletions(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f..9df0d27 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -702,29 +702,7 @@ EXPORT_SYMBOL_GPL(cpu_topology);
 
 const struct cpumask *cpu_coregroup_mask(int cpu)
 {
-	const cpumask_t *core_mask = cpumask_of_node(cpu_to_node(cpu));
-
-	/* Find the smaller of NUMA, core or LLC siblings */
-	if (cpumask_subset(&cpu_topology[cpu].core_sibling, core_mask)) {
-		/* not numa in package, lets use the package siblings */
-		core_mask = &cpu_topology[cpu].core_sibling;
-	}
-
-	if (last_level_cache_is_valid(cpu)) {
-		if (cpumask_subset(&cpu_topology[cpu].llc_sibling, core_mask))
-			core_mask = &cpu_topology[cpu].llc_sibling;
-	}
-
-	/*
-	 * For systems with no shared cpu-side LLC but with clusters defined,
-	 * extend core_mask to cluster_siblings. The sched domain builder will
-	 * then remove MC as redundant with CLS if SCHED_CLUSTER is enabled.
-	 */
-	if (IS_ENABLED(CONFIG_SCHED_CLUSTER) &&
-	    cpumask_subset(core_mask, &cpu_topology[cpu].cluster_sibling))
-		core_mask = &cpu_topology[cpu].cluster_sibling;
-
-	return core_mask;
+	return &cpu_topology[cpu].mc_sibling;
 }
 
 const struct cpumask *cpu_clustergroup_mask(int cpu)
@@ -734,10 +712,39 @@ const struct cpumask *cpu_clustergroup_mask(int cpu)
 	 * cpu_coregroup_mask().
 	 */
 	if (cpumask_subset(cpu_coregroup_mask(cpu),
-			   &cpu_topology[cpu].cluster_sibling))
+			   &cpu_topology[cpu].cls_sibling))
 		return topology_sibling_cpumask(cpu);
 
-	return &cpu_topology[cpu].cluster_sibling;
+	return &cpu_topology[cpu].cls_sibling;
+}
+
+/*
+ * The scheduler's non-NUMA domains (MC and CLS) must be either identical
+ * or disjoint.  A package or cluster can straddle a NUMA node boundary
+ * (e.g. PPTT describes socket0 as CPUs 0-47 while SRAT describes node1
+ * as CPUs 46-91), which makes the per-CPU "smallest sibling mask"
+ * selection return partially overlapping masks and makes
+ * topology_span_sane() reject the topology.  Keep node-clipped copies
+ * for the scheduler; the sysfs topology stays unchanged.
+ */
+static void update_mc_cls_masks(unsigned int cpu)
+{
+	struct cpu_topology *topo = &cpu_topology[cpu];
+	const struct cpumask *node_mask = cpumask_of_node(cpu_to_node(cpu));
+	cpumask_t llc_mask;
+
+	cpumask_and(&topo->cls_sibling, &topo->cluster_sibling, node_mask);
+	cpumask_and(&topo->mc_sibling, &topo->core_sibling, node_mask);
+
+	if (last_level_cache_is_valid(cpu)) {
+		cpumask_and(&llc_mask, &topo->llc_sibling, node_mask);
+		if (cpumask_subset(&llc_mask, &topo->mc_sibling))
+			cpumask_copy(&topo->mc_sibling, &llc_mask);
+	}
+
+	if (IS_ENABLED(CONFIG_SCHED_CLUSTER) &&
+	    cpumask_subset(&topo->mc_sibling, &topo->cls_sibling))
+		cpumask_copy(&topo->mc_sibling, &topo->cls_sibling);
 }
 
 void update_siblings_masks(unsigned int cpuid)
@@ -778,6 +785,9 @@ void update_siblings_masks(unsigned int cpuid)
 		cpumask_set_cpu(cpuid, &cpu_topo->thread_sibling);
 		cpumask_set_cpu(cpu, &cpuid_topo->thread_sibling);
 	}
+
+	for_each_online_cpu(cpu)
+		update_mc_cls_masks(cpu);
 }
 
 static void clear_cpu_topology(int cpu)
@@ -794,6 +804,11 @@ static void clear_cpu_topology(int cpu)
 	cpumask_set_cpu(cpu, &cpu_topo->core_sibling);
 	cpumask_clear(&cpu_topo->thread_sibling);
 	cpumask_set_cpu(cpu, &cpu_topo->thread_sibling);
+
+	cpumask_clear(&cpu_topo->mc_sibling);
+	cpumask_set_cpu(cpu, &cpu_topo->mc_sibling);
+	cpumask_clear(&cpu_topo->cls_sibling);
+	cpumask_set_cpu(cpu, &cpu_topo->cls_sibling);
 }
 
 void __init reset_cpu_topology(void)
@@ -826,6 +841,11 @@ void remove_cpu_topology(unsigned int cpu)
 		cpumask_clear_cpu(cpu, topology_llc_cpumask(sibling));
 
 	clear_cpu_topology(cpu);
+
+	for_each_online_cpu(sibling) {
+		if (sibling != cpu)
+			update_mc_cls_masks(sibling);
+	}
 }
 
 #if defined(CONFIG_ARM64) || defined(CONFIG_RISCV)
diff --git a/include/linux/arch_topology.h b/include/linux/arch_topology.h
index ebd7f89..c23c6ee 100644
--- a/include/linux/arch_topology.h
+++ b/include/linux/arch_topology.h
@@ -68,6 +68,8 @@ struct cpu_topology {
 	cpumask_t core_sibling;
 	cpumask_t cluster_sibling;
 	cpumask_t llc_sibling;
+	cpumask_t mc_sibling;
+	cpumask_t cls_sibling;
 };
 
 #ifdef CONFIG_GENERIC_ARCH_TOPOLOGY
-- 
2.25.1

