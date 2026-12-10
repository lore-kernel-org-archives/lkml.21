Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=xCrrmugQJxGPiSLiynF9BxXBoi4ITzXBkC9cfRFXFNcO0dOrrjvdoUJ41T7SIuUAFv+6
	 TkLMwkal8puxVgZVCgNozR2nHswGDp9F2j1kyW6TiXLulz0yR9nNKDEpSK7gZhM6pb/p9
	 ifh/LniF1YFHmQmDIUkc9snt2a4eYATHVpxO7acHqNxGNrjYlNEgRMuwFgladlCbL1BXz
	 oaDKphH/Sit6NXIR9f2IEhbzRM4LlJkGGLRLvA8XYOQfkLc+CeB2jYezrynCrlU+SOw9V
	 +hQ6tPITUXwxml5P9u795vWoePoF0WA8Sn3OKQ3JKQUjqSN8zNpGsQplexnlF+J1Fiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=x9hpl7NvFSdzKIc+b/aSDdfWNMPLzzSllScJWZnixlQ=;
	b=lMKMH3hXEEwIuThafeCmZzb2xk8O2l6JZnBNfbiztDplW3hngZRIAb+Jwi78JikZ0tvU
	 tUMqJ4AU4CxKWmFnCvzEfkCljc+L181hPxp2VDDhD8vGxQALxl/3i004r0JKZicwuDGKi
	 DgNNsdeNa/RBhETjoHaRUygKpeP4EQpeuIKA1dbWeefSrP3W4uUZSaTDbtbPVgo8FzWO4
	 TVMP2ZGX6KgN7DXqjABFKdTrwqj3KsX5jBlKYQbQsdehGFczWdK4nxEMWE4N5OBNE9ADi
	 ZSulTGnYwVBz2ty/yzllgZ73cvHTLqrXAXVKYJ5RkYahFD3Tgns9Sb6s+JJdHfRjbrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWad3cHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DA4606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWad3cHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF86A1F00A07;
	Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929741;
	bh=x9hpl7NvFSdzKIc+b/aSDdfWNMPLzzSllScJWZnixlQ=;
	h=Date:From:To:Cc:Subject:References;
	b=lWad3cHi/dMBtEIh5aBf8E5XhLU0ZbRpPQA3bwDQSMZa2Fcx9bUFBD74/o6DknA6j
	 iNUEhfF8B6lC9Y+C9qBh5FqCp9oYIwUdXAlDeP1CmqrITcl0WoV8dPB742O7kGRbg8
	 vEGw0dRXbOeDYVVsI8dciKMqlIe0Kg67J7pBm5kwbiAQGB4cj348qCtZ5BmXW0BZ3e
	 WmPenaNmLPUlvgksBD1cvyZgShNP41/hudr4Ln11Tbh6nn23C4OyH7ZAG8z5Xx+TMR
	 7TO39A28OOxk9fVsrjZix1/SP9rHTtEN9jhgaBcJ3ODE6q8KMZB6nyDQTt4CbkDmzI
	 HWyOx/XrGDEIg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVl-00000004BDD-0NL4;
	Thu, 10 Dec 2026 14:09:01 -0500
Message-ID: <20261210190900.914033398@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:13 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrea Parri <parri.andrea@gmail.com>
Subject: [for-linus][PATCH 2/6] tracepoint: Defer static call switching for faultable tracepoints
References: <20261210190811.689824017@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Andrea Parri <parri.andrea@gmail.com>

Closing a perf event on a system call tracepoint can crash a task that
is entering a system call at the same time.  With perf and ftrace both
tracing system call entry, the task calls ftrace_syscall_enter() with
the perf probe's NULL data instead of its trace_array:

  BUG: kernel NULL pointer dereference, address: 0000000000000188
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP NOPTI
  CPU: 1 UID: 0 PID: 106 Comm: tpvictim Not tainted 7.4.0-rc5-dirty #4 PREEMPT(full)
  RIP: 0010:ftrace_syscall_enter+0x88/0x310
  Call Trace:
   <TASK>
   trace_syscall_enter+0x73/0xc0
   do_syscall_64+0x446/0x4f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

