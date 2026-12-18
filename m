Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628321;
	b=1V1KKhnBmx2WU6A/YUJ9BfGjQyuthSF0zQhwU7kajWMhFEA9UyZoWTyyDNdae6QqY/2s
	 lTBWCz04aN8SITAWAkHfGsmjVnklo7DGb/VsSjkBw9GzLSgGEEKPpAedhd2ugJPTB/ngB
	 ZM4M+fLO0EbCWdt3mEhfjaiuLSxTwNy3LIJkBsxCpGceFABrw+rRaz+kVRML2GteNIylP
	 PDFfT7rImSiYwSjtg+rAKknsQE/MYxMNIkt+s2lTQ/Xf9eGHcyybr3W9DnyB7K0ExPSSx
	 2dRrmPmjOrbEBh2h9zWF8YljJXZoldqV+jNAlEbni2OTgi3PGD4gdrW1X76g397FIMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628321;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f2SERz9t+SMIQuF0qYtXgWxwooXpbIk9/IWXJM6nVaE=;
	b=DKzsoea63RdJ5zP6a2koGJtCDyXr240PvNLerBD1YgB3borriBeyXQlM1zgV3I7WA4nj
	 JaMUJSOLLwd7nfvPZtSpt+LQTiJrUpXjpA5aUyiDPC1Omp3LQyLVdUVwoF02QvXMI/j6y
	 FeVRSJucvtIcupHnOHhK3a6zfVXEtZeMgFzEVmy6snpE1eqkdsdiZmlMPhD7SGmUVIMmc
	 FXxRV/oKekqqrp6z2YcGZY1S2GWlKx+EIPuSjhl9UR0mpERNUzhr9++Tmg+DOLFsCKz1H
	 iUbkId8oobizPoRuMT8nRpb0pH/kg45rNJi0dsMfjkf1giRTk1/sQqu2fd4Q4SyiEtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hj6Wl1E9;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF6F60A2618
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF6F60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hj6Wl1E9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=f2SERz9t+SMIQuF0qYtXgWxwooXpbIk9/IWXJM6nVaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hj6Wl1E9CQXCuLBJ+G4OJn9Kwl5NxApWpieBd315yj+TolThPAhv4ORMgnGayBcVU
	 p2OPNPlcuZU3c29h3aOQn9OxxdYoN7e7cP43KTcAd4L6Zl2pCL4KcuZ1SBvZBwHGaM
	 8K4tFnMKQt+HFJumdbtUtjwvFPsa5MfWuvmsImkxgFh1JzbwZjZqMm/1qWiM+8/6I9
	 iUoKhYuZUINQWDmdI36YPLfuBUxstr9LgndSR9KJ5asNyWEDJUm6IGKIclvofnHnPE
	 Bz2cbm/pPBnV/1IINUZ3WAYMNxWotwXq9/kloj3sJ/1r/ZoxFmlK2KE7X5s9BbwCpL
	 +hjl+VdYxjIXg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG3gfzzhTD;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 13/14] sched/deadline: Run a boost held at its first refill on a donor period
Date: Fri, 18 Dec 2026 16:11:50 -0500
Message-ID: <499e1b6c3c1d71522b1ba25c0fb39cd294623a8d.1797623146.git.mathieu.desnoyers@efficios.com>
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

"sched/deadline: Restore the owner's period at a deboost in the class",
earlier in this series, holds a boost at its first refill from the
donor. It saves the owner's own period, and puts it back at the
deboost. But the refill itself is the one of replenish_dl_entity(): it
adds the donor's runtime, and moves the owner's own deadline by the
donor's period. That deadline is often later than the waiter's. The
donor's runtime also pays for the owner's overrun.

"sched/deadline: Boost an owner that cannot run on its own reservation"
runs a boost held from its start on a donor period instead: a period
with the donor's parameters, which starts at the boost. It also limits
the owner to one donor runtime per donor period: the next held boost
goes on with the donor period of the last one. A boost held at its first
refill gets neither. A waiter that times out on the lock again and again
would then give the owner one donor runtime per boost. Other deadline
tasks would then miss their deadlines.

Fix this by running a boost held at its first refill on a donor period
too. dl_hold_refilled_boost() calls dl_boost_donor_period(), which
goes on with the donor period of the last held boost, fitted to the
current donor, or starts a new one.
dl_note_donor_refill() returns true when a donor period was placed, and
replenish_dl_new_period() then keeps it. None is placed when the
donor's parameters were cleared: replenish_dl_entity() adds no runtime
then.

This was found in a user-space model of the CBS, not reproduced on a
kernel. No case of deadline_bw_test fails without this patch.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 kernel/sched/deadline.c | 77 ++++++++++++++++++++++++++---------------
 1 file changed, 50 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index df8f56d3fae9..546eb8a6baba 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -182,28 +182,32 @@ static inline bool is_dl_boosted(struct sched_dl_entity *dl_se)
 	return pi_of(dl_se) != dl_se;
 }
 
-static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se);
+static bool dl_hold_refilled_boost(struct sched_dl_entity *dl_se);
 
 /*
  * Record that a replenishment changes the runtime of @dl_se while
- * boosted. At the first refill, hold the boost: dl_hold_refilled_boost()
- * saves the task's own period. Call this before the replenishment moves
- * the deadline or adds runtime. A task with no parameters of its own at
- * the first refill, or no period yet, has no period to save. Later
- * refills of the same boost save nothing, even if the task gets
- * parameters meanwhile.
+ * boosted. At the first refill of a boost that is not held, hold it. Call
+ * this before the replenishment changes the deadline and the runtime:
+ * dl_hold_refilled_boost() saves them, and places a period of the donor.
+ * Return true if it placed one. replenish_dl_new_period() then keeps
+ * that period in place of a new one. It
+ * places none if the donor's parameters were cleared. A task with no
+ * parameters of its own at the first refill, or no period yet, has no
+ * period to save. Later refills of the same boost save nothing, even if
+ * the task gets parameters meanwhile.
  */
