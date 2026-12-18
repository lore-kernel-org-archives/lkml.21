Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614209;
	b=3v1PF5M8O6Ua1mOrIgxQe1xhjJ8fDwWPLmZb7evWsXtz9WDMg3/xXucosdykKf2kH+dm
	 uv3jClbF5XoAuWkLIDaaTEcyUZIEveklMJmPlQXxFBpewAXtdfppX/dzwty6+0qzZ4AoP
	 UKzzRGtg8wPCBRGKnu00IK2Fu660p/o8uBXPvX0JFakDSqHaLvxZVOLunIhFFqMxwNDNz
	 pccoXIggCqUOX1R+sqrCIc/OHtAEw79iOQoNSKD7r5slb8+OVdzsOH1CMCwVWpF7W0XiN
	 5/Vk4PPBIM8w85/x2F55NrOv7ftExWHt3vPIWR1asz6DY7kDz/2EHioZih71XkLt4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614209;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kg0pRGzCIOUv5Y2tvPiItuaeDFPcemda7538MtRVV20=;
	b=Cd4P2DU0dQmqcQ4zR3BfqaYwayMc4JX938aGQKMAESjj/zDKzBwFq93etjA6HeC61A49
	 bknpWb003GVt4pQDjjmRoIJBthwD8WA7qxMt/sFwwpwIYG4reIxvqX8+EKbM6RozkhSam
	 2Gt/W+J1dh/Zi3xd97BcwlIKpUEBuob5WeU7xhKDKNPD750HOCwWfmj351osllgqRZWdd
	 5iGhVLVOiE92z61op3YxcDojs0oN6J2qcdx6mAUwZb23+gis/JSM7755NHYmhWpgKVVxo
	 FTpKeHokfsQHY7TNfguGIyqZCT0a4ogjE1ejvGqAGqeatIYv8PDyz7qQhVOsOtwq8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RaoM5oKC;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B029606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B029606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RaoM5oKC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614206;
	bh=kg0pRGzCIOUv5Y2tvPiItuaeDFPcemda7538MtRVV20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RaoM5oKCZ0bAqnVf53gPcwrbLFEFun0ANsQLypcM+zgL2iOa0LnnQFYr+o9NJpJJC
	 Ez2FWJdBqqFCuxjA6zYOgtWJNA6aQ9JDX1Fzgj3xinPkw+pGGRDs/V5T0Q+gExpeZl
	 BA7OJSNRyq7U6bVxGtsHOXvlZ1AtHvffEqaJ57fauaHkZiokulLrPOVnaqKOwpxW5E
	 +W/tI4GyuHm0vhQHFXDNUoBcBMzA6eQKLM2U7asRlAlYmoxi7pq/bjEkHXZGFgkldh
	 Qh1GPs02zY31rjarkK0tFMOMGgK0FbSKFmXIW7lBI/I+O3mOyOOcUtlIaMQAjTLqNf
	 RIUziDDH1uEdg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ7y4wwSzhtv;
	Fri, 18 Dec 2026 12:16:46 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 08/51] sched/deadline: Admit a sleeping task in the root domain it runs in
Date: Fri, 18 Dec 2026 12:16:00 -0500
Message-ID: <458eb15929bbc6190e1e5c407aa919cff2f0dd6a.1797611986.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

Admission control works per root domain. sched_setattr() and
sched_setaffinity() test the root domain of the CPU a task is on. The
affinity mask of a deadline task must hold every CPU of it. For a task
that enters the class, sched_setattr() also wants room there. This
assumes that the task runs there. But a sleeping task stays on the CPU
it last ran on. After a cpuset move or a CPU offline, that CPU can be
out of the mask, or offline.

These calls then fail until the task wakes up:
 - sched_setattr() returns EPERM for a deadline or fair task moved into
   a partition while it sleeps.
 - sched_setaffinity() would return EBUSY for a deadline task moved
   into a partition while it sleeps, whatever the mask. The cpuset
   limits the mask to the partition.
 - sched_setattr() returns EBUSY for a fair task asleep on an offline
   CPU. Without isolcpus=domain, the default root domain of that CPU
   has no active CPU.

