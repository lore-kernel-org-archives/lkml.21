Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628316;
	b=A+EzQFuiOnMU1dhEF9b5u2lq1LWcLdsr8XEVQld5qRUyEWlAnxFd+aMll4hYpDNDTCQz
	 rkUO4tYICJuE9UEP2Uu6vk4eZKz7clhxqpLi8g3CRGOEkcjSieVjelDDFU+uwbJpCI9cT
	 ows1U9GmZO2j54cYMr86Dq4suQiXWKw+FS0okNEOz3qrmD5raz3pcLaxDj3E3r/xZxMLf
	 s/b5wDHypsARoZStUkRf/2KeJU9jMTN8lGNJd0WRwk889jJMNCouQ05B/0BWPe2/r0/Xq
	 uE6tPMd0BnMGlafcxVNe4eof82dKoiRpIBbM00k8TVXVX39YnUY/IK4uM5/DcNmJ6dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGJjfD3ruS7ejTSAbPniLn9/v3qKoOAiGGDcxCcbRew=;
	b=qqgecl+cBPOCnPEIhAvOhZIPPzBikY1saMknxGyVvddFiiDaWlBOP7kOVCsOgQ4mYW7u
	 gj+w0lJTSCX+tCbNfks6TuEcHGBFnG3AVTZ8Xfi+pYqUbhIZuohtkosa4tzuNdK0FEfYn
	 puVflc6HSMyj6K+ziVceBIJuGPl8JcuAP1xUNHq+IFrJ+70ztnKZpJ5eo0OcoR23NhY+j
	 nsrpggOdgLxcxFlz1VO0c6o1TpEWaYjs1OF8QQDUmpj/SJ6dA2iF0j9L7dskeFV3z5dnN
	 Ouq4ubcrz5W4l5E7xF6JX8YYCJRHdDCKq/FaRIEMR7ngMUr/bHMJIzpc5Wh2rCSufcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jfwCXmpM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB42606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB42606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=jfwCXmpM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=nGJjfD3ruS7ejTSAbPniLn9/v3qKoOAiGGDcxCcbRew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jfwCXmpMEE8SlTkj2G1mtn21p5q7MOO7+y9RYsdZIvh5EGihO+Fvpum36Ra2LCoss
	 hz75UXOg5nRG9K90M7TnpI42cfZk10PkIPTloCn56rQU3lnxEILZ/VT8hBd6VoxV0D
	 bec2nSXfv1Hq0UfBbRKoZjgixISjyLF7dTV6GV0LkNJvNYLMkc9vbSY7l9zrHYWIlm
	 UTJV9kB5xZmhQUmeketykyuwY5G4WVI0P4ViiPEWjh0sWBIt55M66I+7NJpf9bqWSq
	 ViIOKERLRQaF/Xu1u1p2keAIzbR6TLX69FS8jzU7mENV0aN9qjEqADrMbgHnnwo6wF
	 oThGbSQ87ShpA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF22pWzhL3;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 02/14] sched/deadline: Restore the owner's period at a deboost in the class
Date: Fri, 18 Dec 2026 16:11:39 -0500
Message-ID: <9f466062132468f568254be9152f39fa3de979ed.1797623146.git.mathieu.desnoyers@efficios.com>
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

