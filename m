Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586597;
	b=GvxjGG6eKDagIsQMAZd4SVwrMrsfPXvfqsNq9sDBZYTb+b+38nc4KeYxrmiVFkP7+NHr
	 h061Y3ZjDAeEYO39Qlg6DMEbY6Pfy2y8A8kpYfZcE/318IsnA/9O6UDXOcZb9dFBAK0o2
	 aH0A/+wrKuRl3zHTLD/uI4e8RChMhHWP+NfNI8SOlaVOi1XCXdjQNNhYnX3VqpbLSf7Es
	 /qVDNC5CT5XIfvyjJ/G1tKM+NMuJkym7zE7Q9Wh1PyQNxfJx/IzkyTgAK6ooFaGXKry/v
	 t6z2yVg93PxkFo6aEoJsivu+bIfcizTaKqDvJ26JF5SXtnM5ypng+6tnv6iTYaY9Rqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586597;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Stat-Signature:X-Spam-Status:
	 X-Session-Marker:X-Session-ID:DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=fd2Pd86uDRkkk2txE0x05aywFO/LX8DMctO51y13yFw=;
	b=yKZZnHxsaserFp+RgSuY0ykhp+ONnIJ8xuqdRi94I+amg3oYAGhDD4AdWAWyKPIgxMXS
	 Nxw1r3OnrXfTNEuXwIW4GxwsrsxzdBbJokr8QE44M8KgwHkKHGlu8H/ndbKr75xbwGk4f
	 NHyhR6kKWpFK6u9Qtigc+xIzR7lkN+Y5tp6hzMXIfpeI4/fdjo7XI/FcwX+kW/hm8jqGi
	 5Bi54iACr9lzAiDO+VReiW6BCIc0DcqG788JjI8YufGfsmV+dzxR7rXket3ib+lHTpTlt
	 53rGWvjfuWyaWwaP2V5eSr2UKFGE/HLy3Z2nxf9bDkyTAIwBqTZiknzSD3zqSg9JTAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cJnP4EU3;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9DC606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=cJnP4EU3
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2DCFB8076F;
	Sun,  6 Dec 2026 19:49:54 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 09D7F8000E;
	Sun,  6 Dec 2026 19:49:51 +0000 (UTC)
Date: Sun, 6 Dec 2026 14:49:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Andrew Morton
 <akpm@linux-foundation.org>, David Carlier <devnexen@gmail.com>, Lee Jones
 <lee@kernel.org>, "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [GIT PULL] tracing: Fixes for v7.4
Message-ID: <20261206144950.1ec89b00@gandalf.local.home>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 09D7F8000E
X-Stat-Signature: zjqrn9kx455mewg8xhp5cbk6mis6rt1y
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+UYKxipt21l9DcwtLjn0gQz4PBv/xB8Bw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=fd2Pd86uDRkkk2txE0x05aywFO/LX8DMctO51y13yFw=; b=cJnP4EU3100qx2Oy8kkZAiJTnXE8YsBqyI9IINtRTyHOgodxcz2Q++uIVMAAjdKuTECkaWyZX/v4sTMYEKNsWTj59UTy+nlUM6eXelrmNvY3RSt9bYTyZID1ZZPESoyGPJCVtKksDcnlEkF1OD31yoHG5jQBvMQ1cDRBTQPcAlo=
X-HE-Tag: 1796586591-873291
X-HE-Meta: U2FsdGVkX19pCfQHpTQeSjwNnEj6l1/VRnZ7dW0cl1ZLY0WiYSmEIINCvAUn1hiCv9XImiufGFRf63M2Hd1t8PGwmNpY2ybP2nlsSkIt4GhX1w/4W+MA2Es52hSV+SnUmcuAcHaV9PXuuqOGUnF1ekerxqrErFq7+vXMrdL9WBBQPYGtMvCJ3ur6L/SCJYCHcA3iAPPz60ovTr9ldlq29ei5VQ4lMtW/SGOxbr47F8rPafPnVgdLk1ugAlMr1Qqm0wooElDq3hy4cix4havf9QwHeGJHqR4pVQNpTPzQLeOiEyZn1db59UOGwFOsnOcBgLRMYYaIW0ho3nnVC7fUjo0hp0QChloT


Linus,

tracing fixes for v7.4:

