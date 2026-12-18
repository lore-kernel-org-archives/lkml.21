Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628317;
	b=LKaCoitf/o7CoTWOzdw0YAvI6BQFwxyaIED+GUDW76fE2V6EuOfonBqgJDdiHEBO0/7t
	 v95fsHplDDho/P3Dtmy91WF4a8MEgKsC4aBYY496eaQNf6N5dtfiQ3O3RgQ9kCSZ8RxJg
	 560KbmwvIVW9XAn8M9ysx/hR/fFp8t+tO8/I0dsQ/VXek0LE+JDdisJ7/De3mjnfWItpr
	 sbWJ9lJMaHG/m9CY/Mh0dUsyr1bM08vRwpoBTCzEIsDyauiorVkJAH+CnaMUllgFwZvCW
	 y5vCfVXyiFdnrTm7ZgfWH0Zk9lecBru7RCec4aWZxbhvI9s+ay3oepvV7DVLHNSZ6LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628317;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TJ8UCPaXyRSMYmP5jeSINjxSo4tBKp2lhXxvJeQhje0=;
	b=Ytof0nMRfsjeebcUyfEe+QLh9dOelVlrF3sHnBK3kZrDKgW3I4PRjSNBTkrTCi0l+/Ci
	 RNP/Kcx5S4ESGp74b+XmOpVcO23ODG3RQSLufXZOtDwYG6NirjZAwQ10uYBL44w3vMf+D
	 OJsTnKPrnSJyIELXJGBqwsBp6gYDGufYN3BmD5kIijFatH6ysKU1gkvsMUU8Mw0+TKA/N
	 CN7HOq75nKnAEe7nIsn+mr2dMleomfzFCrDKX46dhMoLJxxWYW/xVsxNgJ7jdOtDhr9Oz
	 x9LltKxaC+0WscSCmmk+Y5N4lwSS04iKNp94ONAncNQMZW4QDx+INduMSiEpPvl0M3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=e4419Mcv;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE13606A6BC
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE13606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=e4419Mcv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=TJ8UCPaXyRSMYmP5jeSINjxSo4tBKp2lhXxvJeQhje0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=e4419Mcv+zY72ToNI2PYuA66B4A/AY9Q43M9vzouk8USKfqQKF40uLk0Zd7tVFd8J
	 E8BzoSeve5/ekPDZn3jh7u/5emBYACqqf1AV83PeV24JdAQXBDXxSu7gg6Avn3UXrJ
	 C/BFrBOF4GrUx9hFnCGLjVifN0cMENQdRXyhjR3iPffespsU6P//Yf/48Q+cPvo1JP
	 3PWgF8t30uQutx4BY5U2BtIKUc5HhS4M+vYhM7shCOsMd4Ks1CkvgR4BbSs6ahwG4t
	 m4pKYfP8TfXMAV3tRR9Z7IXoqRqKrMPkQaLu65tXZBJniuSy2LNYbEcCcBycuftqCS
	 Ftl3WjKOwlfFw==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG1KgyzhNb;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 10/14] sched/deadline: Do not boost a task with no deadline policy by itself
Date: Fri, 18 Dec 2026 16:11:47 -0500
Message-ID: <81bf1adc634b2aac1f53335e8d7386ac6e464138.1797623146.git.mathieu.desnoyers@efficios.com>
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

The deadline donor of the top waiter of a task can be that task itself.
This happens in a lock cycle, or with a stale donor that a chain walk
left in the waiter. rt_mutex_setprio() and __setscheduler_dl_pi() take
the class from the priority of the top waiter, and the donor from its
donor. So the task enters the deadline class with its own entity as
donor.

"sched/deadline: Boost an owner that cannot run on its own
reservation", earlier in this series, ends the boost of a deadline task
then. A task with no deadline policy has no parameters of its own. In
the class with itself as donor, it is neither boosted nor a deadline
task. enqueue_task_dl() returns early: the task is counted as queued,
but is not on the deadline runqueue. It would not run again until its
priority changes.

