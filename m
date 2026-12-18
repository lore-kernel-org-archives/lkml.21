Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=kbzYH37AV2njokHm8SWVcSy+KShJoezou4pWe2ifXIgK95lNJ+XahOa5ImaRlb+QubMJ
	 YE+SNUdbk+Nk5twr95omermqgtflxqjqF3QegE7bdIRr2nLebJ9MrY2v3EAda4f0z5MBJ
	 FrdOovWh/t6mGk3E5J6KC6/BtSavXVWclinc1NKuJvdh2CMSoUbv7y0MRVJQqB+O7iey/
	 LaXRQgTYuYg5KyqVlbsrTPa6J2a2zWWnYvLB5SoSxMwHVLdNaWTgHiVMP8SuRgyQvx7v+
	 IX3TGDLDEbV0LN7V/V5mII6m8WnHdfMZT5+B/ZieNeNfGqXmAiqBj7MN/65G/aLVemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nguMfz5nHKt0WoLASUNZIvdcDPDwZjs89Gt9jRa4m+U=;
	b=rSx4UedH9vsSh1/hIFEuKEiX4dAiaEEA6PgY50nfUhdChwShtYpNT00HH96gVJD6SI3O
	 yOPNhNpy1MWk3ptJ+f8p+mNDvLUdlKMXtoVGRxtRjMkq6vmXA5BLO7CUvbSJPecEvEn2U
	 dMxm7pqRnNpR8WufrVI51Q/W7a7Fq9VRwFK20+rUvfoFe5TR8O0DNexZUwFnyooD4SQWu
	 eyNBHdGScQR3XFGMwyv6EUKAXKfukoWa8w9jLGMxR9mdx86Y7XqjeefRw3H6aajIxg/+8
	 qFQXaMfuBoqFkODprOgwuHVFT6iWI2S/0YbY16jrSYo27z5QkdvHOfKbvcx1t908lig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JhDGBRBf;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C8606A696
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1C8606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=JhDGBRBf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=nguMfz5nHKt0WoLASUNZIvdcDPDwZjs89Gt9jRa4m+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JhDGBRBfrH28H4fv3TaWy76FoLrRlrF6HqF8Y50mU3Xpa0CNb6Nc7KKpOuDjS4o4Q
	 mLtp2OVaN/zfA6Um96kPcH4V1MjWRV+wtqzlgRptYWBV3MO1bylbz9Sd0FlzJ4Cpry
	 VkxBXbTzzCWZ2VrlxtBMXA/DpxJZgCjhxa4XMh1gv0PCV1V8nDKfc+kqW2ooHXjSu9
	 aeU7RHtZANru0yzLHGkA5ssGai0/huOJ3/7Kt6XueWtb0SntF0v0665ps6SDdBJF3n
	 W0oB7L673AJgZJ524y7DsUXDxOA86St+KuockxFGbEnufvZ0lZy3RoF4VOdN5pmpff
	 v19NoH9FdgOEg==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ8127CBzjFD;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 30/51] sched/deadline: Add dl_task_keeps_root_domain()
Date: Fri, 18 Dec 2026 12:16:22 -0500
Message-ID: <08767579b11e9a0093812f8d0760209f4e8010ba.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

A change of CPUs in a cpuset can take a deadline task out of the root
domain that counts its bandwidth. The task would then run in a root
domain that did not admit it. Two later patches make cpuset refuse such
a change:

 - "cgroup/cpuset: Refuse to take a deadline task out of its root domain"
 - "cgroup/cpuset: Refuse a partition change that moves a deadline task"

Add the deadline side of that check, dl_task_keeps_root_domain(). It
returns false if the current mask of the task holds a CPU of that root
domain, and the new mask holds none. Nothing calls it yet.

The check tests the bandwidth of the task, not its policy. A task that
leaves the class keeps its bandwidth until its 0-lag time. A deadline
waiter on a mutex the task holds can boost it in that time, and its
root domain then counts it again.

The check accepts a change when the current mask holds no CPU of that
root domain. Then an earlier change already took the task out, and
this change takes nothing out. That earlier change can be one made
with admission control off. It can also be a CPU offline during a
suspend. "sched/deadline: Refuse an offline that moves a task to
another root domain" does not refuse such an offline. The task then
runs on a CPU of another root domain. In both cases, the bandwidth of
the task follows it at its next wakeup. Until then, a refusal would
fail later writes to that cpuset.

cpuset sets the new mask with set_cpus_allowed_ptr(). If the new mask
intersects the user affinity of the task, the task gets only that
intersection. So the check tests the same intersection.

The check runs before the rebuild of the sched domains at the end of
the cpuset change. The root domains do not span their new CPUs yet. So
two optional masks, @pending and @leaving, tell the check what the
rebuild will do. Only the partition changes of the second patch pass
them.

