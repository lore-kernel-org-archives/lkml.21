Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=f/wYAWVI1VWggnsPxoVvUZuMeMqhQ95W3SvR9CjkR+Qm7MxNKBr+XSdwyY7aGubfxx2M
	 e73S/fcdovxcrzhw8MTTGwDFx/puKgxIjtA3dx6Io7MOBJS+IR2/PMu6fFcz/ThS+tckx
	 VANo4OkuG8G2YbdOizsqbVCOnuoo/2l3i1YZf0ZoNJI0A5DHzxVTGhjkQoYSlSV0216Ig
	 ebAd05Ycy6RDGZaSatC/57X0nOBkQ8Qfzadbi9WsrNzxlJd9DoOr/CDM/RaIKoB7VCzQl
	 sKaWBUL8d5g+VcoNJZJQjZXZsoG0O4dEf6kneXi/CAUeyztdVL4dl+vTOZIeejhMOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=FuY8Xy6uQOqAW1UCeF34HiHcuVJOcyfhaCAG3XPlc3E=;
	b=aaPv4iXk507Q5j/hGZKPy4fEzJbFJF8MILaKfmBIiEb6TBxIVJKqv1ebHu6unoKeA6Fq
	 OfnPqHyIlKirk+zxTK5mc/kQgOcJn/Z/9RWfAsE7jDkfP4xsPtcih6WIt1pucKN3Y6bcl
	 boyZvJ8UnwNrU0hOimy7fRBLLYXbwTs3riLcox4wqZWcecJyOV1OsIE9xQNSBGhxitw/D
	 wizyE7dPs5ysiPidQuONb8TJS0g1v5d8AA57fmrVkUvvqcg7u2+GBupqk4Z2L7VTmemiv
	 lsnphZ5QXzVk4txZT46z9TAm/635qRBsGQk6P2D79WBUYI0FiPsAr5j/H3guBkhUxaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhxjvHdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB26D606A687
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhxjvHdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0E31F00A14;
	Thu, 10 Dec 2026 19:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929742;
	bh=FuY8Xy6uQOqAW1UCeF34HiHcuVJOcyfhaCAG3XPlc3E=;
	h=Date:From:To:Cc:Subject:References;
	b=ZhxjvHdZrz2XIVYTGLiHlEe4rkOaOVnQjYMC3a+030MVk+MI76VJ4gPMDcUR+TVA1
	 JckriNIr+cJl8iORkVFJk5JvWoHRdJldZ3fqSEvItvQ0nW0Rcc6QB3zYdEIWX3ClP4
	 +oOwuTivP08tkjQXsseuyyBmcOjbdsvja5cJ4pHF6zDG6hnbP+R4opM/Azf8SQvMJT
	 zgYi7E8u/jgQ8Is3usr44zASwaszsoPsasz2+PUKEu7GUnWb090VO655s9sRK6kzWN
	 0cWDOR+uCiGo2PeO9HJDInuzJFnOW8SwC3ztU/iCfI6s5PKxBpLxegl8Dp5M+7S7X5
	 OGDhjwzjinxSA==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVl-00000004BFY-3eFr;
	Thu, 10 Dec 2026 14:09:01 -0500
Message-ID: <20261210190901.695704904@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:17 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>
Subject: [for-linus][PATCH 6/6] tracing/probes: Guard kprobe and fprobe dispatchers with
 tracepoint_srcu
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

Since commit a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of
__DO_TRACE_CALL() with SRCU-fast"), tracepoint_synchronize_unregister()
waits only on rcu_tasks_trace and tracepoint_srcu, and no longer waits
for a standard RCU grace period.

However, kprobe, kretprobe, fentry, and fexit event dispatchers still
execute only under standard RCU protection. Because
trace_probe_remove_file() only unlinks and defers freeing the link
without an inline synchronize_rcu() since commit a6ed2aee5464
("tracing: Switch to kvfree_rcu() API"), teardown paths that
synchronize via tracepoint_synchronize_unregister() -- such as
event_trace_del_tracer(), __ftrace_clear_event_pids(),
trigger_data_free(), and perf_trace_event_unreg() -- can free
trace_array (file->tr), ring buffers, PID filter lists, trigger data,
or perf state while a kprobe or fprobe handler is running.

