Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628314;
	b=CdlX4VUSv+ymVg1P8zxGA5Mk/G8kgRASMRry9YlvkQswub1c4y7RGYQNp7CgyweqbZRs
	 +i5ZFrYUg3cAMMkLf+QwHcroHfUEbJv6MpEkjl/pGuhaYeg/XMRrt2aXU0QjnDEoQ9Tvo
	 j/7Yrph6Wp+w4A4u02Bx1mmI7gwleZ5Ll1JhihW7sCMx96ADzRAi9Hexd+w6E1lupnf8Q
	 fHXhgVLq23nTLL0Sd/59a+H58j6xtVxe3FyYTuQEuzOtrxlXtpnarDUXYORScjFkALwcL
	 imcLGaMPUW6MjCM1Ua4jLumf2N1EUnEUhIux8oWFDNbfuo6ppLGzUyduYi4yAjfcoSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628314;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kmycv9pvnwUJCyCXUCIl4UtMyoV5+6i38zbv4lbII1k=;
	b=cb2MAO8VzHU2qfeMdzQ33Yfa9C6PQNQTWwYlvrglNqtgVqB9+/saX/0IU7LRKhcJYF5B
	 jdtw/z7+oyWSI5L+hOQEF9A9z705yFUfCFdNFt9mBQKmZFSFrVmKRC6Vec94tMaK5L1SM
	 q1EjTCcBgsvPL6mwDex/rERPBlnXgjhqZWAMgHAGP6W2C1vO+ZGI8lm1oZIWgXbRrGWPr
	 UnlvFksLWahnx7GzMyUGEEgfV8oH+rudWgghUt2+4rS/x5SJdWLe+VOfbdMKDP8TPp4Pe
	 ZeeTVjRaE1ATAX13oEqmXnjjCF9cUEUGvzp5MHh3ouqlHWKWHFVgrYvJu1EjLj2S2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=alsXU++N;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A116606A68A
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A116606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=alsXU++N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=Kmycv9pvnwUJCyCXUCIl4UtMyoV5+6i38zbv4lbII1k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=alsXU++NKObF0bddgB3fHg8fhPb49Ogc6I3rNOUjnYn5z45N0o+xc4Ipe4QDUTz2c
	 7FkbYlfZQvZpTQhlmDTub0oruuaEDaNC69ni588VVP9TRZdc1KlZo4ZwNJi2BfszUT
	 SRUQ6/HFEYlUzLa1UANZw8SwDf2NnZldZTYZfZMDKTfmbdr9z4PVLSNMlOL6iz/85m
	 8mx2Vbt+80hura6y8Vw9/uGyFqrIQWY4Pf03UbcsU0OeYCluWWOSOD36q8nuZNSetX
	 jpb+nN56Bdj3cLRVJ3yKS7wKINKxVqMmBercQpPHk9EQM+UJQzeDQ4Z34stEqB3q/Q
	 lMPHSbk79wH/w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF3fvNzjLF;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 04/14] sched/deadline: Start a period for a task that enters the class blocked
Date: Fri, 18 Dec 2026 16:11:41 -0500
Message-ID: <e5b999a1c234c0e93576136a410f15546d4340d1.1797623146.git.mathieu.desnoyers@efficios.com>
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

Commit fb00aca47440 ("rtmutex: Turn the plist into an rb-tree") sorts
the waiters of an rt_mutex by priority. For deadline tasks, "the one
with the earliest deadline wins". A waiter takes the deadline of its
task. A task that blocks by itself is running, so its deadline is a
current one.

A task can also enter the class while it waits on an rt_mutex. Another
task can make it SCHED_DEADLINE with sched_setattr(). A priority
inheritance boost can also put it in the class, if it owns another
rt_mutex. switched_to_dl() does not set up a task that is not queued.
Its wakeup does. But the chain walk that follows the change reads the
deadline before that wakeup, and copies it into the waiter. A task new
to the class has a deadline of 0.

So the waiter goes before every other deadline waiter. It takes the
rt_mutex first, whatever their deadlines. Those waiters can then miss
their deadlines. It also boosts a deadline owner whose own deadline is
earlier.

Fix this by starting a new period while the task waits, as
setup_new_dl_entity() does at an enqueue. The period uses the
parameters the task runs on: its own, or its donor's when it is
boosted. At the wakeup, update_dl_entity() then checks that period as
for any wakeup. Two places start the period:
 - switched_to_dl(), for a task that waits on an rt_mutex, if its
   deadline has passed.
 - rt_mutex_setprio(), with the new dl_boost_blocked(), when a blocked
   task with no parameters of its own gets a new donor. This includes
   the boost that puts it in the class. For a queued task, the enqueue
   of the boost already does this.

switched_to_dl() leaves one case alone. A task that comes back to the
class keeps its deadline. v7.4-rc2 keeps it. The deadline series keeps
it after the 0-lag time too: see "sched/deadline: Keep the deadline of
a departed task". So a constrained task can come back past its
deadline and before its next period. A new period would let it run
before its next period. So, as dl_check_constrained_dl() does, leave it
alone unless it is boosted. Its wakeup throttles it until its next
period.

Its waiter then keeps the passed deadline, and sorts before the other
deadline waiters. At an unlock, it is woken and throttled. The lock then
stays free until its next period.

