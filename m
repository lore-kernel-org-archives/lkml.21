Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628318;
	b=kR7etophqIwEEP6mJnQn0Xc5W1kZ3/t+o4usyijKHMtlk1Go70mIHbR+CQq3mRBD33Q5
	 O/80efgPVdUsc+ezNsk0h0jCjTYTf2psdDl9gr9bvI+pdukNbjsvyX3lwxTKCkHW0uJPR
	 wFSKISj2D5GAOSoeAWi6oQtMf6W3kIKWJ6bVmf/5cqcEgIqPAXVBT5MBcat13JFE2iKWD
	 +LegLw6cyCz4AGnrlUAYxUSAe52JHhyTuCNNGhdNqod2ILul3rbhYz5VfPGzc60XLIB0i
	 POkcn6CEg2LjLaqV+KDOz+Tyquxmrgt83jMw8nEkFlytACZ/bnH1JKCgUh5JTlpYkVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628318;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RpPyCXRRMTEmP//ageSKzuJWudcJ6ghxpQ6GI5MJ2cw=;
	b=ZqmLJJL/oKAe9+vPJNv79iO40UFeOnDQ67EWsplaGguvzw+5zYLJszV/V7qWtnGStXKl
	 CR+ioF3CYjnSoH5KcBFJE6E3ycVBx0eolsqgvgRWyFNgFPLiPg0LtEJyKst6LWgEc1U9D
	 /2qsCY9r6V8d0cotVXEX1WI77z95MKZnR1cR8wuLBQC98o8SXdL10TwX2KW4uWYiaTgjK
	 eiOL2pPAd2bkVojN5HDxV3VY3GL7zLSOTsRdP9vNbnMtxbrFIRtiITx0XECnZBPbEQAIc
	 zUbHSjgRIY9BX9DygsIEHbhB23hXbekw3v8+dWYVg7txx3dbK7Tql/Hry1hTTt3SmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gbxcP315;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADA5606A6B9
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADA5606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=gbxcP315
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=RpPyCXRRMTEmP//ageSKzuJWudcJ6ghxpQ6GI5MJ2cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=gbxcP315aBVNniRXNU29f7ruATgUyb0BYhIAYUhK442nSuNMkVbwtegZ6ktIt43zw
	 F4emxmya87PeIwSvuSsqoUFRn50dCy25Lp8tz4xYfktr4nUkxf/icBCDSkEJd3sBzT
	 eIHmLMtkJtYLwZqySu0wNnjBke1beIZ9Rtldn7NGZBJSxO0Nen9pC+J4M7Rahgao+l
	 2ENcJPBCp76pGsqWOl1tDxX0q0ZdTAysVXUrrRueq7bd8bch6D049h95qtDWLC3sPZ
	 ZgIAdSETsxhecm9WEewVkGOYYpSY8Ioc80czGrAdTXU7Qu9n6UJNgXnInxzzHGrxhk
	 CJ75pScVMbtFw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF6rsLzhvM;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 08/14] sched/deadline: Fit the period of a boosted task to new parameters
Date: Fri, 18 Dec 2026 16:11:45 -0500
Message-ID: <a6907bd2203dda3fab305c1d30195df464677a66.1797623146.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
References: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Keep the debt of a task across a change of
parameters", in the deadline series, fits the period in progress to
new parameters at sched_setattr(). The task keeps the debt it ran up
under the old ones. That patch leaves a boosted task alone, since the
task runs on the reservation of its donor. It records the old
parameters in dl_kept_*. The first enqueue after the deboost fits the
period with them.

But a boosted task runs in its own period until the first refill from
its donor. That refill holds the boost: it keeps the task's own period
aside until the deboost. "sched/deadline: Restore the owner's period
at a deboost in the class", earlier in this series, added this. Either
way, the fit waits for the first enqueue after the deboost. This has
two outcomes:
- A task that leaves the class at its deboost is not enqueued in it.
  Its 0-lag time then comes from the old period, and its bandwidth can
  leave total_bw before its debt is repaid. Admission control can then
  admit too much. Other deadline tasks can then miss their deadlines.
