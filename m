Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628317;
	b=ATBtxN/I2HX1kropeIJm7BHcLF9MlEP96BIqdBTMrPwM6xfeEbpUg0PpcuKJIFpZqk00
	 aroxEuQD0aazl/QRwBKiLJJrBeS0k1Iun4XBxjj+DCOBY4xU4z7ix9ynvcdRu9lHPOy3q
	 fO8GHolbD5Dp8atpYbpluap7tpqcKiSXGssLth7iKJ46x+uqhEY5OzQaDVCglxOAUtG72
	 y7zPl+969TUcBEV5cX9M+IuRnAVogQIrYmOuTx7rpzvaw5A8/XWDlbRtvbk0/d+vdUVO/
	 PHt1zHB5u3u5EwGQSr/iEnZunGANV3vYGgMiWgZvzxtxGkPjAelV1+lFpRx4oC9BaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628317;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bjFSpajYiUHtdMgkvt371BL7L/Iy8/fJU/f1FVuznyE=;
	b=4DFKxDIxPFejFK0ECJKqJ/eXEAq8AJZ1JuDp6fJmLB2B+cV+lHO8Xb8TQ5uiocaZOVjW
	 wMA8hCosyYL/5dMwXI1bZOLVxK4RoOZHTjAcDo/CoKZDJUgeXDEVnUzp/5z3mFe0TDVTX
	 JQ65BgWa1TOKeCAG4NZgdZcD077OY7OOnT9YkjCfK4cMU+3PMF7o9IPNSznMCW0OW8ZtM
	 6GY6R+WLPnlcDZ+R/cuQTPAUmBerw4yl25iQOhqrRX6WiLjHJwX/nE4FeoANF8IQDvTqK
	 GXwdCTAcVde6+vYDyopUwZ1RfGSpVHYFf02d1BCiD2v/mFBp1UlIz/B4D/fsddi88tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pGIOtlws;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADEA606A6BB
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADEA606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=pGIOtlws
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=bjFSpajYiUHtdMgkvt371BL7L/Iy8/fJU/f1FVuznyE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pGIOtlwsFjumxumM2at5Mt7NoZCzZiih5qg2CYzSQWACKikQVa9/d5b4PUnexM480
	 4/Ok0EidL+J8yLGz13Wh/ETuiiYCY2KU06Cy037YQr9+1tu57SOnVHZDsht4iWzI44
	 sF1Qh2Zt5HZJIbEPonBw9WEwotDzk2zW1dj7dPUcv201qnpS5djRaE7hNDQBVGnjEa
	 R7ECSVod7vXUURwMS6YCaBWTemuMk7Htqw+Fhv271YXLiNe11h1qNvXQKp3wb4ittE
	 D75D0P3UC2KGZPm3SuiAUtksuEVHH96TSmQc9hao8sgIF3rme/H4qnmAVbMDm5N5Jb
	 F8DvbYWDobBfw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG0WNSzj7S;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 09/14] sched/deadline: Boost an owner that cannot run on its own reservation
Date: Fri, 18 Dec 2026 16:11:46 -0500
Message-ID: <83cbc326b917346bdd6b3edce08a965cff00093c.1797623146.git.mathieu.desnoyers@efficios.com>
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

rt_mutex_setprio() lets a deadline waiter boost the owner of the lock
only if the waiter's deadline is earlier than the owner's. Commit
2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
added this test with the boost. The boost is there to "ensure a pi-lock
owner with waiters is never throttled down". The test assumes that the
owner runs on its current deadline. Two owners do not:
- An owner that ran out of runtime is throttled until its next period.
  Its deadline is often earlier than the waiter's.
