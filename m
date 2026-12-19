Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645248;
	b=N/OO4Q4ITVwyZkgVbnKDwc/2Nk525KaBROI3ZqnEF4jlUzseDC1EbrSpipQHa0PvakLK
	 j/VPByzgWHYAuiiWQeDm7LaAgNLyy+hwMZHMVvAh/HVcxUxRG0yJzFzdN0zbUyUhsvca2
	 n3Nik6cphnQs6eo/fqXldrP4x12jbubNXSh42QVo4tlDwIyRvrcF0r9m0E6wtPArUnBYd
	 aPEDiro9ulx8LntVV1BPXePv3rqq/OSpnrJqZeCsrsaK3WMs6IMN1V1nFbxn7OB9MLaeH
	 7kyN2MH/yhxnx/95mkIfxeTifOasCDjArYkm5ZI3+f8hOK79wpHVUwfpD4h4Q5y72TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
	b=E4xVPFGiqs/u3GvjwKXNq3iuxDMZeFvnXtuR2IBt8blsm6WT/hEE4GqZ7Wyf/h29cc0I
	 uy2U4Eq0+I2lsZbtlmFNcg1DHEAEJNQloiH5t2DEuQrXLcoqRLCc72GEDdntXSDgt2Lpy
	 Gp3TE5RkNSfJR6Unjr5rC1bJrpNZL4zBUTWAlaLJqybaSTtRTwhpfQdGyyLd51pFRoRNJ
	 79oSTy3Pzr/I60Dv4V4AreawGgaIuPpCaCCtQeRPV6ozYWWdNk2lajtuSW067f4thSxvX
	 EVR6T0PRrWSP34ckIL9j0ueKv8T91nyV/4Ruz3BUe7yYOLQhLH7BlGCaWQpoMndk0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJKh+2gI;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6DF606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6DF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jJKh+2gI
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso2538112b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797645248; x=1798250048; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
        b=jJKh+2gIqL0B3/dPqdO8lJSLnTNSU7TTj9K6PaOuZfa0xW+6uan/ws1som+q9lZ4qJ
         YDc38Ek3nyP8DDBJOBDuflJj7z4mpmdZmxBJm63TPOp494PfbLyND70JxXsXtZ/EWa+s
         TyCgzOBRLwZrEvNqxy4QS1MV8ZZ/9PlSOpXMUT9mp5PAIqtk0M96p61fywYJz+/jCnMF
         Tr7kzn/aS9UbWSU+HR5ORwFkqDCrJ4BVsSFzqXEf0hNm+IEB6et3VeJHiAV6fe89XIXg
         A0CoQ3tgf0xrPZYp8vpoObp1VCRv2+pL3cyI0ka9eJFD6HDwO6lCtfcDTG3y8w7+q1bT
         yDtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645248; x=1798250048;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tj6kEYNeLeih4vmreHsnFRo82Ns5q13V9OvPIP0/Ub8=;
        b=stkOahAlCwbYLW3K1vabPwtAxa36AfAhJGxsdZKxLOqqulj8iwFrHL74gEk7+s5Ayc
         +1Ms4/SlFBcx0YFUMRCFaK8u+ZxJFm1adtszhIr4qo9G85bzfptSR0uQogOikQRBGGWf
         HkXI2EpJJF3Uc3NxxL1Uc4HlSWs7JE+NjdzHMZJnKkaGD+1DXv8Z8x7Kx4/Vhw1Cxk6C
         7C0B3UaMtfRsCoq7au7K7lNts45ai5R3VQDofG50dGpkw4RAG7Uy5v+WRf3+JlKQJbWo
         gYzGJjU0oZGNuznNTCUC1WlCeuCrgmvfv4CFn+p/kuEioCFGuM2XwKN7y7+1no8pTgQX
         2JqQ==
X-Gm-Message-State: AB4q+uFcxSFaLVaXVF3YdGErVJyjs3COxldK7H0te/ArFRtRGUkBkhK+
	5FjHlX2m6dsR8GViqxSEVTSzVLF0Im4ERq7w7NGzKGXER8tAUUPdupZH6Qh81IydQQg1O5P7M0s
	3lCyjADS43U/63t2znz1YXokadf23+FqgplnZLrO+sgfc6DnjS8M/teIs3LkFLmO+qGLCcxgD2U
	ar52D4PJo+IVpKO3biasVKw+c5D1lnT4tUDdJxMJfoVC4k3yN9
X-Received: from pfbgq27.prod.google.com ([2002:a05:6a00:3bdb:b0:8f2:3cde:4f53])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:4fc9:b0:89a:8a44:5db5
 with SMTP id d2e1a72fcca58-8f2461277cfmr196958b3a.44.1797645247298; Fri, 18
 Dec 2026 17:54:07 -0800 (PST)
Date: Sat, 19 Dec 2026 01:52:39 +0000
In-Reply-To: <ayTduu5ftLA6KXVt@gpd4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <ayTduu5ftLA6KXVt@gpd4>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219015402.2067499-1-jstultz@google.com>
Subject: [RFC][PATCH] sched/proxy: Replace proxy_reset_donor() with proxy_reset_idle_donor()
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Andrea Righi <arighi@nvidia.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Tao Cui <cuitao@kylinos.cn>, 
	Peng Huang <penghuang@google.com>, sched-ext@lists.linux.dev, kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

Again, I'm headi1ng out until Jan, so not expecting anyone
to look at this, but wanted to share while I had it.

This is against tip/sched/urgent only to not collide with
Tejun's fix there (not as an actual signal for urgency).

thanks
-john