-static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
+static inline bool dl_note_donor_refill(struct sched_dl_entity *dl_se)
 {
 	bool first;
 
 	if (!is_dl_boosted(dl_se))
-		return;
+		return false;
 	first = !dl_se->dl_donor_refill;
 	dl_se->dl_donor_refill = 1;
-	if (first && dl_se->dl_runtime && dl_se->deadline &&
-	    !dl_se->dl_boost_held)
-		dl_hold_refilled_boost(dl_se);
+	if (!first || !dl_se->dl_runtime || !dl_se->deadline ||
+	    dl_se->dl_boost_held)
+		return false;
+	return dl_hold_refilled_boost(dl_se);
 }
 
 static void task_non_contending(struct sched_dl_entity *dl_se, bool dl_task);
@@ -664,8 +668,9 @@ static inline struct sched_dl_entity *pi_of(struct sched_dl_entity *dl_se)
 	return dl_se;
 }
 
-static inline void dl_note_donor_refill(struct sched_dl_entity *dl_se)
+static inline bool dl_note_donor_refill(struct sched_dl_entity *dl_se)
 {
+	return false;
 }
 
 static inline void dl_request_owner_boost(struct task_struct *p)
@@ -2018,13 +2023,15 @@ static void wakeup_preempt_dl(struct rq *rq, struct task_struct *p, int flags);
 static inline void replenish_dl_new_period(struct sched_dl_entity *dl_se,
 					    struct rq *rq)
 {
-	dl_note_donor_refill(dl_se);
-	/* for non-boosted task, pi_of(dl_se) == dl_se */
-	dl_se->period_start = rq_clock(rq);
-	if (!is_dl_boosted(dl_se))
-		dl_se->release = dl_se->period_start;
-	dl_se->deadline = dl_se->period_start + pi_of(dl_se)->dl_deadline;
-	dl_se->runtime = pi_of(dl_se)->dl_runtime;
+	/* A boost held from this refill keeps the period it placed. */
+	if (!dl_note_donor_refill(dl_se)) {
+		/* for non-boosted task, pi_of(dl_se) == dl_se */
+		dl_se->period_start = rq_clock(rq);
+		if (!is_dl_boosted(dl_se))
+			dl_se->release = dl_se->period_start;
+		dl_se->deadline = dl_se->period_start + pi_of(dl_se)->dl_deadline;
+		dl_se->runtime = pi_of(dl_se)->dl_runtime;
+	}
 
 	/*
 	 * If it is a deferred reservation, and the server
@@ -6769,11 +6776,15 @@ void dl_check_blocked_params(struct task_struct *p)
 }
 
 /*
- * A boosted task is refilled from its donor when its runtime is used up,
- * or when its deadline has passed. A wakeup also refills it when the
- * donor's density does not allow the runtime left. From then on, the task
- * runs on the donor's reservation. So save the task's own period in own_*
- * at the first refill: this holds the boost. dl_deboost() puts it back.
+ * A boost that is not held runs the task on its own reservation. The task
+ * is refilled from its donor when its runtime is used up, or when its
+ * deadline has passed. A wakeup also refills it when the donor's density
+ * does not allow the runtime left. From then on, the task runs on the
+ * donor's reservation. So hold the boost at the first refill. Save the
+ * task's own period in own_*, and run the task on a period of the donor:
+ * the last donor period, fitted to the current donor, or a new one. See
+ * dl_boost_donor_period(). dl_boost_start() does the same at the start
+ * of a boost.
  *
  * Save a negative runtime as 0: it is an overrun that comes from the
  * boost, so the task's own reservation does not pay for it (see
@@ -6785,10 +6796,14 @@ void dl_check_blocked_params(struct task_struct *p)
  * saved in own_* to the new parameters with them. The fit counts the
  * runtime left as unused, even past the deadline.
  *
- * The caller holds the rq lock of the task, and has updated the rq clock.
+ * Return true if a period of the donor was placed. The caller holds the
+ * rq lock of the task, and has updated the rq clock.
  */
-static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
+static bool dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
 {
+	struct sched_dl_entity *pi_se = pi_of(dl_se);
+	u64 donor_runtime = READ_ONCE(pi_se->dl_runtime);
+	u64 donor_deadline = READ_ONCE(pi_se->dl_deadline);
 	u64 old_runtime = dl_se->dl_kept_runtime;
 	u64 old_deadline = dl_se->dl_kept_deadline;
 	u64 old_period = dl_se->dl_kept_period;
@@ -6805,6 +6820,14 @@ static void dl_hold_refilled_boost(struct sched_dl_entity *dl_se)
 				 old_runtime, old_deadline, old_period, false, false);
 	else if (!dl_time_before(now, dl_se->own_deadline))
 		dl_se->own_runtime = 0;
+	/*
+	 * replenish_dl_entity() checks the donor's parameters: it adds no
+	 * runtime if they were cleared. Start no period from them then.
+	 */
+	if (!donor_runtime || !donor_deadline)
+		return false;
+	dl_boost_donor_period(dl_se);
+	return true;
 }
 #endif /* CONFIG_RT_MUTEXES */
 
-- 
2.47.3

