Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614211;
	b=MWW63IDPfs4LgWz85LNPonG+0r1rvZHJvzEIrFMu59u0zvdNr10QEv+iVuVzYwaunaOq
	 amHLywLYIS1XmITxQyTgsTlrE1HUTRelNDVtzXAFHjN5+7r7vI4f+zIoo34FpxAmE37Ux
	 ARJQ4LOUzFvvFwM7Bopt8YEkuV0jiptGqKvFsNvoqhzfBgoxFnp/Nm/VvlIemjfwS/0Tz
	 jgmvRtHmSspqLkagSwl3//LVzFxXvrJR4V+idxdP+ytB1pwchaym+f6UsrkKSIwv8YY+q
	 E09f7yKdUj4jMPZzNr+v1yCFUDgwjDSJIiLFJ6hKcYe1wVuAa4oaVW4Zg0FjafQ7fuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614211;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j3PX07uOdKQnE/f5F1FZ9msqHY9TqJ+v9INwDCO8DWY=;
	b=uWvFMz2/49b9YD8kU1AHQQe7TFVvbmZP7+CMirVdj5W9usm2FwTGuicjRA3gfxl3lqiy
	 p2SkG9git1Uc33FwLv4VWn8q7+Lvz4nD+/C8rMSxUb1PVn3XygHf4BnPX0nNcwOU39RQj
	 dW/wk68bUOyKieHFrTVqIDJ3TvFPIxnEMGzexV7FsfsBQe3wLtsJtuMuwpkXXVxBNk1oq
	 s7aRvhhj8bvdqbHKGTdeU1+eu/BD4wz5ETk+mM2Ks8+5rVQ6ZPb1BtaOdchuaaxAJIDiw
	 wwHa++S1ZUvO+IHhEWQK3Db18cgF6dkTi8q5FMh3WTxe0ERV/UGxjTD2kUxFii29RLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gslW+rcn;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D9560A2604
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D9560A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gslW+rcn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=j3PX07uOdKQnE/f5F1FZ9msqHY9TqJ+v9INwDCO8DWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gslW+rcnPk0ESZPrcffMlsUvG2aqw3rK8mjxNMPS1iBCqycMHlYe8optSEPlYDUr/
	 Hfyd/bUnu0ddYM3WUcXfSOOOmJGlTTUqFe/A4o4IrzYKnknbiMP38ZlVnz5uMEDdfD
	 7wvBVjjqdJsk6+vaZHV38TfVmiKmxerkyr/fk7Y/8EmULgF1bc/qmHuNnITuEqWOz1
	 shpexf4D7P/18FZTYOsrO/G2B4nRH1HkwKpqEV+Qu/4FBtJFSnE1it5+7J9zuYpHEw
	 PiovYOOvIPQGAbKgdzRJUkcmuQRzeF4oj3FRRVgw5q8pWGTeVpJSYkUfFnYI9HxDQ+
	 0fvg59AGJNFpA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ806tX4zhv9;
	Fri, 18 Dec 2026 12:16:48 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 27/51] sched/deadline: Keep a task in the root domain that counts its bandwidth
Date: Fri, 18 Dec 2026 12:16:19 -0500
Message-ID: <9646ad996a859d59c93901b91d5c704e26b55a5e.1797611987.git.mathieu.desnoyers@efficios.com>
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

Admission control of SCHED_DEADLINE works per root domain. The root
domain that admits a task counts its bandwidth.

