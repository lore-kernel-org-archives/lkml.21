Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614212;
	b=SnpkKc0Lf2EXifFCnaaS8WEVmu1/DHRj9nvpGLWw6GzQA/GxxLGvAbC1trssaUuOQz5C
	 V1ixj9jdVdfTehyqJXNRwEj3hk0ZuQ+IIG/hqcUk0X4RyDQgLsKLtYts5E1K3PTdyzgrh
	 llxl40EyW0dHp5oriSv4cj+L8bGgjBm0tbYjN+MYprktuZQ9Z5+mY2zNHIMkA9hlXosLr
	 zdM6ZVTxvTOZLR90DWLa8pyoTUdZzcfem9oYxyZecG6w/ECM+t20/UlyDQ4IuyZO7LCWp
	 1Wf9lH3RzRjJ/rYM+pyamJsJD3RGSw8aQ+JdA43GlqDXkRV/yHFFQpi9377CJDOy6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xM1DZuNTL1LGFV7prNyBeV1M7O2g7gKG28aC+wo8Lzc=;
	b=M6OXUa5jwhtivN6g5gqY3TahALYu5fQvg2Av/41VHlQkBJ3GQq7VV0eeIQB9gcfPpCFd
	 S+pQ+D9eewIKIuyO52xYO5xTmJs4G+ZjeRxeYS5QtqEUcN2WVVF+4yAeiR/NrkC4BFYcK
	 f4lJBfsydkhEdi+u1DviFiHpS6u4B5+FH4v0nwq8efZtYSTKXO1WJlYU+pxJzgelTjRYR
	 Q/p1rr11FRjT0UtXgKaS7k3vsOPtTria5rNPCxhczQE+P9I4Qfx2lbhJaALkZxePIMxIg
	 pIxsIiO51CH+zZj4QYW1771yprXP7aJZMWGveQz3LYUBpVfTNJp5I392ixwtZzEAkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YWT4shCP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C349E606A6A5
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C349E606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=YWT4shCP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614209;
	bh=xM1DZuNTL1LGFV7prNyBeV1M7O2g7gKG28aC+wo8Lzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YWT4shCPyFqOdZ3RKYmeboV4644Lvbk6QuqYJSSQflk96Kdyp6ro2gJ1eqrWqDJrb
	 n7euDO9TSMkJTbi6kQmlHcX2MoRlxjYh4TJ8Haie4UbTqOC76hF0qvqwulPwRkrOJv
	 Wh1pEeey6UZKo3+5v2Te1qjW6Lwb0DOE0qyTSpnaYgmC1ffrT1X9b39l5CjYd0IN3e
	 bZYf+DRs3SFsdux7KiqvXitAyvfSgYWaqxZz8jezL/t83yIVdDodC0GCG1KjTrVLh/
	 9VCxA7PRp3XdRWy+xvJrNFnbh1qS9nT8lOzb7VZASbl3WfPcG4UDYDyQVLh+dtMXTb
	 uMkm+02QHGFCQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ811NvyzjFC;
	Fri, 18 Dec 2026 12:16:49 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 29/51] sched/deadline: Refuse an offline that moves a task to another root domain
Date: Fri, 18 Dec 2026 12:16:21 -0500
Message-ID: <1de4ed005100ff81f6261ddad5f3edb15b6c8540.1797611987.git.mathieu.desnoyers@efficios.com>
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

The task migrations of a CPU offline cannot fail. So commit
de212f18e92c ("sched/deadline: Fix hotplug admission control") refuses
an offline when the rest of the root domain cannot hold its deadline
bandwidth. Commit d4742f6ed7ea ("sched/deadline: Correctly account for
allocated bandwidth during hotplug") also refuses to take the last CPU
of a root domain that counts deadline bandwidth. Both checks assume
that the deadline tasks of that root domain stay in it.

Two cpuset setups move a deadline task to another root domain at an
offline:

 - With isolcpus=domain, a cpuset can hold housekeeping and isolated
   CPUs. A deadline task in it can be counted in the housekeeping root
   domain. When the last housekeeping CPU of the cpuset goes offline,
   the task moves to the isolated CPUs. The housekeeping root domain
   keeps other CPUs, so both checks accept.
 - An offline can make a partition invalid. For example, a partition
   root left with tasks and no CPU of its own takes the CPUs of a
   child partition. cpuset makes the child invalid. Its tasks then run
   in the root domain of the parent. If only one of the two is
   isolated, that root domain did not admit them. The offline of the
   last CPU of the top cpuset makes every partition invalid.

On cgroup v1, a cpuset with sched_load_balance off can give a task the
same kind of mask as in the first setup. This was not tested.

The bandwidth of the task follows it with no admission test. The new
root domain can exceed its limit, and its deadline tasks would miss
their deadlines.

Fix this by refusing such an offline: a write of 0 to cpuN/online fails
with EBUSY. The new check is skipped during a suspend, as the resume
puts the CPUs back. It is also skipped with admission control off, so
writing -1 to /proc/sys/kernel/sched_rt_runtime_us forces the offline.

The check refuses the offline even when the new root domain has room.
Accepting the offline there would need a reservation. The rebuild of the
sched domains during the offline would drop it.

The check walks all threads: the kernel keeps no list of the deadline
tasks of a root domain. It tests the bandwidth of each thread, not its
policy. A task that left the class keeps its bandwidth until its 0-lag
time, and a boost from a deadline waiter makes its root domain count it
again.

The check does not model the order of the cpuset hotplug walk. So with
nested partitions whose parents have no CPU of their own, it can refuse
an offline that keeps each task in its root domain.

By reading, the check misses three cases. In each, a deadline task can
run in a root domain that did not admit it:

 - a task that enters a partition which an offline left valid with
   tasks and no CPU;
 - a task that sched_setattr() makes a deadline task during the
   offline;
 - a child that a fork with CLONE_INTO_CGROUP adds during the offline.

These cases of deadline_bw_test, added later in this series, failed
without this patch and passed with it. The last three need
isolcpus=domain:

 - hotplug_first_sibling_refused
 - hotplug_isolated_child_refused
 - hotplug_nested_partition_refused
 - hotplug_partition_invalid_refused
 - hotplug_sibling_partition_refused
 - hotplug_top_last_refused
 - hotplug_last_refused
 - hotplug_nested_refused
 - hotplug_user_mask_refused

Fixes: de212f18e92c ("sched/deadline: Fix hotplug admission control")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 92 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 91 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 237836c6b4be..e096eb1a4bb7 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -5569,9 +5569,99 @@ static int dl_bw_manage(enum dl_bw_request req, int cpu, u64 dl_bw)
 	return overflow ? -EBUSY : 0;
 }
 