- Fix lseek crash when reading recursed_functions file

  The recursed_functions file used the normal seq_lseek method for its lseek
  handler but if the file is open for WRONLY the seq isn't initialized and
  a call to lseek causes a NULL pointer dereference.

- Fix filter glob matching on zero size strings

  Dynamic strings send a length of zero to the match functions to denote
  that the string is nul terminated and dynamic in size. But an update
  switched the regex_match_glob() handler to use glob_match_len() which
  expects a real length of the string. If len is zero, call the original
  glob_match() that expects a nul terminated string.

- Use irqsave for reader lock in ring_buffer_poll_remote()

  The reader_lock can be taken in interrupt context and there's some places
  in the code that takes the reader_lock without disabling interrupts.

- Avoid reader_lock deadlock during panic

  On panic, a ftrace dump can be called to see what lead up to the crash.
  Like in doing the dump from NMI, the reader_lock is not taken (a best
  effort is used to dump out the buffer when the system has crashed).
  Do not take the reader lock if the system is in panic.

- Reject non-string fields for synthetic string fields

  A synthetic event is created via commands to the synthetic_event file. The
  commands specify fields for the new event and their types. Then events can
  trigger these synthetic events based on various conditions and pass their
  fields as the synthetic event fields. Reject non-string fields being used
  in synthetic string fields.

- Free event filters after RCU synchronization

  Event filters are protected by RCU and when the internal code is done with
  a filter, it tries to do a "delayed free" where it allocates a descriptor
  to be used in an RCU and work queue lists and attaches the filter to it.
  Then it calls an RCU callback that processes this descriptor. If the
  descriptor fails to allocate, it then does the synchronization directly
  and then frees the filters.

  The issue is that filters can be freed from global functions that can be
  called from atomic context and these functions can not do the
  synchronization if the allocation of the descriptor fails. As they
  currently just free the filters, this is a bug as it leaves a race where
  the filters could still be used as no synchronization has taken place.

  Instead of allocating a separate descriptor to hold the RCU and work queue
  fields in a structure, just add those fields to the event_filter structure
  and always do the RCU call to free the filters.

  Not only does this fix the bug, it also simplifies the code and makes it a
  little smaller.

- Fix trace_event_file leak on read-only instances

  When an instance is deleted it removes the files that were created from
  the eventfs file system. Since several files share the same descriptor
  that needs to be freed, only one of the registered files need to have a
  "release" method to delete the descriptor. The "enable" file was chosen as
  all events had this file. When the "enable" file is deleted, its release
  handler would be called and the descriptor would be freed.

  The issue is the introduction of read-only instances that did not have an
  "enable" file. When these instances are deleted, the file descriptors were
  not freed due to none of the registered files having a release method.

  Since all events have a "format" file for both read-only and normal
  instances, use that file instead for the release method.

- Fix the "free on close" for backup instances

  Backup instances are copies of the persistent ring buffer that is copied
  on boot up so that the persistent ring buffer content can be saved and
  then the persistent ring buffer can be used immediately without losing the
  data from the previous boot.

  The backup instance has a feature that can be set to free it after the
  last event in its buffer has been read. There's no reason to keep a backup
  instance around that is empty as they are read-only and can not add more
  data to them.

  When the last bit of data is read the instance is marked as freed and any
  new open returns -ENODEV. The issue has been reported by user space
  applications that read multiple files in the instance directory looking
  for things like stats and such. When the last event is read the instance
  is marked as freed even before the file descriptors opened are not closed
  yet. The instance can not be freed because of open file descriptors but
  none of its files can be open again.

  Introduce another state to the instance that is autoremove_queued. In this
  state, files can still be opened, but once the last file is closed the
  instances is removed and nothing can then open a new file.

- Fix MATCH_END_ONLY on dynamic character arrays

  The match function regex_match_end() assumes the passed in length is the
  length of the string including the 'nul' character. For dynamic character
  arrays, that may not be the case which causes the regex to fail when it
  should have matched. As all strings should end with a nul character
  anyway, replace the regex_match_end() with the regex_match_end_str() which
  always uses strlen() to determine the length of the string.

- Hold the file reference in trace_buffers_splice_read()

  The buffer_ref descriptor that references the buffer page passed through
  the tracing_buffer_splice_read(). When it finishes it frees the buffer
  page which requires access to the ring buffer that it came from. This is
  part of the trace_array, but the trace_array can be freed in the mean time
  (freeing the buffer associated to it). Have the trace_buffers_splice_read()
  take a reference to the file preventing it from closing (and allowing the
  trace_array to be freed) and releasing it when the buffer reference is
  released.

