Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628315;
	b=BvblfTrQ33lQnTKBQMb2ERr/WdDtGB4py/x5nwHMPN+g6YdkmeQ6ZMcyMwfZaY+sFZxX
	 AnUJOF9YhyMpSSk5AvJAVabj7LKOAyJcSkBk+eUBg1B8Li1T5kzGZlxh1u8z0bi2/ypXj
	 jamUC8IqrDuAbE9VMNwO2XGXHYS8ohX097A3VXX3Rjooi9GOQr5W7b2i44tPVFkvfqJK0
	 smj1Mgg1IlXvmKZAbBDWi+op5y/0LT7p59V+Bg2LvZvIOELvgrZl+ONZd4n07cSg4FqoR
	 8f97HwmynVqewvU0BbssLn9nXSlt7u5snmmOf5l/t13R9lwHMsOGkv7eSG2Y/3bMOKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628315;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9WOBYA+5WcAux0UfxhfC++1rIyQWw927nrfhRBJ0JnE=;
	b=e9wa2o5palQIcU1CSYt7Tf6SqPK13AMCWKQt/cay2fcn+MaGlSVOGDp8KgqxaHKceHzK
	 C4wHFBbYeCqUbVMW/u5Gs4JhTATshCL/Mf52KR5E9FKcIFzuPKnC400SSw0aD3UQYo6XZ
	 t0AGFSqZ+d9FCQ0/pUl+jFpRtS2zL7cbtxV3HR4XPWskYbbVljyiF7OOhnyXav6asNnye
	 L+La5gOsPkFdVXhRJ+xvCtFm4wVoiWzDLJhjZBtaYJbCeRtpNrbmm2ilUFBfB87qJj1Jk
	 O0rWhUTUfAB5N8dA4h/wBheU6rV9Bwxn0N0ZvKTS5lQpGILNGRcwn6L14t3hC24Jr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="S/4kvmZo";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAFA606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAFA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=S/4kvmZo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=9WOBYA+5WcAux0UfxhfC++1rIyQWw927nrfhRBJ0JnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S/4kvmZotVdRFt17TixzdGLu80Km0sCa3eVQY2oy0y616vW1IqhG0vw3HpzVVsVTB
	 rMg80pIkuTLxYY2bCEDmEH4NLUgVK6iUXiGNWstnIAVwfbQHMN+y1NwQqxFqI8NAYP
	 6X+1a/OXAION3cmpCX7EQhh3riSmOGKqDBlvGXE2Wfx+0ew6LwxlnuC5DnWmFOf2w8
	 /HfPzIYmh2PlhUUgxeHN4+m7AGKAIGVU+KA7hVcvIA4Ne2tqZDMiXNeGCcbkoARrEc
	 HvTse8Ou2XcjfQXV9t4RfWcyhvsjjWAwaMDPIvtoQja7t5ZtPMTuxUHlm+ZpHvHzf8
	 M7Doqaw5nLXkg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF2t8rzj7P;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 03/14] sched/deadline: Count the bandwidth a boosted task is given
Date: Fri, 18 Dec 2026 16:11:40 -0500
Message-ID: <d5e523ee463a6a84b2c5eb5066bb8e8b28dc0c0c.1797623146.git.mathieu.desnoyers@efficios.com>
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

sched_setattr(SCHED_DEADLINE) on a sleeping task that priority
inheritance boosted into the class leaves the new bandwidth out of
this_bw. switched_to_dl() does not run, since the task is in the class
already. sched_dl_overflow() changes this_bw only for a task of the
deadline policy. When the task wakes up, __add_running_bw() warns:

	WARN_ON_ONCE(dl_rq->running_bw > dl_rq->this_bw);

When the task leaves the runqueue, this_bw would stay short by that
bandwidth, and skew GRUB reclaiming on that CPU.

Fix this by changing this_bw in __setparam_dl(), which every task that
gains deadline parameters goes through. If no runqueue counts the
bandwidth of the task, dl_change_utilization() now adds the new one. It
now also runs when the bandwidth does not change. It then returns early,
so that a sleeping task keeps its running_bw and its inactive timer.

A sugov kthread given a reservation of its own now has its bandwidth
counted in this_bw. It reaches dl_change_utilization(), so this patch
removes the WARN_ON_ONCE() for SCHED_FLAG_SUGOV there.
sched_dl_overflow() returned early for an unchanged bandwidth, even if
no root domain counts it. That is the case for such a kthread, and for a
task that a rebuild left out. sched_dl_overflow() now admits such a
bandwidth as new. Without room, that fails with EBUSY. The Sashiko AI
review of an earlier version of this patch, in the deadline series,
found this early return.

A reproducer shows the warning, and this_bw unchanged by the change.
With this patch, this_bw takes the new bandwidth, and nothing warns.

