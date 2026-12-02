Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183581;
	b=ywQTkodRvbtz+mRb02cUX2zn1BzkPqPHXpjAO/oz5zdL2oO+8oCh0b+RjKqHUDToraaW
	 AMPX5uLo0faJoPrxrxxn5mdkELbItEEgrWPg/KRLTfGiXDn/F4IkLqUN0eShiOY7B0ISS
	 zy3nr+4olMQ+Q6B/lj1lEUATjSvCb/HdeRStnScggKYyFpxMccML7XHuYHY6KWh8NMZUQ
	 2X7aVSpumtw4E0SEV20G5oYPSwFJFLa3Nn/YreXfDVK4HHJd3ekggirp/lF3eJwpjITpm
	 x0oMOD3drg7/0UxbGcRAi+vPNZhgNjjJ2tsslY4+1JqfP1/X++HH7G95azsOEWKcjjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=V0tdnNNttyJ16qZDO4eifZ5NYtFa/+MqB9Qvkk51vDc=;
	b=gYFZMWLJ10NAMpi1t4rvxDT/FfbsK+bb5x/rWWQA62ACEotmCQ+qmQhOMCYGGBW6xMtl
	 NZfSdB/h5B48MSy+HazIf4sFn2x0t71hs/Nz+kQHir4zJeo6s5V5yq82IXK3LO5NJWk26
	 0JF9qACMoPqKyO9I0a6wKkzNafAfiBEv4ltVGAyRZOK/9tVPH+wF4LSY17rTX00hD5Vbf
	 C+lY/GH1ufyeOEfAW59iEoQ7PoqC0UeWA8hdnFg9gGMl539a3pf13Klx9bGJeaQV7Cd0o
	 6e4YWtebmIyJcx37lR6CZvor4gh2s9eqxnALWSgLbPwk2byYzk7R/p9bNcl+7isNDzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKorlz20;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50EF160A261C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50EF160A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IKorlz20
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so8655249b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796183580; x=1796788380; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V0tdnNNttyJ16qZDO4eifZ5NYtFa/+MqB9Qvkk51vDc=;
        b=IKorlz20X0eQN2oWWO2yGRV5MwFIBiz6347/nX2uLoD6DujJM/SJpT1iizDLx8Vo0M
         5muCF9Nb0sb9tNQFHY9llbXcSHrv9ztDRy5nTWJqsjJMnNC1q0tCnM5ZvEnZ6Sf7NJLJ
         SevtQPFhD0QSBTzLj8lZQar8PFQY94ydqfXjY/jxrYOqNqf2gh9Cg+85R/gd2NApfzDk
         Lwj0PUADckMTVFY6sQj8k7/X5+9YZFNVP5touAm9B7Alwu5meeVNNOI+ZMKMQ342Npsb
         k+b5DXgSVidlgFSJZ4/IBYwll4Wfqg5hVZOP7j5G7BKKLkNNH85AmhcIK/E2/SyLi7sA
         rdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183580; x=1796788380;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V0tdnNNttyJ16qZDO4eifZ5NYtFa/+MqB9Qvkk51vDc=;
        b=ARfP1gNRGZPkDLFk/RhXGxFFc1YNYSCyvjUjF/lYhFJFtKRBZynADe0DJchzUqwU3J
         lrUZXpaPzaWeOmGM3jSgW1C9WmHOehNOWyhhPQZWCchT7SuZ3iLwAq6cpC1FeZM9Mn/A
         jP9QSEDjQZ5qTbqLm2kqT7UX8BudtfofP2uInqWMmFqKo3cmEvm7+SReI00H1sm6RU4K
         ckX1RLsUZ4KrjyRP8RbkKEixXqO8o8e+HaRECrkImgm+Ti640CQP2/dK9eDCuOt778sn
         dtmXsmmEVKi1cJ6Dc9Y+HqHWBxiLuJQpUXfDKxOEvaGF3EMW5XDOyH90ZFhXkn7O9NCc
         VNVQ==
X-Gm-Message-State: APuU4Z9N4oFMmE7ZLIrOfRR0A5+/HOra45aigaG+Msywo6xX7w8mj6tG
	RGF18PRbALNnhbCrDCjzswl3ZTpzDuA6imNGRW730hvt32kAoYB1S6u5CKk1TiLr9A2UOLWI8f7
	TOximmaaoThOOx/a3AtZvOAkqijvsh6cGe6s3NLJfWw+qWCWn9ZyluKF2neB3GOBlUdJUrSh+CS
	mpP/0I/bGRm42V4B4oL/PT51XmocQwp6xU03/P1uS/ZKyKU5nL
X-Received: from pfax24.prod.google.com ([2002:aa7:9198:0:b0:8db:11e4:b63])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:a0b:b0:881:4b47:f30b
 with SMTP id d2e1a72fcca58-8c87baca629mr37718288b3a.12.1796183579920; Tue, 01
 Dec 2026 19:52:59 -0800 (PST)