The setattr_blocked_keeps_order and boost_blocked_keeps_order cases,
added to deadline_bw_test later in this series, test this. Both fail on
v7.4-rc2. On the deadline series, only boost_blocked_keeps_order fails
without this patch. There, dl_check_blocked_params() already starts the
period at sched_setattr(). The switched_to_dl() part still covers one
case, found by reading. A task that left the class with a debt can be
boosted back past its deadline, but before its 0-lag time. No test case
covers it. reenter_pi_blocked_in_gap, in the deadline series,
tests the constrained task left alone. The triage of the Sashiko AI
review of an earlier version of this patch, in the deadline series,
found the bug.

Fixes: fb00aca47440 ("rtmutex: Turn the plist into an rb-tree")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c     |  4 +++
 kernel/sched/deadline.c | 64 ++++++++++++++++++++++++++++++++++-------
 kernel/sched/sched.h    |  1 +
 3 files changed, 59 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index b0ab867dd7e6..8183dba872ee 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8109,8 +8109,12 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			if (!dl_prio(p->normal_prio) ||
 			    (pi_task && dl_prio(pi_task->prio) &&
 			     dl_entity_preempt(&pi_task->dl, &p->dl))) {
+				struct sched_dl_entity *old_pi_se = p->dl.pi_se;
+
 				old_donor = dl_set_donor(&p->dl, pi_task);
 				scope->flags |= ENQUEUE_REPLENISH;
+				if (!scope->queued && p->dl.pi_se != old_pi_se)
+					dl_boost_blocked(p);
 			} else {
 				old_donor = dl_deboost(&p->dl);
 				/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 5a66739b6bcf..888f8c085279 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -253,6 +253,12 @@ struct task_struct *dl_deboost(struct sched_dl_entity *dl_se)
 	}
 	return old_donor;
 }
+
+/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
+static inline bool dl_task_pi_blocked(struct task_struct *p)
+{
+	return p->pi_blocked_on;
+}
 #else /* !CONFIG_RT_MUTEXES: */
 static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 {
@@ -267,6 +273,11 @@ static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 {
 	return false;
 }
+
+static inline bool dl_task_pi_blocked(struct task_struct *p)
+{
+	return false;
+}
 #endif /* !CONFIG_RT_MUTEXES */
 
 static inline u8 dl_get_type(struct sched_dl_entity *dl_se, struct rq *rq)
@@ -1588,6 +1599,30 @@ static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 	trace_sched_dl_replenish_tp(dl_se, cpu_of(rq), dl_get_type(dl_se, rq));
 }
 
+#ifdef CONFIG_RT_MUTEXES
+/*
+ * Start a period from the new donor of @p, if @p has no reservation of its
+ * own and waits on an rt_mutex. The enqueue does this for a queued task, in
+ * replenish_dl_entity(). A blocked task is not enqueued, but the chain walk
+ * copies its deadline into its waiter.
+ *
+ * Call it only when the donor changes. A new period changes the deadline,
+ * so the chain walk finds the waiter out of date and goes on. In a ww_mutex
+ * cycle, a new period at each step would never let the walk stop.
+ *
+ * The caller holds the rq lock and the pi_lock of @p, and has updated the
+ * rq clock.
+ */
+void dl_boost_blocked(struct task_struct *p)
+{
+	struct sched_dl_entity *dl_se = &p->dl;
+
+	if (!dl_se->dl_deadline && !dl_se->dl_throttled &&
+	    dl_task_pi_blocked(p))
+		replenish_dl_new_period(dl_se, task_rq(p));
+}
+#endif
+
 /*
  * We are being explicitly informed that a new instance is starting,
  * and this means that:
@@ -5506,6 +5541,25 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	if (!task_on_rq_queued(p)) {
 		add_rq_bw(&p->dl, &rq->dl);
 
+		/*
+		 * The chain walk sorts the waiter of a task by its deadline,
+		 * before the wakeup sets the task up. A task new to the class
+		 * has a deadline of 0, which goes before every real one. So
+		 * start a new period now for a task that waits on an
+		 * rt_mutex, as setup_new_dl_entity() does at an enqueue.
+		 *
+		 * A task that comes back to the class keeps its deadline. For
+		 * a constrained task, that deadline can have passed before its
+		 * next period. As dl_check_constrained_dl() does, leave such a
+		 * task alone unless it is boosted. Its wakeup throttles it
+		 * until its next period.
+		 */
+		if (dl_task_pi_blocked(p) && !p->dl.dl_throttled &&
+		    dl_time_before(p->dl.deadline, rq_clock(rq)) &&
+		    (is_dl_boosted(&p->dl) ||
+		     !dl_time_before(rq_clock(rq), dl_next_period(&p->dl))))
+			replenish_dl_new_period(&p->dl, rq);
+
 		return;
 	}
 
@@ -5839,16 +5893,6 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	return err;
 }
 
-/* Return true if @p waits on an rt_mutex. The caller holds its pi_lock. */
-static inline bool dl_task_pi_blocked(struct task_struct *p)
-{
-#ifdef CONFIG_RT_MUTEXES
-	return p->pi_blocked_on;
-#else
-	return false;
-#endif
-}
-
 #ifdef CONFIG_RT_MUTEXES
 /*
  * A boosted task is refilled from its donor when its runtime is used up,
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 0e7a56f02620..be81de4eb9a7 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -444,6 +444,7 @@ static inline struct task_struct *dl_clear_donor(struct sched_dl_entity *dl_se)
 }
 
 extern struct task_struct *dl_deboost(struct sched_dl_entity *dl_se);
+extern void dl_boost_blocked(struct task_struct *p);
 
 /*
  * End the boost of @dl_se, and forget the deadline and runtime saved for
-- 
2.47.3