- A task that stays in the class is fitted too late.
  rt_mutex_setprio() has already compared it with its top waiter, by
  the deadline of the old parameters. A fit that moves that deadline
  past the waiter's does not boost the task again. The task is
  throttled, and its waiter waits for its next period. The waiter can
  then miss its own deadline.

A boosted task can also wait on a second rt_mutex. In the deadline
series, dl_check_blocked_params() checks such a waiter at the change,
but not while it is boosted. The check then waits for its next enqueue.
Before that, the chain walk copies the task's deadline into its waiter
node. The node is then sorted by a deadline that the check would have
moved later. The task would then get that rt_mutex before a waiter with
an earlier deadline.

Fix this by fitting the period of a boosted task with the same rules:
- A held boost keeps the task's own period in own_*. Fit that copy at
  the change. dl_end_held_boost() puts it back at the deboost.
- Before the first refill, dl_kept_* records the old parameters, as in
  the deadline series. If the refill comes first,
  dl_hold_refilled_boost() fits the period with them. If the deboost
  comes first, dl_deboost() fits it, or the new dl_drop_boost_out() for
  a task that leaves the class. Every deboost now clears dl_kept_*. So
  the fit at the first enqueue after the deboost can no longer run.
  Remove it, with dl_refit_period().
- Until the fit, the new dl_zerolag_period() counts the 0-lag time from
  a fitted copy of the period. A task that blocks or leaves the class
  during the boost then releases its bandwidth at the right time.
- dl_deboost() now checks the runtime left itself, at the deboost. The
  next enqueue is too late for a task blocked on another rt_mutex.
  dl_proxy_block() now clears dl_new_params after its own check, so
  that the deboost does not check the same parameters again.
- rt_mutex_setprio() deboosts a task whose parameters changed during
  the boost. Then it compares the task with its top waiter, with the
  fitted deadline. A walk whose donor did not change still returns
  early, before this: dl_donor_unchanged() does not test dl_new_params.

New parameters of a boosted task still take effect only at the refill
that holds the boost, or at the deboost. Until then, a lower bandwidth
is not enforced, as on v7.4-rc2.

These cases of deadline_bw_test, added later in this series, fail
without this patch:
- deboost_out_new_params: the main thread changes the owner's
  parameters before any refill. The owner then leaves the class at its
  deboost. Its bandwidth must stay in total_bw until its debt is repaid
  under the new parameters.
