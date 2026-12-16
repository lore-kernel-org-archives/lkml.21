Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430664;
	b=Y5GwxOA6lxXjJTkhXRy3iabJvkkC7qyFMgabP2qhwcVzz/Jr0oLlEGCSggXbmW0s1/dE
	 jistHe/VRVS7CNtAXh9QIXz6CvRTZ+S7tih3D3haIqJ/k4c2voDBUReivOSNgFPk1ntaA
	 ku+GuMqv0EHda837mPzt8y1z3ngKqX9u0omv4oVw+bd+dWK8YGD4pLYfduJ95Bg9AoOC7
	 vIwawhuyvwJJgv1vksAvM486eAuxsWJNKhvEY015P/gGMplPPcmQlK5Y30JuTjTdtBCv2
	 Bl1r8bsdtiWRG0mhxl4S7NrFxrkUvJ+58Fj/+mwu8lhnV6Mvdm8eOK8Vqcnqe7N7pkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430664;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IV8KKjPztOGV1y/WyMoA2LhbpVc60ieDjBAEdH4s6P8=;
	b=kbXUUNCjcpVuVmEBJEMujqTM4hXdRD6nsjgSdHP35ODMXwRig7bbjRv02dS1adJ97sPU
	 H1kgbqv3hUuwp8Cahz3jVD/6OIGCdblYihABUvjnfm+41oOtoLyQgN8glcQFtGoYCtqGu
	 HXKQOTGLnnIvNfZaWc/Pv1a5NPr1gd1c408eMqjoVphOAS8jD5jf33DTSuXWWQKBSvxMo
	 vqfE1T4UtPsuyCgJQkH1mCiangId2uGTgiztgyjqcoSFpcLqiQ9oiTCCZNGH4FB9T5nEX
	 os+XsN6oJS121p9o7RbgOIpw8O90vfBvx1OIKQaisNhE5u0OmtVjb0n+rZI/stOF5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JCTo2ECR;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91682606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91682606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JCTo2ECR
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EAVUHgF5L1UCEI47KVTC/qKIyWk98Scy4VpTON0kMkU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797430661; v=1; x=1798035461;
 b=JCTo2ECRSb2vlhkEylUE01iIuAIpCCKN+sSxjRZvAsIHWP5zSVLAo+b2+Q5crXTRlyHPK+Zh
 wjk1urf6fIfpTU399p0spvOuGmLsLZpbmy0UhxdRNfESHr2g0nv9L+IPtquRYgBhkciOJn0IEwe
 rxI24HajckeKLLBqjBT213Q0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id b6bad1363983eb95;
	Wed, 16 Dec 2026 14:17:41 +0000
X-Mizu-Trace-ID: b6bad1363983eb95
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	linux-kernel@vger.kernel.org
Cc: dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	arighi@nvidia.com,
	yu.c.chen@intel.com,
	Usama Arif <usama.arif@linux.dev>,
	Arnav Aghav <aghav@meta.com>,
	James Buck <jbuck2005.linux@outlook.com>
Subject: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT asym systems
Date: Wed, 16 Dec 2026 06:17:24 -0800
Message-ID: <20261216141724.1653121-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
select_idle_capacity()"), select_idle_capacity() returns without
scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
the average utilization of the domain reaches ~85%, whatever the size
of the domain.

NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
its CPUs do not all report the same capacity, so the MC domain is
flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
these machines at a per-CPU utilization of ~870 (~930 with util_est),
so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
(69% on 6.16) and p50 request latency nearly doubles. Disabling
SIS_UTIL at runtime brings most of it back within minutes.

On a domain this large, average utilization says little about whether
a CPU is idle right now. The machines are ~92% busy, so several of the
72 CPUs are idle at any moment, and they enter idle 33K times a second
even with the scan cut off.

