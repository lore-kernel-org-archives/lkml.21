Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000373;
	b=ECG98wPfrqm6MEz6a7AX24TPUaWmypRtIIpMWYLiLMLzrrKBvwVcz7Y6ChlpIRqC4ZXX
	 qy8Sz1ME25q9z+KJfUeEZaqXlvkUOL2vgsyXjllMVl8l66Fkpa6iZj2CMm/sWFHprGzcc
	 bYDuuUNfVb1By2C0tOblUC+VX2RzOp/qQq9W3WuSxgw7nFkxac2xLQhWj3/qBNXa/m8ma
	 mgcD6wxAgMUSzMS2rofUh6eL6BlC4ouHO6W2bSrcaxLsH6GUDfUEyVfepDafcEH+SfaGW
	 5j49vWDEI849hxX77yZT4KJo+AQFEoPlBGIr93S0jOQxvzARtbJW4bsd/cucyoK71Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000373;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=s3z+1vCel1xIsNAox5GEx7IujwYaYMJ6U58rhSyPTdo=;
	b=SklpiTbXsYJ4bgFIliggl7e5dGLda+EqLIN/ig7z8bkkLbnYtYsP9mF1BLk7JWLD/McH
	 EVa4jk3M07e/55F50pjY9NjzNN7frshYuGnCqHYZHUIbXKIK9nj4tjUCbBJWON9fjp0ny
	 J31+XykBMS9Ci94mUjJ7JnHkE/eXs+iKQKV9b0tX3pqrUAv3+ASFHsv5qC1cwgpda5K/2
	 BO/TPeziDHjXwykGGEh69vihZq1kHGaRTnYGwRMVYo3mH28ASd/ALkPSOJASbZAfhLZnC
	 Vj6p3AWhUQ6RMeIJgb2g0Gn9pXs6OXf6lUK+2DM6AG2CBaT4D5mSvYL6iuYZJtJFFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=e2y0q1Lv;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5328606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5328606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=e2y0q1Lv
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 789CC160A27;
	Fri, 11 Dec 2026 14:46:04 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 440582000E;
	Fri, 11 Dec 2026 14:46:02 +0000 (UTC)
Date: Fri, 11 Dec 2026 09:46:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrea Parri <parri.andrea@gmail.com>, Antoine Tenart <atenart@kernel.org>,
 Bin Luo <luob87709@gmail.com>, David Carlier <devnexen@gmail.com>, Vincent
 Donnefort <vdonnefort@google.com>, Zhenwen Liang <zhenwenliang@google.com>
Subject: [GIT PULL] tracing: Fixes for v7.4
Message-ID: <20261211094600.1851bf87@gandalf.local.home>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 440582000E
X-Stat-Signature: rqzsbtpxdpw7dif5u7az66hu6kria193
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX197xVQk7W+olsXUmjwtqcXO+wjlBbrLVSQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=s3z+1vCel1xIsNAox5GEx7IujwYaYMJ6U58rhSyPTdo=; b=e2y0q1LvXr1dmSUOhlpNm5SJJb2VvUozhyojcPXc+am8vEujhpufabhIgFTjCCLllhFR/V7L6g42ddXT+0V84BiM42W49/KPCooiNg5liyaY8czxQFk8YPGlXy0d7X0T/j2pK2lE+RkmTfvO0y4m73wn5ARYLKPUNWnF3UyUIW4=
X-HE-Tag: 1797000362-237207
X-HE-Meta: U2FsdGVkX1+KGzlXDyEtDRR0aK//eIWN8Pm/wwwG5yztGvofKXxp3jAu5zbH1R4q0dBvSpg15dSZl3yDtBw5feZyhDhQUC6oCz0ZWnjxR3j0e9fmLKv4qVaW3/aG4AfBYuyyeWSQe+DM2gJY5kFN5gEOL/iyGc/R4Ak3YOCeLDAcgz8sVEvGK7qnczA+AXPteUL0b/ZPGx6bys/kYt7MPNE+UFj1IcnIgWShQpLuZxIwCfgfWOogGLjYtyBTtM0cCFw1SWiR1SdnfFzbI5ATeJlLrhcozOsL1MmiOQecVz4/qUMYzuBzLdK7HaPFA2HQrpmTzu1G9BQWy9JWUGyitW2ig0Nx/n6HSEYXL+XeFIQjRzT9h/Xlrg==


