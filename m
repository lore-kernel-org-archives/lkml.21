Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835039;
	b=1bE1MtxzWVk1orNGSIsK7UG0yNoN8WwEWexnA3cTwNaW1NxE88kixloeVzzTLrX2dhj+
	 dfe/3r0sJFwuKEoxm3rPAiso5wYeYsnMVG3BMFB9coazsTCHq55gS/+UabT0nuKcWyu+m
	 viozsMEpT1jnRoiipGqGOB5Ve9j4MitSmZaTEF/g0+aLsN4CDg60CjrGUqoy3UtDP4NJs
	 QYGHyG0B6NX5kVbSR3onmlA9jurhf1N7Ttt68JQzT9EpXm1jSw37DkDD+k2Mz2teIYPe3
	 cLn/nR1rykiv5bm2RBGjX+VdRMSG7n+z4VBMT27qn50mBiV9XTAOtTQwLXUYahJRVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
	b=wxFvgYqf5JpssKPmLe/rpNwQip6rkik3C+4lupO1sOtp8mvI67IDUR9ixpq5bWjKNtJt
	 9rOda+oLDCKO2IfsamI96/sx78Aa88rB2crr7o4UU19j9FqeC3ytNFap4NLBjLiDgNWP8
	 PNbnumu1b6VgEkkZxD07+CCbaxrw9YeV4tjwt+WksywFBJUtj7dC1RSvABlx+2kqD1F+T
	 7qHW8a+yT6pw/MvxmW5Hp3lPvqz+A7icBDOBlTralQz7IP+z2a3UsfJd2bCFzE4GOMeIz
	 wbJN6ESu2xPJczhNIZp7lytN0z1Jq+NWywLUc3d6eUUU28O++wbJoK0Hsl9IruHig3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lajeR0oj;
	arc=none smtp.remote-ip=209.85.221.71
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com [209.85.221.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F02760A3819
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F02760A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lajeR0oj
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e0ef019a4so717020f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835036; x=1797439836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
        b=lajeR0oj8VDL1GXoqiBKl0czHxswi1fQsFBMi+vIPL4H69X8JEWR8o8bc/uZgwWssA
         /g1IYPUdURNu1MRJs+WiYcE4FIUJSqaw5XUmU9eNCmzZ4vAJi0Sg33MzG/rS51P7q/Tw
         GqcEXHOJ0Am8QysrbZD94EOZXlHgORd2S3f3ZPqHzyhEr5MNi1Cd4tQ0VaL2XhiPRlu9
         BakTwO9zFS3H0vg0268u0Z8nSJSs+cXGZW6v9YK6mvynwAPpJ4J/1vNVwpD6vrQKO+Kb
         ORaExP6ep2u9JlepEcHT2yRv1FoujnepO7p/ubFzyPMNdiSUblrLYX9xPR5sXTy+Dpz3
         TwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835036; x=1797439836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q908HnowwdrneiEWZGJBGYnWoMasmeHTiQ+uF8cUJtU=;
        b=iDBlyP/rjI3TP9IXeucT9ONYXzjYVU2N3JINtP7mKPUEc5xH6n5S81Va8JJMP6F1fq
         9Mtos/lvL12w4K68gVT2DUhT8mREmtTP5wssOxzUZLjGvvXxiKmJHLX0pZYo/Aqb53yj
         2zEjQAKiSvZI49YhqbO7O1SCVwzRTukTCTbVAbpg8+BiorIsZ4jrekJdvigqsdIoJZQV
         TVaaQSCheSUB83aPKki6mpIia2NyzhZVAhJiExahWGjIxZ/WDNgt0Ur1i92HrTE6MfPZ
         B10urJHVLCOuC9PIuHlKkX10Q/9qdRL8tP+7mX7+lTu/JAV4V9sY8NXSBN7c2RGWRbP9
         1yRw==
X-Forwarded-Encrypted: i=1; AL+hErEqJySCy4GTheMBky0DpZd842NNIQk8DOG+hY7S6+sbFo3NXGl/kfYbN6Rhtc+Edz7M4ZqvL18JNzNmqCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzOGOC11QZ3TXIyaqK8C3jp4RQV5HF5COLBxzGRzTaYNz2xCqo
	wd3dk3+PxfSMCHDBefrya8Lx5uoeugpTrI/KgjHOVxwTJf6MIccpv5zdQTi148On1jSkNEinYhR
	FJrn/htNkqyh1Xg==
X-Received: from wrj5.prod.google.com ([2002:a5d:5a45:0:b0:4be:e4fb:cf53])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2012:b0:493:8847:841b with SMTP id ffacd0b85a97d-4e048b6f717mr5869715f8f.19.1796835036381;
 Wed, 09 Dec 2026 08:50:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:30 +0000
In-Reply-To: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209164840.1867875-1-jpiecuch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209164840.1867875-4-jpiecuch@google.com>
Subject: [RFC PATCH v2 3/5] sched_ext: Reenqueue IMMED tasks left behind by
 core-sched cookie matching
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

With core scheduling, the core-wide pick in pick_next_task() runs
pick_task() for every SMT sibling, which may call pick_task_scx() and
dispatch tasks on the siblings. This can happen even if a sibling has
higher class tasks runnable, through the ext dl_server. The dispatch runs
with SCX_RQ_IN_DISPATCH set, so rq_is_open() accepts a lone IMMED task
and rq_owned_post_enq() doesn't resched the CPU, and pick_task() returns
the IMMED task. Cookie matching can then pick another task for the CPU,
leaving the IMMED task on the local DSQ:

- If cookie matching picks another SCX task, scx_settle_pick() does
  nothing, as it only reenqueues IMMED tasks when next_class is above
  ext. The IMMED task waits until that task's slice runs out. This
  happens on the CPU doing the core-wide pick and on siblings.

- If a sibling gets its current task back, pick_next_task() skips
  resched_curr() for it. The sibling never goes through __schedule(), so
  scx_settle_pick() doesn't run at all. In the dl_server case,
  do_pick_task_scx() has also lowered the sibling's next_class to ext,
  so rq_is_open() accepts PREEMPT|IMMED insertions while the higher
  class task keeps running.

By the time scx_settle_pick() runs, the picked task is off the local DSQ
(except a running proxy owner, which reenq_local() parks), so an IMMED
task still on it can't run unless the CPU goes idle. Make
__scx_settle_pick() schedule a reenqueue whenever the CPU doesn't go idle
and either a higher class won or core scheduling is enabled, and let
rq_is_open() decide which tasks go back to the BPF scheduler when the
reenqueue runs. Gating the SCX-pick path on sched_core_enabled(rq) avoids
triggering a spurious irq_work self-IPI on non-core-sched SCX picks, where
dispatch_one() already queued a balance callback. A CPU going idle,
including forced idle, keeps its IMMED tasks as before. Pass the task
about to run to scx_settle_pick() to tell whether the CPU goes idle, as
rq->donor is still the previous task there without
CONFIG_SCHED_PROXY_EXEC.

When a sibling keeps curr, restore its next_class from its donor's class
if pick_task() lowered it, and call scx_settle_pick() for it, as
__schedule() would.

If a sibling's dispatch drops the rq lock, the core-wide pick restarts.
Without a core cookie or forced idle, the restart can then take the fast
path for an uncookied local pick and skip the sibling loop, which leaves
the siblings' state from the abandoned selection unsettled. Once the
siblings have been through pick_task(), finish the selection core-wide.

Fixes: 98d709cba319 ("sched_ext: Implement SCX_ENQ_IMMED")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-233340@kernel.org/
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c    | 21 +++++++++++++++-
 kernel/sched/ext/ext.c | 54 +++++++++++++++++++++++++++---------------
 kernel/sched/ext/ext.h | 14 +++++------
 3 files changed, 62 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 996ff48ffa36..a518697a8ac6 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -6376,6 +6376,13 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		}
 	}
 