- Return EOF on empty readonly instances

  Reading from a trace buffer can block if it expects more data to come
  later. For readonly instances, new data will never come because readonly
  instances are always just copies of another buffer and when its data is
  depleted, no new data will arrive after that. But the wait pipe logic gets
  confused as it's not made for readonly buffers, and will see the buffer as
  empty and block indefinitely.

  Have the readonly instances always return EOF when the buffer is empty.

- Fix a deadlock and UAF in race between rmdir and autoremove

  The autoremove is a feature of readonly instances to delete the instance
  automatically when its data is all consumed. As readonly instances never
  receive new data, there's no reason keeping them around when they are
  empty.

  The rmdir calls trace_array_cancel_autoremove() to stop the autoremove
  from happening (because the rmdir will do it). This is done while holding
  both the event_mutex and the trace_types_lock. However the autoremove code
  takes those same locks.  This can cause a deadlock if the work has already
  started and are blocked on the locks.

  Instead, once the autoremove is started, have it do the removal even if
  rmdir is called manually. The rmdir will simply return -ENODEV as the
  instance is already about to be removed.


Please pull the latest trace-v7.4-rc5 tree, which can be found at:


  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
trace-v7.4-rc5

Tag SHA1: 38c0f308ac81d8bb3318efd076a48ca298b94217
Head SHA1: f19be31878d4ad53a0ff709056a697109aec4bce


David Carlier (3):
      tracing/filters: Fix glob matching on zero size string fields
      tracing: Fix trace_event_file leak on read-only instances
      tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays

Lee Jones (1):
      tracing/histograms: Reject non-string fields for synthetic string fields

Masami Hiramatsu (Google) (4):
      tracing: Reject backup instance opens only after autoremove is queued
      tracing: Hold file reference in splice buffer_ref
      tracing: Return EOF on empty readonly instances
      tracing: Fix deadlock and UAF when rmdir races with backup autoremove

Steven Rostedt (2):
      tracing: Fix crash on lseek of recursed_functions file in WRONLY mode
      tracing: Free all event filters after RCU synchronization

Vincent Donnefort (2):
      ring-buffer: Use irqsave for the reader lock in ring_buffer_poll_remote
      ring-buffer: Avoid reader_lock deadlock during panic

----
 kernel/trace/ring_buffer.c            |  16 ++-
 kernel/trace/trace.c                  | 123 +++++++++++++++--------
 kernel/trace/trace.h                  |   9 ++
 kernel/trace/trace_events.c           |   6 +-
 kernel/trace/trace_events_filter.c    | 181 +++++++++++-----------------------
 kernel/trace/trace_events_hist.c      |  11 ++-
 kernel/trace/trace_recursion_record.c |   2 +-
 7 files changed, 171 insertions(+), 177 deletions(-)
---------------------------
diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 65dddfac5e04..bdd010fa5cf7 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -22,6 +22,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -6324,7 +6325,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek);
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}
@@ -6929,14 +6930,19 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	struct ring_buffer_per_cpu *cpu_buffer;
 
 	if (cpu != RING_BUFFER_ALL_CPUS) {
+		bool wakeup;
+
 		if (!cpumask_test_cpu(cpu, buffer->cpumask))
 			return -EINVAL;
 
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
-		rb_read_remote_meta_page(cpu_buffer);
-		if (rb_num_of_entries(cpu_buffer))
+		scoped_guard(raw_spinlock_irqsave, &cpu_buffer->reader_lock) {
+			rb_read_remote_meta_page(cpu_buffer);
+			wakeup = rb_num_of_entries(cpu_buffer);
+		}
+
+		if (wakeup)
 			rb_wakeups(buffer, cpu_buffer);
 
 		return 0;
@@ -6951,7 +6957,7 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	for_each_buffer_cpu(buffer, cpu) {
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
+		guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
 		rb_read_remote_meta_page(cpu_buffer);
 	}
 
diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index fa65ef8d7fbe..bfe405f1fbe9 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -42,6 +42,7 @@
 #include <linux/init.h>
 #include <linux/panic_notifier.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -574,29 +575,26 @@ void trace_set_ring_buffer_expanded(struct trace_array *tr)
 	tr->ring_buffer_expanded = true;
 }
 
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove);
+
 static void trace_array_autoremove(struct work_struct *work)
 {
 	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
 
-	trace_array_destroy(tr);
+	__trace_array_destroy(tr, NULL, true);
 }
 
 static struct workqueue_struct *autoremove_wq;
 
 static void trace_array_kick_autoremove(struct trace_array *tr)
 {
-	if (autoremove_wq)
-		queue_work(autoremove_wq, &tr->autoremove_work);
-}
+	lockdep_assert_held(&trace_types_lock);
 