- deboost_new_params_reboost: the owner changes its parameters while
  boosted, and runs past its share. At the deboost, its fitted deadline
  is later than that of another waiter, which must boost it again.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/sched.h   |  10 +-
 kernel/sched/core.c     |  11 +-
 kernel/sched/deadline.c | 319 +++++++++++++++++++++++++++-------------
 kernel/sched/sched.h    |   2 +
 kernel/sched/syscalls.c |   2 +-
 5 files changed, 236 insertions(+), 108 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index f4d1a7b0eae2..4c25239cf069 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -772,10 +772,12 @@ struct sched_dl_entity {
 
 	/*
 	 * A boosted task keeps its period when sched_setattr() changes its
-	 * parameters. @dl_kept_runtime, @dl_kept_deadline and @dl_kept_period
-	 * are then the parameters which that period has. The first enqueue
-	 * after the deboost fits the period to the new parameters: see
-	 * dl_refit_period(). @dl_kept_period is 0 when there is nothing to
+	 * parameters before the first refill from its donor.
+	 * @dl_kept_runtime, @dl_kept_deadline and @dl_kept_period are then
+	 * the parameters which that period has. The first refill, which
+	 * holds the boost, or the deboost fits the period to the new
+	 * parameters: see dl_hold_refilled_boost(), dl_deboost() and
+	 * dl_drop_boost_out(). @dl_kept_period is 0 when there is nothing to
 	 * fit.
 	 */
 	u64				dl_kept_runtime;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 8183dba872ee..13a530469e23 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8106,8 +8106,15 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 		 *          running task
 		 */
 		if (dl_prio(prio)) {
+			/*
+			 * A boosted task whose parameters changed gets back its
+			 * own period, fitted to them, only at the deboost.
+			 * Deboost it first, so that the top waiter is compared
+			 * with that deadline.
+			 */
 			if (!dl_prio(p->normal_prio) ||
 			    (pi_task && dl_prio(pi_task->prio) &&
+			     !(p->dl.dl_new_params && p->dl.pi_se != &p->dl) &&
 			     dl_entity_preempt(&pi_task->dl, &p->dl))) {
 				struct sched_dl_entity *old_pi_se = p->dl.pi_se;
 
@@ -8130,12 +8137,12 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			}
 		} else if (rt_prio(prio)) {
 			if (dl_prio(oldprio))
-				old_donor = dl_drop_boost(&p->dl);
+				old_donor = dl_drop_boost_out(&p->dl);
 			if (oldprio < prio)
 				scope->flags |= ENQUEUE_HEAD;
 		} else {
 			if (dl_prio(oldprio))
-				old_donor = dl_drop_boost(&p->dl);
+				old_donor = dl_drop_boost_out(&p->dl);
 			if (rt_prio(oldprio))
 				p->rt.timeout = 0;
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index a88cf767b0eb..64cbe454809a 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -155,13 +155,13 @@ static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se);
 
 /*
- * Record that a replenishment changes the runtime of @dl_se while it is
- * boosted. At the first refill, dl_hold_refilled_boost() saves the
- * task's own deadline and runtime. Call this before the replenishment
- * adds runtime or moves the deadline. A task with no parameters of its
- * own at the first refill, or no period yet, has no period to save. The
- * deboost then starts a period of its own. Later refills of the
- * same boost save nothing, even if the task gets parameters meanwhile.
+ * Record that a replenishment changes the runtime of @dl_se while
+ * boosted. At the first refill, hold the boost: dl_hold_refilled_boost()
+ * saves the task's own period. Call this before the replenishment moves
+ * the deadline or adds runtime. A task with no parameters of its own at
+ * the first refill, or no period yet, has no period to save. Later
+ * refills of the same boost save nothing, even if the task gets
+ * parameters meanwhile.
  */
 static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
 {
@@ -179,6 +179,18 @@ static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
 static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task);
 static int start_dl_timer(struct sched_dl_entity *dl_se);
 
+static void update_dl_entity(struct sched_dl_entity *dl_se);
+static inline bool dl_in_constrained_gap(struct sched_dl_entity *dl_se);
+
+/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
+static inline bool dl_task_pi_blocked(struct task_struct *p)
+{
+	return p->pi_blocked_on;
+}
+
+static void dl_fit_period(struct sched_dl_entity *dl_se, u64 old_runtime,
+			  u64 old_deadline, u64 old_period, bool asleep);
+
 /*
  * End the boost of @dl_se, whose task stays in the class. Then bring the
  * runtime and the deadline of the task back to its own parameters:
@@ -189,10 +201,27 @@ static int start_dl_timer(struct sched_dl_entity *dl_se);
  *    start that period if it has started.
  *  - After a refill of a task that had no parameters of its own at the
  *    refill, start a new period now, or at the wakeup of a task asleep.
- *  - Without a refill, the task keeps the runtime and the deadline of its
- *    own reservation.
- * Do it now: the next enqueue is too late for a task blocked on another
- * rt_mutex. The chain walk copies its deadline into its waiter node first.
+ *  - If sched_setattr() changed the parameters during the boost, before
+ *    any refill, fit the period to them with dl_fit_period(). It uses the
+ *    old parameters recorded at the change in dl_kept_*.
+ *  - If dl_new_params is still set, check the runtime left against the
+ *    parameters, as a wakeup does.
+ *  - Otherwise, keep the runtime and the deadline of the task's own
+ *    reservation.
+ *
+ * Do this now: the next enqueue is too late for a task blocked on another
+ * rt_mutex. The chain walk copies its deadline into its waiter node
+ * first. rt_mutex_setprio() then compares the result with the top waiter.
+ *
+ * Leave dl_new_params set, and the check to the next enqueue, in two
+ * cases:
+ *  - The task is asleep on anything but an rt_mutex. A period started now
+ *    would run while it sleeps.
+ *  - The task has a constrained deadline, and is past its deadline and
+ *    before its next period. The enqueue throttles it until that period:
+ *    see dl_check_constrained_dl().
+ * A throttled task needs no check: its replenishment uses the new
+ * parameters.
  *
  * The caller holds the rq lock and the pi_lock of the task, and has
  * updated the rq clock.
@@ -200,6 +229,9 @@ static int start_dl_timer(struct sched_dl_entity *dl_se);
 struct task_struct *dl_deboost(struct sched_dl_entity *dl_se)
 {
 	struct task_struct *p = dl_task_of(dl_se), *old_donor;
+	u64 kept_runtime = dl_se->dl_kept_runtime;
+	u64 kept_deadline = dl_se->dl_kept_deadline;
+	u64 kept_period = dl_se->dl_kept_period;
 	bool asleep = !task_on_rq_queued(p) && !p->pi_blocked_on;
 	bool held = dl_end_held_boost(dl_se, asleep);
 	bool own = held;
@@ -251,13 +283,65 @@ struct task_struct *dl_deboost(struct sched_dl_entity *dl_se)
 			resched_curr(rq);
 		}
 	}
+
+	/*
+	 * Without a held boost and without a refill, fit the period with the
+	 * recorded parameters. After a refill, the period started above follows
+	 * the new parameters. A held boost had its own period fitted at the
+	 * change, or at the refill that held it. In all three cases, no check
+	 * is due.
+	 */
+	if (kept_period) {
+		if (!own && dl_se->deadline && dl_se->dl_runtime)
+			dl_fit_period(dl_se, kept_runtime, kept_deadline,
+				      kept_period, asleep);
+		dl_se->dl_new_params = 0;
+	} else if (held) {
+		dl_se->dl_new_params = 0;
+	}
+
+	if (!task_on_rq_queued(p) && !dl_task_pi_blocked(p))
+		return old_donor;
+	if (dl_se->dl_new_params && !dl_se->dl_throttled && dl_in_constrained_gap(dl_se))
+		return old_donor;
+	if (dl_se->dl_new_params) {
+		dl_se->dl_new_params = 0;
+		if (!dl_se->dl_throttled)
+			update_dl_entity(dl_se);
+	}
 	return old_donor;
 }
 