Fixes: 8fd27231c330 ("sched/deadline: Track the "total rq utilization" too")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Reviewed-by: Juri Lelli <juri.lelli@redhat.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 53 ++++++++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 403be8009f17..5a66739b6bcf 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -966,22 +966,37 @@ void cancel_inactive_timer(struct sched_dl_entity *dl_se)
 	cancel_dl_timer(dl_se, &dl_se->inactive_timer);
 }
 
+/*
+ * Make the runqueue of a sleeping task count @new_bw as the bandwidth of
+ * the task. Do nothing for a queued task. The dequeue and the enqueue
+ * around the change of its parameters update this_bw.
+ */
 static void dl_change_utilization(struct task_struct *p, u64 new_bw)
 {
-	WARN_ON_ONCE(p->dl.flags & SCHED_FLAG_SUGOV);
+	struct sched_dl_entity *dl_se = &p->dl;
+	struct rq *rq = task_rq(p);
 
 	if (task_on_rq_queued(p))
 		return;
 
 	/*
-	 * The task is waking up on another CPU, and no runqueue counts its
-	 * bandwidth. The enqueue adds it, with the new parameters that
-	 * __setparam_dl() sets right after this.
+	 * No runqueue counts the bandwidth of the task. Add the new one to
+	 * this runqueue, so that add_rq_bw() adds nothing later. This holds
+	 * for a task that enters the class asleep, for a special entity given
+	 * a reservation of its own, and for a task waking up on another CPU:
+	 * task_cpu() already points at the CPU it wakes on.
 	 */
-	if (!p->dl.dl_bw_oncpu)
+	if (!dl_se->dl_bw_oncpu) {
+		__add_rq_bw(new_bw, &rq->dl);
+		dl_se->dl_bw_oncpu = 1;
+		return;
+	}
+
+	/* Same bandwidth: leave running_bw and the inactive timer alone. */
+	if (new_bw == dl_se->dl_bw)
 		return;
 
-	dl_rq_change_utilization(task_rq(p), &p->dl, new_bw);
+	dl_rq_change_utilization(rq, dl_se, new_bw);
 }
 
 static inline u64 dl_next_period(struct sched_dl_entity *dl_se);
@@ -5706,10 +5721,6 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	if (attr->sched_flags & SCHED_FLAG_SUGOV)
 		return 0;
 
-	/* !deadline task may carry old deadline bandwidth */
-	if (new_bw == p->dl.dl_bw && task_has_dl_policy(p))
-		return 0;
-
 	/*
 	 * counted tells that @p is a deadline task now, and that the root
 	 * domain of the CPU recorded with it counts its bandwidth. If so, the
@@ -5722,6 +5733,16 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 	 */
 	counted = task_has_dl_policy(p) && p->dl.dl_bw_cpu >= 0 &&
 		  p->dl.dl_bw_gen == dl_bw_gen;
+
+	/*
+	 * !deadline task may carry old deadline bandwidth. The same
+	 * bandwidth needs no admission if it is counted. If it is not, admit
+	 * it as new below. A special entity given a reservation of its own
+	 * has no bandwidth counted, nor has a task that a rebuild left out.
+	 */
+	if (new_bw == p->dl.dl_bw && counted)
+		return 0;
+
 	cpu = admit_cpu < nr_cpu_ids ? admit_cpu : dl_task_admit_cpu(p);
 	dl_b = dl_bw_of(cpu);
 
@@ -5779,7 +5800,6 @@ int sched_dl_overflow(struct task_struct *p, int policy,
 		if (counted)
 			__dl_sub(dl_b, p->dl.dl_bw, cpus);
 		__dl_add(dl_b, new_bw, cpus);
-		dl_change_utilization(p, new_bw);
 		err = 0;
 	} else if (!dl_policy(policy) && task_has_dl_policy(p)) {
 		/*
@@ -6207,6 +6227,17 @@ void __setparam_dl(struct task_struct *p, const struct sched_attr *attr)
 	    period != dl_se->dl_period)
 		dl_se->dl_new_params = 1;
 
+	/*
+	 * Change the bandwidth that the runqueue counts here, with the
+	 * parameters. A task that priority inheritance boosted into the
+	 * class is in it already, so switched_to_dl() does not run for it.
+	 *
+	 * A special entity has no bandwidth on a runqueue. Test the flags
+	 * of the request, since those of the entity are still the old ones.
+	 */
+	if (!(attr->sched_flags & SCHED_FLAG_SUGOV))
+		dl_change_utilization(p, to_ratio(period, attr->sched_runtime));
+
 	held = dl_se_holds_bw(dl_se);
 	dl_se->dl_runtime = attr->sched_runtime;
 	dl_se->dl_deadline = attr->sched_deadline;
-- 
2.47.3

