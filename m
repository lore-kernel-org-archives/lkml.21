Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=BBukzE5MBdXXZWXvNB4nyrq7mOiuUND9UG2K5NkggMImJqY+DDjYnrAIRgZgUhJJStQ5
	 53eNU0PHfDi8OCY4naYtEy2oxo5OyW1w4c+XpJ9dZ7de3zWaRJs+K8jxG78GEu0Y4es4H
	 UT9Cr0FzB38cSVF2cWFu4bbwOXGaG6xYaz+82wpDiqBy4aIjYqsRN25OHVub4eBJWuShE
	 8ghmE1qoAYi+KENeIaV8SOIhdByQ/AaYBCcJ7TUjtHkNMFQkSd5lr0XN4Um2tMzt5Mr14
	 73EDpbfqNLDuoDp7EaWZgqOgygw84ZEtE38bAqji4y08cyBuTYq22zS79DfNp6gdUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lohUB5qcBtPqaU46gf7Td6c9AQPweNf6kKqlyDGA5F8=;
	b=HjNpXy8Eda+aYfoauTi95qwTF4VMQO8y2/v3qZvjHe/vb8ndnV2Xoee0IQbU1PC+sXvD
	 TDGJcziyRQtAyKb6wifvZBuiHSV46XFSv0qVlkTlIOBjPvHgpQui6p12lNSJBCNo7oq5s
	 EuuflEG7KzhXyC/YnGb73j4FQySHzP31KzGSdf73iziZ8rtmrLsJpXZHWf13Fqo4NRkEO
	 fbFMpaIpzFiQ8mHnWCIbDg8QFay+hH9fFkMZBNWGyT/jplOkn4ptd7shIqdc0VZLKdGMI
	 wpOuQSnFHjUpH3g0C8vb9Rp3OfKpRRyE18z3pV+LjyqtLKtsoWd2mXU6ljKKr0hr00A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mwWz0XsS;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3426F60A2634
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3426F60A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=mwWz0XsS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614211;
	bh=lohUB5qcBtPqaU46gf7Td6c9AQPweNf6kKqlyDGA5F8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mwWz0XsSiYDhZMYHa2EjYyoCunqmorBABKpV2OrxKx5FMBwSGyooGhyN6rx90BDIZ
	 56YV8PKZwz3bFvvMMRRPilMmjf7E/+hCYZVH7cI91dlhaRrA1S0isI9zJmFykUmvr8
	 f9/7CiiiBeSrHOmtnblC8F4RFiYMu8LCuCjWEWMWx78MnI5Skit3cYgwIZMKkD9u4g
	 OyfCNW/fOleOJPNHQZ5LoGE+kagNFm/1LsQjntT2R0OArxyMbyB/ReQpbQnMSTQG3d
	 rUdG7SNwkOtgqi/D2oByTqU8VOnbaTUZktfS0Fi1VylkuI12gc2gHbRSFONwCQmch7
	 dTxc+GvPDrk6A==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ830FpJzjKx;
	Fri, 18 Dec 2026 12:16:51 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	oleg@redhat.com,
	brauner@kernel.org
Subject: [RFC PATCH v17 45/51] sched/deadline: Keep a reaped deadline task in a rebuild
Date: Fri, 18 Dec 2026 12:16:37 -0500
Message-ID: <574911b7ba2a3cbb5cb742c514d791c6560c5d9e.1797611987.git.mathieu.desnoyers@efficios.com>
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

A rebuild of the root domains' accounting counts the tasks on
dl_departed_list, then walks the task list. "sched/deadline: Keep
departing bandwidth across a root domain rebuild", earlier in this
series, added that list. A dying deadline task joins the list at its
last schedule, if its 0-lag time is ahead. Until then, the walk must
find the task.

But release_task() can take the task off the task list before that.
For example, a thread other than the group leader reaps itself in
exit_notify(). A rebuild in that window drops its bandwidth. Until the
last schedule, or the 0-lag time if later, sched_setattr() would then
admit tasks beyond the capacity of the root domain.