-/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
-static inline bool dl_task_pi_blocked(struct task_struct *p)
+static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
+			     u64 *start, u64 *deadline, s64 *runtime,
+			     u64 old_runtime, u64 old_deadline, u64 old_period,
+			     bool run, bool asleep);
+
+/*
+ * End the boost of @dl_se, whose task leaves the class. If sched_setattr()
+ * changed its parameters before any refill of the boost, fit its period
+ * to them. switched_from_dl() has already worked out the 0-lag time from
+ * a copy of the period fitted the same way: see dl_zerolag_period(). Out
+ * of the class, the task does not continue its job, and is not throttled.
+ * Return the old donor to put, as dl_drop_boost() does.
+ *
+ * The caller holds the rq lock and the pi_lock of the task, and has
+ * updated the rq clock. The task is not on its dl_rq.
+ */
+struct task_struct *dl_drop_boost_out(struct sched_dl_entity *dl_se)
 {
-	return p->pi_blocked_on;
+	u64 kept_runtime = dl_se->dl_kept_runtime;
+	u64 kept_deadline = dl_se->dl_kept_deadline;
+	u64 kept_period = dl_se->dl_kept_period;
+	bool saved = kept_period && !dl_se->dl_donor_refill;
+	struct task_struct *old_donor = dl_drop_boost(dl_se);
+
+	if (saved && dl_se->deadline && dl_se->dl_runtime && kept_runtime)
+		dl_setattr_place(dl_se, rq_clock(rq_of_dl_se(dl_se)),
+				 &dl_se->period_start, &dl_se->deadline,
+				 &dl_se->runtime, kept_runtime, kept_deadline,
+				 kept_period, false, false);
+	return old_donor;
 }
 #else /* !CONFIG_RT_MUTEXES: */
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
@@ -1011,6 +1095,41 @@ static void dl_change_utilization(struct task_struct *p, u64 new_bw)
 }
 
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se);
+static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
+			     u64 *start, u64 *deadline, s64 *runtime,
+			     u64 old_runtime, u64 old_deadline, u64 old_period,
+			     bool run, bool asleep);
+
+/*
+ * Return the start of the next period of @dl_se, which its 0-lag time
+ * counts from. Set *@runtime to the runtime left in the period.
+ *
+ * Before the first refill from its donor, a boosted task whose
+ * parameters changed keeps its old period until its deboost. Fit a copy
+ * of it to the new parameters, as the deboost does: see
+ * dl_setattr_period(). The task does not continue its job here, so the
+ * copy keeps no runtime. Its next period then starts when its debt, if
+ * any, is repaid. This matters when the task blocks while boosted, or
+ * leaves the class at its deboost: switched_from_dl() runs before
+ * dl_drop_boost_out() fits the period.
+ */
+static u64 dl_zerolag_period(struct sched_dl_entity *dl_se, struct rq *rq,
+			     s64 *runtime)
+{
+	u64 start = dl_se->period_start, deadline = dl_se->deadline;
+	u64 release = dl_se->release;
+
+	*runtime = dl_se->runtime;
+	if (dl_se->dl_kept_period && !dl_se->dl_donor_refill &&
+	    deadline && dl_se->dl_runtime && dl_se->dl_kept_runtime) {
+		dl_setattr_place(dl_se, rq_clock(rq), &start, &deadline, runtime,
+				 dl_se->dl_kept_runtime, dl_se->dl_kept_deadline,
+				 dl_se->dl_kept_period, false, false);
+		/* dl_setattr_place() can move the release: this is a copy. */
+		dl_se->release = release;
+	}
+	return start + dl_se->dl_period;
+}
 static void __dl_clear_params(struct sched_dl_entity *dl_se);
 static void dl_release_params(struct sched_dl_entity *dl_se);
 static unsigned int dl_task_root_domain_cpu(struct task_struct *p);