-static void trace_array_cancel_autoremove(struct trace_array *tr)
-{
-	/*
-	 * Since this can be called inside trace_array_autoremove(),
-	 * it has to avoid deadlock of the workqueue.
-	 */
-	if (work_pending(&tr->autoremove_work))
-		cancel_work_sync(&tr->autoremove_work);
+	if (autoremove_wq && !tr->autoremove_queued) {
+		tr->autoremove_queued = true;
+		queue_work(autoremove_wq, &tr->autoremove_work);
+	}
 }
 
 static void trace_array_init_autoremove(struct trace_array *tr)
@@ -619,8 +617,10 @@ LIST_HEAD(ftrace_trace_arrays);
 
 static int __trace_array_get(struct trace_array *this_tr)
 {
-	/* When free_on_close is set, this is not available anymore. */
-	if (autoremove_wq && this_tr->free_on_close)
+	lockdep_assert_held(&trace_types_lock);
+
+	/* Once autoremove is queued, this is not available anymore. */
+	if (this_tr->autoremove_queued)
 		return -ENODEV;
 
 	this_tr->ref++;
@@ -5339,8 +5339,8 @@ trace_poll(struct trace_iterator *iter, struct file *filp, poll_table *poll_tabl
 {
 	struct trace_array *tr = iter->tr;
 
-	/* Iterators are static, they should be filled or empty */
-	if (trace_buffer_iter(iter, iter->cpu_file))
+	/* Iterators and readonly instances are static, they are filled or empty */
+	if (trace_buffer_iter(iter, iter->cpu_file) || trace_array_is_readonly(tr))
 		return EPOLLIN | EPOLLRDNORM;
 
 	if (tr->trace_flags & TRACE_ITER(BLOCK))
@@ -5369,6 +5369,13 @@ static int tracing_wait_pipe(struct file *filp)
 
 	while (trace_empty(iter)) {
 
+		if (update_last_data_if_empty(iter->tr))
+			return 0;
+
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		if ((filp->f_flags & O_NONBLOCK)) {
 			return -EAGAIN;
 		}
@@ -5457,9 +5464,6 @@ tracing_read_pipe(struct file *filp, char __user *ubuf,
 	}
 
 waitagain:
-	if (update_last_data_if_empty(iter->tr))
-		return 0;
-
 	sret = tracing_wait_pipe(filp);
 	if (sret <= 0)
 		return sret;
@@ -7159,6 +7163,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
 			if (update_last_data_if_empty(iter->tr))
 				return 0;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
@@ -7222,6 +7229,7 @@ int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -7233,6 +7241,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -7351,6 +7360,7 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;
@@ -7375,6 +7385,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 		if (woken)
 			goto out;
 
+		if (!iter->snapshot && update_last_data_if_empty(iter->tr))
+			goto out;
+
+		if (trace_array_is_readonly(iter->tr))
+			goto out;
+
 		ret = -EAGAIN;
 		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
 			goto out;
@@ -7407,7 +7423,7 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) && !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,
@@ -8924,7 +8940,6 @@ static int __remove_instance(struct trace_array *tr)
 			set_tracer_flag(tr, 1ULL << i, 0);
 	}
 
-	trace_array_cancel_autoremove(tr);
 	tracing_set_nop(tr);
 	clear_ftrace_function_probes(tr);
 	event_trace_del_tracer(tr);
@@ -8954,39 +8969,67 @@ static int __remove_instance(struct trace_array *tr)
 	return 0;
 }
 
-int trace_array_destroy(struct trace_array *this_tr)
+static int try_remove_instance(struct trace_array *this_tr, const char *name,
+			       bool from_autoremove)
 {
 	struct trace_array *tr;
 
-	if (!this_tr)
-		return -EINVAL;
-
+	/* Making sure trace array exists before destroying it. */
 	guard(mutex)(&event_mutex);
 	guard(mutex)(&trace_types_lock);
 
-
-	/* Making sure trace array exists before destroying it. */
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-		if (tr == this_tr)
-			return __remove_instance(tr);
+	if (name) {
+		tr = trace_array_find(name);
+		if (!tr)
+			return -ENODEV;
+	} else {
+		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+			if (tr == this_tr)
+				break;
+		}
+		if (list_entry_is_head(tr, &ftrace_trace_arrays, list))
+			return -ENODEV;
 	}
 
-	return -ENODEV;
+	if (!tr->autoremove_queued || from_autoremove)
+		return __remove_instance(tr);
+
+	/* Return positive to flush autoremove work queue */
+	return 1;
 }