A task that holds an rt_mutex wanted by a deadline task is boosted. That
deadline task is its donor. Commit 2d3d891d3344 ("sched/deadline: Add
SCHED_DEADLINE inheritance logic") gives the boosted task the donor's
parameters "during the whole period it holds the pi-lock". When its
runtime runs out, replenish_dl_entity() refills it from the donor: it
adds the donor's runtime, and moves the deadline by the donor's period.

A task that stays in the class at its deboost keeps these values.
rt_mutex_setprio() only resets dl.pi_se. So after the unlock, the task
can run the rest of the donor's refill on top of its own runtime, in
one of its own periods. Other deadline tasks would then miss their
deadlines.

In M-BWI [1], the owner goes back to its own server at the unlock. Do
the same here:
- At the first refill from the donor, the new dl_hold_refilled_boost()
  saves the task's own deadline, runtime and period start. It also
  sets dl_boost_held.
  A negative runtime is saved as 0: that overrun comes from the boost.
- At the deboost, the new dl_deboost() puts them back. A task whose own
  runtime is used up, or whose own deadline has passed, is throttled
  until its own next period. If that period has started, the task
  starts it. The runtime put back is capped at what the task's own
  density allows, as update_dl_revised_wakeup() does.
- A task asleep on anything but an rt_mutex, and not throttled before
  the boost, is not throttled and starts no period. A period started
  while it sleeps could end before it wakes. Its wakeup throttles it,
  or starts its next period.
- A task with no parameters of its own at the first refill has nothing
  saved. If sched_setattr() gives it parameters during the boost, its
  deboost starts a new period from them. A new flag, dl_donor_refill,
  records the refill.

dl_deboost() runs at the deboost, not at the next enqueue. A task
blocked on another rt_mutex is not enqueued, and the chain walk copies
its deadline into its waiter node first. dl_deboost() also cancels an
inactive timer armed from the donor's values, and computes the 0-lag
time again. Right after a deboost starts a period, that time is exactly
now. task_non_contending() now takes it as passed. The deadline put
back can be later than the top waiter's: rt_mutex_setprio() then boosts
the task again.

"sched/deadline: Restore the owner's period at a deboost out of the
class", later in this series, does the same for a task that leaves the
class at its deboost.

The Sashiko AI review of an earlier version of this patch, in the
deadline series, found the sched_setattr() case and the inactive timer.
deboost_after_donor_refill, added to deadline_bw_test later in this
series, fails without this patch, in every run.
deboost_in_class_resets_period covers a task with no parameters of its
own at the first refill. It passes with and without this patch.

[1] D. Faggioli, G. Lipari, T. Cucinotta, "Analysis and Implementation
    of the Multiprocessor BandWidth Inheritance Protocol", Real-Time
    Systems, 2012, section 5.1

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  17 ++++
 kernel/sched/core.c     |  16 ++-
 kernel/sched/deadline.c | 212 +++++++++++++++++++++++++++++++++++++++-
 kernel/sched/sched.h    |  17 ++++
 kernel/sched/syscalls.c |   2 +-
 5 files changed, 256 insertions(+), 8 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index f4118cb672d9..f4d1a7b0eae2 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -667,6 +667,10 @@ struct sched_dl_entity {
 	 * sched_setattr() keeps it, while period_start moves.
 	 */
 	u64				release;
+	/* Saved when a boost is held: see dl_boost_held */
+	u64				own_deadline;
+	s64				own_runtime;
+	u64				own_period_start;
 	unsigned int			flags;		/* Specifying the scheduler behaviour	*/
 
 	/*
@@ -689,6 +693,17 @@ struct sched_dl_entity {
 	 * @dl_overrun tells if the task asked to be informed about runtime
 	 * overruns.
 	 *
+	 * @dl_donor_refill tells if a replenishment changed the runtime of
+	 * a boosted task. The replenishment used the parameters of its
+	 * donor, or set the runtime to 0 when those were cleared. The
+	 * runtime and deadline are then not those of the task's own
+	 * reservation. The end of the boost clears the flag.
+	 *
+	 * @dl_boost_held tells that own_deadline, own_runtime and
+	 * own_period_start hold the task's own period. The first refill of a
+	 * boost saves them, for a task with parameters of its own. The deboost
+	 * puts them back.
+	 *
 	 * @dl_server tells if this is a server entity.
 	 *
 	 * @dl_server_active tells if the dlserver is active(started).
@@ -728,6 +743,8 @@ struct sched_dl_entity {
 	unsigned int			dl_yielded        : 1;
 	unsigned int			dl_non_contending : 1;
 	unsigned int			dl_overrun	  : 1;
+	unsigned int			dl_donor_refill   : 1;
+	unsigned int			dl_boost_held     : 1;
 	unsigned int			dl_server         : 1;
 	unsigned int			dl_server_active  : 1;
 	unsigned int			dl_defer	  : 1;
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 076f6922aeec..b0ab867dd7e6 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8112,16 +8112,26 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 				old_donor = dl_set_donor(&p->dl, pi_task);
 				scope->flags |= ENQUEUE_REPLENISH;
 			} else {
-				old_donor = dl_clear_donor(&p->dl);
+				old_donor = dl_deboost(&p->dl);
+				/*
+				 * The deadline that dl_deboost() gives back
+				 * can be after the top waiter's. Boost the
+				 * task again then.
+				 */
+				if (pi_task && dl_prio(pi_task->prio) &&
+				    dl_entity_preempt(&pi_task->dl, &p->dl)) {
+					dl_set_donor(&p->dl, pi_task);
+					scope->flags |= ENQUEUE_REPLENISH;
+				}
 			}
 		} else if (rt_prio(prio)) {
 			if (dl_prio(oldprio))
-				old_donor = dl_clear_donor(&p->dl);
+				old_donor = dl_drop_boost(&p->dl);
 			if (oldprio < prio)
 				scope->flags |= ENQUEUE_HEAD;
 		} else {
 			if (dl_prio(oldprio))
-				old_donor = dl_clear_donor(&p->dl);
+				old_donor = dl_drop_boost(&p->dl);
 			if (rt_prio(oldprio))
 				p->rt.timeout = 0;
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 554a87435355..403be8009f17 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -83,6 +83,64 @@ static inline int on_dl_rq(struct sched_dl_entity *dl_se)
 	return !RB_EMPTY_NODE(&dl_se->rb_node);
 }
 