- A constrained owner past its deadline and before its next period is
  in its constrained gap. Its deadline has passed. Its next enqueue
  throttles it, since commit df8eac8cafce ("sched/deadline: Throttle a
  constrained deadline task activated after the deadline").

The waiter does not boost these owners. It waits for the owner's next
period, and can miss its own deadline. This holds for a deadline task
that waits on a PI futex, or on an rt_mutex in the kernel.

Fix the test in a new dl_waiter_boosts(). It always boosts an owner that
cannot run on its own reservation. The new dl_cannot_run_own() tells if
the owner is throttled, in its constrained gap, or out of runtime with
its deadline still ahead. An owner deboosted while asleep with its own
runtime used up is in that last state. In M-BWI [1], an owner runs in
the reservation of a waiter when its own cannot run. Another owner past
its deadline is compared at now + dl_deadline, the deadline its next
enqueue gives it.

Such a boost is held from its start, until the owner's own next period.
The new dl_boost_start() saves the owner's period, as a boost held at
its first refill does. The new dl_boost_donor_period() then runs the
owner on a period of the donor's parameters, starting now. A refill
from the owner's own deadline would often end after the waiter's.

Nothing charges the donor for this time. A waiter that times out again
and again would give the owner one donor runtime per boost. So the
deboost keeps the donor period, and the next held boost goes on with
it, until that period ends.

The next boost can have a donor with other parameters. Then the saved
period cannot be used as it is. Each refill moved its start by the
period of the old donor, so the start can be in the future. A deadline
taken from it could come far after the waiter's. So
dl_boost_donor_period() fits the saved period to the current donor,
with the rules that sched_setattr() uses for a change of parameters.
This patch moves these rules from dl_setattr_place() to a new
dl_place_period(), which takes the new parameters as arguments. The
owner keeps the debt that it has under the bandwidth of the old donor.

During a held boost, the owner can also get a donor with other
parameters, in two ways:
- The top waiter changes.
- sched_setattr() changes the parameters of the donor.
rt_mutex_setprio() then fits the donor period to the new parameters at
once, with the new dl_boost_check_donor(). Otherwise the owner would
keep the deadline and the runtime of a period of the old parameters.
With a long period of the old donor, the owner could then run long
after the deadline of its donor. __setscheduler_dl_pi() does the same,
when sched_setattr() gives a boosted owner a policy other than
SCHED_DEADLINE.

rt_mutex_setprio() returns early when the priority and the donor of the
task do not change. dl_donor_unchanged() tells it. It must make the
same choice of donor as the boost code: see "sched/deadline: Do not
refill a boosted owner whose donor did not change", in the deadline
series. So it now uses dl_waiter_boosts() too. With the old test, it
would return early for an owner that dl_waiter_boosts() boosts. It also
goes on for a held boost whose donor changed its parameters. The donor
is the same task then, but dl_boost_check_donor() must fit the donor
period. For a running owner, rt_mutex_setprio() updates the runtime
before this test. So dl_waiter_boosts() sees the runtime that the owner
has used.

dl_donor_unchanged() does not cover one case. rt_mutex_setprio()
first deboosts a boosted task whose parameters changed. A walk with an
unchanged donor still returns early for that task. All test cases pass
with this gap. None of them was written for it.
Testing dl_new_params there could make every walk deboost and boost
again, since a task asleep or in its constrained gap keeps the flag.

The patch also handles these cases:
- At the deboost, an owner throttled while asleep is throttled again
  until its own next period, with its timer moved there.
- A yield gave up the rest of the owner's own period: dl_boost_start()
  saves no runtime for it, and the donor period ignores the yield.
- "sched/deadline: Fit the period of a boosted task to new
  parameters", earlier in this series, made dl_setattr_period() fit the
  saved period of any held boost to new parameters. If the fitted
  period has runtime, dl_end_held_boost() now also lifts a throttle
  from before the boost.
- replenish_dl_entity() no longer warns that it "lagged too much" when
  it refills a boosted entity past its deadline.
- During a chain walk, the donor of the top waiter can be the owner
  itself: the owner then waits, through the top waiter, on a lock that
  it owns. dl_set_donor() now reports it, and rt_mutex_setprio() ends
  the boost instead of leaving it held. A Spin model of the chain walk
  found this.

A held boost thus gives each owner at most one donor runtime per donor
period. This limit is per owner: a waiter that boosts N owners in turn
gives them N donor runtimes per donor period. The limit also needs a
donor with an implicit deadline. With a constrained donor, a wakeup
after the deadline of the donor period still starts a new one, as on
v7.4-rc2. An owner with no parameters of its own still has no limit, as
before this patch.

The Sashiko AI review of an earlier version of this patch, in the
deadline series, found the gap case. It also found that a saved donor
period must be fitted to a new donor. "selftests/sched: Test more
deadline boosts in deadline_bw_test", later in this series, lists the
cases that fail without this patch.

[1] D. Faggioli, G. Lipari, T. Cucinotta, "Analysis and Implementation
    of the Multiprocessor BandWidth Inheritance Protocol", Real-Time
    Systems, 2012, section 5.1

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Fixes: df8eac8cafce ("sched/deadline: Throttle a constrained deadline task activated after the deadline")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h   |  22 ++-
 kernel/sched/core.c     |  55 +++++--
 kernel/sched/deadline.c | 342 +++++++++++++++++++++++++++++++++++-----
 kernel/sched/sched.h    |  35 ++--
 kernel/sched/syscalls.c |   5 +-
 5 files changed, 388 insertions(+), 71 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4c25239cf069..51520d723ebb 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -671,6 +671,12 @@ struct sched_dl_entity {
 	u64				own_deadline;
 	s64				own_runtime;
 	u64				own_period_start;
+	/* The donor period of a held boost: see dl_boost_granted */
+	u64				boost_dl_runtime;
+	u64				boost_dl_deadline;
+	u64				boost_dl_period;
+	s64				boost_runtime;
+	u64				boost_period_start;
 	unsigned int			flags;		/* Specifying the scheduler behaviour	*/
 
 	/*
@@ -700,9 +706,12 @@ struct sched_dl_entity {
 	 * reservation. The end of the boost clears the flag.
 	 *
 	 * @dl_boost_held tells that own_deadline, own_runtime and
-	 * own_period_start hold the task's own period. The first refill of a
-	 * boost saves them, for a task with parameters of its own. The deboost
-	 * puts them back.
+	 * own_period_start hold the task's own period. dl_boost_start() saves
+	 * them for a task that cannot run on its own reservation: see
+	 * dl_cannot_run_own(). While a waiter waits, that boost lasts at least
+	 * until the task's own next period. The first refill of any other
+	 * boost saves them too, for a task with parameters of its own. The
+	 * deboost puts them back.
 	 *
 	 * @dl_server tells if this is a server entity.
 	 *
@@ -738,6 +747,12 @@ struct sched_dl_entity {
 	 * the task back into the class. It stays set while the task is
 	 * boosted, or when the task had no period in progress: see
 	 * dl_setattr_period().
+	 *
+	 * @dl_boost_granted tells if boost_runtime and boost_period_start
+	 * hold the donor period that the last held boost ran on.
+	 * boost_dl_runtime, boost_dl_deadline and boost_dl_period hold the
+	 * parameters that the donor period was last placed or fitted with.
+	 * dl_boost_donor_period() fits that period to the current donor.
 	 */
 	unsigned int			dl_throttled      : 1;
 	unsigned int			dl_yielded        : 1;
@@ -754,6 +769,7 @@ struct sched_dl_entity {
 	unsigned int			dl_bw_attached    : 1;
 	unsigned int			dl_bw_oncpu       : 1;
 	unsigned int			dl_new_params     : 1;
+	unsigned int			dl_boost_granted  : 1;
 
 	/*
 	 * Bandwidth enforcement timer. Each -deadline task has its
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 13a530469e23..ec091c727b34 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7993,15 +7993,18 @@ void rt_mutex_futex_post_schedule(void)
 /*
  * Would rt_mutex_setprio() leave the donor of the deadline task @p as it
  * is? It picks the donor of @pi_task when @p has no deadline parameters
- * of its own, or when @pi_task has the earlier deadline, and @p itself
- * otherwise.
+ * of its own, or when dl_waiter_boosts() tells that @pi_task boosts @p,
+ * and @p itself otherwise. A held boost whose donor changed its
+ * parameters must go on too: rt_mutex_setprio() then fits the donor
+ * period with dl_boost_check_donor().
  */
 static bool dl_donor_unchanged(struct task_struct *p, struct task_struct *pi_task)
 {
 	if (!dl_prio(p->normal_prio) ||
 	    (pi_task && dl_prio(pi_task->prio) &&
-	     dl_entity_preempt(&pi_task->dl, &p->dl)))
-		return p->dl.pi_se == READ_ONCE(pi_task->dl.pi_se);
+	     dl_waiter_boosts(p, pi_task)))
+		return p->dl.pi_se == READ_ONCE(pi_task->dl.pi_se) &&
+		       !(p->dl.dl_boost_held && dl_boost_donor_changed(&p->dl));
 
 	return p->dl.pi_se == &p->dl;
 }
@@ -8023,7 +8026,7 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	int prio, oldprio, queue_flag =
 		DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	const struct sched_class *prev_class, *next_class;
-	struct task_struct *old_donor = NULL;
+	struct task_struct *old_donor = NULL, *old_donor2 = NULL;
 	struct rq_flags rf;
 	struct rq *rq;
 
@@ -8101,9 +8104,9 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 		 * 1. -rt task is running and holds mutex A
 		 *      --> -dl task blocks on mutex A
 		 *
-		 * 2. -dl task is running and holds mutex A
-		 *      --> -dl task blocks on mutex A and could preempt the
-		 *          running task
+		 * 2. -dl task holds mutex A
+		 *      --> -dl task blocks on mutex A, and dl_waiter_boosts()
+		 *          returns true for it
 		 */
 		if (dl_prio(prio)) {
 			/*
@@ -8115,13 +8118,31 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			if (!dl_prio(p->normal_prio) ||
 			    (pi_task && dl_prio(pi_task->prio) &&
 			     !(p->dl.dl_new_params && p->dl.pi_se != &p->dl) &&
-			     dl_entity_preempt(&pi_task->dl, &p->dl))) {
+			     dl_waiter_boosts(p, pi_task))) {
 				struct sched_dl_entity *old_pi_se = p->dl.pi_se;
 
-				old_donor = dl_set_donor(&p->dl, pi_task);
-				scope->flags |= ENQUEUE_REPLENISH;
-				if (!scope->queued && p->dl.pi_se != old_pi_se)
-					dl_boost_blocked(p);
+				if (!dl_set_donor(&p->dl, pi_task, &old_donor)) {
+					/*
+					 * The donor of the top waiter is
+					 * @p: @p waits on a lock that it
+					 * owns. End the boost of a deadline
+					 * task, as a deboost does. Another
+					 * task keeps its donor: a deboost
+					 * would leave it in the class with
+					 * no parameters.
+					 */
+					if (dl_prio(p->normal_prio) && old_pi_se != &p->dl)
+						old_donor = dl_deboost(&p->dl);
+				} else {
+					if (dl_prio(p->normal_prio) &&
+					    old_pi_se == &p->dl && p->dl.pi_se != &p->dl)
+						dl_boost_start(&p->dl);
+					else if (p->dl.dl_boost_held)
+						dl_boost_check_donor(&p->dl);
+					scope->flags |= ENQUEUE_REPLENISH;
+					if (!scope->queued && p->dl.pi_se != old_pi_se)
+						dl_boost_blocked(p);
+				}
 			} else {
 				old_donor = dl_deboost(&p->dl);
 				/*
@@ -8130,8 +8151,10 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 				 * task again then.
 				 */
 				if (pi_task && dl_prio(pi_task->prio) &&
-				    dl_entity_preempt(&pi_task->dl, &p->dl)) {
-					dl_set_donor(&p->dl, pi_task);
+				    dl_waiter_boosts(p, pi_task) &&
+				    dl_set_donor(&p->dl, pi_task, &old_donor2)) {
+					if (p->dl.pi_se != &p->dl)
+						dl_boost_start(&p->dl);
 					scope->flags |= ENQUEUE_REPLENISH;
 				}
 			}