-EXPORT_SYMBOL_GPL(trace_array_destroy);
 
-static int instance_rmdir(const char *name)
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove)
 {
-	struct trace_array *tr;
+	int ret;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	if ((!this_tr && !name) || (this_tr && name))
+		return -EINVAL;
 
-	tr = trace_array_find(name);
-	if (!tr)
-		return -ENODEV;
+	ret = try_remove_instance(this_tr, name, from_autoremove);
+	if (ret <= 0)
+		return ret;
+
+	/*
+	 * Wait outside event_mutex and trace_types_lock for
+	 * trace_array_autoremove() to finish destroying this instance,
+	 * then return -ENODEV so vfs_rmdir() will not run d_delete_notify()
+	 * on the dentry already removed by tracefs_remove().
+	 */
+	flush_workqueue(autoremove_wq);
+
+	return -ENODEV;
+}
+
+int trace_array_destroy(struct trace_array *this_tr)
+{
+	return __trace_array_destroy(this_tr, NULL, false);
+}
+EXPORT_SYMBOL_GPL(trace_array_destroy);
 
-	return __remove_instance(tr);
+static int instance_rmdir(const char *name)
+{
+	return __trace_array_destroy(NULL, name, false);
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)
diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0..0211db62d6a1 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -462,8 +462,12 @@ struct trace_array {
 	/*
 	 * If the ring buffer is a read only backup instance, it will be
 	 * removed after dumping all data via pipe, because no readable data.
+	 * @free_on_close is set once the buffer is drained or cleared, and
+	 * @autoremove_queued is set when the last reference is released and
+	 * @autoremove_work is queued.
 	 */
 	bool free_on_close;
+	bool autoremove_queued;
 	struct work_struct	autoremove_work;
 };
 
@@ -1588,6 +1592,11 @@ struct prog_entry;
 struct event_filter {
 	struct prog_entry __rcu	*prog;
 	char			*filter_string;
+	struct list_head	list;
+	union {
+		struct rcu_head		rcu;
+		struct rcu_work		rwork;
+	};
 };
 
 struct event_subsystem {
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1a70..60720d9236a1 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index b3ac2519a62d..2b040131fd90 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1083,16 +1083,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 }
 
 static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
-static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
 
@@ -1106,7 +1096,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -1118,6 +1108,10 @@ static int regex_match_end_dynstr(char *str, struct regex *r, int len)
 
 static int regex_match_glob(char *str, struct regex *r, int len)
 {
+	/* Zero is reserved for a NUL-terminated string of unknown length. */
+	if (!len)
+		return glob_match(r->pattern, str);
+
 	return glob_match_len(r->pattern, str, len) ? 1 : 0;
 }
 
@@ -1363,11 +1357,6 @@ static void __free_filter(struct event_filter *filter)
 	kfree(filter);
 }
 
-void free_event_filter(struct event_filter *filter)
-{
-	__free_filter(filter);
-}
-
 static inline void __remove_filter(struct trace_event_file *file)
 {
 	filter_disable(file);
@@ -1386,45 +1375,31 @@ static void filter_free_subsystem_preds(struct trace_subsystem_dir *dir,
 	}
 }
 
-struct filter_list {
-	struct list_head	list;
-	struct event_filter	*filter;
-};
-
-struct filter_head {
-	struct list_head	list;
-	union {
-		struct rcu_head		rcu;
-		struct rcu_work		rwork;
-	};
-};
-
-static void free_filter_list(struct filter_head *filter_list)
+static void free_filter_list(struct event_filter *filter_list)
 {
-	struct filter_list *filter_item, *tmp;
+	struct event_filter *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
-		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
-		kfree(filter_item);
+		__free_filter(filter_item);
 	}