+/*
+ * Start a period of the reservation of @dl_se now. The caller holds the rq
+ * lock and has updated the rq clock.
+ */
+static inline void dl_start_own_period(struct sched_dl_entity *dl_se)
+{
+	dl_se->period_start = rq_clock(rq_of_dl_se(dl_se));
+	dl_se->release = dl_se->period_start;
+	dl_se->deadline = dl_se->period_start + dl_se->dl_deadline;
+	dl_se->runtime = dl_se->dl_runtime;
+}
+
+/*
+ * Put back the deadline, runtime and period start saved when the boost
+ * was held, by dl_hold_refilled_boost(). If the task's own next period
+ * has started since, start a period of its own instead. Return true if
+ * the boost was held. The caller holds the rq lock and has updated the
+ * rq clock.
+ *
+ * A task @asleep on anything but an rt_mutex gets that period at its
+ * wakeup instead: a period started now would run while it sleeps.
+ */
+static inline bool dl_end_held_boost(struct sched_dl_entity *dl_se,
+				     bool asleep)
+{
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	if (!dl_se->dl_boost_held)
+		return false;
+	if (dl_time_before(now, dl_se->own_period_start + dl_se->dl_period)) {
+		dl_se->deadline = dl_se->own_deadline;
+		dl_se->runtime = dl_se->own_runtime;
+		dl_se->period_start = dl_se->own_period_start;
+		/*
+		 * Past its own deadline, the task is in its constrained gap:
+		 * it waits for its own next period. Give back no runtime, so
+		 * that dl_deboost() throttles it. Before its deadline,
+		 * dl_hold_refilled_boost() can keep runtime left, from a
+		 * wakeup refill. Cap it at what the task's own density allows
+		 * until its deadline, as update_dl_revised_wakeup() does.
+		 */
+		if (!dl_time_before(now, dl_se->deadline))
+			dl_se->runtime = 0;
+		else if (dl_se->runtime > 0)
+			dl_se->runtime = min_t(s64, dl_se->runtime,
+					       (dl_se->dl_density *
+						(dl_se->deadline - now)) >> BW_SHIFT);
+	} else if (asleep) {
+		dl_se->deadline = dl_se->own_deadline;
+		dl_se->period_start = dl_se->own_period_start;
+		dl_se->runtime = 0;
+	} else {
+		dl_start_own_period(dl_se);
+	}
+	dl_se->dl_donor_refill = 0;
+	return true;
+}
+
 #ifdef CONFIG_RT_MUTEXES
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 {
@@ -93,12 +151,118 @@ static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 {
 	return pi_of(dl_se) != dl_se;
 }
+
+static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se);
+
+/*
+ * Record that a replenishment changes the runtime of @dl_se while it is
+ * boosted. At the first refill, dl_hold_refilled_boost() saves the
+ * task's own deadline and runtime. Call this before the replenishment
+ * adds runtime or moves the deadline. A task with no parameters of its
+ * own at the first refill, or no period yet, has no period to save. The
+ * deboost then starts a period of its own. Later refills of the
+ * same boost save nothing, even if the task gets parameters meanwhile.
+ */
+static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
+{
+	bool first;
+
+	if (!is_dl_boosted(dl_se))
+		return;
+	first = !dl_se->dl_donor_refill;
+	dl_se->dl_donor_refill = 1;
+	if (first && dl_se->dl_runtime && dl_se->deadline &&
+	    !dl_se->dl_boost_held)
+		dl_hold_refilled_boost(dl_se);
+}
+
+static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task);
+static int start_dl_timer(struct sched_dl_entity *dl_se);
+
+/*
+ * End the boost of @dl_se, whose task stays in the class. Then bring the
+ * runtime and the deadline of the task back to its own parameters:
+ *  - After a held boost, dl_end_held_boost() puts back the values that
+ *    dl_hold_refilled_boost() saved. The time the task ran on the
+ *    donor's refills is not charged to its own runtime. If that runtime
+ *    is used up, throttle the task again until its own next period, or
+ *    start that period if it has started.
+ *  - After a refill of a task that had no parameters of its own at the
+ *    refill, start a new period now, or at the wakeup of a task asleep.
+ *  - Without a refill, the task keeps the runtime and the deadline of its
+ *    own reservation.
+ * Do it now: the next enqueue is too late for a task blocked on another
+ * rt_mutex. The chain walk copies its deadline into its waiter node first.
+ *
+ * The caller holds the rq lock and the pi_lock of the task, and has
+ * updated the rq clock.
+ */
+struct task_struct *dl_deboost(struct sched_dl_entity *dl_se)
+{
+	struct task_struct *p = dl_task_of(dl_se), *old_donor;
+	bool asleep = !task_on_rq_queued(p) && !p->pi_blocked_on;
+	bool held = dl_end_held_boost(dl_se, asleep);
+	bool own = held;
+
+	if (dl_se->dl_donor_refill) {
+		/* A task asleep gets its first own period at its wakeup. */
+		if (asleep) {
+			dl_se->deadline = 0;
+			dl_se->period_start = 0;
+			dl_se->runtime = 0;
+		} else {
+			dl_start_own_period(dl_se);
+		}
+		own = true;
+	}
+	/*
+	 * If the task blocked while boosted, its inactive timer can be armed
+	 * from the runtime and deadline of the donor's refills. Cancel it, and
+	 * work out the 0-lag time again from the runtime and deadline the task
+	 * gets back.
+	 * If the timer handler is already running, it releases the
+	 * bandwidth.
+	 */
+	if (own && dl_se->dl_non_contending &&
+	    hrtimer_try_to_cancel(&dl_se->inactive_timer) == 1) {
+		dl_se->dl_non_contending = 0;
+		put_task_struct(p);
+		task_non_contending(dl_se, true);
+	}
+	old_donor = dl_drop_boost(dl_se);
+
+	/*
+	 * A held boost can end before the task's own next period, with its
+	 * own runtime used up. Throttle the task until that period. If
+	 * start_dl_timer() finds that the period has already started, start
+	 * it now. Leave a task asleep to its wakeup, which throttles it or
+	 * starts its next period. A task asleep that was throttled before
+	 * the boost is throttled here too.
+	 */
+	if (held && dl_se->runtime <= 0 && (!asleep || dl_se->dl_throttled)) {
+		struct rq *rq = task_rq(p);
+
+		dl_se->dl_throttled = 1;
+		if (!start_dl_timer(dl_se)) {
+			dl_se->dl_throttled = 0;
+			if (!asleep)
+				dl_start_own_period(dl_se);
+		} else if (task_current_donor(rq, p)) {
+			resched_curr(rq);
+		}
+	}
+	return old_donor;
+}
 #else /* !CONFIG_RT_MUTEXES: */
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 {
 	return dl_se;
 }
 