Fix this by putting such a task on dl_departed_list in release_task().
Most reaped tasks hold no bandwidth. So the new dl_task_unhash() returns
at once, without the rq lock, if no task holds a bandwidth or if the
task holds none. It skips a task already on the list. That task departed
earlier, when it died or left the class. A rebuild may have dropped its
bandwidth since. To make the test of dl_bw safe, an admission now holds
tasklist_lock for reading. exit_notify() marks the task exited under
that lock, held for writing. So the admission's existing test of
exit_state sees every exited task. The cost moves to admission, which is
rare.

A boost back into the class now keeps an exited task on the list too,
as it may be off the task list already. So dl_clear_root_domains() now
counts a listed task that runs in the class. It reads the task without
its locks. Its comment says what counts a task that this read misses.

By reading, one case is left. sched_setaffinity() waits for a rebuild
only for a task with the SCHED_DEADLINE policy, which a boost does not
give. So it can change the mask of a boosted exited task during that
read. Its bandwidth can then stay in the wrong root domain until its
bandwidth is released, the task moves, or the next rebuild. Waiting
for a task in the class would not close it: a boost starts without
cpuset_mutex.

A Spin model found the bug. It was not reproduced. A model of the fix
found no error, but Spin does not check memory ordering.

Fixes: f9a25f776d78 ("cpusets: Rebuild root domain deadline accounting information")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 include/linux/sched.h          |   4 +-
 include/linux/sched/deadline.h |   1 +
 kernel/exit.c                  |   2 +
 kernel/sched/deadline.c        | 209 +++++++++++++++++++++++++--------
 kernel/sched/syscalls.c        |  10 ++
 5 files changed, 176 insertions(+), 50 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 8a07defd1a13..947dd49e75f8 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -785,7 +785,9 @@ struct sched_dl_entity {
 	 * @dl_bw_skip_gen is the value of dl_bw_gen when a rebuild of the
 	 * accounting left the task out. Before the walk of the task list
 	 * ends, a move of the task can then count the bandwidth. So can a
-	 * boost of a departed task back into the class.
+	 * boost of a departed task back into the class. dl_task_undepart()
+	 * can also set it one ahead, to ask the next dl_clear_root_domains()
+	 * to count the task.
 	 *
 	 * @dl_bw_resv_cpu is a CPU of the root domain where a cpuset attach
 	 * in progress reserved room for the bandwidth, or -1.
diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 5b387a8402fe..d5134b01e2ac 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -33,6 +33,7 @@ struct root_domain;
 extern void dl_bw_rebuild_begin(void);
 extern void dl_rebuild_rd_accounting(void);
 extern bool dl_task_holds_bw(struct task_struct *p);
+extern void dl_task_unhash(struct task_struct *p);
 /*
  * Keep a rebuild of the root domains' accounting and an admission of
  * bandwidth from running at the same time. With cpusets, cpuset_mutex
diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..1656b4d1b661 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -13,6 +13,7 @@
 #include <linux/sched/task.h>
 #include <linux/sched/task_stack.h>
 #include <linux/sched/cputime.h>
+#include <linux/sched/deadline.h>
 #include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/capability.h>
@@ -264,6 +265,7 @@ void release_task(struct task_struct *p)
 
 	write_lock_irq(&tasklist_lock);
 	ptrace_release_task(p);
+	dl_task_unhash(p);
 	__exit_signal(&post, p);
 
 	/*
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index da2fe80006d2..12c271b6ff42 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -240,17 +240,18 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *
  *  - Equal: the bandwidth is counted already, or it was released since
  *    the clear. The walk skips the task.
- *  - One less: the clear wiped the bandwidth. The clear puts back a task
- *    that was on the list. The walk counts a task in the class, and a dead
- *    task that joined the list after the clear.
+ *  - One less: the clear wiped the bandwidth. The clear puts back a
+ *    departed task, and the walk counts a task in the class.
  *  - Older: an earlier rebuild dropped the bandwidth. A departed task
- *    stays out. A task in the class is counted again. So is a departed
- *    task that a boost brings back into the class.
+ *    that is out of the class stays out, unless dl_task_undepart()
+ *    marked it one rebuild ahead in dl_bw_skip_gen. A task in the class
+ *    is counted again. So is a departed task that a boost brings back
+ *    into the class.
  *
  * Only equality is compared, so a wrap of the counter is harmless: a stale
  * value would need 2^32 rebuilds to compare equal again.
  *
- * A rebuild still drops the bandwidth in three cases. No root domain then
+ * A rebuild still drops the bandwidth in two cases. No root domain then
  * counts it until the 0-lag time. If the recorded CPU goes offline,
  * dl_bw_rebuild_begin() first records another active CPU of the same root
  * domain.
@@ -258,9 +259,10 @@ static unsigned int dl_task_count_cpu(struct task_struct *p);
  *  - The root domain has no active CPU left.
  *  - The task leaves the class while the sched domains are rebuilt,
  *    after dl_bw_rebuild_begin(), and its recorded CPU is not active.
- *  - release_task() takes the task off the task list, and its last
- *    schedule comes after the walk. The walk does not find the task, and
- *    it was not on the departed list when the list was put back.
+ *
+ * release_task() can take a task off the task list before its last
+ * schedule. The walk would then miss it. So dl_task_unhash() puts a
+ * reaped deadline task on the list, while it is still in the class.
  *
  * A task can also depart after dl_clear_root_domains(), and before the
  * walk reaches it. Priority inheritance can deboost it, or it can die.
@@ -451,10 +453,12 @@ static void dl_task_count_bw(struct task_struct *p, int cpu)
 
 /*
  * Put @p on dl_departed_list, so that a rebuild keeps its bandwidth. @p
- * leaves SCHED_DEADLINE, or dies, before its 0-lag time. The root domain
- * of the CPU recorded with @p keeps the bandwidth of @p. Do nothing if @p
- * is on the list already, or if no CPU is recorded: no root domain counts
- * the bandwidth then. The caller holds the rq lock of @p.
+ * leaves SCHED_DEADLINE or dies before its 0-lag time, or release_task()
+ * reaps it. The root domain of the CPU recorded with @p keeps the
+ * bandwidth of @p. Do nothing if no CPU is recorded: no root domain counts
+ * the bandwidth then. If @p is on the list already, leave it there. If the
+ * last dl_clear_root_domains() left it out, count it now, unless the sched
+ * domains are being rebuilt. The caller holds the rq lock of @p.
  */
 static void dl_task_depart(struct task_struct *p)
 {
@@ -463,8 +467,26 @@ static void dl_task_depart(struct task_struct *p)
 
 	lockdep_assert_irqs_disabled();
 	guard(raw_spinlock)(&dl_departed_lock);
-	if (!list_empty(&dl_se->dl_departed_node) || dl_se->dl_bw_cpu < 0)
+	if (dl_se->dl_bw_cpu < 0)
 		return;
+	if (!list_empty(&dl_se->dl_departed_node)) {
+		/*
+		 * Count @p now if the last dl_clear_root_domains() left it
+		 * out: @p keeps its bandwidth until its 0-lag time. The clear
+		 * reads a task on the list without its locks. It can find @p
+		 * just dead, or out of the class. It then leaves @p out if an
+		 * earlier rebuild dropped the bandwidth of @p, or if its
+		 * recorded CPU is inactive.
+		 */
+		if (dl_se->dl_bw_gen != dl_bw_gen &&
+		    READ_ONCE(dl_se->dl_bw_skip_gen) == dl_bw_gen &&
+		    !dl_bw_rebuilding()) {
+			cpu = dl_task_count_cpu(p);
+			if (cpu < nr_cpu_ids)
+				dl_task_count_bw(p, cpu);
+		}
+		return;
+	}
 	/*
 	 * Count @p now if it departs after dl_clear_root_domains(), before
 	 * the walk of the task list reaches it, as the walk would have. See
@@ -483,9 +505,47 @@ static void dl_task_depart(struct task_struct *p)
 }
 
 /*
- * Take @p off dl_departed_list, if it is on it. @p comes back to the
- * deadline class. It keeps the CPU recorded with its bandwidth, and
- * releases that bandwidth when it leaves the class again.
+ * Put @p on dl_departed_list if it is a deadline task with a bandwidth.
+ * release_task() calls this before it takes @p off the task list, so
+ * that a rebuild still counts @p until its last schedule. That schedule,
+ * or the inactive timer after it, takes @p off the list. The caller holds
+ * tasklist_lock for writing: no walk of the task list runs meanwhile.
+ */
+void dl_task_unhash(struct task_struct *p)
+{
+	struct rq_flags rf;
+	struct rq *rq;
+
+	lockdep_assert_held_write(&tasklist_lock);
+	/*
+	 * release_task() calls this for every task. So return before the
+	 * locks while no task holds a bandwidth, or if @p holds none. No
+	 * admission can set dl_bw from here on: __sched_setscheduler()
+	 * admits under tasklist_lock for reading, and refuses a task whose
+	 * exit_state is set. exit_notify() set it under tasklist_lock for
+	 * writing, before this.
+	 */
+	if (!atomic_read(&dl_nr_bw_tasks) || !READ_ONCE(p->dl.dl_bw))
+		return;
+
+	/*
+	 * The release of the bandwidth can still clear dl_bw: test again.
+	 * Skip a task on the list already. It departed earlier, when it died
+	 * or left the class. A rebuild may have dropped its bandwidth since.
+	 * Counting it again here would put it in a root domain where it did
+	 * not run.
+	 */
+	rq = task_rq_lock(p, &rf);
+	if (dl_task(p) && dl_task_holds_bw(p) &&
+	    list_empty(&p->dl.dl_departed_node))
+		dl_task_depart(p);
+	task_rq_unlock(rq, p, &rf);
+}
+
+/*
+ * Take @p off dl_departed_list, if it is on it and has not exited. @p
+ * comes back to the deadline class. It keeps the CPU recorded with its
+ * bandwidth, and releases that bandwidth when it leaves the class again.
  *
  * A rebuild may have dropped the bandwidth while @p was departed. No root
  * domain counts it then, while @p runs in the class again. Count it on
@@ -508,7 +568,25 @@ static void dl_task_undepart(struct task_struct *p)
 	if (list_empty(&dl_se->dl_departed_node))
 		return;
 	guard(raw_spinlock)(&dl_departed_lock);
-	list_del_init(&dl_se->dl_departed_node);
+	/*
+	 * Keep a task that has exited on the list. It may be off the task list
+	 * already (dl_task_unhash()), and a rebuild must still count it.
+	 */
+	if (!p->exit_state) {
+		list_del_init(&dl_se->dl_departed_node);
+	} else if (dl_se->dl_bw_gen != dl_bw_gen && dl_bw_rebuilding()) {
+		/*
+		 * Mark @p one rebuild ahead, so that the coming
+		 * dl_clear_root_domains() counts it. The clear increments
+		 * dl_bw_gen, then counts @p. A boost brought back an exited
+		 * task whose bandwidth an earlier rebuild dropped. A deboost
+		 * can take @p out of the class, or @p can die, before the
+		 * clear ends this rebuild of the sched domains. Without the
+		 * mark, the clear would then skip that bandwidth, and the
+		 * walk would skip @p too.
+		 */
+		WRITE_ONCE(dl_se->dl_bw_skip_gen, dl_bw_gen + 1);
+	}
 	if (dl_se->dl_bw_gen != dl_bw_gen && !dl_bw_move_blocked(p)) {
 		unsigned int cpu = dl_task_count_cpu(p);
 
@@ -4764,9 +4842,9 @@ static void dl_add_task_root_domain(struct task_struct *p)
 		 * dl_bw_gen stays old, so its release removes nothing. A later
 		 * rebuild counts it again. So does the move of the task to an
 		 * active CPU. Mark the task, so that the move does not wait
-		 * for the end of the walk. A departed task is not left out:
-		 * the code below counts it on the CPU recorded, if that CPU
-		 * is active.
+		 * for the end of the walk. Leave a task on the departed list
+		 * to the code below: dl_clear_root_domains() already counted
+		 * it or marked it.
 		 */
 		WRITE_ONCE(p->dl.dl_bw_skip_gen, dl_bw_gen);
 		goto unlock;
@@ -4787,24 +4865,18 @@ static void dl_add_task_root_domain(struct task_struct *p)
 	if (p->dl.dl_bw_gen == dl_bw_gen)
 		goto unlock;
 	if (!list_empty(&p->dl.dl_departed_node)) {
-		int recorded = p->dl.dl_bw_cpu;
-
 		/*
-		 * A dead task that is not reaped yet can still be on the
-		 * departed list. Count it only if the clear wiped its
-		 * bandwidth: its dl_bw_gen is one less. The clear wiped it if
-		 * the task died after the clear. Count it in the root domain
-		 * of its recorded CPU, if that CPU is active. If that CPU is
-		 * not active, the clear dropped the bandwidth: skip it. If an
-		 * earlier rebuild dropped the bandwidth (an older dl_bw_gen),
-		 * the clear did not put it back. Its release removes nothing,
-		 * so skip it here too.
+		 * Count @p here if it runs in the class and has an active
+		 * CPU, even if an earlier rebuild dropped its bandwidth.
+		 * dl_clear_root_domains() counted the tasks on the list that
+		 * run in the class. But it reads a task without its locks,
+		 * and can leave out one that runs in the class. This walk
+		 * holds the pi_lock of @p. Skip a dead task: its last
+		 * schedule counts it in dl_task_depart() if its 0-lag time is
+		 * ahead, or releases its bandwidth.
 		 */
-		if (p->dl.dl_bw_gen != dl_bw_gen - 1)
+		if (cpu >= nr_cpu_ids || READ_ONCE(p->__state) == TASK_DEAD)
 			goto unlock;
-		if (recorded < 0 || !cpu_active(recorded))
-			goto unlock;
-		cpu = recorded;
 	} else if (READ_ONCE(p->__state) == TASK_DEAD && p->dl.dl_bw_cpu < 0) {
 		/*
 		 * Skip a dead task that is not on the departed list and has
@@ -4966,9 +5038,10 @@ void dl_rebuild_rd_accounting(void)
  * Clear every root domain before a rebuild of their accounting, and count
  * the rebuild in dl_bw_gen. Put back the bandwidth of their servers. Put
  * back the bandwidth of the tasks on dl_departed_list, which the walk of
- * the task list can miss. Put each in the root domain of the CPU recorded
- * for it, or drop it if that CPU is not active.
- * dl_add_task_root_domain() then adds the deadline tasks.
+ * the task list can miss. Count a task that still runs in the class on
+ * the CPU the walk would pick. Put a task out of the class in the root
+ * domain of the CPU recorded for it. If that CPU is not active, drop its
+ * bandwidth. dl_add_task_root_domain() then adds the deadline tasks.
  */
 static void dl_clear_root_domains(void)
 {
@@ -5003,23 +5076,60 @@ static void dl_clear_root_domains(void)
 	if (def_root_domain.visit_cookie != cookie)
 		dl_clear_root_domain(&def_root_domain);
 	list_for_each_entry(dl_se, &dl_departed_list, dl_departed_node) {
+		struct task_struct *p = dl_task_of(dl_se);
+
 		cpu = dl_se->dl_bw_cpu;
+		if (cpu < 0)
+			goto left_out;
+		/*
+		 * Count a task on the list that still runs in the class on
+		 * the CPU the walk would pick: the CPU recorded can be stale.
+		 * Count it even if an earlier rebuild dropped the bandwidth.
+		 * Such a task is a reaped task before its last schedule, or
+		 * an exited task that a boost brought back.
+		 *
+		 * dl_departed_lock nests inside the locks of the task, so
+		 * read the task without them (data_race()). The rebuild
+		 * keeps cpuset changes and hotplug out. sched_setaffinity()
+		 * takes cpuset_mutex only for a task with the
+		 * SCHED_DEADLINE policy, which a boost does not set. So the
+		 * mask of a boosted exited task can change meanwhile. The
+		 * CPU can then be wrong until the bandwidth is released,
+		 * the task moves, or the next rebuild.
+		 *
+		 * The read can also miss a boost or a death in progress,
+		 * and leave the task out. It is then counted later:
+		 *  - by the walk, if it runs in the class and is still on the
+		 *    task list;
+		 *  - by dl_task_undepart(), if a boost brings it back;
+		 *  - by dl_task_depart(), if it leaves the class or dies.
+		 */
+		if (data_race(dl_task(p)) && READ_ONCE(p->__state) != TASK_DEAD) {
+			cpu = data_race(dl_task_count_cpu(p));
+			if (cpu >= nr_cpu_ids)
+				goto left_out;
+			goto count;
+		}
 		/*
 		 * Skip bandwidth that an earlier rebuild dropped. It is not
 		 * counted now, and its release removes nothing
-		 * (dl_task_release_bw()).
+		 * (dl_task_release_bw()). Count it anyway if
+		 * dl_task_undepart() asked for it through dl_bw_skip_gen: a
+		 * boost brought an exited task back into the class.
 		 */
-		if (dl_se->dl_bw_gen != dl_bw_gen - 1)
+		if (dl_se->dl_bw_gen != dl_bw_gen - 1 &&
+		    dl_se->dl_bw_skip_gen != dl_bw_gen)
 			goto left_out;
 		/*
-		 * Drop the bandwidth of a task whose CPU is inactive.
+		 * Drop the bandwidth of a departed task whose CPU is inactive.
 		 * dl_bw_rebuild_begin() recorded another CPU if the root
 		 * domain that counted the task had an active one left. The
 		 * release then removes nothing. A boost of the task back into
 		 * the class counts it again (dl_task_undepart()).
 		 */
-		if (cpu < 0 || !cpu_active(cpu))
+		if (!cpu_active(cpu))
 			goto left_out;
+count:
 		dl_b = dl_bw_of(cpu);
 		raw_spin_lock(&dl_b->lock);
 		__dl_add(dl_b, dl_se->dl_bw, dl_bw_cpus(cpu));
@@ -5135,12 +5245,13 @@ static void switched_to_dl(struct rq *rq, struct task_struct *p)
 	cancel_inactive_timer(&p->dl);
 	/*
 	 * Take a departed task off the list when priority inheritance
-	 * boosts it back into the class before its 0-lag time, and keep
-	 * its recorded CPU. cancel_inactive_timer() above stopped the
-	 * release, so the task releases its bandwidth when it leaves the
-	 * class again. That release removes the bandwidth from the root
-	 * domain of the recorded CPU. If the task moved to another root
-	 * domain meanwhile, its next wakeup or migration there moves the
+	 * boosts it back into the class before its 0-lag time, unless it
+	 * has exited (dl_task_undepart()). Keep its recorded CPU.
+	 * cancel_inactive_timer() above stopped the release, so the task
+	 * releases its bandwidth when it leaves the class again. That
+	 * release removes the bandwidth from the root domain of the
+	 * recorded CPU. If the task moved to another root domain
+	 * meanwhile, its next wakeup or migration there moves the
 	 * bandwidth and the record, as for any deadline task. A rebuild
 	 * while it is boosted counts it like any deadline task, and
 	 * records the CPU it picks. (A policy change takes the task off
diff --git a/kernel/sched/syscalls.c b/kernel/sched/syscalls.c
index 0d392483cabb..de519cab7d19 100644
--- a/kernel/sched/syscalls.c
+++ b/kernel/sched/syscalls.c
@@ -651,6 +651,13 @@ int __sched_setscheduler(struct task_struct *p,
 			return retval;
 		dl_locked = true;
 		dl_accounting_lock();
+		/*
+		 * exit_notify() and release_task() take tasklist_lock for
+		 * writing. Hold it for reading, so that this admission runs
+		 * before or after them. The test of exit_state below then
+		 * refuses a task that has exited. See dl_task_unhash().
+		 */
+		read_lock(&tasklist_lock);
 	}
 
 	/*
@@ -761,6 +768,7 @@ int __sched_setscheduler(struct task_struct *p,
 		policy = oldpolicy = -1;
 		task_rq_unlock(rq, p, &rf);
 		if (dl_locked) {
+			read_unlock(&tasklist_lock);
 			dl_accounting_unlock();
 			cpuset_unlock();
 			dl_locked = false;
@@ -875,6 +883,7 @@ int __sched_setscheduler(struct task_struct *p,
 
 	if (pi) {
 		if (dl_locked) {
+			read_unlock(&tasklist_lock);
 			dl_accounting_unlock();
 			cpuset_unlock();
 		}
@@ -890,6 +899,7 @@ int __sched_setscheduler(struct task_struct *p,
 unlock:
 	task_rq_unlock(rq, p, &rf);
 	if (dl_locked) {
+		read_unlock(&tasklist_lock);
 		dl_accounting_unlock();
 		cpuset_unlock();
 	}
-- 
2.47.3