Linus,

tracing fixes for v7.4:

- Do not cache event across splice system calls

  When reading the trace_pipe file via splice(), the last event is saved in
  the iterator descriptor. This is fine for the non destructive reads of the
  trace file, but for trace_pipe, the data is consumed and the event is
  immediately stale. Reading this can cause a use after free issue.

- Defer static call tracing updates for faultable tracepoints

  The faultable tracepoints are protected by rcu_tasks_trace but updates
  from the static call to switch from directly calling the tracepoint
  single function callback to the iterator is done with RCU and SRCU. This
  leaves a race window where the wrong single function callback can be
  accessing the data from another single function callback when switching
  what gets called by the tracepoint, leaving corrupted data.

  When switching to a single callback for faultable tracepoints, delay the
  updates until after the rcu_tasks_trace has finished and have a way to
  detect under the tracepoints_mutex that the tracepoint callback is still
  valid.

- Add proper memory barriers for var_set variable in histogram mappings

  The updates to the histogram mappings have a var_set variable that gets
  updated locklessly with its associated vars[] variable. But the update
  isn't memory ordered with protection. Use smp_store_release() and
  smp_load_acquire() to make sure the updates are properly ordered.

- Sync and disable fsnotify when removing a trace instance

  If a process has set a inotify on the tracing_max_latency or snapshot
  files and the instance they belong in is removed, there's a small race
  window where the trace_array descriptor can be freed before the inotify
  triggers its work queue.

  Synchronize and cancel any work being done from the fsnotify code before
  removing the instance.

- Fix a race between a kprobe execution and its associated file removed

  There's a race between the kprobe's event file being removed and the
  execution of the kprobe's callback that may reference it. The probe itself
  is freed via RCU, but the file it references is not. As the caller of the
  code that frees the kprobe frees the link right after it returns, a
  reference is needed to be on the tracefs file to keep it from being
  removed immediately.

  When the kprobe is attached to a tracefs file, increment its ref via
  event_file_get(), and then replace the kvfree_rcu_mightsleep() on the
  kprobe with a call_rcu() that calls a function that then does a
  event_file_put() before the freeing of the kprobe. This delays the freeing
  of the file that might be referenced until after all the handlers of that
  kprobe have completed.

- Guard kprobe and fprobe dispatches with tracepoint_srcu

  Currently kprobe and fprobe events use normal RCU to protect itself.
  But they are tied with the tracepoint logic and should use the
  tracepoint_srcu for its protection as well so that probe events
  synchronize properly with tracepoints.

- Fix ring-buffer corruption from stale reader head pointer

  The way the writer moves the head page forward is to replace the head
  marker with an update pointer and then set the next head page with a new
  head pointer. When the reader needs to swap out the new head page, it
  starts at the page it last took and scans the buffer looking for the
  head page.  When it finds it, it swaps it out with a blank page. The
  issue is where the reader starts. It starts at the last location it
  swapped out.  If that location is after the update and before the new
  head page (caused by an interrupt preempting a current writer and fills
  the buffer many pages with new events). The reader may swap the new page
  out which will corrupt the ring buffer.

  Fix this by instead of setting the new head with the HEAD flag that the
  reader may mistakenly think is the current head, set it with the UPDATE
  flag too. This will keep the reader from swapping it (and even skipping
  over it). The outer commit writer (the one that was interrupted) will
  update this page's flag from HEAD|UPDATE to just HEAD, making it the
  current head that the reader may now swap.

- Mark TRACE_SYSTEM_STRING as __maybe_unused

  The trace events have a string created to represent their systems, but
  the DECLARE_TRACE() macro doesn't use it and only creates a tracepoint
  with no tracefs event. If a trace file only has DECLARE_TRACE() macros,
  the compiler will complain that the system string was created but not
  used.

  Mark it as __maybe_unused.


Please pull the latest trace-v7.4-rc6 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-v7.4-rc6