@@ -8157,6 +8180,8 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 	__task_rq_unlock(rq, p, &rf);
 	if (old_donor)
 		put_task_struct(old_donor);
+	if (old_donor2)
+		put_task_struct(old_donor2);
 }
 #endif /* CONFIG_RT_MUTEXES */
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 64cbe454809a..3a3d17e4886b 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -97,10 +97,10 @@ static inline void dl_start_own_period(struct sched_dl_entity *dl_se)
 
 /*
  * Put back the deadline, runtime and period start saved when the boost
- * was held, by dl_hold_refilled_boost(). If the task's own next period
- * has started since, start a period of its own instead. Return true if
- * the boost was held. The caller holds the rq lock and has updated the
- * rq clock.
+ * was held, by dl_boost_start() or dl_hold_refilled_boost(). If the
+ * task's own next period has started since, start a period of its own
+ * instead. Return true if the boost was held. The caller holds the rq
+ * lock and has updated the rq clock.
  *
  * A task @asleep on anything but an rt_mutex gets that period at its
  * wakeup instead: a period started now would run while it sleeps.
@@ -112,30 +112,60 @@ static inline bool dl_end_held_boost(struct sched_dl_entity *dl_se,
 
 	if (!dl_se->dl_boost_held)
 		return false;
+	/*
+	 * Keep what is left of the donor period, for the next held boost to
+	 * go on with: see dl_boost_donor_period().
+	 */
+	dl_se->boost_runtime = dl_se->runtime;
+	dl_se->boost_period_start = dl_se->period_start;
+	dl_se->dl_boost_granted = 1;
 	if (dl_time_before(now, dl_se->own_period_start + dl_se->dl_period)) {
 		dl_se->deadline = dl_se->own_deadline;
 		dl_se->runtime = dl_se->own_runtime;
 		dl_se->period_start = dl_se->own_period_start;
 		/*
 		 * Past its own deadline, the task is in its constrained gap:
-		 * it waits for its own next period. Give back no runtime, so
-		 * that dl_deboost() throttles it. Before its deadline,
+		 * it waits for its own next period. Give back no runtime left,
+		 * so that dl_deboost() throttles it. An overrun of its own
+		 * runtime stays, as a refill pays it back. Before its deadline,
 		 * dl_hold_refilled_boost() can keep runtime left, from a
 		 * wakeup refill. Cap it at what the task's own density allows
 		 * until its deadline, as update_dl_revised_wakeup() does.
 		 */
 		if (!dl_time_before(now, dl_se->deadline))
-			dl_se->runtime = 0;
+			dl_se->runtime = min_t(s64, dl_se->runtime, 0);
 		else if (dl_se->runtime > 0)
 			dl_se->runtime = min_t(s64, dl_se->runtime,
 					       (dl_se->dl_density *
 						(dl_se->deadline - now)) >> BW_SHIFT);
-	} else if (asleep) {
-		dl_se->deadline = dl_se->own_deadline;
-		dl_se->period_start = dl_se->own_period_start;
-		dl_se->runtime = 0;
+		/*
+		 * sched_setattr() during the boost can have started a new
+		 * period of the task's own, with runtime. A throttle from
+		 * before the boost does not apply to it: lift it.
+		 */
+		if (dl_se->runtime > 0 && dl_se->dl_throttled) {
+			dl_se->dl_throttled = 0;
+			if (hrtimer_try_to_cancel(&dl_se->dl_timer) == 1)
+				put_task_struct(dl_task_of(dl_se));
+		}
 	} else {
-		dl_start_own_period(dl_se);
+		/*
+		 * The own next period has started, which lifts the throttle.
+		 * A task asleep since before the boost still has its
+		 * replenishment timer armed for its old next period: cancel
+		 * it. A task asleep keeps the end of its own period: its
+		 * wakeup starts the next one.
+		 */
+		if (asleep) {
+			dl_se->deadline = dl_se->own_deadline;
+			dl_se->period_start = dl_se->own_period_start;
+			dl_se->runtime = 0;
+		} else {
+			dl_start_own_period(dl_se);
+		}
+		dl_se->dl_throttled = 0;
+		if (hrtimer_try_to_cancel(&dl_se->dl_timer) == 1)
+			put_task_struct(dl_task_of(dl_se));
 	}
 	dl_se->dl_donor_refill = 0;
 	return true;