With dl_tasks_hold_bw(), cpuset skips its walk of the tasks when no
task holds a bandwidth, or with admission control off.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched/deadline.h |  5 +++
 kernel/sched/deadline.c        | 75 ++++++++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index c31c2f3c5c5c..5b387a8402fe 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -60,6 +60,11 @@ extern int dl_task_bw_reserve_cpu(struct task_struct *p,
 				  const struct cpumask *new_mask);
 extern int dl_task_bw_reserved_cpu(struct task_struct *p);
 extern void dl_task_bw_unreserve(struct task_struct *p);
+extern bool dl_task_keeps_root_domain(struct task_struct *p,
+				      const struct cpumask *new_mask,
+				      const struct cpumask *pending,
+				      const struct cpumask *leaving);
+extern bool dl_tasks_hold_bw(void);
 
 extern bool dl_task_clear_overrun(struct task_struct *p);
 
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index e096eb1a4bb7..9c72905dd0dd 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -5664,6 +5664,81 @@ int dl_bw_deactivate(int cpu)
 	return ret;
 }
 
+/*
+ * Return false if the mask of @p holds a CPU of the root domain that
+ * counts the bandwidth of @p, and @new_mask holds none. A cpuset refuses
+ * such a mask: only a move to another cpuset asks the other root domain
+ * for room. Like __set_cpus_allowed_ptr(), test @new_mask within the user
+ * affinity of @p, if they intersect.
+ *
+ * @pending and @leaving are NULL, or describe the rebuild of the sched
+ * domains at the end of the cpuset change. @pending holds the CPUs that a
+ * partition root has after the change. The rebuild puts them all in one
+ * root domain. @leaving holds CPUs that leave their root domain at the
+ * rebuild, so they do not keep @p in it.
+ */
+bool dl_task_keeps_root_domain(struct task_struct *p,
+			       const struct cpumask *new_mask,
+			       const struct cpumask *pending,
+			       const struct cpumask *leaving)
+{
+	const struct cpumask *span, *user = cpu_possible_mask;
+
+	/*
+	 * Test dl_bw, not the policy. A task that left the class holds its
+	 * bandwidth until its 0-lag time, and a boost counts it again.
+	 * dl_task_bw_span() then tells whether a root domain counts it.
+	 */
+	if (!dl_bandwidth_enabled() || !READ_ONCE(p->dl.dl_bw))
+		return true;
+	/* A dead task does not run again, so its mask does not matter. */
+	if (READ_ONCE(p->__state) == TASK_DEAD)
+		return true;
+	/* pi_lock also protects p->user_cpus_ptr. */
+	guard(raw_spinlock_irqsave)(&p->pi_lock);
+	guard(rcu)();
+	span = dl_task_bw_span(p);
+	/*
+	 * Already out of that root domain, or counted nowhere: this change
+	 * takes nothing out. Test cpus_mask: in a migrate_disable() section,
+	 * cpus_ptr holds one CPU. Test the active CPUs only: offline CPUs
+	 * stay in the span of def_root_domain.
+	 */
+	if (!span || !cpumask_intersects_and(span, &p->cpus_mask, cpu_active_mask))
+		return true;
+	if (p->user_cpus_ptr && cpumask_intersects(new_mask, p->user_cpus_ptr))
+		user = p->user_cpus_ptr;
+	if (leaving) {
+		int cpu;
+
+		for_each_cpu_and(cpu, span, new_mask) {
+			if (cpumask_test_cpu(cpu, user) &&
+			    !cpumask_test_cpu(cpu, leaving))
+				return true;
+		}
+	} else if (cpumask_intersects_and(span, new_mask, user)) {
+		return true;
+	}
+	/*
+	 * If the root domain of @p holds CPUs of @pending now, it spans all
+	 * of @pending after the rebuild. So a CPU of @pending in @new_mask
+	 * also keeps @p in it.
+	 */
+	return pending && cpumask_intersects(span, pending) &&
+	       cpumask_intersects_and(pending, new_mask, user);
+}
+
+/*
+ * Return true if admission control is on and a task holds a bandwidth.
+ * Otherwise dl_task_keeps_root_domain() accepts any mask. The caller must
+ * hold cpuset_mutex. A task gets a bandwidth only under it, in
+ * __sched_setscheduler(), so none gets one while the caller holds it.
+ */
+bool dl_tasks_hold_bw(void)
+{
+	return dl_bandwidth_enabled() && atomic_read(&dl_nr_bw_tasks);
+}
+
 int dl_bw_alloc(int cpu, u64 dl_bw)
 {
 	return dl_bw_manage(dl_bw_req_alloc, cpu, dl_bw);
-- 
2.47.3