Date: Wed,  2 Dec 2026 03:52:41 +0000
In-Reply-To: <20261202035248.1210026-1-jstultz@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202035248.1210026-1-jstultz@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202035248.1210026-14-jstultz@google.com>
Subject: [PATCH v34 13/14] rcu-tasks: Treat proxy-exec blocked tasks as
 voluntary sleeps
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Yu-Che Cheng <giver@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	K Prateek Nayak <kprateek.nayak@amd.com>, Thomas Gleixner <tglx@linutronix.de>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, 
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long <longman@redhat.com>, 
	Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>, 
	Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>, 
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, 
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, 
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

With proxy-execution, a task that voluntarily calls schedule()
to block on a mutex sets p->is_blocked = 1 in
try_to_block_task(), but remains queued on a runqueue
(p->on_rq != 0) so it can donate priority/runtime to its lock
owner.

However, rcu_tasks_is_holdout() only checks !READ_ONCE(t->on_rq)
to detect a voluntary-sleep quiescent state. A proxy-blocked
waiter can stay on, or be put back on, a runqueue without
running, so its ->nvcsw doesn't change and it remains a
"holdout" until it is woken to acquire the lock.

When combined with the proxy sleeping-owner-enqueuing feature
(added later in this series), this can cause a boottime deadlock
when CONFIG_PROVE_RCU runs rcu_tasks_initiate_self_tests()
before rcu_tasks_kthread() publishes the rtp->kthread_ptr,
if rcu_tasks_one_gp() acquires tasks_gp_mutex and then calls
rcu_tasks_wait_gp() and polls for holdouts while the
rcu_tasks_kthread() blocks on the tasks_gp_mutex.

Without the sleeping-owner-enqueuing feature, the
rcu_tasks_wait_gp() lock holder will sleep, and then the task
waiting in rcu_tasks_kthread() will be deactivated and removed
from the rq, avoiding this problem.

But when the sleeping-owner-enqueuing feature is present, the
blocked waiters are re-added to the runqueue when the lock
owner wakes, causing the holdout detection to continue to wait.

So to avoid this, check sched_proxy_exec() && t->is_blocked in
rcu_tasks_is_holdout() so proxy-blocked tasks are recognized as
having reached a voluntary-sleep quiescent state.

Additionally, since we aren't taking locks, use READ/WRITE_ONCE()
when accessing p->is_blocked.

Since try_to_block_task() also sets ->is_blocked for tasks that
DELAY_DEQUEUE leaves on the runqueue, the new check also treats
->se.sched_delayed tasks as quiescent when proxy execution is
enabled. rcu_tasks_is_holdout() previously kept those as
holdouts only to be conservative. But they have voluntarily
blocked too, so this only affects grace-period timing.

Reported-by: Yu-Che Cheng <giver@google.com>
Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Thomas Gleixner <tglx@linutronix.de>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: Suleiman Souhlal <suleiman@google.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Metin Kaya <Metin.Kaya@arm.com>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Zimuzo Ezeozue <zezeozue@google.com>
Cc: Waiman Long <longman@redhat.com>
Cc: Boqun Feng <boqun.feng@gmail.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Joel Fernandes <joelagnelf@nvidia.com>
Cc: Qais Yousef <qyousef@layalina.io>
Cc: Xuewen Yan <xuewen.yan94@gmail.com>
Cc: kuyo chang <kuyo.chang@mediatek.com>
Cc: hupu <hupu.gm@gmail.com>
Cc: Zhan Xusheng <zhanxusheng@xiaomi.com>
Cc: zhidao su (Xiaomi) <soolaugust@gmail.com>
Cc: Hui Su <sh_def@163.com>
Cc: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Cc: kernel-team@android.com
---
 kernel/rcu/tasks.h  | 45 ++++++++++++++++++++++++++++++---------------
 kernel/sched/core.c |  4 ++--
 2 files changed, 32 insertions(+), 17 deletions(-)

diff --git a/kernel/rcu/tasks.h b/kernel/rcu/tasks.h
index 743f777b4c18f..e8fb33f853012 100644
--- a/kernel/rcu/tasks.h
+++ b/kernel/rcu/tasks.h
@@ -920,8 +920,9 @@ static void rcu_tasks_wait_gp(struct rcu_tasks *rtp)
 //
 // rcu_tasks_pregp_step():
 //	Invokes synchronize_rcu() in order to wait for all in-flight
-//	t->on_rq and t->nvcsw transitions to complete.	This works because
-//	all such transitions are carried out with interrupts disabled.
+//	t->on_rq, t->is_blocked, and t->nvcsw transitions to complete.
+//	This works because all such transitions are carried out with
+//	interrupts disabled.
 // rcu_tasks_pertask(), invoked on every non-idle task:
 //	For every runnable non-idle task other than the current one, use
 //	get_task_struct() to pin down that task, snapshot that task's
