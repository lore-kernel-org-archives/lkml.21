Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614211;
	b=s8gnQCsoBY5AxbQpZjZySRrSg/FX9tfNUmJHV53SK7Ys7Fo9XUwFXPsliZs2M49t7bzL
	 iFuFlXyavVKAFTFDZStIjFwQ9rVxoLSvIvthtUjAtxhyUt7huFdTSzCdo4bE+JrPTqQQn
	 OGbGO9CzegjMhMeTKmRtgOcyRZ0lIno6SWC1c5LjGhOftz7MO4S6u5Gm113tm3evId7md
	 rfwIcxS8uLIAkVcHRN/Lo8yWZOCceeABhZPQgxHk03lHRNxmCPTUB6RjVpZhN975kXNnZ
	 FVWq2vTZzzjLKe02o7MTXmM/QBOkJ0Aad5yf4/zEPcxinEIikGf1AZStZEHh/ihdFGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614211;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UEifk7DHxmW9sC9dTvEXNCBvb4Ct9qoI3YZmSnGaIfU=;
	b=k7efAnQ+k60es821BNPHzKBx6EcqPcqllRBH2mJaGNTsOaXDDAMsY30yhVCkN9Ch0BGE
	 rOcxCgF9GVsDXRH/jImG4YMw9s8hdvjMgx26X+dfz6ZaJkYvXSCTErx/7/GWKeJn/oi01
	 Wov7aNqXxZhWkOO2WKwRINlJg7bZVsu/VFHFU4YBnafiDMAZ10eMOIUuayHJfdF4EiUf1
	 /HxCCe1te2xELezW6TfGF6jB3E3ZF3ZJXLaBQGXV1b1CTEpIQ3YAgMUmc8Jq/tGkUE5jB
	 V+GiW91dGCWu+OrKOrUkgDJ9DGbLOGkqsoYD4W645+3mHIkF2ou1VOOtIVgG+eiiApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NpQiY+Tx;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57153606A6BB
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57153606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=NpQiY+Tx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614208;
	bh=UEifk7DHxmW9sC9dTvEXNCBvb4Ct9qoI3YZmSnGaIfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NpQiY+TxM4CuwW4jU2SMDQGPBa4eqlGf8TS1ntp2MRav+VPWxbnluA7MwplVCESVF
	 F++YAfD/tXK1ZrdiH1pVuQRp7kFPJW8zXx5GFiJUJnyOfCgV/NVyxHcUon5KwGDmPT
	 0M6lzqGtVaS6xm4fp1znGus2zbjx1u8h0/WYIvRAPjd/93Ro0Ug3xeMe/iLGOykTkv
	 KG1NYoLLGewzY/MgMPrqHVVtTi5nWwooXHOfRqQNWyC1huaUtrVg6f5RSqIt+pCu58
	 Ra9JesfdkdVNhaSj08W6zOGeK8T/2I2GFbg2qG3VyY6oelcfGp8u6VEM69ky4L7Ihx
	 mxgBx5TWY8s/w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ804XW4zhv6;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 24/51] sched/deadline: Move a task's bandwidth to the root domain it runs in
Date: Fri, 18 Dec 2026 12:16:16 -0500
Message-ID: <736788770a25bb45a0ade378b99a62386ec749fd.1797611986.git.mathieu.desnoyers@efficios.com>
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

