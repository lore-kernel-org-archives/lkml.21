Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464752;
	b=pKlpmGv4M5Z2zxnq44JupFrxbN+WITnrCn0iOVGiYU/XAkKiAjRNLM9mAy15bobI1Ymp
	 3w0T5OFPkr6HNmX3cUJdkStNwzqwxXt1CJhIL6ow4ai2kR4VcjwMis4sw7oPSz3u7dKK8
	 wI9CYEAukctq6KFH0nXjSgmHw0rMxTHQQfo+b4nYUXgKcXPtpO/TF0hQlVDDdg5bjwgeb
	 nU5/cRqhhV8ZMMawpUgTFWZV5l+NjXAVBbQj5NQNHafSCdnITOwqdRq3ds/j+6gp+Uh8L
	 IVUBBSvcph63O++w+rBf0mVzzmNqr7m3FQrdufff1O6d7+taZA5+cc00c7qyeRf3Nqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464752;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=nPtnwNttv1lQbj0fpWuWM7sfCND5XoCy4Tv8DqWihRk=;
	b=qwDJnADxXWlUDIyRvutHUgLJeJE0MHiW1AHXuKkT8bgS43BofPouhArOvgp6ceVy1+zg
	 /fhGHWVDwU3MgrU7Ff4/KGIujKY6fJONQEE2qI/l8vYA58DpU9wi/yeXQwqMvXVBIrdNN
	 K04wBnfH5K1MKDrKxpuSPHmGjCENMuFPDrpnyaKUznZM77ZUWgGtmXe4NY4UM2I3xdJ3J
	 woK1l0wDUokazRk21pxKB7AZwzhrnlhf5By1F+DIO1qjPGGivVz0SBkF1VNun9+7r5Zee
	 XdGkD3Gw+J00rrm8D7amTTH3/ohpwLCyZb/u7eM+fbziPtLG3ezG4e/0mfPr2L3bfkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GeqmBeKm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K999LYFZ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3C8606A322;
	Sat,  5 Dec 2026 09:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=GeqmBeKm;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=K999LYFZ
Date: Sat, 05 Dec 2026 09:59:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796464744;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=nPtnwNttv1lQbj0fpWuWM7sfCND5XoCy4Tv8DqWihRk=;
	b=GeqmBeKmIBkUdfU6Lrn5082BDnJ51W6eSYEJWezmVCj/9b+2w6SfLPJ8e6ZiBCl5B/HSr/
	NRGLahj1Fi2DBPbqGdZjDy1cMCkVJFAdMbYiCY6NlH1vwUkUpqjG/TVyO7/LI0fx47oU0G
	5SPdPOghBywEzs1eKWbmInFQVBygk8Wvu1RiRu3inxGsLLXYsl5FJ828hzbbiD2V+B+frx
	0L+YqhSmwFC+j7XTRNpoiNq1XgDBByZRCI0hiXN1brxx7uecQ11vIBngHZHBXtZEqdSWee
	x6b1JtzKq+ZQYHx3af7BIDFGH9eSx+74hMkEMMOuavfESpLFmZuSVlBrIFrPDg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796464744;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=nPtnwNttv1lQbj0fpWuWM7sfCND5XoCy4Tv8DqWihRk=;
	b=K999LYFZo+YBdWoAh6K4lin4Rd2nG2W+UOFMmTWX80COhd3rbxxslmY2PsleMfb4DJyP2f
	VTaTC5FqI6krkIBQ==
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
Message-ID: <179646474218.2286038.8827776550214463134.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     c1fd8d5070db39f6c222ca2c06235313fc972c55
Gitweb:        https://git.kernel.org/tip/c1fd8d5070db39f6c222ca2c06235313fc9=
72c55
Author:        Peter Zijlstra (Intel) <peterz@infradead.org>
AuthorDate:    Thu, 03 Dec 2026 15:46:08 +01:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Sat, 05 Dec 2026 10:56:32 +01:00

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
 kernel/sched/core.c | 49 +++++++++++---------------------------------
 1 file changed, 13 insertions(+), 36 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index e089ccc..514c4b5 100644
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
@@ -3364,9 +3341,9 @@ void force_compatible_cpus_allowed_ptr(struct task_stru=
ct *p)
 	alloc_cpumask_var(&new_mask, GFP_KERNEL);
=20
 	/*
-	 * __migrate_task() can fail silently in the face of concurrent
-	 * offlining of the chosen destination CPU, so take the hotplug
-	 * lock to ensure that the migration succeeds.
+	 * migration_cpu_stop() can silently choose a different CPU in the face
+	 * of concurrent offlining of the chosen destination CPU, so take the
+	 * hotplug lock to ensure that the migration succeeds.
 	 */
 	cpus_read_lock();
 	if (!cpumask_available(new_mask))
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
