Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375957;
	b=bU4yml6EPaI0IN+BHqctwnrJ7UQt9JZI7BQ7vyWGCyHwcC0CHM6bTgf2DH37BcRUIUYk
	 m3vHPggyCk09uBS0dQ8we7uj1XLco7FOYSaLfJZ2PolejVo4s9ydA95GicPL2mOiypvTz
	 nALvPBum6EPqi2u59fHYuxb5nKnzO9r0bXpnNYtgVUUOhORGqeiakKJoy/Rg6hcVkC1jg
	 4ef+TeqCk89eqbsqYZiYxfiqch1+pt02s68I6/xJsoCckGMcOazc3K2Cb6Vxom2n17uaJ
	 3m5ISrZUb8+dIs9Quzu6BN91NvqVZpGL/VFLww5uYggQ2fojmJqKmqNLWvpO51Bfn0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375957;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=iMFHPui6OaWHWWi4I6t7BlAeqT4sJyc3fKXaSGiO9ak=;
	b=x/J3Eu4oy5X7YzMPeEs/FwSFclVG3RpsYHS47Rb/lJXdcw3daGfe0ZQIZZTYpzOzUsuo
	 55Q6Ey1hNl7wEkTQzofhoR51OVzE+4qeXH+gF+3KObWlEvF0KlO6jruBORIEdPMAmW8zQ
	 yMWtzh5n5GRUZeVO6faWvWgevoo+74FLlQzPaj6Ul1hUaFow3glWNoZSZwLrAbJEPR1Vs
	 yh7H/C7+rZHawXdKsfUSt7vkhKwejvzQOBYK+2oF/J5Gj/Z/3eoKRR0FqV0NsfJR9Mo2v
	 fL7b7b7ZbkHa68CsnsTUNEDphuU+taMrfAf7QsyuPmyDgnasu0nkDbB5bCUFRPMQPcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pEAbh1LW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3rJHQhUg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ED1E8606A322;
	Fri,  4 Dec 2026 09:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pEAbh1LW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=3rJHQhUg
Date: Fri, 04 Dec 2026 08:59:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796374749;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=iMFHPui6OaWHWWi4I6t7BlAeqT4sJyc3fKXaSGiO9ak=;
	b=pEAbh1LW1smBWneQm/T0DYiZWNNJC80rb3izbY5GCVtE5l4ZBDb2g8fs3us7sexLLDipao
	tG6UPzFs5M6RLDr2VmdAb6wUWIGUf3xATi0o0NdCYo2cEJxSDtpePF0yWUIAs2KXLnIgwd
	kFi0ZwBARaI6h0uH4D+p1X7UG3BXzJ+oLaNfgp5Zcsa+wU8M8Ix0xfCuMVbH349yeRDA8a
	BR7Svkj6u4Eyq+zzqzhEh/R2AfOUyV+myiM22xal0cHv/BVtremeKPfmhUMIW32sNc5aS2
	sdeC1/Vqhp06EU02EYrJ9+WnhHHYMZcNwmtGK67K2rn5JLFIluYdpcJ8qEq47A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796374749;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=iMFHPui6OaWHWWi4I6t7BlAeqT4sJyc3fKXaSGiO9ak=;
	b=3rJHQhUg0InraMugYtGjKeto1M6udraZyIbG+jQw3xMj+NUS79ohp6fQizsIbbIoNVkw4r
	YOIIvuo+LPOThoCQ==
From: "tip-bot2 for Peter Zijlstra (Intel)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/urgent] sched/core: Fix race between
 set_cpus_allowed_ptr() and CPU hot-plug
Cc: syzbot+6835d5c11145e4f77057@syzkaller.appspotmail.com,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179637474298.2082270.12599021593852340696.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     95266806273dfc1aa0833a8cf716442746cdc954
Gitweb:        https://git.kernel.org/tip/95266806273dfc1aa0833a8cf716442746c=
dc954
Author:        Peter Zijlstra (Intel) <peterz@infradead.org>
AuthorDate:    Thu, 03 Dec 2026 15:46:08 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:39:34 +01:00

sched/core: Fix race between set_cpus_allowed_ptr() and CPU hot-plug