+static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
+{
+}
+
 static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 {
 	return false;
@@ -978,10 +1142,12 @@ static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task)
 	zerolag_time = dl_time_to_zerolag(dl_se, rq);
 
 	/*
-	 * If the "0-lag time" already passed, decrease the active
-	 * utilization now, instead of starting a timer
+	 * If the "0-lag time" is now or already passed, decrease the active
+	 * utilization now, instead of starting a timer. A deboost can call
+	 * this right after it starts a period. The 0-lag time is then
+	 * exactly now.
 	 */
-	if ((zerolag_time < 0) || hrtimer_active(&dl_se->inactive_timer)) {
+	if ((zerolag_time <= 0) || hrtimer_active(&dl_se->inactive_timer)) {
 		if (dl_server(dl_se)) {
 			sub_running_bw(dl_se, dl_rq);
 		} else {
@@ -1388,6 +1554,7 @@ static void wakeup_preempt_dl(struct rq *rq, struct task_struct *p, int flags);
 static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 					    struct rq *rq)
 {
+	dl_note_donor_refill(dl_se);
 	/* for non-boosted task, pi_of(dl_se) == dl_se */
 	dl_se->period_start = rq_clock(rq);
 	if (!is_dl_boosted(dl_se))
@@ -1491,12 +1658,15 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	if (unlikely(!runtime || !deadline || !period)) {
 		WARN_ON_ONCE(!is_dl_boosted(dl_se));
 		if (!dl_se->dl_deadline) {
+			dl_note_donor_refill(dl_se);
 			dl_se->deadline = rq_clock(rq);
 			dl_se->period_start = dl_se->deadline;
 			dl_se->runtime = 0;
 		}
-		if (dl_se->runtime < 0 || dl_se->dl_yielded)
+		if (dl_se->runtime < 0 || dl_se->dl_yielded) {
 			dl_se->runtime = 0;
+			dl_note_donor_refill(dl_se);
+		}
 		dl_se->dl_yielded = 0;
 		dl_se->dl_throttled = 0;
 		return;
@@ -1514,6 +1684,7 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 */
 	if (dl_se->dl_deadline == 0 ||
 	    (dl_se->dl_defer_armed && dl_entity_overflow(dl_se, rq_clock(rq)))) {
+		dl_note_donor_refill(dl_se);
 		dl_se->period_start = rq_clock(rq);
 		dl_se->release = dl_se->period_start;
 		dl_se->deadline = dl_se->period_start + deadline;
@@ -1523,6 +1694,9 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	if (dl_se->dl_yielded && dl_se->runtime > 0)
 		dl_se->runtime = 0;
 
+	if (dl_se->runtime <= 0)
+		dl_note_donor_refill(dl_se);
+
 	/*
 	 * We keep moving the deadline away until we get some
 	 * available runtime for the entity. This ensures correct
@@ -5655,6 +5829,34 @@ static inline bool dl_task_pi_blocked(struct task_struct *p)
 #endif
 }
 
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * A boosted task is refilled from its donor when its runtime is used up,
+ * or when its deadline has passed. A wakeup also refills it when the
+ * donor's density does not allow the runtime left. After the first
+ * refill, the runtime and the deadline of the task are no longer those
+ * of its own reservation. So save them in own_* at that refill: this
+ * holds the boost. dl_deboost() puts them back.
+ *
+ * Keep the runtime left if the task's own deadline is still ahead.
+ * Otherwise save no runtime. A negative runtime is an overrun that comes
+ * from the boost, so the task's own reservation does not pay for it (see
+ * replenish_dl_entity()).
+ *
+ * The caller holds the rq lock of the task, and has updated the rq clock.
+ */
+static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
+{
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	dl_se->own_deadline = dl_se->deadline;
+	dl_se->own_runtime = dl_time_before(now, dl_se->deadline) ?
+			     max_t(s64, dl_se->runtime, 0) : 0;
+	dl_se->own_period_start = dl_se->period_start;
+	dl_se->dl_boost_held = 1;
+}
+#endif /* CONFIG_RT_MUTEXES */
+
 /*
  * Return @a * @b / @c rounded up, capped at @cap. With a raised
  * sched_deadline_period_max_us, a runtime times a ratio of period to
@@ -6149,6 +6351,8 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_yielded		= 0;
 	dl_se->dl_non_contending	= 0;
 	dl_se->dl_overrun		= 0;
+	dl_se->dl_donor_refill		= 0;
+	dl_se->dl_boost_held		= 0;
 	dl_se->dl_server		= 0;
 	dl_se->dl_defer			= 0;
 	dl_se->dl_defer_running		= 0;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 6220df2941fe..0e7a56f02620 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -442,6 +442,23 @@ static inline struct task_struct *dl_clear_donor(struct sched_dl_entity *dl_se)
 {
 	return dl_replace_donor(dl_se, dl_se);
 }
+
+extern struct task_struct *dl_deboost(struct sched_dl_entity *dl_se);
+
+/*
+ * End the boost of @dl_se, and forget the deadline and runtime saved for
+ * it. dl_deboost() puts them back first, for a task that stays in the
+ * class. The caller holds the rq lock of its task. Return the old donor
+ * to put, as dl_clear_donor() does.
+ */
+static inline struct task_struct *dl_drop_boost(struct sched_dl_entity *dl_se)
+{
+	struct task_struct *old_donor = dl_clear_donor(dl_se);
+
+	dl_se->dl_donor_refill = 0;
+	dl_se->dl_boost_held = 0;
+	return old_donor;
+}
 #endif
 extern void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags);
 extern bool __checkparam_dl(const struct sched_attr *attr);
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index de519cab7d19..f60235bcedfc 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -315,7 +315,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 * the class. Drop its boost then, as rt_mutex_setprio() does.
 	 */
 	if (!dl_prio(newprio))
-		*old_donor = dl_clear_donor(&p->dl);
+		*old_donor = dl_drop_boost(&p->dl);
 
 	/*
 	 * Check a blocked task before rt_mutex_adjust_pi() requeues its
-- 
2.47.3

