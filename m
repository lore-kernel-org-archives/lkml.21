Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334475;
	b=PECB7nFqe+Tk8VkOkuo68HgrI8IZfTja4TWEUW7d4lLLc/8DdLqyDMwVkqgFE7d6/cGl
	 fMcWTrx05WdSYG0BMGmUkPg6iGUZeT1XkfBoUpG2kUgTrAQrdseaPEap01NWI0ee+QfX5
	 gr0Jhmijbn192bUsuEDDPmGtI0pHmV3im+iQBUYO5n0rDmAmlaIpEmw3O16PzfZ0qR1dW
	 9R8nyzQiQCXTaCWCxViU7yZ+uk5wcaLeKjYEkHTM65fdRnfYHZE3qaQ2++SzvCJo0D0UQ
	 syruK0cvqK/TgoQhEf1OULGbr2WDOK4g/6/jbPm1XHv5d2fuIvxtfhVSWrD66bIEPAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334475;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lQtQG/bRgzURBeHv+jU+z/Um95r/vhr1ORzcTCGnTWo=;
	b=JGn4fmzp0qgBeKknLCGwGXMWE3viP5/Ydijvw35p686E2WEw0svQGpvgsAIFja17Q0P2
	 5IFBc1fxRlaGhrczuVy4cNWP7wu6eknJFpK00YQPrwxluDc1eb0d8T+23kSHb4PFQ7mpL
	 nX8xorQndtdIPRN9OKpqgYG9wNfAMgavYfirKX3ZyqTMXgbFlRie6NOJmbs+61lYWpkT5
	 dSz7GJqI31vqcxIq4bxhLal8VQlKSQ9Rl2iDWN9etxIphRZ4kkIZ/9SeR6TO6o2EWz6ZN
	 k8WC+Bsc0VxoqpQD2ftor16ZHkSc0gNrbo4AEkw6yxWp3h41+hXgO6YeD80X6wQZMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eZtWKeZo;
	arc=none smtp.remote-ip=95.215.58.65