-	kfree(filter_list);
+	__free_filter(filter_list);
 }
 
 static void free_filter_list_work(struct work_struct *work)
 {
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
 
-	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
+	filter_list = container_of(to_rcu_work(work), struct event_filter, rwork);
 	free_filter_list(filter_list);
 }
 
 static void free_filter_list_tasks(struct rcu_head *rhp)
 {
-	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
+	struct event_filter *filter = container_of(rhp, struct event_filter, rcu);
 
-	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
-	queue_rcu_work(system_dfl_wq, &filter_list->rwork);
+	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
+	queue_rcu_work(system_dfl_wq, &filter->rwork);
 }
 
 /*
@@ -1433,43 +1408,25 @@ static void free_filter_list_tasks(struct rcu_head *rhp)
  * Instead of waiting for it, simply call these via the call_rcu*()
  * variants.
  */
-static void delay_free_filter(struct filter_head *head)
+static void delay_free_filter(struct event_filter *filter)
 {
-	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
+	if (!filter)
+		return;
+	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
 }
 
-static void try_delay_free_filter(struct event_filter *filter)
+static void free_filter_init(struct event_filter *filter)
 {
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
-
-	INIT_LIST_HEAD(&head->list);
-
-	item = kmalloc_obj(*item);
-	if (!item) {
-		kfree(head);
-		goto free_now;
-	}
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
-	delay_free_filter(head);
-	return;
+	if (!filter)
+		return;
 
- free_now:
-	/* Make sure the filter is not being used */
-	tracepoint_synchronize_unregister();
-	__free_filter(filter);
+	INIT_LIST_HEAD(&filter->list);
+	delay_free_filter(filter);
 }
 
-static inline void __free_subsystem_filter(struct trace_event_file *file)
+void free_event_filter(struct event_filter *filter)
 {
-	__free_filter(event_filter(file));
-	file->filter = NULL;
+	free_filter_init(filter);
 }
 
 static inline void event_set_filter(struct trace_event_file *file,
@@ -1488,47 +1445,33 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 					  struct event_filter *filter)
 {
 	struct trace_event_file *file;
-	struct filter_head *head;
-	struct filter_list *item;
+	struct event_filter *filter_list = NULL;
+	struct event_filter *efilter;
 
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
-
-	INIT_LIST_HEAD(&head->list);
+	if (filter) {
+		filter_list = filter;
+		INIT_LIST_HEAD(&filter->list);
+	}
 
 	list_for_each_entry(file, &tr->events, list) {
 		if (file->system != dir)
 			continue;
-		item = kmalloc_obj(*item);
-		if (!item)
-			goto free_now;
-		item->filter = event_filter(file);
-		list_add_tail(&item->list, &head->list);
-		event_clear_filter(file);
-	}
 
-	item = kmalloc_obj(*item);
-	if (!item)
-		goto free_now;
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
-
-	delay_free_filter(head);
-	return;
- free_now:
-	tracepoint_synchronize_unregister();
+		efilter = event_filter(file);
+		if (!efilter)
+			continue;
 
-	if (head)
-		free_filter_list(head);
+		if (!filter_list) {
+			filter_list = efilter;
+			INIT_LIST_HEAD(&efilter->list);
+		} else {
+			list_add_tail(&efilter->list, &filter_list->list);
+		}
 
-	list_for_each_entry(file, &tr->events, list) {
-		if (file->system != dir || !file->filter)
-			continue;
-		__free_subsystem_filter(file);
+		event_clear_filter(file);
 	}
-	__free_filter(filter);
+
+	delay_free_filter(filter_list);
 }
 
 int filter_assign_type(const char *type)
