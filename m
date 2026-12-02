Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199071;
	b=FiFPNJ45aynX3pWYfReDE6SNH9vBe72Xvu7yCDFjfEK76NO/wtiY2I75GlENWJ5nDzeU
	 2ncaQkOAhxdZVMu98XQDziKVdCKh4kLzNuhzkJfGymcGUyybiGUTY2CF/nPJ2bR4YzafS
	 e3fzJAmwDw87Cq3JdEg3Uy8kZG2X1dXq4Exo1FpxjyGAvtJE00R2DArYVV7Lrt9l7CPo+
	 fbcUYyUNBvljygu/FhkPidmqHQY3Ged3pxYoMApzqxWjgHEa6wrXdiTKqVq0UbDdqxsk0
	 Jic83WMz0S1YL1vxfrzTlCZ67JXLFqAjWnjdkwsmeFzLk5HqandKXW0n320aYfNWskw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199071;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=N4Pdkjz1/YsoEytIS5uSSRIq3zpLZBYjj/A5SROQXm4=;
	b=Qel0wynjhuTOhXIvxVYyeVB8uwXetLUnKkRzQNReNvgKP+PUdqtHBOvOOMnA3qkUZK0A
	 yyzmW9yPTgd2p7KLimk75eemLFnqyEwMK9Z3Mh6tf2JlRCsZc91WjhwIdyTh4TdiIbzOg
	 z6bcldlzLD8Tc5Dx0EM/8O7SQZ6CBFwRPAAk3BtgOlLakOo7/1yjLoH3T6C6lnOtUyZGf
	 74BnmxiBrD7NiVdiBeiwCBvADlbq/gYAOOLCCLGUMekVU8J4u/oEjirDkYUMLkHyt1QUi
	 68KiOK9VAlEmefREnX60TslFNurKDNCUmnBlHVsZ5hPK5nEy4G/3evoCYQGHz2Bd17w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zrdibrg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FDC606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zrdibrg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F37A1F00899;
	Wed,  2 Dec 2026 08:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199071;
	bh=N4Pdkjz1/YsoEytIS5uSSRIq3zpLZBYjj/A5SROQXm4=;
	h=Date:From:To:Cc:Subject:References;
	b=Zrdibrg81eVaSbZxTqwwc37u3Jb018f7TZCjml+IHaADE5rbK+7TjOQyKdG6fY1fZ
	 d2Csv/Jm7UYVGPuSJjE1xRGunePSkqeTc2vCsn0UfddPGix1/QRsVxjmY1vm9qcnrv
	 lovRbFYjVgKVOLXK8TxH8+g6C3blMrlfpJr7o9aC9w8+CBJE/wb+x90LL50Jv9CDwz
	 Bi9Z8lk5w4aU8EdkfPsHeEWML46G2CEaUuXq+zACs3IUdsd9xBOMDKn5c3DiveMVQq
	 iB5ICqobU9OHVkax95lJdXH7JB94NDZJNsghwfbZjuLQR+H2HfMPYhpL9GV/RzrtFI
	 z9nMLFGXuzppw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xYfQk-0000000AEx0-3Hos;
	Wed, 02 Dec 2026 03:11:10 -0500
Message-ID: <20261202081110.582906299@kernel.org>
User-Agent: quilt/0.69
Date: Wed, 02 Dec 2026 03:10:40 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Vincent Donnefort <vdonnefort@google.com>,
 Zhu Jun <zhujun2@cmss.chinamobile.com>
Subject: [for-next][PATCH 2/3] ring-buffer: Mark concurrent accesses to waiter flags
References: <20261202081038.604861818@kernel.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

Poll and wait paths set the pending waiter flags while ring buffer
writers test and clear them without a common lock. The irq_work callback
also accesses the full-buffer wakeup flags concurrently. These plain
accesses cause KCSAN reports.

Use READ_ONCE() and WRITE_ONCE() for the shared waiter and wakeup flags.
Keep the existing barriers and irq_work wakeup protocol unchanged.

Link: https://patch.msgid.link/20261111084137.80941-1-zhujun2@cmss.chinamobile.com
Fixes: 15693458c4bc ("tracing/ring-buffer: Move poll wake ups into ring buffer code")
Fixes: 1e0d6714aceb ("ring-buffer: Do not wake up a splice waiter when page is not full")
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/ring_buffer.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 0377868a12c2..5c08a755d29d 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -904,14 +904,14 @@ static void rb_wake_up_waiters(struct irq_work *work)
 	(void)atomic_fetch_inc_release(&rbwork->seq);
 
 	wake_up_all(&rbwork->waiters);