On SMT systems, that commit does not cut short a scan that is looking
for an idle core. That never applies without SMT, because
update_idle_core() only maintains the hint when SMT is active. Without
SMT a CPU is a core, so maintain the hint on asym-capacity systems too,
where it reports an idle CPU. While it is set, select_idle_capacity()
ignores nr_idle_scan, including the early return at 0. A scan that
finds nothing idle clears it, so a domain that is really overloaded
keeps the SIS_UTIL limit.

SMT and symmetric systems are unchanged. On !SMT asym-capacity systems
the cost is what SMT systems already pay for has_idle_cores: a read of
the shared hint on idle entry, a write when it is clear, and one full
scan each time the hint turns out to be stale.

Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
Reported-by: Arnav Aghav <aghav@meta.com>
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Tested-by: James Buck <jbuck2005.linux@outlook.com>
---
 kernel/sched/fair.c  | 16 ++++++++++++++--
 kernel/sched/sched.h | 20 ++++++++++++--------
 2 files changed, 26 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce14..279774ed046b64 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9096,9 +9096,11 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 	/*
 	 * On !SMT systems, has_idle_core is always false and preferred_core
 	 * is always true (CPU == core), so the SMT preference logic below
-	 * collapses to the plain capacity scan.
+	 * collapses to the plain capacity scan. There, update_idle_core()
+	 * sets the hint whenever a CPU goes idle, so it reports an idle CPU.
 	 */
 	bool has_idle_core = sched_smt_active() && test_idle_cores(target);
+	bool has_idle_cpu = !sched_smt_active() && test_idle_cores(target);
 	unsigned long task_util, util_min, util_max, best_cap = 0;
 	int fits, best_fits = ASYM_IDLE_THREAD_MISFIT;
 	int cpu, best_cpu = -1;
@@ -9112,7 +9114,13 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 	util_min = uclamp_eff_value(p, UCLAMP_MIN);
 	util_max = uclamp_eff_value(p, UCLAMP_MAX);
 
-	if (sched_feat(SIS_UTIL) && sd->shared) {
+	/*
+	 * nr_idle_scan comes from average utilization, and on a large domain
+	 * it can be 0 while CPUs keep going idle. Without SMT, don't limit
+	 * the scan while the hint says a CPU went idle since the last scan
+	 * that found nothing.
+	 */
+	if (sched_feat(SIS_UTIL) && sd->shared && !has_idle_cpu) {
 		/*
 		 * Same nr_idle_scan hint as select_idle_cpu(), nr only limits
 		 * the scan when not preferring an idle core.
@@ -9204,6 +9212,10 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 	if (has_idle_core && best_fits > ASYM_IDLE_COMPLETE_MISFIT)
 		set_idle_cores(target, false);
 
+	/* Nothing was idle: fall back to nr_idle_scan until a CPU goes idle. */
+	if (has_idle_cpu && best_cpu < 0)
+		set_idle_cores(target, false);
+
 	return best_cpu;
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d7e..b998ba944b8513 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1796,14 +1796,6 @@ do {						\
 	flags = _raw_spin_rq_lock_irqsave(rq);	\
 } while (0)
 
-extern void __update_idle_core(struct rq *rq);
-
-static inline void update_idle_core(struct rq *rq)
-{
-	if (sched_smt_active())
-		__update_idle_core(rq);
-}
-
 #ifdef CONFIG_FAIR_GROUP_SCHED
 static inline struct task_struct *task_of(struct sched_entity *se)
 {
@@ -2326,6 +2318,18 @@ static __always_inline bool sched_asym_cpucap_active(void)
 	return static_branch_unlikely(&sched_asym_cpucapacity);
 }
 
+extern void __update_idle_core(struct rq *rq);
+
+/*
+ * Without SMT a CPU is a core, so on asym-capacity systems the idle-core
+ * hint reports an idle CPU; select_idle_capacity() relies on it.
+ */
+static inline void update_idle_core(struct rq *rq)
+{
+	if (sched_smt_active() || sched_asym_cpucap_active())
+		__update_idle_core(rq);
+}
+
 struct sched_group_capacity {
 	atomic_t		ref;
 	/*
-- 
2.53.1-Meta