Tag SHA1: 4083299076304556196a1d7f23e59af2ba0dd1bc
Head SHA1: a7d4471f85bf2a01dc6f1c21c6eef79014b7c75d


Andrea Parri (1):
      tracepoint: Defer static call switching for faultable tracepoints

Antoine Tenart (1):
      tracing/probes: Fix race between probe execution and event file removal

Bin Luo (1):
      tracing: Sync and disable fsnotify_work before removing trace instance

David Carlier (1):
      tracing: Do not cache the event across trace_pipe splice calls

Masami Hiramatsu (Google) (1):
      tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu

Vincent Donnefort (2):
      ring-buffer: Let the reader spin on head page update
      tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused

Zhenwen Liang (1):
      tracing: Order var_set against the variable value in tracing_map

----
 include/trace/stages/init.h   |  4 +--
 kernel/trace/ring_buffer.c    | 76 ++++++++++++++++++++++++++++++++----------
 kernel/trace/trace.c          | 18 +++++++---
 kernel/trace/trace.h          |  2 ++
 kernel/trace/trace_eprobe.c   |  5 ++-
 kernel/trace/trace_fprobe.c   | 24 ++++++++++----
 kernel/trace/trace_kprobe.c   | 21 +++++++++---
 kernel/trace/trace_probe.c    | 11 ++++++-
 kernel/trace/trace_probe.h    | 12 +++++++
 kernel/trace/trace_snapshot.c | 13 +++++++-
 kernel/trace/tracing_map.c    |  8 +++--
 kernel/tracepoint.c           | 77 +++++++++++++++++++++++++++++++++++++++++--
 12 files changed, 227 insertions(+), 44 deletions(-)
---------------------------
diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e..13176d7c1954 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index bdd010fa5cf7..cbf507b457d7 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1307,6 +1307,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_normalize_time_stamp);
 #define RB_PAGE_NORMAL		0UL
 #define RB_PAGE_HEAD		1UL
 #define RB_PAGE_UPDATE		2UL
+#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
 
 
 #define RB_FLAG_MASK		3UL
@@ -1456,6 +1457,15 @@ static int rb_head_page_set_head(struct ring_buffer_per_cpu *cpu_buffer,
 				old_flag, RB_PAGE_HEAD);
 }
 
+static int rb_head_page_set_head_update(struct ring_buffer_per_cpu *cpu_buffer,
+					struct buffer_page *head,
+					struct buffer_page *prev,
+					int old_flag)
+{
+	return rb_head_page_set(cpu_buffer, head, prev,
+				old_flag, RB_PAGE_HEAD_UPDATE);
+}
+
 static int rb_head_page_set_normal(struct ring_buffer_per_cpu *cpu_buffer,
 				   struct buffer_page *head,
 				   struct buffer_page *prev,
@@ -3709,18 +3719,23 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
 				       RB_PAGE_HEAD);
 
+	/* We have interrupted an update */
+	if (type == RB_PAGE_HEAD_UPDATE)
+		type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
+					       RB_PAGE_HEAD_UPDATE);
+
 	/*
 	 * type can be one of four:
-	 *  NORMAL - an interrupt already moved it for us
-	 *  HEAD   - we are the first to get here.
-	 *  UPDATE - we are the interrupt interrupting
-	 *           a current move.
-	 *  MOVED  - a reader on another CPU moved the next
-	 *           pointer to its reader page. Give up
-	 *           and try again.
+	 *  NORMAL      - an interrupt already moved it for us
+	 *  HEAD	- we are the first to get here.
+	 *  UPDATE |    - we are the interrupt interrupting a current move
+	 *  HEAD_UPDATE
+	 *  MOVED	- a reader on another CPU moved the next pointer to its
+	 *		  reader page. Give up and try again.
 	 */
 
 	switch (type) {
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_HEAD:
 		/*
 		 * We changed the head to UPDATE, thus
@@ -3783,8 +3798,8 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	new_head = next_page;
 	rb_inc_page(&new_head);
 
-	ret = rb_head_page_set_head(cpu_buffer, new_head, next_page,
-				    RB_PAGE_NORMAL);
+	ret = rb_head_page_set_head_update(cpu_buffer, new_head, next_page,
+					   RB_PAGE_NORMAL);
 
 	/*
 	 * Valid returns are:
@@ -3795,7 +3810,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 *               the page forward again.
 	 */
 	switch (ret) {
-	case RB_PAGE_HEAD:
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_NORMAL:
 		/* OK */
 		break;
@@ -3809,7 +3824,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 * set the head up, then more interrupts came in
 	 * and moved it again. When we get back here,
 	 * the page would have been set to NORMAL but we
-	 * just set it back to HEAD.
+	 * just set it back to HEAD_UPDATE.
 	 *
 	 * How do you detect this? Well, if that happened
 	 * the tail page would have moved.
@@ -3826,15 +3841,11 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 		    buffer_tail_page != next_page)
 			rb_head_page_set_normal(cpu_buffer, new_head,
 						next_page,
-						RB_PAGE_HEAD);
+						RB_PAGE_HEAD_UPDATE);
 	}
 