Fix this by testing the root domain in which the task will run. For a
deadline task, that is the root domain which counts its bandwidth.
Since commit 7f51412a415d ("sched/deadline: Fix bandwidth check/update
when migrating tasks between exclusive cpusets"), a cpuset attach moves
the bandwidth there. It does so when the destination cpuset is one root
domain. Later in this series, "cgroup/cpuset: Reserve the bandwidth in
the root domain a task moves to" covers the other cases. For other
tasks, it is the root domain of an active CPU of the task's mask.

sched_setattr() now succeeds in these cases if that root domain has
room. sched_setaffinity() accepts a mask that holds the CPUs of the
partition. Nothing changes for a task on an active CPU of its mask, in
the root domain that counts it.

Test cases added later in this series reproduce the sched_setattr()
cases. They fail without this patch, and pass with it when no CPU is
isolated. The sched_setaffinity() case was found by reading.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 47 ++++++++++++++++++++++++++++++-----------
 kernel/sched/sched.h    |  3 ++-
 kernel/sched/syscalls.c | 27 +++++++++++++++++++----
 3 files changed, 60 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 862597aea4aa..47a0cfedb8eb 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3750,19 +3750,39 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p)
 }
 
 /*
- * Return a CPU of the root domain that admits new parameters for @p, in
- * sched_dl_overflow(). It is the CPU recorded with the bandwidth of a
- * deadline task, if that bandwidth is counted and not 0. Else it is the
- * CPU @p is on. The caller holds the rq lock of @p. It also holds
- * cpuset_mutex, or dl_accounting_mutex without cpusets. So no rebuild
- * writes the record meanwhile.
+ * Return a CPU of the root domain in which @p will run, to admit new
+ * parameters or a new mask for @p. A sleeping task can still be on a CPU
+ * out of its mask, or offline. So for a deadline task whose bandwidth is
+ * counted and not 0, return the CPU recorded with it. Else return the CPU
+ * of @p if it is active and in its mask. Else return an active CPU of
+ * that mask, or the CPU of @p if the mask has none.
+ *
+ * Read the record once: some callers do not keep all its writers out.
+ *  - sched_setattr() holds the rq lock of @p. It also holds cpuset_mutex,
+ *    or dl_accounting_mutex without cpusets. So no rebuild writes the
+ *    record meanwhile.
+ *  - sched_setaffinity() holds the rq lock of @p, and may hold neither
+ *    mutex. A rebuild can then write the record while it is read, but a
+ *    rebuild writes only valid CPUs.
+ *  - On arm64, compat_elf_check_arch() holds no lock at all. A policy
+ *    change or a release of the bandwidth can then write -1 meanwhile.
  */
 static unsigned int dl_task_admit_cpu(struct task_struct *p)
 {
-	if (task_has_dl_policy(p) && p->dl.dl_bw && p->dl.dl_bw_cpu >= 0 &&
-	    p->dl.dl_bw_gen == dl_bw_gen)
-		return p->dl.dl_bw_cpu;
-	return task_cpu(p);
+	int rec = READ_ONCE(p->dl.dl_bw_cpu);
+	unsigned int cpu;
+
+	if (task_has_dl_policy(p) && READ_ONCE(p->dl.dl_bw) && rec >= 0 &&
+	    READ_ONCE(p->dl.dl_bw_gen) == READ_ONCE(dl_bw_gen))
+		return rec;
+	cpu = task_cpu(p);
+	if (!cpumask_test_cpu(cpu, &p->cpus_mask) || !cpu_active(cpu)) {
+		unsigned int other = cpumask_first_and(cpu_active_mask, &p->cpus_mask);
+
+		if (other < nr_cpu_ids)
+			cpu = other;
+	}
+	return cpu;
 }
 
 static void set_cpus_allowed_dl(struct task_struct *p,
@@ -4441,9 +4461,12 @@ void sched_dl_do_global(void)
  * allocated bandwidth to reflect the new situation.
  *
  * This function is called while holding p's rq->lock.
+ *
+ * @admit_cpu is the CPU whose root domain the span check of
+ * __sched_setscheduler() tested, or nr_cpu_ids if it tested none.
  */
 int sched_dl_overflow(struct task_struct *p, int policy,
-		      const struct sched_attr *attr)
+		      const struct sched_attr *attr, unsigned int admit_cpu)
 {
 	u64 period = attr->sched_period ?: attr->sched_deadline;
 	u64 runtime = attr->sched_runtime;
@@ -4475,7 +4498,7 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 */
 	counted = task_has_dl_policy(p) && p->dl.dl_bw_cpu >= 0 &&
 		  p->dl.dl_bw_gen == dl_bw_gen;
-	cpu = dl_task_admit_cpu(p);
+	cpu = admit_cpu < nr_cpu_ids ? admit_cpu : dl_task_admit_cpu(p);
 	dl_b = dl_bw_of(cpu);
 
 	/*
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index fba3a6127866..08580fff7449 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -354,7 +354,8 @@ struct dl_bw {
 extern void init_dl_bw(struct dl_bw *dl_b);
 extern int  sched_dl_global_validate(void);
 extern void sched_dl_do_global(void);
-extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr);
+extern int  sched_dl_overflow(struct task_struct *p, int policy, const struct sched_attr *attr,
+			      unsigned int admit_cpu);
 extern void __setparam_dl(struct task_struct *p, const struct sched_attr *attr);
 #ifdef CONFIG_RT_MUTEXES
 /*
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 1ffa7b9b2976..019b931f1325 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -556,6 +556,7 @@ int __sched_setscheduler(struct task_struct *p,
 	int queue_flags = DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	struct rq *rq;
 	bool dl_locked = false;
+	unsigned int dl_cpu;
 
 	/* The pi code expects interrupts enabled */
 	BUG_ON(pi && in_interrupt());
@@ -670,6 +671,7 @@ int __sched_setscheduler(struct task_struct *p,
 		goto unlock;
 	}
 change:
+	dl_cpu = nr_cpu_ids;
 
 	if (user) {
 #ifdef CONFIG_RT_GROUP_SCHED
@@ -687,7 +689,18 @@ int __sched_setscheduler(struct task_struct *p,
 #endif /* CONFIG_RT_GROUP_SCHED */
 		if (dl_bandwidth_enabled() && dl_policy(policy) &&
 				!(attr->sched_flags & SCHED_FLAG_SUGOV)) {
-			struct root_domain *rd = rcu_dereference_root_domain(rq->rd);
+			struct root_domain *rd;
+
+			/*
+			 * Test the root domain in which @p will run. A
+			 * sleeping task can still be on a CPU of another
+			 * root domain. Pass the CPU to sched_dl_overflow(),
+			 * so that it admits @p in the same root domain. CPU
+			 * hotplug changes cpu_active() without the rq lock. A
+			 * second call could pick another CPU.
+			 */
+			dl_cpu = dl_task_admit_cpu(p);
+			rd = rcu_dereference_root_domain(cpu_rq(dl_cpu)->rd);
 
 			/*
 			 * Don't allow tasks with an affinity mask smaller than
@@ -696,7 +709,7 @@ int __sched_setscheduler(struct task_struct *p,
 			 * fail if there's no bandwidth available.
 			 */
 			if (!dl_rd_active_subset(rd, &p->cpus_mask) ||
-			    rq->rd->dl_bw.bw == 0) {
+			    rd->dl_bw.bw == 0) {
 				retval = -EPERM;
 				goto unlock;
 			}
@@ -790,7 +803,7 @@ int __sched_setscheduler(struct task_struct *p,
 	 */
 	if (!(attr->sched_flags & SCHED_FLAG_KEEP_PARAMS) &&
 	    (dl_policy(policy) || task_has_dl_policy(p)) &&
-	    sched_dl_overflow(p, policy, attr)) {
+	    sched_dl_overflow(p, policy, attr, dl_cpu)) {
 		retval = -EBUSY;
 		goto unlock;
 	}
@@ -1233,6 +1246,8 @@ SYSCALL_DEFINE4(sched_getattr, pid_t, pid, struct sched_attr __user *, uattr,
 
 int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 {
+	unsigned int cpu;
+
 	/*
 	 * If the task isn't a deadline task or admission control is
 	 * disabled then we don't care about affinity changes.
@@ -1252,9 +1267,13 @@ int dl_task_check_affinity(struct task_struct *p, const struct cpumask *mask)
 	 * if admission test is enabled, we only admit -deadline
 	 * tasks allowed to run on all the active and offline
 	 * isolated CPUs in the task's root_domain.
+	 *
+	 * That is the root domain in which @p will run. dl_task_admit_cpu()
+	 * gives a CPU of it, as for sched_setattr().
 	 */
+	cpu = dl_task_admit_cpu(p);
 	guard(rcu)();
-	if (!dl_rd_active_subset(rcu_dereference_root_domain(task_rq(p)->rd), mask))
+	if (!dl_rd_active_subset(rcu_dereference_root_domain(cpu_rq(cpu)->rd), mask))
 		return -EBUSY;
 
 	return 0;
-- 
2.47.3