@@ -1041,19 +1160,20 @@ static unsigned int dl_task_root_domain_cpu(struct task_struct *p);
  */
 static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
 {
+	s64 runtime;
 	/* Time to the next period. Negative if it has started. */
-	s64 left = dl_next_period(dl_se) - rq_clock(rq);
+	s64 left = dl_zerolag_period(dl_se, rq, &runtime) - rq_clock(rq);
 
 	/* A task with no period yet has used no runtime: no 0-lag time. */
 	if (!dl_se->deadline)
 		return -1;
 
-	if (dl_se->runtime < 0) {
+	if (runtime < 0) {
 		/*
 		 * Overrun: the 0-lag time is after the next period, by the time
 		 * needed to pay the overrun back at the reserved bandwidth.
 		 */
-		u64 overrun = -dl_se->runtime;
+		u64 overrun = -runtime;
 		u64 room = S64_MAX - max(left, 0LL);
 
 		/*
@@ -1082,13 +1202,13 @@ static s64 dl_time_to_zerolag(struct sched_dl_entity *dl_se, struct rq *rq)
 	 * passed. The runtime left is more than the bandwidth gives until
 	 * the next period.
 	 */
-	if (dl_se->runtime > mul_u64_u64_div_u64(left, dl_se->dl_runtime,
-						 dl_se->dl_period)) {
+	if (runtime > mul_u64_u64_div_u64(left, dl_se->dl_runtime,
+					  dl_se->dl_period)) {
 		return -1;
 	}
 
 	/* The quotient is at most @left here. */
-	return left - mul_u64_u64_div_u64(dl_se->runtime, dl_se->dl_period,
+	return left - mul_u64_u64_div_u64(runtime, dl_se->dl_period,
 					  dl_se->dl_runtime);
 }
 
@@ -1572,7 +1692,6 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 
 static void
 enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags);
-static void dl_refit_period(struct sched_dl_entity *dl_se, bool asleep);
 static void enqueue_task_dl(struct rq *rq, struct task_struct *p, int flags);
 static void dequeue_dl_entity(struct sched_dl_entity *dl_se, int flags);
 static void wakeup_preempt_dl(struct rq *rq, struct task_struct *p, int flags);
@@ -2079,6 +2198,7 @@ void dl_proxy_block(struct task_struct *p)
 	    dl_time_before(dl_se->deadline, rq_clock(rq)) &&
 	    dl_time_before(rq_clock(rq), dl_next_period(dl_se)))
 		goto unlock;
+	dl_se->dl_new_params = 0;
 	update_dl_entity(dl_se);
 unlock:
 	__task_rq_unlock(rq, p, &rf);
@@ -3489,14 +3609,6 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	WARN_ON_ONCE(on_dl_rq(dl_se));
 	update_stats_enqueue_dl(dl_rq_of_se(dl_se), dl_se, flags);
 
-	/*
-	 * sched_setattr() changed the parameters of the task while it was
-	 * boosted. Fit its period to them now. A task that is not boosted
-	 * gets this fit at the change.
-	 */
-	if (dl_se->dl_new_params && dl_se->dl_kept_period &&
-	    !is_dl_boosted(dl_se))
-		dl_refit_period(dl_se, flags & ENQUEUE_WAKEUP);
 	new_params = dl_se->dl_new_params;
 
 	/*
@@ -3537,8 +3649,8 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	/*
 	 * Clear the flag: the code below checks the runtime left, as a
 	 * wakeup does. A throttled task keeps the flag until its
-	 * replenishment. A boosted task runs on its donor's reservation:
-	 * keep the flag for its first enqueue after the deboost.
+	 * replenishment. A boosted task keeps the flag: dl_deboost() checks
+	 * it at the deboost.
 	 */
 	if (!is_dl_boosted(dl_se))
 		dl_se->dl_new_params = 0;
@@ -5629,16 +5741,17 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 		 * start a new period now for a task that waits on an
 		 * rt_mutex, as setup_new_dl_entity() does at an enqueue.
 		 *
-		 * A task that comes back to the class keeps its deadline. For
-		 * a constrained task, that deadline can have passed before its
-		 * next period. As dl_check_constrained_dl() and
-		 * dl_proxy_block() do, leave such a task alone unless it is
-		 * boosted. Its wakeup throttles it until its next period.
+		 * A task that comes back to the class keeps its deadline. If
+		 * sched_setattr() brought it back, dl_check_blocked_params()
+		 * has checked its runtime. For a constrained task, that
+		 * deadline can have passed before its next period. As
+		 * dl_check_constrained_dl() and dl_proxy_block() do, leave
+		 * such a task alone unless it is boosted. Its wakeup
+		 * throttles it until its next period.
 		 */
 		if (dl_task_pi_blocked(p) && !p->dl.dl_throttled &&
 		    dl_time_before(p->dl.deadline, rq_clock(rq)) &&
-		    (is_dl_boosted(&p->dl) ||
-		     !dl_time_before(rq_clock(rq), dl_next_period(&p->dl))))
+		    (is_dl_boosted(&p->dl) || !dl_in_constrained_gap(&p->dl)))
 			replenish_dl_new_period(&p->dl, rq);
 
 		return;
@@ -5974,34 +6087,6 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	return err;
 }
 