-	/*
-	 * If this was the outer most commit (the one that
-	 * changed the original pointer from HEAD to UPDATE),
-	 * then it is up to us to reset it to NORMAL.
-	 */
-	if (type == RB_PAGE_HEAD) {
+	/* If this commit set the UPDATE link, reset it to NORMAL */
+	if (type == RB_PAGE_HEAD || type == RB_PAGE_HEAD_UPDATE) {
 		ret = rb_head_page_set_normal(cpu_buffer, next_page,
 					      tail_page,
 					      RB_PAGE_UPDATE);
@@ -3843,6 +3854,35 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 			return -1;
 	}
 
+	/*
+	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
+	 * to HEAD, effectively releasing the reader.
+	 */
+	if (type == RB_PAGE_HEAD) {
+		struct buffer_page *prev_page = next_page;
+
+		while (1) {
+			/* Interrupts might have moved the head further */
+			while (!rb_is_head_page(new_head, &prev_page->list)) {
+				prev_page = new_head;
+				rb_inc_page(&new_head);
+				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
+					return -1;
+			}
+
+			/* Try to release the reader */
+			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
+						    RB_PAGE_HEAD_UPDATE);
+			if (ret == RB_PAGE_HEAD_UPDATE)
+				break;
+			if (ret == RB_PAGE_NORMAL)
+				continue;
+
+			RB_WARN_ON(cpu_buffer, 1);
+			return -1;
+		}
+	}
+
 	return 0;
 }
 
diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bfe405f1fbe9..f3d603b80a6e 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5627,14 +5627,20 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -5658,6 +5664,8 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);
@@ -8710,6 +8718,7 @@ static int trace_array_create_dir(struct trace_array *tr)
 	ret = __update_tracer(tr);
 	if (ret) {
 		event_trace_del_tracer(tr);
+		trace_destroy_maxlat_file(tr);
 		tracefs_remove(tr->dir);
 		return ret;
 	}
@@ -8945,6 +8954,7 @@ static int __remove_instance(struct trace_array *tr)
 	event_trace_del_tracer(tr);
 	ftrace_clear_pids(tr);
 	ftrace_destroy_function_files(tr);
+	trace_destroy_maxlat_file(tr);
 	tracefs_remove(tr->dir);
 	free_percpu(tr->last_func_repeats);
 	free_trace_buffers(tr);
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 0211db62d6a1..eb82962fda7b 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -895,6 +895,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 void trace_create_maxlat_file(struct trace_array *tr,
 			      struct dentry *d_tracer);
+void trace_destroy_maxlat_file(struct trace_array *tr);
 #else
 static inline bool tracer_uses_snapshot(struct tracer *tracer)
 {
@@ -902,6 +903,7 @@ static inline bool tracer_uses_snapshot(struct tracer *tracer)
 }
 static inline void trace_create_maxlat_file(struct trace_array *tr,
 					    struct dentry *d_tracer) { }