@@ -177,10 +207,13 @@ static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
 }
 
 static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task);
-static int start_dl_timer(struct sched_dl_entity *dl_se);
 
 static void update_dl_entity(struct sched_dl_entity *dl_se);
 static inline bool dl_in_constrained_gap(struct sched_dl_entity *dl_se);
+static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
+					   struct rq *rq);
+static int start_dl_timer(struct sched_dl_entity *dl_se);
+static void cancel_replenish_timer(struct sched_dl_entity *dl_se);
 
 /* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
 static inline bool dl_task_pi_blocked(struct task_struct *p)
@@ -195,10 +228,10 @@ static void dl_fit_period(struct sched_dl_entity *dl_se, u64 old_runtime,
  * End the boost of @dl_se, whose task stays in the class. Then bring the
  * runtime and the deadline of the task back to its own parameters:
  *  - After a held boost, dl_end_held_boost() puts back the values that
- *    dl_hold_refilled_boost() saved. The time the task ran on the
- *    donor's refills is not charged to its own runtime. If that runtime
- *    is used up, throttle the task again until its own next period, or
- *    start that period if it has started.
+ *    dl_boost_start() or dl_hold_refilled_boost() saved. The time the
+ *    task ran on its donor's parameters is not charged to its own
+ *    runtime. If that runtime is used up, throttle the task again until
+ *    its own next period, or start that period if it has started.
  *  - After a refill of a task that had no parameters of its own at the
  *    refill, start a new period now, or at the wakeup of a task asleep.
  *  - If sched_setattr() changed the parameters during the boost, before
@@ -274,6 +307,13 @@ struct task_struct *dl_deboost(struct sched_dl_entity *dl_se)
 	if (held && dl_se->runtime <= 0 && (!asleep || dl_se->dl_throttled)) {
 		struct rq *rq = task_rq(p);
 
+		/*
+		 * The timer can still be armed. enqueue_task_dl() cancels it
+		 * when it boosts a runnable task, but a task that slept through
+		 * the boost kept it. sched_setattr() can have moved the task's
+		 * next period since. Cancel the timer before arming it again.
+		 */
+		cancel_replenish_timer(dl_se);
 		dl_se->dl_throttled = 1;
 		if (!start_dl_timer(dl_se)) {
 			dl_se->dl_throttled = 0;
@@ -343,6 +383,205 @@ struct task_struct *dl_drop_boost_out(struct sched_dl_entity *dl_se)
 				 kept_period, false, false);
 	return old_donor;
 }