-#ifdef CONFIG_RT_MUTEXES
-/*
- * A boosted task is refilled from its donor when its runtime is used up,
- * or when its deadline has passed. A wakeup also refills it when the
- * donor's density does not allow the runtime left. After the first
- * refill, the runtime and the deadline of the task are no longer those
- * of its own reservation. So save them in own_* at that refill: this
- * holds the boost. dl_deboost() puts them back.
- *
- * Keep the runtime left if the task's own deadline is still ahead.
- * Otherwise save no runtime. A negative runtime is an overrun that comes
- * from the boost, so the task's own reservation does not pay for it (see
- * replenish_dl_entity()).
- *
- * The caller holds the rq lock of the task, and has updated the rq clock.
- */
-static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
-{
-	u64 now = rq_clock(rq_of_dl_se(dl_se));
-
-	dl_se->own_deadline = dl_se->deadline;
-	dl_se->own_runtime = dl_time_before(now, dl_se->deadline) ?
-			     max_t(s64, dl_se->runtime, 0) : 0;
-	dl_se->own_period_start = dl_se->period_start;
-	dl_se->dl_boost_held = 1;
-}
-#endif /* CONFIG_RT_MUTEXES */
-
 /*
  * Return @a * @b / @c rounded up, capped at @cap. With a raised
  * sched_deadline_period_max_us, a runtime times a ratio of period to
@@ -6227,16 +6312,22 @@ static void dl_fit_period(struct sched_dl_entity *dl_se, u64 old_runtime,
  * its deadline into its waiter node before any wakeup, so that deadline
  * must be right at once.
  *
- * A boosted task runs on the reservation of its donor. Leave its period
- * as it is, and record the parameters of that period. Its first enqueue
- * after the deboost fits the period with dl_refit_period(). A task with
- * @pending set gets the wakeup check instead.
+ * For a boosted task, it depends on the boost:
+ *  - A held boost keeps the task's own period aside, and the task does
+ *    not run in it. Fit that period. dl_end_held_boost() puts it back.
+ *  - Any other boost runs the task in its own period until the first
+ *    refill from its donor. Record the parameters of that period in
+ *    dl_kept_* at the first change before that refill. If the refill
+ *    comes first, it holds the boost, and dl_hold_refilled_boost() fits
+ *    the period with them. If the deboost comes first, dl_deboost() or
+ *    dl_drop_boost_out() fits it. A task with @pending set gets the
+ *    wakeup check at the deboost instead.
  *
- * Return true if the runtime left still needs the check that a wakeup
- * does, or the period still needs a fit. This is the case for a task
- * with no period in progress: its next enqueue checks it. It is also the
- * case for a boosted task. Return false for any other task: it is now
- * in a period of the new parameters. A wakeup check would round its
+ * Return true to keep dl_new_params set. A boosted task keeps it until
+ * its deboost. A task with no period in progress keeps it until its
+ * next enqueue, which checks the runtime left as a wakeup does. Return
+ * false for any other task: it is now in a period of the new
+ * parameters. A wakeup check would round its
  * runtime and deadline to about a microsecond. It could then find an
  * overflow and start a new period, which would drop the debt.
  *
@@ -6259,8 +6350,17 @@ static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_runtime,
 	if (!dl_se->deadline || !dl_se->dl_runtime || !old_runtime || !old_period)
 		return true;
 
+	if (dl_se->dl_boost_held) {
+		dl_se->dl_kept_period = 0;
+		dl_setattr_place(dl_se, rq_clock(rq_of_dl_se(dl_se)),
+				 &dl_se->own_period_start, &dl_se->own_deadline,
+				 &dl_se->own_runtime, old_runtime, old_deadline,
+				 old_period, false, false);
+		return true;
+	}
+
 	if (is_dl_boosted(dl_se)) {
-		if (!pending) {
+		if (!pending && !dl_se->dl_donor_refill) {
 			dl_se->dl_kept_runtime = old_runtime;
 			dl_se->dl_kept_deadline = old_deadline;
 			dl_se->dl_kept_period = old_period;
@@ -6273,28 +6373,6 @@ static bool dl_setattr_period(struct sched_dl_entity *dl_se, u64 old_runtime,
 	return false;
 }
 
-/*
- * Fit the period that @dl_se kept across a boost to its parameters, as
- * sched_setattr() does for a task that is not boosted. Without this
- * fit, the task keeps the next period that its debt gave at the old
- * bandwidth. With a tiny old dl_runtime, that period can be days ahead.
- * At a wakeup, the task is @asleep. If the fit does not throttle it,
- * the wakeup then checks its runtime left.
- *
- * The caller holds the rq lock and has updated the rq clock. The task
- * is not on its dl_rq.
- */
-static void dl_refit_period(struct sched_dl_entity *dl_se, bool asleep)
-{
-	u64 old_runtime = dl_se->dl_kept_runtime;
-	u64 old_deadline = dl_se->dl_kept_deadline;
-	u64 old_period = dl_se->dl_kept_period;
-
-	dl_se->dl_kept_period = 0;
-	dl_se->dl_new_params = 0;
-	dl_fit_period(dl_se, old_runtime, old_deadline, old_period, asleep);
-}
-
 #ifdef CONFIG_RT_MUTEXES
 /*
  * Check the runtime left of @p now, as a wakeup does, before
@@ -6307,12 +6385,12 @@ static void dl_refit_period(struct sched_dl_entity *dl_se, bool asleep)
  *
  * Leave the flag set in three cases. A later event takes the new
  * parameters into account:
- * - a boosted task: its first enqueue after the deboost;
+ * - a boosted task: its deboost;
  * - a throttled task: its first enqueue after its replenishment;
  * - a task in its constrained gap: its wakeup.
  *
- * A deboost while @p stays blocked does not call this: its waiter keeps
- * the unchecked deadline until the wakeup.
+ * A deboost while @p stays blocked does not call this: dl_deboost()
+ * checks the runtime left then.
  *
  * The caller holds the rq lock and the pi_lock of @p, and has updated
  * the rq clock.
@@ -6329,6 +6407,45 @@ void dl_check_blocked_params(struct task_struct *p)
 		update_dl_entity(dl_se);
 	}
 }
+
+/*
+ * A boosted task is refilled from its donor when its runtime is used up,
+ * or when its deadline has passed. A wakeup also refills it when the
+ * donor's density does not allow the runtime left. From then on, the task
+ * runs on the donor's reservation. So save the task's own period in own_*
+ * at the first refill: this holds the boost. dl_deboost() puts it back.
+ *
+ * Save a negative runtime as 0: it is an overrun that comes from the
+ * boost, so the task's own reservation does not pay for it (see
+ * replenish_dl_entity()). Save no runtime once the task's own deadline
+ * has passed, unless the period is fitted below.
+ *
+ * If sched_setattr() changed the parameters before this refill,
+ * dl_setattr_period() recorded the old ones in dl_kept_*. Fit the period
+ * saved in own_* to the new parameters with them. The fit counts the
+ * runtime left as unused, even past the deadline.
+ *
+ * The caller holds the rq lock of the task, and has updated the rq clock.
+ */
+static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
+{
+	u64 old_runtime = dl_se->dl_kept_runtime;
+	u64 old_deadline = dl_se->dl_kept_deadline;
+	u64 old_period = dl_se->dl_kept_period;
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	dl_se->own_deadline = dl_se->deadline;
+	dl_se->own_runtime = max_t(s64, dl_se->runtime, 0);
+	dl_se->own_period_start = dl_se->period_start;
+	dl_se->dl_boost_held = 1;
+	dl_se->dl_kept_period = 0;
+	if (old_period && dl_se->own_deadline && old_runtime)
+		dl_setattr_place(dl_se, now, &dl_se->own_period_start,
+				 &dl_se->own_deadline, &dl_se->own_runtime,
+				 old_runtime, old_deadline, old_period, false, false);
+	else if (!dl_time_before(now, dl_se->own_deadline))
+		dl_se->own_runtime = 0;
+}
 #endif /* CONFIG_RT_MUTEXES */
 
 /*
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index be81de4eb9a7..9e151f8d4669 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -444,6 +444,7 @@ static inline struct task_struct *dl_clear_donor(struct sched_dl_entity *dl_se)
 }
 
 extern struct task_struct *dl_deboost(struct sched_dl_entity *dl_se);
+extern struct task_struct *dl_drop_boost_out(struct sched_dl_entity *dl_se);
 extern void dl_boost_blocked(struct task_struct *p);
 
 /*
@@ -458,6 +459,7 @@ static inline struct task_struct *dl_drop_boost(struct sched_dl_entity *dl_se)
 
 	dl_se->dl_donor_refill = 0;
 	dl_se->dl_boost_held = 0;
+	dl_se->dl_kept_period = 0;
 	return old_donor;
 }
 #endif
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index f60235bcedfc..e73df22393ca 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -315,7 +315,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 * the class. Drop its boost then, as rt_mutex_setprio() does.
 	 */
 	if (!dl_prio(newprio))
-		*old_donor = dl_drop_boost(&p->dl);
+		*old_donor = dl_drop_boost_out(&p->dl);
 
 	/*
 	 * Check a blocked task before rt_mutex_adjust_pi() requeues its
-- 
2.47.3