+static inline void trace_destroy_maxlat_file(struct trace_array *tr) { }
 #endif
 
 void trace_last_func_repeats(struct trace_array *tr,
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
diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index cff55dcae36f..c249256dea80 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -2812,6 +2812,7 @@ int trace_probe_add_file(struct trace_probe *tp, struct trace_event_file *file)
 		return -ENOMEM;
 
 	link->file = file;
+	event_file_get(file);
 	INIT_LIST_HEAD(&link->list);
 	list_add_tail_rcu(&link->list, &tp->event->files);
 	trace_probe_set_flag(tp, TP_FLAG_TRACE);
@@ -2831,6 +2832,14 @@ struct event_file_link *trace_probe_get_file_link(struct trace_probe *tp,
 	return NULL;
 }
 
+static void free_link_rcu(struct rcu_head *rcu)
+{
+	struct event_file_link *link = container_of(rcu, struct event_file_link, rcu);
+
+	event_file_put(link->file);
+	kvfree(link);
+}
+
 int trace_probe_remove_file(struct trace_probe *tp,
 			    struct trace_event_file *file)
 {
@@ -2841,7 +2850,7 @@ int trace_probe_remove_file(struct trace_probe *tp,
 		return -ENOENT;
 
 	list_del_rcu(&link->list);
-	kvfree_rcu_mightsleep(link);
+	call_rcu(&link->rcu, free_link_rcu);
 
 	if (list_empty(&tp->event->files))
 		trace_probe_clear_flag(tp, TP_FLAG_TRACE);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index d1fb3520700f..942429427a7e 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -281,6 +281,7 @@ struct trace_probe {
 struct event_file_link {
 	struct trace_event_file		*file;
 	struct list_head		list;
+	struct rcu_head			rcu;
 };
 
 static inline unsigned int trace_probe_load_flag(struct trace_probe *tp)
@@ -311,6 +312,17 @@ static inline bool trace_probe_is_enabled(struct trace_probe *tp)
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
diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 72b8e6803144..1d1edebf6f3f 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -382,7 +382,7 @@ late_initcall_sync(latency_fsnotify_init);
 
 void latency_fsnotify(struct trace_array *tr)
 {
-	if (!fsnotify_wq)
+	if (!fsnotify_wq || !tr->d_max_latency)
 		return;
 	/*
 	 * We cannot call queue_work(&tr->fsnotify_work) from here because it's
@@ -408,6 +408,17 @@ void trace_create_maxlat_file(struct trace_array *tr,
 					      &tracing_max_lat_fops);
 }
 
+void trace_destroy_maxlat_file(struct trace_array *tr)
+{
+#ifdef LATENCY_FS_NOTIFY
+	if (tr->d_max_latency) {
+		irq_work_sync(&tr->fsnotify_irqwork);
+		disable_work_sync(&tr->fsnotify_work);
+	}
+#endif
+	tr->d_max_latency = NULL;
+}
+
 /*
  * Copy the new maximum trace into the separate maximum-trace
  * structure. (this way the maximum trace is permanently saved,
diff --git a/kernel/trace/tracing_map.c b/kernel/trace/tracing_map.c
index d7922f40dbe2..035527f991d9 100644
--- a/kernel/trace/tracing_map.c
+++ b/kernel/trace/tracing_map.c
@@ -71,7 +71,8 @@ u64 tracing_map_read_sum(struct tracing_map_elt *elt, unsigned int i)
 void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
 {
 	atomic64_set(&elt->vars[i], n);
-	elt->var_set[i] = true;
+	/* Pairs with smp_load_acquire() in tracing_map_var_set() */
+	smp_store_release(&elt->var_set[i], true);
 }
 
 /**
@@ -85,7 +86,8 @@ void tracing_map_set_var(struct tracing_map_elt *elt, unsigned int i, u64 n)
  */
 bool tracing_map_var_set(struct tracing_map_elt *elt, unsigned int i)
 {
-	return elt->var_set[i];
+	/* Pairs with smp_store_release() in tracing_map_set_var() */
+	return smp_load_acquire(&elt->var_set[i]);
 }
 
 /**
@@ -121,7 +123,7 @@ u64 tracing_map_read_var(struct tracing_map_elt *elt, unsigned int i)
  */
 u64 tracing_map_read_var_once(struct tracing_map_elt *elt, unsigned int i)
 {
-	elt->var_set[i] = false;
+	WRITE_ONCE(elt->var_set[i], false);
 	return (u64)atomic64_read(&elt->vars[i]);
 }
 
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