+
+/*
+ * Return true if @dl_se cannot run on its own reservation now. That is
+ * the case when it is throttled, in its constrained gap, or out of
+ * runtime with its deadline still ahead. The caller holds the rq lock
+ * and has updated the rq clock.
+ */
+static bool dl_cannot_run_own(struct sched_dl_entity *dl_se)
+{
+	u64 now = rq_clock(rq_of_dl_se(dl_se));
+
+	return dl_se->dl_throttled || dl_in_constrained_gap(dl_se) ||
+	       (dl_se->dl_runtime && dl_se->runtime <= 0 &&
+		dl_se->deadline && dl_time_before(now, dl_se->deadline));
+}
+
+/*
+ * Return true if the deadline waiter @pi_task must boost the owner @p,
+ * which has a deadline policy of its own. Compare @pi_task with the
+ * deadline that @p would run on:
+ * - The boost of @p is held: keep it until the next period of @p
+ *   starts. After that, compare with now + dl_deadline.
+ * - @p is not boosted, and cannot run on its own reservation: see
+ *   dl_cannot_run_own(). Boost it.
+ * - @p is not boosted, and past its deadline otherwise: its next enqueue
+ *   starts a new period. Compare with now + dl_deadline.
+ * - Else, compare with the deadline of @p.
+ * A special entity (a sugov kthread) always boosts @p.
+ *
+ * The caller holds the rq lock of @p and has updated the rq clock.
+ */
+bool dl_waiter_boosts(struct task_struct *p, struct task_struct *pi_task)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+	u64 now = rq_clock(task_rq(p));
+
+	if (dl_entity_is_special(&pi_task->dl))
+		return true;
+	if (dl_se->dl_boost_held) {
+		/*
+		 * A boost held at a wakeup refill can keep runtime of the
+		 * task's own, before its own deadline. The task can run on
+		 * it: compare with that deadline.
+		 */
+		if (dl_se->own_runtime > 0 &&
+		    dl_time_before(now, dl_se->own_deadline))
+			return dl_time_before(pi_task->dl.deadline,
+					      dl_se->own_deadline);
+		if (dl_time_before(now, dl_se->own_period_start + dl_se->dl_period))
+			return true;
+		return dl_time_before(pi_task->dl.deadline, now + dl_se->dl_deadline);
+	}
+	if (!is_dl_boosted(dl_se)) {
+		if (dl_cannot_run_own(dl_se))
+			return true;
+		if (dl_time_before(dl_se->deadline, now))
+			return dl_time_before(pi_task->dl.deadline,
+					      now + dl_se->dl_deadline);
+	}
+	return dl_entity_preempt(&pi_task->dl, dl_se);
+}
+
+static bool dl_place_period(u64 now, u64 *start, u64 *deadline, s64 *runtime,
+			    u64 *job_release, u64 dl_runtime, u64 dl_deadline,
+			    u64 dl_period, u64 old_runtime, u64 old_deadline,
+			    u64 old_period, bool run, bool asleep);
+
+/*
+ * Run @dl_se, whose boost is held, on a period of its donor. Go on with
+ * the donor period that the last held boost ran on, if it has not ended.
+ * A new period at each boost would give the task one donor runtime per
+ * boost. Nothing charges the donor for that runtime.
+ *
+ * That period can come from a donor with other parameters. So fit it to
+ * the current donor by the rules of dl_place_period(): a debt under the
+ * old donor stays a debt. Do not take the saved start as it is. Each
+ * refill moved it by the period of the old donor, so it can be far in
+ * the future. A deadline taken from it would then come far after the
+ * waiter's.
+ *
+ * Save the parameters of the donor with the period, for the next fit.
+ * The caller holds the rq lock and has updated the rq clock.
+ */
+static void dl_boost_donor_period(struct sched_dl_entity *dl_se)
+{
+	struct sched_dl_entity *pi_se = pi_of(dl_se);
+	struct rq *rq = rq_of_dl_se(dl_se);
+	/*
+	 * Read the parameters of the donor once: they can be cleared
+	 * meanwhile, and the fit divides by them.
+	 */
+	u64 runtime = READ_ONCE(pi_se->dl_runtime);
+	u64 dl_deadline = READ_ONCE(pi_se->dl_deadline);
+	u64 period = READ_ONCE(pi_se->dl_period);
+	u64 now = rq_clock(rq);
+
+	if (dl_se->dl_boost_granted && runtime && dl_deadline && period &&
+	    dl_se->boost_dl_runtime && dl_se->boost_dl_deadline &&
+	    dl_se->boost_dl_period &&
+	    dl_time_before(now, dl_se->boost_period_start +
+				dl_se->boost_dl_period)) {
+		u64 start = dl_se->boost_period_start;
+		u64 deadline = start + dl_se->boost_dl_deadline;
+		/* The donor period has no job of the task: it starts it. */
+		u64 release = start;
+		s64 left = dl_se->boost_runtime;
+
+		/*
+		 * If the task must wait for the next donor period, give it that
+		 * period now, as a refill would. Add a donor runtime to what is
+		 * left. A wakeup then keeps that period, since its deadline is
+		 * ahead.
+		 */
+		if (dl_place_period(now, &start, &deadline, &left, &release,
+				    runtime, dl_deadline, period,
+				    dl_se->boost_dl_runtime,
+				    dl_se->boost_dl_deadline, dl_se->boost_dl_period,
+				    true, false)) {
+			start += period;
+			deadline += period;
+			left += runtime;
+		}
+		dl_se->period_start = start;
+		dl_se->deadline = deadline;
+		dl_se->runtime = left;
+	} else if (runtime && dl_deadline && period) {
+		dl_se->period_start = now;
+		dl_se->deadline = now + dl_deadline;
+		dl_se->runtime = runtime;
+	} else {
+		replenish_dl_new_period(dl_se, rq);
+	}
+	dl_se->boost_dl_runtime = runtime;
+	dl_se->boost_dl_deadline = dl_deadline;
+	dl_se->boost_dl_period = period;
+}
+
+/*
+ * Call this when @dl_se gets its first donor, after dl_set_donor(). If
+ * @dl_se cannot run on its own reservation, hold the boost from now. Save
+ * its deadline, runtime and period start in own_*, and set dl_boost_held.
+ * Then run it on a period of the donor. A refill would instead add donor
+ * periods to its own deadline. That is often later than the waiter's.
+ *
+ * A task with no parameters of its own has nothing to save. The caller
+ * holds the rq lock and has updated the rq clock.
+ */
+void dl_boost_start(struct sched_dl_entity *dl_se)
+{
+	if (!dl_se->dl_runtime || !dl_cannot_run_own(dl_se))
+		return;
+	/*
+	 * A yield gave up the rest of the task's own period: save no runtime
+	 * for it. The yield does not apply to the donor period placed below.
+	 */
+	dl_se->own_deadline = dl_se->deadline;
+	dl_se->own_runtime = dl_se->dl_yielded ? 0 : dl_se->runtime;
+	dl_se->own_period_start = dl_se->period_start;
+	dl_se->dl_boost_held = 1;
+	dl_se->dl_yielded = 0;
+	dl_boost_donor_period(dl_se);
+}
+
+/*
+ * Return true if the parameters of the donor of @dl_se, whose boost is
+ * held, differ from those its donor period was placed with: the donor
+ * changed, or sched_setattr() changed its parameters. Return false if
+ * the donor has no parameters: it is leaving the class. The caller holds
+ * the rq lock.
+ */
+bool dl_boost_donor_changed(struct sched_dl_entity *dl_se)
+{
+	struct sched_dl_entity *pi_se = pi_of(dl_se);
+	u64 runtime = READ_ONCE(pi_se->dl_runtime);
+	u64 dl_deadline = READ_ONCE(pi_se->dl_deadline);
+	u64 period = READ_ONCE(pi_se->dl_period);
+
+	return runtime && dl_deadline && period &&
+	       (runtime != dl_se->boost_dl_runtime ||
+		dl_deadline != dl_se->boost_dl_deadline ||
+		period != dl_se->boost_dl_period);
+}
+
+/*
+ * Fit the donor period of @dl_se, whose boost is held, to the current
+ * parameters of its donor, if dl_boost_donor_changed() says they
+ * changed. Save the period as a deboost does, and let
+ * dl_boost_donor_period() fit it. The caller holds the rq lock and has
+ * updated the rq clock.
+ */
+void dl_boost_check_donor(struct sched_dl_entity *dl_se)
+{
+	if (!dl_boost_donor_changed(dl_se))
+		return;
+	dl_se->boost_runtime = dl_se->runtime;
+	dl_se->boost_period_start = dl_se->period_start;
+	dl_se->dl_boost_granted = 1;
+	dl_boost_donor_period(dl_se);
+}
 #else /* !CONFIG_RT_MUTEXES: */
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 {
@@ -1905,7 +2144,13 @@ static void replenish_dl_entity(struct sched_dl_entity *dl_se)
 	 * entity.
 	 */
 	if (dl_time_before(dl_se->deadline, rq_clock(rq))) {
-		printk_deferred_once("sched: DL replenish lagged too much\n");
+		/*
+		 * dl_waiter_boosts() can boost an owner past its deadline: do
+		 * not warn for a boosted entity. The new period takes the
+		 * donor's parameters.
+		 */
+		if (!is_dl_boosted(dl_se))
+			printk_deferred_once("sched: DL replenish lagged too much\n");
 		replenish_dl_new_period(dl_se, rq);
 	}
 
@@ -6104,19 +6349,22 @@ static u64 dl_mul_div_cap(u64 a, u64 b, u64 c, u64 cap)
 #define DL_SETATTR_WAIT_MAX	(1ULL << 62)
 
 /*
- * Fit a period of @dl_se to its new parameters, and keep the debt of the
- * task across the change. Admission control already counts the new
- * bandwidth, so repay the debt at that bandwidth. Otherwise, a change could
- * give the task a new period at once, ahead of the tasks it was admitted
- * with.
+ * Fit a period to the parameters @dl_runtime, @dl_deadline and
+ * @dl_period, and keep the debt of the task across the change. Admission
+ * control already counts the new bandwidth, so repay the debt at that
+ * bandwidth. Otherwise, a change could give the task a new period at
+ * once, ahead of the tasks it was admitted with.
  *
- * sched_setattr() changed the parameters from @old_runtime, @old_deadline
- * and @old_period. At @now, *@start, *@deadline and *@runtime describe the
- * period in progress under the old parameters. On return, they describe a
- * period under the new ones.
+ * The new parameters replace @old_runtime, @old_deadline and @old_period.
+ * Either sched_setattr() changed the parameters of the task, or a held
+ * boost goes on with a donor period of other parameters. At @now,
+ * *@start, *@deadline and *@runtime describe a period under the old
+ * parameters. It is the one in progress, the one that a held boost keeps
+ * aside, or a saved donor period. On return, they describe a period
+ * under the new ones.
  *
  * These terms are used below:
- *  - The release of the job is dl_se->release: when its period started.
+ *  - The release of the job is *@job_release: when its period started.
  *    A job that goes on across a change keeps it, though *@start moves.
  *  - The 0-lag time is when the task, served at its old bandwidth since
  *    *@start, would have received the runtime it used.
@@ -6158,16 +6406,13 @@ static u64 dl_mul_div_cap(u64 a, u64 b, u64 c, u64 cap)
  *
  * Return true if the task must wait for the new period, with no runtime.
  */
-static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
-			     u64 *start, u64 *deadline, s64 *runtime,
-			     u64 old_runtime, u64 old_deadline, u64 old_period,
-			     bool run, bool asleep)
+static bool dl_place_period(u64 now, u64 *start, u64 *deadline, s64 *runtime,
+			    u64 *job_release, u64 dl_runtime, u64 dl_deadline,
+			    u64 dl_period, u64 old_runtime, u64 old_deadline,
+			    u64 old_period, bool run, bool asleep)
 {
-	u64 dl_runtime = dl_se->dl_runtime;
-	u64 dl_deadline = dl_se->dl_deadline;
-	u64 dl_period = dl_se->dl_period;
 	bool constrained = dl_deadline < dl_period || old_deadline < old_period;
-	u64 release = dl_se->release;
+	u64 release = *job_release;
 	u64 zerolag = *start + old_period;
 	u64 debt = 0, keep = 0, used = 0, next = now, end = *deadline;
 
@@ -6239,26 +6484,38 @@ static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
 		if (dl_time_before(next, now))
 			next = now;
 		*start = next - dl_period;
-		dl_se->release = *start;
+		*job_release = *start;
 		*deadline = *start + dl_deadline;
 		return false;
 	}
 	if (!dl_time_before(now, next)) {
 		*start = now;
-		dl_se->release = now;
+		*job_release = now;
 		*deadline = now + dl_deadline;
 		*runtime = dl_runtime;
 		return false;
 	}
 	*start = next - dl_period;