When a tracepoint ends up with a single probe (2 -> 1, or 1 -> 0 -> 1),
its static call is switched from __traceiter_*() to that probe.  Readers
load tp->funcs[0].data before the static call, so tp_rcu_cond_sync()
first makes sure that an RCU and a tracepoint_srcu grace period have
elapsed since the old data was replaced.

Since commit a363d27cdbc2 ("tracing: Allow system call tracepoints to
handle page faults"), system call tracepoints protect their probes with
RCU Tasks Trace only, and neither grace period waits for those readers.
A task preempted between the data load and the static call then resumes
into the new probe with the old data:

  CPU 0                                 CPU 1
  __do_trace_sys_enter()
    guard(rcu_tasks_trace)();
    __data = funcs[0].data;  // NULL
    <preempted>
                                        perf_trace_event_unreg()
                                          tracepoint_remove_func()
                                            tp_rcu_cond_sync();
                                            tracepoint_update_call();
    static_call(tp_func_sys_enter)(__data, ...);
      ftrace_syscall_enter(NULL, ...);

Commit 2e8a12b82c40 ("tracing: Fix syscall tracepoint use-after-free")
made release_probes() defer freeing old probe arrays until after an RCU
Tasks Trace grace period, but left the waits before a static call switch
unchanged.

Switch the static call of a faultable tracepoint to its single probe
only once an RCU Tasks Trace grace period has elapsed since tp->funcs
was last updated, and keep it on __traceiter_*() until then.
__traceiter_*() ignores the data it is passed and loads each probe
together with its data from the same tp->funcs entry.

A call_rcu_tasks_trace() callback queues a work item that makes the
switch under tracepoints_mutex.  The work item dereferences the
tracepoint, which stays valid: sys_enter and sys_exit, the only
faultable tracepoints, are built in.  If allocating the work item
fails, the static call stays on the iterator.

A tracepoint has at most one pending switch, so that switches cannot
pile up while a reader sleeps in a fault: an update of tp->funcs marks
it stale, and a stale switch waits for another grace period instead.

Marking the switch avoids comparing tp->funcs, because an old probe
array can be freed and a new one allocated at the same address.

Without CONFIG_HAVE_STATIC_CALL, readers always use the iterator, and
nothing is queued.

Waiting for an RCU Tasks Trace grace period in tp_rcu_cond_sync() would
also close the race, but under tracepoints_mutex.  System call probes
can sleep in their read-side sections while faulting in user memory,
and every tracepoint registration would then wait for the fault.  With
the work item, such a fault only delays the switch.

The splat above is from x86-64 with CONFIG_PREEMPT=y and a test-only
mdelay(), with preemption enabled, between the data load and the static
call.  A 1 -> 0 -> 1 sequence (perf, then a BPF raw tracepoint) crashes
the same way in bpf_trace_run2().  With this patch, neither crashes.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Link: https://patch.msgid.link/20261209130030.110787-2-parri.andrea@gmail.com
Fixes: a363d27cdbc2 ("tracing: Allow system call tracepoints to handle page faults")
Suggested-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/tracepoint.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 74 insertions(+), 3 deletions(-)

diff --git a/kernel/tracepoint.c b/kernel/tracepoint.c
index dffef52a807b..866b38f0d255 100644
--- a/kernel/tracepoint.c
+++ b/kernel/tracepoint.c
@@ -275,11 +275,78 @@ static void tracepoint_update_call(struct tracepoint *tp, struct tracepoint_func
 	/* Synthetic events do not have static call sites */
 	if (!tp->static_call_key)
 		return;
-	if (nr_func_state(tp_funcs) == TP_FUNC_1)
+	if (nr_func_state(tp_funcs) == TP_FUNC_1 && !tracepoint_is_faultable(tp))
 		func = tp_funcs[0].func;
 	__static_call_update(tp->static_call_key, tp->static_call_tramp, func);
 }
 
+/* Switch faultable tracepoints to a single probe after a Tasks Trace grace period */
+struct tp_switch {
+	struct rcu_head rcu;
+	struct work_struct work;
+	struct list_head list;
+	struct tracepoint *tp;
+	bool stale;			/* tp->funcs changed since queued */
+};
+
+/* At most one per tracepoint.  Protected by tracepoints_mutex */
+static LIST_HEAD(tp_switch_list);
+
+static void tp_switch_rcu(struct rcu_head *rcu)
+{
+	struct tp_switch *sw = container_of(rcu, struct tp_switch, rcu);
+
+	queue_work(system_dfl_wq, &sw->work);
+}
+
+static void tp_switch_work(struct work_struct *work)
+{
+	struct tp_switch *sw = container_of(work, struct tp_switch, work);
+	struct tracepoint *tp = sw->tp;
+	struct tracepoint_func *tp_funcs;
+
+	mutex_lock(&tracepoints_mutex);
+	tp_funcs = rcu_dereference_protected(tp->funcs, lockdep_is_held(&tracepoints_mutex));
+	if (nr_func_state(tp_funcs) != TP_FUNC_1) {
+		list_del(&sw->list);
+	} else if (sw->stale) {
+		sw->stale = false;
+		call_rcu_tasks_trace(&sw->rcu, tp_switch_rcu);
+		sw = NULL;
+	} else {
+		__static_call_update(tp->static_call_key, tp->static_call_tramp, tp_funcs[0].func);
+		list_del(&sw->list);
+	}
+	mutex_unlock(&tracepoints_mutex);
+	kfree(sw);
+}
+
+/* Called after each update of tp->funcs of a faultable tracepoint */
+static void tp_switch_queue(struct tracepoint *tp, struct tracepoint_func *tp_funcs)
+{
+	struct tp_switch *sw;
+
+	if (!IS_ENABLED(CONFIG_HAVE_STATIC_CALL) || !tp->static_call_key)
+		return;
+	list_for_each_entry(sw, &tp_switch_list, list) {
+		if (sw->tp == tp) {
+			sw->stale = true;
+			return;
+		}
+	}
+	if (nr_func_state(tp_funcs) != TP_FUNC_1)
+		return;
+	/* Without memory, the static call stays on the iterator. */
+	sw = kmalloc_obj(*sw);
+	if (!sw)
+		return;
+	sw->tp = tp;
+	sw->stale = false;
+	INIT_WORK(&sw->work, tp_switch_work);
+	list_add(&sw->list, &tp_switch_list);
+	call_rcu_tasks_trace(&sw->rcu, tp_switch_rcu);
+}
+
 /*
  * Add the probe function to a tracepoint.
  */
@@ -319,7 +386,7 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		 * 1->0->1 transition sequence.
 		 */
 		tp_rcu_cond_sync(TP_TRANSITION_SYNC_1_0_1);
-		/* Set static call to first function */
+		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		/* Both iterator and static call handle NULL tp->funcs */
 		rcu_assign_pointer(tp->funcs, tp_funcs);
@@ -348,6 +415,8 @@ static int tracepoint_add_func(struct tracepoint *tp,
 		break;
 	}
 
+	if (tracepoint_is_faultable(tp))
+		tp_switch_queue(tp, tp_funcs);
 	release_probes(tp, old);
 	return 0;
 }
@@ -401,7 +470,7 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		if (tp_funcs[0].data != old[0].data)
 			tp_rcu_get_state(TP_TRANSITION_SYNC_N_2_1);
 		tp_rcu_cond_sync(TP_TRANSITION_SYNC_N_2_1);
-		/* Set static call to first function */
+		/* Set static call to first function, unless faultable */
 		tracepoint_update_call(tp, tp_funcs);
 		break;
 	case TP_FUNC_2:		/* N->N-1 (N>2) */
@@ -419,6 +488,8 @@ static int tracepoint_remove_func(struct tracepoint *tp,
 		WARN_ON_ONCE(1);
 		break;
 	}
+	if (tracepoint_is_faultable(tp))
+		tp_switch_queue(tp, tp_funcs);
 	release_probes(tp, old);
 	return 0;
 }
-- 
2.53.0