+/*
+ * Return true if @p has CPUs to run on once @cpu is offline, but none in
+ * @span, the root domain of @cpu. Return false if @span does not count the
+ * bandwidth of @p. Return false for a dead task too. It can stay in the
+ * thread list until it is reaped, but it runs no more.
+ */
+static bool dl_task_leaves_span(struct task_struct *p, int cpu,
+				const struct cpumask *span)
+{
+	struct cpumask *msk;
+
+	guard(raw_spinlock_irqsave)(&p->pi_lock);
+	if (READ_ONCE(p->__state) == TASK_DEAD || dl_task_bw_span(p) != span)
+		return false;
+	msk = this_cpu_cpumask_var_ptr(local_cpu_mask_dl);
+	/* Use cpus_mask: cpus_ptr has one CPU under migrate_disable(). */
+	cpumask_and(msk, &p->cpus_mask, cpu_active_mask);
+	cpumask_clear_cpu(cpu, msk);
+	/* With no CPU left, ask which CPUs the cpuset gives @p. */
+	if (cpumask_empty(msk) && !cpuset_cpus_allowed_without(p, cpu, msk)) {
+		/*
+		 * select_fallback_rq() picks the CPU. It gives @p the CPUs of
+		 * @span if one of them is active and @p can run on all of them.
+		 */
+		if (cpumask_any_and_but(span, cpu_active_mask, cpu) < nr_cpu_ids &&
+		    cpumask_subset(span, task_cpu_possible_mask(p)))
+			return false;
+	}
+	return !cpumask_empty(msk) && !cpumask_intersects(msk, span);
+}
+
+/*
+ * Return true if @cpu is the last CPU that a deadline task can run on in
+ * the root domain that counts its bandwidth. With @cpu offline, the task
+ * would run in another root domain, which did not admit it. The mask of
+ * a task can hold CPUs of two root domains: with isolcpus="domain", or on
+ * cgroup v1 with sched_load_balance off.
+ *
+ * Also return true if the offline makes a cpuset partition invalid, and a
+ * deadline task then runs in another root domain.
+ *
+ * A suspend takes the CPUs offline with the tasks frozen, and the resume
+ * puts them back. Without admission control, there is no limit to exceed.
+ * Return false in both cases.
+ */
+static bool dl_cpu_last_of_task(int cpu)
+{
+	const struct cpumask *span;
+	struct task_struct *g, *p;
+
+	if (cpuhp_tasks_frozen || !dl_bandwidth_enabled())
+		return false;
+	/* No task holds a bandwidth: do not walk the task list. */
+	if (!atomic_read(&dl_nr_bw_tasks))
+		return false;
+	if (cpuset_offline_moves_dl(cpu))
+		return true;
+	/*
+	 * The walk misses a task in one window only, below. These changes of
+	 * a task can run during the walk:
+	 * - A cpuset write, a cpuset attach or a CPU online can give a task
+	 *   a smaller mask. They take the CPU hotplug lock, which the
+	 *   offline holds.
+	 * - sched_setattr() and sched_setaffinity() can run. With admission
+	 *   control on, both require the mask of a deadline task to hold its
+	 *   whole root domain. Such a task keeps a CPU there: dl_bw_manage()
+	 *   refuses to take the last one offline.
+	 *
+	 * The window: dl_bw_manage() lets the last CPU of a root domain go
+	 * offline when that root domain counts no deadline bandwidth. Until
+	 * @cpu is inactive, sched_setattr() can still admit a task in that
+	 * root domain. A walk that has already passed that task misses it.
+	 */
+	guard(rcu)();
+	span = rcu_dereference_root_domain(cpu_rq(cpu)->rd)->span;
+	for_each_process_thread(g, p) {
+		/*
+		 * Test dl_bw, not the policy: a departed task that a boost
+		 * counts again holds it.
+		 */
+		if (READ_ONCE(p->dl.dl_bw) && dl_task_leaves_span(p, cpu, span))
+			return true;
+	}
+	return false;
+}
+
 int dl_bw_deactivate(int cpu)
 {
-	return dl_bw_manage(dl_bw_req_deactivate, cpu, 0);
+	int ret = dl_bw_manage(dl_bw_req_deactivate, cpu, 0);
+
+	if (!ret && dl_cpu_last_of_task(cpu))
+		ret = -EBUSY;
+	return ret;
 }
 
 int dl_bw_alloc(int cpu, u64 dl_bw)
-- 
2.47.3