Commit 332ac17ef5bf ("sched/deadline: Add bandwidth management for
SCHED_DEADLINE tasks") counts the bandwidth of a deadline task in one
root domain. It expects the task to run there.
Commit 59d06cea1198 ("sched/deadline: Fix bandwidth accounting at all
levels after offline migration") moves the bandwidth with a throttled
task taken off an offline CPU. Two other moves leave the bandwidth
behind:

 - With isolcpus=domain, a mask can hold housekeeping CPUs and
   isolated CPUs, in two root domains. A CPU offline can move a task
   that is not throttled from one to the other.
 - With admission control off, sched_setaffinity() can move a task to
   another root domain. Earlier in this series, "sched/deadline: Move
   a task's bandwidth only where room was made" left the bandwidth in
   place at a change of mask.

One root domain then runs the task, and another one counts it until
the next rebuild. The first can admit tasks beyond its capacity, and
they would miss deadlines. The other one can refuse tasks that fit.
SCHED_FLAG_RECLAIM tasks reclaim too much or too little.

Fix this by moving the bandwidth when the task arrives in a root
domain that does not count it, at a migration or a wakeup. The mask
can span two root domains, so it does not tell where the task will
run. As at the offline migration, add the bandwidth without a test for
room, since the task runs there.

Move nothing during a rebuild of the sched domains, or before the walk
of the task list that follows has reached the task. During the rebuild,
the root domain the task moves to is not final. It can be freed, or
dl_clear_root_domains() can reset the count added there. During the walk
of the task list that follows, no root domain counts a task that the
walk has not reached yet. A move could then count it in a root domain
that never admitted it, with no test for room. The walk counts it
instead, on the side that dl_bw_def records.

Both moves were found by reading, the first by the Sashiko AI reviews
of this series. "selftests/sched: Test the root domain of a task in
deadline_bw_test" adds the test case no_admission_affinity_moves. It
fails before this patch with isolcpus=domain.

By reading, dl_task_move_bw() does not look at the reservation of a
cpuset attach. The task can run in the destination root domain after
cpuset_can_attach() picks a CPU there, and before cpuset_can_attach()
reserves room there. The test for room then counts the task twice.
The attach fails with EBUSY if the root domain fits the task once but
not twice. If the attach passes, it gives back the room that it did
not use, so the accounting stays right. This needs a task that runs
outside the root domain that counts it, or one that a rebuild left
out.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |   6 ++
 kernel/sched/deadline.c | 194 +++++++++++++++++++++++++++++++++++-----
 kernel/sched/topology.c |   4 +-
 3 files changed, 179 insertions(+), 25 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index b1ec4f17b14a..5d01df6c93b0 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -756,6 +756,11 @@ struct sched_dl_entity {
 	 * when the bandwidth was last counted or released. If a rebuild
 	 * dropped the bandwidth since, there is nothing to remove.
 	 *
+	 * @dl_bw_skip_gen is the value of dl_bw_gen when the walk of the
+	 * task list after a rebuild left the task out: it had no active CPU
+	 * to run on (see dl_task_rebuild_cpu()). A move of the task then
+	 * counts the bandwidth, even before the walk ends.
+	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
 	 * cpuset_can_attach() sets it, and cpuset_attach_task() moves the
@@ -770,6 +775,7 @@ struct sched_dl_entity {
 	struct list_head		dl_departed_node;
 	int				dl_bw_cpu;
 	unsigned int			dl_bw_gen;
+	unsigned int			dl_bw_skip_gen;
 	int				dl_bw_resv_cpu;
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index d68e6f5ed884..0e3bf4d1606a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -282,23 +282,65 @@ static unsigned int dl_bw_gen;
  * domain also holds the CPUs isolated by isolcpus="domain". The new root
  * domains count no task yet.
  *
- * Changed under dl_departed_lock.
+ * Changed under dl_departed_lock. dl_task_bw_elsewhere() reads it
+ * without the lock.
  */
 static unsigned int dl_bw_rebuild_seq;
 
+/*
+ * True while dl_rebuild_rd_accounting() walks the task list: from
+ * dl_clear_root_domains() until the walk ends. The root domains are final
+ * by then. A task the walk has not reached yet has a dl_bw_gen that is
+ * not current. Changed under dl_departed_lock. dl_task_bw_elsewhere()
+ * reads it without the lock.
+ */
+static bool dl_bw_walking;
+
 /* Return true while the sched domains are being rebuilt. */
 static inline bool dl_bw_rebuilding(void)
 {
 	return READ_ONCE(dl_bw_rebuild_seq) & 1;
 }
 
+/*
+ * Return true if the bandwidth of @p must not move now. This is the case
+ * during a rebuild of the sched domains, and before the walk of the task
+ * list that follows reaches @p.
+ *
+ * During the rebuild, the root domain @p moves to is not final. It can be
+ * freed, or dl_clear_root_domains() can reset the count added there.
+ *
+ * During the walk, no root domain counts a task that the walk has not
+ * reached yet, so nothing keeps it in the root domain that admitted it. A
+ * wakeup or an offline migration could put it on any CPU of its mask, and
+ * count it there with no test for room. Leave it to the walk, which counts
+ * it on the side that dl_bw_def records: see dl_task_rebuild_cpu(). A task
+ * that the walk left out, because it had no active CPU then, can move:
+ * nothing else counts it.
+ *
+ * The answer is exact under dl_departed_lock. Without it, the answer is a
+ * hint: dl_task_move_bw() tests again under the lock.
+ */
+static inline bool dl_bw_move_blocked(struct task_struct *p)
+{
+	if (dl_bw_rebuilding())
+		return true;
+	return READ_ONCE(dl_bw_walking) &&
+	       READ_ONCE(p->dl.dl_bw_gen) != READ_ONCE(dl_bw_gen) &&
+	       READ_ONCE(p->dl.dl_bw_skip_gen) != READ_ONCE(dl_bw_gen);
+}
+
 /* Return true if @cpu is in def_root_domain. */
 static inline bool dl_cpu_in_def(int cpu)
 {
 	return rcu_access_pointer(cpu_rq(cpu)->rd) == &def_root_domain;
 }
 
-/* Record @cpu with @dl_se: the root domain of @cpu counts its bandwidth. */
+/*
+ * Record @cpu with @dl_se: the root domain of @cpu counts its bandwidth.
+ * Call it outside a rebuild of the sched domains, when that root domain
+ * is final.
+ */
 static inline void dl_record_bw_cpu(struct sched_dl_entity *dl_se, int cpu)
 {
 	WRITE_ONCE(dl_se->dl_bw_cpu, cpu);
@@ -347,6 +389,14 @@ void dl_bw_rebuild_begin(void)
 	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
 }
 
+/* End the walk of the task list that dl_clear_root_domains() started. */
+static void dl_bw_walk_end(void)
+{
+	guard(raw_spinlock_irqsave)(&dl_departed_lock);
+	WARN_ON_ONCE(!dl_bw_walking);
+	WRITE_ONCE(dl_bw_walking, false);
+}
+
 /*
  * The number of tasks with a bandwidth: those whose dl_bw is not 0.
  * With a count of 0, a rebuild of the accounting has no task to count,
@@ -1031,12 +1081,12 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	 * out, no root domain counts it, and the source has nothing to give
 	 * back.
 	 *
-	 * Move nothing while the sched domains are rebuilt: the root domain
-	 * of later_rq is not final. The walk of the task list that follows
-	 * counts @p: see dl_task_rebuild_cpu().
+	 * Move nothing while the sched domains are rebuilt, or before the
+	 * walk that follows has counted @p, as dl_task_move_bw() does. The
+	 * walk counts @p: see dl_task_rebuild_cpu().
 	 */
 	scoped_guard (raw_spinlock, &dl_departed_lock) {
-		if (dl_bw_rebuilding())
+		if (dl_bw_move_blocked(p))
 			break;
 		if (p->dl.dl_bw_gen == dl_bw_gen) {
 			struct rq *src_rq = cpu_rq(dl_task_root_domain_cpu(p));
@@ -3103,11 +3153,84 @@ select_task_rq_dl(struct task_struct *p, int cpu, int flags)
 	return cpu;
 }
 
-static void migrate_task_rq_dl(struct task_struct *p, int new_cpu __maybe_unused)
+/*
+ * Return true if the root domain of @cpu might not count the bandwidth of
+ * @p. Either another root domain counts it, or a rebuild left @p out.
+ * Test without dl_departed_lock, so that a move inside a root domain
+ * does not take this global lock. dl_task_move_bw() tests again under it.
+ *
+ * Return false if @cpu is not active. A migration-disabled task can wake
+ * up on a CPU that goes offline, after that CPU joined the default root
+ * domain. Keep the bandwidth where it is counted. balance_push() moves the
+ * task off that CPU once it enables migration, or its next wakeup does
+ * once the CPU is offline. That migration moves the bandwidth if needed.
+ *
+ * Return false also if @cpu is not in the mask of @p. A task that sleeps
+ * in a migrate_disable() section wakes up on the CPU it slept on. A
+ * cpuset attach can have moved its mask and its bandwidth elsewhere
+ * meanwhile. migrate_enable() then takes the task to its new mask.
+ *
+ * Return false also while a rebuild blocks the move (see
+ * dl_bw_move_blocked()). The rebuild then counts @p.
+ */
+static bool dl_task_bw_elsewhere(struct task_struct *p, int cpu)
+{
+	int bw_cpu = READ_ONCE(p->dl.dl_bw_cpu);
+
+	if (bw_cpu < 0 || !p->dl.dl_bw || !cpu_active(cpu) ||
+	    !cpumask_test_cpu(cpu, &p->cpus_mask) || dl_bw_move_blocked(p))
+		return false;
+	return READ_ONCE(p->dl.dl_bw_gen) != READ_ONCE(dl_bw_gen) ||
+	       rcu_access_pointer(cpu_rq(bw_cpu)->rd) != rcu_access_pointer(cpu_rq(cpu)->rd);
+}
+
+/*
+ * Move the bandwidth of @p to the root domain of @new_cpu. Count it there
+ * also if a rebuild left @p out. Add it even without room, since @p runs
+ * there. The caller holds the rq lock of @p, or its pi_lock for a wakeup.
+ */
+static void dl_task_move_bw(struct task_struct *p, int new_cpu)
+{
+	struct dl_bw *dl_b;
+	int cpu;
+
+	if (dl_entity_is_special(&p->dl) || !p->dl.dl_bw)
+		return;
+
+	guard(raw_spinlock)(&dl_departed_lock);
+	cpu = p->dl.dl_bw_cpu;
+	if (cpu < 0 || dl_bw_move_blocked(p))
+		return;
+	if (p->dl.dl_bw_gen == dl_bw_gen) {
+		if (rcu_access_pointer(cpu_rq(cpu)->rd) == rcu_access_pointer(cpu_rq(new_cpu)->rd))
+			return;
+		dl_b = dl_bw_of(cpu);
+		raw_spin_lock(&dl_b->lock);
+		__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(cpu));
+		raw_spin_unlock(&dl_b->lock);
+	}
+	dl_b = dl_bw_of(new_cpu);
+	raw_spin_lock(&dl_b->lock);
+	__dl_add(dl_b, p->dl.dl_bw, dl_bw_cpus(new_cpu));
+	raw_spin_unlock(&dl_b->lock);
+	dl_record_bw_cpu(&p->dl, new_cpu);
+	WRITE_ONCE(p->dl.dl_bw_gen, dl_bw_gen);
+}
+
+static void migrate_task_rq_dl(struct task_struct *p, int new_cpu)
 {
 	struct rq_flags rf;
 	struct rq *rq;
 
+	/*
+	 * Move the bandwidth to the root domain of the new CPU if another
+	 * root domain counts it, as dl_task_offline_migration() does for a
+	 * throttled task. A mask can hold CPUs of two root domains, and
+	 * select_fallback_rq() can widen it.
+	 */
+	if (unlikely(dl_task_bw_elsewhere(p, new_cpu)))
+		dl_task_move_bw(p, new_cpu);
+
 	if (READ_ONCE(p->__state) != TASK_WAKING)
 		return;
 
@@ -3772,6 +3895,16 @@ static void pull_dl_task(struct rq *this_rq)
  */
 static void task_woken_dl(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * Move the bandwidth to this root domain if another one counts it. A
+	 * cpuset attach or a rebuild can move the bandwidth of a sleeping
+	 * task to another root domain. The task stays on its old CPU. A
+	 * later change of the mask can give that CPU back. The task then
+	 * wakes up here with no migration.
+	 */
+	if (unlikely(dl_task_bw_elsewhere(p, cpu_of(rq))))
+		dl_task_move_bw(p, cpu_of(rq));
+
 	if (!task_on_cpu(rq, p) &&
 	    !test_tsk_need_resched(rq->curr) &&
 	    p->nr_cpus_allowed > 1 &&
@@ -3846,8 +3979,9 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 	 * Move the bandwidth of @p to another root domain only when the
 	 * caller made room for it there: cpuset_attach_task(), through
 	 * set_cpus_allowed_bw_reserved(). Without SCA_DL_BW_RESERVED, the
-	 * bandwidth stays where it is counted until the next rebuild of
-	 * the accounting.
+	 * bandwidth stays where it is counted until the task runs in another
+	 * root domain (migrate_task_rq_dl(), task_woken_dl()), or until the
+	 * next rebuild of the accounting.
 	 *
 	 * Move the bandwidth to the root domain of ctx->dl_bw_cpu.
 	 * cpuset_can_attach() made room there, and saved that CPU in
@@ -3865,12 +3999,14 @@ static void set_cpus_allowed_dl(struct task_struct *p,
 		WRITE_ONCE(p->dl.dl_bw_resv_cpu, -1);
 		/*
 		 * Move nothing if the CPU with the room is no longer active
-		 * or in the new mask, or if its root domain counts @p
-		 * already. The attach holds cpus_read_lock().
+		 * or in the new mask. The attach holds cpus_read_lock().
 		 * sched_setaffinity(), a policy change and a cpuset write
 		 * wait for the attach to end. An execve() does not wait: on
 		 * arm64 it can shrink task_cpu_possible_mask(), and leave
-		 * that CPU out.
+		 * that CPU out. Move nothing either if the root domain of
+		 * that CPU counts @p already. @p may have run there since
+		 * cpuset_can_attach(), and dl_task_move_bw() then moved its
+		 * bandwidth.
 		 *
 		 * Count a task that a rebuild left out, even if src_cpu is in
 		 * the root domain of ctx->dl_bw_cpu: no root domain counts
@@ -4182,11 +4318,13 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		/*
 		 * @p has no active CPU. Leave it out of this rebuild. Its
 		 * dl_bw_gen stays old, so its release removes nothing. A later
-		 * rebuild counts it again. A cpuset attach of @p and its
-		 * offline migration to an active CPU count it too. A departed
-		 * task is not left out: the code below counts it on the CPU
-		 * recorded, if that CPU is active.
+		 * rebuild counts it again. So does the move of the task to an
+		 * active CPU. Mark the task, so that the move does not wait
+		 * for the end of the walk. A departed task is not left out:
+		 * the code below counts it on the CPU recorded, if that CPU
+		 * is active.
 		 */
+		WRITE_ONCE(p->dl.dl_bw_skip_gen, dl_bw_gen);
 		goto unlock;
 	}
 
@@ -4358,8 +4496,10 @@ void dl_rebuild_rd_accounting(void)
 	 * thread. A task gets a bandwidth under the locks this rebuild
 	 * holds, so the count cannot leave 0 meanwhile.
 	 */
-	if (!atomic_read(&dl_nr_bw_tasks))
+	if (!atomic_read(&dl_nr_bw_tasks)) {
+		dl_bw_walk_end();
 		return;
+	}
 
 	read_lock(&tasklist_lock);
 	for_each_process_thread(g, p) {
@@ -4373,6 +4513,7 @@ void dl_rebuild_rd_accounting(void)
 			dl_add_task_root_domain(p);
 	}
 	read_unlock(&tasklist_lock);
+	dl_bw_walk_end();
 }
 
 /*
@@ -4391,10 +4532,15 @@ static void dl_clear_root_domains(void)
 	int cpu;
 
 	guard(raw_spinlock_irqsave)(&dl_departed_lock);
-	dl_bw_gen++;
-	/* The root domains are final. End the rebuild of the sched domains. */
+	/* dl_task_bw_elsewhere() reads it without the lock. */
+	WRITE_ONCE(dl_bw_gen, dl_bw_gen + 1);
+	/*
+	 * The root domains are final. End the rebuild of the sched domains,
+	 * and start the walk of the task list (see dl_bw_move_blocked()).
+	 */
 	WARN_ON_ONCE(!(dl_bw_rebuild_seq & 1));
 	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
+	WRITE_ONCE(dl_bw_walking, true);
 	for_each_possible_cpu(cpu) {
 		if (!dl_bw_visited(cpu, cookie))
 			dl_clear_root_domain(rcu_dereference_root_domain(cpu_rq(cpu)->rd));
@@ -4533,10 +4679,12 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	 * its recorded CPU. cancel_inactive_timer() above stopped the
 	 * release, so the task releases its bandwidth when it leaves the
 	 * class again. That release removes the bandwidth from the root
-	 * domain of the recorded CPU, even if the task moved to another
-	 * one. A rebuild while it is boosted counts it like any deadline
-	 * task, and records the CPU it picks. (A policy change takes the
-	 * task off the list in sched_dl_overflow().)
+	 * domain of the recorded CPU. If the task moved to another root
+	 * domain meanwhile, its next wakeup or migration there moves the
+	 * bandwidth and the record, as for any deadline task. A rebuild
+	 * while it is boosted counts it like any deadline task, and
+	 * records the CPU it picks. (A policy change takes the task off
+	 * the list in sched_dl_overflow().)
 	 */
 	dl_task_undepart(p);
 
diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
index cc5fcbb0b5b5..43554860298a 100644
--- a/kernel/sched/topology.c
+++ b/kernel/sched/topology.c
@@ -3431,8 +3431,8 @@ static void partition_sched_domains_locked(int ndoms_new, cpumask_var_t doms_new
 	}
 
 	/*
-	 * dl_clear_root_domains() runs after it, in
-	 * dl_rebuild_rd_accounting().
+	 * Mark the start of the rebuild. dl_clear_root_domains(), called
+	 * from dl_rebuild_rd_accounting(), marks its end.
 	 */
 	dl_bw_rebuild_begin();
 
-- 
2.47.3