-	dl_se->release = *start;
+	*job_release = *start;
 	*deadline = *start + dl_deadline;
 	return true;
 }
 
+/* Fit a period of @dl_se to the parameters sched_setattr() just set. */
+static bool dl_setattr_place(struct sched_dl_entity *dl_se, u64 now,
+			     u64 *start, u64 *deadline, s64 *runtime,
+			     u64 old_runtime, u64 old_deadline, u64 old_period,
+			     bool run, bool asleep)
+{
+	return dl_place_period(now, start, deadline, runtime, &dl_se->release,
+			       dl_se->dl_runtime, dl_se->dl_deadline,
+			       dl_se->dl_period, old_runtime, old_deadline,
+			       old_period, run, asleep);
+}
+
 /*
  * Fit the period in progress of @dl_se to its parameters, by the rules
- * of dl_setattr_place(). The period was set with @old_runtime,
+ * of dl_place_period(). The period was set with @old_runtime,
  * @old_deadline and @old_period. A task that must wait for its next
  * period is throttled until then. A task @asleep keeps no runtime.
  *
@@ -6324,7 +6581,9 @@ static void dl_fit_period(struct sched_dl_entity *dl_se, u64 old_runtime,
  *    wakeup check at the deboost instead.
  *
  * Return true to keep dl_new_params set. A boosted task keeps it until
- * its deboost. A task with no period in progress keeps it until its
+ * its deboost. dl_new_params also makes rt_mutex_setprio() deboost it,
+ * and compare it again with its top waiter, when the walk does not
+ * return early. A task with no period in progress keeps it until its
  * next enqueue, which checks the runtime left as a wakeup does. Return
  * false for any other task: it is now in a period of the new
  * parameters. A wakeup check would round its
@@ -6633,6 +6892,7 @@ static void __dl_clear_params(struct sched_dl_entity *dl_se)
 	dl_se->dl_bw_oncpu		= 0;
 	dl_se->dl_new_params		= 0;
 	dl_se->dl_kept_period		= 0;
+	dl_se->dl_boost_granted		= 0;
 }
 
 /*
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9e151f8d4669..361f63a195bf 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -406,30 +406,41 @@ static inline struct task_struct *dl_replace_donor(struct sched_dl_entity *dl_se
  * left the class: the task of @dl_se gets a deadline of now, and runs
  * ahead of the deadline tasks on its CPU until the walk fixes it.
  *
- * Called with the rq lock and the task's pi_lock held. Returns the old
- * donor, to be put after the rq lock is released.
+ * The donor of @pi_task can be @dl_se itself: the task of @dl_se then
+ * waits, through @pi_task, on a lock that it owns, while a chain walk is
+ * in progress. Return false then, and leave the donor as it is. Return
+ * true if @dl_se has the donor of @pi_task, or keeps its old donor as
+ * above.
+ *
+ * Called with the rq lock and the task's pi_lock held. Sets *@old_donor
+ * to the old donor, to be put after the rq lock is released, or to NULL.
  */