+	/*
+	 * pick_task() on the siblings below can have side effects, e.g. a
+	 * sched_ext dispatch lowering next_class. If the selection restarts,
+	 * finish it core-wide, so that the siblings get settled.
+	 */
+	need_sync = true;
+
 	/*
 	 * For each thread: do the regular task pick and find the max prio task
 	 * amongst them.
@@ -6499,6 +6506,18 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 		if (rq_i->curr == rq_i->core_pick) {
 			rq_i->core_pick = NULL;
 			rq_i->core_dl_server = NULL;
+			/*
+			 * rq_i keeps running curr without going through
+			 * __schedule(). pick_task() may have lowered
+			 * rq_i->next_class, e.g. when sched_ext dispatched
+			 * through the ext dl_server, so restore it from the
+			 * donor's class and settle the pick as __schedule()
+			 * would.
+			 */
+			if (sched_class_above(rq_i->donor->sched_class,
+					      rq_i->next_class))
+				rq_i->next_class = rq_i->donor->sched_class;
+			scx_settle_pick(rq_i, rq_i->curr);
 			continue;
 		}
 
@@ -7308,7 +7327,7 @@ static void __sched notrace __schedule(int sched_mode)
 	clear_tsk_need_resched(prev);
 	clear_preempt_need_resched();
 keep_resched:
-	scx_settle_pick(rq);
+	scx_settle_pick(rq, next);
 	rq->last_seen_need_resched_ns = 0;
 
 	is_switch = prev != next;
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 52978ff5d4c8..035a351cef19 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2657,36 +2657,52 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 
 /**
  * __scx_settle_pick - Reenqueue IMMED tasks left behind by a pick
- * @rq: rq of the current CPU, locked
+ * @rq: rq of the current CPU or of an SMT sibling, locked
+ * @next: task @rq is about to run
  *
  * __schedule() calls this once the pick, including proxy resolution, is final.
- * If @rq->next_class is above SCX, IMMED tasks on @rq's local DSQ can't run.
- * With proxy execution, @rq->next_class is the donor's class. A higher class
- * can take the CPU without going through wakeup_preempt_scx():
+ * The core-wide pick in pick_next_task() also calls it for an SMT sibling that
+ * keeps running its current task.
  *
- * - DL replenishment and CFS or RT bandwidth unthrottling make tasks runnable
- *   without calling wakeup_preempt().
+ * The picked task is no longer on the local DSQ, so an IMMED task still queued
+ * there can't run before the next pick. This happens when:
  *
- * - When the ext dl_server picks an SCX task, @rq->next_class becomes ext even
- *   if RT tasks are queued. RT takes over once the server runs out of budget.
+ * - A higher class task wins without going through wakeup_preempt_scx(): after
+ *   DL replenishment, CFS or RT bandwidth unthrottling, ext dl_server budget
+ *   exhaustion, or a wakeup on a forced idle or proxy-idle CPU.
  *
- * - Under core scheduling, a forced idle pick resets @rq->next_class to idle
- *   while tasks stay on the local DSQ. A later wakeup goes through
- *   wakeup_preempt_idle().
+ * - Core scheduling's cookie matching picks another task instead of the IMMED
+ *   task that pick_task() chose.
  *
- * - While @rq is transiently idle for proxy resolution, a higher class wakeup
- *   also goes through wakeup_preempt_idle().
+ * Schedule a deferred reenqueue when a higher class wins or core scheduling is
+ * enabled. On a non-core-sched SCX pick, dispatch_one() already schedules the
+ * reenqueue via the balance callback when proxy execution is off, so skip it
+ * here to avoid a spurious irq_work self-IPI. The reenqueue runs on @rq's CPU
+ * once the picked task runs there. rq_is_open() is false then, and the IMMED
+ * tasks go back to the BPF scheduler. Under proxy execution, a running lock
+ * owner can still be on the local DSQ; reenq_local() parks it instead of
+ * reenqueueing it.
  *
- * Schedule a deferred reenqueue to catch these cases. It runs after the pick
- * completes. @rq->next_class is still above SCX then, so rq_is_open() is false
- * and the IMMED tasks go back to the BPF scheduler.
+ * If @rq goes idle (including forced idle and transient proxy-idle), do
+ * nothing. rq_is_open() is true then, so the IMMED task at the head of the
+ * local DSQ stays, and any tasks behind it already have a reenqueue scheduled.
+ * An SCX pick takes either the current task or the head of the local DSQ, so
+ * @rq only goes idle with IMMED tasks queued when it's forced idle or
+ * transiently idle for proxy resolution.
  */
-void __scx_settle_pick(struct rq *rq)
+void __scx_settle_pick(struct rq *rq, struct task_struct *next)
 {
 	lockdep_assert_rq_held(rq);
 
-	if (rq->scx.nr_immed &&
-	    sched_class_above(rq->next_class, &ext_sched_class))
+	/*
+	 * Test @next, not @rq->donor. Without CONFIG_SCHED_PROXY_EXEC,
+	 * @rq->donor is @rq->curr, which __schedule() updates after this call.
+	 */
+	if (!rq->scx.nr_immed || next == rq->idle)
+		return;
+
+	if (sched_class_above(rq->next_class, &ext_sched_class) ||
+	    sched_core_enabled(rq))
 		scx_schedule_reenq_local(rq, 0);
 }
 
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index 42c874991265..e1c21229ae18 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -26,7 +26,7 @@ void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
 void init_sched_ext_class(void);
 void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
-void __scx_settle_pick(struct rq *rq);
+void __scx_settle_pick(struct rq *rq, struct task_struct *next);
 
 static inline bool scx_allow_proxy_exec(const struct task_struct *p)
 {
@@ -43,14 +43,14 @@ static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify)
 }
 
 /*
- * Called by __schedule() once the pick, including proxy resolution, is final.
- * A pick which lands in a class above SCX can leave %SCX_ENQ_IMMED tasks behind
- * on the local DSQ.
+ * Called once the pick, including proxy resolution, is final: by __schedule(),
+ * and by the core-wide pick for an SMT sibling which keeps running its current
+ * task. The pick can leave %SCX_ENQ_IMMED tasks behind on the local DSQ.
  */
-static inline void scx_settle_pick(struct rq *rq)
+static inline void scx_settle_pick(struct rq *rq, struct task_struct *next)
 {
 	if (scx_enabled())
-		__scx_settle_pick(rq);
+		__scx_settle_pick(rq, next);
 }
 
 static inline u32 scx_cpuperf_target(s32 cpu)
@@ -92,7 +92,7 @@ static inline void scx_proxy_reenqueue_retry(struct rq *rq,
 					     struct task_struct *next) {}
 static inline void init_sched_ext_class(void) {}
 static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify) {}
-static inline void scx_settle_pick(struct rq *rq) {}
+static inline void scx_settle_pick(struct rq *rq, struct task_struct *next) {}
 
 #endif	/* CONFIG_SCHED_CLASS_EXT */
 
-- 
2.56.1.987.g2ec0ab4260-goog

