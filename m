Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948735;
	b=5CM92iCxP2ap+p7fkVZQ339r5zRCNreqcVgvTegQshPF+rjC1tu/AHzdwFcRpYJf2mGK
	 AYeTb5yC0Ux+g6zrl2NJPCvUH1aMEnb7Lac7nxCi6DVXQ+CrYH48DsMsEl+0jrzoCp0kH
	 JdPADRoFUvCRF2hdbUAqKWypYBmejKdLeKAIQ6WGTtMybxmh10FVpG/a4rC/i52+jfYwA
	 g0wQ1EvTV0L5vUbEeYjYZXQfhYlC4n7C5VLK6hHqMLuD+XQ7rd61ADw0tHneTW7vXolxr
	 1nrHaOnSN9CBk+UxCXKB/rhnlrg7Y5wYRqUwHbBvAbODs+drL9RLaQb7bTO6HTJhvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948735;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=jriRSn6dBEX8a5s2xe35DncTzBRqKUN6oDdeQGBS4+M=;
	b=vrTk1FX0LcyXYf+lM03yTVTAIUjefRupr/vhitc52XkRBszLb8sJesYmd+cCc++aOGpc
	 qu4TmAhPoVqfGsgcBad21cXoEK/rJgpw9jPsh0RjDriXvtiUi7Styywh1VIAN56RKu5Ck
	 ckF1+MrVv6Q5ZP8zyPQS3Jmmb+ANWJcqaSxAYC0j+nDskl0PUMgp3nrv8PGnPVmDH2sOc
	 vuQm5hq32htqBScGLieN8bz7Dd2ShL2e7WcA+THVgeiS2+WlVUwoMGaAw40YlLZkMtZov
	 cMkI1ZtbD+XbbjAGZQsjcuS643CyzRFIuhiMMSGTOpMn/dKlZ8fMVzPuQ3VpBZhu3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rn0UmffC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pAgwecHV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08AA606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rn0UmffC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pAgwecHV
Date: Tue, 22 Dec 2026 15:12:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797948732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=jriRSn6dBEX8a5s2xe35DncTzBRqKUN6oDdeQGBS4+M=;
	b=rn0UmffCz1SRpOyGfMeHffbsAVrGm+rHM0GrZu4dUzWPJn3kpzNC17R0PagmJb6ENIibDd
	XqU7fEQ3oBEhAfiNUO2DucE2CEOb93fIRcnoruVfh5/QpC6r07iLninf+trEp86AgmiRHq
	gE//xFr8kcUG78hDfB35QyurjV0v4luYghhc+PbJu0GuK/jRd6m22I2w5v8JRAJWST+eWN
	daUCgnc0MuEWW8pWYDDIhrUtILiq2L/KX0dOJqJV13fW/yX97gRwuaj5D4ZVb2KU5XYwOJ
	/WpbCLP05FbS94SSwC91N6FkPd0OGZGAuL896tR1zbYZ0iHG1ykusTDGDnqltw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797948732;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=jriRSn6dBEX8a5s2xe35DncTzBRqKUN6oDdeQGBS4+M=;
	b=pAgwecHVi9Q+Ulh9v3taP4Bc8Cx9AiKkr5Qhu3sYN/baQJ0qwCzk8Y7DoV60pN9Mab0xmu
	tNcN+TWAE5Mhp1Cg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev
Cc: "Peter Zijlstra (Intel)" <peterz@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH] irq_work: Spin until the IRQ-work is released
Message-ID: <20261222141211.AD2PhUB4@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

There was a small window where a use-after-free of an irq-work item was
possible on PREEMPT_RT and on architectures without a dedicated irq-work
interrupt.
irq_work_sync() sleeps until IRQ_WORK_BUSY is cleared. On PREEMPT_RT
(and without arch_irq_work_has_interrupt()) the BUSY bit is first
cleared and _then_ the task is woken which means the irq-work item is
accessed again. The owner of that irq-work can free it and
irq_work_single() will perform a use-after-free for the wake-up.

This was fixed by letting irq_work_single() run in a RCU-read section
and letting irq_work_sync() wait a RCU grace period. While the
grace-period can take a while, the irq_work_sync() shouldn't be invoke
often.

Unfortunately some users invoke it more frequently than expected, such as
the irq_work in sched_mm_cid_exit(), causing delays on UP architectures
which often don't have a IRQ-work interrupt.

An alternative solution is to keep the waiter (irq_work_sync()) around
until the other side (irq_work_single()) did let go of the item. If BUSY
is set, the item is queued and the waiter can go to sleep. If BUSY is
cleared but LEAVING is present then the waiter has to spin waiting the
for bit to be cleared. In that period the other side will perform the
wake up and clear the LEAVING bit as the last step. Once cleared, the
work item will no longer be touched.

Introduce IRQ_WORK_LEAVING signaling the period between clearing the
BUSY flag and completing the wake up. Exclude the LEAVING bit from
TYPE_MASK. Disable preemption between setting LEAVING and clearing it
ensuring the task is not preempted while the waiter is left spinning.
Introduce irq_work_not_busy_and_left() as rcuwait_wait_event() condition
to return true if BUSY is set, otherwise spinning until LEAVING is
cleared.
Remove the RCU read section from run_irq_workd() and the
synchronize_rcu() from irq_work_sync().