@@ -2053,18 +1996,12 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
-			if (pred->regex->match == regex_match_end)
-				pred->regex->match = regex_match_end_str;
-
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
-			if (pred->regex->match == regex_match_end) {
-				if (!field->size)
-					pred->regex->match = regex_match_end_dynstr;
-				else
-					pred->regex->match = regex_match_end_str;
-			}
+			if (pred->regex->match == regex_match_end &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dyn;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;
@@ -2337,14 +2274,14 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 				char *filter_string)
 {
 	struct trace_event_file *file;
-	struct filter_list *filter_item;
 	struct event_filter *filter = NULL;
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
+	struct event_filter *efilter;
 	bool fail = true;
 	int ret = -ENOMEM;
 	int err;
 
-	filter_list = kmalloc_obj(*filter_list);
+	filter_list = kzalloc_obj(*filter_list);
 	if (!filter_list)
 		return -ENOMEM;
 
@@ -2373,18 +2310,16 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			fail = false;
 		}
 
-		filter_item = kzalloc_obj(*filter_item);
-		if (!filter_item)
-			goto fail_mem;
-
-		list_add_tail(&filter_item->list, &filter_list->list);
 		/*
 		 * Regardless of if this returned an error, we still
 		 * replace the filter for the call.
 		 */
-		filter_item->filter = event_filter(file);
+		efilter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
+
+		if (efilter)
+			list_add_tail(&efilter->list, &filter_list->list);
 	}
 
 	if (fail)
@@ -2551,7 +2486,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 
 		event_clear_filter(file);
 
-		try_delay_free_filter(filter);
+		free_filter_init(filter);
 
 		return 0;
 	}
@@ -2574,9 +2509,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 			filter_disable(file);
 
 		event_set_filter(file, filter);
-
-		if (tmp)
-			try_delay_free_filter(tmp);
+		free_filter_init(tmp);
 	}
 
 	return err;
@@ -2626,7 +2559,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
 	struct event_filter *filter = event->filter;
 
 	event->filter = NULL;
-	__free_filter(filter);
+	free_filter_init(filter);
 }
 
 struct function_filter_data {
@@ -3069,7 +3002,7 @@ static __init int ftrace_test_event_filter(void)
 
 		mutex_unlock(&event_mutex);
 
-		__free_filter(filter);
+		free_filter_init(filter);
 
 		if (test_pred_visited) {
 			printk(KERN_INFO
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index d4702ad4e003..7f5ec9ff19e5 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -2138,7 +2138,7 @@ static int init_var_ref(struct hist_field *ref_field,
 	ref_field->is_signed = var_field->is_signed;
 	ref_field->flags |= var_field->flags &
 		(HIST_FIELD_FL_TIMESTAMP | HIST_FIELD_FL_TIMESTAMP_USECS |
-		 HIST_FIELD_FL_STACKTRACE);
+		 HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	if (system) {
 		ref_field->system = kstrdup(system, GFP_KERNEL);
@@ -3331,7 +3331,8 @@ static struct field_var *create_field_var(struct hist_trigger_data *hist_data,
 		ret = PTR_ERR(var);
 		goto err;
 	}
-	var->flags |= val->flags & HIST_FIELD_FL_STACKTRACE;
+	var->flags |= val->flags &
+		(HIST_FIELD_FL_STRING | HIST_FIELD_FL_STACKTRACE);
 
 	field_var = kzalloc_obj(struct field_var);
 	if (!field_var) {
@@ -3951,13 +3952,15 @@ static int check_synth_field(struct synth_event *event,
 
 	field = event->fields[field_pos];
 
+	if (!!(hist_field->flags & HIST_FIELD_FL_STRING) != field->is_string)
+		return -EINVAL;
+
 	/*
 	 * A dynamic string synth field can accept static or
 	 * dynamic. A static string synth field can only accept a
 	 * same-sized static string, which is checked for later.
 	 */
-	if (strstr(hist_field->type, "char[") && field->is_string
-	    && field->is_dynamic)
+	if (field->is_string && field->is_dynamic)
 		return 0;
 
 	if (!!(hist_field->flags & HIST_FIELD_FL_STACKTRACE) != field->is_stack)
diff --git a/kernel/trace/trace_recursion_record.c b/kernel/trace/trace_recursion_record.c
index 4f63bec052fc..0452c9c4c558 100644
--- a/kernel/trace/trace_recursion_record.c
+++ b/kernel/trace/trace_recursion_record.c
@@ -217,7 +217,7 @@ static const struct file_operations recursed_functions_fops = {
 	.open           = recursed_function_open,
 	.write		= recursed_function_write,
 	.read           = seq_read,
-	.llseek         = seq_lseek,
+	.llseek         = tracing_lseek,
 	.release        = recursed_function_release,
 };
 