-static inline struct task_struct *dl_set_donor(struct sched_dl_entity *dl_se,
-					       struct task_struct *pi_task)
+static inline bool dl_set_donor(struct sched_dl_entity *dl_se,
+				struct task_struct *pi_task,
+				struct task_struct **old_donor)
 {
 	struct sched_dl_entity *pi_se;
 	int tries;
 
+	*old_donor = NULL;
 	for (tries = 0; tries < DL_DONOR_TRIES; tries++) {
 		pi_se = READ_ONCE(pi_task->dl.pi_se);
+		if (pi_se == dl_se)
+			return false;
 		if (pi_se == dl_se->pi_se)
-			return NULL;
-		if (pi_se == dl_se ||
-		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
-			return dl_replace_donor(dl_se, pi_se);
+			return true;
+		if (tryget_task_struct(container_of(pi_se, struct task_struct, dl))) {
+			*old_donor = dl_replace_donor(dl_se, pi_se);
+			return true;
+		}
 		/* Pairs with the release in refcount_dec_and_test(). */
 		smp_rmb();
 	}
 	if (dl_se->pi_se == dl_se) {
 		get_task_struct(pi_task);
-		return dl_replace_donor(dl_se, &pi_task->dl);
+		*old_donor = dl_replace_donor(dl_se, &pi_task->dl);
 	}
-	return NULL;
+	return true;
 }
 
 extern void dl_check_blocked_params(struct task_struct *p);
@@ -446,6 +457,10 @@ static inline struct task_struct *dl_clear_donor(struct sched_dl_entity *dl_se)
 extern struct task_struct *dl_deboost(struct sched_dl_entity *dl_se);
 extern struct task_struct *dl_drop_boost_out(struct sched_dl_entity *dl_se);
 extern void dl_boost_blocked(struct task_struct *p);
+extern bool dl_waiter_boosts(struct task_struct *p, struct task_struct *pi_task);
+extern void dl_boost_start(struct sched_dl_entity *dl_se);
+extern bool dl_boost_donor_changed(struct sched_dl_entity *dl_se);
+extern void dl_boost_check_donor(struct sched_dl_entity *dl_se);
 
 /*
  * End the boost of @dl_se, and forget the deadline and runtime saved for
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index e73df22393ca..6354957a13e2 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -304,8 +304,9 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	if (dl_prio(newprio) && !dl_policy(policy)) {
 		struct task_struct *pi_task = rt_mutex_get_top_task(p);
 
-		if (pi_task) {
-			*old_donor = dl_set_donor(&p->dl, pi_task);
+		if (pi_task && dl_set_donor(&p->dl, pi_task, old_donor)) {
+			if (p->dl.dl_boost_held)
+				dl_boost_check_donor(&p->dl);
 			scope->flags |= ENQUEUE_REPLENISH;
 		}
 	}
-- 
2.47.3