Fixes: 91840be8f7103 ("irq_work: Fix use-after-free in irq_work_single() on PREEMPT_RT")
Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
---
 include/linux/irq_work.h  | 14 ++++++++++++++
 include/linux/smp_types.h |  3 ++-
 kernel/irq_work.c         | 35 +++++++++++++++++++++++++----------
 3 files changed, 41 insertions(+), 11 deletions(-)

diff --git a/include/linux/irq_work.h b/include/linux/irq_work.h
index 7184e12739653..c41c47374d29b 100644
--- a/include/linux/irq_work.h
+++ b/include/linux/irq_work.h
@@ -44,6 +44,20 @@ static inline bool irq_work_is_busy(struct irq_work *work)
 	return atomic_read(&work->node.a_flags) & IRQ_WORK_BUSY;
 }
 
+static inline bool irq_work_not_busy_and_left(struct irq_work *work)
+{
+	int flag;
+
+	for (;;) {
+		flag = atomic_read(&work->node.a_flags);
+		if (flag & IRQ_WORK_BUSY)
+			return false;
+		if (!(flag & IRQ_WORK_LEAVING))
+			return true;
+		cpu_relax();
+	}
+}
+
 static inline bool irq_work_is_hard(struct irq_work *work)
 {
 	return atomic_read(&work->node.a_flags) & IRQ_WORK_HARD_IRQ;
diff --git a/include/linux/smp_types.h b/include/linux/smp_types.h
index 2e8461af8df6e..2e0f62d529e2d 100644
--- a/include/linux/smp_types.h
+++ b/include/linux/smp_types.h
@@ -18,8 +18,9 @@ enum {
 	CSD_TYPE_SYNC		= 0x10,
 	CSD_TYPE_IRQ_WORK	= 0x20,
 	CSD_TYPE_TTWU		= 0x30,
+	IRQ_WORK_LEAVING	= 0x80, /* Not BUSY anymore not yet released */
 
-	CSD_FLAG_TYPE_MASK	= 0xF0,
+	CSD_FLAG_TYPE_MASK	= 0x70,
 };
 
 /*
diff --git a/kernel/irq_work.c b/kernel/irq_work.c
index 73eabcbdcd50c..262ee62ca6e86 100644
--- a/kernel/irq_work.c
+++ b/kernel/irq_work.c
@@ -223,13 +223,30 @@ void irq_work_single(void *arg)
 
 	/*
 	 * Clear the BUSY bit, if set, and return to the free state if no-one
-	 * else claimed it meanwhile.
+	 * else claimed it meanwhile. The LEAVING bit is set in case a waiter
+	 * needs to be woken and stay around with the BUSY bit absent.
+	 * Preemption is disabled to ensure the woken up task does not push us
+	 * away.
 	 */
-	(void)atomic_cmpxchg(&work->node.a_flags, flags, flags & ~IRQ_WORK_BUSY);
+	guard(preempt)();
+	if (!atomic_try_cmpxchg(&work->node.a_flags, &flags,
+				(flags & ~IRQ_WORK_BUSY) | IRQ_WORK_LEAVING))
+		return;
 
 	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
-	    !arch_irq_work_has_interrupt())
+	    !arch_irq_work_has_interrupt()) {
+		/*
+		 * First wake the irq_work_sync() waiter. It will spin and wait
+		 * for the LEAVING bit cleared.
+		 */
 		rcuwait_wake_up(&work->irqwait);
+		flags &= ~IRQ_WORK_BUSY;
+		for (;;) {
+			if (atomic_try_cmpxchg(&work->node.a_flags, &flags,
+					       flags & ~IRQ_WORK_LEAVING))
+				return;
+		}
+	}
 }
 
 static void irq_work_run_list(struct llist_head *list)
@@ -298,14 +315,13 @@ void irq_work_sync(struct irq_work *work)
 
 	if ((IS_ENABLED(CONFIG_PREEMPT_RT) && !irq_work_is_hard(work)) ||
 	    !arch_irq_work_has_interrupt()) {
-		rcuwait_wait_event(&work->irqwait, !irq_work_is_busy(work),
-				   TASK_UNINTERRUPTIBLE);
 		/*
-		 * Ensure irq_work_single() does not access @work
-		 * after removing IRQ_WORK_BUSY. It is always
-		 * accessed within a RCU-read section.
+		 * Sleep until IRQ_WORK_BUSY is cleared and the IRQ-work is active.
+		 * Spin until IRQ_WORK_LEAVING which is after the wake and
+		 * irq_work_single() will not touch it anymore.
 		 */
-		synchronize_rcu();
+		rcuwait_wait_event(&work->irqwait, irq_work_not_busy_and_left(work),
+				   TASK_UNINTERRUPTIBLE);
 		return;
 	}
 
@@ -316,7 +332,6 @@ EXPORT_SYMBOL_GPL(irq_work_sync);
 
 static void run_irq_workd(unsigned int cpu)
 {
-	guard(rcu)();
 	irq_work_run_list(this_cpu_ptr(&lazy_list));
 }
 
-- 
2.55.0