@@ -940,10 +941,10 @@ static void rcu_tasks_wait_gp(struct rcu_tasks *rtp)
 //	corresponding task is removed from the holdout list.
 // rcu_tasks_postgp():
 //	Invokes synchronize_rcu() in order to ensure that all prior
-//	t->on_rq and t->nvcsw transitions are seen by all CPUs and tasks
-//	to have happened before the end of this RCU Tasks grace period.
-//	Again, this works because all such transitions are carried out
-//	with interrupts disabled.
+//	t->on_rq, t->is_blocked, and t->nvcsw transitions are seen by all
+//	CPUs and tasks to have happened before the end of this RCU Tasks
+//	grace period.  Again, this works because all such transitions are
+//	carried out with interrupts disabled.
 //
 // For each exiting task, the exit_tasks_rcu_start() and
 // exit_tasks_rcu_finish() functions add and remove, respectively, the
@@ -961,9 +962,9 @@ static void rcu_tasks_wait_gp(struct rcu_tasks *rtp)
 static void rcu_tasks_pregp_step(struct list_head *hop)
 {
 	/*
-	 * Wait for all pre-existing t->on_rq and t->nvcsw transitions
-	 * to complete.  Invoking synchronize_rcu() suffices because all
-	 * these transitions occur with interrupts disabled.  Without this
+	 * Wait for all pre-existing t->on_rq, t->is_blocked, and t->nvcsw
+	 * transitions to complete.  Invoking synchronize_rcu() suffices because
+	 * all these transitions occur with interrupts disabled.  Without this
 	 * synchronize_rcu(), a read-side critical section that started
 	 * before the grace period might be incorrectly seen as having
 	 * started after the grace period.
@@ -991,8 +992,22 @@ static bool rcu_tasks_is_holdout(struct task_struct *t)
 	 * traditional blocked state or get woken up without outside
 	 * dependencies), not considering it such should only affect timing.
 	 *
-	 * Be conservative for now and not include it.
+	 * So if proxy execution is not enabled, be conservative for now
+	 * and not include it.
+	 *
+	 * If proxy execution is enabled, lock blocked tasks may remain on
+	 * the runqueue, which could confuse this logic, making it seem to
+	 * be a holdout. So use is_blocked to detect this case.
+	 *
+	 * However, is_blocked also is set for DELAY_DEQUEUE, so with proxy
+	 * execution we *do* consider sched_delayed tasks to be quiescent
+	 *
+	 * In both cases, the is_blocked task voluntarily slept and has not
+	 * run since, so it cannot be within an RCU-tasks read-side critical
+	 * section.
 	 */
+	if (sched_proxy_exec() && READ_ONCE(t->is_blocked))
+		return false;
 
 	/*
 	 * Idle tasks (or idle injection) within the idle loop are RCU-tasks
@@ -1137,13 +1152,13 @@ static void check_all_holdout_tasks(struct list_head *hop,
 static void rcu_tasks_postgp(struct rcu_tasks *rtp)
 {
 	/*
-	 * Because ->on_rq and ->nvcsw are not guaranteed to have a full
-	 * memory barriers prior to them in the schedule() path, memory
+	 * Because ->on_rq, ->is_blocked, and ->nvcsw are not guaranteed to have
+	 * full memory barriers prior to them in the schedule() path, memory
 	 * reordering on other CPUs could cause their RCU-tasks read-side
 	 * critical sections to extend past the end of the grace period.
-	 * However, because these ->nvcsw updates are carried out with
-	 * interrupts disabled, we can use synchronize_rcu() to force the
-	 * needed ordering on all such CPUs.
+	 * However, because these ->on_rq, ->is_blocked, and ->nvcsw updates
+	 * are carried out with interrupts disabled, we can use
+	 * synchronize_rcu() to force the needed ordering on all such CPUs.
 	 *
 	 * This synchronize_rcu() also confines all ->rcu_tasks_holdout
 	 * accesses to be within the grace period, avoiding the need for
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index e324ff189fc00..02b20614308b0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3846,7 +3846,7 @@ static inline void unblock_task(struct task_struct *p)
 		atomic_dec(&cpu_rq(p->iowait_cpu)->nr_iowait);
 	}
 
-	p->is_blocked = 0;
+	WRITE_ONCE(p->is_blocked, 0);
 }
 
 /*
@@ -6900,7 +6900,7 @@ static bool try_to_block_task(struct rq *rq, struct task_struct *p,
 		return false;
 	}
 
-	p->is_blocked = 1;
+	WRITE_ONCE(p->is_blocked, 1);
 
 	if (p->in_iowait) {
 		p->iowait_cpu = cpu_of(rq);
-- 
2.56.1.911.g883d8bcb20-goog