This happens on v7.4-rc2 too. A Spin model of the chain walk reaches
that state after a failed ABBA lock attempt and a
sched_setscheduler() of the task to SCHED_OTHER.

Fix this in __rt_effective_prio(). A task with no deadline policy, whose
top waiter has the task itself as donor, keeps its own priority. Read
the priority and the donor of the waiter once, in the new
dl_top_donor(). Take both the class and the donor from these values.
The old code read the donor again later, in dl_set_donor(). If the
donor changed in between, the model reaches the state again. With the
values read once, it finds no error within its bounds.
dl_top_donor() also takes the reference on the donor, so that nothing
can fail once the class is chosen. dl_put_donor() drops a donor that is
not used.

The Sashiko AI review found this case while it reviewed an earlier
version of this patch, in the deadline series.

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/core.c     |  39 ++++++---
 kernel/sched/sched.h    | 182 ++++++++++++++++++++++++++++++----------
 kernel/sched/syscalls.c |  25 +++---
 3 files changed, 181 insertions(+), 65 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index ec091c727b34..b5ef8b043d10 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -8027,17 +8027,23 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 		DEQUEUE_SAVE | DEQUEUE_MOVE | DEQUEUE_NOCLOCK;
 	const struct sched_class *prev_class, *next_class;
 	struct task_struct *old_donor = NULL, *old_donor2 = NULL;
+	struct sched_dl_entity *donor;
 	struct rq_flags rf;
 	struct rq *rq;
+	int wprio;
 
+	/* One read decides the class and the donor: see dl_top_donor(). */
+	donor = dl_top_donor(&p->dl, pi_task, &wprio);
 	/* XXX used to be waiter->prio, not waiter->task->prio */
-	prio = __rt_effective_prio(pi_task, p->normal_prio);
+	prio = __rt_effective_prio(p, donor, wprio, p->normal_prio);
 
 	/*
 	 * If nothing changed; bail early.
 	 */
-	if (p->pi_top_task == pi_task && prio == p->prio && !dl_prio(prio))
+	if (p->pi_top_task == pi_task && prio == p->prio && !dl_prio(prio)) {
+		dl_put_donor(&p->dl, donor);
 		return;
+	}
 
 	rq = __task_rq_lock(p, &rf);
 	update_rq_clock(rq);