Sebastian decoded a syzbot report that can reliably trigger
affine_move_task()'s WARN_ON_ONCE(!pending):

 "After the affinity of an IRQ has been changed, the
  IRQ-core sets IRQTF_AFFINITY and wakes the relevant
  interrupt threads which need to adjust their affinity mask.
  The thread will then invoke set_cpus_allowed_ptr() to update
  the mask. Based on the new mask a CPU is chosen on which the
  thread should run.

  It is verified that this CPU is online however there is no
  guarantee that this CPU remains online while
  affine_move_task() is moving _this_ task. Since the current
  task requests the migration the stopper/
  migration_cpu_stop() is involved at which point the task
  pauses for a while. If the CPU goes offline (or is no longer
  cpu_online_mask) then __migrate_task() (due to
  is_cpu_allowed() reject) will return the rq of the CPU on
  which the task is currently running (which does not match
  it's task_struct::cpus_mask).

  The aftermath: The IRQ-thread's CPU and task's cpus_mask
  do not match. A migrate_disable()-> schedule() will change
  task_struct::cpus_ptr ensuring that the following
  migrate_enable() will update the task to the requested
  affinity mask. At this point, affine_move_task() expects
  task_struct::migration_pending set but it is NULL because
  noone requested an affinity change while the task was in
  migrate-disable section.

  There are a few spots where set_cpus_allowed_ptr() does
  not use cpus_read_lock(). In the IRQ thread case, there will
  be an update following if the CPU goes offline so it is not
  really needed to block CPU hotplug during the update."

That is:

  CPU-A					CPU-B
  irq_thread()
    irq_thread_check_affinity()
      set_cpus_allowed_ptr(B)
        __set_cpus_allowed_ptr_locked()
	  affine_move_task()
	    stop_one_cpu_nowait(..., migration_cpu_stop);

					<cpu-hot-unplug> // bye-bye!

  </switch-to: stopper-thread>
    migration_cpu_stop()
      __migrate_task()
        is_cpu_allowed() // false! XXX case
	complete()

 </switch-to: irq_thread>
   // now running with cpus_mask =3D B, on CPU-A
   migrate_disable()

   schedule()
     migrate_disable_switch()

					<cpu-hot-plug> // we're back!

   migrate_enable()
     __set_cpus_allowed_ptr_locked()
       dest_cpu =3D cpumask_any_and_distribute(, &p->cpus_mask); // B
       affine_move_task()
         if (cpumask_test_cpu(task_cpu(), &p->cpus_mask)) // false!
	 if (!(flags & SCA_MIGRATE_ENABLE)) // false; this is in fact migrate_enable
	 WARN_ON_ONCE(!pending) // BOOM!

Cure this by making migration_cpu_stop() call select_fallback_rq() in
case of !is_cpu_allowed() and force the cpumask to something possible.
This avoids getting into the situation where we run on a CPU outside of
our allowed mask.

Since the return value of select_fallback_rq() must, per construction,
be is_cpu_allowed(), there is no point in checking that again, so remove
the __migrate_task() helper and directly call move_queued_task().

Reported-by: syzbot+6835d5c11145e4f77057@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a9919ac.94649fcc.25487e.0005.GAE@google.=
com/
Debugged-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Fixes: af449901b84c9 ("sched: Add migrate_disable()")
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: linux-kernel@vger.kernel.org
---
 kernel/sched/core.c | 43 ++++++++++---------------------------------
 1 file changed, 10 insertions(+), 33 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index e089ccc..54df37f 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2655,27 +2655,7 @@ struct set_affinity_pending {
 	struct migration_arg	arg;
 };
=20
-/*
- * Move (not current) task off this CPU, onto the destination CPU. We're doi=
ng
- * this because either it can't run here any more (set_cpus_allowed()
- * away from this CPU, or CPU going down), or because we're
- * attempting to rebalance this task on exec (sched_exec).
- *
- * So we race with normal scheduler movements, but that's OK, as long
- * as the task is no longer on this CPU.
- */
-static struct rq *__migrate_task(struct rq *rq, struct rq_flags *rf,
-				 struct task_struct *p, int dest_cpu)
-	__must_hold(__rq_lockp(rq))
-{
-	/* Affinity changed (again). */
-	if (!is_cpu_allowed(p, dest_cpu))
-		return rq;
-
-	rq =3D move_queued_task(rq, rf, p, dest_cpu);
-
-	return rq;
-}
+static int __select_fallback_rq(int cpu, struct task_struct *p);
=20
 /*
  * migration_cpu_stop - this will be executed by a high-prio stopper thread
@@ -2698,7 +2678,7 @@ static int migration_cpu_stop(void *data)
 	local_irq_save(rf.flags);
 	/*
 	 * We need to explicitly wake pending tasks before running
-	 * __migrate_task() such that we will not miss enforcing cpus_ptr
+	 * move_queued_task() such that we will not miss enforcing cpus_ptr
 	 * during wakeups, see set_cpus_allowed_ptr()'s TASK_WAKING test.
 	 */
 	flush_smp_call_function_queue();
@@ -2736,19 +2716,16 @@ static int migration_cpu_stop(void *data)
 		}
=20
 		if (task_on_rq_queued(p)) {
+			int cpu =3D arg->dest_cpu;
+
+			if (!is_cpu_allowed(p, cpu))
+				cpu =3D __select_fallback_rq(rq->cpu, p);
+
 			update_rq_clock(rq);
-			rq =3D __migrate_task(rq, &rf, p, arg->dest_cpu);
+			rq =3D move_queued_task(rq, &rf, p, cpu);
 		} else {
 			p->wake_cpu =3D arg->dest_cpu;
 		}
-
-		/*
-		 * XXX __migrate_task() can fail, at which point we might end
-		 * up running on a dodgy CPU, AFAICT this can only happen
-		 * during CPU hotplug, at which point we'll get pushed out
-		 * anyway, so it's probably not a big deal.
-		 */
-
 	} else if (pending) {
 		/*
 		 * This happens when we get migrated between migrate_enable()'s
@@ -8480,7 +8457,7 @@ static int __balance_push_cpu_stop(void *arg)
 		rq_lock(rq, &rf);
 		update_rq_clock(rq);
 		if (task_rq(p) =3D=3D rq && task_on_rq_queued(p))
-			rq =3D __migrate_task(rq, &rf, p, cpu);
+			rq =3D move_queued_task(rq, &rf, p, cpu);
 		rq_unlock(rq, &rf);
 	}
=20
@@ -11392,7 +11369,7 @@ static int sched_non_preferred_cpu_push_stop(void *ar=
g)
=20
 		if (task_rq(p) =3D=3D rq && task_on_rq_queued(p) &&
 		    !is_migration_disabled(p)) {
-			struct rq *dest_rq =3D __migrate_task(rq, &rf, p, cpu);
+			struct rq *dest_rq =3D move_queued_task(rq, &rf, p, cpu);
=20
 			if (rq !=3D dest_rq)
 				schedstat_inc(p->stats.nr_migrations_cpu_non_preferred);