Guard the kprobe, kretprobe, fentry, and fexit dispatchers with
guard(srcu_fast_notrace)(&tracepoint_srcu) so that probe execution is
synchronized with tracepoint_synchronize_unregister() while keeping
standard RCU protection for RCU-freed objects and avoiding an inline
synchronize_rcu() in trace_probe_remove_file().

Before entering tracepoint_srcu (which uses SRCU-fast and relies on
synchronize_rcu() instead of a read-side smp_mb()), verify that
rcu_is_watching() and cpu_online(raw_smp_processor_id()) are true so
probes hitting functions in RCU-idle regions or after
rcutree_report_cpu_dead() do not race with synchronize_srcu().

NOTE: Uprobe and uretprobe dispatchers are intentionally not guarded
with tracepoint_srcu: all callers in kernel/events/uprobes.c already
hold rcu_read_lock_trace(), which tracepoint_synchronize_unregister()
waits on via synchronize_rcu_tasks_trace(), and uprobe handlers perform
faultable user-memory accesses and sleepable BPF execution that must
not stall non-faultable tracepoint_srcu grace periods.

Also update the stale synchronization comments in disable_trace_kprobe(),
disable_trace_fprobe(), and disable_trace_eprobe().

Link: https://patch.msgid.link/20261210003246.83683-1-mhiramat@kernel.org
Fixes: a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_eprobe.c |  5 ++++-
 kernel/trace/trace_fprobe.c | 24 ++++++++++++++++++------
 kernel/trace/trace_kprobe.c | 21 ++++++++++++++++-----
 kernel/trace/trace_probe.h  | 11 +++++++++++
 4 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c10..7ea0d0189a83 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -711,7 +711,10 @@ static int disable_trace_eprobe(struct trace_event_call *call,
 	for_each_trace_eprobe_tp(ep, tp)
 		disable_eprobe(ep, file->tr);
 
-	/* Synchronization is done in below function. */
+	/*
+	 * disable_eprobe() synchronizes via tracepoint_synchronize_unregister(),
+	 * and trace_probe_remove_file() only unlinks and defers freeing link.
+	 */
 	trace_probe_remove_file(tp, file);
 
 	return 0;
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 9ab0871a6461..0b8af2c22363 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -519,9 +519,14 @@ static int fentry_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
 	int ret = 0;
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fentry_trace_func(tf, entry_ip, fregs);
 
@@ -538,8 +543,13 @@ static void fexit_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
+
+	if (!trace_probe_can_trace())
+		return;
 
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fexit_trace_func(tf, entry_ip, ret_ip, fregs, entry_data);
 #ifdef CONFIG_PERF_EVENTS
@@ -1530,10 +1540,12 @@ static int disable_trace_fprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 1dd6a6942eb7..50c94e7d7358 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -437,10 +437,12 @@ static int disable_trace_kprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
@@ -1834,11 +1836,16 @@ static int kprobe_register(struct trace_event_call *event,
 static int kprobe_dispatcher(struct kprobe *kp, struct pt_regs *regs)
 {
 	struct trace_kprobe *tk = container_of(kp, struct trace_kprobe, rp.kp);
-	unsigned int flags = trace_probe_load_flag(&tk->tp);
+	unsigned int flags;
 	int ret = 0;
 
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kprobe_trace_func(tk, regs);
 #ifdef CONFIG_PERF_EVENTS
@@ -1867,6 +1874,10 @@ kretprobe_dispatcher(struct kretprobe_instance *ri, struct pt_regs *regs)
 	tk = container_of(rp, struct trace_kprobe, rp);
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
 	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kretprobe_trace_func(tk, ri, regs);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index aecc9f24951d..942429427a7e 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -312,6 +312,17 @@ static inline bool trace_probe_is_enabled(struct trace_probe *tp)
 	return trace_probe_test_flag(tp, TP_FLAG_TRACE | TP_FLAG_PROFILE);
 }
 
+/*
+ * Check that this CPU is tracked by RCU before entering SRCU-fast
+ * (tracepoint_srcu) or RCU read-side critical sections. Checking
+ * cpu_online() is also required because rcutree_report_cpu_dead()
+ * leaves CT_RCU_WATCHING set after removing the CPU from RCU masks.
+ */
+static nokprobe_inline bool trace_probe_can_trace(void)
+{
+	return likely(rcu_is_watching() && cpu_online(raw_smp_processor_id()));
+}
+
 static inline const char *trace_probe_name(struct trace_probe *tp)
 {
 	return trace_event_name(&tp->event->call);
-- 
2.53.0