Commit 332ac17ef5bf ("sched/deadline: Add bandwidth management for
SCHED_DEADLINE tasks") made sched_setattr() and sched_setaffinity()
require the mask of a deadline task to equal its root domain. Any CPU
picked from the mask was then in that root domain. Commit e4099a5e9294
("sched/deadline: Fix up the smp-affinity mask tests") later relaxed the
test: the root domain only has to be a subset of the mask. A move to
another cpuset has never tested the mask.

So the mask can hold CPUs of two root domains. With isolcpus=domain, a
cpuset that is not a partition root can hold isolated CPUs next to
housekeeping CPUs. The isolated CPUs are in the default root domain. A
wakeup, a change of mask or an offline can then move the task to the
other root domain. It does so even when its own root domain has an
allowed CPU. The other root domain then runs more deadline load than
it admitted, and its tasks would miss their deadlines. A task admitted
on housekeeping CPUs can also run on an isolated CPU.

Fix this with dl_task_bw_span(), which returns the CPUs of the root
domain that counts a task. Wherever a CPU is picked for the task, try
those CPUs first. Two cases need more:

 - At the offline of the last CPU of its cpuset, the mask can have no
   active CPU in that root domain. The task then runs on the CPUs of
   its root domain, outside its cpuset, until the cpuset update. This
   breaks the cpuset rule for a short time. Otherwise the task would
   run in a root domain that never admitted its bandwidth. Later in
   this series, "sched/deadline: Refuse an offline that moves a task
   to another root domain" refuses such an offline, except during a
   suspend or with admission control off. One more case stays. The
   user affinity of a task of the top cpuset can hold only the CPU that
   goes offline, while its root domain keeps an active CPU. The task got
   that affinity while its root domain held only that CPU. The root
   domain grew later, for example when a partition gave back CPUs.
   cpuset never updates the mask of such a task. So the task gets the
   CPUs of the top cpuset, or else the fallback mask, as its new mask.
   This drops its user affinity. The task runs on a CPU of its root
   domain. Before, dl_task_offline_migration() warned there.

 - During a rebuild of the sched domains, a housekeeping CPU can be in
   the default root domain for a while. Its span would send a
   housekeeping task to an isolated CPU. So dl_task_bw_span() returns
   NULL, and the CPU is picked as before. By reading, the wakeup that
   picked that CPU can come after the walk of the task list. So can a
   later migration. It then moves the bandwidth to the other root
   domain, with no test for room.

dl_task_offline_migration() moves a throttled task off a CPU that goes
offline. When no CPU of the mask of the task is active, "sched/deadline:
Give a task moved off an offline CPU an active mask" gives it the CPUs
of its cpuset, or else the fallback mask. Keep the task in its root
domain too, as select_fallback_rq() now does. Pick a CPU of the new mask
in that root domain. If the new mask has none there, give the task the
CPUs of its root domain. Skip this if the root domain does not hold the
CPU picked, or holds a CPU on which the task cannot run.

"selftests/sched: Test the root domain of a task in deadline_bw_test"
adds these cases. They failed in each run without this patch, and pass
with it:
 - hotplug_fallback_running
 - hotplug_keeps_root_domain
 - hotplug_spinner_keeps
 - hotplug_waking_keeps
 - rebuild_record_taken
The guests had 7 CPUs and booted with isolcpus=domain,0,1. They ran an
earlier version of this series and of that test, on an older base.

Fixes: 332ac17ef5bf ("sched/deadline: Add bandwidth management for SCHED_DEADLINE tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c     |  89 ++++++++++++++++++
 kernel/sched/deadline.c | 201 ++++++++++++++++++++++++++++++++++++++--
 kernel/sched/sched.h    |   3 +
 3 files changed, 285 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 474b2ab37e2f..9ec9b070fb39 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3280,6 +3280,34 @@ static int __set_cpus_allowed_ptr_locked(struct task_struct *p,
 			dest_cpu = ctx->dl_bw_cpu;
 		if (!task_on_rq_queued(p))
 			p->wake_cpu = dest_cpu;
+	} else {
+		const struct cpumask *span = dl_task_bw_span(p);
+		unsigned int cpu = nr_cpu_ids;
+
+		/*
+		 * Keep @p in the root domain that counts its bandwidth, if
+		 * the new mask holds one of its CPUs. The caller made no
+		 * room for @p on a CPU of the new mask.
+		 *
+		 * Make a sleeping @p wake up there too, unless its wakeup
+		 * CPU is in that root domain and still allowed. If the
+		 * wakeup comes during a rebuild of the sched domains,
+		 * dl_task_bw_span() returns NULL, so select_task_rq_dl()
+		 * cannot correct the wakeup CPU.
+		 */
+		if (span && cpumask_test_cpu(dest_cpu, span))
+			cpu = dest_cpu;
+		else if (span)
+			cpu = cpumask_first_and_and(cpu_valid_mask,
+						    ctx->new_mask, span);
+		if (cpu < nr_cpu_ids) {
+			dest_cpu = cpu;
+			if (!task_on_rq_queued(p) &&
+			    !(cpumask_test_cpu(p->wake_cpu, cpu_valid_mask) &&
+			      cpumask_test_cpu(p->wake_cpu, ctx->new_mask) &&
+			      cpumask_test_cpu(p->wake_cpu, span)))
+				p->wake_cpu = dest_cpu;
+		}
 	}
 
 	do_set_cpus_allowed(p, ctx);
@@ -3685,8 +3713,29 @@ static int __select_fallback_rq(int cpu, struct task_struct *p)
 	int nid = cpu_to_node(cpu);
 	const struct cpumask *nodemask = NULL;
 	enum { cpuset, possible, fail } state = cpuset;
+	const struct cpumask *span;
+	bool span_forced = false;
 	int dest_cpu;
 
+	/*
+	 * Keep a deadline task in the root domain that counts its
+	 * bandwidth, if one of its CPUs is allowed and online.
+	 */
+	span = dl_task_bw_span(p);
+	if (span) {
+		/* Prefer the node of @cpu, as below. */
+		if (nid != -1) {
+			for_each_cpu_and(dest_cpu, span, cpumask_of_node(nid)) {
+				if (is_cpu_allowed(p, dest_cpu))
+					return dest_cpu;
+			}
+		}
+		for_each_cpu_and(dest_cpu, span, p->cpus_ptr) {
+			if (is_cpu_allowed(p, dest_cpu))
+				return dest_cpu;
+		}
+	}
+
 	/*
 	 * If the node that the CPU is on has been offlined, cpu_to_node()
 	 * will return -1. There is no CPU on the node, and we should
@@ -3703,6 +3752,37 @@ static int __select_fallback_rq(int cpu, struct task_struct *p)
 	}
 
 	for (;;) {
+		/* The mask is wider now: look again in that root domain. */
+		if (span && state != cpuset) {
+			for_each_cpu_and(dest_cpu, span, p->cpus_ptr) {
+				if (is_cpu_allowed(p, dest_cpu))
+					goto out;
+			}
+			/*
+			 * The wider mask has no active CPU in that root
+			 * domain. Allow the CPUs of the root domain instead,
+			 * even outside the cpuset. At an offline, the cpuset
+			 * update that comes next sets the real mask. During a
+			 * suspend, that update comes at the resume. Without
+			 * cpusets, the mask stays, as the fallback mask does.
+			 * A task of the top cpuset does not get here: its
+			 * fallback mask holds every CPU of the span. Give @p
+			 * a copy of the span: a rebuild can change the span
+			 * itself.
+			 */
+			if (!span_forced) {
+				struct cpumask *msk = dl_fallback_mask();
+
+				span_forced = true;
+				if (dl_task_bw_span_copy(p, msk) &&
+				    cpumask_intersects(msk, cpu_active_mask) &&
+				    cpumask_subset(msk, task_cpu_possible_mask(p))) {
+					__set_cpus_allowed_force(p, msk);
+					continue;
+				}
+			}
+		}
+
 		/* Any allowed, online CPU? */
 		for_each_cpu(dest_cpu, p->cpus_ptr) {
 			if (!is_cpu_allowed(p, dest_cpu))
@@ -3724,6 +3804,15 @@ static int __select_fallback_rq(int cpu, struct task_struct *p)
 			state = fail;
 			break;
 		case fail:
+			/*
+			 * The span replaced the fallback mask, and has no
+			 * allowed CPU. Try the fallback mask before giving up.
+			 */
+			if (span_forced && span) {
+				span = NULL;
+				__set_cpus_allowed_force(p, task_cpu_fallback_mask(p));
+				break;
+			}
 			BUG();
 			break;
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index f0f26b670df0..dd11c6e16b61 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -282,8 +282,8 @@ static unsigned int dl_bw_gen;
  * domain also holds the CPUs isolated by isolcpus="domain". The new root
  * domains count no task yet.
  *
- * Changed under dl_departed_lock. dl_task_bw_elsewhere() reads it
- * without the lock.
+ * Changed under dl_departed_lock. dl_task_bw_rd(), dl_bw_rebuild_since()
+ * and dl_task_bw_elsewhere() read it without the lock.
  */
 static unsigned int dl_bw_rebuild_seq;
 
@@ -387,6 +387,14 @@ void dl_bw_rebuild_begin(void)
 			dl_record_bw_cpu(dl_se, other);
 	}
 	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
+	/*
+	 * Make the odd value visible before rq_attach_root() clears a CPU
+	 * from the span of its old root domain. That clear_bit() gives no
+	 * ordering. The write of rq->rd is a release already. Pairs with
+	 * the smp_rmb() in dl_bw_rebuild_since(): see
+	 * dl_task_bw_span_copy().
+	 */
+	smp_wmb();
 }
 
 /* End the walk of the task list that dl_clear_root_domains() started. */
@@ -1029,16 +1037,31 @@ static struct rq *find_lock_later_rq(struct task_struct *task, struct rq *rq);
  * active CPU in the mask of @p, and picked @cpu. Return @cpu if the new mask
  * holds it, else an active CPU of the new mask.
  *
+ * Keep @p in the root domain that counts its bandwidth, as select_fallback_rq()
+ * does. This rule comes before the one above, when that root domain holds @cpu
+ * and @p can run on all its CPUs. Then return an active CPU of the new mask in
+ * that root domain. If the new mask has none, give @p the CPUs of that root
+ * domain, and return @cpu.
+ *
  * The new mask drops the affinity the user set. The caller holds the
- * pi_lock of @p and the lock of its rq.
+ * pi_lock of @p and the lock of its rq, with interrupts off.
  */
 static int dl_task_offline_mask(struct task_struct *p, int cpu)
 {
+	struct cpumask *msk = dl_fallback_mask();
 	int fb;
 
 	if (!cpuset_cpus_allowed_fallback(p) ||
 	    !cpumask_intersects(&p->cpus_mask, cpu_active_mask))
 		__set_cpus_allowed_force(p, task_cpu_fallback_mask(p));
+	if (dl_task_bw_span_copy(p, msk) && cpumask_test_cpu(cpu, msk) &&
+	    cpumask_subset(msk, task_cpu_possible_mask(p))) {
+		fb = cpumask_first_and_and(cpu_active_mask, &p->cpus_mask, msk);
+		if (fb < nr_cpu_ids)
+			return fb;
+		__set_cpus_allowed_force(p, msk);
+		return cpu;
+	}
 	if (cpumask_test_cpu(cpu, &p->cpus_mask))
 		return cpu;
 	fb = cpumask_any_and(cpu_active_mask, &p->cpus_mask);
@@ -1047,18 +1070,46 @@ static int dl_task_offline_mask(struct task_struct *p, int cpu)
 
 static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p)
 {
+	const struct cpumask *span;
 	struct rq *later_rq = NULL;
 	struct dl_bw *dl_b;
 
 	later_rq = find_lock_later_rq(p, rq);
+	/*
+	 * Do not take @p out of the root domain that counts it while its
+	 * mask has an active CPU there. find_lock_later_rq() looks in the
+	 * root domain of @rq. Once @rq is offline, a rebuild attaches it to
+	 * def_root_domain. That root domain may not count @p.
+	 */
+	span = dl_task_bw_span(p);
+	if (later_rq && span && !cpumask_test_cpu(later_rq->cpu, span) &&
+	    cpumask_first_and_and(cpu_active_mask, p->cpus_ptr, span) < nr_cpu_ids) {
+		double_unlock_balance(rq, later_rq);
+		later_rq = NULL;
+	}
 	if (!later_rq) {
 		int cpu;
 
 		/*
 		 * If we cannot preempt any rq, fall back to pick any
-		 * online CPU:
+		 * online CPU. Try the root domain that counts @p first.
 		 */
-		cpu = cpumask_any_and(cpu_active_mask, p->cpus_ptr);
+		cpu = nr_cpu_ids;
+		if (span)
+			cpu = cpumask_first_and_and(cpu_active_mask,
+						    p->cpus_ptr, span);
+		if (cpu >= nr_cpu_ids)
+			cpu = cpumask_any_and(cpu_active_mask, p->cpus_ptr);
+		/*
+		 * If no CPU of its mask is active, and the root domain that
+		 * counts the task has an active CPU, keep the task there.
+		 * This happens when the CPU goes offline before cpuset
+		 * updates the mask, and to a task of the top cpuset whose
+		 * user affinity holds only that CPU: cpuset does not change
+		 * its mask.
+		 */
+		if (cpu >= nr_cpu_ids && span)
+			cpu = cpumask_first_and(cpu_active_mask, span);
 		if (cpu >= nr_cpu_ids) {
 			/*
 			 * Failed to find any suitable CPU.
@@ -1112,7 +1163,8 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 	 *
 	 * Move nothing while the sched domains are rebuilt, or before the
 	 * walk that follows has counted @p, as dl_task_move_bw() does. The
-	 * walk counts @p: see dl_task_rebuild_cpu().
+	 * CPU picked above then had no span to prefer. The walk counts @p:
+	 * see dl_task_rebuild_cpu().
 	 */
 	scoped_guard (raw_spinlock, &dl_departed_lock) {
 		if (dl_bw_move_blocked(p))
@@ -3139,6 +3191,7 @@ static int
 select_task_rq_dl(struct task_struct *p, int cpu, int flags)
 {
 	struct task_struct *curr, *donor;
+	const struct cpumask *span;
 	bool select_rq;
 	struct rq *rq;
 
@@ -3179,6 +3232,20 @@ select_task_rq_dl(struct task_struct *p, int cpu, int flags)
 		    dl_task_is_earliest_deadline(p, cpu_rq(target)))
 			cpu = target;
 	}
+
+	/*
+	 * Keep @p in the root domain that counts its bandwidth. Its mask
+	 * can hold CPUs of another root domain, with isolcpus="domain",
+	 * and @p can sleep on one of them.
+	 */
+	span = dl_task_bw_span(p);
+	if (span && !cpumask_test_cpu(cpu, span)) {
+		unsigned int in_span;
+
+		in_span = cpumask_first_and_and(span, p->cpus_ptr, cpu_active_mask);
+		if (in_span < nr_cpu_ids)
+			cpu = in_span;
+	}
 	rcu_read_unlock();
 
 	return cpu;
@@ -3544,6 +3611,17 @@ static struct task_struct *pick_earliest_pushable_dl_task(struct rq *rq, int cpu
 
 /* Access rule: must be called on local CPU with preemption disabled */
 static DEFINE_PER_CPU(cpumask_var_t, local_cpu_mask_dl);
+static DEFINE_PER_CPU(cpumask_var_t, dl_fallback_mask_pcpu);
+
+/*
+ * Return a per-CPU scratch mask for select_fallback_rq() and
+ * dl_task_offline_migration(). The caller must keep interrupts off while it
+ * uses the mask.
+ */
+struct cpumask *dl_fallback_mask(void)
+{
+	return this_cpu_cpumask_var_ptr(dl_fallback_mask_pcpu);
+}
 
 static int find_later_rq(struct task_struct *task)
 {
@@ -4001,6 +4079,106 @@ static unsigned int dl_task_admit_cpu(struct task_struct *p)
 	return cpu;
 }
 
+/*
+ * Return the root domain that counts the bandwidth of @p, or NULL if none
+ * does. Set *@seq to the value of dl_bw_rebuild_seq it was found under.
+ * The mask of @p can hold CPUs of another root domain, with
+ * isolcpus="domain". Where a CPU is picked for @p, a CPU of this root
+ * domain comes first: no other root domain admitted @p.
+ *
+ * Return NULL while the sched domains are rebuilt. The CPU recorded can
+ * then be in def_root_domain for a while, before it joins its new root
+ * domain. Meanwhile, the span of def_root_domain holds the isolated CPUs
+ * and only some housekeeping CPUs. A caller could send a housekeeping
+ * task to an isolated CPU.
+ *
+ * Return NULL also for a task that the walk of the task list after the
+ * rebuild has not reached yet. Its dl_bw_gen is not current.
+ *
+ * Test the class of @p, not its policy. A task that left the class keeps its
+ * bandwidth until its 0-lag time. A boost can bring it back into the class
+ * before then, while its policy is not SCHED_DEADLINE. Its moves then move
+ * that bandwidth, so keep such a task in this root domain too.
+ *
+ * The caller holds the pi_lock or the rq lock of @p. With interrupts
+ * off, the root domain is not freed.
+ */
+static struct root_domain *dl_task_bw_rd(struct task_struct *p, unsigned int *seq)
+{
+	struct root_domain *rd;
+	int cpu;
+
+	/* Pairs with the release in dl_clear_root_domains(). */
+	*seq = smp_load_acquire(&dl_bw_rebuild_seq);
+	if (!dl_task(p) || dl_entity_is_special(&p->dl) ||
+	    !p->dl.dl_bw || (*seq & 1))
+		return NULL;
+	cpu = READ_ONCE(p->dl.dl_bw_cpu);
+	if (cpu < 0 || READ_ONCE(p->dl.dl_bw_gen) != READ_ONCE(dl_bw_gen))
+		return NULL;
+	/*
+	 * Return NULL if the CPU recorded is inactive and a rebuild has
+	 * attached it to def_root_domain: def_root_domain does not count @p
+	 * then. A CPU going offline keeps its root domain until the rebuild
+	 * attaches it to def_root_domain. Until then, the root domain of the
+	 * CPU recorded still counts @p. The walk after the rebuild records
+	 * an active CPU with @p, or leaves @p out.
+	 *
+	 * dl_bw_def tells this case apart from a task that def_root_domain
+	 * counts. The CPUs that isolcpus="domain" isolates are in
+	 * def_root_domain, and so are the CPUs of an isolated partition. A
+	 * task recorded on such a CPU has dl_bw_def set.
+	 */
+	rd = rcu_dereference_root_domain(cpu_rq(cpu)->rd);
+	if (!cpu_active(cpu) && rd == &def_root_domain && !READ_ONCE(p->dl.dl_bw_def))
+		return NULL;
+	return rd;
+}
+
+/*
+ * Return true if a rebuild of the sched domains started since @seq was
+ * read. A rebuild writes rq->rd, and the spans, after it makes
+ * dl_bw_rebuild_seq odd.
+ */
+static inline bool dl_bw_rebuild_since(unsigned int seq)
+{
+	/* Pairs with the smp_wmb() in dl_bw_rebuild_begin(). */
+	smp_rmb();
+	return READ_ONCE(dl_bw_rebuild_seq) != seq;
+}
+
+/*
+ * Return the CPUs of the root domain that counts the bandwidth of @p, or
+ * NULL: see dl_task_bw_rd(). The mask is not a copy: a rebuild that
+ * starts after the return can change it. Test bits of it only. To give
+ * the mask to @p, use dl_task_bw_span_copy().
+ */
+const struct cpumask *dl_task_bw_span(struct task_struct *p)
+{
+	unsigned int seq;
+	struct root_domain *rd = dl_task_bw_rd(p, &seq);
+
+	if (!rd || dl_bw_rebuild_since(seq))
+		return NULL;
+	return rd->span;
+}
+
+/*
+ * Copy into @dst the CPUs of the root domain that counts the bandwidth of
+ * @p: see dl_task_bw_rd(). Return false if none does, or if a rebuild of
+ * the sched domains started before the copy ended.
+ */
+bool dl_task_bw_span_copy(struct task_struct *p, struct cpumask *dst)
+{
+	unsigned int seq;
+	struct root_domain *rd = dl_task_bw_rd(p, &seq);
+
+	if (!rd)
+		return false;
+	cpumask_copy(dst, rd->span);
+	return !dl_bw_rebuild_since(seq);
+}
+
 static void set_cpus_allowed_dl(struct task_struct *p,
 				struct affinity_context *ctx)
 {
@@ -4190,9 +4368,12 @@ void __init init_sched_dl_class(void)
 {
 	unsigned int i;
 
-	for_each_possible_cpu(i)
+	for_each_possible_cpu(i) {
 		zalloc_cpumask_var_node(&per_cpu(local_cpu_mask_dl, i),
 					GFP_KERNEL, cpu_to_node(i));
+		zalloc_cpumask_var_node(&per_cpu(dl_fallback_mask_pcpu, i),
+					GFP_KERNEL, cpu_to_node(i));
+	}
 }
 
 /*
@@ -4570,7 +4751,11 @@ static void dl_clear_root_domains(void)
 	 * and start the walk of the task list (see dl_bw_move_blocked()).
 	 */
 	WARN_ON_ONCE(!(dl_bw_rebuild_seq & 1));
-	WRITE_ONCE(dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
+	/*
+	 * Order the writes of rq->rd and of dl_bw_gen before the even
+	 * value. Pairs with the acquire in dl_task_bw_rd().
+	 */
+	smp_store_release(&dl_bw_rebuild_seq, dl_bw_rebuild_seq + 1);
 	WRITE_ONCE(dl_bw_walking, true);
 	for_each_possible_cpu(cpu) {
 		if (!dl_bw_visited(cpu, cookie))
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 65d6566e6e04..c9111f7d1341 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -446,6 +446,9 @@ extern bool __checkparam_dl(const struct sched_attr *attr);
 extern bool dl_param_changed(struct task_struct *p, const struct sched_attr *attr);
 extern int  dl_cpuset_cpumask_can_shrink(const struct cpumask *cur, const struct cpumask *trial);
 extern int  dl_bw_deactivate(int cpu);
+extern const struct cpumask *dl_task_bw_span(struct task_struct *p);
+extern bool dl_task_bw_span_copy(struct task_struct *p, struct cpumask *dst);
+extern struct cpumask *dl_fallback_mask(void);
 extern s64 dl_scaled_delta_exec(struct rq *rq, struct sched_dl_entity *dl_se, s64 delta_exec);
 /*
  * SCHED_DEADLINE supports servers (nested scheduling) with the following
-- 
2.47.3