-	if (rbwork->full_waiters_pending || rbwork->wakeup_full) {
+	if (READ_ONCE(rbwork->full_waiters_pending) || READ_ONCE(rbwork->wakeup_full)) {
 		/* Only cpu_buffer sets the above flags */
 		struct ring_buffer_per_cpu *cpu_buffer =
 			container_of(rbwork, struct ring_buffer_per_cpu, irq_work);
 
 		scoped_guard(raw_spinlock_irqsave, &cpu_buffer->reader_lock) {
-			rbwork->wakeup_full = false;
-			rbwork->full_waiters_pending = false;
+			WRITE_ONCE(rbwork->wakeup_full, false);
+			WRITE_ONCE(rbwork->full_waiters_pending, false);
 
 			/* Waking up all waiters, they will reset the shortest full */
 			cpu_buffer->shortest_full = 0;
@@ -1023,9 +1023,9 @@ rb_wait_cond(struct rb_irq_work *rbwork, struct trace_buffer *buffer,
 	 * a task has been queued. It's OK for spurious wake ups.
 	 */
 	if (full)
-		rbwork->full_waiters_pending = true;
+		WRITE_ONCE(rbwork->full_waiters_pending, true);
 	else
-		rbwork->waiters_pending = true;
+		WRITE_ONCE(rbwork->waiters_pending, true);
 
 	return false;
 }
@@ -1153,12 +1153,12 @@ __poll_t ring_buffer_poll_wait(struct trace_buffer *buffer, int cpu,
 		 * full_waiters_pending doesn't leak up into the above.
 		 */
 		smp_mb();
-		rbwork->full_waiters_pending = true;
+		WRITE_ONCE(rbwork->full_waiters_pending, true);
 		return 0;
 	}
 
 	poll_wait(filp, &rbwork->waiters, poll_table);
-	rbwork->waiters_pending = true;
+	WRITE_ONCE(rbwork->waiters_pending, true);
 
 	/*
 	 * There's a tight race between setting the waiters_pending and
@@ -4387,14 +4387,14 @@ rb_irq_work_queue(struct rb_irq_work *irq_work)
 static __always_inline void
 rb_wakeups(struct trace_buffer *buffer, struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (buffer->irq_work.waiters_pending) {
-		buffer->irq_work.waiters_pending = false;
+	if (READ_ONCE(buffer->irq_work.waiters_pending)) {
+		WRITE_ONCE(buffer->irq_work.waiters_pending, false);
 		/* irq_work_queue() supplies it's own memory barriers */
 		rb_irq_work_queue(&buffer->irq_work);
 	}
 
-	if (cpu_buffer->irq_work.waiters_pending) {
-		cpu_buffer->irq_work.waiters_pending = false;
+	if (READ_ONCE(cpu_buffer->irq_work.waiters_pending)) {
+		WRITE_ONCE(cpu_buffer->irq_work.waiters_pending, false);
 		/* irq_work_queue() supplies it's own memory barriers */
 		rb_irq_work_queue(&cpu_buffer->irq_work);
 	}
@@ -4405,7 +4405,7 @@ rb_wakeups(struct trace_buffer *buffer, struct ring_buffer_per_cpu *cpu_buffer)
 	if (cpu_buffer->reader_page == cpu_buffer->commit_page)
 		return;
 
-	if (!cpu_buffer->irq_work.full_waiters_pending)
+	if (!READ_ONCE(cpu_buffer->irq_work.full_waiters_pending))
 		return;
 
 	cpu_buffer->last_pages_touch = local_read(&cpu_buffer->pages_touched);
@@ -4413,8 +4413,8 @@ rb_wakeups(struct trace_buffer *buffer, struct ring_buffer_per_cpu *cpu_buffer)
 	if (!full_hit(buffer, cpu_buffer->cpu, cpu_buffer->shortest_full))
 		return;
 
-	cpu_buffer->irq_work.wakeup_full = true;
-	cpu_buffer->irq_work.full_waiters_pending = false;
+	WRITE_ONCE(cpu_buffer->irq_work.wakeup_full, true);
+	WRITE_ONCE(cpu_buffer->irq_work.full_waiters_pending, false);
 	/* irq_work_queue() supplies it's own memory barriers */
 	rb_irq_work_queue(&cpu_buffer->irq_work);
 }
-- 
2.53.0