Received: from mta1.migadu.com (out-65.mta1.migadu.com [95.215.58.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605A4606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eZtWKeZo
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gAa46drleZO1iNOpR4xGlZSMbAJyZFQ816hP+PzRATw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334472; v=1; x=1797939272;
 b=eZtWKeZob7R71O85Pl9ACjkRk9oxa5xASDoLSrwrEsgkDrbUdEVJ2/bpFpmr1cwHCg7Dl8aL
 o5QaTbF5RWDo/DOdb1Y/oMYjR/P+/2xM3Kn88QLaDiBXfIn/gRl76seQh6ssC+M34A82aCYW75q
 sDOeGlBBvZ370FM40udPLFyM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b0eff36b920544a5;
	Tue, 15 Dec 2026 11:34:32 +0000
X-Mizu-Trace-ID: b0eff36b920544a5
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 11:34:28 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: xiangzao@linux.alibaba.com
CC: boqun@kernel.org, frederic@kernel.org, jiangshanlai@gmail.com,
 joelagnelf@nvidia.com, josh@joshtriplett.org, linux-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, neeraj.upadhyay@kernel.org,
 paulmck@kernel.org, qiang.zhang@linux.dev, rcu@vger.kernel.org,
 rostedt@goodmis.org, urezki@gmail.com
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_rcu=3A_Drop_the_rcu=5Fnode_loc?=
 =?US-ASCII?Q?k_before_dumping_blocked-reader_stacks?=
In-Reply-To: <20261215113009.2258889-1-xiangzao@linux.alibaba.com>
Message-ID: <54F15756-4E22-44E5-85C1-CC732A27256D@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 11:30:09 GMT, Yuanhe Shu <xiangzao@linux.alibaba.com>
wrote:
>rcu_print_detail_task_stall_rnp() holds the leaf rcu_node lock across
>sched_show_task() for every task blocking the current grace period.
>On a slow console, another CPU trying to acquire the same lock, for
>example in rcu_note_context_switch(), can spin with interrupts disabled
>long enough to trigger a hard lockup warning.
>
>A crash on a 6.6 kernel shows the two sides.  The same failure mode was
>reproduced on v7.4-rc6, with the waiting CPU spinning in
>rcu_preempt_deferred_qs_irqrestore().  The printing CPU holds rnp->lock
>with interrupts disabled while blocked on the serial console:
>
>  io_serial_in
>  serial8250_console_write
>  console_unlock
>  vprintk_emit
>  sched_show_task
>  rcu_print_detail_task_stall_rnp
>  print_other_cpu_stall
>  check_cpu_stall
>  rcu_sched_clock_irq
>
>Another CPU of the same rcu_node, preempted inside an RCU read-side
>critical section, spins on the same lock with interrupts disabled and
>trips its hard lockup detector:
>
>  native_queued_spin_lock_slowpath
>  _raw_spin_lock
>  rcu_note_context_switch
>  __schedule
>  preempt_schedule_irq
>  avc_has_perm
>  security_file_lock
>  fcntl_setlk
>  __x64_sys_fcntl
>
>Commit 3caa973b7a26 ("rcu: Call touch_nmi_watchdog() while printing
>stall warnings") touches the watchdog on the printing CPU.  This does
>not help CPUs waiting for the lock.  The report linked below illustrates
>this problem in a related path, print_cpu_stall_info().
>
>As in rcu_print_task_stall(), take task references under the lock and
>drop it before printing.  Use the same eight-task limit per leaf
>rcu_node as rcu_print_task_stall(), which snapshots the same blkd_tasks
>list.  Stop at the first additional task and report truncation instead
>of walking the rest of the list under the lock.
>
>A reader might leave its critical section or exit before the dump.
>sched_show_task() skips tasks whose stacks are already gone.
>
>Fixes: 1ed509a22500 ("rcu: Add RCU_CPU_STALL_VERBOSE to dump detailed per-task information")
>Link: https://lore.kernel.org/all/20180109035207.GD3668920@devbig577.frc2.facebook.com/
>Signed-off-by: Yuanhe Shu <xiangzao@linux.alibaba.com>
>---
>This was seen in production on a 6.6 kernel: a stress-ng memory-pressure
>soak on a 160-CPU box with a slow serial console (ttyS0,115200) triggered
>an RCU CPU stall.
>
>A/B on mainline (v7.4-rc6, x86_64 KVM guest, CONFIG_PREEMPT_RCU=y,
>CONFIG_RCU_FANOUT_LEAF=16, CONFIG_HARDLOCKUP_DETECTOR_PREFER_BUDDY=y,
>preempt=full, -smp 32 so CPUs 0-15 and 16-31 form two leaf rcu_nodes):
>a built-in module holds RCU readers in the read-side (preempted onto
>blkd_tasks) plus a victim cycling rcu_read_lock()/rcu_read_unlock(), and
>a throttled serial reader (~2000 chars/s, like a slow IPMI console)
>creates console backpressure.  Boot args keep the default RCU stall
>timeout (21s) and hardlockup threshold (10s); nmi_watchdog=1,panic
>re-enables the detector (KVM guests disable it by default) and panics
>on lockup.
>
>  Unfixed: Hard LOCKUP panic at ~36 s (stall reported at ~25 s); the
>           locked-up CPU spins on rnp->lock in
>           rcu_preempt_deferred_qs_irqrestore() with interrupts disabled.
>  Fixed:   3 stall reports over the 200 s run, 0 hard lockup / 0 panic.
>           Both leaf nodes dump blocked readers and emit the truncation
>           note ("Additional blocked readers omitted ... CPUs 0-15 /
>           16-31"), so the bounded snapshot runs on every node.
>
> kernel/rcu/tree_stall.h | 28 +++++++++++++++++++++-------
> 1 file changed, 21 insertions(+), 7 deletions(-)
>
>diff --git a/kernel/rcu/tree_stall.h b/kernel/rcu/tree_stall.h
>index 803a56af3259f..560502695f8ce 100644
>--- a/kernel/rcu/tree_stall.h
>+++ b/kernel/rcu/tree_stall.h
>@@ -276,30 +276,44 @@ static void rcu_iw_handler(struct irq_work *iwp)
> #ifdef CONFIG_PREEMPT_RCU
> 
> /*
>- * Dump detailed information for all tasks blocking the current RCU
>+ * Dump detailed information for the first few tasks blocking the current RCU
>  * grace period on the specified rcu_node structure.
>  */
> static void rcu_print_detail_task_stall_rnp(struct rcu_node *rnp)
> {
> 	unsigned long flags;
>+	int i;
>+	bool more = false;
>+	int nr = 0;
> 	struct task_struct *t;
>+	struct task_struct *ts[8];
> 
> 	raw_spin_lock_irqsave_rcu_node(rnp, flags);
> 	if (!rcu_preempt_blocked_readers_cgp(rnp)) {
> 		raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
> 		return;
> 	}
>+
>+	/* Keep slow console output out of the rcu_node critical section. */
> 	t = list_entry(rnp->gp_tasks->prev,
> 		       struct task_struct, rcu_node_entry);
> 	list_for_each_entry_continue(t, &rnp->blkd_tasks, rcu_node_entry) {
>-		/*
>-		 * We could be printing a lot while holding a spinlock.
>-		 * Avoid triggering hard lockup.
>-		 */
>-		touch_nmi_watchdog();
>-		sched_show_task(t);
>+		if (nr == ARRAY_SIZE(ts)) {
>+			more = true;
>+			break;
>+		}
>+		ts[nr++] = get_task_struct(t);
> 	}
> 	raw_spin_unlock_irqrestore_rcu_node(rnp, flags);
>+
>+	for (i = 0; i < nr; i++) {
>+		touch_nmi_watchdog();
>+		sched_show_task(ts[i]);
>+		put_task_struct(ts[i]);
>+	}
>+	if (more)
>+		pr_err("\tAdditional blocked readers omitted for rcu_node (CPUs %d-%d)\n",
>+		       rnp->grplo, rnp->grphi);
> }

Could the truncation line carry rnp->level like the
summary line does, say, level-%d rcu_node, easier to match the
two dumps up in a big log?


Also, wouldn't hurt to CC stable, and it also wouldn't hurt to add a
production 6.6 sighting too, the cap at 8 is fine, everything is handled
nevertheless

> 
> // Communicate task state back to the RCU CPU stall warning request.
>

--- Thanks!
