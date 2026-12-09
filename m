Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835036;
	b=GhWt6o/bwpLdi6uDiqq5r1h/hSVsKKWinaYlCFXLsSCrH7iZbFe3meSCtbhuOkb2oTIr
	 yE9KW21lRR7EJYkgtgzSTWdGkoovmJH1eoLeR5D5F6R5D35jfIxqboLGY+p76Abp5WH+i
	 SaR0GvKhDxOVMTVj2qrfVlpAbLfaAx2E9lriJm5Xpp3fzxqPcdX74OnD29j2PJG0tkN6u
	 XzFCXKsnPg3GsPsRoiRlAdf08NWsCBv8Qd4A0P265e+AeB9LQwc20TcPczgNtSOV41wd2
	 17SJoJR425hzJWm/dUPBvdyUKXX1XfHhErJzaode6Xnq7ep1E6sqsaVEsJ4RcmhKrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
	b=a37iiVrLcYkoKsliNdkMJjJldNQLMf/9/UKGlXgNyTpnCWAwv8D9j1jHMjbOzeslkvgm
	 hbRAa32pXEB2BpQ8/L2Fgn4wdTYl84gYZBtxvaHIqxDF5aUIAnqwq6Ex/khrjWnLTjlN0
	 Gg7LigvHPJ9TwrFXwar6OvlTnlpxe4BBS/k1Khxwmbze617uxn92nQVfXC2aOJ674IZrc
	 Y2L9Se9xlmg1FCVGL4JdtqS+8DjmXCP8zLCSy5cK4fCvlOszf1VczqmvJJhpl8poptZmx
	 uNymxv3HJBjmIGDPXuOvVOD3xStrD24YL4zsLjvykvADfQHvMr3hVlSKJzH9GWXbwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VJy5oXuw;
	arc=none smtp.remote-ip=209.85.221.72
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com [209.85.221.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD89606A6B0
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD89606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jpiecuch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VJy5oXuw
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4dddb4066baso35055f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835034; x=1797439834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
        b=VJy5oXuwpwvqbdHQ3OqNEbfEjee8SZBQVM4MgM50lOkUASKwoylc4KA9lIG+bgRQzr
         fzmaGVywbG2zIdSnBjKA0JfpHaL/Hig7BLqQpH3qptoHK9/BLctZ1gI1LuD+X82/uta+
         OhU5KmAAhj83ezeP+1Rh4ZK5pXp41lxssQubqjv5v4KdhGa+Ma++z31aSjm7FiZB4eCD
         J6FKK/RGXIVecGG13ufpfbjd3I+D01DxmlPQOGnOXZvjCmvFkKfEle3P/utTrlh0MIA0
         3KyudLZGVHdUQwSkRSPtsGyjaW1ETpSmpe3GaUyDteUODzpIOsJsLGxKcuu4fwW7E8+g
         C6IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835034; x=1797439834;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=luXwAK3rKg950c+i3j7BeY7zHUxUYqWEwBAl4wJyCg0=;
        b=Ga2uZYydtTNOspJEqeNKfmYpLZRsSaWXZJBADCqa0R6HP/aFk3C9ygrGI8xo0I5KuT
         +/Y1A5qQrqw8pFuwvsZl0ZXgbm2p1YdwNmSDrqHhMGot+NqNN/b5Ts81X7cBWQQB8hFp
         dFA7gTZJzVUp9PDJmV9jEjm5Ac15pA7vSvQKEqxv/gSMlrl7oSGfAzoujPVm2x9DBeDF
         UlLctYyZaajgROYMKxvraptiShoNjUk7Fj0uQjEoaUVFNer3yTTYDIEDYERhcqU8GCOL
         1wtRDEhE/HzDXLadZNJ7gTdtnqvXWcjpfdQzIOUQDzOOjdxs2EAcntsJZv5GvNQzR9UM
         xSiQ==
X-Forwarded-Encrypted: i=1; AL+hErGcDcSRFUy1eD2JwC//O8Y9f2D1aq4CN+LSvLvdl/tYfzyq/uwCFBMEITJbiQ9iCRsKQ0sTtyUQGeDHLQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVr36FCqRYQNX/62BM1aTMgmmwCvzD1xeAKPLeOeBeK6Qhj9ON
	BLJ81wzXoQ/q8nFrWhj235uukwxMiUW4/RW9YL3CcPoYbXtgliSBVCfB+X9wC3a9CteHfhUYbAH
	28nJ2Z0n2ynOgnw==
X-Received: from wrbgl17-n1.prod.google.com ([2002:a05:6000:2991:10b0:49e:1f29:9f51])
 (user=jpiecuch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:2b11:b0:49b:b94c:e8e8 with SMTP id ffacd0b85a97d-4e1b930b3d2mr71509f8f.8.1796835033856;
 Wed, 09 Dec 2026 08:50:33 -0800 (PST)
Date: Wed,  9 Dec 2026 16:50:28 +0000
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
Message-ID: <20261209164840.1867875-2-jpiecuch@google.com>
Subject: [RFC PATCH v2 1/5] sched_ext: Reenqueue IMMED tasks when a higher
 class wins the pick
From: Kuba Piecuch <jpiecuch@google.com>
To: Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>
Cc: Kuba Piecuch <jpiecuch@google.com>, Peter Zijlstra <peterz@infradead.org>, sched-ext@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SCX_ENQ_IMMED relies on rq->next_class to tell whether a higher class task
is about to take the CPU. rq_is_open() makes IMMED insertions reenqueue
while next_class is above ext, and wakeup_preempt_scx() reenqueues IMMED
tasks when a higher class task raises next_class. However, a higher class
task can take the CPU without going through wakeup_preempt(), leaving
IMMED tasks on the local DSQ until it gives the CPU up:

- DL replenishment, CFS bandwidth unthrottling (in partial mode) and RT
  group unthrottling make tasks runnable without wakeup_preempt().

- When the ext dl_server picks an SCX task, next_class becomes ext even
  though RT tasks are queued. Once the server runs out of budget, RT takes
  over without a wakeup.

- With core scheduling, a forced idle pick resets next_class to idle while
  tasks remain on the local DSQ. An RT task waking up on the CPU then goes
  through wakeup_preempt_idle() instead of wakeup_preempt_scx().

With proxy execution enabled, scx_proxy_reenqueue_retry() already catches
these. __schedule() sets rq->next_class from the picked task right before
calling it, so it reenqueues IMMED tasks whenever a higher class wins the
pick, whether or not that task went through wakeup_preempt(). Without
proxy execution (CONFIG_SCHED_PROXY_EXEC=n or sched_proxy_exec=0), nothing
does.

Rather than chasing every path which can make a higher class task
runnable, check once the pick is final, whether or not proxy execution is
enabled. Add scx_settle_pick(), called by __schedule() after proxy
resolution, on the path which every pick reaches. If rq->next_class is
above SCX and the local DSQ has IMMED tasks, schedule a reenqueue. It runs
right after the context switch. rq_is_open() is false by then, so the
IMMED tasks go back to the BPF scheduler. With proxy execution,
rq->next_class is the class of the donor, so a higher class donor running
an SCX lock owner counts too. A core-sched sibling for which another CPU
picks a different task applies that pick in its own __schedule(), so it's
covered as well.

This makes the IMMED check in scx_proxy_reenqueue_retry() redundant, so
remove it. Leave wakeup_preempt_scx() alone to keep the fix minimal.
When no BPF scheduler is loaded, the new hook is a static branch.

Fixes: 98d709cba319 ("sched_ext: Implement SCX_ENQ_IMMED")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
---
 kernel/sched/core.c    |  1 +
 kernel/sched/ext/ext.c | 49 ++++++++++++++++++++++++++++++++++--------
 kernel/sched/ext/ext.h | 13 +++++++++++
 3 files changed, 54 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 2f46922982f3..996ff48ffa36 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7308,6 +7308,7 @@ static void __sched notrace __schedule(int sched_mode)
 	clear_tsk_need_resched(prev);
 	clear_preempt_need_resched();
 keep_resched:
+	scx_settle_pick(rq);
 	rq->last_seen_need_resched_ns = 0;
 
 	is_switch = prev != next;
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index e3d1bb3fadd8..32729a8b6418 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -1228,14 +1228,6 @@ void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next)
 		scx_proxy_update_tick(rq, next);
 #endif
 
-	/*
-	 * A higher priority class may wake up while @rq is transiently idle
-	 * for proxy resolution. wakeup_preempt_scx() isn't invoked in that
-	 * case, so reenqueue IMMED donors parked on the local DSQ here.
-	 */
-	if (rq->scx.nr_immed && sched_class_above(rq->next_class, &ext_sched_class))
-		scx_schedule_reenq_local(rq, 0);
-
 	if (rq->scx.flags & SCX_RQ_PROXY_RETRY) {
 		rq->scx.flags &= ~SCX_RQ_PROXY_RETRY;
 		schedule_deferred_locked(rq);
@@ -2647,18 +2639,57 @@ static void wakeup_preempt_scx(struct rq *rq, struct task_struct *p, int wake_fl
 
 	/*
 	 * Getting preempted by a higher-priority class. Reenqueue IMMED tasks.
-	 * This captures all preemption cases including:
+	 * This captures the preemption cases which go through wakeup_preempt()
+	 * including:
 	 *
 	 * - A SCX task is currently running.
 	 *
 	 * - @rq is waking from idle due to a SCX task waking to it.
 	 *
 	 * - A higher-priority wakes up while SCX dispatch is in progress.
+	 *
+	 * The rest is caught by scx_settle_pick() once the higher-priority task
+	 * gets picked.
 	 */
 	if (rq->scx.nr_immed)
 		scx_schedule_reenq_local(rq, 0);
 }
 
+/**
+ * __scx_settle_pick - Reenqueue IMMED tasks left behind by a pick
+ * @rq: rq of the current CPU, locked
+ *
+ * __schedule() calls this once the pick, including proxy resolution, is final.
+ * If @rq->next_class is above SCX, IMMED tasks on @rq's local DSQ can't run.
+ * With proxy execution, @rq->next_class is the donor's class. A higher class
+ * can take the CPU without going through wakeup_preempt_scx():
+ *
+ * - DL replenishment and CFS or RT bandwidth unthrottling make tasks runnable
+ *   without calling wakeup_preempt().
+ *
+ * - When the ext dl_server picks an SCX task, @rq->next_class becomes ext even
+ *   if RT tasks are queued. RT takes over once the server runs out of budget.
+ *
+ * - Under core scheduling, a forced idle pick resets @rq->next_class to idle
+ *   while tasks stay on the local DSQ. A later wakeup goes through
+ *   wakeup_preempt_idle().
+ *
+ * - While @rq is transiently idle for proxy resolution, a higher class wakeup
+ *   also goes through wakeup_preempt_idle().
+ *
+ * Schedule a deferred reenqueue to catch these cases. It runs after the pick
+ * completes. @rq->next_class is still above SCX then, so rq_is_open() is false
+ * and the IMMED tasks go back to the BPF scheduler.
+ */
+void __scx_settle_pick(struct rq *rq)
+{
+	lockdep_assert_rq_held(rq);
+
+	if (rq->scx.nr_immed &&
+	    sched_class_above(rq->next_class, &ext_sched_class))
+		scx_schedule_reenq_local(rq, 0);
+}
+
 void scx_move_local_task_to_local_dsq(struct scx_sched *sch, struct task_struct *p,
 				      u64 enq_flags, struct rq *dst_rq)
 {
diff --git a/kernel/sched/ext/ext.h b/kernel/sched/ext/ext.h
index d32bc01071b0..42c874991265 100644
--- a/kernel/sched/ext/ext.h
+++ b/kernel/sched/ext/ext.h
@@ -26,6 +26,7 @@ void scx_proxy_donor_start(struct rq *rq);
 void scx_proxy_reenqueue_retry(struct rq *rq, struct task_struct *next);
 void init_sched_ext_class(void);
 void __scx_update_idle(struct rq *rq, bool idle, bool do_notify);
+void __scx_settle_pick(struct rq *rq);
 
 static inline bool scx_allow_proxy_exec(const struct task_struct *p)
 {
@@ -41,6 +42,17 @@ static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify)
 		__scx_update_idle(rq, idle, do_notify);
 }
 
+/*
+ * Called by __schedule() once the pick, including proxy resolution, is final.
+ * A pick which lands in a class above SCX can leave %SCX_ENQ_IMMED tasks behind
+ * on the local DSQ.
+ */
+static inline void scx_settle_pick(struct rq *rq)
+{
+	if (scx_enabled())
+		__scx_settle_pick(rq);
+}
+
 static inline u32 scx_cpuperf_target(s32 cpu)
 {
 	if (scx_enabled())
@@ -80,6 +92,7 @@ static inline void scx_proxy_reenqueue_retry(struct rq *rq,
 					     struct task_struct *next) {}
 static inline void init_sched_ext_class(void) {}
 static inline void scx_update_idle(struct rq *rq, bool idle, bool do_notify) {}
+static inline void scx_settle_pick(struct rq *rq) {}
 
 #endif	/* CONFIG_SCHED_CLASS_EXT */
 
-- 
2.56.1.987.g2ec0ab4260-goog