@@ -8116,20 +8122,28 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 			 * with that deadline.
 			 */
 			if (!dl_prio(p->normal_prio) ||
-			    (pi_task && dl_prio(pi_task->prio) &&
+			    (donor &&
 			     !(p->dl.dl_new_params && p->dl.pi_se != &p->dl) &&
 			     dl_waiter_boosts(p, pi_task))) {
 				struct sched_dl_entity *old_pi_se = p->dl.pi_se;
 
-				if (!dl_set_donor(&p->dl, pi_task, &old_donor)) {
+				/*
+				 * donor is not NULL here. A task with no
+				 * deadline policy has a deadline prio only from
+				 * a deadline waiter, whose donor is not @p: see
+				 * __rt_effective_prio().
+				 */
+				if (!dl_set_donor(&p->dl, &donor, &old_donor)) {
 					/*
 					 * The donor of the top waiter is
 					 * @p: @p waits on a lock that it
-					 * owns. End the boost of a deadline
-					 * task, as a deboost does. Another
-					 * task keeps its donor: a deboost
-					 * would leave it in the class with
-					 * no parameters.
+					 * owns, or the waiter has a stale
+					 * donor. End the boost of a
+					 * deadline task, as a deboost
+					 * does. A task with no deadline
+					 * policy does not get here:
+					 * __rt_effective_prio() did not
+					 * boost it.
 					 */
 					if (dl_prio(p->normal_prio) && old_pi_se != &p->dl)
 						old_donor = dl_deboost(&p->dl);
@@ -8150,9 +8164,8 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 				 * can be after the top waiter's. Boost the
 				 * task again then.
 				 */
-				if (pi_task && dl_prio(pi_task->prio) &&
-				    dl_waiter_boosts(p, pi_task) &&
-				    dl_set_donor(&p->dl, pi_task, &old_donor2)) {
+				if (donor && dl_waiter_boosts(p, pi_task) &&
+				    dl_set_donor(&p->dl, &donor, &old_donor2)) {
 					if (p->dl.pi_se != &p->dl)
 						dl_boost_start(&p->dl);
 					scope->flags |= ENQUEUE_REPLENISH;
@@ -8182,6 +8195,8 @@ void rt_mutex_setprio(struct task_struct *p, struct task_struct *pi_task)
 		put_task_struct(old_donor);
 	if (old_donor2)
 		put_task_struct(old_donor2);
+	/* A donor read for prio and not used. */
+	dl_put_donor(&p->dl, donor);
 }
 #endif /* CONFIG_RT_MUTEXES */
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 361f63a195bf..9e1539b706b0 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -377,69 +377,135 @@ static inline struct task_struct *dl_replace_donor(struct sched_dl_entity *dl_se
 	return container_of(old, struct task_struct, dl);
 }
 
-/* dl_set_donor() reads the donor of the top waiter at most this many times. */
+/* dl_top_donor() reads the donor of the top waiter at most this many times. */
 #define DL_DONOR_TRIES	8
 
 /*
- * Make the deadline donor of @pi_task the donor of @dl_se, and hold a
- * reference on it: a preempted chain walk can reach @dl_se after the
- * donor stopped waiting and exited.
+ * Return the deadline donor of the waiter @pi_task, for the boost of
+ * @dl_se, and set *@prio to the priority of @pi_task. Return NULL if
+ * @pi_task is NULL or has no deadline priority, and @dl_se itself if
+ * the donor of @pi_task is @dl_se: the task of @dl_se then waits on a
+ * lock that it owns, or a chain walk left a stale donor in @pi_task.
+ * Otherwise, the donor comes with a reference on its task: a preempted
+ * chain walk can reach @dl_se after the donor stopped waiting and
+ * exited. Pass it to dl_set_donor(), or drop it with dl_put_donor().
+ *
+ * Read the priority and the donor once per decision. The class of the
+ * boosted task and its donor must come from the same values. Take the
+ * reference here too: nothing may fail once the class is chosen.
+ *
+ * The two are separate loads. A change of @pi_task between them can give
+ * a deadline priority with the own entity of @pi_task as donor, while
+ * @pi_task has no deadline policy. The boosted task then runs on a donor
+ * with no parameters, as when a donor leaves the class:
+ * replenish_dl_entity() covers it. The chain walk of that change then
+ * corrects the boost.
  *
  * pi_task->dl.pi_se is read without @pi_task's locks, so another CPU
  * can replace it and put the last reference on the old donor. That CPU
  * stores the new donor first, so if tryget_task_struct() fails, read
- * pi_se again. The rq lock holds off the RCU grace period, so the old
- * task_struct stays readable meanwhile.
+ * pi_se again. The old task_struct stays readable: put_task_struct()
+ * frees it through call_rcu(). The caller holds the pi_lock of the task
+ * of @dl_se with interrupts off, on a CPU that RCU watches: a chain walk
+ * or a system call. That holds off the grace period.
  *
  * Interrupts are off, so give up after DL_DONOR_TRIES reads. This is
  * safe: the CPU that changed the donor also walks the chain, and that
  * walk will set the donor of @dl_se.
  *
- * Until then, if @dl_se is already boosted, it keeps its old donor.
- * If it is not, it needs one now (enqueue_task_dl() would not queue a
- * non-deadline task without it), so use @pi_task: it is blocked on the
- * lock and cannot exit.
+ * Until then, if @dl_se is already boosted, it keeps its old donor: return
+ * that donor, with a new reference. The pi_lock of its task keeps it in
+ * place. If @dl_se is not boosted, it needs a donor now (enqueue_task_dl()
+ * would not queue a non-deadline task without it), so use @pi_task: it is
+ * blocked on the lock and cannot exit.
  *
  * That gives @dl_se the parameters of @pi_task itself, not those of its
  * donor. If @pi_task is not a deadline task (it is only boosted), they
  * are all zero, and replenish_dl_entity() handles it as a donor that
  * left the class: the task of @dl_se gets a deadline of now, and runs
  * ahead of the deadline tasks on its CPU until the walk fixes it.
- *
- * The donor of @pi_task can be @dl_se itself: the task of @dl_se then
- * waits, through @pi_task, on a lock that it owns, while a chain walk is
- * in progress. Return false then, and leave the donor as it is. Return
- * true if @dl_se has the donor of @pi_task, or keeps its old donor as
- * above.
- *
- * Called with the rq lock and the task's pi_lock held. Sets *@old_donor
- * to the old donor, to be put after the rq lock is released, or to NULL.
  */
-static inline bool dl_set_donor(struct sched_dl_entity *dl_se,
-				struct task_struct *pi_task,
-				struct task_struct **old_donor)
+static inline struct sched_dl_entity *dl_top_donor(struct sched_dl_entity *dl_se,
+						   struct task_struct *pi_task,
+						   int *prio)
 {
 	struct sched_dl_entity *pi_se;
 	int tries;
 
-	*old_donor = NULL;
+	*prio = pi_task ? READ_ONCE(pi_task->prio) : MAX_PRIO;
+	if (!dl_prio(*prio))
+		return NULL;
 	for (tries = 0; tries < DL_DONOR_TRIES; tries++) {
 		pi_se = READ_ONCE(pi_task->dl.pi_se);
-		if (pi_se == dl_se)
-			return false;
-		if (pi_se == dl_se->pi_se)
-			return true;
-		if (tryget_task_struct(container_of(pi_se, struct task_struct, dl))) {
-			*old_donor = dl_replace_donor(dl_se, pi_se);
-			return true;
-		}
+		if (pi_se == dl_se ||
+		    tryget_task_struct(container_of(pi_se, struct task_struct, dl)))
+			return pi_se;
 		/* Pairs with the release in refcount_dec_and_test(). */
 		smp_rmb();
 	}
-	if (dl_se->pi_se == dl_se) {
-		get_task_struct(pi_task);
-		*old_donor = dl_replace_donor(dl_se, &pi_task->dl);
-	}
+	pi_se = dl_se->pi_se;
+	if (pi_se == dl_se)
+		pi_se = &pi_task->dl;
+	get_task_struct(container_of(pi_se, struct task_struct, dl));
+	return pi_se;
+}
+
+/*
+ * Return the task of a donor that dl_top_donor() returned for @dl_se and
+ * that is unused, or NULL. The caller puts it after it releases the rq
+ * lock, as for the return value of dl_replace_donor().
+ */
+static inline struct task_struct *dl_unused_donor(struct sched_dl_entity *dl_se,
+						  struct sched_dl_entity *pi_se)
+{
+	if (!pi_se || pi_se == dl_se)
+		return NULL;
+	return container_of(pi_se, struct task_struct, dl);
+}
+
+/* Drop a donor that dl_top_donor() returned for @dl_se and that is unused. */
+static inline void dl_put_donor(struct sched_dl_entity *dl_se,
+				struct sched_dl_entity *pi_se)
+{
+	struct task_struct *p = dl_unused_donor(dl_se, pi_se);
+
+	if (p)
+		put_task_struct(p);
+}
+
+/*
+ * Make *@pi_se, a donor that dl_top_donor() returned, the donor of
+ * @dl_se. A boosted entity holds a reference on the task of its donor.
+ * The donor is the deadline task at the head of the chain. It can stop
+ * waiting and exit before the chain walk reaches @dl_se: that walk can be
+ * preempted.
+ *
+ * Return false if *@pi_se is @dl_se itself, and leave the donor as it
+ * is. Otherwise use the reference of *@pi_se, set *@pi_se to NULL, and
+ * return true. *@pi_se must not be NULL: the caller tests it, or knows
+ * it from a deadline priority that the donor gave.
+ *
+ * Set *@old_donor to the task to put after the rq lock is released, or to
+ * NULL: the old donor, or the extra reference when the donor does not
+ * change. put_task_struct() can call call_rcu(), which can take the rq
+ * lock with Tiny RCU.
+ *
+ * The caller holds the rq lock and the pi_lock of the task of @dl_se.
+ */
+static inline bool dl_set_donor(struct sched_dl_entity *dl_se,
+				struct sched_dl_entity **pi_se,
+				struct task_struct **old_donor)
+{
+	struct sched_dl_entity *donor = *pi_se;
+
+	*old_donor = NULL;
+	if (donor == dl_se)
+		return false;
+	*pi_se = NULL;
+	if (donor == dl_se->pi_se)
+		*old_donor = dl_unused_donor(dl_se, donor);
+	else
+		*old_donor = dl_replace_donor(dl_se, donor);
 	return true;
 }
 
@@ -477,6 +543,17 @@ static inline struct task_struct *dl_drop_boost(struct sched_dl_entity *dl_se)
 	dl_se->dl_kept_period = 0;
 	return old_donor;
 }
+#else /* !CONFIG_RT_MUTEXES: */
+static inline struct task_struct *dl_unused_donor(struct sched_dl_entity *dl_se,
+						  struct sched_dl_entity *pi_se)
+{
+	return NULL;
+}
+
+static inline void dl_put_donor(struct sched_dl_entity *dl_se,
+				struct sched_dl_entity *pi_se)
+{
+}
 #endif
 extern void __getparam_dl(struct task_struct *p, struct sched_attr *attr, unsigned int flags);
 extern bool __checkparam_dl(const struct sched_attr *attr);
@@ -4474,25 +4551,44 @@ bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 
 #ifdef CONFIG_RT_MUTEXES
 
-static inline int __rt_effective_prio(struct task_struct *pi_task, int prio)
+/*
+ * Return the priority of @p, of normal priority @prio, boosted by its top
+ * waiter of priority @wprio and deadline donor @donor, both read by
+ * dl_top_donor(). @donor can be @p itself: @p waits on a lock it owns,
+ * or a chain walk left a stale donor in the waiter. A boost would then
+ * leave a task with no deadline policy in the class, with no parameters
+ * and no donor: its enqueue would not put it on the runqueue. Do not
+ * boost it with that waiter.
+ */
+static inline int __rt_effective_prio(struct task_struct *p,
+				      struct sched_dl_entity *donor,
+				      int wprio, int prio)
 {
-	if (pi_task)
-		prio = min(prio, pi_task->prio);
-
-	return prio;
+	if (donor == &p->dl && !dl_prio(prio))
+		return prio;
+	return min(prio, wprio);
 }
 
-static inline int rt_effective_prio(struct task_struct *p, int prio)
+/*
+ * As __rt_effective_prio(), for the top waiter of @p. Also return in
+ * *@donor the donor it used, as dl_top_donor() returns it.
+ */
+static inline int rt_effective_prio(struct task_struct *p, int prio,
+				    struct sched_dl_entity **donor)
 {
 	struct task_struct *pi_task = rt_mutex_get_top_task(p);
+	int wprio;
 
-	return __rt_effective_prio(pi_task, prio);
+	*donor = dl_top_donor(&p->dl, pi_task, &wprio);
+	return __rt_effective_prio(p, *donor, wprio, prio);
 }
 
 #else /* !CONFIG_RT_MUTEXES: */
 
-static inline int rt_effective_prio(struct task_struct *p, int prio)
+static inline int rt_effective_prio(struct task_struct *p, int prio,
+				    struct sched_dl_entity **donor)
 {
+	*donor = NULL;
 	return prio;
 }
 
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 6354957a13e2..286e72e63fbd 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -291,6 +291,7 @@ static bool check_same_owner(struct task_struct *p)
 #ifdef CONFIG_RT_MUTEXES
 static inline void __setscheduler_dl_pi(int newprio, int policy,
 			      struct task_struct *p,
+			      struct sched_dl_entity **donor,
 			      struct sched_change_ctx *scope,
 			      struct task_struct **old_donor)
 {
@@ -301,14 +302,12 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 	 * sure replenishment happens with the next enqueue.
 	 */
 
-	if (dl_prio(newprio) && !dl_policy(policy)) {
-		struct task_struct *pi_task = rt_mutex_get_top_task(p);
-
-		if (pi_task && dl_set_donor(&p->dl, pi_task, old_donor)) {
-			if (p->dl.dl_boost_held)
-				dl_boost_check_donor(&p->dl);
-			scope->flags |= ENQUEUE_REPLENISH;
-		}
+	/* *@donor chose newprio: see rt_effective_prio(). */
+	if (dl_prio(newprio) && !dl_policy(policy) && *donor &&
+	    dl_set_donor(&p->dl, donor, old_donor)) {
+		if (p->dl.dl_boost_held)
+			dl_boost_check_donor(&p->dl);
+		scope->flags |= ENQUEUE_REPLENISH;
 	}
 
 	/*
@@ -327,6 +326,7 @@ static inline void __setscheduler_dl_pi(int newprio, int policy,
 #else /* !CONFIG_RT_MUTEXES */
 static inline void __setscheduler_dl_pi(int newprio, int policy,
 			      struct task_struct *p,
+			      struct sched_dl_entity **donor,
 			      struct sched_change_ctx *scope,
 			      struct task_struct **old_donor)
 {
@@ -570,6 +570,7 @@ int __sched_setscheduler(struct task_struct *p,
 			 bool user, bool pi)
 {
 	struct task_struct *old_donor = NULL;
+	struct sched_dl_entity *donor = NULL;
 	int oldpolicy = -1, policy = attr->sched_policy;
 	int retval, oldprio, newprio;
 	const struct sched_class *prev_class, *next_class;
@@ -800,7 +801,7 @@ int __sched_setscheduler(struct task_struct *p,
 		 * the runqueue. This will be done when the task deboost
 		 * itself.
 		 */
-		newprio = rt_effective_prio(p, newprio);
+		newprio = rt_effective_prio(p, newprio, &donor);
 		if (newprio == oldprio && !dl_prio(newprio))
 			queue_flags &= ~DEQUEUE_MOVE;
 	}
@@ -861,7 +862,8 @@ int __sched_setscheduler(struct task_struct *p,
 			__setscheduler_params(p, attr);
 			p->sched_class = next_class;
 			p->prio = newprio;
-			__setscheduler_dl_pi(newprio, policy, p, scope, &old_donor);
+			__setscheduler_dl_pi(newprio, policy, p, &donor, scope,
+					     &old_donor);
 		}
 		__setscheduler_uclamp(p, attr);
 
@@ -881,6 +883,8 @@ int __sched_setscheduler(struct task_struct *p,
 	task_rq_unlock(rq, p, &rf);
 	if (old_donor)
 		put_task_struct(old_donor);
+	/* A donor read for newprio and not used. */
+	dl_put_donor(&p->dl, donor);
 
 	if (pi) {
 		if (dl_locked) {
@@ -899,6 +903,7 @@ int __sched_setscheduler(struct task_struct *p,
 
 unlock:
 	task_rq_unlock(rq, p, &rf);
+	dl_put_donor(&p->dl, donor);
 	if (dl_locked) {
 		read_unlock(&tasklist_lock);
 		dl_accounting_unlock();
-- 
2.47.3