I've recently been getting AI review issues raised around
complications caused by proxy_reset_donor().

proxy_reset_donor() tries to handle the case where a blocked
rq->donor wakes up, and might be return-migrated to another
cpu. That means it can't continue donating to the current
running process, so we need to replace rq->donor with something
else.

Early in the proxy-exec series, we swapped it to idle, because
that matched what we do in the find_proxy_task() logic called
under __schedule().

But K Prateek noted this was non-optimal since we might as
well swap rq->curr's scheduler context to be the same task.
So proxy_reset_donor() currently sets rq->donor = rq->curr,
which seemed very sensible.

However, this straightforward approach ends up opening a lot of
complications in the class schedulers. This all fundamentally
stems from the fact that we're setting the scheduling context to
a task that was never returned from pick_next_task().

For example, a fair task (while holding a lock) might be
throttled, and on the throttled_limbo_list. With proxy we can
run that fair task on behalf of a lock waiter, but if the donor
wakes and stops donating, calling set_next_task() on rq->curr
means it will be re-added to the rq->cfs_tasks. So when the task
gets unthrottled, it will hit a double list_add.

With sched_ext I'm told we also can get into trouble since we're
bypassing dispatch_one() and calling ops_dequeue() and
ops.running() without calling ops.cpu_acquire().

And similar trouble seems possible with throttled DL tasks.

We could maybe try to add something to reproduce the class'
pick_next_task() eligibility checks, but I feel like the
simpler fix at this time is to just go back to switching
rq->donor = rq->idle and setting resched.

We do need to re-add the yield protection, we had earlier
since the idle class doesn't support yeild.

And as Andrea pointed out in discussions, this does mean
we effecively charge idle for the time between the switch
and when the rq's cpu actually gets back into __schedule()

Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Ben Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: David Vernet <void@manifault.com>
Cc: Changwoo Min <changwoo@igalia.com>
Cc: Tao Cui <cuitao@kylinos.cn>
Cc: Peng Huang <penghuang@google.com>
Cc: sched-ext@lists.linux.dev
Cc: kernel-team@android.com
---
 kernel/sched/core.c     | 30 ++++++++++++------------------
 kernel/sched/syscalls.c |  3 ++-
 2 files changed, 14 insertions(+), 19 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4fa1c4b37a67d..7014393fdb716 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3831,21 +3831,15 @@ void update_rq_avg_idle(struct rq *rq)
 }
 
 #ifdef CONFIG_SCHED_PROXY_EXEC
-static void zap_balance_callbacks(struct rq *rq);
-
-static inline void proxy_reset_donor(struct rq *rq)
+static inline void __proxy_reset_idle_donor(struct rq *rq)
 {
-	WARN_ON_ONCE(rq->donor == rq->curr);
+	put_prev_set_next_task(rq, rq->donor, rq->idle);
+	rq_set_donor(rq, rq->idle);
+}
 
-	put_prev_set_next_task(rq, rq->donor, rq->curr);
-	/*
-	 * A pick that dropped the rq lock checks next_class after relocking to
-	 * catch a higher class wakeup, see rq_modified_above(). Don't lower it.
-	 */
-	if (sched_class_above(rq->curr->sched_class, rq->next_class))
-		rq->next_class = rq->curr->sched_class;
-	rq_set_donor(rq, rq->curr);
-	zap_balance_callbacks(rq);
+static inline void proxy_reset_idle_donor(struct rq *rq)
+{
+	__proxy_reset_idle_donor(rq);
 	resched_curr(rq);
 }
 
@@ -3890,12 +3884,13 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 	 * Dequeue @p from its scheduling class before resetting rq->donor.
 	 * In particular, sched_ext needs to end the donor's running session
 	 * and clear SCX_TASK_QUEUED before put_prev_task_scx() is called by
-	 * proxy_reset_donor(); otherwise it would reenqueue the blocked donor.
+	 * proxy_reset_idle_donor(); otherwise it would reenqueue the blocked
+	 * donor.
 	 *
 	 * Keep on_rq set until all donor references have been replaced.
 	 */
 	if (task_current_donor(rq, p))
-		proxy_reset_donor(rq);
+		proxy_reset_idle_donor(rq);
 
 	if (dequeued)
 		__block_task(rq, p);
@@ -6891,9 +6886,8 @@ static inline void proxy_set_task_cpu(struct task_struct *p, int cpu)
 
 static inline struct task_struct *proxy_resched_idle(struct rq *rq)
 {
-	put_prev_set_next_task(rq, rq->donor, rq->idle);
+	__proxy_reset_idle_donor(rq);
 	rq->next_class = &idle_sched_class;
-	rq_set_donor(rq, rq->idle);
 	set_tsk_need_resched(rq->idle);
 	return rq->idle;
 }
@@ -6937,7 +6931,7 @@ void sched_proxy_block_task(struct rq *rq, struct task_struct *p)
 		return;
 
 	if (task_current_donor(rq, p))
-		proxy_reset_donor(rq);
+		proxy_reset_idle_donor(rq);
 
 	if (!p->se.sched_delayed)
 		block_task(rq, p, state);
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0ec401af80d12..fc91305b81c0f 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -1344,7 +1344,8 @@ static void do_sched_yield(void)
 	rq = this_rq_lock_irq(&rf);
 
 	schedstat_inc(rq->yld_count);
-	rq->donor->sched_class->yield_task(rq);
+	if (rq->donor->sched_class->yield_task)
+		rq->donor->sched_class->yield_task(rq);
 
 	preempt_disable();
 	rq_unlock_irq(rq, &rf);
-- 
2.98.0.rc2.307.g244b56dba8-goog

